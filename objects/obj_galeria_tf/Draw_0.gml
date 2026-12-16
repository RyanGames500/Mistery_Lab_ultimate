// ===== Fondo de laboratorio =====
var _c1 = make_color_rgb(24, 20, 40);
var _c2 = make_color_rgb(42, 34, 64);
draw_rectangle_color(0, 0, room_width, room_height, _c1, _c1, _c2, _c2, false);

// Franjas verticales suaves
draw_set_alpha(0.04);
draw_set_color(c_white);
for (var _fx = 0; _fx < room_width; _fx += 160) {
    draw_rectangle(_fx, 0, _fx + 80, piso_y, false);
}
draw_set_alpha(1);

// Suelo y paredes con el estilo del laboratorio
with (obj_wall) {
    draw_set_color(make_color_rgb(59, 53, 85));
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
    draw_set_color(make_color_rgb(95, 87, 138));
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + 2, false);
}

// Títulos de cada piso
draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(142, 203, 255));
draw_text_transformed(176, piso_y + 24, "POCIONES", 0.6, 0.6, 0);
draw_set_color(make_color_rgb(255, 159, 159));
draw_text_transformed(200, arriba_y - 110, "TF DE ENEMIGAS", 0.6, 0.6, 0);

// Aviso del modo
var _cliente = variable_global_exists("modo_cliente") && global.modo_cliente;
draw_set_color(_cliente ? make_color_rgb(125, 255, 154) : make_color_rgb(255, 179, 107));
draw_text_transformed(room_width / 2, arriba_y - 140, _cliente ? "MODO CLIENTE: todo desbloqueado" : "Solo las TF desbloqueadas", 0.5, 0.5, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
