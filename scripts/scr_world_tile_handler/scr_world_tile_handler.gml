///Carrega tiles quebráveis (pontes)
///@arg {Asset.GMObject}	_marker Objeto marcador
///@arg {Real}				_tile_type Tipo de Objeto em TILE.TYPE
///@arg {Array}				_position_array Array mundial de posições Array[][][]
///@arg {Array}				_state_array	Array de estado.  HP, OPEN/CLOSE, ETC. controlado por ID OU GROUP
///@arg {Array}				_id_array		Array de ID. Localização na room -> ID
///@arg {Array}				_mode_id		Array de Logica.  AND / OR / XOR / undefined
///@arg {Array}				_group_array	Array de Grupo. ID -> ID(instancia, GROUP)
function tile_from_marker(_marker, _tile_type, _position_array, _state_array, _id_array, _mode_id = undefined, _group_array = undefined, _last_state = undefined)
{
	//Com o OBJETO marcador
	with(_marker)
	{
		//Pega a posição baseado em posição global
		var _coords = coord_convert(id)
		
	    var _w = _coords[0];
	    var _c = _coords[1];
	    var _l = _coords[2];
		
		//Ajusta coluna baseado em mundo
	    if (_w == WORLD.ESCURO){ _c -= global.room_columns; }
		
		//Muda o tipo de tile para o tile especial
	    obj_world.world[_w][_c][_l] = _tile_type;
		
		var _position_return = is_undefined(_group_array) ? link_id : group
		
		//Salva a posição no Array
		_position_array[_w][_c][_l] = _position_return;
		
		//Salva o estado no Array
		if(is_undefined(_group_array))
		{
			_state_array[link_id] = initial_state
		}else{
			_state_array[group] = initial_state
		}
		
		//Salva o ID no Array
		if(array_length(_id_array) <= link_id)
		{
			_id_array[link_id] = []
		}
		
		if(!is_array(_id_array[link_id]))
		{
			_id_array[link_id] = []
		}
		
		array_push(_id_array[link_id], [_w, _c, _l]);
		
		if(!is_undefined(_group_array))
		{
			if(array_length(_group_array) <= link_id)
			{
				_group_array[link_id] = []
			}
			
			array_push(_group_array[link_id], group);
		}
		
		if(!is_undefined(_mode_id))
		{
			if(!is_undefined(logic_mode))
			{
				if(array_length(_mode_id) <= link_id)
				{
					_mode_id[link_id] = logic_mode
				}
			}
		}
		
		if(!is_undefined(_last_state))
		{
			if(is_undefined(_group_array))
			{
				if(array_length(_last_state) <= link_id)
				{
					_last_state[link_id] = false;
				}
			}else{
				if(array_length(_last_state) <= group)
				{
					_last_state[group] = false;
				}	
			}
		}
		
		//Exclui a instância
	    instance_destroy();
	}
}

///Carrega todos tiles speciais
function load_special_tiles()
{
	//Fragile
	tile_from_marker(obj_fragile_marker, TILE.FRAGILE, obj_world.fragile_pos, obj_world.fragile_state, obj_world.fragile_id)
	
	//Gate
	tile_from_marker(obj_gate_marker, TILE.GATE, obj_world.gate_pos, obj_world.gate_state, obj_world.gate_id, obj_world.gate_mode, undefined, obj_world.gate_last_state)
	
	//Switch
	tile_from_marker(obj_switch_marker, TILE.SWITCH, obj_world.switch_pos, obj_world.switch_state, obj_world.switch_id, obj_world.switch_mode, obj_world.switch_group)
	
	//Button
	tile_from_marker(obj_button_marker, TILE.BUTTON, obj_world.button_pos, obj_world.button_state, obj_world.button_id, obj_world.button_mode, obj_world.button_group, obj_world.button_last_state)
}


