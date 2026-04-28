if (!global.game_over) {
    var tipo = irandom(100);
    var y_pos = irandom_range(260, 540);
    
    if (tipo < 60) {
        instance_create_layer(room_width + 150, y_pos, "Instances", obj_carne_pequena);
    } else if (tipo < 85) {
        instance_create_layer(room_width + 145, y_pos, "Instances", obj_carne_media);
    } else {
        instance_create_layer(room_width + 140, y_pos, "Instances", obj_carne_grande);
    }
    
    alarm[1] = irandom_range(65, 125);   // carnes mais espaçadas
}