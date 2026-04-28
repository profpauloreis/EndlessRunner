// Desenha o fundo semi-transparente
draw_set_color(c_black);
draw_set_alpha(0.75);
// Usamos room_width/height para cobrir a sala toda
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1.0);
