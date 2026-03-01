function load_obj(_filename, _vertex_format){
	var _buffer = buffer_load(_filename)
	var _content_string = buffer_read(_buffer, buffer_text)
	buffer_delete(_buffer)
	
	var _lines = string_split(_content_string, "\n")
	
	//v = vertex
	//vt = vertex texture (UV)
	//vn = vertex normals
	//f = faces / triangles / polygons
	
	var _vb = vertex_create_buffer();
	vertex_begin(_vb, _vertex_format);
	
		var _position	= []
		var _texcoords	= []
		var _normals	= []
		
		for (var i = 0; i < array_length(_lines); i++)
		{
			var _this_line = _lines[i]
			if (_this_line == ""){ continue }
			
			var _tokens = string_split(_this_line, " ")
			
			switch (_tokens[0])
			{
				case "v":
					var vx = real(_tokens[1])
					var vz = real(_tokens[2])
					var vy = real(_tokens[3])
					
					array_push(_position,
					{ x: vx, y: vy, z: vz })
					
				break;
				case "vt":
					var u = _tokens[1]
					var v = _tokens[2]
					
					//Se textura bugada, tenta -1 no ty (ty: 1 - v)
					array_push(_texcoords,
					{ tx: u, ty: 1 - v})
					
				break;
				case "vn":
					var nx = real(_tokens[1])
					var nz = real(_tokens[2])
					var ny = real(_tokens[3])
					
					array_push(_normals,
					{ x: nx, y: ny, z: nz })
					
				break;
				case "f":
					for (var j = 3; j < array_length(_tokens); j++)
					{
						var _v1 = _tokens[1]
						var _v2 = _tokens[j-1]
						var _v3 = _tokens[j]
						
						var _v1_tokens = string_split(_v1, "/")
						var _v2_tokens = string_split(_v2, "/")
						var _v3_tokens = string_split(_v3, "/")
						
						var v1_position;
						var v1_texcoord = {tx: 0, ty: 0}
						var v1_normal	= {x: 0, y: 0, z: 0}
						
						var v2_position;
						var v2_texcoord = {tx: 0, ty: 0}
						var v2_normal	= {x: 0, y: 0, z: 0}
						
						var v3_position;
						var v3_texcoord = {tx: 0, ty: 0}
						var v3_normal	= {x: 0, y: 0, z: 0}
						
						switch(array_length(_v1_tokens))
						{
							case 1:
								v1_position = _position[real(_v1_tokens[0]) -1];
							break;
							case 2:
								v1_position = _position[real(_v1_tokens[0]) -1];
								v1_texcoord = _texcoords[real(_v1_tokens[1]) -1];
							break;
							case 3:
								v1_position = _position[real(_v1_tokens[0]) -1];
								
								if (_v1_tokens[1] != "")
								{ v1_texcoord = _texcoords[real(_v1_tokens[1]) -1]; }
								
								v1_normal	= _normals[real(_v1_tokens[2]) -1];
							break;
						}
						
						switch(array_length(_v2_tokens))
						{
							case 1:
								v2_position = _position[real(_v2_tokens[0]) -1];
							break;
							case 2:
								v2_position = _position[real(_v2_tokens[0]) -1];
								v2_texcoord = _texcoords[real(_v2_tokens[1]) -1];
							break;
							case 3:
								v2_position = _position[real(_v2_tokens[0]) -1];
								
								if (_v2_tokens[1] != "")
								{ v2_texcoord = _texcoords[real(_v2_tokens[1]) -1]; }
								
								v2_normal	= _normals[real(_v2_tokens[2]) -1];
							break;
						}
						
						switch(array_length(_v3_tokens))
						{
							case 1:
								v3_position = _position[real(_v3_tokens[0]) -1];
							break;
							case 2:
								v3_position = _position[real(_v3_tokens[0]) -1];
								v3_texcoord = _texcoords[real(_v3_tokens[1]) -1];
							break;
							case 3:
								v3_position = _position[real(_v3_tokens[0]) -1];
								
								if (_v3_tokens[1] != "")
								{ v3_texcoord = _texcoords[real(_v3_tokens[1]) -1]; }
								
								v3_normal	= _normals[real(_v3_tokens[2]) -1];
							break;
						}
					
						vertex_position_3d(	_vb, v1_position.x,		v1_position.y,		v1_position.z)
						vertex_normal(		_vb, v1_normal.x,		v1_normal.y,		v1_normal.z)
						vertex_texcoord(	_vb, v1_texcoord.tx,	v1_texcoord.ty)
						vertex_colour(		_vb, c_white, 1)
					
						vertex_position_3d(	_vb, v2_position.x,		v2_position.y,		v2_position.z)
						vertex_normal(		_vb, v2_normal.x,		v2_normal.y,		v2_normal.z)
						vertex_texcoord(	_vb, v2_texcoord.tx,	v2_texcoord.ty)
						vertex_colour(		_vb, c_white, 1)
					
						vertex_position_3d(	_vb, v3_position.x,		v3_position.y,		v3_position.z)
						vertex_normal(		_vb, v3_normal.x,		v3_normal.y,		v3_normal.z)
						vertex_texcoord(	_vb, v3_texcoord.tx,	v3_texcoord.ty)
						vertex_colour(		_vb, c_white, 1)
					}
				break;
			}
		}
	
	vertex_end(_vb)
	//vertex_freeze(_vb)
	
	return _vb
}

function import_obj_name()
{
	var _array =
	[
		//"BUTTON BASE",
		//"BUTTON",
		//"CRATE",
		//"FLAG POLE",
		//"FLAG",
		//"GATE LEFT",
		//"GATE RIGHT",
		//"GATE POLE",
		//"GRASS TILE",
		//"GRASS TOP",
		//"LAKE EMPTY",
		//"LEVER BASE",
		//"LEVER",
		//"ORB BASE",
		//"ORB",
		"PLAYER",
		//"WALL BOTTOM",
		//"WALL FRONT",
		//"WALL L LEFT",
		//"WALL L RIGHT",
		//"WALL TOP",
		//"SKYBOX",
		//"FRAGILE"
	]
	
	var _buffers = []
	
	for (var i = 0; i < array_length(_array); i++)
	{
		var _name = _array[i]
		var _filename = "MODELS/OBJ/" + _name + ".obj"
		var _savename = _name + ".vbuff"
		_array[i] = _savename
		
		_buffers[i] = load_obj(_filename, global.vertex_format);
	}
	var _info = [_array, _buffers]
	
	return _info
}

function convert_to_buffer(_infolist)
{
	var _filename = _infolist[0];
	var _buffer = _infolist[1];
	for (var i = 0; i < array_length(_buffer); i++)
	{
		var _buffer_atual = _buffer[i]
		var _savename = _filename[i]
		
		var _save_buffer = buffer_create_from_vertex_buffer(_buffer_atual, buffer_fixed, 1);
	
		var _saved = get_save_filename("Vertex buffers|*.vbuff", _savename);
		buffer_save(_save_buffer, _saved)
	
		buffer_delete(_save_buffer);
	}
}