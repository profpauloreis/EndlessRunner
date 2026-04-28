/*
global.pontos += 350;     // carne rara = muitos pontos
instance_destroy();
effect_create_layer("Effects", ef_star, x, y, 1, c_yellow);
*/

if (!global.game_over) {
    global.pontos += 350;
    
    // Cria o texto flutuante
    var txt = instance_create_layer(x, y - 30, "Instances", obj_texto_pontos);
    txt.text = "+100";
    txt.alpha = 1.2;
    
    instance_destroy();        // destrói a carne
}