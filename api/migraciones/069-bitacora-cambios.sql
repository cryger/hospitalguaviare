-- =====================================================================
-- 069 · Bitácora de cambios del portal (apartado solo del administrador)
--  Registro interno para el seguimiento de cambios. Solo el rol admin
--  puede leerla o escribirla (ver api/src/permisos.js y api/src/cms.js).
--  Idempotente: la tabla se crea si no existe y cada entrada de la siembra
--  solo se inserta si no existe ya una con el mismo título.
-- =====================================================================
SET NAMES utf8mb4;
SET time_zone = '+00:00';

CREATE TABLE IF NOT EXISTS cms_bitacora (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  fecha          DATETIME NOT NULL COMMENT 'Fecha en que se hizo el cambio',
  titulo         VARCHAR(300) NOT NULL,
  descripcion    TEXT NULL,
  categoria      ENUM('contenido','migracion','correccion','funcionalidad','configuracion','otro')
                   NOT NULL DEFAULT 'otro',
  autor          VARCHAR(150) NULL,
  creado_en      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  actualizado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY ix_bitacora_fecha (fecha),
  KEY ix_bitacora_categoria (categoria)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- Siembra inicial: entradas de ejemplo con los cambios recientes.
-- El administrador puede editarlas o eliminarlas.
INSERT INTO cms_bitacora (fecha, titulo, descripcion, categoria, autor)
SELECT '2026-12-02 12:00:00', 'Integración de la bitácora de cambios', 'Se agregó este apartado en el dashboard, visible únicamente para el administrador, para registrar el seguimiento de cambios del portal.', 'funcionalidad', 'Administrador'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_bitacora WHERE titulo = 'Integración de la bitácora de cambios');

INSERT INTO cms_bitacora (fecha, titulo, descripcion, categoria, autor)
SELECT '2026-12-02 12:00:00', 'Migración del Plan Estratégico de Talento Humano V4-2026', 'Se migró del portal anterior la nueva versión del Plan Estratégico de Talento Humano (Decreto 612 de 2018) y se ubicó de primera en la entrada correspondiente.', 'migracion', 'Administrador'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_bitacora WHERE titulo = 'Migración del Plan Estratégico de Talento Humano V4-2026');

INSERT INTO cms_bitacora (fecha, titulo, descripcion, categoria, autor)
SELECT '2026-11-20 12:00:00', 'Invitaciones a cotizar de noviembre 2026', 'Se agregaron las invitaciones a cotizar vigentes del portal anterior: manillas de identificación de pacientes, menaje y elementos de cocina, y validación y calibración de equipos biomédicos.', 'migracion', 'Administrador'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_bitacora WHERE titulo = 'Invitaciones a cotizar de noviembre 2026');

INSERT INTO cms_bitacora (fecha, titulo, descripcion, categoria, autor)
SELECT '2026-11-18 12:00:00', 'Canal de Integridad – SICOF', 'Se renombró la sección «Canal anticorrupción – SICOF» a «Canal de Integridad – SICOF» y se agregó la tarjeta del concepto «Soborno» junto a corrupción, opacidad y fraude.', 'contenido', 'Administrador'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_bitacora WHERE titulo = 'Canal de Integridad – SICOF');

INSERT INTO cms_bitacora (fecha, titulo, descripcion, categoria, autor)
SELECT '2026-11-18 12:00:00', 'Enlace del menú: Canal de Integridad – SICOF', 'Se actualizó el enlace del menú principal para reflejar el nuevo nombre de la sección.', 'contenido', 'Administrador'
  FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM cms_bitacora WHERE titulo = 'Enlace del menú: Canal de Integridad – SICOF');
