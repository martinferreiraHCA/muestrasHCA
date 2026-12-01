// Base redonda para la boya "Aguas Vivas"  —  proyecto Do Your Bit
// Un vaso liso de Ø 84 mm × 45 mm, SIN soportes.
// Adentro se apoya la micro:bit con su placa de expansión, el vibrador y los cables.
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

// ---------- Placas de referencia (no se imprimen) ----------
exp_x = 60; exp_y = 45; exp_h = 15;   // placa de expansión (cambiar por la real)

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

color("gold") base();
if (pieza == "vista") {
    color("dimgray") translate([-exp_x/2,-exp_y/2,pared]) cube([exp_x,exp_y,exp_h]);
    color("green") translate([-26,-0.8,pared+exp_h-6]) cube([52,1.6,43]);
}
