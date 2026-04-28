/*
x -= global.velocidade_jogo;

if (x < -150) {
    instance_destroy();
}
*/

// Movimento horizontal
x -= global.velocidade_jogo;

// === LÓGICA DE MERGULHO (Dive) ===
if (!is_diving) {
    // 30% de chance de iniciar mergulho quando está perto do player
    if (x < room_width * 0.75 && irandom(100) < 30) {
        is_diving = true;
        dive_target_y = 480;        // nível onde o player precisa deslizar
    }
} else {
    // Desce suavemente até ao alvo
    y = lerp(y, dive_target_y, 0.08);   // 0.08 = velocidade de descida suave
    
    // Se já chegou perto do alvo, para de descer
    if (abs(y - dive_target_y) < 15) {
        y = dive_target_y;
    }
}

// Destroi quando sai da tela
if (x < -150) {
    instance_destroy();
}