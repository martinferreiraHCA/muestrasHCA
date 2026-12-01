# Boya «Aguas Vivas» para micro:bit (maqueta)

Boya de 8,4 cm para la maqueta del proyecto Do Your Bit. Es un vaso liso con tapa: adentro se
guarda todo suelto (micro:bit, placa de expansión, vibrador, cables) y el cable USB sale por
una ranura del costado.

![Boya](vista_boya.png)
![Corte](vista_corte.png)

## Archivos

| Archivo | Para qué |
|---|---|
| `boya_base.stl` | Vaso con la ranura USB (se imprime tal cual) |
| `boya_tapa.stl` | Tapa cónica lisa (se imprime tal cual, sin soportes) |
| `boya.scad` | Modelo editable en OpenSCAD (medidas arriba del archivo) |
| `boya.js` | Programa para la micro:bit (MakeCode → JavaScript) |

Medidas: Ø 84 mm × 84 mm de alto. Adentro: piso plano de Ø 80 mm, 43 mm de alto hasta el
borde y unos 75 mm en el centro (bajo el cono).

## Impresión

- PLA, capa 0,2 mm, 2 o 3 perímetros, relleno 15 %. **Sin soportes** y sin balsa.
- Las dos piezas son lisas: no tienen puentes ni voladizos de más de 45°.
- La tapa queda mejor en blanco o translúcido para que se vea la luz.
- Si hace falta más lugar, subir `R` o `h_base` en `boya.scad`.
- Si la tapa entra muy justa o muy floja, cambiar `holgura` en `boya.scad`.

## Armado

1. Apoyar la placa de expansión con la micro:bit en el piso del vaso (cinta doble faz si se mueve).
2. Pegar el vibrador contra la pared o el piso del vaso.
3. Pasar el cable USB por la ranura (14 mm de ancho, abierta hacia arriba: sirve a cualquier altura).
4. Opcional: LED azul de 5 mm en el agujero de la punta del cono, desde adentro.
5. Calzar la tapa.

## Conexiones (en los pines de la placa de expansión)

| Pin | Va a |
|---|---|
| P1 | Señal del módulo vibrador |
| P2 | LED azul (pata larga, con resistencia de 100 Ω) |
| 3V / GND | Alimentación del vibrador y pata corta del LED |

El motor suelto no se conecta directo al pin: usar un módulo vibrador (con transistor).

## Programa

Abrir <https://makecode.microbit.org>, proyecto nuevo, pestaña **JavaScript**, pegar `boya.js`
y descargar a la micro:bit (V2, por el parlante).

- **Botón A**: cambia entre *siempre encendida* (S) y *automático* (A, solo trabaja con poca luz).
- **Botón B**: sonido sí / no.
