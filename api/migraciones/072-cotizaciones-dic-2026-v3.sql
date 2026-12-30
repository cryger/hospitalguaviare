-- =====================================================================
-- 072 · Cotizaciones nuevas del portal anterior (diciembre 2026 · v3)
--  Invitaciones a cotizar publicadas tras la migración 071 (04 a 30-dic),
--  que aún no estaban en SQL. Reutiliza los PDF del servidor anterior. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Servicio de conectividad a internet - vigencia 2027',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el servicio de conectividad a internet para la institución, vigencia 2027. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20COT%20INTERNET%20SATELITAL%20Y%20DEDICADO.pdf',
       'Invitación a presentar cotización - Conectividad a internet 2027.pdf',
       '2026-12-30 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20COT%20INTERNET%20SATELITAL%20Y%20DEDICADO.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Suministro de combustibles y lubricantes para el parque automotor - vigencia 2027',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el suministro de combustibles y lubricantes para el parque automotor destinado a las actividades asistenciales y administrativas de apoyo institucional, vigencia 2027. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20COT%20LUBRICANTES%20PARQUE%20AUTOMOTOR.pdf',
       'Invitación a presentar cotización - Combustibles y lubricantes 2027.pdf',
       '2026-12-29 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20COT%20LUBRICANTES%20PARQUE%20AUTOMOTOR.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Actualización, mantenimiento y soporte técnico del software Dinámica Gerencial Hospitalaria - vigencia 2027',
       'La E.S.E. Hospital San José del Guaviare requiere contratar la actualización, mantenimiento y soporte técnico del software Dinámica Gerencial Hospitalaria, brindado de manera remota o a distancia, vigencia 2027. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20ACTUALIZACION%20DINAMICA.pdf',
       'Invitación a presentar cotización - Software Dinámica Gerencial 2027.pdf',
       '2026-12-28 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INV%20ACTUALIZACION%20DINAMICA.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Suministro de gases medicinales y recarga de cilindros - vigencia 2027',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el suministro de gases medicinales y recargas de cilindros con oxígeno gaseoso medicinal, aire medicinal comprimido, nitrógeno y dióxido de carbono (CO2) de calidad medicinal, vigencia 2027. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACI%C3%93N%20A%20COTIZAR%20GASES%20MEDICINALES-2027.pdf',
       'Invitación a cotizar - Gases medicinales 2027.pdf',
       '2026-12-15 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACI%C3%93N%20A%20COTIZAR%20GASES%20MEDICINALES-2027.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Adquisición de un detector digital (flat panel) para radiografías',
       'La E.S.E. Hospital San José del Guaviare requiere contratar la adquisición de un detector digital (flat panel) para radiografías. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/COT%20DETECTOR%20DIGITAL%20(FLAT%20PANEL).pdf',
       'Invitación a presentar cotización - Detector digital (flat panel).pdf',
       '2026-12-04 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/COT%20DETECTOR%20DIGITAL%20(FLAT%20PANEL).pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Adquisición de una (1) ambulancia de transporte asistencial medicalizado terrestre (TAM)',
       'La E.S.E. Hospital San José del Guaviare requiere contratar la adquisición de una (1) ambulancia de transporte asistencial medicalizado terrestre (TAM) para la institución. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/COT%20ADQUISICI%C3%93N%20DE%20UNA%20(1)%20AMBULANCIA.pdf',
       'Invitación a presentar cotización - Ambulancia TAM.pdf',
       '2026-12-04 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/COT%20ADQUISICI%C3%93N%20DE%20UNA%20(1)%20AMBULANCIA.pdf');

INSERT INTO cms_cotizaciones (titulo, descripcion, dependencia, documento_url, documento_nombre, fecha_publicacion, estado, migrado_de)
SELECT 'Mantenimiento preventivo y correctivo del sistema de seguridad y videovigilancia IP y su ampliación en fibra óptica',
       'La E.S.E. Hospital San José del Guaviare requiere contratar el mantenimiento preventivo y correctivo del sistema de seguridad y videovigilancia IP existente y su ampliación con infraestructura en fibra óptica. Consulte en el documento las especificaciones técnicas, los requisitos habilitantes y las condiciones para presentar su cotización.',
       'Subgerencia Administrativa y Financiera',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACI%C3%93N%20A%20PRESENTA%20A%20COTIZAR%20EL%20MANTENIMIENTO%20PREVENTIVO%20Y%20CORRECTIVO%20DEL%20SISTEMA%20DE%20SEGURI.pdf',
       'Invitación a presentar cotización - Videovigilancia IP y fibra óptica.pdf',
       '2026-12-04 12:00:00', 'publicada', 'esehospitalguaviare.gov.co/invitaciones-a-presentar-propuestas-cotizacion'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_cotizaciones WHERE documento_url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INVITACI%C3%93N%20A%20PRESENTA%20A%20COTIZAR%20EL%20MANTENIMIENTO%20PREVENTIVO%20Y%20CORRECTIVO%20DEL%20SISTEMA%20DE%20SEGURI.pdf');

