if (fade_out) {
    alpha += fade_speed;
    if (alpha >= 1) {
        room_goto_next(); // Muda para a sala do jogo quando estiver tudo preto
        fade_out = false;   // Começa a clarear na nova sala
    }
} else {
    alpha -= fade_speed;
    if (alpha <= 0) {
        instance_destroy(); // Destrói o objeto quando terminar o efeito
    }
}
