// ======= PONTUAÇÃO (Canto Superior Esquerdo) =======
draw_set_font(fnt_score);           // fonte maior para pontuação
// Sombra preta para melhor contraste
draw_set_color(c_black);
// Cor principal da pontuação (amarelo dourado forte - muito contrastante)
draw_set_color(#FFEE00);        // Amarelo dourado brilhante
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(45, 35, "Pontos: " + string(floor(global.pontos)));


// ======= GAME OVER (Centro) =======
if (global.game_over && obj_player.death_animation_finished) {
    // Fundo semi-transparente escuro
    draw_set_color(c_black);
    draw_set_alpha(0.75);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1.0);
    
    // GAME OVER - Vermelho forte com sombra
    draw_set_font(fnt_big);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_set_color(c_black);
    draw_text(room_width/2 + 3, room_height/2 - 77, "GAME OVER");
    
    draw_set_color(#FF3333);        // Vermelho vivo e contrastante
    draw_text(room_width/2, room_height/2 - 80, "GAME OVER");
    
    // Pontuação final
    draw_set_font(fnt_score);
    draw_set_color(c_white);
    draw_text(room_width/2, room_height/2 - 10, "Pontuação Final: " + string(floor(global.pontos)));
    
    // Instrução de restart
    draw_set_color(#FFFF00);
    draw_text(room_width/2, room_height/2 + 85, "Pressione R para Reiniciar");
	
	// ====================== REINICIAR COM R ======================
    if (keyboard_check_pressed(ord("R"))) {
        room_restart();
    }
}


// ======= INSTRUÇÕES (Canto Superior Direito) =======
draw_set_font(fnt_small);
draw_set_halign(fa_right);
draw_set_valign(fa_top);

// Sombra para as instruções
draw_set_color(c_black);
draw_text(room_width - 38, 38, "Pular: ESPAÇO ou W");
draw_text(room_width - 38, 68, "Slide: S ou SETA BAIXO");
draw_text(room_width - 38, 98, "Reiniciar: R");

// Texto principal das instruções (branco com tom ciano para contraste)
draw_set_color(#CCFFEE);        // Ciano claro bem visível
draw_text(room_width - 40, 35, "Pular: ESPAÇO ou W");
draw_text(room_width - 40, 65, "Slide: S ou SETA BAIXO");
draw_text(room_width - 40, 95, "Reiniciar: R");