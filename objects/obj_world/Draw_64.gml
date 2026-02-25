var _center_x = camera_get_view_width(0) / 2;
var _center_y = camera_get_view_height(0) / 2;

var rm_lines = room_lines();
var rm_columns = room_columns();

var _cell_size = 16;
var _offset_x = -((rm_columns * _cell_size) / 2);
var _offset_y = -((rm_lines * _cell_size) / 2);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _player = find_entity(ENTITY.PLAYER)
var _player_pos = _player.position[active_world]

draw_text(_center_x, 50, string(active_world))

for (var c = 0; c < rm_columns; c++)
{
	for (var l = 0; l < rm_lines; l++)
	{
		var draw_x = _center_x + _offset_x + (c * _cell_size);
		var draw_y = _center_y + _offset_y + (l * _cell_size);

		// 1️TERRAIN
		var tile = world[active_world][c][l];

		if (tile != TILE.VOID)
		{
			var _color = active_world == WORLD.CLARO ? c_white : c_aqua
			draw_set_colour(_color);
			
			//Se world claro, destaca linha do player, se world escuro destaca coluna
			
			if(active_world == WORLD.CLARO)
			{ 
				if(l != _player_pos.line){ draw_set_alpha(0.25)}
			}else
			{
				if(c != _player_pos.col){ draw_set_alpha(0.25)}
			}
			
			for (var i = 0; i < array_length(entities); i++)
			{
				var _ent = entities[i]
				
				if( !_ent.exists_in_world[active_world] ){ continue }
				var _ent_pos = _ent.position[active_world]
				
				if (l == _ent_pos.line && c == _ent_pos.col)
				{
					draw_set_alpha(0);
					break;
				}
			}
			
			draw_text(draw_x, draw_y, string(tile));
			
			draw_set_alpha(1)
		}

		// 2️BOX CHECK
		for (var i = 0; i < array_length(entities); i++)
		{
			var b = entities[i];
			if(b.type != ENTITY.BOX){ continue; }
			if(!b.exists_in_world[active_world]){ continue; }
			
			var pos = b.position[active_world]

			if (pos.col == c && pos.line == l)
			{
				if(active_world == WORLD.CLARO)
				{ 
					if(l != _player_pos.line){ draw_set_alpha(0.5)}
				}else
				{
					if(c != _player_pos.col){ draw_set_alpha(0.5)}
				}
				draw_set_colour(c_yellow);
				draw_text(draw_x, draw_y, "B");
				draw_set_colour(c_white);
				draw_set_alpha(1)
			}
		}

		// 3️PLAYER CHECK
		if (_player_pos.col == c && _player_pos.line == l)
		{
			draw_set_colour(c_red);
			draw_text(draw_x, draw_y, "P");
			draw_set_colour(c_white);
		}
		
		// 4️FLAG CHECK
		for (var i = 0; i < array_length(entities); i++)
		{
			var b = entities[i];
			if(b.type != ENTITY.FLAG){ continue; }
			if(!b.exists_in_world[active_world]){ continue; }
			
			var pos = b.position[active_world]

			if (pos.col == c && pos.line == l)
			{
				if(active_world == WORLD.CLARO)
				{ 
					if(l != _player_pos.line){ draw_set_alpha(0.5)}
				}else
				{
					if(c != _player_pos.col){ draw_set_alpha(0.5)}
				}
				draw_set_colour(c_orange);
				draw_text(draw_x, draw_y, "F");
				draw_set_colour(c_white);
				draw_set_alpha(1)
			}
		}
		
		// 5	ORB CHECK
		for (var i = 0; i < array_length(entities); i++)
		{
			var b = entities[i];
			if(b.type != ENTITY.ORB){ continue; }
			if(!b.exists_in_world[active_world]){ continue; }
			
			var pos = b.position[active_world]

			if (pos.col == c && pos.line == l)
			{
				if(active_world == WORLD.CLARO)
				{ 
					if(l != _player_pos.line){ draw_set_alpha(0.5)}
				}else
				{
					if(c != _player_pos.col){ draw_set_alpha(0.5)}
				}
				draw_set_colour(c_green);
				draw_text(draw_x, draw_y, "O");
				draw_set_colour(c_white);
				draw_set_alpha(1)
			}
		}
	}
}

/* TILESET PRA 3D. IGNORE POR HORA.

// 1. Terreno
for (var c = 0; c < rm_columns; c++)
{
	for (var l = 0; l < rm_lines; l++)
	{
		var tile = (active_world == WORLD.CLARO)
			? world_claro[c][l]
			: world_escuro[c][l];

		if (tile != TILE.VOID)
		{
			draw_tile(tile, c, l);
		}
	}
}

// 2. Caixas
for (var i = 0; i < array_length(boxes); i++)
{
	var b = boxes[i];
	var pos = (active_world == WORLD.CLARO)
		? b.pos_claro
		: b.pos_escuro;

	draw_box(pos.col, pos.line);
}

// 3. Player
draw_player(player_col, player_line);