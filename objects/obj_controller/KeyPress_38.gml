var _e = find_entity(ENTITY.PLAYER)
var _pos = _e.position[WORLD.ESCURO]

if(_pos.line >= 31)
{
	index -= 1;
	repeat(7)
	{
		var _moveu = attempt_move(_e, -1,WORLD.ESCURO, rm_menu)
	}
}