///Lida com tiles especiais quando uma entidade entra em contato
///@arg {Struct} _entity Entidade que entrou no tile
///@arg {Real} _world Mundo que ocorreu
///@arg {Real} _col  Coluna que ocorreu
///@arg {Real} _line  Linha que ocorreu
function handle_enter(_entity, _world, _col, _line)
{
	//Pega o tile da posição
	var _tile = get_tile(_col, _line, _world)
		
	//Define comportamento de acordo com tile
	switch (_tile)
	{
		case TILE.HOLE:
			//Deleta entidade do mundo
			if(_entity.type == ENTITY.PLAYER)
			{
				game_over()
				break;
			}
			_entity.exists_in_world[_world] = false;
			_entity.position[_world] = undefined;
		break;
		case TILE.LAKE_EMPTY:
			
			if(_entity.type != ENTITY.BOX){ break; }
			_entity.is_falling = true;
			//Deleta entidade do mundo
			//_entity.exists_in_world[_world] = false;
			//_entity.position[_world] = undefined;
			
			//Preenche o tile
			//obj_world.world[_world][_col][_line] = TILE.LAKE_FULL
			//var _id = obj_world.lake_pos[_world][_col][_line]
			//obj_world.lake_state[_id] = true;
			
			//Encontra o outro mundo
			var _other_world = (_world == WORLD.CLARO) ? WORLD.ESCURO : WORLD.CLARO
			//Pega o tile do outro mundo
			var _tile2 = get_tile(_col, _line, _other_world)
			
			if(_tile2 == TILE.LAKE_EMPTY)
			{
				obj_world.world[_other_world][_col][_line] = TILE.LAKE_FULL
			}
		break;
		case TILE.SWITCH:
			
			//Ignora se não for player
			if (_entity.type != ENTITY.PLAYER){ return; }
			
			//Confirma se é possível mudar
		    var _group = obj_world.switch_pos[_world][_col][_line];
		    if (_group == -1){ return; }
			
			//SWITCH
			
	        obj_world.switch_state[_group] = !obj_world.switch_state[_group];
			obj_world.rebuild = true
			audio_stop_sound(snd_splash)
			audio_play_sound(snd_splash, 1, false)
		break;
		default:
		break;
	}
}

///Lida com tiles especiais quando uma entidade sai dele
///@arg {Struct} _entity Entidade que saiu do tile
///@arg {Real} _world Mundo que ocorreu
///@arg {Real} _col  Coluna que ocorreu
///@arg {Real} _line  Linha que ocorreu
function handle_exit(_entity, _world, _col, _line)
{
	//Pega o tile da posição
	var _tile = get_tile(_col, _line, _world);
	
	if(!_entity.exists_in_world[_world]){ return }
	
	//Define comportamento de acordo com tile
	switch (_tile)
	{
		case TILE.FRAGILE:
			
			//Se não for player, ignora
			if (_entity.type != ENTITY.PLAYER) return;
			
			//Pega o ID da tile
			var _id = obj_world.fragile_pos[_world][_col][_line]
			if (_id == -1){ return }
			
			//Reduz durabilidade
		    obj_world.fragile_state[_id] -= 1;
			
			//Se zerar durabilidade
			if (obj_world.fragile_state[_id] <= 0)
		    {	
				audio_stop_sound(snd_splash)
				audio_play_sound(snd_splash, 1, false)
				var _root = obj_world.fragile_id[_id]
				
				//Encontra todos tiles com o ID
				for (var i = 0; i < array_length(_root); i++)
				{
					var _root_i = _root[i]
					var _id_w = _root_i[0]
					var _id_c = _root_i[1]
					var _id_l = _root_i[2]
					
					//Substitui tile por buraco
					obj_world.world[_id_w][_id_c][_id_l] = TILE.HOLE;
				}
		    }
			obj_world.rebuild = true
		break;
		default:
		break;
	}   
}

