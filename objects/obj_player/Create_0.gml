//tamanho
image_xscale = 1.25;
image_yscale = 1.25;

// Slide
sliding = false;
slide_timer = 0;
slide_duration = 25;        // quanto tempo dura o slide (em frames)

// Física
grav = 0.75;
veloc_vertical = 0;
veloc_pulo = -17.5;
pulos_restantes = 2;

sprite_run   = Sprite_player_run;
sprite_jump  = Sprite_player_jump;
sprite_slide = Sprite_player_slide;
sprite_die = Sprite_player_die;

//sprite_index = sprite_run;
sprite_index = sprite_die;

// Variáveis de morte
is_dead = false;
death_animation_finished = false;
