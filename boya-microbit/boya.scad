// Boya "Aguas Vivas" para maqueta  —  proyecto Do Your Bit
// Diámetro 100 mm, alto ~107 mm. Dos piezas: BASE (vaso liso) y TAPA (cono + farol).
// Adentro va todo suelto: micro:bit + placa de expansión + vibrador + cables.
// La base tiene una ranura lateral para el cable USB.
//
// Elegir qué pieza exportar:  "base" | "tapa" | "conjunto" | "corte"
pieza = "conjunto";

$fn = 96;

// ---------- Medidas generales ----------
R        = 50;    // radio exterior (boya de 10 cm)
pared    = 2.4;
h_base   = 50;    // alto del vaso
r_fondo  = 46;    // radio del fondo plano
h_chafl  = 4;     // chaflán inferior

r_torre  = 20;    // radio exterior del farol
z_cono   = h_base + 2 + (R - r_torre);      // cono a 45°
z_torre  = z_cono + 10;                     // alto del farol
r_punta  = 4.5;
z_punta  = z_torre + (r_torre - r_punta);   // techo a 45°
d_led    = 5.2;   // agujero para LED azul de 5 mm (0 = sin agujero)

holgura  = 0.2;   // juego entre tapa y base
h_labio  = 6;     // cuánto entra la tapa en la base

// ---------- Ranura para el cable USB ----------
usb_ancho = 14;   // entra la ficha micro-USB con su capuchón
usb_z     = 6;    // altura desde la mesa donde empieza la ranura

// ---------- Placas de referencia (solo para ver si entran, no se imprimen) ----------
exp_x = 60; exp_y = 45; exp_h = 15;   // placa de expansión (cambiar por la real)
mb_vertical = true;                   // micro:bit parada en la expansión

// =====================================================
module perfil_base_ext() {
    polygon([[-r_fondo,0],[r_fondo,0],[R,h_chafl],[R,h_base],[-R,h_base],[-R,h_chafl]]);
}
module perfil_tapa_ext() {
    polygon([[-R,h_base],[R,h_base],[R,h_base+2],[r_torre,z_cono],[r_torre,z_torre],
             [r_punta,z_punta],[-r_punta,z_punta],[-r_torre,z_torre],[-r_torre,z_cono],[-R,h_base+2]]);
}
module medio() { intersection() { children(); translate([0,-500]) square([500,1000]); } }

module cascara_base_2d() {
    medio() difference() {
        perfil_base_ext();
        hull() { offset(delta=-pared) perfil_base_ext();
                 translate([0,10]) offset(delta=-pared) perfil_base_ext(); }
        // borde superior en chaflán: la tapa se centra sola
        polygon([[R-pared-holgura, h_base-pared-holgura],[R+1,h_base+1],[R+1,h_base+2],
                 [0,h_base+2],[0,h_base-pared-holgura]]);
    }
}
module cascara_tapa_2d() {
    medio() {
        difference() {
            perfil_tapa_ext();
            offset(delta=-pared) perfil_tapa_ext();
            translate([-(R-pared), h_base-10]) square([2*(R-pared), 10+pared+0.1]);
        }
        // labio que entra en la base + asiento en chaflán
        polygon([[R-pared-holgura-2.2, h_base-h_labio],[R-pared-holgura, h_base-h_labio],
                 [R-pared-holgura, h_base-pared-holgura],[R, h_base],[R, h_base+2],
                 [R-pared-holgura-2.2, h_base+2]]);
    }
}

module base() {
    difference() {
        rotate_extrude() cascara_base_2d();
        // ranura USB: abierta hacia arriba, el cable entra de costado
        translate([-usb_ancho/2, 0, usb_z]) hull() {
            translate([usb_ancho/2, R-10, usb_ancho/2]) rotate([-90,0,0]) cylinder(d=usb_ancho, h=20);
            translate([0, R-10, h_base]) cube([usb_ancho, 20, 1]);
        }
    }
}

module ventana() {
    rotate([90,0,0]) translate([0,0,-R]) linear_extrude(R)
        polygon([[-6,z_cono+2],[6,z_cono+2],[6,z_torre-5],[0,z_torre+1],[-6,z_torre-5]]);
}
module tapa() {
    difference() {
        rotate_extrude() cascara_tapa_2d();
        for (a = [45:90:359]) rotate([0,0,a]) ventana();
        if (d_led > 0) translate([0,0,z_torre]) cylinder(d=d_led, h=50);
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
