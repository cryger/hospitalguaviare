-- 092-hero-mision-vision-v5.sql
-- Reemplaza la imagen de portada (hero) de Misión y visión por la nueva foto del equipo.
UPDATE cms_paginas
SET imagen_hero = '/assets/img/paginas/mision-vision-v5.png'
WHERE slug = 'mision-vision-funciones-y-deberes';
