/// @description Insert description here

// debug
if (keyboard_check(vk_alt))
{
	var xx, yy;
	xx = mouse_x div grid_w;
	yy = mouse_y div grid_h;
	
	var _id = instance_position(mouse_x, mouse_y, all);
	if (_id != noone) 
	{
		draw_sprite_color(_id.sprite_index,_id.image_index,_id.x,_id.y,c_red,.75);
	} else
	if (is_struct(plant_grid[# xx, yy]))
	{
		var _st = plant_grid[# xx, yy];
		xx = xx * grid_w;
		yy = yy * grid_h;
		
		draw_rectangle_color(xx, yy, xx+15, yy+15, c_red, c_red, c_red, c_red, true);
	}
}