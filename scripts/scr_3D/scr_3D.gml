///Cria um plano baseado em x y z.
///@arg {Vertex} buffer	Vertex buffer
///@arg {Real}	 x1		Vertice superior esquerdo
///@arg {Real}	 y1		Vertice superior esquerdo
///@arg {Real}	 z1		Vertice superior esquerdo
///@arg {Real}	 x2		Vertice superior direito
///@arg {Real}	 y2		Vertice superior direito
///@arg {Real}	 z2		Vertice superior direito
///@arg {Real} 	 x3		Vertice inferior direito
///@arg {Real}	 y3		Vertice inferior direito
///@arg {Real}	 z3		Vertice inferior direito
///@arg {Real}	 x4		Vertice inferior esquerdo
///@arg {Real}	 y4		Vertice inferior esquerdo
///@arg {Real}	 z4		Vertice inferior esquerdo
///@arg {Real}	 u1		UV pos1
///@arg {Real}	 u2		UV pos2
///@arg {Real}	 v1		UC pos1
///@arg {Real}	 v2		UV pos2
///@arg {Color}	 color	Cor do plano
///@arg {Real}	 alpha	Alpha
function build_3d_quad(buffer, x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4, u1, v1, u2, v2, color, alpha){
	
	//triângulo 1
	vertex_position_3d(buffer, x1, y1, z1);
	vertex_texcoord(buffer, u1, v1);
	vertex_colour(buffer, color, alpha)
	
	vertex_position_3d(buffer, x2, y2, z2);
	vertex_texcoord(buffer, u2, v1);
	vertex_colour(buffer, color, alpha)
	
	vertex_position_3d(buffer, x3, y3, z3);
	vertex_texcoord(buffer, u2, v2);
	vertex_colour(buffer, color, alpha)
	
	
	//triângulo 2
	vertex_position_3d(buffer, x1, y1, z1);
	vertex_texcoord(buffer, u1, v1);
	vertex_colour(buffer, color, alpha)
	
	vertex_position_3d(buffer, x3, y3, z3);
	vertex_texcoord(buffer, u2, v2);
	vertex_colour(buffer, color, alpha)
	
	vertex_position_3d(buffer, x4, y4, z4);
	vertex_texcoord(buffer, u1, v2);
	vertex_colour(buffer, color, alpha)
}


function create_3d_world()
{
	var _world = vertex_create_buffer()
	var vbuff_data = buffer_load("MODELS/BUFFERS/NOME.vbuff")
	
	vertex_begin(_world, global.vertex_format)
	
	var _world_data = buffer_create_from_vertex_buffer(_world, buffer_fixed, 1)
	buffer_copy(vbuff_data, 0, 0, _world_data, 0)
	
	_world = vertex_create_buffer_from_buffer(_world_data, global.vertex_format)
	
	vertex_end(_world)
	vartex_freeze(_world)
	return _world
}

function set_models()
{
	var models = [
	//TILES VAZIOS
	"",							//VOID,	
	"",							//HOLE,	
	
	//TILES DE CHÃO
	"GRASS TILE.vbuff",			//FLOOR,
	"GRASS TOP.vbuff",			//FLOOR,
	
	//TILES DE PAREDE
	"WALL FRONT.vbuff",			//WALL,	
	"WALL BOTTOM.vbuff",		//WALL,	
	"WALL L LEFT.vbuff",		//WALL,	
	"WALL L RIGHT.vbuff",		//WALL,	
	"WALL TOP.vbuff",			//WALL,	
	
	//TILES DIVERSOS
	"LAKE EMPTY.vbuff",			//LAKE_EMPTY
	
	"FRAGILE.vbuff",			//FRAGILE,
	
	"LEVER BASE.vbuff",			//SWITCH,
	"LEVER.vbuff",				//SWITCH,
	
	"BUTTON BASE.vbuff",		//BUTTON,
	"BUTTON.vbuff",				//BUTTON,
	
	"GATE RIGHT.vbuff",			//GATE,	
	"GATE LEFT.vbuff",			//GATE,	
	"GATE POLE.vbuff",			//GATE,	
	
	
	//ENTIDADES
	"PLAYER.vbuff",				//PLAYER,
	
	"CRATE.vbuff",				//CRATE,	
	
	"FLAG POLE.vbuff",			//FLAG	
	"FLAG.vbuff",				//FLAG
	
	"ORB.vbuff",				//ORB
	"ORB BASE.vbuff",			//ORB
	"SKYBOX.vbuff"				//SKYBOX
	];
	var tiles = [];
	
	
	for(var i = 0; i < array_length(models); i++)
	{ 
		var _location = "MODELS/BUFFERS/" + models[i]
		tiles[i] = _location
	}
	
	return tiles;
}

