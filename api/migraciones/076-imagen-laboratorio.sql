-- =====================================================================
-- 076 · Imagen del servicio de Laboratorio clínico (dic 2026). Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'servicio-laboratorio-clinico.jpg', '/assets/img/servicios/servicio-laboratorio-clinico.jpg', 'imagen', 'image/jpeg',
       'Laboratorio clínico', 'Profesional de laboratorio tomando una muestra de sangre a un paciente.', 'actualización imágenes de servicios (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-laboratorio-clinico.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-laboratorio-clinico.jpg')
 WHERE p.slug = 'portafolio-de-servicios' AND e.slug = 'laboratorio-clinico';
