-- 090-documentos-pendientes.sql
-- Documentos del portal anterior (sep–dic 2026) no incluidos en la migración base:
-- políticas, presupuesto, informes de gestión y de control interno, carrera administrativa.
-- Fuente: esehospitalguaviare.gov.co (Transparencia). Equivalente a documentosPendientesDic2026().

-- 1) Multimedia (documentos)
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'POLITICA DE GESTION ESTRATEGICA DEL TALENTO HUMANO V3.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/POLITICA%20DE%20GESTION%20ESTRATEGICA%20DEL%20TALENTO%20HUMANO%20V3.pdf', 'documento', 'application/pdf', 'Política de Gestión Estratégica del Talento Humano V3', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/POLITICA%20DE%20GESTION%20ESTRATEGICA%20DEL%20TALENTO%20HUMANO%20V3.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'RESOLUCIÓN No 1244 DEL 23 DE DICIEMBRE 2026.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/RESOLUCI%C3%93N%20No%201244%20DEL%2023%20DE%20DICIEMBRE%202026.pdf', 'documento', 'application/pdf', 'Resolución No. 1244 del 23 de diciembre de 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/RESOLUCI%C3%93N%20No%201244%20DEL%2023%20DE%20DICIEMBRE%202026.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'ESTADOS FINANCIEROS SEPT-2026 PARA PUBLICAR.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/ESTADOS%20FINANCIEROS%20SEPT-2026%20PARA%20PUBLICAR.pdf', 'documento', 'application/pdf', 'Estados financieros a septiembre de 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/ESTADOS%20FINANCIEROS%20SEPT-2026%20PARA%20PUBLICAR.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'EJECUCIÓN PASIVA JULIO 202620260929.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20JULIO%20202620260929.pdf', 'documento', 'application/pdf', 'Ejecución pasiva julio de 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20JULIO%20202620260929.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'EJECUCIÓN PASIVA JUNIO 202620260929.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20JUNIO%20202620260929.pdf', 'documento', 'application/pdf', 'Ejecución pasiva junio de 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20JUNIO%20202620260929.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'EJECUCIÓN PASIVA MAYO 202620260929.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20MAYO%20202620260929.pdf', 'documento', 'application/pdf', 'Ejecución pasiva mayo de 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20MAYO%20202620260929.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'EJECUCION SEPTIEMBRE AGOSTO 2026.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCION%20SEPTIEMBRE%20AGOSTO%202026.pdf', 'documento', 'application/pdf', 'Ejecución activa septiembre de 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCION%20SEPTIEMBRE%20AGOSTO%202026.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'EJECUCION ACTIVA DICIEMBRE 2025.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCION%20ACTIVA%20DICIEMBRE%202025.pdf', 'documento', 'application/pdf', 'Ejecución activa diciembre de 2025', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCION%20ACTIVA%20DICIEMBRE%202025.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'INFORME DE GESTION -TERCER TRIMESTRE 2026.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INFORME%20DE%20GESTION%20-TERCER%20TRIMESTRE%202026.pdf', 'documento', 'application/pdf', 'Informe de gestión - tercer trimestre 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INFORME%20DE%20GESTION%20-TERCER%20TRIMESTRE%202026.pdf');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'INF_AUSTERIDAD_EN_EL_GASTO_III_TRIMESTRE_2026.docx', 'https://esehospitalguaviare.gov.co/resourses/archivos/word/INF_AUSTERIDAD_EN_EL_GASTO_III_TRIMESTRE_2026.docx', 'documento', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 'Informe de austeridad en el gasto III trimestre 2026', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/word/INF_AUSTERIDAD_EN_EL_GASTO_III_TRIMESTRE_2026.docx');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'EVALUACION SISTEMA  DEL CONTROL INTERNO II SEMESTRE DE 2025.xlsx', 'https://esehospitalguaviare.gov.co/resourses/archivos/excel/EVALUACION%20SISTEMA%20%20DEL%20CONTROL%20INTERNO%20II%20SEMESTRE%20DE%202025.xlsx', 'documento', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 'Evaluación del sistema de control interno II semestre 2025', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/excel/EVALUACION%20SISTEMA%20%20DEL%20CONTROL%20INTERNO%20II%20SEMESTRE%20DE%202025.xlsx');
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, migrado_de)
SELECT 'certificación relacionada con la actualización y cancelación en el Registro Público de Carrera Administrativa - RPCA.pdf', 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/certificaci%C3%B3n%20relacionada%20con%20la%20actualizaci%C3%B3n%20y%20cancelaci%C3%B3n%20en%20el%20Registro%20P%C3%BAblico%20de%20Carrera%20Administrativa%20-%20RPCA.pdf', 'documento', 'application/pdf', 'Certificación del Registro Público de Carrera Administrativa (RPCA)', NULL, 'esehospitalguaviare.gov.co (Transparencia)'
WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/certificaci%C3%B3n%20relacionada%20con%20la%20actualizaci%C3%B3n%20y%20cancelaci%C3%B3n%20en%20el%20Registro%20P%C3%BAblico%20de%20Carrera%20Administrativa%20-%20RPCA.pdf');

