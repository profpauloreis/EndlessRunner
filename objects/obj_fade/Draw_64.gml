draw_set_alpha(alpha);
draw_set_color(c_black);
// Desenha um retângulo que cobre toda a interface do utilizador
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1); // Reset da transparência para outros objetos
