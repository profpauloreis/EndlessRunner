/*
global.pontos += 200;
instance_destroy();
effect_create_layer("Effects", ef_star, x, y, 1.3, c_orange);
*/

if (!global.game_over) {
    global.pontos += 100;
    
    // Cria o texto flutuante
    var txt = instance_create_layer(x, y - 30, "Instances", obj_texto_pontos);
    txt.text = "+200";
    txt.alpha = 1.2;
    
    instance_destroy();        // destrói a carne
}