function read_world(_world, _buffer)
{
	var _tile_amount = global.room_columns * global.room_lines;
	var _tiles = []
	
	for (var c = 0; c< array_length(obj_world.world[_world]); c++)
	{
		for (var l = 0; l < array_length(obj_world.world[_world][c]); l++)
		{			
			var _tile_atual = obj_world.world[_world][c][l];
			
			if (_tile_atual == TILE.VOID || _tile_atual == TILE.HOLE ||  _tile_atual == TILE.FRAGILE){ continue }
			
			var _model;		
			var _info;
			var _default_x = ((1 - c) * global.grid) + (global.grid * (global.room_columns-1.5))
			var _default_y	= (l * global.grid) + (global.grid / 2)
			var _default_rot = 90 * (1 - _world)
							
			switch (_tile_atual)
			{
				case TILE.FLOOR:
				
					_model = _buffer[MODEL.FLOOR_BLOCK]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
					_model = _buffer[MODEL.FLOOR_GRASS]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
				
				break;
				case TILE.WALL:
					
					_model = _buffer[MODEL.FLOOR_GRASS]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
					_model = _buffer[MODEL.FLOOR_BLOCK]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
					var _u = (l > 0)					 && (obj_world.world[_world][c][l-1] == TILE.WALL ||
															  obj_world.world[_world][c][l-1] == TILE.GATE);
															  
					var _d = (l < global.room_lines-1)	 && (obj_world.world[_world][c][l+1] == TILE.WALL ||
															  obj_world.world[_world][c][l+1] == TILE.GATE);
															  
					var _l = (c > 0)					 && (obj_world.world[_world][c-1][l] == TILE.WALL ||
															  obj_world.world[_world][c-1][l] == TILE.GATE);
															  
					var _r = (c < global.room_columns-1) && (obj_world.world[_world][c+1][l] == TILE.WALL||
															  obj_world.world[_world][c+1][l] == TILE.GATE);

					var _mask = _world == WORLD.CLARO
					? (_u * 1) + (_d * 2) + (_l * 4) + (_r * 8)
					: (_r * 1) + (_l * 2) + (_u * 4) + (_d * 8);
					
					wall_auto_tiler(_mask, _model, _buffer, _info, _tiles, _default_x, _default_y, _default_rot);
					
					
				break;
				case TILE.LAKE_EMPTY:
				
					_model = _buffer[MODEL.LAKE_EMPTY]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
				
				break;
				case TILE.LAKE_FULL:
				
					_model = _buffer[MODEL.LAKE_EMPTY]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
				break;
				case TILE.SWITCH:
					
					_model = _buffer[MODEL.FLOOR_BLOCK]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
					_model = _buffer[MODEL.SWITCH_BASE]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					
					array_push(_tiles, _info)
				break;
				case TILE.BUTTON:
					
					_model = _buffer[MODEL.FLOOR_BLOCK]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
					_model = _buffer[MODEL.BUTTON_BASE]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)					
				break;
				case TILE.GATE:
					
					_model = _buffer[MODEL.FLOOR_GRASS]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
					_model = _buffer[MODEL.FLOOR_BLOCK]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
					array_push(_tiles, _info)					
					
					var _up = (l > 0)					 && (obj_world.world[_world][c][l-1] == TILE.WALL ||
															  obj_world.world[_world][c][l-1] == TILE.GATE);
															  
					var _do = (l < global.room_lines-1)	 && (obj_world.world[_world][c][l+1] == TILE.WALL ||
															  obj_world.world[_world][c][l+1] == TILE.GATE);
															  
					var _le = (c > 0)					 && (obj_world.world[_world][c-1][l] == TILE.WALL ||
															  obj_world.world[_world][c-1][l] == TILE.GATE);
															  
					var _ri = (c < global.room_columns-1) && (obj_world.world[_world][c+1][l] == TILE.WALL||
															  obj_world.world[_world][c+1][l] == TILE.GATE);
					
					
					var _rot_angle = (_up || _do || (!_up && !_do && !_ri && !_le)) ? 90 : 0 //Mundo Claro
					var _rot_angle2 = (_le || _ri || (!_up && !_do && !_ri && !_le)) ? 90 : 0 //Mundo Escuro
					
					var _rot_final = _world == WORLD.CLARO ? _rot_angle : _rot_angle2
					
					var _rot_pole = 180 - (_default_rot + _rot_final)
					_rot_pole = _rot_pole == 180 ? 0 : _rot_pole
					
					var _off_y = (_rot_pole == 90) ? 6 : 0
					var _off_x = (_rot_pole == 0) ? 6 : 0
					
					var _gate_pos = obj_world.gate_pos[_world][c][l]
					var _gate_id = obj_world.gate_state[_gate_pos]
					var _open = _gate_id ? 75 : 0
					
					_model = _buffer[MODEL.GATE_POLE]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _rot_pole)
					array_push(_tiles, _info)
				break;
				default:
				break;
			}
		}
	}
	
	return _tiles
}

