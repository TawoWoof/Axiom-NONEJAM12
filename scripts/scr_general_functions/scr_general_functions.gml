///Retorna a quantidade de colunas verticais da room
///@arg {Bool} _divide Precisa dividir as colunas?
function room_columns()
{
	var _room_w = room_width/2;
	var _pos_column = ceil(_room_w / global.grid);
	return _pos_column
}

///Retorna a quantidade de linhas horizontais da room
function room_lines()
{
	var _room_h = room_height
	var _pos_line = ceil(_room_h / global.grid);
	return _pos_line
}

///Retorna se um array é seguro para utilização
function safe_array(_array, _i)
{
	
	if (_i >= array_length(_array)){ return undefined; }
	
	if (is_undefined(_array[_i])){ return undefined; }
	
	return (_array[_i]);
}