///Converte os objetos para array de entity
function load_entities()
{	
	//Player 
	load_entity_from_room(obj_player, ENTITY.PLAYER, true, true, false, 0)
	
	//Caixas
	load_entity_from_room(obj_box, ENTITY.BOX, true, true, true)
	
	//Bandeira
	load_entity_from_room(obj_flag, ENTITY.FLAG, false)
	
	//Orb
	load_entity_from_room(obj_orb, ENTITY.ORB, true, false, true, 0, true)

}

///Transforma objetos da room em entidades de Array
///@arg {Asset.GMObject} _entity_instance Instancia do obje (obj_type)
///@arg {Real} _entity_type Tipo de entidade em ENTITY.TYPE
///@arg {Bool} _solid TRUE É sólido?
///@arg {Bool} _pusher FALSE Pode Empurrar?
///@arg {Bool} _pushable FALSE É empurrável?
///@arg {Real} _weight 1 - Peso atual?
///@arg {Bool} _active_lock FALSE Tem empurrabilidade invertida?
function load_entity_from_room(_entity_instance, _entity_type, _solid = true, _pusher = false, _pushable = false, _weight = 1, _active_lock = false)
{	
	var _map = ds_map_create()

    //Percorre TODAS instâncias de objeto
    with (_entity_instance)
    {	
		if (!ds_map_exists(_map, link_id))
		{
			ds_map_add(_map, link_id, ds_list_create())
		}
		
		var _group = ds_map_find_value(_map, link_id)
		ds_list_add(_group, id)
    }
	
	var _key = ds_map_find_first(_map)
	
	while (!is_undefined(_key))
	{
		var _group = ds_map_find_value(_map, _key)
		
		
		var _inst = ds_list_find_value(_group, 0);
		var _pair = (ds_list_size(_group) > 1) ? ds_list_find_value(_group, 1) : undefined;
			
		var _entity = entity_creator(_inst, _pair, _entity_type, _solid, _pusher, _pushable, _weight, _active_lock)
			
		array_push(obj_world.entities, _entity)	
		_key = ds_map_find_next(_map, _key)
		
		}
		
		_key = ds_map_find_first(_map);
	    while (!is_undefined(_key))
	    {
	        var _group = ds_map_find_value(_map, _key);
	        ds_list_destroy(_group);
	        _key = ds_map_find_next(_map, _key);
	    }
		
		ds_map_destroy(_map)
		
		// destrói instâncias físicas
    with (_entity_instance)
    {
        instance_destroy();
    }
}
    

/// Converte Coordendas da room para objetos de array
function coord_convert(_inst)
{
	var _room_half = (room_width/2)
	var _x = _inst.x
	var _y = _inst.y
	
	var _world = (_x >= _room_half) ? WORLD.ESCURO : WORLD.CLARO
	
    // converte posição grid
    var _col = floor(_x / global.grid);
    var _line = floor(_y / global.grid);
		
	return [_world, _col, _line];
}

/// Criador de entidades
///Monta os dados da entidade e coloca dentro de _entity
///@arg {Asset.GMInstance} _inst Instancia de entidade 1
///@arg {Asset.GMInstance} _pair Instancia de entidade 2
///@arg {Real} _entity_type Tipo de entidade em ENTITY.TYPE
///@arg {Bool} _solid Solida?
///@arg {Bool} _pusher Pode empurrar?
///@arg {Bool} _pushable Empurrável?
///@arg {Real} _weight Peso?
///@arg {Bool} _active_lock Somente empurravel no mundo inativo?
function entity_creator(_inst, _pair, _entity_type, _solid, _pusher, _pushable, _weight, _active_lock)
{
	
	
	//Cria struct preparatório
    var _entity =
    {
        type: _entity_type,
        position: [undefined, undefined],
		exists_in_world: [false, false],
        is_solid: _solid,
		pusher: _pusher,
        pushable: _pushable,
		weight: _weight,
		locked_in_active_world: _active_lock, 
		
		//ANIMAÇÃO
		x_vis: 0,
		y_vis: 0,
		z_vis: 0,
		z_speed: 0,
		is_falling: false,
		fall_timer: 0,
		face_dir: 0
    };
		
	place_entity(_entity, _inst)
	
    if (_pair != undefined)
    {
        place_entity(_entity, _pair)
    }
	return _entity;
}

///Monta os dados da entidade e coloca dentro de _entity
///@arg {Struct} _entity Entidade a ser montada
///@arg {Asset.GMInstance} _inst Instancia base ase utilizada
function place_entity(_entity, _inst)
{	
	var _rm_columns = global.room_columns;
	
	var _coords = coord_convert(_inst)
	_inst.world_id = _coords[0]
    var _col = _coords[1]
    var _line = _coords[2]
		
	if(_inst.world_id == WORLD.ESCURO){ _col -= _rm_columns;}
	
	_entity.position[_inst.world_id] =
    {
        col: _col,
        line: _line,
    };
	_entity.exists_in_world[_inst.world_id] = true;
	
	var _other_world = obj_world.active_world == WORLD.CLARO ? WORLD.ESCURO : WORLD.CLARO;
	
	if (_entity.exists_in_world[_other_world])
	{
		var _pos = _entity.position[_other_world]
		
		_entity.x_vis = ((1 - _pos.col) * global.grid) + (global.grid * (global.room_columns-1.5));
	
		_entity.y_vis = (_pos.line * global.grid) + global.grid / 2;
	}
	
	if (_entity.exists_in_world[obj_world.active_world])
	{
		var _pos = _entity.position[obj_world.active_world]
		
		_entity.x_vis = ((1 - _pos.col) * global.grid) + (global.grid * (global.room_columns-1.5));
	
		_entity.y_vis = (_pos.line * global.grid) + global.grid / 2;
	}
}