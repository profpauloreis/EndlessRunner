// Atualiza a velocidade constantemente para reagir ao aumento da dificuldade
hspeed = -(global.velocidade_jogo * 0.3);
if (x < -120) {
    instance_destroy();
}
