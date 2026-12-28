-- 079 · Portada Misión y visión v3 (más aire arriba, sin cortar cabezas). Idempotente.
SET NAMES utf8mb4; SET time_zone = '+00:00';
UPDATE cms_multimedia SET url = '/assets/img/paginas/mision-vision-v3.jpg', nombre = 'mision-vision-v3.jpg'
 WHERE url IN ('/assets/img/paginas/mision-vision.jpg', '/assets/img/paginas/mision-vision-v2.jpg');
