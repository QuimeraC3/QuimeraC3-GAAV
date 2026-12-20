/* Patlānāxōlōmeh · edición pública · service worker (v75)
   La página se pide primero a la red (para recibir siempre la versión nueva) y, sin conexión, sale de la caché.
   Texturas, música, modelos y Three.js se guardan al usarse: después el juego abre aunque no haya internet. */
const C = 'patla-v75';
const SHELL = ['./', 'index.html', 'manifest.webmanifest', 'icono-192.png', 'icono-512.png'];
self.addEventListener('install', (e) => { e.waitUntil(caches.open(C).then((c) => c.addAll(SHELL)).then(() => self.skipWaiting())); });
self.addEventListener('activate', (e) => { e.waitUntil(caches.keys().then((ks) => Promise.all(ks.filter((k) => k.startsWith('patla-') && k !== C).map((k) => caches.delete(k)))).then(() => self.clients.claim())); });
self.addEventListener('fetch', (e) => {
  const r = e.request; if (r.method !== 'GET') return; const u = new URL(r.url);
  if (/firestore|googleapis\.com\/identitytoolkit|smn\.conagua|api\./.test(u.href)) return;
  if (r.mode === 'navigate') { e.respondWith(fetch(r).then((res) => { const cp = res.clone(); caches.open(C).then((c) => c.put('index.html', cp)); return res; }).catch(() => caches.match('index.html'))); return; }
  if (u.origin !== location.origin && !/cdn\.jsdelivr\.net|fonts\.(googleapis|gstatic)\.com/.test(u.host)) return;
  if (r.headers.get('range')) return;
  e.respondWith(caches.open(C).then((c) => c.match(r).then((hit) => { const net = fetch(r).then((res) => { if (res.ok && res.status === 200) c.put(r, res.clone()); return res; }).catch(() => hit); return hit || net; })));
});
