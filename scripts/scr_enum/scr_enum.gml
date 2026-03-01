//ENUMERADORES PRA VARIÁVEIS
//ENUMERADORES DE MUNDO - TILES
enum TILE
{
	VOID,		//0 feito
	FLOOR,		//1 feito
	WALL,		//2 feito
	LAKE_EMPTY,	//3 feito
	LAKE_FULL,	//4 feito
	HOLE,		//5 feito
	FRAGILE,	//6 feito
	SWITCH,		//7 feito
	BUTTON,		//8 feito
	GATE,		//9 
	COUNT		//SEMPRE DEVE SER O ÚLTIMO!!
}

enum CONTROLES
{
	//Direita
	RIGHT,
	//Esquerda
	LEFT,
	//Troca de Mundo
	SPACE,
	//Free Cam
	TAB,
	//Up Cam
	UP,
	//Down Cam
	DOWN,
	//Perto Cam
	CONTROL,
	//Longe Cam
	SHIFT,
	//Reset
	RESET
}

//ENUMERADORES DE MODELOS 3D
enum MODEL
{
	//TILES VAZIOS
	VOID,					//VOID	
	HOLE,					//HOLE
	
	//TILES DE CHÃO
	FLOOR_BLOCK,			//FLOOR
	FLOOR_GRASS,			//FLOOR
	
	//TILES DE PAREDE
	WALL_FRONT,				//WALL	
	WALL_TOP,				//WALL
	WALL_LEFT,				//WALL	
	WALL_RIGHT,				//WALL	
	WALL_BACK,				//WALL
	
	
	//TILES DIVERSOS
	LAKE_EMPTY,				//LAKE_EMPTY
	
	FRAGILE,				//FRAGILE
	
	SWITCH_BASE,			//SWITCH
	SWITCH,					//SWITCH
	
	BUTTON_BASE,			//BUTTON
	BUTTON,					//BUTTON
							
	GATE_RIGHT,				//GATE
	GATE_LEFT,				//GATE
	GATE_POLE,				//GATE
							
							
	//ENTIDADES				
	PLAYER,					//PLAYER
							
	CRATE,					//CRATE	
							
	FLAG_POLE,				//FLAG	
	FLAG,					//FLAG
							
	ORB,					//ORB
	ORB_BASE,				//ORB
	SKYBOX					//ORB
}

enum ENTITY_BUFFER
{
	PLAYER,
	CRATE,
	ORB,
	ORB_BASE,
	FLAG,
	FLAG_POLE
}

enum LOGIC
{
	AND,
	OR,
	XOR
}
//ENUMERADOR DE ENTIDADES
enum ENTITY
{
	PLAYER,
	BOX,
	FLAG,
	ORB
}
//ENUMERADOR DE CAIXA - TIPOS
enum GATE
{
	CLOSE,
	OPEN	
}

//ENUMERADOR DOS MUNDOS
enum WORLD
{
	ESCURO,
	CLARO
}