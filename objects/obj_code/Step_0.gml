var key_pressed = "";

// Detecta qual tecla foi pressionada
if (keyboard_check_pressed(ord("A"))) key_pressed = ord("A");
if (keyboard_check_pressed(ord("B"))) key_pressed = ord("B");
if (keyboard_check_pressed(vk_up)) key_pressed = vk_up;
if (keyboard_check_pressed(vk_down)) key_pressed = vk_down;
if (keyboard_check_pressed(vk_right)) key_pressed = vk_right;
if (keyboard_check_pressed(vk_left)) key_pressed = vk_left;

if (key_pressed != "")
{
    if (key_pressed == sequence[seq_index])
    {
        seq_index++;

        if (seq_index >= array_length(sequence))
        {
            room_goto(rm_test)
			global.menu = false
            seq_index = 0; // reset
        }
    }
    else
    {
        seq_index = 0; // errou, começa de novo
    }
}