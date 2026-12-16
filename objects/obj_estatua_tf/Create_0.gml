enemigo_obj = noone;   // lo pone obj_galeria_tf
tipo = 8;
enemiga = "";
nombre_tf = "";
cooldown = 0;
t = random(100);
base_y = y;
image_speed = 0;

estatua_preparar = function() {
	suelo_y = base_y;
    var _spr = object_get_sprite(enemigo_obj);
    if (_spr != -1) sprite_index = _spr;
    image_index = 0;
    image_speed = 0;
    y = base_y - (sprite_get_bbox_bottom(sprite_index) - sprite_get_yoffset(sprite_index)) - 2;
    base_y = y;
};
tocando = false;