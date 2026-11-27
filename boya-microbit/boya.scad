// Boya "Aguas Vivas" para micro:bit  —  proyecto Do Your Bit
// Diámetro 100 mm, alto ~104 mm. Dos piezas: BASE (casco) y TAPA (cono + farol).
// Adentro: micro:bit acostada, portapilas 2xAAA debajo, vibrador en el piso
// y un LED azul de 5 mm en la punta del farol.
//
// Elegir qué pieza exportar:  "base" | "tapa" | "conjunto" | "corte"
pieza = "conjunto";

$fn = 96;

// ---------- Medidas generales ----------
R        = 50;    // radio exterior (boya de 10 cm)
pared    = 2.4;
h_base   = 42;    // alto del casco
r_fondo  = 38;    // radio del fondo plano (para que se pare sola)
h_chafl  = 12;    // alto del chaflán inferior

r_torre  = 20;    // radio exterior del farol
z_cono   = 74;    // donde termina el cono y empieza el farol
z_torre  = 88;    // donde termina el farol y empieza el techo
r_punta  = 4.5;
z_punta  = z_torre + (r_torre - r_punta);   // techo a 45°
d_led    = 5.2;   // agujero para LED azul de 5 mm

holgura  = 0.2;   // juego entre tapa y base
h_labio  = 6;     // cuánto entra la tapa en la base

// ---------- micro:bit ----------
mb_x = 52.4;      // ancho (con juego)
mb_y = 43.4;      // alto (con juego)
mb_e = 1.6;       // espesor de la placa
z_mb = pared + 24; // altura de la cara de abajo de la placa

// ---------- Portapilas 2xAAA y vibrador ----------
pila_x = 56; pila_y = 28;       // hueco para el portapilas
pila_cy = -5.5;                 // centro del portapilas en Y
d_vib  = 10.4;                  // motor vibrador tipo moneda de 10 mm
h_vib  = 3;
vib_y  = 20;

// =====================================================
// Perfiles 2D (se giran con rotate_extrude)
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
        // hueco interior, abierto hacia arriba
        hull() { offset(delta=-pared) perfil_base_ext();
                 translate([0,10]) offset(delta=-pared) perfil_base_ext(); }
        // borde superior en chaflán: la tapa se centra sola
        polygon([[R-pared-holgura, h_base-pared-holgura],[R+1,h_base+1-0],[R+1,h_base+2],[0,h_base+2],[0,h_base-pared-holgura]]);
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

// =====================================================
// BASE
// =====================================================
module soporte_microbit() {
    hx = mb_x/2; hy = mb_y/2;
    for (s = [-1,1]) scale([s,1,1]) {
        // pared lateral que centra la placa
        translate([hx, -10, 0]) cube([pared, hy+12, z_mb+3]);
        // dos apoyos bajo el borde de la placa
        for (y = [-10, 6]) translate([hx-2.5, y, 0]) cube([2.6, 8, z_mb]);
        // tope de atrás (lado del USB)
        translate([20, hy, 0]) cube([hx+pared-20, 2, z_mb+3]);
        // tope del lado del conector, entre los pines grandes (deja lugar a los cocodrilos)
        translate([16.5-1.5, -hy-6, 0]) cube([3, 6, z_mb+3]);
        translate([16.5-1.5, -hy-0.1, 0]) cube([3, 1.6, z_mb]);
        // refuerzo bajo
        translate([16.5, -hy-2.2, 0]) cube([hx+pared-16.5, 2, z_mb-10]);
    }
}
module corral_pilas() {
    e = 1.6;
    translate([0, pila_cy, 0]) difference() {
        translate([-pila_x/2-e, -pila_y/2-e, 0]) cube([pila_x+2*e, pila_y+2*e, pared+5]);
        translate([-pila_x/2, -pila_y/2, -1]) cube([pila_x, pila_y, 20]);
        // cortes para pasar cables y sacar el portapilas con el dedo
        translate([-10, -50, -1]) cube([20, 100, 20]);
        translate([-50, -6, -1]) cube([100, 12, 20]);
    }
}
module aro_vibrador() {
    translate([0, vib_y, 0]) difference() {
        cylinder(d=d_vib+3.2, h=pared+h_vib);
        translate([0,0,-1]) cylinder(d=d_vib, h=20);
        translate([-1.5,0,-1]) cube([3,20,20]);   // salida de cables
    }
}
module ojal() {
    // argolla lateral para atar el fondeo (hilo o cadena)
    rotate([0,0,180]) rotate([90,0,0]) translate([0,0,-2.5]) linear_extrude(5)
        difference() {
            polygon([[R-1,7],[R+11,19],[R+11,25],[R-1,33]]);
            translate([R+5.5,22]) circle(d=5);
        }
}
module base() {
    rotate_extrude() cascara_base_2d();
    intersection() {
        union() { soporte_microbit(); corral_pilas(); aro_vibrador(); }
        rotate_extrude() medio() perfil_base_ext();
    }
    ojal();
}

// =====================================================
// TAPA
// =====================================================
module ventana() {
    // ventana del farol con punta a 45° (se imprime sin soportes)
    rotate([90,0,0]) translate([0,0,-R]) linear_extrude(R)
        polygon([[-6,z_cono+2],[6,z_cono+2],[6,z_torre-7],[0,z_torre-1],[-6,z_torre-7]]);
}
module tapa() {
    difference() {
        rotate_extrude() cascara_tapa_2d();
        for (a = [45:90:359]) rotate([0,0,a]) ventana();
        translate([0,0,z_torre]) cylinder(d=d_led, h=50);
    }
}

// =====================================================
// Piezas de referencia (no se imprimen)
// =====================================================
module fantasmas() {
    color("green") translate([-26,-21.5,z_mb]) cube([52,43,mb_e]);
    color("dimgray") translate([-26.5,pila_cy-13,pared]) cube([53,26,15]);
    color("silver") translate([0,vib_y,pared]) cylinder(d=10,h=2.7);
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
