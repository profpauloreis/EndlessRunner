// Gravidade
veloc_vertical += grav;

// === DUPLO SALTO ===
if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W"))) {
    if (pulos_restantes > 0) {
        veloc_vertical = veloc_pulo;
        pulos_restantes--;
        sprite_index = sprite_jump;
    }
}

// === SLIDE ===
if ((keyboard_check(ord("S")) || keyboard_check(vk_down)) && no_chao && !sliding) {
    sliding = true;
    slide_timer = slide_duration;
    sprite_index = sprite_slide;
    image_yscale = 0.55;        // achata o player
    image_xscale = 1.25;         // opcional: deixa um pouco mais largo
}

if (sliding) {
    slide_timer--;
    
    if (slide_timer <= 0) {
        sliding = false;
        sprite_index = sprite_run;     // volta à animação de corrida
        image_yscale = 1.25;              // ← VOLTA AO TAMANHO NORMAL
        image_xscale = 1.25;              // volta ao tamanho normal
    }
}

// Movimento vertical
y += veloc_vertical;

// Colisão com o chão
if (place_meeting(x, y + 1, obj_ground)) {
    while (place_meeting(x, y, obj_ground)) y -= 1;
    y += 1;
    veloc_vertical = 0;
    no_chao = true;
    pulos_restantes = 2;
    
    if (!sliding) sprite_index = sprite_run;
} else {
    no_chao = false;
}

// Impede cair para fora da tela
if (y > room_height + 100) {
    global.game_over = true;
}


// ====================== MORTE ======================
if (is_dead) {
    veloc_vertical = 0;
    sliding = false;
    
    // Força a animação a correr
    if (image_speed == 0) image_speed = 0.5;
    
    if (image_index >= image_number - 1) {
        death_animation_finished = true;
        image_speed = 0;		
    }
}