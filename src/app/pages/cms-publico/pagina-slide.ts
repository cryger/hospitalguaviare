import { Component, OnDestroy, input, signal } from '@angular/core';
import { ImagenOptimizada } from '../../shared/directives/imagen-optimizada.directive';

/**
 * Carrusel sencillo de imágenes de portada para una página (plantilla con slide).
 * Avanza solo cada 6 s y permite navegar con flechas y puntos. Las imágenes se
 * muestran completas (sin recorte por CSS); se espera que vengan ya recortadas
 * a una misma relación de aspecto para que no haya saltos de alto.
 */
@Component({
  selector: 'app-pagina-slide',
  imports: [ImagenOptimizada],
  template: `
    @if (imagenes().length) {
      <section class="slide" aria-roledescription="carrusel" aria-label="Imágenes de la sección">
        <div class="slide-pista" [style.transform]="'translateX(-' + indice() * 100 + '%)'">
          @for (src of imagenes(); track src; let i = $index) {
            <figure class="slide-item">
              <img [appImagen]="src" [anchoMaximo]="1600" sizes="(max-width: 980px) 100vw, 980px"
                   alt="" [attr.loading]="i === 0 ? 'eager' : 'lazy'" />
            </figure>
          }
        </div>
        @if (imagenes().length > 1) {
          <button type="button" class="slide-nav prev" (click)="ir(-1)" aria-label="Imagen anterior">‹</button>
          <button type="button" class="slide-nav next" (click)="ir(1)" aria-label="Imagen siguiente">›</button>
          <div class="slide-puntos" role="tablist">
            @for (src of imagenes(); track src; let i = $index) {
              <button type="button" [class.activo]="i === indice()" (click)="indice.set(i)"
                      [attr.aria-label]="'Ir a la imagen ' + (i + 1)" [attr.aria-selected]="i === indice()"></button>
            }
          </div>
        }
      </section>
    }
  `,
  styleUrl: './pagina-slide.css',
})
export class PaginaSlide implements OnDestroy {
  readonly imagenes = input.required<string[]>();
  readonly indice = signal(0);

  private readonly timer = setInterval(() => {
    const n = this.imagenes().length;
    if (n > 1) this.indice.set((this.indice() + 1) % n);
  }, 6000);

  ir(dir: number): void {
    const n = this.imagenes().length;
    if (n) this.indice.set((this.indice() + dir + n) % n);
  }

  ngOnDestroy(): void {
    clearInterval(this.timer);
  }
}
