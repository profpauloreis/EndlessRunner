/*
visible = true;
image_alpha = 1.0;
image_xscale = -0.75;
image_yscale = 0.75;
*/
// Configuração básica
image_xscale = -0.9;
image_yscale = 0.9;
visible = true;

// Comportamento do voador
is_diving = false;           // se está em modo de descida
dive_target_y = 580;         // nível do chão (ajusta se necessário)
normal_y = irandom_range(240, 380);   // altura normal de voo

y = normal_y;
speed_x = global.velocidade_jogo + 1; // voa um pouco mais rápido que o chão