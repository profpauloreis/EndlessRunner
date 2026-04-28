// Verifica se a animação que acabou de passar é a de morte
if (sprite_index == sprite_die) {
    image_speed = 0; // Para a animação
    image_index = image_number - 1; // Trava no último frame
}
