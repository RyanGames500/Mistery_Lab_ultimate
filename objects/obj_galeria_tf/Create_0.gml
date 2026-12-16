// ===== Arma la galería de transformaciones =====
// Piso de abajo: pociones (tarritos). Piso de arriba: estatuas de las enemigas.

piso_y   = 736;   // parte de arriba del suelo del cuarto
arriba_y = 544;   // altura del piso de arriba (plataformas atravesables)
t = 0;

// Crea una plataforma atravesable (sin número, porque el Draw de la plataforma lo dibuja en este room)
crear_plataforma = function(_x, _y) {
    var _p = instance_create_depth(_x, _y, 80, obj_plataforma_atravesable);
    _p.enumeracion = "";
    return _p;
};

// Piso de arriba
for (var _px = 128; _px <= 768; _px += 96) crear_plataforma(_px, arriba_y);
// Escalones para subir (uno a cada lado, debajo del piso de arriba)
crear_plataforma(128, 640);
crear_plataforma(768, 640);

// --- Pociones (sin la Bola). item_id = número de la TF ---
var _pociones = [
    { item: 3, nombre: "Globo"   },
    { item: 4, nombre: "Nube"    },
    { item: 5, nombre: "Abeja"   },
    { item: 6, nombre: "Tobogan" },
    { item: 7, nombre: "Sucubo"  },
];
var _px_poc = [176, 288, 400, 656, 816];
for (var i = 0; i < array_length(_pociones); i++) {
    var _ped = instance_create_depth(_px_poc[i], piso_y, 90, obj_pedestal_pocion);
    _ped.item_id = _pociones[i].item;
    _ped.nombre  = _pociones[i].nombre;
}

// --- Enemigas (estatuas). tipo = número de la TF que dan ---
var _enemigas = [
    { obj: obj_ninfa_vacio,      tipo: 8,  enemiga: "Ninfa del Vacio",     tf: "Condon" },
    { obj: obj_bruja_viento,     tipo: 9,  enemiga: "Bruja del Viento",    tf: "Avion"  },
    { obj: obj_medusa_celestial, tipo: 10, enemiga: "Medusa Celestial",    tf: "Globos" },
    { obj: obj_hada_eterica,     tipo: 11, enemiga: "Hada Eterica",        tf: "Hada"   },
    { obj: obj_arpia_nebular,    tipo: 12, enemiga: "Arpia Nebular",       tf: "Arpia"  },
    { obj: Ingeniera_Magnetica,  tipo: 13, enemiga: "Ingeniera Magnetica", tf: "Iman"   },
    { obj: obj_bestia_acorasada, tipo: 14, enemiga: "Bestia Acorazada",    tf: "Dragon" },
    { obj: obj_Trituradora,      tipo: 15, enemiga: "Trituradora",         tf: "Arco"   },
];
for (var i = 0; i < array_length(_enemigas); i++) {
    var _e = _enemigas[i];
    var _est = instance_create_depth(170 + i * 92, arriba_y, 90, obj_estatua_tf);
    _est.enemigo_obj = _e.obj;
    _est.tipo        = _e.tipo;
    _est.enemiga     = _e.enemiga;
    _est.nombre_tf   = _e.tf;
    with (_est) estatua_preparar();
}
