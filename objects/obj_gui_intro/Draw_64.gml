var _center_x = display_get_gui_width() / 2;
var _base_y   = display_get_gui_height() * 0.2;
var _inst_y   = display_get_gui_height() * 0.8;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// --- TÍTULO ---
draw_set_font(fnt_intro); 
draw_set_color(c_green);
// Afastei o PREIS'S um pouco mais para cima (-40 em vez de -25)
draw_text(_center_x, _base_y - 40, "PREIS'S");

draw_set_font(fnt_big);
draw_set_color(c_black); // Sombra
draw_text(_center_x + 3, _base_y + 33, "ENDLESS GAME"); 
draw_set_color(#FF3333); // Vermelho
// Afastei o ENDLESS GAME um pouco mais para baixo (+30 em vez de +20)
draw_text(_center_x, _base_y + 30, "ENDLESS GAME");

// --- INSTRUÇÃO ---
draw_set_font(fnt_small);
draw_set_color(#FFFF00);
draw_text(_center_x, _inst_y, "Pressione I para Iniciar");

