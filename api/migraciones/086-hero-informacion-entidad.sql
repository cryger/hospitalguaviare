-- 086 · Hero (imagen de portada) de la página Información de la entidad. Idempotente.
-- La columna imagen_hero se crea en 082; aquí solo se asigna.
SET NAMES utf8mb4; SET time_zone = '+00:00';
UPDATE cms_paginas SET imagen_hero = '/assets/img/paginas/informacion-de-la-entidad.jpg'
 WHERE slug = 'informacion-de-la-entidad';
