-- =====================================================================
-- 073 · Slider del inicio: nuevas diapositivas del talento humano (dic 2026)
--  Reemplaza las 3 diapositivas anteriores (Plataforma, vacunación/urgencias
--  y PQRSF) por 4 fotografías del personal del hospital, alojadas en el
--  propio portal (public/assets/img/slider). El slider auto-genera .webp y
--  -movil.webp a partir del .jpg.
--  Las 3 anteriores NO se borran: se dejan en 'borrador' (no se muestran) por
--  si se quieren recuperar. Idempotente.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

-- 1) Ocultar las diapositivas anteriores (quedan guardadas como borrador)
UPDATE cms_banners SET estado = 'borrador'
 WHERE imagen_url IN (
   'assets/img/slider/BANNER_PLATAFORMA-2025.jpg',
   'assets/img/slider/vacunacion.jpg',
   'assets/img/slider/pqrsf.jpg'
 );

-- 2) Nuevas diapositivas (idempotentes por imagen_url)
INSERT INTO cms_banners (titulo, descripcion, imagen_url, imagen_movil_url, alt, enlace_url, texto_boton, nueva_pestana, orden, estado, migrado_de)
SELECT 'Comprometidos con tu salud', 'Un equipo humano al servicio del Guaviare, las 24 horas del día.',
       'assets/img/slider/slider-mision-medica.jpg', NULL,
       'Equipo asistencial de la E.S.E. Hospital San José del Guaviare.',
       '/transparencia/informacion-de-la-entidad/mision-vision-funciones-y-deberes', 'Conócenos', 0, 0, 'publicado', 'fotografías institucionales (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_banners WHERE imagen_url = 'assets/img/slider/slider-mision-medica.jpg');

INSERT INTO cms_banners (titulo, descripcion, imagen_url, imagen_movil_url, alt, enlace_url, texto_boton, nueva_pestana, orden, estado, migrado_de)
SELECT 'Atención de alta complejidad', 'Talento humano y tecnología para el cuidado de nuestros pacientes.',
       'assets/img/slider/slider-equipo-uci.jpg', NULL,
       'Equipo de la Unidad de Cuidados Intensivos del hospital.',
       '/nuestro-hospital/portafolio-de-servicios', 'Ver servicios', 0, 1, 'publicado', 'fotografías institucionales (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_banners WHERE imagen_url = 'assets/img/slider/slider-equipo-uci.jpg');

INSERT INTO cms_banners (titulo, descripcion, imagen_url, imagen_movil_url, alt, enlace_url, texto_boton, nueva_pestana, orden, estado, migrado_de)
SELECT 'Servicios quirúrgicos', 'Salas de cirugía con equipos de alta tecnología y profesionales con calidad humana.',
       'assets/img/slider/slider-equipo-quirurgico.jpg', NULL,
       'Equipo quirúrgico en una de las salas de cirugía del hospital.',
       '/nuestro-hospital/portafolio-de-servicios', 'Ver servicios', 0, 2, 'publicado', 'fotografías institucionales (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_banners WHERE imagen_url = 'assets/img/slider/slider-equipo-quirurgico.jpg');

INSERT INTO cms_banners (titulo, descripcion, imagen_url, imagen_movil_url, alt, enlace_url, texto_boton, nueva_pestana, orden, estado, migrado_de)
SELECT 'Talento humano que cuida', 'Profesionales comprometidos con una atención cálida, segura y humanizada.',
       'assets/img/slider/slider-equipo-asistencial.jpg', NULL,
       'Profesionales de la salud del hospital en las instalaciones.',
       '/atencion-y-servicios-a-la-ciudadania', 'Atención al ciudadano', 0, 3, 'publicado', 'fotografías institucionales (dic 2026)'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_banners WHERE imagen_url = 'assets/img/slider/slider-equipo-asistencial.jpg');
