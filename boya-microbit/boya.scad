// Base redonda para la boya "Aguas Vivas"  —  proyecto Do Your Bit
// Un vaso liso de Ø 84 mm × 45 mm, SIN soportes.
// Adentro tiene dos postes con ranura donde se calza la micro:bit parada;
// debajo y a los lados queda lugar para el vibrador y los cables.
//
// "base" = pieza para imprimir | "vista" = con placas de referencia
pieza = "base";

$fn = 96;

// ---------- Medidas (cambiar acá si hace falta más lugar) ----------
R        = 42;    // radio exterior  → diámetro 84 mm
pared    = 2;
h_base   = 45;    // alto
chaflan  = 2;     // chaflán del fondo (evita "pata de elefante")

// ---------- Ranura para el cable USB ----------
usb_ancho = 14;
usb_z     = 5;    // altura desde la mesa donde empieza la ranura

// ---------- Soporte de la micro:bit (parada, entra desde arriba) ----------
mb_ancho  = 52.4; // ancho de la placa con juego
mb_ranura = 2.0;  // ancho de la ranura (la placa mide 1,6 mm)
mb_z      = 20;   // altura del borde de abajo de la placa sobre el piso (lugar para cables)
mb_agarre = 2.2;  // cuánto entra cada borde de la placa en la ranura

module base() {
    difference() {
        rotate_extrude() polygon([[0,0],[R-chaflan,0],[R,chaflan],[R,h_base],[0,h_base]]);
        translate([0,0,pared]) cylinder(r=R-pared, h=h_base);
        // ranura USB: abierta hacia arriba, el cable entra de costado
        hull() {
            translate([0, R-10, usb_z+usb_ancho/2]) rotate([-90,0,0]) cylinder(d=usb_ancho, h=20);
            translate([-usb_ancho/2, R-10, h_base]) cube([usb_ancho, 20, 1]);
        }
    }
}

module soporte_microbit() {
    // dos postes con ranura; la placa apoya en el fondo de la ranura
    for (s = [-1,1]) scale([s,1,1]) difference() {
        translate([mb_ancho/2-mb_agarre, -3.5, 0]) cube([6, 7, h_base]);
        translate([0, -mb_ranura/2, pared+mb_z]) cube([mb_ancho/2, mb_ranura, h_base]);
        // boca en V para que entre fácil
        translate([0, 0, h_base]) rotate([0,90,0]) cylinder(d=5, h=mb_ancho/2, $fn=4);
    }
}

color("gold") { base(); soporte_microbit(); }
if (pieza == "vista")
    color("green") translate([-26,-0.8,pared+mb_z]) cube([52,1.6,43]);
