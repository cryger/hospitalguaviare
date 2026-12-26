-- =====================================================================
-- 072 · Actualización de imágenes del Portafolio de servicios (dic 2026)
--  Reemplaza las fotos de los servicios por las nuevas, alojadas ahora en
--  el propio portal (public/assets/img/servicios), en vez del servidor
--  anterior. Repunta las 4 que ya tenían imagen y asigna imagen a 4
--  servicios que no tenían:
--    · Consulta externa, Urgencias, Hospitalización, Cirugía  (reemplazo)
--    · Atención del parto (UMI), UCIM, Trabajo social,
--      Terapia física y respiratoria                           (nuevas)
--  Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

-- 1) Servicios que YA tenían imagen: reemplazar la URL por la versión local
UPDATE cms_multimedia SET url = '/assets/img/servicios/servicio-consulta-externa.jpg', nombre = 'servicio-consulta-externa.jpg', mime = 'image/jpeg',
       alt = 'Médica auscultando a un bebé en el consultorio de consulta externa.'
 WHERE url = 'https://esehospitalguaviare.gov.co/resourses/imgServicios/consulta.jpeg';

UPDATE cms_multimedia SET url = '/assets/img/servicios/servicio-urgencias.jpg', nombre = 'servicio-urgencias.jpg', mime = 'image/jpeg',
       alt = 'Equipo asistencial y conductores junto a la ambulancia del servicio de urgencias.'
 WHERE url = 'https://esehospitalguaviare.gov.co/resourses/imgServicios/urgencias.jpg';

UPDATE cms_multimedia SET url = '/assets/img/servicios/servicio-hospitalizacion.jpg', nombre = 'servicio-hospitalizacion.jpg', mime = 'image/jpeg',
       alt = 'Personal de enfermería en el área de hospitalización con una camilla.'
 WHERE url = 'https://esehospitalguaviare.gov.co/resourses/imgServicios/hospitalizados.jpeg';

UPDATE cms_multimedia SET url = '/assets/img/servicios/servicio-cirugia.jpg', nombre = 'servicio-cirugia.jpg', mime = 'image/jpeg',
       alt = 'Equipo quirúrgico realizando una cirugía laparoscópica en sala de cirugía.'
 WHERE url = 'https://esehospitalguaviare.gov.co/resourses/imgServicios/cirugia.jpeg';

-- 2) Servicios que NO tenían imagen: crear multimedia local (idempotente) y asignarla

-- Atención del parto (Unidad Materno Infantil)
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'servicio-atencion-del-parto.jpg', '/assets/img/servicios/servicio-atencion-del-parto.jpg', 'imagen', 'image/jpeg',
       'Atención del parto', 'Personal de enfermería del área materno infantil sosteniendo a dos recién nacidos.', 'actualización imágenes de servicios (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-atencion-del-parto.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-atencion-del-parto.jpg')
 WHERE p.slug = 'portafolio-de-servicios' AND e.slug = 'atencion-del-parto';

-- Unidad de Cuidados Intermedios (UCIM)
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'servicio-unidad-cuidados-intermedios.jpg', '/assets/img/servicios/servicio-unidad-cuidados-intermedios.jpg', 'imagen', 'image/jpeg',
       'Unidad de Cuidados Intermedios (UCIM)', 'Médico revisando una ecografía en la Unidad de Cuidados Intermedios.', 'actualización imágenes de servicios (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-unidad-cuidados-intermedios.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-unidad-cuidados-intermedios.jpg')
 WHERE p.slug = 'portafolio-de-servicios' AND e.slug = 'unidad-de-cuidados-intermedios';

-- Trabajo social
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'servicio-trabajo-social.jpg', '/assets/img/servicios/servicio-trabajo-social.jpg', 'imagen', 'image/jpeg',
       'Trabajo social', 'Equipo de trabajo social acompañando a una paciente hospitalizada.', 'actualización imágenes de servicios (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-trabajo-social.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-trabajo-social.jpg')
 WHERE p.slug = 'portafolio-de-servicios' AND e.slug = 'trabajo-social';

-- Terapia física y respiratoria (imagen "Apoyo diagnóstico")
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'servicio-terapia-fisica-respiratoria.jpg', '/assets/img/servicios/servicio-terapia-fisica-respiratoria.jpg', 'imagen', 'image/jpeg',
       'Terapia física y respiratoria', 'Profesional aplicando terapia respiratoria a un paciente pediátrico.', 'actualización imágenes de servicios (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-terapia-fisica-respiratoria.jpg');
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id
   SET e.imagen_destacada_id = (SELECT MIN(id) FROM cms_multimedia WHERE url = '/assets/img/servicios/servicio-terapia-fisica-respiratoria.jpg')
 WHERE p.slug = 'portafolio-de-servicios' AND e.slug = 'terapia-fisica-y-respiratoria';
