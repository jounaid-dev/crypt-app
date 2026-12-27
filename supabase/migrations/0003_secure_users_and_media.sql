-- =============================================================================
-- 0003: lock down public.users, repair account lookups, fix admin media access
-- =============================================================================
-- Run ONCE in the Supabase SQL Editor, after 0002_admin_unlock_status.sql.
-- Safe to run again: every step is idempotent.
--
-- Existing objects that this migration leaves alone:
--   * function is_current_user_admin()
--   * storage policy admin_read_screenshots
--   * trigger protect_user_flags on public.users
--   * RLS and existing policies on public.admin_access (step 6 only makes
--     sure RLS is on and revokes client table access; it creates no policy).
--   * any other policy on public.users: step 4 drops only the four policies
--     named users_*_own that this migration creates.
--
-- What this fixes:
--   1. password_hash is no longer readable by any client, and existing hashes
--      are cleared. Login uses Supabase Auth, so nothing needs the hash.
--   2. encrypted_identity is readable only by the signed-in owner (through a
--      view/RPC that filters on auth.uid()). It is never exposed to other users
--      or anonymous clients.
--   3. Clients can no longer promote themselves to admin/premium by updating
--      their own row: those columns are not writable by the authenticated role.
--   4. username_exists() and get_my_identity() let signup and new-device login
--      work even though direct table reads are limited to your own row.
--   5. admin_access is no longer readable or writable by clients.
--   6. admin_signed_url() returns the real URL string, not a JSON object.
--   7. A user can delete their own account row again.
--   8. auth_user_id is backfilled case-insensitively (Supabase Auth lowercases
--      the synthetic email), and the unique index matches ON CONFLICT.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Fix the unique index used by the app's upsert(onConflict: auth_user_id)
-- -----------------------------------------------------------------------------
drop index if exists public.users_auth_user_id_idx;
create unique index users_auth_user_id_idx
  on public.users (auth_user_id);

-- -----------------------------------------------------------------------------
-- 2. Backfill auth_user_id for legacy rows, case-insensitively and safely
-- -----------------------------------------------------------------------------
with picks as (
  select distinct on (a.id)
         u.ctid as row_ctid,
         a.id as auth_id
    from public.users u
    join auth.users a
      on a.email = lower(u.username) || '@crypt.invalid'
   where u.auth_user_id is null
     and not exists (
       select 1 from public.users x where x.auth_user_id = a.id
     )
   order by a.id,
            (u.is_admin::int + u.is_premium::int) desc,
            u.created_at desc,
            u.ctid desc
)
update public.users u
   set auth_user_id = p.auth_id
  from picks p
 where u.ctid = p.row_ctid;

-- -----------------------------------------------------------------------------
-- 3. Password hashes are no longer stored or readable
-- -----------------------------------------------------------------------------
alter table public.users
  alter column password_hash drop not null;

update public.users
   set password_hash = null
 where password_hash is not null;

-- -----------------------------------------------------------------------------
-- 4. Row level security and column privileges on public.users
-- -----------------------------------------------------------------------------
alter table public.users enable row level security;

-- Drop only our own policies. Do not touch other policies on this table.
drop policy if exists users_select_own on public.users;
drop policy if exists users_insert_own on public.users;
drop policy if exists users_update_own on public.users;
drop policy if exists users_delete_own on public.users;

create policy users_select_own
  on public.users
  for select
  to authenticated
  using (auth_user_id = auth.uid());

create policy users_insert_own
  on public.users
  for insert
  to authenticated
  with check (auth_user_id = auth.uid());

create policy users_update_own
  on public.users
  for update
  to authenticated
  using (auth_user_id = auth.uid())
  with check (auth_user_id = auth.uid());

create policy users_delete_own
  on public.users
  for delete
  to authenticated
  using (auth_user_id = auth.uid());

-- Start from nothing, then grant only what the app needs.
revoke all on table public.users from anon, authenticated;

