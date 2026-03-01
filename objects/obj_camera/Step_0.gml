var _friction = 1;
var _acel = 0.6;

if(keyboard_check(global.controles[CONTROLES.TAB]) && !global.menu)
{
	var _sway = keyboard_check(global.controles[CONTROLES.RIGHT]) - keyboard_check(global.controles[CONTROLES.LEFT])
	
	v_angle = _sway * _acel * 3;
	v_angle *= _friction;
	look_dir += v_angle
	
	look_dir = (look_dir  % 360 + 360) % 360;
}

if(!global.menu)
{
	var _pitch = keyboard_check(global.controles[CONTROLES.UP]) - keyboard_check(global.controles[CONTROLES.DOWN]);
	var _clamp1 = 15;
	var _clamp2 = 60;

	v_pitch = _pitch * _acel * 0.8
	v_pitch *= _friction;
	global.look_pitch += v_pitch
	

	global.look_pitch = clamp(global.look_pitch + _pitch, _clamp1, _clamp2);

	var _dist = keyboard_check(global.controles[CONTROLES.SHIFT]) - keyboard_check(global.controles[CONTROLES.CONTROL])

	v_dist = _dist * _acel * 2
	v_dist *= _friction;
	global.camera_distance += v_dist

	global.camera_distance = clamp(global.camera_distance, 125, 150+(20 * floor((global.room_columns + global.room_lines)/2)))
}