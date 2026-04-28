if (!global.game_over) {
    instance_create_layer(room_width + 30, 720, "Instances", obj_ground);
    
    // Tempo ajustado para sprite de 300px
    //alarm[2] = max(14, floor(300 / global.velocidade_jogo * 0.9));
	alarm[2] = 15;
}