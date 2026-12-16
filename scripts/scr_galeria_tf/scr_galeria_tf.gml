// ===== GALERÍA DE TRANSFORMACIONES =====
// global.modo_cliente = true  -> todas las TF disponibles (para el cliente)
// global.modo_cliente = false -> solo las que el jugador ya desbloqueó

// ¿Esta TF se puede usar en la galería?
function galeria_tf_disponible(_tipo) {
    if (variable_global_exists("modo_cliente") && global.modo_cliente) return true;
    if (!variable_global_exists("galeria_items")) return false;
    if (_tipo < 0 || _tipo >= array_length(global.galeria_items)) return false;
    return global.galeria_items[_tipo].unlocked;
}

// Transforma a Gaby como lo haría la enemiga, pero SIN quitarle vida.
// Se llama dentro de obj_jugador (with (obj_jugador) galeria_tf_enemiga(tipo);)
function galeria_tf_enemiga(_tipo) {
    if (is_dead || is_transforming) return;

    // Ya está en esa forma: sale su hit especial (sin daño)
    if (is_transformed && transform_type == _tipo) {
        if (is_hit) return;
        is_hit = true;
        image_index = 0;
        image_speed = 1;
        switch (_tipo) {
            case 8:  golpe_ninfa_especial  = true; sprite_index = spr_gaby_condon_arrugado; break;
            case 9:  golpe_bruja_especial  = true; break;
            case 10: golpe_medusa_especial = true; break;
            case 11: golpe_hada_especial   = true; break;
            case 12: golpe_arpia_especial  = true; break;
            case 13: golpe_iman_especial   = true; iman_pegado = false; break;
            case 14: golpe_dragon_especial = true; break;
            case 15: golpe_arco_especial   = true; arco_paso = 0; arco_agacha = 0; break;
        }
        return;
    }

    // Primera vez (o viene de otra forma): se transforma
    is_hit = false;
    is_transforming = true;
    is_transformed = false;
    hsp = 0;
    vsp = 0;
    image_index = 0;
    image_speed = 1;
    invincible = true;
    alarm[2] = 90;
    transform_type = _tipo;

    switch (_tipo) {
        case 8:
            golpe_ninfa_especial = false;
            sprite_index = spr_gaby_ninfa_transformando;
            break;
        case 9:
            golpe_bruja_especial = false;
            sprite_index = spr_gaby_avion_transformando;
            break;
        case 10:
            golpe_medusa_especial = false;
            sprite_index = spr_gaby_medusa_transformando;
            break;
        case 11:
            golpe_hada_especial = false;
            sprite_index = spr_gaby_hada_transformando;
            break;
        case 12:
            golpe_arpia_especial = false;
            sprite_index = spr_gaby_arpia_transformando;
            break;
        case 13:
            golpe_iman_especial = false;
            iman_pegado = false;
            iman_ang = 0;
            sprite_index = spr_gaby_iman_transformando;
            break;
        case 14:
            golpe_dragon_especial = false;
            dragon_ang = 0;
            dragon_volando = false;
            sprite_index = spr_gaby_dragon_transformando;
            break;
        case 15:
            golpe_arco_especial = false;
            arco_paso = 0;
            arco_agacha = 0;
            arco_ang = 0;
            arco_vsp_prev = 0;
            sprite_index = spr_gaby_arco_transformando;
            break;
    }

    fx_transformacion(x, y, _tipo);
}
