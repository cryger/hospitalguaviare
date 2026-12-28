-- =====================================================================
-- 078 · Portada de Misión y visión: versión recortada (sin techo). Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';
UPDATE cms_multimedia SET url = '/assets/img/paginas/mision-vision-v2.jpg', nombre = 'mision-vision-v2.jpg'
 WHERE url = '/assets/img/paginas/mision-vision.jpg';
