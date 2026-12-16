var _disponible = galeria_tf_disponible(item_id);

// Pedestal
draw_set_color(make_color_rgb(74, 65, 110));
draw_rectangle(x - 13, y - 9, x + 13, y, false);
draw_set_color(make_color_rgb(107, 95, 160));
draw_rectangle(x - 15, y - 12, x + 15, y - 9, false);

// Brillo detrás del tarrito
if (_disponible && instance_exists(tarro)) {
    gpu_set_blendmode(bm_add);
    draw_set_alpha(0.25 + 0.1 * sin(t * 0.1));
    draw_circle_color(x, y - 26, 13, make_color_rgb(159, 216, 255), c_black, false);
    draw_set_alpha(1);
    gpu_set_blendmode(bm_normal);
}

// Tarrito bloqueado (en gris)
if (!_disponible) {
    draw_sprite_ext(sprTransform1, 0, x - 5, y - 16 - 21, 1, 1, 0, c_black, 0.4);
}

// Nombre
draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_color(_disponible ? c_white : c_gray);
draw_text_transformed(x, y - 44, _disponible ? nombre : "???", 0.5, 0.5, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
