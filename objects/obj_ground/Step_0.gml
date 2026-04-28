// Move o chão para a esquerda
x -= global.velocidade_jogo;

// Destrói só quando estiver bem fora da tela (evita destruir cedo demais)
if (x < -350) {     
    instance_destroy();
}
