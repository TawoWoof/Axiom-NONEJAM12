#region CONTROLES

//Direita
//global.right = vk_right;
////Esquerda
//global.left = vk_left;
////Troca de Mundo
//global.troca = vk_space;
////Free Cam
//global.freecam = vk_tab;
////Up Cam
//global.up_cam = vk_up;
////Down Cam
//global.down_cam = vk_down;
////Perto Cam
//global.close_cam = vk_control;
////Longe Cam
//global.far_cam = vk_shift;

global.controles =
[
	//Direita
	vk_right,
	//Esquerda
	vk_left,
	//Troca de Mundo
	vk_space,
	//Free Cam
	vk_tab,
	//Up Cam
	vk_up,
	//Down Cam
	vk_down,
	//Perto Cam
	vk_control,
	//Longe Cam
	vk_shift,
	//Longe Cam
	ord("R")
]

#endregion

#region MAPA

//Tile Size
global.grid = 16;

global.scale = 16

global.room_columns = 0;
global.room_lines = 0


#endregion

#region 3D

global.vertex_format = noone;

global.debug = true

global.look_pitch = 40

global.camera_distance = 150 + (5 * floor((global.room_columns + global.room_lines)/2))

global.menu = false

#endregion