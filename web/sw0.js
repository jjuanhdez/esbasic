const CACHE_NAME = 'esbasic-wasm-v0.9.5';
const OFFLINE_URL = '/esbasic/web/offline.html';

// Lista de archivos esenciales que se guardarán para uso sin conexión
const ASSETS_TO_CACHE = [
  '/esbasic/web/index.html',
  '/esbasic/web/ide.html',
  '/esbasic/web/referencia.html',
  '/esbasic/web/offline.html',
  '/favicon.svg',
  '/esbasic/web/style.css',
  '/esbasic/web/app.js',
  '/esbasic/web/script.js',
  '/esbasic/web/esbasic.js',
  '/esbasic/web/esbasic.wasm',
  '/esbasic/chrome/manifest.json',
  '/esbasic/chrome/icon-192.png',
  '/esbasic/chrome/icon-512.png'
];

// Instalación: descarga y guarda los archivos en caché
self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then((cache) => Promise.all(
        ASSETS_TO_CACHE.map((url) =>
          cache.add(url).catch((err) => console.warn('No cacheado:', url, err))
        )
      ))
      .then(() => self.skipWaiting())
  );
});

// Activación: limpia cachés de versiones anteriores
self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(
        keys.filter((key) => key !== CACHE_NAME).map((key) => caches.delete(key))
      ))
      .then(() => self.clients.claim())
  );
});

// Intercepción de peticiones: sirve desde caché primero y actualiza en segundo plano
self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request).then((cached) => {
      if (cached) return cached;

      return fetch(event.request)
        .then((response) => {
          if (response && response.status === 200 && response.type === 'basic') {
            const copy = response.clone();
            caches.open(CACHE_NAME).then((cache) => cache.put(event.request, copy));
          }
          return response;
        })
        .catch(() => {
          if (event.request.mode === 'navigate') {
            return caches.match(OFFLINE_URL);
          }
        });
    })
  );
});