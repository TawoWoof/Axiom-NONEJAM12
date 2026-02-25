///Converte os TILEMAPS para ARRAY de mundo
///@arg {String} _layer_name Nome da layer em forma "String"
function load_world_from_tilemap(_layer_name)
{
	//Transforma o nome da layer em ID
	var _layer_id = layer_get_id(_layer_name);
	
	//Retorna o ID do TILEMAP na LAYER
    var _tilemap_id = layer_tilemap_get_id(_layer_id);

	var _rm_lines = room_lines();
	
	//loopar pela room todas > se maior que metade, escuro
	var _rm_columns_temp = global.room_columns;
	var _rm_columns = _rm_columns_temp * 2
	
	//Para cada COLUNA
    for (var c = 0; c < _rm_columns; c++)
    {
		//Para cada LINHA
        for (var l = 0; l < _rm_lines; l++)
        {
			//Setta world claro
			var _world_id = WORLD.CLARO
			
			//Muda pra escuro se a posição for da metade direita
			if(c >= _rm_columns_temp)
			{_world_id = WORLD.ESCURO}
			
			//Setta a posição no mundo real
			var _true_c = c;
			
			//Altera a posição pra bater com o mundo escuro
			if(_world_id == WORLD.ESCURO){ _true_c -= _rm_columns_temp }
			
			//Pega informação da célula na (Coluna, Linha)
            var _tiledata = tilemap_get(_tilemap_id, c, l);
            
			//Pega o indice da célula(acima) - AKA: Converte em numero pro enumerador processar
			var _tile_index = tile_get_index(_tiledata);
			
			//Adiciona o Tile no Array de Mundo
            obj_world.world[_world_id][_true_c][l] = _tile_index;
			
			//Lida com casos especiais
			
			switch (_tile_index)
			{
				case TILE.LAKE_EMPTY:
					var _other_world = _world_id == WORLD.CLARO ? WORLD.ESCURO : WORLD.CLARO
					
					var _id = array_length(obj_world.lake_id)
					
					if(obj_world.lake_pos[_other_world][_true_c][l] == -1)
					{
						obj_world.lake_pos[_world_id][_true_c][l] = _id
						obj_world.lake_id[_id] = [[_world_id, _true_c, l]]
						obj_world.lake_state[_id] = false
						
					}else{
						var _nid = obj_world.lake_pos[_other_world][_true_c][l]
						
						obj_world.lake_pos[_world_id][_true_c][l] = _nid
						array_push(obj_world.lake_id[_nid], [_world_id, _true_c, l])
					}
				break;
				default:
				break;
			}
        }
    }
}

///Cria um ARRAY para marcadores de TILE ESPECIAL
///@arg {Any} _default O valor padrão de tiles normais. -1 por padrão.
function marker_array(_default = -1)
{
	var _arr = []
	var _rm_columns = global.room_columns;
	var _rm_lines = global.room_lines;
	
	for (var w = 0; w < 2; w++)
	{
		_arr[w] = []
		for (var c = 0; c < _rm_columns; c++)
		{
			_arr[w][c] = [];
			for (var l = 0; l < _rm_lines; l++)
			{
				_arr[w][c][l] = _default
			}
		}
	}
	return _arr;
}

///Retorna a tile na posição selecionada
///@arg {Real} _c Coluna desejada
///@arg {Real} _l Linha desejada
///@arg {Real} _world Mundo desejado
function get_tile(_c, _l, _world)
{
	return obj_world.world[_world][_c][_l]
}

///Altera a gate no mundo
///@arg {Real} _world Mundo do tile em WORLD.TYPE
///@arg {Real} _col Coluna do tile
///@arg {Real} _line Linha do tile
///@arg {Real} _state Estado novo
function set_gate(_world, _col, _line, _state)
{
	//Pega ID do tile
	var _id = obj_world.gate_pos[_world][_col][_line];
	
	//Altera o estado baseado no ID
	obj_world.gate_state[_id] = _state;
}