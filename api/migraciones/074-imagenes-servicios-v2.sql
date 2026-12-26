-- =====================================================================
-- 074 · Imágenes de Trabajo social y SIAU (dic 2026)
--  Asigna foto a dos servicios del Portafolio:
--    · Trabajo social  → nueva foto de acompañamiento (reemplaza la anterior)
--    · SIAU            → foto del punto de atención al usuario (nueva)
--  Imágenes locales en el portal. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

-- Trabajo social: repuntar su imagen a la nueva
UPDATE cms_multimedia SET url = '/assets/img/servicios/servicio-trabajo-social-2.jpg', nombre = 'servicio-trabajo-social-2.jpg',
       alt = 'Trabajadora social acompañando a una paciente con su documentación en el hospital.'
 WHERE url = '/assets/img/servicios/servicio-trabajo-social.jpg';

-- SIAU: crear multimedia local (idempotente) y asignarla
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'servicio-siau.jpg', '/assets/img/servicios/servicio-siau.jpg', 'imagen', 'image/jpeg',
       'Servicio de Información y Atención al Usuario (SIAU)', 'Funcionaria del SIAU orientando a una usuaria en el punto de atención al ciudadano.', 'actualización imágenes de servicios (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-siau.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-siau.jpg')
 WHERE p.slug = 'portafolio-de-servicios' AND e.slug = 'servicio-de-informacion-y-atencion-al-usuario';
