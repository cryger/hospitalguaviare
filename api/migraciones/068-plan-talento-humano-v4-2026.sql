-- =====================================================================
-- 068 · Plan Estratégico de Talento Humano V4-2026 (Decreto 612 de 2018)
--  Nueva versión del Plan Estratégico de Talento Humano publicada en el
--  portal anterior dentro de «Planes Decreto 612 de 2018». Se agrega a la
--  entrada «plan-estrategico-de-talento-humano» y se coloca de primero
--  (orden 0), desplazando una posición los documentos ya existentes.
--  Reutiliza el PDF del servidor anterior. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

-- 1) Registrar el documento en la multimedia.
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, migrado_de)
SELECT 'PLAN ESTRATEGICO DE TALENTO HUMANO V4 -2026.pdf',
       'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PLAN%20ESTRATEGICO%20DE%20TALENTO%20HUMANO%20V4%20-2026.pdf',
       'documento', 'application/pdf',
       'Plan Estratégico de Talento Humano V4-2026',
       'esehospitalguaviare.gov.co/planes-decreto-612 (Decreto 612 de 2018)'
  FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PLAN%20ESTRATEGICO%20DE%20TALENTO%20HUMANO%20V4%20-2026.pdf');

-- 2) Correr una posición los documentos ya enlazados a la entrada, solo la
--    primera vez (mientras el nuevo plan aún no esté enlazado), para dejar
--    libre el orden 0.
UPDATE cms_entrada_multimedia em
  JOIN cms_entradas e ON e.id = em.entrada_id
  JOIN cms_paginas  p ON p.id = e.pagina_id AND p.slug = 'planes-decreto-612-de-2018'
   SET em.orden = em.orden + 1
 WHERE e.slug = 'plan-estrategico-de-talento-humano'
   AND NOT EXISTS (
         SELECT 1 FROM cms_entrada_multimedia em2
           JOIN cms_multimedia m2 ON m2.id = em2.multimedia_id
          WHERE em2.entrada_id = e.id AND m2.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PLAN%20ESTRATEGICO%20DE%20TALENTO%20HUMANO%20V4%20-2026.pdf');

-- 3) Enlazar el nuevo plan de primero (orden 0). La clave única
--    (entrada_id, multimedia_id) hace que INSERT IGNORE sea idempotente.
INSERT IGNORE INTO cms_entrada_multimedia (entrada_id, multimedia_id, orden)
SELECT e.id,
       (SELECT MIN(m.id) FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PLAN%20ESTRATEGICO%20DE%20TALENTO%20HUMANO%20V4%20-2026.pdf'),
       0
  FROM cms_entradas e
  JOIN cms_paginas p ON p.id = e.pagina_id AND p.slug = 'planes-decreto-612-de-2018'
 WHERE e.slug = 'plan-estrategico-de-talento-humano'
   AND EXISTS (SELECT 1 FROM cms_multimedia m WHERE m.url = 'https://esehospitalguaviare.gov.co/resourses/archivos/pdf/PLAN%20ESTRATEGICO%20DE%20TALENTO%20HUMANO%20V4%20-2026.pdf');
