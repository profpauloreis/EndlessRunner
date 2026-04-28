draw_set_font(fnt_score);        // ou cria uma fonte pequena se preferires
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_yellow);
draw_set_alpha(alpha);

draw_text(x, y, text);

draw_set_alpha(1.0);             // volta ao normal