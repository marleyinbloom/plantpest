/// @description Insert description here

globalvar player_id;
player_id = id;

walk_spd = 2;
target_x = x;
target_y = y;

ipt_x = 0;
ipt_y = 0;

follower_list = [];
follower_id = -1;

dir = 0;
look_x = x+lengthdir_x(16,dir);
look_y = y+lengthdir_y(16,dir);

state_name = "";

free_state = function()
{
	state_name = "free_state";
	
	scr_player_input();	
	
	var int_id = instance_place(look_x,look_y,par_interact);
	var int = false;
	if (int_id != noone && input_check_pressed("interact"))
	{
		int_id.interacted = true;
		int = true;
	}
	
	// Interaction
	look_x = x+lengthdir_x(16,dir);
	look_y = y+lengthdir_y(16,dir);
	
	if (input_check_pressed("interact") && !int)
	{
		var i = land_grid[# look_x div grid_w, look_y div grid_h];
		switch (i)
		{
			case tiles.dirt:
				land_grid[# look_x div grid_w, look_y div grid_h] = tiles.dryfarm;
			break;
			
			case tiles.grass:
				land_grid[# look_x div grid_w, look_y div grid_h] = tiles.dirt;
			break;
			
			case tiles.dryfarm:
				land_grid[# look_x div grid_w, look_y div grid_h] = tiles.wetfarm;
				water_grid[# look_x div grid_w, look_y div grid_h] = 10;
			break;
			
			default: i = -1; break;
		}
		
		if (i != -1) scr_fix_tile_debug(look_x div grid_w, look_y div grid_h);
	}

	#region Follower Control (Unused atm)
	/*
	if (keyboard_check_pressed(ord("X")))
	{
		randomize();
		var _id = id;
		
		if (array_length(follower_list))
		{
			_id = follower_list[array_length(follower_list)-1];
		}
		
		var follower = instance_create_layer(x,y,layer,obj_follower,{
			spr: spr_sussy,
			follow: _id
		});
		
		if (_id == id) follower_id = follower;
		else _id.follower_id = follower;
		
		follower_list[array_length(follower_list)] = follower;
	}*/
	#endregion
	
	if (target_x != x || target_y != y) state = walk_state;
}

walk_state = function()
{
	state_name = "walk_state";
	
	var minx = min(x,target_x);
	var maxx = max(x,target_x);
	var miny = min(y,target_y);
	var maxy = max(y,target_y);
	var _dir = point_direction(x,y,target_x,target_y);
	
	x = clamp(x+lengthdir_x(walk_spd,_dir),minx,maxx);
	y = clamp(y+lengthdir_y(walk_spd,_dir),miny,maxy);
	
	if (x == target_x && y == target_y) 
	{
		#region Room Wrap Code (Unused atm)
		/*
		if (follower_id != -1 && (x < 0 || x >= room_width || y < 0 || y >= room_height))
		{
			var _id = id;
			var _follow_id = follower_id;
			var _fake = instance_create_layer(x,y,layer,obj_fakefollow, {
				mimick: _id,
				follower: _follow_id
			});
			
			follower_id.follow = _fake;
		}
		
		if (x < 0) x += room_width;
		if (x >= room_width) x -= room_width;
		if (y < 0) y += room_height;
		if (y >= room_height) y -= room_height;
		*/
		#endregion
		
		if (target_x == x && target_y == y)
		{
			// Interaction
			look_x = x+lengthdir_x(16,dir);
			look_y = y+lengthdir_y(16,dir);	
		}
		
		scr_player_input();
		
		if (target_x == x && target_y == y)
		{
			target_x = x;
			target_y = y;
		
			state = free_state;
		}
	}
}

state = free_state;

// debug

debug_func = function()
{
	var yy = window_get_height()-string_height("strign");
	
	draw_text(0,yy-16*5, string(object_get_name(object_index)) + "-" + string_digits(id));
	draw_text(0,yy-16*4, "State: " + string(state_name));
	
	draw_text(0,yy-16*3, "Current Position: " + string(x) + ", " + string(y));
	draw_text(0,yy-16*2, "Target Position: " + string(target_x) + ", " + string(target_y));
	draw_text(0,yy-16*1, "Input: " + string(ipt_x) + ", " + string(ipt_y));
	draw_text(0,yy-16*0, "Looking at: " + string(look_x) + ", " + string(look_y) + " (" + string(dir) + ")");
}