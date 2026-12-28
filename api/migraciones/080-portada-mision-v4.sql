-- 080 · Portada Misión y visión apaisada (banner ~2:1). Idempotente.
SET NAMES utf8mb4; SET time_zone = '+00:00';
UPDATE cms_multimedia SET url = '/assets/img/paginas/mision-vision-v4.jpg', nombre = 'mision-vision-v4.jpg'
 WHERE url IN ('/assets/img/paginas/mision-vision.jpg','/assets/img/paginas/mision-vision-v2.jpg','/assets/img/paginas/mision-vision-v3.jpg');
