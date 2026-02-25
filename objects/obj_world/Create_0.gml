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
button_id = [];

#endregion

#region GERADOR DE MUNDO

load_world_from_tilemap("Tiles")

#endregion