///Lida com tiles especiais a todo momento
function handle_always()
{
	var _needs_rebuild = false;
	// Desativa todos botões
	for (var i = 0; i < array_length(obj_world.button_state); i++)
    {
        obj_world.button_state[i] = false;
    }
	// Desativa todos lagos
	for (var i = 0; i < array_length(obj_world.lake_state); i++)
    {
        if(!obj_world.lake_state[i])
		{
			var _pos = obj_world.lake_id[i]
			
			for(var ii = 0; ii < array_length(_pos); ii++)
			{
				var _pos2 = _pos[ii];
				var _w = _pos2[0];
				var _c = _pos2[1];
				var _l = _pos2[2];
				
				obj_world.world[_w][_c][_l] = TILE.LAKE_EMPTY
			}
		}
    }
	
	 // Verifica TODAS entidades
    for (var i = 0; i < array_length(obj_world.entities); i++)
    {
        var _entity = obj_world.entities[i];
        
        for (var w = 0; w < array_length(obj_world.world); w++)
        {
            if (!_entity.exists_in_world[w]) continue;
            
			//Pega posição da entidade
            var _pos = _entity.position[w];
			
			//Pega tile que a entidade está (active tile)
            var _tile = get_tile(_pos.col, _pos.line, w);
			
			//Define comportamento de acordo com tile - MUNDO ATIVO
			switch (_tile)
			{
				case TILE.BUTTON:
					//Pega ID do botão
					var _id = obj_world.button_pos[w][_pos.col][_pos.line];
					
					
	                if (_id != -1)
	                {
						
						//Ativa botão
	                    obj_world.button_state[_id] = true;
						
						obj_world.rebuild = true;
	                }
				break;
				default:
				break;
			}
			
			//Encontra o outro mundo
			var _other_world = (w == WORLD.CLARO) ? WORLD.ESCURO : WORLD.CLARO
			
			var _tile2 = get_tile(_pos.col, _pos.line, _other_world)
			//Define comportamento de acordo com tile - MUNDO INATIVO
			switch (_tile2)
			{
				case TILE.LAKE_EMPTY:
					if(_tile != TILE.LAKE_EMPTY)
					{
						if(_entity.type != ENTITY.BOX){ break; }
						obj_world.world[_other_world][_pos.col][_pos.line] = TILE.LAKE_FULL
						_needs_rebuild = true;
					}
				break;
				default:
				break;
			}
        }
    }
	
	for (var i = 0; i < array_length(obj_world.gate_state); i++)
	{
		//var _input_switch = safe_array(obj_world.switch_state, i);
		
		var _input_switch = false;
		var _sw_id =  safe_array(obj_world.switch_group, i)
		var _states = []
		
		//RESOLVE SWITCH
		if(_sw_id != undefined)
		{
			for (var j = 0; j < array_length(_sw_id); j++)
			{
				var _id = _sw_id[j]
				var _estado =  safe_array(obj_world.switch_state, _id)
			
				array_push(_states, _estado)
			}
			_input_switch = array_logic(_states, safe_array(obj_world.switch_mode, i))			
		}
		
		//RESOLVE O RESTO
		//var _input_button = safe_array(obj_world.button_state, i);
		
		var _input_button = false;
		var _bt_id =  safe_array(obj_world.button_group, i)
		var _bt_states = []
		
		//RESOLVE SWITCH
		if(_bt_id != undefined)
		{
			for (var j = 0; j < array_length(_bt_id); j++)
			{
				var _id = _bt_id[j]
				var _estado =  safe_array(obj_world.button_state, _id)
			
				array_push(_bt_states, _estado)
			}
			_input_button = array_logic(_bt_states, safe_array(obj_world.button_mode, i))			
		}
		show_message(_bt_id)
		_input_button = (is_undefined(_input_button)) ? return_logic(obj_world.gate_mode[i]) : _input_button
		_input_switch = (is_undefined(_input_switch)) ? return_logic(obj_world.gate_mode[i]) : _input_switch
	
		
		switch(obj_world.gate_mode[i])
		{
			case LOGIC.AND:
				obj_world.gate_state[i] = _input_switch && _input_button;
			break;
			
			case LOGIC.OR:
				obj_world.gate_state[i] = _input_switch || _input_button;
			break;
			
			case LOGIC.XOR:
				obj_world.gate_state[i] = _input_switch ^^ _input_button;
			break;
			
			case undefined:
			break;
		}
	}
	
	for (var i = 0; i < array_length(obj_world.button_state); i++)
	{
		//show_message(string(obj_world.button_state[i]) + " - " + string(obj_world.button_last_state[i]))
		if (obj_world.button_state[i] != obj_world.button_last_state[i])
		{
			_needs_rebuild = true;
			obj_world.button_last_state[i] = obj_world.button_state[i]
		}
	}
	
	for (var i = 0; i < array_length(obj_world.gate_state); i++)
	{
		if (obj_world.gate_state[i] != obj_world.gate_last_state[i])
		{
			_needs_rebuild = true;
			obj_world.gate_last_state[i] = gate_state[i]
		}
	}
	
	if (_needs_rebuild)
	{
		obj_world.rebuild = true
	}
}

function array_logic(_array, _mode)
{
	var _result = return_logic(_mode)
	
	for (var i = 0; i < array_length(_array); i++)
	{
		switch(_mode)
		{
			case LOGIC.AND: _result = _result && _array[i]; break;
			case LOGIC.OR:	_result = _result || _array[i]; break;
			case LOGIC.XOR: _result = _result ^^ _array[i]; break;
			default: break;
		}
	}
	return _result;
}

function return_logic(_mode)
{
	var _result;
	switch(_mode)
	{
		case LOGIC.AND: _result = true; break;
		case LOGIC.OR:	_result = false; break;
		case LOGIC.XOR: _result = false; break;
		default: _result = false; break;
	}
	return _result
}