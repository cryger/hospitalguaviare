-- =====================================================================
-- 088 · Publicaciones nuevas del portal anterior (oct–dic 2026)
-- Origen: https://esehospitalguaviare.gov.co/publicaciones/16
-- 6 publicaciones posteriores al corte de la migración 010, como entradas
-- tipo "noticia" de la página Noticias, con su imagen destacada y su PDF.
-- Idempotente: no duplica entradas, archivos ni adjuntos ya existentes.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

-- 2026-12-04 · Comunicado No. 0176 del 4 de diciembre de 2026 e instructivo para el c
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Comunicado 0176 - jornada laboral.png', 'https://esehospitalguaviare.gov.co/resourses/archivos/img/PUBLICACION_TH.png', 'imagen', 'image/png', 'Comunicado No. 0176 del 4 de diciembre de 2026 e instructivo para el cumplimiento de la jornada laboral', 'Comunicado No. 0176 del 4 de diciembre de 2026 e instructivo para el cumplimiento de la jornada laboral', 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/PUBLICACION_TH.png');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Comunicado 0176 - Instructivo para el cumplimiento de la jornada laboral.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/Cumplimiento%20de%20la%20jornada%20laboral_2.pdf', 'documento', 'application/pdf', 'Comunicado No. 0176 del 4 de diciembre de 2026 e instructivo para el cumplimiento de la jornada laboral', NULL, 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/Cumplimiento%20de%20la%20jornada%20laboral_2.pdf');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Comunicado No. 0176 del 4 de diciembre de 2026 e instructivo para el cumplimiento de la jornada laboral', 'comunicado-no-0176-del-4-de-diciembre-de-2026-e-instructivo-para-el-cump-20261204', 'La E.S.E. adopta el instructivo para el cumplimiento de la jornada laboral del personal, con los lineamientos y horarios de obligatorio cumplimiento.', '<p>La E.S.E. adopta el instructivo para el cumplimiento de la jornada laboral del personal, con los lineamientos y horarios de obligatorio cumplimiento.</p>', 'noticia', 'publicada', 'Comunicados', 'E.S.E. Hospital San José del Guaviare', '2026-12-04 17:00:00', 0, 'esehospitalguaviare.gov.co/publicaciones/16'
  FROM cms_paginas p WHERE p.slug = 'noticias'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'comunicado-no-0176-del-4-de-diciembre-de-2026-e-instructivo-para-el-cump-20261204');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/PUBLICACION_TH.png'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'comunicado-no-0176-del-4-de-diciembre-de-2026-e-instructivo-para-el-cump-20261204';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/Cumplimiento%20de%20la%20jornada%20laboral_2.pdf'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'comunicado-no-0176-del-4-de-diciembre-de-2026-e-instructivo-para-el-cump-20261204';
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias'
  SET e.imagen_destacada_id = (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/PUBLICACION_TH.png')
  WHERE e.slug = 'comunicado-no-0176-del-4-de-diciembre-de-2026-e-instructivo-para-el-cump-20261204';

-- 2026-11-30 · Verificación documental de requisitos de los servidores
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Verificación documental de requisitos de los servidores.png', 'https://esehospitalguaviare.gov.co/resourses/archivos/img/publicacion.png', 'imagen', 'image/png', 'Verificación documental de requisitos de los servidores', 'Verificación documental de requisitos de los servidores', 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/publicacion.png');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Verificación documental de requisitos de los servidores.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/VERIFICACI%C3%93N%20DOCUMENTAL%20DE%20REQUISITOS%20SERVIDORES_removed_organized.pdf', 'documento', 'application/pdf', 'Verificación documental de requisitos de los servidores', NULL, 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/VERIFICACI%C3%93N%20DOCUMENTAL%20DE%20REQUISITOS%20SERVIDORES_removed_organized.pdf');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Verificación documental de requisitos de los servidores', 'verificacion-documental-de-requisitos-de-los-servidores-20261130', 'Proceso de verificación documental de los requisitos de los servidores de la entidad, en cumplimiento de los principios de transparencia y mérito.', '<p>Proceso de verificación documental de los requisitos de los servidores de la entidad, en cumplimiento de los principios de transparencia y mérito.</p>', 'noticia', 'publicada', 'Procesos y convocatorias', 'E.S.E. Hospital San José del Guaviare', '2026-11-30 17:00:00', 0, 'esehospitalguaviare.gov.co/publicaciones/16'
  FROM cms_paginas p WHERE p.slug = 'noticias'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'verificacion-documental-de-requisitos-de-los-servidores-20261130');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/publicacion.png'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'verificacion-documental-de-requisitos-de-los-servidores-20261130';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/VERIFICACI%C3%93N%20DOCUMENTAL%20DE%20REQUISITOS%20SERVIDORES_removed_organized.pdf'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'verificacion-documental-de-requisitos-de-los-servidores-20261130';
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias'
  SET e.imagen_destacada_id = (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/publicacion.png')
  WHERE e.slug = 'verificacion-documental-de-requisitos-de-los-servidores-20261130';

-- 2026-11-25 · Convocatoria abierta a la comunidad en general
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Convocatoria abierta a la comunidad en general.png', 'https://esehospitalguaviare.gov.co/resourses/archivos/img/Captura%20de%20pantalla%202026-11-25%20150007.png', 'imagen', 'image/png', 'Convocatoria abierta a la comunidad en general', 'Convocatoria abierta a la comunidad en general', 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/Captura%20de%20pantalla%202026-11-25%20150007.png');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Convocatoria abierta a la comunidad en general.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/Convocatoria%20abierta%20a%20la%20comunidad%20en%20general.pdf', 'documento', 'application/pdf', 'Convocatoria abierta a la comunidad en general', NULL, 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/Convocatoria%20abierta%20a%20la%20comunidad%20en%20general.pdf');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Convocatoria abierta a la comunidad en general', 'convocatoria-abierta-a-la-comunidad-en-general-20261125', 'Convocatoria abierta a la comunidad en general para participar en el proceso dispuesto por la E.S.E. Hospital San José del Guaviare.', '<p>Convocatoria abierta a la comunidad en general para participar en el proceso dispuesto por la E.S.E. Hospital San José del Guaviare.</p>', 'noticia', 'publicada', 'Procesos y convocatorias', 'E.S.E. Hospital San José del Guaviare', '2026-11-25 17:00:00', 0, 'esehospitalguaviare.gov.co/publicaciones/16'
  FROM cms_paginas p WHERE p.slug = 'noticias'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'convocatoria-abierta-a-la-comunidad-en-general-20261125');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/Captura%20de%20pantalla%202026-11-25%20150007.png'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'convocatoria-abierta-a-la-comunidad-en-general-20261125';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/Convocatoria%20abierta%20a%20la%20comunidad%20en%20general.pdf'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'convocatoria-abierta-a-la-comunidad-en-general-20261125';
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias'
  SET e.imagen_destacada_id = (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/Captura%20de%20pantalla%202026-11-25%20150007.png')
  WHERE e.slug = 'convocatoria-abierta-a-la-comunidad-en-general-20261125';

-- 2026-11-11 · Comunicado sobre la responsabilidad en la veracidad y autenticidad de 
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Comunicado - veracidad y autenticidad de la hoja de vida.png', 'https://esehospitalguaviare.gov.co/resourses/archivos/img/comunicado_autenticidad.png', 'imagen', 'image/png', 'Comunicado sobre la responsabilidad en la veracidad y autenticidad de la información de la hoja de vida', 'Comunicado sobre la responsabilidad en la veracidad y autenticidad de la información de la hoja de vida', 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/comunicado_autenticidad.png');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Comunicado - veracidad y autenticidad de la hoja de vida.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/comunicado.pdf', 'documento', 'application/pdf', 'Comunicado sobre la responsabilidad en la veracidad y autenticidad de la información de la hoja de vida', NULL, 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/comunicado.pdf');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Comunicado sobre la responsabilidad en la veracidad y autenticidad de la información de la hoja de vida', 'comunicado-sobre-la-responsabilidad-en-la-veracidad-y-autenticidad-de-la-20261111', 'Comunicado sobre la responsabilidad del aspirante por la veracidad, exactitud y autenticidad de la información consignada en su hoja de vida y los documentos que la soportan.', '<p>Comunicado sobre la responsabilidad del aspirante por la veracidad, exactitud y autenticidad de la información consignada en su hoja de vida y los documentos que la soportan.</p>', 'noticia', 'publicada', 'Comunicados', 'E.S.E. Hospital San José del Guaviare', '2026-11-11 17:00:00', 0, 'esehospitalguaviare.gov.co/publicaciones/16'
  FROM cms_paginas p WHERE p.slug = 'noticias'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'comunicado-sobre-la-responsabilidad-en-la-veracidad-y-autenticidad-de-la-20261111');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/comunicado_autenticidad.png'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'comunicado-sobre-la-responsabilidad-en-la-veracidad-y-autenticidad-de-la-20261111';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/comunicado.pdf'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'comunicado-sobre-la-responsabilidad-en-la-veracidad-y-autenticidad-de-la-20261111';
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias'
  SET e.imagen_destacada_id = (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/comunicado_autenticidad.png')
  WHERE e.slug = 'comunicado-sobre-la-responsabilidad-en-la-veracidad-y-autenticidad-de-la-20261111';

-- 2026-10-14 · Tabla de honorarios de los contratos de prestación de servicios profes
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Tabla de honorarios de contratos de prestación de servicios.png', 'https://esehospitalguaviare.gov.co/resourses/archivos/img/TABLA%20DE%20HONORARIOS.png', 'imagen', 'image/png', 'Tabla de honorarios de los contratos de prestación de servicios profesionales y de apoyo a la gestión', 'Tabla de honorarios de los contratos de prestación de servicios profesionales y de apoyo a la gestión', 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/TABLA%20DE%20HONORARIOS.png');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Tabla de honorarios de contratos de prestación de servicios.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/TABLA%20DE%20HONORARIOS.pdf', 'documento', 'application/pdf', 'Tabla de honorarios de los contratos de prestación de servicios profesionales y de apoyo a la gestión', NULL, 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/TABLA%20DE%20HONORARIOS.pdf');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Tabla de honorarios de los contratos de prestación de servicios profesionales y de apoyo a la gestión', 'tabla-de-honorarios-de-los-contratos-de-prestacion-de-servicios-profesio-20261014', 'Tabla de honorarios de los contratos de prestación de servicios profesionales y de apoyo a la gestión de la E.S.E. Hospital San José del Guaviare.', '<p>Tabla de honorarios de los contratos de prestación de servicios profesionales y de apoyo a la gestión de la E.S.E. Hospital San José del Guaviare.</p>', 'noticia', 'publicada', 'Institucional', 'E.S.E. Hospital San José del Guaviare', '2026-10-14 17:00:00', 0, 'esehospitalguaviare.gov.co/publicaciones/16'
  FROM cms_paginas p WHERE p.slug = 'noticias'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'tabla-de-honorarios-de-los-contratos-de-prestacion-de-servicios-profesio-20261014');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/TABLA%20DE%20HONORARIOS.png'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'tabla-de-honorarios-de-los-contratos-de-prestacion-de-servicios-profesio-20261014';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/TABLA%20DE%20HONORARIOS.pdf'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'tabla-de-honorarios-de-los-contratos-de-prestacion-de-servicios-profesio-20261014';
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias'
  SET e.imagen_destacada_id = (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/TABLA%20DE%20HONORARIOS.png')
  WHERE e.slug = 'tabla-de-honorarios-de-los-contratos-de-prestacion-de-servicios-profesio-20261014';

-- 2026-10-13 · Segundo aviso a posibles interesados
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Segundo aviso a posibles interesados.png', 'https://esehospitalguaviare.gov.co/resourses/archivos/img/SEGUNDO%20AVISO%20CONV%20ESPERANZA.png', 'imagen', 'image/png', 'Segundo aviso a posibles interesados', 'Segundo aviso a posibles interesados', 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/SEGUNDO%20AVISO%20CONV%20ESPERANZA.png');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Segundo aviso a posibles interesados.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/segundo%20aviso%20convocatoria%20a%20posibles%20interesados.pdf', 'documento', 'application/pdf', 'Segundo aviso a posibles interesados', NULL, 'esehospitalguaviare.gov.co/publicaciones/16'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/segundo%20aviso%20convocatoria%20a%20posibles%20interesados.pdf');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Segundo aviso a posibles interesados', 'segundo-aviso-a-posibles-interesados-20261013', 'Segundo aviso a posibles interesados dentro del proceso de contratación adelantado por la entidad.', '<p>Segundo aviso a posibles interesados dentro del proceso de contratación adelantado por la entidad.</p>', 'noticia', 'publicada', 'Procesos y convocatorias', 'E.S.E. Hospital San José del Guaviare', '2026-10-13 17:00:00', 0, 'esehospitalguaviare.gov.co/publicaciones/16'
  FROM cms_paginas p WHERE p.slug = 'noticias'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'segundo-aviso-a-posibles-interesados-20261013');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/SEGUNDO%20AVISO%20CONV%20ESPERANZA.png'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'segundo-aviso-a-posibles-interesados-20261013';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/segundo%20aviso%20convocatoria%20a%20posibles%20interesados.pdf'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias' WHERE e.slug = 'segundo-aviso-a-posibles-interesados-20261013';
UPDATE cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'noticias'
  SET e.imagen_destacada_id = (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/img/SEGUNDO%20AVISO%20CONV%20ESPERANZA.png')
  WHERE e.slug = 'segundo-aviso-a-posibles-interesados-20261013';
