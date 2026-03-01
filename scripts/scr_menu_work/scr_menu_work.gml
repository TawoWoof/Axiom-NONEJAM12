function toggle_fullscreen() {
	
    var _is_fs = window_get_fullscreen();
    window_set_fullscreen(!_is_fs);	
}

function pega_nome_tecla(_input = 0)
{
	if(_input == vk_space)
	{
		return "Espaço";
	}
	else if(_input == vk_shift)
	{
		return "Shift";
	}
	else if(_input == vk_tab)
	{
		return "Tab";
	}
	else if(_input == vk_left)
	{
		return "Seta Esquerda";
	}
	else if(_input == vk_right)
	{
		return "Seta Direita";
	}
	else if(_input == vk_up)
	{
		return "Seta Cima";
	}
	else if(_input == vk_down)
	{
		return "Seta Baixo";
	}
	else if(_input == vk_alt || _input == 164)
	{
		return "Alt";
	}
	else if(_input == vk_control || _input == 162 || _input = 163)
	{
		return "Ctrl";
	}
	else if(_input == vk_enter)
	{
		return "Enter";
	}
	else if(_input == vk_backspace)
	{
		return "Backspace";
	}
	else if(_input == 20)
	{
		return "Capslock";
	}
	else
	{
		return chr(_input);
	}
}

function draw_outline(_color, _xx, _yy, _key)
{
	draw_set_color(_color)
	
	draw_text(_xx	+2,		_yy+2,		_key)
	draw_text(_xx	-2,		_yy+2,		_key)
	draw_text(_xx	,		_yy+2,		_key)
	draw_text(_xx	+2,		_yy-2,		_key)
	draw_text(_xx	-2,		_yy-2,		_key)
	draw_text(_xx	,		_yy-2,		_key)
	
	draw_set_color(-1)
}

function save()
{
	if(file_exists("save.guaxinim")){ file_delete("save.guaxinim") }
	
	ini_open("save.guaxinim");
		
		//salvar as teclas do jogador
		
		for(var _i = 0; _i < array_length(global.controles); _i++)
		{
			var _key = "controle" + string(_i);
			ini_write_real("CONTROLES", _key, global.controles[_i])
		}
		
	ini_close()
}

function load()
{
	if(file_exists("save.guaxinim"))
	{
		ini_open("save.guaxinim")
		
		//carrega os controles
		for(var _i = 0; _i < array_length(global.controles); _i++)
		{
			var _key = "controle" + string(_i);
			global.controles[_i] = ini_read_real("CONTROLES", _key, global.controles[_i])
		}
		
		ini_close()
	}
}

load();