# Boya «Aguas Vivas» para micro:bit

Boya de 10 cm para el proyecto Do Your Bit: guía a las aguas vivas lejos de la costa con
**luz azul**, **sonidos graves + vibración**, y solo se enciende **cuando está oscuro**.

![Boya](vista_boya.png)
![Corte](vista_corte.png)

## Archivos

| Archivo | Para qué |
|---|---|
| `boya_base.stl` | Casco (se imprime tal cual, fondo plano sobre la cama) |
| `boya_tapa.stl` | Tapa con cono y farol (se imprime tal cual, sin soportes) |
| `boya.scad` | Modelo editable en OpenSCAD (medidas arriba del archivo) |
| `boya.js` | Programa para la micro:bit (MakeCode → JavaScript) |

Medidas: Ø 100 mm × 104 mm de alto (111 mm de ancho contando la argolla).

## Impresión

- PLA, capa 0,2 mm, 3 perímetros, relleno 15 %. **Sin soportes.**
- La tapa queda mejor en blanco o translúcido para que se vea la luz.
- Si la tapa entra muy justa o muy floja, cambiar `holgura` en `boya.scad`.

## Qué va adentro

1. **Vibrador** (motor tipo moneda de 10 mm): en el aro del piso, pegado con su adhesivo.
   Si es un módulo más grande, se pega con cinta doble faz en el piso al lado.
2. **Portapilas 2×AAA**: en el corral del piso (hueco de 56 × 28 mm).
3. **micro:bit**: acostada sobre los apoyos, con la pantalla hacia arriba y el conector
   dorado hacia el lado contrario al vibrador. Queda lugar para pinzas cocodrilo.
4. **LED azul de 5 mm**: se mete desde adentro en el agujero de la punta del farol.

## Conexiones

| micro:bit | Va a |
|---|---|
| P1 | Señal del módulo vibrador |
| P2 | Pata larga del LED azul, con resistencia de 100 Ω |
| 3V | Alimentación del módulo vibrador |
| GND | GND del vibrador y pata corta del LED |

**Importante:** el motor no se conecta directo al pin (pide más corriente de la que el pin
puede dar). Usar un módulo vibrador con transistor o un transistor aparte.

## Programa

Abrir <https://makecode.microbit.org>, proyecto nuevo, pestaña **JavaScript**, pegar `boya.js`
y descargar a la micro:bit (V2, por el parlante).

- **Botón A**: cambia entre *siempre encendida* (S) y *automático* (A, solo trabaja con poca luz).
- **Botón B**: sonido sí / no.
- `UMBRAL_LUZ` regula qué tan oscuro tiene que estar en modo automático.

## Si va al agua

Flota con la unión de la tapa por encima del agua, pero **no es estanca**: las ventanas del
farol están abiertas y el PLA impreso puede filtrar. Para una prueba en agua, barnizar el casco
por dentro o meter la electrónica en una bolsa con cierre, y sellar la tapa con cinta.
