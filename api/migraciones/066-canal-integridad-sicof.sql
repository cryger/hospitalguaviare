-- =====================================================================
-- 066 · «Canal anticorrupción – SICOF» → «Canal de Integridad – SICOF»
--  Renombra el enlace del menú (Nuestro Hospital) y actualiza su
--  descripción para incluir el soborno, en línea con el formulario SICOF.
--  No cambia el slug ni el destino (/sicof). Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

UPDATE cms_paginas
   SET titulo = 'Canal de Integridad – SICOF',
       descripcion = 'Subsistema del Riesgo de Corrupción, Opacidad, Fraude y Soborno: cómo reportar una conducta posiblemente irregular.',
       actualizado_en = NOW()
 WHERE slug = 'canal-anticorrupcion-sicof'
   AND titulo <> 'Canal de Integridad – SICOF';
