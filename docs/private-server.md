# Private TURN relay and signaling server

CRYPT works with no setup: free STUN servers and the public signaling server.
Calls can still fail on mobile data or strict Wi-Fi because direct connections
are blocked there. This guide shows how to add your own TURN relay, and how to
point the app at your own signaling server.

The app has both options in **Settings → Calls and connection**.

## 1. Optional TURN relay (helps calls on mobile data)

A TURN server relays call audio and video when two phones cannot connect
directly. The relay sees only encrypted WebRTC packets. It cannot listen to
the call.

You need a small server with a public IP (a low-cost VPS is enough) and a
domain name if you want TLS (`turns:`). A domain and a free certificate from
Let's Encrypt are the usual choice. Prices change, so pick your own provider.

### Install coturn on the server

```bash
sudo apt update
sudo apt install -y coturn
```

Edit `/etc/turnserver.conf`:

```conf
listening-port=3478
tls-listening-port=5349
min-port=49152
max-port=65535

realm=crypt.example.com
server-name=crypt.example.com
lt-cred-mech
user=crypt:CHANGE_THIS_TO_A_LONG_PASSWORD

# TLS (optional but recommended for mobile networks)
cert=/etc/letsencrypt/live/crypt.example.com/fullchain.pem
pkey=/etc/letsencrypt/live/crypt.example.com/privkey.pem

fingerprint
no-cli
no-multicast-peers
no-loopback-peers

# Do not relay to private or local addresses
denied-peer-ip=0.0.0.0-0.255.255.255
denied-peer-ip=10.0.0.0-10.255.255.255
denied-peer-ip=100.64.0.0-100.127.255.255
denied-peer-ip=127.0.0.0-127.255.255.255
denied-peer-ip=169.254.0.0-169.254.255.255
denied-peer-ip=172.16.0.0-172.31.255.255
denied-peer-ip=192.168.0.0-192.168.255.255
```

Enable the service in `/etc/default/coturn` (`TURNSERVER_ENABLED=1` if your
package uses it), then start it:

```bash
sudo systemctl enable --now coturn
```

Open these ports in the server firewall or cloud security group:

- TCP and UDP 3478
- TCP and UDP 5349 (only if you use `turns:`)
- TCP and UDP 49152-65535

### Enter it in the app

**Settings → Calls and connection → TURN server**

- Turn on **Use a TURN relay**.
- Server address (comma or space separated for several):
  `turn:your-domain.example:3478,turns:your-domain.example:5349?transport=tcp`
- Username: the user you wrote in `user=...` (in the example, `crypt`).
- Password: the password from the same line.

Press Save. The app now offers both the free STUN servers and your TURN relay
when it creates a connection or a call. Turn the switch off at any time to go
back to STUN only.

Credentials are stored in the device's secure storage, not in the repo or the
APK.

## 2. Optional private signaling server

The signaling server passes small connection setup messages between phones:
register, conversation requests, offers, answers and ICE candidates. It does
not carry chat messages, photos, voice notes or call audio/video.

To run your own, you need a small server with Node.js, a domain, and a TLS
certificate. Any WebSocket host that supports `wss://` works.

### Minimal example (Node.js)

Save as `server.js` on your server:

```js
// Minimal CRYPT signaling relay. Run: npm install ws && node server.js
const { WebSocketServer } = require("ws");

const PORT = process.env.PORT || 8080;
const wss = new WebSocketServer({ port: PORT });

const clients = new Map(); // username -> ws
const offlineQueue = new Map(); // username -> [frame, ...]
const MAX_QUEUED = 32;

function send(ws, frame) {
  if (ws && ws.readyState === 1) ws.send(JSON.stringify(frame));
}

function deliver(target, frame) {
  const ws = clients.get(target);
  if (ws) {
    send(ws, frame);
    return;
  }
  // Keep conversation requests so a chat can start when the user returns.
  const type = frame.type;
  if (type === "conversation_request" || type === "conversation_accept" ||
      type === "conversation_reject") {
    const queue = offlineQueue.get(target) || [];
    queue.push(frame);
    while (queue.length > MAX_QUEUED) queue.shift();
    offlineQueue.set(target, queue);
  }
}

wss.on("connection", (ws) => {
  let me = null;

  ws.on("message", (raw) => {
    let frame;
    try { frame = JSON.parse(raw.toString()); } catch { return; }
    if (!frame || typeof frame !== "object") return;

    if (frame.type === "register" && typeof frame.username === "string") {
      me = frame.username;
      clients.set(me, ws);
      send(ws, { type: "blacklist_update", payload: { entries: [] } });
      const queued = offlineQueue.get(me) || [];
      offlineQueue.delete(me);
      for (const item of queued) send(ws, item);
      return;
    }

    if (frame.type === "blacklist_request") {
      // Answer probes, otherwise the app thinks the socket is dead.
      send(ws, { type: "blacklist_update", payload: { entries: [] } });
      return;
    }

    if (me && frame.sender == null) frame.sender = me;

    if (typeof frame.target === "string" && frame.target.length > 0) {
      deliver(frame.target, frame);
    }
  });

  ws.on("close", () => {
    if (me && clients.get(me) === ws) clients.delete(me);
  });
});

console.log("CRYPT signaling server on port " + PORT);
```

Put it behind a TLS reverse proxy (for example nginx or Caddy) so the address
is `wss://your-domain.example/ws`. Open only the HTTPS port to the internet.

The example has no ban list, admin panel or message history. It is enough to
test a private setup. If you later want bans, extend the `blacklist_update`
entries; the app already reads that frame.

### Enter it in the app

**Settings → Calls and connection → Signaling server**

Enter `wss://your-domain.example/ws` and press Save. The app reconnects to the
new server. Both people must use the same signaling server to find each other.

Press **Reset to default** in the same dialog to return to
`wss://crypt.fadehost.app/ws`.
