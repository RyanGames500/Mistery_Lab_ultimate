t++;

var _disponible = galeria_tf_disponible(item_id);

// Crea / reaparece el tarrito cuando Gaby vuelve a ser Gaby
if (_disponible && !instance_exists(tarro)) {
    var _libre = true;
    if (instance_exists(obj_jugador)) {
        _libre = !obj_jugador.is_transformed && !obj_jugador.is_transforming && abs(obj_jugador.x - x) > 24;
    }
    if (_libre) {
        if (respawn > 0) {
            respawn--;
        } else {
            tarro = instance_create_depth(x - 5, y - 16 - 21, 50, obj_powerup);
            tarro.item_id = item_id;
            respawn = 20;
            repeat (8) {
                var _ch = instance_create_depth(x, y - 26, 40, obj_efecto_chispa);
                _ch.dir = random(360);
                _ch.image_blend = make_color_rgb(159, 216, 255);
            }
        }
    }
}

// Si se bloquea (modo jugador) y el tarro existe, lo quita
if (!_disponible && instance_exists(tarro)) {
    instance_destroy(tarro);
    tarro = noone;
}

// Hace flotar el tarrito
if (instance_exists(tarro)) {
    tarro.y = (y - 16 - 21) + sin(t * 0.06) * 2;
}
