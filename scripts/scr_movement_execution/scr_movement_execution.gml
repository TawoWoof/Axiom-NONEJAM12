///Chama o planejador de movimento e o executor de movimento. Depois sincroniza entidades especiais.
///@arg {Struct} _entity Entidade a ser movida
///@arg {Real} _delta Direção a ser movida
///@arg {Real} _world Axis a ser utilizado
function execute_move(_entity, _delta, _world)
{
	//Salva o eixo do mundo ativo
    var _axis = _world;

	//Cria array pra salvar o plano
    var _plan = [];
	
	//Cria array pra salvar peças movidas e evitar repetição
    var _visited = [];
	
	//Cria um plano profundo de movimentação
    build_move_plan(_entity, _delta, _world, _axis, _plan, _visited);
	
	//Executa o plano
	apply_move_plan(_plan);
	
	//Lida com casos a parte
    sync_special_entities(_entity, _world);
	
	//Atualiza os Always
	handle_always()
}

///Contrói um plano de movimento, considerando cascata de movimentação
///@arg {Struct} _entity Entidade a ser movida
///@arg {Real} _delta Direção a ser movida
///@arg {Real} _world Axis a ser utilizado
///@arg {Real} _axis Eixo a ser utilizado
///@arg {Array} _plan Array para guardar a lista de movimento
///@arg {Array} _visited Array para marcar objetos que já foram movidos
///@arg {Real} _depth Confirmador de profundidade para evitar recursividade infinita
function build_move_plan(_entity, _delta, _world, _axis, _plan, _visited, _depth = 0)
{
	//Se estourar depth, retorna
	if(_depth > 16){ return false; }
	
	//Marcar entidade como visitada
    if (array_contains(_visited, _entity)){ return false; }
    array_push(_visited, _entity);

    // MOVIMENTO NO MUNDO ATUAL
	
	//Confirma se a entidade existe no mundo atual
    if (_entity.exists_in_world[_world])
    {	
		if (_entity.locked_in_active_world && _world == active_world){ return false; }
		
		//pega posição da entidade
        var _pos = _entity.position[_world];
		
		//setta um target onde quero ir
        var _tt = target(_delta, _pos.col, _pos.line, _axis);
        var _tc = _tt[0];
        var _tl = _tt[1];
		
		//Pega numero de colunas e linhas
		var _rm_lines = global.room_lines;
		var _rm_columns = global.room_columns;

	    // Bloqueia se Fora do mapa
	    if (_tc < 0 || _tc >= _rm_columns){ return false; }
	    if (_tl < 0 || _tl >= _rm_lines){ return false; }

	    // Tile bloqueia?
	    if (tile_blocks_movement(_tc, _tl, _world, _entity)){ return false; }
		
		//checa entidades na posição do target
        var _other = get_entity(_tc, _tl, _world);
		
		//se existe entidade sólida
        if (_other != undefined && _other.is_solid)
        {
			if(can_push(_entity, _other))
			{
				//joga de volta pro build_plan
				var _empurra = build_move_plan(_other, _delta, _world, _axis, _plan, _visited, _depth+1);
				
				if (!_empurra){ return false; }
			}else
			{
				return false;
			}
        }

		//adiciono entidade no plano
        array_push(_plan,
        {
            ent: _entity,
            world: _world,
            delta: _delta,
            axis: _axis
        });
    }
    // MOVIMENTO NO MUNDO SECUNDÁRIO

	//Pego a informação do mundo inativo
    var _other_world = (_world == WORLD.CLARO)
        ? WORLD.ESCURO
        : WORLD.CLARO;
	
	if(_entity.type == ENTITY.PLAYER){  return true; }
	
	//confirmo existencia da entidade
    if (!_entity.exists_in_world[_other_world]){ return true; }

	//Pego informação da posição
    var _pos2 = _entity.position[_other_world];
	
	//crio um target
    var _tt2 = target(_delta, _pos2.col, _pos2.line, _axis); // ← eixo FIXO
    var _tc2 = _tt2[0];
    var _tl2 = _tt2[1];
	
	//Pega numero de colunas e linhas
	var _rm_lines = global.room_lines;
	var _rm_columns = global.room_columns;
	
	// Bloqueia se Fora do mapa
	if (_tc2 < 0 || _tc2 >= _rm_columns){ return true; }
	if (_tl2 < 0 || _tl2 >= _rm_lines){ return true; }

	// Tile bloqueia?
	if (tile_blocks_movement(_tc2, _tl2, _other_world, _entity)){ return true;}

	//pego entidade no target
    var _ent2 = get_entity(_tc2, _tl2, _other_world);

	//se entidade existir
    if (_ent2 != undefined && _ent2.is_solid)
    {
		if(can_push(_entity, _ent2))
		{
			//Envio de volta pro planejamento
	        var _empurra = build_move_plan(_ent2, _delta, _other_world, _axis, _plan, _visited, _depth+1);
			
			if (!_empurra){ return true; }
		}else
		{
			return true;
		}
    }

	//adiciono entidade no plano
    array_push(_plan,
    {
        ent: _entity,
        world: _other_world,
        delta: _delta,
        axis: _axis
    });
	return true;
}

///Aplico o movimento planejado baseado no plano
///@arg {Array} _plan Plano de movimento a ser seguido
function apply_move_plan(_plan)
{
	var _world = _plan[0].world
    for (var i = array_length(_plan)-1; i >= 0; i--)
    {
		//pego o primeiro movimento
        var _step = _plan[i];
		
		//pego a entidade
        var _e = _step.ent;
		
		//pego o mundo em que aconteceu
        var _w = _step.world;
		
		//pego a diração do movimento
        var _axis = _step.axis;

		//vejo se entidade existe no mundo
        if (!_e.exists_in_world[_w]) continue;
		
		//pego a posição atual no mundo
        var _pos = _e.position[_w];
		
		//Salva posição pra outros usos
		var _old_col = _pos.col;
		var _old_line = _pos.line;
		
		//defino o movimento baseado no eixo
        if (_axis == WORLD.CLARO)
           { _pos.col += _step.delta; }
        else
           { _pos.line += _step.delta; }
		   
		  
		 
		 //Cuida de tile_exit
		 handle_exit(_e, _w, _old_col, _old_line)
		 
		 //Cuida de tile_enter
		 handle_enter(_e, _w, _pos.col, _pos.line)
		 
		
    }
}

///Sincroniza entidades especiais
///@arg {Struct} _entity Entidade a ser movida
function sync_special_entities(_entity, _world)
{
	//Se for um player
    if (_entity.type == ENTITY.PLAYER)
    {
		//Pega posição no mundo principal
        var _pos = _entity.position[_world];
		
		
		
		//Torna a posição absoluta
        _entity.position[WORLD.CLARO].col = _pos.col;
        _entity.position[WORLD.CLARO].line = _pos.line;

        _entity.position[WORLD.ESCURO].col = _pos.col;
        _entity.position[WORLD.ESCURO].line = _pos.line;
    }
}

///Verifica se mover é possivel, se for, movimenta
///@arg {Struct} _entity Entidade a ser movida
///@arg {Real} _delta Direção a ser movida
///@arg {Real} _world Axis a ser utilizado
///@arg {Asset.GMRoom} _next_room A próxima sala
function attempt_move(_entity, _delta, _world, _next_room)
{
	//Confere superficialmente o movimento
	if(!can_move(_entity, _delta, _world))
	{
		return false
	}
	
	//Se pode mover, move
	execute_move(_entity, _delta, _world);
	
	//Confirma vitória
	check_win(_next_room, _world)
	
	//Retorna true
	return true;
}