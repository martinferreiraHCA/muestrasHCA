// Boya "Aguas Vivas" — código para micro:bit V2 (MakeCode, pestaña JavaScript)
// Pegar en https://makecode.microbit.org  →  JavaScript. Se puede volver a Bloques.
//
// Conexiones:
//   (en los pines de la placa de expansión)
//   P1  → señal del módulo vibrador (con transistor)   |  GND → GND
//   P2  → LED azul (pata larga, con resistencia de 100 Ω) |  pata corta → GND
//   Sonido: parlante propio de la micro:bit V2
//
// Botón A: cambia entre SIEMPRE ENCENDIDA y AUTOMÁTICO (solo funciona de noche)
// Botón B: sonido sí / no (el vibrador sigue funcionando)

let automatico = false
let conSonido = true
let activa = true
let brillo = 0
let nota = 0
let UMBRAL_LUZ = 60      // 0 a 255: con menos luz que esto se considera "noche"
let notas = [65, 82, 98, 73]   // tonos graves, en Hz

music.setVolume(255)
basic.showIcon(IconNames.Umbrella)   // lo más parecido a un agua viva :)

input.onButtonPressed(Button.A, function () {
    automatico = !(automatico)
    if (automatico) {
        basic.showString("A")
    } else {
        basic.showString("S")
    }
})

input.onButtonPressed(Button.B, function () {
    conSonido = !(conSonido)
    if (conSonido) {
        basic.showIcon(IconNames.EighthNote)
    } else {
        basic.showIcon(IconNames.No)
    }
})

// 3) MENOS LUZ EN LA COSTA: en modo automático la boya solo trabaja cuando está oscuro
basic.forever(function () {
    if (automatico) {
        activa = input.lightLevel() < UMBRAL_LUZ
    } else {
        activa = true
    }
    basic.pause(1000)
})

// 1) LUCES LED AZULES: el LED sube y baja despacio, como la luz del mar abierto
basic.forever(function () {
    if (activa) {
        brillo = 0
        while (brillo <= 1023) {
            pins.analogWritePin(AnalogPin.P2, brillo)
            brillo += 31
            basic.pause(40)
        }
        brillo = 1023
        while (brillo >= 0) {
            pins.analogWritePin(AnalogPin.P2, brillo)
            brillo += -31
            basic.pause(40)
        }
    } else {
        pins.analogWritePin(AnalogPin.P2, 0)
        basic.pause(500)
    }
})

// 2) SONIDOS DE BAJA FRECUENCIA: tono grave + vibración, en pulsos
basic.forever(function () {
    if (activa) {
        pins.digitalWritePin(DigitalPin.P1, 1)
        if (conSonido) {
            music.playTone(notas[nota], 700)
        } else {
            basic.pause(700)
        }
        pins.digitalWritePin(DigitalPin.P1, 0)
        nota = (nota + 1) % notas.length
        basic.pause(900)
    } else {
        pins.digitalWritePin(DigitalPin.P1, 0)
        basic.pause(500)
    }
})

// Pantalla: olas cuando trabaja, un puntito cuando descansa
basic.forever(function () {
    if (activa) {
        basic.showLeds(`
            . . . . .
            . # . . #
            # . # # .
            . . . . .
            . . . . .
            `)
        basic.showLeds(`
            . . . . .
            # . . # .
            . # # . #
            . . . . .
            . . . . .
            `)
    } else {
        basic.showLeds(`
            . . . . .
            . . . . .
            . . # . .
            . . . . .
            . . . . .
            `)
        basic.pause(1000)
    }
})
