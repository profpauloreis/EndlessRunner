/*
// Collision Event - obj_voador com obj_player
if (!global.game_over) {
    global.game_over = true;
    global.velocidade_jogo = 0;
    
    // Opcional: efeito de impacto (podes remover depois)
    effect_create_layer("Effects", ef_smoke, x, y, 1.5, c_gray);
}
*/

/*
if (!global.game_over) {
    with (other) {              // "other" é o player
        if (!is_dead) {
            is_dead = true;
            sprite_index = sprite_die;
            image_speed = 1.0;
            image_index = 0;
            veloc_vertical = 0;
            sliding = false;
            
            global.game_over = true;
            global.velocidade_jogo = 0;
        }
    }
}
*/

if (!global.game_over) {
    with (other) {
        is_dead = true;
        sprite_index = sprite_die;   // força a mudança de sprite
        image_speed = 0.5;                  // 0.5 = mais visível que 2 fps
        image_index = 0;
        veloc_vertical = 0;
        sliding = false;
        
        global.game_over = true;
        global.velocidade_jogo = 0;
        
        show_debug_message("Morte ativada - sprite de morte carregado");
    }
}