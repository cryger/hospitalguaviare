import { inject, Injectable, signal } from '@angular/core';
import { firstValueFrom } from 'rxjs';
import { CmsDataSource } from '../cms/cms-datasource';
import { BitacoraEntrada } from '../../models/bitacora/bitacora';

/**
 * Bitácora de cambios del portal (apartado solo del administrador).
 * Usa el mismo origen de datos del CMS: localStorage sin backend y
 * la API (tabla cms_bitacora) cuando está conectada.
 */
@Injectable({ providedIn: 'root' })
export class BitacoraService {
  private ds = inject(CmsDataSource);

  readonly entradas = signal<BitacoraEntrada[]>([]);
  readonly cargando = signal(false);
  readonly error = signal<string | null>(null);
  private cargado = false;

  async cargar(forzar = false): Promise<void> {
    if (this.cargado && !forzar) return;
    this.cargando.set(true);
    try {
      const lista = await firstValueFrom(this.ds.listar<BitacoraEntrada>('bitacora'));
      this.entradas.set(this.ordenar(lista));
      this.cargado = true;
      this.error.set(null);
    } catch {
      this.error.set('No se pudo cargar la bitácora.');
    } finally {
      this.cargando.set(false);
    }
  }

  getAll(): BitacoraEntrada[] {
    return this.entradas();
  }

  async crear(data: Partial<BitacoraEntrada>): Promise<void> {
    const nueva = await firstValueFrom(
      this.ds.crear<BitacoraEntrada>('bitacora', {
        ...data,
        fecha: data.fecha || new Date().toISOString(),
      }),
    );
    this.entradas.update((l) => this.ordenar([nueva, ...l]));
  }

  async actualizar(id: number, data: Partial<BitacoraEntrada>): Promise<void> {
    const e = await firstValueFrom(this.ds.actualizar<BitacoraEntrada>('bitacora', id, data));
    this.entradas.update((l) => this.ordenar(l.map((x) => (x.id === id ? e : x))));
  }

  async eliminar(id: number): Promise<void> {
    await firstValueFrom(this.ds.eliminar('bitacora', id), { defaultValue: undefined });
    this.entradas.update((l) => l.filter((e) => e.id !== id));
  }

  private ordenar(l: BitacoraEntrada[]): BitacoraEntrada[] {
    const t = (x: BitacoraEntrada) => new Date(x.fecha).getTime() || 0;
    return [...l].sort((a, b) => t(b) - t(a));
  }
}