-- 2) Entradas (tipo documento) + vínculo a multimedia
-- Política de Gestión Estratégica del Talento Humano (V3)
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Política de Gestión Estratégica del Talento Humano (V3)', 'politica-de-gestion-estrategica-del-talento-humano-v3-20261223', 'Política de Gestión Estratégica del Talento Humano (versión 3) y su resolución de adopción No. 1244 del 23 de diciembre de 2026.', '', 'documento', 'publicada', 'Talento humano', 'E.S.E. Hospital San José del Guaviare', '2026-12-23 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'politicas-lineamientos-y-manuales'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'politica-de-gestion-estrategica-del-talento-humano-v3-20261223');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'politica-de-gestion-estrategica-del-talento-humano-v3-20261223' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/POLITICA%20DE%20GESTION%20ESTRATEGICA%20DEL%20TALENTO%20HUMANO%20V3.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 1 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'politica-de-gestion-estrategica-del-talento-humano-v3-20261223' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/RESOLUCI%C3%93N%20No%201244%20DEL%2023%20DE%20DICIEMBRE%202026.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Estados financieros a septiembre de 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Estados financieros a septiembre de 2026', 'estados-financieros-a-septiembre-de-2026-20260930', 'Estados financieros de la E.S.E. Hospital San José del Guaviare con corte a septiembre de 2026.', '', 'documento', 'publicada', 'Estados financieros 2026 - 2025', 'E.S.E. Hospital San José del Guaviare', '2026-09-30 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'informacion-publica-yo-relevante'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'estados-financieros-a-septiembre-de-2026-20260930');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'estados-financieros-a-septiembre-de-2026-20260930' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/ESTADOS%20FINANCIEROS%20SEPT-2026%20PARA%20PUBLICAR.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Ejecución pasiva (gastos) julio de 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Ejecución pasiva (gastos) julio de 2026', 'ejecucion-pasiva-gastos-julio-de-2026-20260731', 'Ejecución presupuestal pasiva (gastos) de julio de 2026.', '', 'documento', 'publicada', 'Ejecución de gastos', 'E.S.E. Hospital San José del Guaviare', '2026-07-31 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'ejecucion-presupuestal'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'ejecucion-pasiva-gastos-julio-de-2026-20260731');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'ejecucion-pasiva-gastos-julio-de-2026-20260731' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20JULIO%20202620260929.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Ejecución pasiva (gastos) junio de 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Ejecución pasiva (gastos) junio de 2026', 'ejecucion-pasiva-gastos-junio-de-2026-20260630', 'Ejecución presupuestal pasiva (gastos) de junio de 2026.', '', 'documento', 'publicada', 'Ejecución de gastos', 'E.S.E. Hospital San José del Guaviare', '2026-06-30 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'ejecucion-presupuestal'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'ejecucion-pasiva-gastos-junio-de-2026-20260630');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'ejecucion-pasiva-gastos-junio-de-2026-20260630' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20JUNIO%20202620260929.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Ejecución pasiva (gastos) mayo de 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Ejecución pasiva (gastos) mayo de 2026', 'ejecucion-pasiva-gastos-mayo-de-2026-20260531', 'Ejecución presupuestal pasiva (gastos) de mayo de 2026.', '', 'documento', 'publicada', 'Ejecución de gastos', 'E.S.E. Hospital San José del Guaviare', '2026-05-31 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'ejecucion-presupuestal'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'ejecucion-pasiva-gastos-mayo-de-2026-20260531');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'ejecucion-pasiva-gastos-mayo-de-2026-20260531' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCI%C3%93N%20PASIVA%20MAYO%20202620260929.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Ejecución activa (ingresos) septiembre de 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Ejecución activa (ingresos) septiembre de 2026', 'ejecucion-activa-ingresos-septiembre-de-2026-20260930', 'Ejecución presupuestal activa (ingresos) de septiembre de 2026.', '', 'documento', 'publicada', 'Ejecución de ingresos', 'E.S.E. Hospital San José del Guaviare', '2026-09-30 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'ejecucion-presupuestal'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'ejecucion-activa-ingresos-septiembre-de-2026-20260930');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'ejecucion-activa-ingresos-septiembre-de-2026-20260930' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCION%20SEPTIEMBRE%20AGOSTO%202026.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Ejecución activa (ingresos) diciembre de 2025
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Ejecución activa (ingresos) diciembre de 2025', 'ejecucion-activa-ingresos-diciembre-de-2025-20251231', 'Ejecución presupuestal activa (ingresos) de diciembre de 2025.', '', 'documento', 'publicada', 'Ejecución de ingresos', 'E.S.E. Hospital San José del Guaviare', '2025-12-31 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'ejecucion-presupuestal'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'ejecucion-activa-ingresos-diciembre-de-2025-20251231');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'ejecucion-activa-ingresos-diciembre-de-2025-20251231' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/EJECUCION%20ACTIVA%20DICIEMBRE%202025.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Informe de gestión - tercer trimestre 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Informe de gestión - tercer trimestre 2026', 'informe-de-gestion-tercer-trimestre-2026-20260930', 'Informe de gestión institucional correspondiente al tercer trimestre de 2026.', '', 'documento', 'publicada', 'Informes de gestión', 'E.S.E. Hospital San José del Guaviare', '2026-09-30 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'informes-de-gestion-evaluacion-y-auditoria'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'informe-de-gestion-tercer-trimestre-2026-20260930');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'informe-de-gestion-tercer-trimestre-2026-20260930' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/INFORME%20DE%20GESTION%20-TERCER%20TRIMESTRE%202026.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Informe de austeridad en el gasto - III trimestre 2026
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Informe de austeridad en el gasto - III trimestre 2026', 'informe-de-austeridad-en-el-gasto-iii-trimestre-2026-20260930', 'Informe de austeridad y eficiencia en el gasto público del tercer trimestre de 2026.', '', 'documento', 'publicada', 'Austeridad y eficiencia en el gasto público', 'E.S.E. Hospital San José del Guaviare', '2026-09-30 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'informes-de-la-oficina-de-control-interno'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'informe-de-austeridad-en-el-gasto-iii-trimestre-2026-20260930');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'informe-de-austeridad-en-el-gasto-iii-trimestre-2026-20260930' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/word/INF_AUSTERIDAD_EN_EL_GASTO_III_TRIMESTRE_2026.docx'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Evaluación del sistema de control interno (SCI) - II semestre 2025
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Evaluación del sistema de control interno (SCI) - II semestre 2025', 'evaluacion-del-sistema-de-control-interno-sci-ii-semestre-2025-20251231', 'Evaluación del sistema de control interno (SCI) del segundo semestre de 2025.', '', 'documento', 'publicada', 'Evaluación del sistema de control interno (SCI)', 'E.S.E. Hospital San José del Guaviare', '2025-12-31 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'informes-de-la-oficina-de-control-interno'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'evaluacion-del-sistema-de-control-interno-sci-ii-semestre-2025-20251231');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'evaluacion-del-sistema-de-control-interno-sci-ii-semestre-2025-20251231' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/excel/EVALUACION%20SISTEMA%20%20DEL%20CONTROL%20INTERNO%20II%20SEMESTRE%20DE%202025.xlsx'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);

