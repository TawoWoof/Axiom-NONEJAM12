var _w = display_get_gui_width() / 2
var _h = 0

draw_set_halign(fa_center)
draw_set_valign(fa_top)
draw_set_font(fnt_title)

var _color = (obj_world.active_world == WORLD.CLARO) ? #F1CFA5 : #95C5AC
draw_set_color(_color)

switch (tip)
{
	case "movimento":
		draw_text(_w, _h + 10, text_tip[0])
	break;
	case "troca":
		draw_text(_w, _h + 10, text_tip[1])
	break;
	case "reset":
		draw_text(_w, _h + 10, text_tip[2])
	break;
	case "freecam":
		draw_text(_w, _h + 10, text_tip[3])
	break;
	case "pitch":
		draw_text(_w, _h + 10, text_tip[4])
	break;
	case "proximity":
		draw_text(_w, _h + 10, text_tip[5])
	break;
}

draw_set_font(-1)
draw_set_color(-1)