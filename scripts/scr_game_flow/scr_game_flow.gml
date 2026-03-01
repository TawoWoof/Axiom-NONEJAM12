///Verifica a condição de vitória
///@arg {Asset.GMRoom} _next_room A próxima sala
///@arg {Real} _world Mundo a ser utilizado
function check_win(_next_room, _world)
{
	
	//Pega posição do player
	var _player = find_entity(ENTITY.PLAYER)
	var _pos = _player.position[_world]
	
	//Pega entidade na casa atual
	var _e = get_entity(_pos.col, _pos.line, _world, _player)
	
	//Se for FLAG
	if (_e != undefined && _e.type == ENTITY.FLAG)
	{
		audio_stop_sound(snd_win)
		audio_play_sound(snd_win, 1, false)
		
		obj_world.alarm[0] = 30
	}
}


///Executa fim de jogo
function game_over()
{
	show_message("Você Caiu no Buraco")
	room_restart()
}