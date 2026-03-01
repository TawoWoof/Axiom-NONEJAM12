if(remap)
{
	_input1 = keyboard_lastkey;
	var _close_case = keyboard_check_released(vk_anykey);
	var _true_input = -1;
	if(keyboard_check_pressed(vk_escape)){ remap = false }
		
	if(_input1 != 0)
	{
		_true_input = _input1
	}
	
	if(_close_case && _input1 == ignore_key)
	{
		ignore_key = -1
		_close_case = false
	}
	
	if(_close_case == true && remap_key >= 0 && remap_key <= array_length(global.controles))
	{	
		global.controles[remap_key] = _true_input;
		remap = false
		remap_key = -1;
	}
}

var _check_up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))
var _check_down =  keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))

var _check = _check_down - _check_up

if(_check != 0 && !remap)
{
	if (index + _check > array_length(textos) -1)
	{
		index = 0;
	}
	else if (index + _check < 0)
	{
		index = array_length(textos) -2;
	}else
	{
		index += _check
	}
}

var _check1 = keyboard_check_pressed(vk_enter)
var _check2 = keyboard_check_pressed(vk_space)
var _check3 = keyboard_check_pressed(ord("Z"))

var _check_enter = _check1 || _check2 || _check3

if(_check_enter && !remap)
{
	switch (index)
	{
		case 0:
			toggle_fullscreen();
			fullscreen = !fullscreen;
		break;
		case 1: case 2: case 3: case 4:
		case 5: case 6: case 7: case 8:
		case 9:
			remap = true;
			remap_key = keys[index]
			ignore_key = keyboard_key;
		break;
		case 10:
			room_goto(rm_menu)
		break;
		case 11:
			throw "Error: Por que você clicou nisso??? Tinha que ser curioso mesmo"
		break;
		default:
			show_message("Houve um Erro. Favor contatar o DEV")
		break;
	}
}