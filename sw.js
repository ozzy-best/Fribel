// Fribel: gör att appen kan öppnas utan internet. Appens filer sparas vid första besöket,
// därefter nätet först (så uppdateringar syns direkt) med sparad kopia som reserv.
const C = "fribel-v3", SHELL = ["./", "index.html", "manifest.json", "icon-192.png", "icon-512.png", "apple-touch-icon.png", "favicon-64.png", "integritet.html", "villkor.html", "radera-konto.html", "sida.css", "sida.js"];
self.addEventListener("install", e => { e.waitUntil(caches.open(C).then(c => Promise.all(SHELL.map(u => c.add(u).catch(() => {})))).then(() => self.skipWaiting())); });
self.addEventListener("activate", e => e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== C).map(k => caches.delete(k)))).then(() => self.clients.claim())));
self.addEventListener("fetch", e => {
  const r = e.request, u = new URL(r.url);
  if (r.method !== "GET" || /supabase\.(co|in)$/.test(u.hostname)) return; // inloggning och data cachas aldrig
  e.respondWith(
    fetch(r).then(res => { if (res.ok || res.type === "opaque") { const cp = res.clone(); caches.open(C).then(c => c.put(r, cp)); } return res; })
      .catch(() => caches.match(r, {ignoreSearch: true}).then(m => m || (r.mode === "navigate" ? caches.match("index.html").then(x => x || caches.match("./")) : null)).then(m => m || Response.error()))
  );
});
