export type CategoriaBitacora =
  | 'contenido'
  | 'migracion'
  | 'correccion'
  | 'funcionalidad'
  | 'configuracion'
  | 'otro';

/** Entrada de la bitácora de cambios del portal (tabla cms_bitacora) */
export interface BitacoraEntrada {
  id: number;
  fecha: string | Date;        // fecha en que se hizo el cambio
  titulo: string;
  descripcion: string;
  categoria: CategoriaBitacora;
  autor?: string;
  creadoEn?: string;
  actualizadoEn?: string;
}

export const CATEGORIAS_BITACORA: { valor: CategoriaBitacora; nombre: string; icono: string }[] = [
  { valor: 'contenido', nombre: 'Contenido', icono: '📝' },
  { valor: 'migracion', nombre: 'Migración', icono: '🔄' },
  { valor: 'correccion', nombre: 'Corrección', icono: '🛠️' },
  { valor: 'funcionalidad', nombre: 'Funcionalidad', icono: '✨' },
  { valor: 'configuracion', nombre: 'Configuración', icono: '⚙️' },
  { valor: 'otro', nombre: 'Otro', icono: '🏷️' },
];

export const categoriaBitacora = (valor: string) =>
  CATEGORIAS_BITACORA.find((c) => c.valor === valor) ?? { valor: 'otro', nombre: valor || 'Otro', icono: '🏷️' };
