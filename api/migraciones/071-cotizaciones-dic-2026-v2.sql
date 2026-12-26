-- =====================================================================
-- 071 · Cotizaciones nuevas del portal anterior (diciembre 2026 · v2)
--  Invitaciones a cotizar vigentes publicadas tras la migración 070:
--   · Servicio de vigilancia y seguridad privada 24 h - vigencia 2027
--     (Subgerencia Administrativa y Financiera · 22-dic).
--   · Recolección, transporte, disposición final e incineración de los
--     residuos sólidos hospitalarios (Subgerencia Administrativa y
--     Financiera · 22-dic).
--   · Admisión, tratamiento, transporte y distribución de correspondencia
--     - vigencia 2027 (Subgerencia Administrativa y Financiera · 21-dic).
--  Reutiliza los PDF del servidor anterior. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Servicio de vigilancia y seguridad privada 24 horas - vigencia 2027',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el servicio de vigilancia y seguridad privada las 24 horas del día, incluyendo sábados, domingos y festivos, para la vigencia 2027. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACION%20A%20PRESENTAR%20COTIZACIONES%202027.pdf',
       'Invitación a presentar cotización - Vigilancia y seguridad privada 2027.pdf',
       '2026-12-22 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACION%20A%20PRESENTAR%20COTIZACIONES%202027.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Servicio de recolección, transporte, disposición final e incineración de los residuos sólidos hospitalarios',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el servicio de recolección, transporte, disposición final e incineración de los residuos sólidos hospitalarios generados en la institución. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACION%20A%20PRESENTAR%20COTIZACION%20AMBIENTAR%202027.pdf',
       'Invitación a presentar cotización - Residuos sólidos hospitalarios 2027.pdf',
       '2026-12-22 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACION%20A%20PRESENTAR%20COTIZACION%20AMBIENTAR%202027.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Servicio de admisión, tratamiento, transporte y distribución de correspondencia - vigencia 2027',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el servicio de admisión, tratamiento, transporte y distribución de correspondencia de la entidad para la vigencia 2027. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/2.INVITACION%20A%20PRESENTAR%20COTIZACION%20CORRESPONDENCIA%202027.pdf',
       'Invitación a presentar cotización - Servicio de correspondencia 2027.pdf',
       '2026-12-21 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/2.INVITACION%20A%20PRESENTAR%20COTIZACION%20CORRESPONDENCIA%202027.pdf');
