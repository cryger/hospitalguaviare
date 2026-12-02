import { Component, computed, inject, OnInit, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormBuilder, FormGroup, ReactiveFormsModule, Validators } from '@angular/forms';
import { BitacoraService } from '../../../shared/services/bitacora/bitacora';
import {
  BitacoraEntrada,
  CategoriaBitacora,
  CATEGORIAS_BITACORA,
  categoriaBitacora,
} from '../../../shared/models/bitacora/bitacora';

@Component({
  selector: 'app-bitacora-admin',
  standalone: true,
  imports: [CommonModule, ReactiveFormsModule],
  templateUrl: './bitacora-admin.html',
  styleUrls: ['./bitacora-admin.css'],
})
export class BitacoraAdminComponent implements OnInit {
  readonly service = inject(BitacoraService);
  private fb = inject(FormBuilder);

  readonly categorias = CATEGORIAS_BITACORA;
  form!: FormGroup;
  readonly modalOpen = signal(false);
  readonly editando = signal<BitacoraEntrada | null>(null);
  readonly guardando = signal(false);
  readonly mensaje = signal<string | null>(null);
  readonly filtro = signal<'todas' | CategoriaBitacora>('todas');
  readonly busqueda = signal('');

  readonly total = computed(() => this.service.entradas().length);

  ngOnInit(): void {
    this.form = this.fb.group({
      fecha: ['', Validators.required],
      titulo: ['', Validators.required],
      categoria: ['contenido', Validators.required],
      descripcion: ['', Validators.required],
    });
    this.service.cargar(true);
  }

  cat(valor: string) {
    return categoriaBitacora(valor);
  }

  contar(cat: CategoriaBitacora): number {
    return this.service.entradas().filter((e) => e.categoria === cat).length;
  }

  filtradas(): BitacoraEntrada[] {
    const f = this.filtro();
    const sinTildes = (t: string) => t.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();
    const palabras = sinTildes(this.busqueda().trim()).split(/\s+/).filter(Boolean);
    return this.service.entradas().filter((e) => {
      if (f !== 'todas' && e.categoria !== f) return false;
      const texto = sinTildes(`${e.titulo} ${e.descripcion} ${e.autor ?? ''} ${String(e.fecha).slice(0, 10)}`);
      return palabras.every((p) => texto.includes(p));
    });
  }

  abrirCrear(): void {
    this.editando.set(null);
    this.form.reset({
      fecha: this.aFechaInput(new Date().toISOString()),
      categoria: 'contenido',
    });
    this.modalOpen.set(true);
  }

  editar(e: BitacoraEntrada): void {
    this.editando.set(e);
    this.form.reset({
      fecha: this.aFechaInput(e.fecha),
      titulo: e.titulo,
      categoria: e.categoria,
      descripcion: e.descripcion,
    });
    this.modalOpen.set(true);
  }

  async guardar(): Promise<void> {
    if (this.form.invalid || this.guardando()) {
      this.form.markAllAsTouched();
      return;
    }
    const v = this.form.value;
    const data: Partial<BitacoraEntrada> = {
      fecha: v.fecha ? new Date(v.fecha + 'T12:00:00').toISOString() : new Date().toISOString(),
      titulo: v.titulo,
      categoria: v.categoria,
      descripcion: v.descripcion,
    };
    this.guardando.set(true);
    try {
      const actual = this.editando();
      if (actual) {
        await this.service.actualizar(actual.id, data);
      } else {
        await this.service.crear({ ...data, autor: this.autor() });
      }
      this.modalOpen.set(false);
      this.mensaje.set(actual ? 'Entrada actualizada.' : 'Entrada registrada en la bitácora.');
    } catch {
      this.mensaje.set('No se pudo guardar la entrada. Intente de nuevo.');
    } finally {
      this.guardando.set(false);
    }
  }

  async eliminar(e: BitacoraEntrada): Promise<void> {
    if (!confirm(`¿Eliminar la entrada "${e.titulo}" de la bitácora?`)) return;
    await this.service.eliminar(e.id);
  }

  private autor(): string {
    try {
      return localStorage.getItem('username') || 'Administrador';
    } catch {
      return 'Administrador';
    }
  }

  private aFechaInput(f?: string | Date | null): string {
    if (!f) return '';
    const d = new Date(f);
    return isNaN(d.getTime()) ? '' : d.toISOString().slice(0, 10);
  }
}