-- Certificación del Registro Público de Carrera Administrativa (RPCA)
INSERT INTO cms_entradas (pagina_id, titulo, slug, resumen, contenido, tipo, estado, categoria, autor, fecha_publicacion, orden, migrado_de)
SELECT p.id, 'Certificación del Registro Público de Carrera Administrativa (RPCA)', 'certificacion-del-registro-publico-de-carrera-administrativa-rpca-20260101', 'Certificación relacionada con la actualización y cancelación en el Registro Público de Carrera Administrativa (RPCA).', '', 'documento', 'publicada', 'Carrera administrativa', 'E.S.E. Hospital San José del Guaviare', '2026-01-01 12:00:00', 0, 'esehospitalguaviare.gov.co (Transparencia)'
FROM cms_paginas p WHERE p.slug = 'informacion-publica-yo-relevante'
  AND NOT EXISTS (SELECT 1 FROM cms_entradas WHERE slug = 'certificacion-del-registro-publico-de-carrera-administrativa-rpca-20260101');
INSERT INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id, m.id, 0 FROM cms_entradas e, cms_multimedia m
WHERE e.slug = 'certificacion-del-registro-publico-de-carrera-administrativa-rpca-20260101' AND m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/certificaci%C3%B3n%20relacionada%20con%20la%20actualizaci%C3%B3n%20y%20cancelaci%C3%B3n%20en%20el%20Registro%20P%C3%BAblico%20de%20Carrera%20Administrativa%20-%20RPCA.pdf'
  AND NOT EXISTS (SELECT 1 FROM cms_entrada_multimedia em WHERE em.entrada_id = e.id AND em.multimedia_id = m.id);
