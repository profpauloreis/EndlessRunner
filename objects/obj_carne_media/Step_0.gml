// Movimento para a esquerda
x -= global.velocidade_jogo;

// Rotação suave
image_angle += rot_speed * rot_dir;

// Flutuação vertical suave e natural
y = ystart + sin((current_time * 0.003) + float_offset) * float_amount;

// Destroi quando sai da tela
if (x < -120) {
    instance_destroy();
}