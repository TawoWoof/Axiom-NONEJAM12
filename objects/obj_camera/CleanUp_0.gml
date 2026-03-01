if (tilebuffer[WORLD.CLARO] != -1)
{vertex_delete_buffer(tilebuffer[WORLD.CLARO]); tilebuffer[WORLD.CLARO] = -1}
	
if (tilebuffer[WORLD.ESCURO] != -1)
{vertex_delete_buffer(tilebuffer[WORLD.ESCURO]); tilebuffer[WORLD.ESCURO] = -1}

if (worldbuffer[WORLD.CLARO] != -1)
{vertex_delete_buffer(worldbuffer[WORLD.CLARO]); worldbuffer[WORLD.CLARO] = -1}
	
if (worldbuffer[WORLD.ESCURO] != -1)
{vertex_delete_buffer(worldbuffer[WORLD.ESCURO]); worldbuffer[WORLD.ESCURO] = -1}