/// @description Debugging

// debug

if (keyboard_check(vk_alt))
{
	// Water all dry land
	if (keyboard_check_pressed(ord("W")))
	{
		var wet_time = get_integer("Time (in hours) for the farmland to stay wet", 15);
		for (var xx = 0; xx < ds_grid_width(land_grid); xx++)
		{
			for (var yy = 0; yy < ds_grid_height(land_grid); yy++)
			{
				if (land_grid[# xx, yy] >= tiles.dryfarm) 
				{
					land_grid[# xx, yy] = tiles.wetfarm;
					water_grid[# xx, yy] = wet_time;
					scr_fix_tile_debug(xx, yy);
				}
			}
		}
	}

	// Change minute length
	if (keyboard_check_pressed(ord("M")))
	{
		min_length = max(get_integer("Frames in each ingame minute", 60), 1);
	}
}


