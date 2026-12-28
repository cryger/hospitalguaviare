-- 087 · Hero (imagen de portada) de la página Perfil epidemiológico. Idempotente.
-- La columna imagen_hero se crea en 082; aquí solo se asigna.
SET NAMES utf8mb4; SET time_zone = '+00:00';
UPDATE cms_paginas SET imagen_hero = '/assets/img/paginas/perfil-epidemiologico.jpg'
 WHERE slug = 'perfil-epidemiologico';
