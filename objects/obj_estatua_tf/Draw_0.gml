var _disponible = galeria_tf_disponible(tipo);
var _flota = sin(t * 0.04) * 1.5;
var _base = y + (sprite_get_bbox_bottom(sprite_index) - sprite_get_yoffset(sprite_index)) + 2;

// Base de la estatua
draw_set_color(make_color_rgb(58, 48, 80));
draw_rectangle(x - 16, _base - 4, x + 16, _base, false);

if (_disponible) {
    // Brillo del holograma
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(sprite_index, 0, x, y + _flota, image_xscale * 1.08, image_yscale * 1.08, 0, make_color_rgb(199, 155, 255), 0.35);
    gpu_set_blendmode(bm_normal);
    // Estatua
    draw_sprite_ext(sprite_index, 0, x, y + _flota, image_xscale, image_yscale, 0, make_color_rgb(225, 210, 255), 0.85);
    // Partículas subiendo
    draw_set_color(make_color_rgb(199, 155, 255));
    draw_set_alpha(0.6);
    for (var k = 0; k < 3; k++) {
        var _h = max(1, bbox_bottom - bbox_top);
        var _py = bbox_bottom - ((t * 0.6 + k * 17) mod _h);
        var _pxx = bbox_left + ((t * 0.4 + k * 11) mod max(1, bbox_right - bbox_left));
        draw_rectangle(_pxx, _py, _pxx + 1, _py + 1, false);
    }
    draw_set_alpha(1);
} else {
    // Bloqueada: silueta oscura
    draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, 0, c_black, 0.4);
}

// Nombres arriba
draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
var _top = bbox_top - 6;
if (_disponible) {
    draw_set_color(c_white);
    draw_text_transformed(x, _top - 8, enemiga, 0.4, 0.4, 0);
    draw_set_color(make_color_rgb(255, 179, 179));
    draw_text_transformed(x, _top, "-> " + nombre_tf, 0.4, 0.4, 0);
} else {
    draw_set_color(c_gray);
    draw_text_transformed(x, _top, "???", 0.4, 0.4, 0);
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
