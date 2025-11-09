/// @description Insert description here

display_set_gui_size(window_get_width(),window_get_height());

//ds_grid_draw(water_grid, 0, 0);
if (variable_struct_exists(steam, "vendor")) draw_text(0,0,steam.vendor);
if (variable_struct_exists(steam, "renderer")) draw_text(0,16,steam.renderer);
if (variable_struct_exists(steam, "is_steamdeck")) draw_text(0,32,steam.is_steamdeck);
if (variable_struct_exists(steam, "gamepad_index")) draw_text(0,48,steam.gamepad_index);

// debug
if (keyboard_check(vk_alt))
{
	var xx, yy;
	xx = mouse_x div grid_w;
	yy = mouse_y div grid_h;
	
	draw_sprite(spr_debugicons,0,window_get_width()/2-48,24);
	draw_sprite(spr_debugicons,1,window_get_width()/2,24);
	draw_sprite(spr_debugicons,2,window_get_width()/2+48,24);
	
	var _id = instance_position(mouse_x, mouse_y, all);
	if (_id != noone) 
	{
		if (variable_instance_exists(_id, "debug_func") && is_method(_id.debug_func)) _id.debug_func();
		else 
		{
			var yy = window_get_height()-string_height("strign");
			draw_text(0, yy, string(object_get_name(_id.object_index)) + "-" + string_digits(_id.id) + " does not have the debug_func() method")
		}
	} else
	if (point_in_rectangle(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),window_get_width()/2-64,8,window_get_width()/2-32,48)) camera_id.debug_func();
	else
	if (point_in_rectangle(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),window_get_width()/2-16,8,window_get_width()/2+16,48)) debug_func();
	else
	if (point_in_rectangle(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),window_get_width()/2+32,8,window_get_width()/2+64,48)) plant_id.debug_func();
	else
	if (is_struct(plant_grid[# xx, yy]))
	{
		var _st = plant_grid[# xx, yy];
		var age_percent = map_value(_st.grow_stage+1, 0, array_length(_st.wilt_stage), 0, 1);
		
		var yy = window_get_height()-string_height("strign");
		
		draw_text(0,yy-16*13, string(_st.plant_name));
		
		draw_text(0,yy-16*11, "Position: " + string(_st.grid_x) + ", " + string(_st.grid_y));
		draw_text(0,yy-16*10, "Sprite Dimensions: " + string(_st.w) + ", " + string(_st.h));
		
		draw_text(0,yy-16*8, "Age: " + string(_st.age) + "/" + string(_st.grow_time));
		draw_text(0,yy-16*7, "Health: " + string(_st.hp) + "/" + string(round(_st.max_hp*age_percent)) + " (" + string(_st.max_hp) + ")");
		draw_text(0,yy-16*6, "Water Retention: " + string(_st.water_ret) + "/" + string(_st.max_ret));
		draw_text(0,yy-16*5, "Hardiness: " + string(_st.hardiness) + "/" + string(round(_st.max_hard*age_percent)) + " (" + string(_st.max_hard) + ")");
		draw_text(0,yy-16*4, "Wilt: " + string(_st.wilt) + "/" + string(_st.wilt_stage[_st.grow_stage]));
		
		draw_text(0,yy-16*2, "Light Range: " + string(_st.light_min) + "-" + string(_st.light_max));
		draw_text(0,yy-16*1, "Best Season: " + string(_st.best_seas));
		draw_text(0,yy-16*0, "Death Season: " + string(_st.dies_seas));
	}
}

