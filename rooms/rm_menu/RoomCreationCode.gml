load_entities()

load_special_tiles()

obj_camera.rebuild_world()
obj_camera.rebuild_world_base()

var _layer_id = layer_get_id("Tiles")
layer_set_visible(_layer_id, false)