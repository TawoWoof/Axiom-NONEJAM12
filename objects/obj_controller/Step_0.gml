var _check1 = keyboard_check_pressed(vk_enter)
var _check2 = keyboard_check_pressed(vk_space)
var _check3 = keyboard_check_pressed(ord("Z"))

var _check = _check1 || _check2 || _check3

if(_check)
{
	switch (index)
	{
		case 0:
			global.menu = false;
			room_goto(rm_walk1)
			global.look_pitch = 40;
			global.camera_distance = 0;
		break;
		case 1:
			room_goto(rm_config)
		break;
		case 2:
			game_end()
		break;
		default:
			show_message("Houve um Erro. Favor contatar o DEV")
		break;
	}
}