function read_animated_tiles(_world, _buffer)
{
	var _tile_amount = global.room_columns * global.room_lines;
	var _tiles = []
	
	for (var c = 0; c< array_length(obj_world.world[_world]); c++)
	{
		for (var l = 0; l < array_length(obj_world.world[_world][c]); l++)
		{			
			var _tile_atual = obj_world.world[_world][c][l];
			
			if (_tile_atual == TILE.VOID || _tile_atual == TILE.HOLE){ continue }
			
			var _model;		
			var _info;
			var _default_x = ((1 - c) * global.grid) + (global.grid * (global.room_columns-1.5))
			var _default_y	= (l * global.grid) + (global.grid / 2)
			var _default_rot = 90 * (1 - _world)
							
			switch (_tile_atual)
			{
				case TILE.GATE:
					var _up = (l > 0)					 && (obj_world.world[_world][c][l-1] == TILE.WALL ||
															  obj_world.world[_world][c][l-1] == TILE.GATE);
															  
					var _do = (l < global.room_lines-1)	 && (obj_world.world[_world][c][l+1] == TILE.WALL ||
															  obj_world.world[_world][c][l+1] == TILE.GATE);
															  
					var _le = (c > 0)					 && (obj_world.world[_world][c-1][l] == TILE.WALL ||
															  obj_world.world[_world][c-1][l] == TILE.GATE);
															  
					var _ri = (c < global.room_columns-1) && (obj_world.world[_world][c+1][l] == TILE.WALL||
															  obj_world.world[_world][c+1][l] == TILE.GATE);
					
					
					var _rot_angle = (_up || _do || (!_up && !_do && !_ri && !_le)) ? 90 : 0 //Mundo Claro
					var _rot_angle2 = (_le || _ri || (!_up && !_do && !_ri && !_le)) ? 90 : 0 //Mundo Escuro
					
					var _rot_final = _world == WORLD.CLARO ? _rot_angle : _rot_angle2
					
					var _rot_pole = 180 - (_default_rot + _rot_final)
					_rot_pole = _rot_pole == 180 ? 0 : _rot_pole
					
					var _off_y = (_rot_pole == 90) ? 6 : 0
					var _off_x = (_rot_pole == 0) ? 6 : 0
					
					var _gate_pos = obj_world.gate_pos[_world][c][l]
					var _gate_id = obj_world.gate_state[_gate_pos]
					var _open = _gate_id ? 75 : 0
					
					_model = _buffer[MODEL.GATE_RIGHT]
					_info = set_info(_model, _default_x - _off_x, _default_y + _off_y, global.grid, 0, 0, _rot_pole + _open)
					array_push(_tiles, _info)
					
					_model = _buffer[MODEL.GATE_LEFT]
					_info = set_info(_model, _default_x + _off_x,  _default_y - _off_y, global.grid, 0, 0, _rot_pole - _open)
					array_push(_tiles, _info)
				break;
				case TILE.LAKE_FULL:
				
					_model = _buffer[MODEL.CRATE]
					_info = set_info(_model, _default_x, _default_y, -14, 0, 0, _default_rot)
					array_push(_tiles, _info)
					
				break;
				case TILE.BUTTON:
					var _button_pos = obj_world.button_pos[_world][c][l]
					var _button_id = obj_world.button_state[_button_pos]
					
					_model = _buffer[MODEL.BUTTON]
					_info = set_info(_model, _default_x, _default_y, 0 - (_button_id - 0.1), 0, 0, _default_rot)
					array_push(_tiles, _info)
				break;
				case TILE.SWITCH:
					var _switch_pos = obj_world.switch_pos[_world][c][l]
					
					var _switch_id;
					
					_switch_id = obj_world.switch_state[_switch_pos]
					
					var _rotation = _switch_id ? -35 : 35
										
					_model = _buffer[MODEL.SWITCH]
					_info = set_info(_model, _default_x, _default_y, global.grid + 2, 0, _rotation, _default_rot)
					array_push(_tiles, _info)
				break;
				case TILE.FRAGILE:
					
					_model = _buffer[MODEL.FRAGILE]
					_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot + 90)
					array_push(_tiles, _info)
				break;
				default:
				break;
			}
		}
	}
	
	return _tiles
}

