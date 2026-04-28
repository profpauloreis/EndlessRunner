var _y_nuvem = irandom_range(50, 200);
var _nuvem = instance_create_layer(room_width + 100, _y_nuvem, "Instances", obj_nuvem);

// Define a velocidade como uma fração da velocidade do jogo (ex: 30%)
_nuvem.vspeed = 0; 
_nuvem.hspeed = -(global.velocidade_jogo * 0.3); 

// Reinicia o alarme (entre 4 a 8 segundos para não encher o céu)
alarm[3] = game_get_speed(gamespeed_fps) * random_range(4, 8);

