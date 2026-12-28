-- 085 · Hero (imagen de portada) de la página Ética y transparencia. Idempotente.
-- La columna imagen_hero se crea en 082; aquí solo se asigna.
SET NAMES utf8mb4; SET time_zone = '+00:00';
UPDATE cms_paginas SET imagen_hero = '/assets/img/paginas/etica-y-transparencia-v3.jpg'
 WHERE slug = 'etica-y-transparencia';
