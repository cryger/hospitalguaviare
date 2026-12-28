-- 081 · Portada de Reseña histórica (equipo de profesionales). Idempotente.
SET NAMES utf8mb4; SET time_zone = '+00:00';
UPDATE cms_multimedia m
  JOIN cms_entradas e ON e.imagen_destacada_id = m.id
  SET m.url = '/assets/img/paginas/resena-historica.jpg', m.nombre = 'resena-historica.jpg',
      m.alt = 'Equipo de profesionales de la E.S.E. Hospital San José del Guaviare.'
 WHERE e.slug = 'nuestra-historia';
