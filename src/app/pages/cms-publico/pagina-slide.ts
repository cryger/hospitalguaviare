import { Component, OnDestroy, computed, input, signal } from '@angular/core';
import { RouterLink } from '@angular/router';
import { ImagenOptimizada } from '../../shared/directives/imagen-optimizada.directive';
import { IconoCms } from '../../shared/components/icono-cms/icono-cms';

/**
 * Carrusel sencillo de imágenes de portada para una página (plantilla con slide).
 * Avanza solo cada 6 s de forma CONTINUA (loop infinito hacia adelante, sin devolverse):
 * se clona la primera imagen al final y, al llegar a ella, se reinicia al inicio sin
 * animación para que el salto sea imperceptible. Las imágenes se muestran completas;
 * se espera que vengan recortadas a una misma relación de aspecto.
 *
 * Si se le pasa `titulo`, muestra el título y la descripción sobre las imágenes con un
 * degradado (igual que el hero de otras páginas).
 */
@Component({
  selector: 'app-pagina-slide',
  imports: [RouterLink, ImagenOptimizada, IconoCms],
  template: `
    @if (imagenes().length) {
      <section class="slide" [class.con-texto]="!!titulo()" aria-roledescription="carrusel" aria-label="Imágenes de la sección">
        <div class="slide-pista" [class.sin-transicion]="!transicion()" [style.transform]="'translateX(-' + indice() * 100 + '%)'">
          @for (src of imagenesLoop(); track $index) {
            <figure class="slide-item">
              <img [appImagen]="src" [anchoMaximo]="1920" sizes="100vw"
                   alt="" [attr.loading]="$index === 0 ? 'eager' : 'lazy'" [attr.fetchpriority]="$index === 0 ? 'high' : null" />
            </figure>
          }
        </div>
        @if (imagenes().length > 1) {
          <button type="button" class="slide-play" (click)="reproduciendo.set(!reproduciendo())"
                  [attr.aria-label]="reproduciendo() ? 'Pausar las imágenes' : 'Reproducir las imágenes'">{{ reproduciendo() ? '❚❚' : '►' }}</button>
          <button type="button" class="slide-nav prev" (click)="ir(-1)" aria-label="Imagen anterior">‹</button>
          <button type="button" class="slide-nav next" (click)="ir(1)" aria-label="Imagen siguiente">›</button>
          <div class="slide-puntos">
            @for (src of imagenes(); track $index; let i = $index) {
              <button type="button" [class.activo]="i === (indice() % imagenes().length)" (click)="indice.set(i)"
                      [attr.aria-label]="'Ir a la imagen ' + (i + 1)" [attr.aria-current]="i === (indice() % imagenes().length) ? 'true' : null"></button>
            }
          </div>
        }
        @if (titulo()) {
          <div class="slide-texto">
            @if (antetitulo()) {
              <a class="antetitulo" [routerLink]="antetituloLink()">{{ antetitulo() }}</a>
            }
            <h1>@if (icono()) { <app-icono-cms class="h1-icono" [valor]="icono()!" /> }{{ titulo() }}</h1>
            @if (descripcion()) { <p class="lead">{{ descripcion() }}</p> }
          </div>
        }
      </section>
    }
  `,
  styleUrl: './pagina-slide.css',
})
export class PaginaSlide implements OnDestroy {
  readonly imagenes = input.required<string[]>();
  /** Opcionales: título, descripción y antetítulo para mostrar sobre el slide. */
  readonly titulo = input<string>('');
  readonly descripcion = input<string>('');
  readonly antetitulo = input<string>('');
  readonly antetituloLink = input<string | null>(null);
  readonly icono = input<string>('');

  /** Posición en la pista (0..n). La posición n es el clon de la primera imagen. */
  readonly indice = signal(0);
  /** Permite desactivar la transición para el salto invisible del loop. */
  readonly transicion = signal(true);
  /** Reproducción automática (control de pausa, WCAG 2.2.2). */
  readonly reproduciendo = signal(true);

  /** Imágenes con la primera clonada al final para el loop continuo. */
  readonly imagenesLoop = computed(() => {
    const a = this.imagenes();
    return a.length > 1 ? [...a, a[0]] : a;
  });

  private readonly timer = setInterval(() => { if (this.reproduciendo()) this.ir(1); }, 6000);
  private reinicio: ReturnType<typeof setTimeout> | null = null;

  /** Avanza (dir=1) o retrocede (dir=-1) de forma continua, sin "devolverse". */
  ir(dir: number): void {
    const n = this.imagenes().length;
    if (n <= 1) return;

    if (dir > 0) {
      // Si ya está en el clon (con un reinicio pendiente), ancla primero al inicio.
      if (this.indice() >= n) {
        if (this.reinicio) { clearTimeout(this.reinicio); this.reinicio = null; }
        this.sinAnimacion(() => this.indice.set(0));
        return;
      }
      // Avanza; al llegar al clon (posición n) reinicia al inicio sin animación.
      this.indice.update((v) => v + 1);
      if (this.indice() >= n) this.saltarA(0, 520);
    } else {
      // Retrocede; si está en la primera, salta al clon (posición n) sin animación y luego anima a n-1.
      if (this.indice() <= 0) {
        this.sinAnimacion(() => this.indice.set(n), () => this.indice.set(n - 1));
      } else {
        this.indice.update((v) => v - 1);
      }
    }
  }

  /** Tras `ms`, reinicia a `pos` sin animación (para el salto invisible del loop). */
  private saltarA(pos: number, ms: number): void {
    if (this.reinicio) clearTimeout(this.reinicio);
    this.reinicio = setTimeout(() => {
      this.sinAnimacion(() => this.indice.set(pos));
    }, ms);
  }

  /** Ejecuta `antes` sin transición y, dos frames después, reactiva la transición y ejecuta `despues`. */
  private sinAnimacion(antes: () => void, despues?: () => void): void {
    this.transicion.set(false);
    antes();
    requestAnimationFrame(() =>
      requestAnimationFrame(() => {
        this.transicion.set(true);
        despues?.();
      }),
    );
  }

  ngOnDestroy(): void {
    clearInterval(this.timer);
    if (this.reinicio) clearTimeout(this.reinicio);
  }
}
