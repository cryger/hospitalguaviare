-- 083 · Slide de portada de la página Sedes y horarios (ambulancia + atención a la gestante). Idempotente.
SET NAMES utf8mb4; SET time_zone = '+00:00';

-- Agrega la columna imagenes_slide a cms_paginas solo si no existe.
SET @existe := (SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cms_paginas' AND COLUMN_NAME = 'imagenes_slide');
SET @sql := IF(@existe = 0,
  'ALTER TABLE cms_paginas ADD COLUMN imagenes_slide JSON NULL AFTER estado',
  'DO 0');
PREPARE st FROM @sql; EXECUTE st; DEALLOCATE PREPARE st;

UPDATE cms_paginas
   SET imagenes_slide = JSON_ARRAY('/assets/img/paginas/sedes-1.jpg', '/assets/img/paginas/sedes-2.jpg')
 WHERE slug = 'sedes-y-horarios';
