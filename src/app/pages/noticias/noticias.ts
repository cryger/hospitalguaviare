import { Component, computed, inject, OnInit } from '@angular/core';
import { DatePipe } from '@angular/common';
import { RouterLink } from '@angular/router';
import { CmsService } from '../../shared/services/cms/cms.service';
import { ImagenOptimizada } from '../../shared/directives/imagen-optimizada.directive';

interface NoticiaTarjeta {
  id: number;
  categoria: string;
  titulo: string;
  resumen: string;
  fecha: Date;
  imagen: string | null;
  alt: string;
  url: string;
}

/**
 * Teaser de noticias del inicio: muestra las 3 noticias más recientes del CMS
 * (entradas publicadas de tipo "noticia"). El listado completo, con buscador,
 * filtros y paginación, vive en la página /noticias.
 */
@Component({
  selector: 'app-noticias',
  standalone: true,
  imports: [ImagenOptimizada, DatePipe, RouterLink],
  templateUrl: './noticias.html',
  styleUrls: ['./noticias.css'],
})
export class NoticiasPublicComponent implements OnInit {
  private cms = inject(CmsService);

  /** Cuántas noticias se muestran en el inicio. */
  readonly cantidad = 3;

  private readonly noticias = computed<NoticiaTarjeta[]>(() => {
    const multimedia = this.cms.multimediaPorId();
    return this.cms
      .entradas()
      .filter((e) => e.tipo === 'noticia' && this.cms.esEntradaPublica(e))
      .filter((e) => {
        const p = this.cms.paginaPorId().get(e.paginaId);
        return !!p && this.cms.esPublica(p);
      })
      .map((e) => {
        const img = e.imagenDestacadaId ? multimedia.get(e.imagenDestacadaId) : undefined;
        return {
          id: e.id,
          categoria: this.cms.paginaPorId().get(e.paginaId)?.titulo ?? 'Noticias',
          titulo: e.titulo,
          resumen: e.resumen ?? '',
          fecha: new Date(e.fechaPublicacion || e.creadoEn),
          imagen: img?.tipo === 'imagen' ? img.url : null,
          alt: img?.alt || '',
          url: this.cms.urlEntrada(e),
        };
      });
  });

  /** Total de noticias publicadas (para el enlace "Ver todas"). */
  readonly total = computed(() => this.noticias().length);

  /** Las más recientes para el inicio. */
  readonly recientes = computed(() =>
    [...this.noticias()].sort((a, b) => b.fecha.getTime() - a.fecha.getTime()).slice(0, this.cantidad),
  );

  ngOnInit(): void {
    this.cms.cargar();
  }
}
