-- 082 · Hero (imagen de portada) de la página Talento humano. Idempotente.
SET NAMES utf8mb4; SET time_zone = '+00:00';

-- Agrega la columna imagen_hero a cms_paginas solo si no existe.
SET @existe := (SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cms_paginas' AND COLUMN_NAME = 'imagen_hero');
SET @sql := IF(@existe = 0,
  'ALTER TABLE cms_paginas ADD COLUMN imagen_hero VARCHAR(500) NULL AFTER estado',
  'DO 0');
PREPARE st FROM @sql; EXECUTE st; DEALLOCATE PREPARE st;

UPDATE cms_paginas SET imagen_hero = '/assets/img/paginas/talento-humano.jpg'
 WHERE slug = 'talento-humano';
