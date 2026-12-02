-- =====================================================================
-- 067 · Cotizaciones nuevas del portal anterior (noviembre 2026)
--  Invitaciones a cotizar vigentes agregadas tras la migración 065:
--   · Compraventa de manillas para la identificación de pacientes (20-nov).
--   · Compraventa y adquisición de menaje y elementos de cocina para el
--     servicio de alimentación (12-nov).
--  Reutiliza los PDF del servidor anterior. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Compraventa de manillas para la identificación de pacientes',
       'La E.S.E. Hospital San José del Guaviare requiere contratar la compraventa de manillas para la identificación de pacientes. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/2.%20INVITACION%20A%20COTIZAR%20DE%20MANILLAS.pdf',
       'Invitación a presentar cotización - Manillas para identificación de pacientes.pdf',
       '2026-11-20 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/2.%20INVITACION%20A%20COTIZAR%20DE%20MANILLAS.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Compraventa y adquisición de menaje y elementos de cocina para el servicio de alimentación',
       'La E.S.E. Hospital San José del Guaviare requiere contratar la compraventa y adquisición de menaje y elementos de cocina para el servicio de alimentación. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/3.%20INVITACION%20A%20COTIZAER%20-%20MENAJE.pdf',
       'Invitación a presentar cotización - Menaje y elementos de cocina.pdf',
       '2026-11-12 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/3.%20INVITACION%20A%20COTIZAER%20-%20MENAJE.pdf');
