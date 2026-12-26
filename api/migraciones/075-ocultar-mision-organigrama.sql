-- =====================================================================
-- 075 · Ocultar tarjetas 1.1 (Misión/visión) y 1.2 (Organigrama) de
--        "Información de la entidad". No se despublican: siguen accesibles
--        por enlace directo desde "Nuestro hospital". Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

UPDATE cms_paginas SET visible_en_menu = 0
 WHERE slug IN ('mision-vision-funciones-y-deberes', 'estructura-organica-organigrama');
