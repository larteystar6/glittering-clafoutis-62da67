const CACHE_NAME = 'fabric-shop-v1-forever';
const urlsToCache = [
  './',
  './index.html',
  './manifest.json',
  './image/fabric1.jpg',
  './image/fabric2.jpg',
  './image/fabric3.jpg',
  './image/fabric4.webp',
  './image/fabric5.jpg',
  './image/fabric6.webp',
  './image/fabric7.webp',
  './image/fabric8.jpg',
  './image/fabric9.avif',
  './image/fabric10.webp',
  './image/fabric11.webp',
  './image/fabric12.webp',
  './image/fabric13.jpg',
  './image/fabric14.webp',
  './image/fabric15.webp',
  './image/fabric16.webp',
  './image/fabric17.webp',
  './image/fabric18.webp',
  './image/fabric19.jpg',
  './image/fabric20.jpg',
  './image/fabric21.webp',
  './image/fabric22.webp',
  './image/fabric23.webp',
  './image/fabric24.webp',
  './image/fabric25.webp',
  './image/fabric26.webp',
  './image/fabric27.webp',
  './image/fabric28.webp',
  './image/fabric29.webp',
  './image/fabric30.webp',
  './image/fabric31.webp',
  './image/fabric32.webp',
  './image/fabric33.webp',
  './image/fabric34.webp'
  // Add placeholder.png later
];

// Install: Cache all
self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => cache.addAll(urlsToCache))
  );
  self.skipWaiting();
});

// Fetch: Network-first, fallback to cache, infinite stale-while-revalidate
self.addEventListener('fetch', event => {
  event.respondWith(
    fetch(event.request).catch(() => {
      return caches.match(event.request);
    })
  );
});

// Activate: Cleanup old caches
self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys().then(cacheNames => {
      return Promise.all(
        cacheNames.map(cacheName => {
          if (cacheName !== CACHE_NAME) {
            return caches.delete(cacheName);
          }
        })
      );
    })
  );
  self.clients.claim();
});
