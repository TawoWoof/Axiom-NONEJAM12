///Retorna a entidade no tile selecionado. Se nenhuma, retorna undefined
///@arg {Real} _c Coluna desejada
///@arg {Real} _l Linha desejada
///@arg {Real} _world Mundo desejado
///@arg {Struct} _entity_ignore Ignorar Entidade
function get_entity(_c, _l, _world, _entity_ignore = undefined)
{
	//Loopa por todas entidades
	for(var i = 0; i < array_length(obj_world.entities); i++)
	{
		//seleciona entidade
		var _e = obj_world.entities[i];
		
		//ignora entidade (Se informada)
		if(_e == _entity_ignore){ continue; }
		
		//Confere se entidade existe no mundo
		if(!_e.exists_in_world[_world]){ continue; }
		
		//pega posição da entidade
		var _pos = _e.position[_world];
		
		//Se estiver no Tile desejado, devolve entidade
		if(_pos.col == _c && _pos.line == _l){ return _e; }
	}
	//Se não achar, devolve undefined
	return undefined;
}

///Encontra entidade por tipo, retorna a primeira encontrada. Se não encontrar, retorna undefined
///@arg {Real} _entity_type Tipo de entidade formato ENTITY.TYPE
function find_entity(_entity_type)
{
	//Loopa por todas entidades
	for (var i = 0; i < array_length(obj_world.entities); i++)
	{
		//Pega a entidade e confere o tipo
		var _p = obj_world.entities[i];
		if (_p.type == _entity_type)
		{
			//retorna entidade
			return _p
		}
	}
	//retorna undefined se não achar
	return undefined;
}
#endregion