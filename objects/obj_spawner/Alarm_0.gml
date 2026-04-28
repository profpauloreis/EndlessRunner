/* CODIGO INICIAL E ESTA OK
if (!global.game_over) {
    
    var chance = irandom(100);
    
    if (chance < 45) {
        // Ossos no chão (45% das vezes)
        instance_create_layer(room_width + 130, 580, "Instances", obj_osso);
        
    } else if (chance < 75) {
        // Voador (30% das vezes)
        var y_pos = irandom_range(240, 420);
        instance_create_layer(room_width + 150, y_pos, "Instances", obj_voador);
        
    } else {
        // Intervalo sem obstáculo (25% das vezes) - dá respiro ao jogador
        // (útil para não ficar sufocante)
    }
    
    // Velocidade de spawn - quanto maior o número, mais lento
    alarm[0] = 48;     // ≈ 0.8 segundos entre spawns (bom equilíbrio inicial)
}

*/

if (!global.game_over) {
    
    var chance = irandom(100);
    
    if (chance < 48) {
        // Ossos no chão
        instance_create_layer(room_width + 130, 580, "Instances", obj_osso);
        
    } else if (chance < 78) {
        // Voador
        var y_pos = irandom_range(240, 420);
        instance_create_layer(room_width + 150, y_pos, "Instances", obj_voador);
        
    } 
    // 22% de chance de não spawnar nada (dá respiro ao jogador)

    // ================== DIFICULDADE PROGRESSIVA ==================
    // A cada 800 pontos aumenta um pouco a dificuldade
    if (global.pontos > 0 && global.pontos % 800 == 0) {
        global.velocidade_jogo += 0.35;     // aumenta velocidade
        show_debug_message("Dificuldade aumentada! Velocidade = " + string(global.velocidade_jogo));
    }
    
    // O spawn fica mais rápido com o tempo (mas não demasiado rápido)
    alarm[0] = max(35, 52 - floor(global.velocidade_jogo * 1.8));
}