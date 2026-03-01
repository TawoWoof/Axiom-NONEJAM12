///Cria um "Alvo" de movimentção baseado na direção, posição atual e mundo atual
///@arg {Real} _delta Direção do movimento (-1, 0, 1)
///@arg {Real} _col Coluna atual
///@arg {Real} _line Linha atual
///@arg {Real} _world Qual direção de movimento? (0 vertical, 1 horizontal)
function target(_delta, _col, _line, _world)
{
	//Cria uma casa target na posição
	var _target_c = _col
	var _target_l = _line
	
	//Atualiza o target para onde queremos ir
	if(_world == WORLD.CLARO)
	{ _target_c += _delta }
	else
	{ _target_l += _delta }
	
	return [_target_c, _target_l]
}

///Determina se o tile passado permite movimento do player
///@arg {REAL} _tile Tile para conferir no formato TILE.TYPE
function tile_blocks_movement(_col, _line, _world, _entity)
{
	//Pega o tile da posição
	var _tile = get_tile(_col, _line, _world)
	
	switch (_tile)
	{
		case TILE.VOID:
		case TILE.WALL:
			if(!global.menu)
			{
				return true;
			}
		break;
		case TILE.GATE:
		//pega o ID e verifica se está fechado
			var _id = obj_world.gate_pos[_world][_col][_line];
			if(obj_world.gate_state[_id] == GATE.CLOSE)
			{
				return true;
			}
		break;
		
		case TILE.HOLE:
		case TILE.LAKE_EMPTY:
			if(_entity.type == ENTITY.PLAYER){ return true }
		break;
		default:
			return false;
	}
}

///Determina se uma entidade X pode empurrar a entidade Y
///@arg {Struct} _pusher Quem está empurrando
///@arg {Struct} _target Quem está sendo empurrado
function can_push(_pusher, _target)
{
	//Confere se target é empurrável
	if(!_target.pushable){ return false; }
	
	//Confere se pode empurrar
	if (!_pusher.pusher){ return false }
	
	//Atribui pesos
	var _w1 = _pusher.weight;
	var _w2 = _target.weight;
	
	//confere se excede peso
	if (_w1 + _w2 >= 2){ return false; }
	
	return true;
}

///Verifica se pode mover na DIMENSÃO ATUAL
///@arg {Struct} _entity Entidade a ser movida
///@arg {Real} _delta Direção a ser movida
///@arg {Real} _world Axis a ser utilizado
///@arg {Real} _axis Eixo de movimento
///@arg {Real} _depth Ignora recursão infinita
function can_move(_entity, _delta, _world, _axis = _world, _depth = 0)
{
	if (_depth > 16){ return false;}
	
	//Se a entidade está trancada na dimensão atual, não move
	if (_entity.locked_in_active_world && _world == active_world){ return false }
	
	//Pega posição no mundo atual
	var _pos = _entity.position[_world];
    
	//faz um target onde queremos ir
    var _tt = target(_delta, _pos.col, _pos.line, _axis);
    var _tc = _tt[0];
    var _tl = _tt[1];
	
	//pega coluna e linhas da room
	var _rm_lines = global.room_lines;
	var _rm_columns = global.room_columns;

    // Bloqueia se Fora do mapa
    if (_tc < 0 || _tc >= _rm_columns){ return false; }
    if (_tl < 0 || _tl >= _rm_lines){ return false; }

    // Tile bloqueia?
    if (tile_blocks_movement(_tc, _tl, _world, _entity)){ return false; }

    // Tem entidade lá?
    var _other = get_entity(_tc, _tl, _world);

	//se tiver entidade
    if (_other != undefined)
    {
		//É solida?
        if (_other.is_solid)
		{
			//Dá pra empurrar?
			if(!_other.pushable)
			{
				//Se não dá, bloqueia.
				return false;
			}else
			{
				//EU posso empurrar?
				if (!can_push(_entity, _other)){ return false; }
			
				//Se é empurrável, validar se ela pode mover
				if (!can_move(_other, _delta, _world, _axis, _depth+1)){ return false; }
			}    
		}
    }
    return true;
}