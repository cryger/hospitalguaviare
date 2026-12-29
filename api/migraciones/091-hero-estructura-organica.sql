-- 091-hero-estructura-organica.sql
-- Imagen de portada (hero) de la página 1.2 Estructura orgánica - Organigrama.
UPDATE cms_paginas
SET imagen_hero = '/assets/img/paginas/estructura-organica.jpg'
WHERE slug = 'estructura-organica-organigrama';