-- Readable columns. password_hash and encrypted_identity are deliberately
-- absent: the encrypted backup is served only for the signed-in owner by
-- get_my_identity() and user_public_identity below.
grant select (
  username,
  public_id,
  public_key,
  public_signing_key,
  password_salt,
  auth_user_id,
  is_premium,
  is_banned,
  banned_reason,
  is_admin,
  created_at
) on table public.users to authenticated;

-- Writable columns on signup. Admin/premium/ban flags cannot be set here.
-- password_hash stays allowed for older app builds; new builds do not send it.
grant insert (
  username,
  public_id,
  public_key,
  public_signing_key,
  encrypted_identity,
  password_salt,
  password_hash,
  auth_user_id
) on table public.users to authenticated;

grant update (
  username,
  public_id,
  public_key,
  public_signing_key,
  encrypted_identity,
  password_salt,
  password_hash
) on table public.users to authenticated;

grant delete on table public.users to authenticated;

-- -----------------------------------------------------------------------------
-- 5. Owner-only identity backup + public username availability check
-- -----------------------------------------------------------------------------
drop view if exists public.user_public_identity;

-- Kept for compatibility with older builds. Runs with the owner's rights and
-- filters to auth.uid(), so it returns only the caller's own row and never
-- password_hash.
create view public.user_public_identity as
  select username,
         public_id,
         public_key,
         public_signing_key,
         encrypted_identity,
         password_salt
    from public.users
   where auth_user_id = auth.uid();

revoke all on public.user_public_identity from public, anon;
grant select on public.user_public_identity to authenticated;

create or replace function public.get_my_identity()
returns table (
  username text,
  public_id text,
  public_key text,
  public_signing_key text,
  encrypted_identity text,
  password_salt text
)
language sql
stable
security definer
set search_path = public, extensions
as $$
  select u.username,
         u.public_id,
         u.public_key,
         u.public_signing_key,
         u.encrypted_identity,
         u.password_salt
    from public.users u
   where u.auth_user_id = auth.uid();
$$;

revoke all on function public.get_my_identity() from public, anon;
grant execute on function public.get_my_identity() to authenticated;

create or replace function public.username_exists(check_username text)
returns boolean
language sql
stable
security definer
set search_path = public, extensions
as $$
  select exists (
    select 1
      from public.users u
     where lower(u.username) = lower(btrim(coalesce(check_username, '')))
  );
$$;

revoke all on function public.username_exists(text) from public;
grant execute on function public.username_exists(text) to anon, authenticated;

-- -----------------------------------------------------------------------------
-- 6. admin_access is server-only
-- -----------------------------------------------------------------------------
-- RLS may already be enabled. This is a no-op in that case and does not
-- create, change or drop any policy on admin_access.
alter table public.admin_access enable row level security;
revoke all on table public.admin_access from anon, authenticated;

-- -----------------------------------------------------------------------------
-- 7. admin_signed_url returns the real signed path/URL, not a JSON blob
-- -----------------------------------------------------------------------------
create or replace function public.admin_signed_url(
  bucket_id text,
  object_path text
)
returns text
language plpgsql
stable
security definer
set search_path = public, extensions
as $$
declare
  v_result jsonb;
begin
  if not public.is_admin() then
    raise exception 'not authorised';
  end if;

  if bucket_id not in ('report-screenshots', 'payment-proofs') then
    raise exception 'invalid bucket: %', bucket_id;
  end if;

  v_result := storage.create_signed_url(bucket_id, object_path, 300);

  if v_result ? 'signedURL' then
    return v_result ->> 'signedURL';
  elsif v_result ? 'signedUrl' then
    return v_result ->> 'signedUrl';
  end if;

  return trim(both '"' from v_result::text);
end;
$$;

revoke all on function public.admin_signed_url(text, text) from public;
grant execute on function public.admin_signed_url(text, text) to authenticated;

-- =============================================================================
-- End of migration
-- =============================================================================
