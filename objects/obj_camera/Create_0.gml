fov = 60
look_dir = 90 * obj_world.active_world

v_dist = 0;
v_pitch = 0;
v_angle = 0;

center_x = room_width / 4
center_y = room_height / 2



gpu_set_ztestenable(true);
gpu_set_zwriteenable(true);
gpu_set_alphatestenable(true);
gpu_set_alphatestref(10);

vertex_format_begin();
vertex_format_add_position_3d();
vertex_format_add_normal();
vertex_format_add_texcoord();
vertex_format_add_color();
global.vertex_format = vertex_format_end()

worldbuffer[WORLD.CLARO] = -1;
worldbuffer[WORLD.ESCURO] = -1;

tilebuffer[WORLD.CLARO] = -1;
tilebuffer[WORLD.ESCURO] = -1;

infolist = import_obj_name();

//Setta lista de todos modelos
models	= set_models() 

for (var i = 0; i < array_length(models); i++)
{
	if (models[i] != "MODELS/BUFFERS/")
	{
		models[i] = buffer_load(models[i])
	}
}

entity_models =
[
	vertex_create_buffer_from_buffer(models[MODEL.PLAYER], global.vertex_format),
	vertex_create_buffer_from_buffer(models[MODEL.CRATE], global.vertex_format),
	vertex_create_buffer_from_buffer(models[MODEL.ORB], global.vertex_format),
	vertex_create_buffer_from_buffer(models[MODEL.ORB_BASE], global.vertex_format),
	vertex_create_buffer_from_buffer(models[MODEL.FLAG], global.vertex_format),
	vertex_create_buffer_from_buffer(models[MODEL.FLAG_POLE], global.vertex_format)
]

skybox = vertex_create_buffer_from_buffer(models[MODEL.SKYBOX], global.vertex_format)

rebuild_world = function()
{
	if (tilebuffer[WORLD.CLARO] != -1)
	{vertex_delete_buffer(tilebuffer[WORLD.CLARO]); tilebuffer[WORLD.CLARO] = -1}
	
	if (tilebuffer[WORLD.ESCURO] != -1)
	{vertex_delete_buffer(tilebuffer[WORLD.ESCURO]); tilebuffer[WORLD.ESCURO] = -1}
	
	//constrói o mundo com base nele mesmo
	animated_tiles	= [read_animated_tiles(WORLD.CLARO, models), read_animated_tiles(WORLD.ESCURO, models)];
	//cria o buffer visual pra cada mundo
	tilebuffer = [build_world(animated_tiles[WORLD.CLARO]), build_world(animated_tiles[WORLD.ESCURO])] 
}

rebuild_world_base = function()
{
	if (worldbuffer[WORLD.CLARO] != -1)
	{vertex_delete_buffer(worldbuffer[WORLD.CLARO]); worldbuffer[WORLD.CLARO] = -1}
	
	if (worldbuffer[WORLD.ESCURO] != -1)
	{vertex_delete_buffer(worldbuffer[WORLD.ESCURO]); worldbuffer[WORLD.ESCURO] = -1}

	//constrói o mundo com base nele mesmo
	world	= [read_world(WORLD.CLARO, models), read_world(WORLD.ESCURO, models)];

	//cria o buffer visual pra cada mundo
	worldbuffer = [build_world(world[WORLD.CLARO]), build_world(world[WORLD.ESCURO])] 
}


identity_matrix = matrix_build_identity()

rebuild_world()
rebuild_world_base()

var _buffer = buffer_load("MODELS/BUFFERS/PLAYER.vbuff")
playerbuffer = vertex_create_buffer_from_buffer(_buffer, global.vertex_format)