// Boya "Aguas Vivas" para maqueta  —  proyecto Do Your Bit
// Versión chica y fácil de imprimir: Ø 84 mm, alto ~84 mm, SIN soportes.
// Dos piezas lisas: BASE (vaso) y TAPA (cono).
// Adentro va todo suelto: micro:bit + placa de expansión + vibrador + cables.
//
// Elegir qué pieza exportar:  "base" | "tapa" | "conjunto" | "corte"
pieza = "conjunto";

$fn = 96;

// ---------- Medidas (cambiar acá si hace falta más lugar) ----------
R        = 42;    // radio exterior  → diámetro 84 mm
pared    = 2;
h_base   = 45;    // alto del vaso
chaflan  = 2;     // chaflán del fondo (evita "pata de elefante")

r_punta  = 5;     // punta plana del cono
d_led    = 5.2;   // agujero para LED azul de 5 mm (0 = sin agujero)

holgura  = 0.25;  // juego entre tapa y base
h_labio  = 5;     // cuánto entra la tapa en la base

// ---------- Ranura para el cable USB ----------
usb_ancho = 14;
usb_z     = 5;    // altura desde la mesa donde empieza la ranura

// ---------- Placas de referencia (solo para ver si entran, no se imprimen) ----------
exp_x = 60; exp_y = 45; exp_h = 15;   // placa de expansión (cambiar por la real)
mb_vertical = true;                   // micro:bit parada en la expansión

h_tapa  = h_base + 2;
z_punta = h_tapa + (R - r_punta);     // cono a 45°

// =====================================================
module base() {
    difference() {
        // vaso
        rotate_extrude() polygon([[0,0],[R-chaflan,0],[R,chaflan],[R,h_base],[0,h_base]]);
        translate([0,0,pared]) cylinder(r=R-pared, h=h_base);
        // borde superior en chaflán a 45°: ahí asienta y se centra la tapa
        rotate_extrude() polygon([[R-pared-holgura-1, h_base-pared-holgura-1],[R+1,h_base+1],
                                  [R-pared-holgura-1, h_base+1]]);
        // ranura USB: abierta hacia arriba, el cable entra de costado
        hull() {
            translate([0, R-10, usb_z+usb_ancho/2]) rotate([-90,0,0]) cylinder(d=usb_ancho, h=20);
            translate([-usb_ancho/2, R-10, h_base]) cube([usb_ancho, 20, 1]);
        }
    }
}

module tapa() {
    ri = R - pared - holgura;         // radio exterior del labio
    difference() {
        rotate_extrude() difference() {
            // cono + aro + labio (el labio arranca con chaflán a 45°: sin soportes)
            polygon([[0,h_base-h_labio],[ri,h_base-h_labio],[ri,h_base-pared-holgura],
                     [R,h_base],[R,h_tapa],[r_punta,z_punta],[0,z_punta]]);
            // hueco interior
            polygon([[0,h_base-h_labio-1],[ri-pared,h_base-h_labio-1],[ri-pared,h_tapa],
                     [0, h_tapa + (ri-pared)]]);
        }
        if (d_led > 0) translate([0,0,h_tapa]) cylinder(d=d_led, h=R+10);
    }
}

module fantasmas() {
    color("dimgray") translate([-exp_x/2,-exp_y/2,pared]) cube([exp_x,exp_y,exp_h]);
    if (mb_vertical) color("green") translate([-26,-0.8,pared+exp_h-6]) cube([52,1.6,43]);
    else color("green") translate([-26,-21.5,pared+exp_h]) cube([52,43,1.6]);
    color("blue") translate([0,0,z_punta-6]) cylinder(d=5,h=8.5);
}

if (pieza == "base") base();
else if (pieza == "tapa") translate([0,0,-(h_base-h_labio)]) tapa();
else if (pieza == "corte") {
    difference() { union() { color("gold") base(); color("orangered") tapa(); }
                   translate([0,-200,-1]) cube([200,200,200]); }
    fantasmas();
}
else { color("gold") base(); color("orangered") tapa(); }
