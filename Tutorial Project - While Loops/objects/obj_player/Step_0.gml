var movement_x = keyboard_check(vk_right) - keyboard_check(vk_left);
var movement_y = keyboard_check(vk_down) - keyboard_check(vk_up);

if (keyboard_check(ord("D")) == true or keyboard_check(vk_right)) {
	x += 4;
	image_xscale = 1;
	sprite_index = spr_character_run;
}
if (keyboard_check(ord("A")) == true or keyboard_check(vk_left)) {
	x -= 4;
	image_xscale = -1;
	sprite_index = spr_character_run;
}

if (keyboard_check(ord("W")) == true or keyboard_check(vk_up)) {
	y -= 4;
	sprite_index = spr_character_run;
}
if (keyboard_check(ord("S")) == true or keyboard_check(vk_down)) {
	y += 4;
	sprite_index = spr_character_run;
}

if (x == xprevious and y == yprevious) {
	sprite_index = spr_character;
}

if (keyboard_check_pressed(vk_space)) {
	var scarecrow_count = random_range(3, 8);
	
	var max_scarecrows = 10;
	var current_scarecrows = 0;
	
	while (current_scarecrows < max_scarecrows) {
		var xx = random_range(x - 50, x + 50);
		var yy = random_range(y - 50, y + 50);
		var new_instance = instance_create_layer(xx, yy, "Tiles_Walls", obj_scarecrow);
		current_scarecrows++;
	}
}

depth = -y;