-- =============================================================================
-- 0004: secure public identity lookup for adding contacts by username
-- =============================================================================
-- Run ONCE in the Supabase SQL Editor, after 0003_secure_users_and_media.sql.
-- Safe to run again: every step is idempotent.
--
-- public.users is readable only for the signed-in owner's own row. A client
-- still needs the public encryption and signing keys of another account to
-- start a chat. This function returns only those public keys, never
-- password_hash, encrypted_identity, password_salt or account flags.
-- =============================================================================

create or replace function public.get_public_identity(
  lookup_username text
)
returns table (
  username text,
  public_key text,
  public_signing_key text
)
language sql
stable
security definer
set search_path = public, extensions
as $$
  select u.username,
         u.public_key,
         u.public_signing_key
    from public.users u
   where lower(u.username) = lower(btrim(coalesce(lookup_username, '')))
     and coalesce(u.is_banned, false) = false
   limit 1;
$$;

revoke all on function public.get_public_identity(text) from public, anon;
grant execute on function public.get_public_identity(text) to authenticated;
