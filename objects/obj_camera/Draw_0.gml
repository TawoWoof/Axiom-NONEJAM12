var camera = camera_get_active()

if(!keyboard_check(global.controles[CONTROLES.TAB]))
{
	look_dir = lerp(look_dir, 90 * obj_world.active_world, 0.1)
}

//Camera Target																			 
var _xto = center_x
var _yto = center_y
var _zto = 0

//Camera Position
var _xfrom = _xto + global.camera_distance * dcos(look_dir) * dcos(global.look_pitch);
var _yfrom = _yto + global.camera_distance * dsin(look_dir) * dcos(global.look_pitch)
var _zfrom = _zto + global.camera_distance * dsin(global.look_pitch)

camera_set_view_mat(camera, matrix_build_lookat(_xfrom, _yfrom, _zfrom, _xto, _yto, _zto, false, false, -1))
camera_set_proj_mat(camera, matrix_build_projection_perspective_fov(fov, window_get_width() / window_get_height(), 1, 32000))
camera_apply(camera);

//SKYBOX
gpu_set_zwriteenable(false)
matrix_set(matrix_world, matrix_build(_xfrom, _yfrom, _zfrom +2, 0,0,0, 1, 1, -1))
vertex_submit(skybox, pr_trianglelist, sprite_get_texture(spr_texture_skybox, 1 - obj_world.active_world))
matrix_set(matrix_world, identity_matrix)
gpu_set_zwriteenable(true)

shader_set(shd_ambient_light)

//vertex_submit(vbuffer, pr_trianglelist, -1)
gpu_set_texfilter(false)
//matrix_set(matrix_world, matrix_build(room_width/4, room_height/2, 0, 0, 0, 0, 16, 16, 16))
vertex_submit(worldbuffer[obj_world.active_world], pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))

vertex_submit(tilebuffer[obj_world.active_world], pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))
//matrix_set(matrix_world, matrix_build_identity())

//ENTIDADES
for (var i = 0; i < array_length(obj_world.entities); i++)
{	
	var _entity = obj_world.entities[i]
	
	if(!_entity.exists_in_world[obj_world.active_world]){ continue }
	
	var _xx = _entity.x_vis;
	var _yy = _entity.y_vis;
	var _zz = _entity.z_vis;
	var _model;
	
	switch (_entity.type)
	{
		case ENTITY.PLAYER:
			_model = entity_models[ENTITY_BUFFER.PLAYER]
			var _player_rotation = (90 - look_dir) + _entity.face_dir;
			
			var mult = _player_rotation >= 90 ? 1 : -1
			
			var x_rot = (global.menu) ? mult * global.look_pitch : 0
			
			var _scale = global.menu ? global.scale * 3 : global.scale
			
			if (global.menu) { shader_set(-1) }
			matrix_set(matrix_world, matrix_build(_xx, _yy, global.grid, x_rot, 0, _player_rotation , _scale, _scale, _scale))
			vertex_submit(_model, pr_trianglelist, sprite_get_texture(spr_player, 1 - obj_world.active_world))
			matrix_set(matrix_world, identity_matrix)
			if (global.menu) { shader_set(shd_ambient_light) }
		break;
		
		case ENTITY.BOX:
			_model = entity_models[ENTITY_BUFFER.CRATE]
			
			matrix_set(matrix_world, matrix_build(_xx, _yy, _zz, 0, 0, 0, global.scale, global.scale, global.scale))
			vertex_submit(_model, pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))
			matrix_set(matrix_world, identity_matrix)
		break;
		
		case ENTITY.FLAG:
			_model = entity_models[ENTITY_BUFFER.FLAG_POLE]
			
			matrix_set(matrix_world, matrix_build(_xx, _yy, 0, 0, 0, 0, global.scale, global.scale, global.scale))
			vertex_submit(_model, pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))
			matrix_set(matrix_world, identity_matrix)
			
			_model = entity_models[ENTITY_BUFFER.FLAG]
			
			var _rotation = obj_world.active_world == WORLD.CLARO ? 180 : 270
			matrix_set(matrix_world, matrix_build(_xx, _yy, 0, 0, 0, _rotation, global.scale, global.scale, global.scale))
			vertex_submit(_model, pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))
			matrix_set(matrix_world, identity_matrix)
		break;
		
		case ENTITY.ORB:
			_model = entity_models[ENTITY_BUFFER.ORB_BASE]
			
			matrix_set(matrix_world, matrix_build(_xx, _yy, global.grid, 0, 0, 0, global.scale, global.scale, global.scale))
			vertex_submit(_model, pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))
			matrix_set(matrix_world, identity_matrix)
			
			_model = entity_models[ENTITY_BUFFER.ORB]
			
			var _bobbing = sin(get_timer() / 100000) * 1
			
			matrix_set(matrix_world, matrix_build(_xx, _yy, global.grid + _bobbing, 0, 0, 0, global.scale, global.scale, global.scale))
			vertex_submit(_model, pr_trianglelist, sprite_get_texture(spr_texture_objs, 1 - obj_world.active_world))
			matrix_set(matrix_world, identity_matrix)
		break;
	}
}
gpu_set_texfilter(true)
shader_reset()