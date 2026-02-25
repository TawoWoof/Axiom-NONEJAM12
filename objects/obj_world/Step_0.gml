#region TROCA DE MUNDO
//Define a entidade player
var _player = find_entity(ENTITY.PLAYER);

var _player_pos = _player.position[active_world];

//Checa se jogador quer trocar
if keyboard_check_pressed(global.troca) {
	
	//Encontra o outro mundo
	var _other_world = (active_world == WORLD.CLARO)
		? WORLD.ESCURO
		: WORLD.CLARO;
	
	//Encontra qualquer entidade no mesmo espaço do outro lado
	var _e = get_entity(_player_pos.col, _player_pos.line, _other_world, _player);
	
	var _block = tile_blocks_movement(_player_pos.col, _player_pos.line, _other_world, _player)
	
	//Se não tiver nada sólido
	if (!_block && (_e == undefined || !_e.is_solid))
	{
		//Troca de mundo
		active_world = _other_world;
		check_win(next_room, active_world)
	}
}
#endregion

#region MOVIMENTAÇÃO

// Controles de Movimentação
// Delta = +1 para direita, -1 para esquerda
var _r = keyboard_check_pressed(global.right)
var _l = keyboard_check_pressed(global.left)
var _delta = _r - _l;

//se não está parado
if _delta != 0 
{	
	
	attempt_move(_player, _delta, active_world, next_room)
}
#endregion