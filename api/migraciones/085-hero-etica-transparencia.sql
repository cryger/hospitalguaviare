-- 085 · Hero (imagen de portada) de la página Ética y transparencia. Idempotente.
-- La columna imagen_hero se crea en 082; aquí se asigna y se marca como vertical.
SET NAMES utf8mb4; SET time_zone = '+00:00';

SET @existe := (SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cms_paginas' AND COLUMN_NAME = 'imagen_hero_vertical');
SET @sql := IF(@existe = 0,
  'ALTER TABLE cms_paginas ADD COLUMN imagen_hero_vertical TINYINT(1) NOT NULL DEFAULT 0 AFTER imagen_hero',
  'DO 0');
PREPARE st FROM @sql; EXECUTE st; DEALLOCATE PREPARE st;

UPDATE cms_paginas
   SET imagen_hero = '/assets/img/paginas/etica-y-transparencia-v2.jpg', imagen_hero_vertical = 1
 WHERE slug = 'etica-y-transparencia';
