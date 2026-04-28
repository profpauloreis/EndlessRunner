
if (!global.game_over) {
    global.pontos += 1; // pontuação por tempo/distância
    
    if (global.pontos % 600 == 0) { // a cada ~10 segundos
        global.velocidade_jogo += 0.4;
    }
}
