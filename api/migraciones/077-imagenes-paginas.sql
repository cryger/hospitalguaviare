-- =====================================================================
-- 077 · Portadas de páginas informativas (dic 2026)
--   · Alianza de usuarios  (Nuestro hospital)
--   · Misión y visión       (1.1 Información de la entidad)
--  Imágenes locales del portal. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

-- Alianza de usuarios
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'alianza-de-usuarios.jpg', '/assets/img/paginas/alianza-de-usuarios.jpg', 'imagen', 'image/jpeg',
       'Alianza de usuarios', 'Jornada de la Alianza de usuarios con familias de la comunidad en la E.S.E. Hospital San José del Guaviare.', 'imágenes de páginas (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/paginas/alianza-de-usuarios.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/paginas/alianza-de-usuarios.jpg')
 WHERE p.slug = 'alianza-de-usuarios';

-- Misión y visión
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'mision-vision.jpg', '/assets/img/paginas/mision-vision.jpg', 'imagen', 'image/jpeg',
       'Misión y visión', 'Equipo humano de la E.S.E. Hospital San José del Guaviare.', 'imágenes de páginas (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/paginas/mision-vision.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/paginas/mision-vision.jpg')
 WHERE p.slug = 'mision-vision-funciones-y-deberes';
