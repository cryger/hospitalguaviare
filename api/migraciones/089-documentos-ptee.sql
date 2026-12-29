-- =====================================================================
-- 089 · Documentos del Programa de Transparencia y Ética Empresarial (PTEE)
-- Se agregan a la página «Ética y transparencia» (plantilla documentos).
-- Idempotente: no duplica archivos, la entrada ni sus adjuntos.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Programa de Transparencia y Ética Empresarial (PTEE) V1.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PROGRAMA%20DE%20TRANSPARENCIA%20Y%20ETICA%20EMPRESARIAL%20PTEE%20V1.pdf', 'documento', 'application/pdf', 'Programa de Transparencia y Ética Empresarial (PTEE)', NULL, 'esehospitalguaviare.gov.co/planes-decreto-612'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PROGRAMA%20DE%20TRANSPARENCIA%20Y%20ETICA%20EMPRESARIAL%20PTEE%20V1.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
  SELECT 'Componentes programáticos del PTEE.xlsx', 'https://esehospitalguaviare.gov.co/resourses/archivos/excel/COMPONENTES%20PROGRAMATICOS%20PROGRAMA%20DE%20TRANSAPARENCIA%20Y%20ETICA%20EMPRESARIAL%20-%20PTEE.xlsx', 'documento', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 'Programa de Transparencia y Ética Empresarial (PTEE)', NULL, 'esehospitalguaviare.gov.co/planes-decreto-612'
  WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/excel/COMPONENTES%20PROGRAMATICOS%20PROGRAMA%20DE%20TRANSAPARENCIA%20Y%20ETICA%20EMPRESARIAL%20-%20PTEE.xlsx');
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
  SELECT p.id, 'Programa de Transparencia y Ética Empresarial (PTEE)', 'programa-de-transparencia-y-etica-empresarial-ptee', 'Programa de Transparencia y Ética Empresarial (PTEE) de la E.S.E. Hospital San José del Guaviare, con sus componentes programáticos.', '', 'documento', 'publicada', 'Políticas', 'E.S.E. Hospital San José del Guaviare', '2026-01-01 12:00:00', 0, 'esehospitalguaviare.gov.co/planes-decreto-612'
  FROM cms_paginas p WHERE p.slug = 'etica-y-transparencia'
    AND NOT EXISTS (SELECT 1 FROM cms_entradas e WHERE e.pagina_id = p.id AND e.slug = 'programa-de-transparencia-y-etica-empresarial-ptee');
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PROGRAMA%20DE%20TRANSPARENCIA%20Y%20ETICA%20EMPRESARIAL%20PTEE%20V1.pdf'), 0
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'etica-y-transparencia' WHERE e.slug = 'programa-de-transparencia-y-etica-empresarial-ptee';
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
  SELECT e.id, (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/excel/COMPONENTES%20PROGRAMATICOS%20PROGRAMA%20DE%20TRANSAPARENCIA%20Y%20ETICA%20EMPRESARIAL%20-%20PTEE.xlsx'), 1
  FROM cms_entradas e JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'etica-y-transparencia' WHERE e.slug = 'programa-de-transparencia-y-etica-empresarial-ptee';
