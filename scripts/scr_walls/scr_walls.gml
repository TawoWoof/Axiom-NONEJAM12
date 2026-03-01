function wall_auto_tiler( _mask,  _model, _buffer, _info, _tiles, _default_x, _default_y, _default_rot)
{
	//Nada							= Normal					 = 0
	//Cima							= Normal					 = 1
	//Baixo							= Normal					 = 2
	//Cima + Baixo					= Normal					 = 3
	
	//Esquerda						= Esq						 = 4
	
	//Esq	+ Cima					= Esq + Cima				 = 5
	
	//Esq	+ Baixo					= Esq + Baixo				 = 6
	
	//Esq	+ Baixo + Cima			= Normal + Esq				 = 7
	
	//Direita						= Dir						 = 8
	
	//Dir	+ Cima					= Dir + Cima	 			 = 9
	
	//Dir	+ Baixo					= Dir + Baixo	 			 = 10
	
	//Dir	+ Baixo + Cima			= Dir + Normal				 = 11
	
	//Esq	+ Dir					= *90						 = 12
	
	//Esq	+ Dir	+ Cima			= Esq + Dir + Cima			 = 13
	
	//Esq	+ Dir	+ Baixo			= Esq + Dir + Baixo			 = 14
	
	//TUDO							= Normal + Dir + Esq		 = 15
	
	switch (_mask)
	{
		case 0:
		case 1:
		case 2:
		case 3:
			_model = _buffer[MODEL.WALL_FRONT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 8:
		case 4:
			_model = _buffer[MODEL.WALL_FRONT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot + 90)
			array_push(_tiles, _info)
		break;
		
		case 5:
			_model = _buffer[MODEL.WALL_LEFT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_TOP]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 6:
			_model = _buffer[MODEL.WALL_LEFT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_BACK]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 7:
			_model = _buffer[MODEL.WALL_FRONT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_LEFT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 9:
			_model = _buffer[MODEL.WALL_RIGHT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_TOP]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 10:
			_model = _buffer[MODEL.WALL_RIGHT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_BACK]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 11:
			_model = _buffer[MODEL.WALL_FRONT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_RIGHT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 12:
			_model = _buffer[MODEL.WALL_FRONT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot + 90)
			array_push(_tiles, _info)
		break;
		
		case 13:
			_model = _buffer[MODEL.WALL_LEFT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_RIGHT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_TOP]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 14:
			_model = _buffer[MODEL.WALL_LEFT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_RIGHT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_BACK]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
		break;
		
		case 15:
			_model = _buffer[MODEL.WALL_FRONT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_LEFT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)
			
			_model = _buffer[MODEL.WALL_RIGHT]
			_info = set_info(_model, _default_x, _default_y, 0, 0, 0, _default_rot)
			array_push(_tiles, _info)	
		break;
	}
}