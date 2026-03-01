draw_set_font(fnt_title)

var _start_x = display_get_gui_width() / 30;
var _start_y = display_get_gui_height() / 30;
var _padding = 30;

for (var i = 0; i < array_length(textos); i++)
{
	var _xx = _start_x;
	var _yy = _start_y + (_padding * i)
	var _color = (i == index) ? #F6E5D3 : #443F7B
	var _text = (i == index) ? textos[i] : textos[i]
	var _string_length;
	
	switch (i)
	{
		case 0:
		
			
			draw_outline(#130A1B, _xx, _yy, _text)
			
			draw_set_colour(_color)
			draw_text(_xx, _yy, _text)
			
			var _fullscreen = fullscreen ? "X" : " "
			
			_text = "[ " + _fullscreen + " ]"
			_xx = display_get_gui_width() / 2
			
			draw_outline(#12121F, _xx, _yy, _text)
			
			draw_set_colour(_color)
			draw_text(_xx, _yy, _text)
				
			draw_set_colour(-1)
		break;
		case 1: case 2: case 3: case 4:
		case 5: case 6: case 7: case 8:
		case 9:
			
			draw_outline(#130A1B, _xx, _yy, _text)
			
			if ( remap )
			{
				_color = (i == index) ? #95C5AC : _color
			}
			
			draw_set_colour(_color) 
			draw_text(_xx, _yy, _text)
			
			if(keys[i] != -1)
			{
				var _key = pega_nome_tecla(global.controles[keys[i]])
				
				_xx = display_get_gui_width() / 2
				
				draw_outline(#12121F, _xx, _yy, _key)
				
				draw_set_color(_color)
				
				draw_text(_xx, _yy, _key)
			}
			draw_set_colour(-1)
		break;
		case 10: case 11:
			
			var _bot_y = (_start_y * 29) - _padding * (array_length(textos) - i)
			
			draw_outline(#130A1B, _xx, _bot_y, _text)
				
			draw_set_colour(_color)
				
				
				draw_text(_xx, _bot_y, _text)
				
			draw_set_colour(-1)
			
		break;
		default:
		break;
	}
}

draw_set_font(-1)