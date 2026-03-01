if(keyboard_check(global.controles[CONTROLES.TAB]) && !global.menu)
{
	exit;	
}

if (restart_reset >= 0){ restart_reset -= 1; }

if(keyboard_check(global.controles[CONTROLES.RESET]) && restart_reset <=0 && !global.menu)
{
	reset = true;
	reset_timer += 1;
}
if(keyboard_check_released(global.controles[CONTROLES.RESET]))
{
	reset = false;
	reset_timer = 0;
}

if(reset_timer >= reset_finished )
{
	room_restart()
}

if(!global.menu) {
#region TROCA DE MUNDO
//Define a entidade player
var _player = find_entity(ENTITY.PLAYER);

var _player_pos = _player.position[active_world];

//Checa se jogador quer trocar
if (keyboard_check_pressed(global.controles[CONTROLES.SPACE]) && !block_dimension) {
	
	//Encontra o outro mundo
	var _other_world = (active_world == WORLD.CLARO)
		? WORLD.ESCURO
		: WORLD.CLARO;
	
	//Encontra qualquer entidade no mesmo espaço do outro lado
	var _e = get_entity(_player_pos.col, _player_pos.line, _other_world, _player);
	
	var _block = tile_blocks_movement(_player_pos.col, _player_pos.line, _other_world, _player)
	
	if (_block || (_e != undefined && _e.is_solid)) { audio_stop_sound(snd_wrong); audio_play_sound(snd_wrong, 1, false) }
	//Se não tiver nada sólido
	if (!_block && (_e == undefined || !_e.is_solid))
	{
		//Troca de mundo
		active_world = _other_world;
		
		audio_stop_sound(snd_change)
		audio_play_sound(snd_change, 1, false)
		
		for (var i = 0; i < array_length(entities); i++)
		{
	        var _ent = entities[i];
	        if (!_ent.exists_in_world[active_world]) continue;
        
	        var _pos = _ent.position[active_world];
	        _ent.x_vis = ((1 - _pos.col) * global.grid) + (global.grid * (global.room_columns-1.5));
	        _ent.y_vis = (_pos.line * global.grid) + global.grid / 2;
			
			
	    }
		
		handle_enter(_player, active_world, _player_pos.col, _player_pos.line)
		
		check_win(next_room, active_world)
	}
}
#endregion

#region MOVIMENTAÇÃO

// Controles de Movimentação
// Delta = +1 para direita, -1 para esquerda
var _r = keyboard_check_pressed(global.controles[CONTROLES.RIGHT])
var _l = keyboard_check_pressed(global.controles[CONTROLES.LEFT])
var _delta = _r - _l;

//se não está parado
if _delta != 0 
{	
	if (_delta > 0) { _player.face_dir = 180 }
	else { _player.face_dir = 0 }
		
	attempt_move(_player, _delta, active_world, next_room)
}
#endregion
}
#region ANIMAÇÃO

for (var i = 0; i < array_length(entities); i++) {
    var _e = entities[i];
    if (!_e.exists_in_world[active_world]) continue;

    var _pos = _e.position[active_world];
    
    // Converte a COL/LINE para X/Y de pixels
    var _target_x = ((1 - _pos.col) * global.grid) + (global.grid * (global.room_columns-1.5));
    var _target_y = (_pos.line * global.grid) + global.grid / 2;
    var _target_z = 0;

	var _dist = point_distance(_e.x_vis, _e.y_vis, _target_x, _target_y)
	
	if (_dist > 0.5)
	{
		 _e.x_vis = lerp(_e.x_vis, _target_x, 0.15);
	     _e.y_vis = lerp(_e.y_vis, _target_y, 0.15);
		 
		 _e.y_vis = lerp(_e.y_vis, _target_y, 0.15);
	}
	else
	{
		 _e.x_vis = _target_x;
	     _e.y_vis = _target_y;
	}
	
    if (_e.is_falling && _dist < 2){
        
		
		var _gravity = 0.2
		_target_z = -14
		var _bounce_limit = -16
       
		
        if (_e.z_vis > _target_z)
		{ 
			_e.z_speed -= _gravity;
			_e.z_vis += _e.z_speed;
        }
		else
		{
			if(_e.z_speed < 0)
			{
				_e.z_vis += _e.z_speed
				_e.z_speed *= 0.5;
				
				if (_e.z_vis <= _bounce_limit)
				{
					_e.z_vis = _bounce_limit
					_e.z_speed = 0
				}
			}
			else
			{
				_e.z_vis = lerp(_e.z_vis, _target_z, 0.15);
				
				if (abs(_e.z_vis - _target_z) < 0.5)
				{
					_e.z_vis = _target_z;
					_e.is_falling = false;
					
					_e.exists_in_world[active_world] = false; // "Desintegra" após cair
			
					obj_world.world[active_world][_pos.col][_pos.line] = TILE.LAKE_FULL
					var _id = obj_world.lake_pos[active_world][_pos.col][_pos.line]
					
					if (_id != -1)
					{
						obj_world.lake_state[_id] = true;
					}
					
					_e.z_speed = 0;
					obj_world.rebuild = true
					audio_stop_sound(snd_splash)
					audio_play_sound(snd_splash, 1, false)
				}
			}
		}
	}
}

if (rebuild)
{
	with(obj_camera){ rebuild_world() }
	rebuild = false;
}
#endregion