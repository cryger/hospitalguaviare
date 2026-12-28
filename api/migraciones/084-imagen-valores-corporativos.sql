-- 084 · Imagen de la sección Valores corporativos (plataforma estratégica). Idempotente.
SET NAMES utf8mb4; SET time_zone = '+00:00';

-- Crea la imagen y la enlaza si la entrada aún no tiene imagen destacada.
INSERT INTO cms_multimedia (nombre, url, tipo, mime, titulo, alt, creado_en)
SELECT 'valores-corporativos.jpg', '/assets/img/paginas/valores-corporativos.jpg', 'imagen', 'image/jpeg',
       'Valores corporativos', 'Colaboradora de la E.S.E. Hospital San José del Guaviare en su puesto de trabajo.', NOW()
  FROM cms_entradas e
 WHERE e.slug = 'valores-corporativos' AND e.imagen_destacada_id IS NULL
   AND NOT EXISTS (SELECT 1 FROM cms_multimedia WHERE url = '/assets/img/paginas/valores-corporativos.jpg');

UPDATE cms_entradas e
   SET e.imagen_destacada_id = (SELECT id FROM cms_multimedia WHERE url = '/assets/img/paginas/valores-corporativos.jpg' ORDER BY id DESC LIMIT 1)
 WHERE e.slug = 'valores-corporativos' AND e.imagen_destacada_id IS NULL;

UPDATE cms_multimedia m
  JOIN cms_entradas e ON e.imagen_destacada_id = m.id
   SET m.url = '/assets/img/paginas/valores-corporativos.jpg', m.nombre = 'valores-corporativos.jpg',
       m.alt = 'Colaboradora de la E.S.E. Hospital San José del Guaviare en su puesto de trabajo.'
 WHERE e.slug = 'valores-corporativos';
