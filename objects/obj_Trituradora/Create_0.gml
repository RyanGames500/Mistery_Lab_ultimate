enum ESTADO_TRITURADORA { ESPERA, PREPARACION, CAIDA, GOLPE, RECUPERACION }

estado = ESTADO_TRITURADORA.ESPERA;
timer = 60;
temblor = 0;
vel_caida = 0;
onda_timer = 0;

// Posiciones (el destino se busca solo: el primer suelo debajo de ella)
y_original = y;
y_destino = y;
while (!place_meeting(x, y_destino + 1, obj_wall) && y_destino < room_height + 64) y_destino++;
alto_pie = bbox_bottom - y;      // distancia del origen a la base de la máscara

// Ritmo (a 60 fps) - mantenlo constante para que se pueda sincronizar
rango_activacion = 360;          // solo trabaja si Gaby está así de cerca
rango_onda = 160;                // alcance horizontal de la onda de choque
tiempo_espera = 100;
tiempo_aviso = 40;
tiempo_golpe = 35;
ventana_onda = 10;               // frames en que la onda puede dañar
vel_subida = 2;
fuerza_impacto = 5;

// Vida y efectos
hp = 60;
hit_next = 0;
stun_timer = 0;

// Daño estándar a Gaby
hacer_dano = function() {
    if (!instance_exists(obj_jugador)) return;
    var _ex = x;
    with (obj_jugador) {
        if (!is_dead && !is_transforming && !invincible) {
            player_take_damage(1, false, 1);
            if (global.hp <= 0) {
                is_dead = true;
            }
            invincible = true;
            alarm[2] = 90;

            var _dir_empuje = sign(x - _ex);
            if (_dir_empuje == 0) _dir_empuje = 1;
            hsp = _dir_empuje * 4;
            vsp = -3;
        }
    }
};

// Al aplastarla en la caída transforma a Gaby en Arco (TF 15)
transformar_gaby = function() {
    if (!instance_exists(obj_jugador)) return;
    var _ex = x;
    with (obj_jugador) {
        if (!is_dead && !is_transforming && !invincible) {
            var _dir_empuje = sign(x - _ex);
            if (_dir_empuje == 0) _dir_empuje = 1;

            // CASO A: ya es Arco -> golpe especial
            if (is_transformed && transform_type == 15) {
                if (!is_hit) {
                    player_take_damage(1, false, 1);
                    image_speed = 1;
                    golpe_arco_especial = true;
                    hsp = _dir_empuje * 4;
                    vsp = -3;
                }
            }
            // CASO B: primera vez -> se transforma en Arco
            else {
                global.hp -= 1;
                if (global.hp <= 0) { is_dead = true; }

                invincible = true;
                alarm[2] = 90;

                if (!is_dead) {
                    golpe_arco_especial = false;
                    arco_paso = 0;
                    arco_agacha = 0;
                    arco_ang = 0;
                    arco_vsp_prev = 0;

                    is_transforming = true;
                    is_transformed = false;
                    hsp = 0;
                    vsp = 0;
                    image_index = 0;
                    image_speed = 1;

                    transform_type = 15;
                    sprite_index = spr_gaby_arco_transformando;
                    fx_transformacion(x, y, transform_type);

                    // Desbloqueo seguro en galería
                    if (variable_global_exists("galeria_items")) {
                        if (transform_type < array_length(global.galeria_items)) {
                            global.galeria_items[transform_type].unlocked = true;
                            if (script_exists(asset_get_index("guardar_galeria"))) {
                                guardar_galeria();
                            }
                        }
                    }
                }
            }
        }
    }
};