function set_info(_model, _x, _y, _z, _rx, _ry, _rz)
{			
	var _info = {
		model: _model,
		x:	_x,
		y:	_y,
		z:	_z,
		rx: _rx,
		ry: _ry,
		rz: _rz
		}
		
	return _info
}

///Cria o mundo baseado na informação de modelos passada
///@arg {Array} _models Array de Struct com informação de cada tile.
function build_world(_models)
{
	var vb_combine = vertex_create_buffer();
	
	vertex_begin(vb_combine, global.vertex_format);
	
	for (var i = 0; i < array_length(_models); i++)
	{
		var _data = _models[i];
		
		var _raw_data = _data.model;
		
		var matrix_vertex = matrix_build(_data.x, _data.y, _data.z, _data.rx, _data.ry, _data.rz, global.scale, global.scale, global.scale)
		var matrix_normals = matrix_build(0, 0, 0, _data.rx, _data.ry, _data.rz, 1, 1, 1)
		
		var _size = buffer_get_size(_raw_data);
		
		for (var j = 0; j < _size; j += 36)
		{
			var xx = buffer_peek(_raw_data, j + 0,	buffer_f32);
			var yy = buffer_peek(_raw_data, j + 4,	buffer_f32);
			var zz = buffer_peek(_raw_data, j + 8,	buffer_f32);
			var nx = buffer_peek(_raw_data, j + 12, buffer_f32);
			var ny = buffer_peek(_raw_data, j + 16, buffer_f32);
			var nz = buffer_peek(_raw_data, j + 20, buffer_f32);
			var tx = buffer_peek(_raw_data, j + 24, buffer_f32);
			var ty = buffer_peek(_raw_data, j + 28
			, buffer_f32);
			var r = buffer_peek(_raw_data,	j + 32, buffer_u8);
			var g = buffer_peek(_raw_data,	j + 33, buffer_u8);
			var b = buffer_peek(_raw_data,	j + 34, buffer_u8);
			var a = (buffer_peek(_raw_data,	j + 35, buffer_u8) / 255);
			var col = make_colour_rgb(r, g, b);
			
			
			var _pos = matrix_transform_vertex(matrix_vertex, xx, yy, zz)
			var _norm = matrix_transform_vertex(matrix_vertex, nx, ny, nz)
			
			var normal_magnitude = point_distance_3d(0, 0, 0, _norm[0], _norm[1], _norm[2])
			_norm[0] /= normal_magnitude;
			_norm[1] /= normal_magnitude;
			_norm[2] /= normal_magnitude;
			
			vertex_position_3d(	vb_combine,		_pos[0],	_pos[1],	_pos[2]);
			vertex_normal(		vb_combine,		_norm[0],	_norm[1],	_norm[2])
			vertex_texcoord(	vb_combine,		tx,			ty)
			vertex_colour(		vb_combine, col, a)
		}
	}
	vertex_end(vb_combine)
	
	return vb_combine
}