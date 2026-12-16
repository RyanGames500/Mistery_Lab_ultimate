t++;
if (cooldown > 0) cooldown--;

// Solo cuenta si Gaby está justo enfrente de ESTA estatua
var _toca = false;
if (instance_exists(obj_jugador)) {
    _toca = abs(obj_jugador.x - x) < 16 && abs(obj_jugador.y - suelo_y) < 24;
}

// Transforma solo cuando Gaby LLEGA (no cada frame mientras está encima)
if (_toca && !tocando && cooldown <= 0 && galeria_tf_disponible(tipo)) {
    var _t = tipo;
    with (obj_jugador) galeria_tf_enemiga(_t);
    cooldown = 60;
}
tocando = _toca;