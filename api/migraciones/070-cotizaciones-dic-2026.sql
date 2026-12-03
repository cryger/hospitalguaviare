-- =====================================================================
-- 070 · Cotizaciones nuevas del portal anterior (diciembre 2026)
--  Invitaciones a cotizar vigentes publicadas tras la migración 067:
--   · Servicio de renovación, soporte, actualización y mantenimiento (SAM)
--     del software del sistema integrado de gestión (Oficina de Calidad).
--   · Adquisición de equipos biomédicos, mobiliario hospitalario y
--     elementos de rehabilitación (Subgerencia Administrativa y Financiera).
--  Reutiliza los PDF del servidor anterior. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Servicio de renovación, soporte, actualización y mantenimiento (SAM) de la herramienta informática del sistema integrado de gestión',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el servicio de renovación, soporte, actualización y mantenimiento (SAM) de la herramienta informática para la administración del sistema integrado de gestión de la entidad. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Oficina de Calidad',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACION%20A%20COTIZAR%20SOFTWARE%20INSTITUCIONAL.pdf',
       'Invitación a presentar cotización - Software institucional (SAM).pdf',
       '2026-12-03 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACION%20A%20COTIZAR%20SOFTWARE%20INSTITUCIONAL.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Adquisición de equipos biomédicos, mobiliario hospitalario y elementos de rehabilitación',
       'La E.S.E. Hospital San José del Guaviare requiere contratar la adquisición de equipos biomédicos, mobiliario hospitalario y elementos de rehabilitación para la dotación de los servicios asistenciales y de apoyo de la institución. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20ADQUISICION%20DE%20EQUIPOS%20BIOMEDICOS.pdf',
       'Invitación a presentar cotización - Adquisición de equipos biomédicos.pdf',
       '2026-12-03 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20ADQUISICION%20DE%20EQUIPOS%20BIOMEDICOS.pdf');
