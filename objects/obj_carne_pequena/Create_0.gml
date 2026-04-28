// === ANIMAÇÃO REFINADA ===
rot_speed = random_range(1.8, 3.2);     // rotação mais suave e natural
rot_dir = choose(1, -1);

// Flutuação mais elegante
float_speed = random_range(0.7, 1.1);   // velocidade da flutuação
float_amount = random_range(4, 7);      // altura da flutuação (mais suave)
float_offset = random(6.28);         // fase aleatória (melhor distribuição)

// Tamanho por tipo de carne (mais realista)
if (object_index == obj_carne_grande) {
    image_xscale = 1.35;
    image_yscale = 1.35;
    float_amount = 5;                   // carne grande flutua menos
    rot_speed *= 0.75;                  // roda mais devagar
} else if (object_index == obj_carne_media) {
    image_xscale = 1.25;
    image_yscale = 1.25;
} else {
    image_xscale = 1.15;
    image_yscale = 1.15;
}

ystart = y;   // guarda posição original