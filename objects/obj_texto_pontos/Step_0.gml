y += vy;                 // faz o texto subir
vy *= 0.95;              // desacelera gradualmente (efeito suave)

alpha -= 0.018;          // vai desaparecendo lentamente

life--;
if (life <= 0 || alpha <= 0) {
    instance_destroy();
}