# Base redonda para la boya «Aguas Vivas» (micro:bit)

Vaso de Ø 84 mm × 45 mm para la maqueta del proyecto Do Your Bit. Adentro tiene dos postes con
ranura donde la micro:bit se calza parada, entrando desde arriba; debajo (20 mm) y a los lados
queda lugar para el vibrador y los cables. El cable USB sale por la ranura del costado.

![Base](vista_boya.png)

| Archivo | Para qué |
|---|---|
| `boya_base.stl` | La base, lista para imprimir |
| `boya.scad` | Modelo editable en OpenSCAD (medidas arriba del archivo) |
| `boya.js` | Programa para la micro:bit (MakeCode → JavaScript) |

- Interior: piso plano de Ø 80 mm, 43 mm de alto. Ranura USB de 14 mm, abierta hacia arriba.
- Impresión: PLA, capa 0,2 mm, **sin soportes** y sin balsa, apoyada sobre el fondo.
- Si la micro:bit entra floja o apretada, cambiar `mb_ranura`; la altura a la que queda es `mb_z`.
- Si hace falta más lugar, subir `R` o `h_base` en `boya.scad`.

## Conexiones

| Pin | Va a |
|---|---|
| P1 | Señal del módulo vibrador (con transistor, no el motor suelto) |
| P2 | LED azul (pata larga, con resistencia de 100 Ω), opcional |
| 3V / GND | Alimentación del vibrador y pata corta del LED |

## Programa

Pegar `boya.js` en la pestaña **JavaScript** de <https://makecode.microbit.org> y descargar a la
micro:bit V2. Botón A: siempre encendida / automático (solo con poca luz). Botón B: sonido sí / no.
