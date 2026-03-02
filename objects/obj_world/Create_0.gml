#region VARIÁVEIS DE JOGO
//Mundo Ativo
active_world = WORLD.CLARO;

entities = [];

world = [];

global.room_columns = room_columns();
global.room_lines = room_lines();

//Fragiles
fragile_pos = marker_array();
fragile_state = [];
fragile_id = [];

//Lake
lake_pos = marker_array();
lake_state = [];
lake_id = [];

//Portões
gate_pos = marker_array();
gate_state = [];
gate_last_state = [];
gate_id = [];
gate_mode = []
logic_inputs = []

//Switch
switch_pos = marker_array();
switch_state = [];
switch_id = [];
switch_mode = [];
switch_group = [];

//Button
button_pos = marker_array();
button_state = [];
button_last_state = [];
button_id = [];
button_mode = [];
button_group = [];

#endregion

#region GERADOR DE MUNDO

load_world_from_tilemap("Tiles")

rebuild = false

#endregion

reset = false;
restart_reset = 30;
reset_timer = 0;
reset_finished = 60;