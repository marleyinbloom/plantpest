/// @description Insert description here

time++;
run_time++;

if (time >= min_length)
{
	minute++;
	time = 0;
}

if (minute == 60)
{
	hour++;
	minute = 0;
}

if (hour == 24)
{
	day++;
	hour = 0;
}


// random events

if (!irandom(min_length/12)) 
{
	auto_water();
	auto_water();
	auto_water();
}
	
for (var xx = 0; xx < ds_grid_width(land_grid); xx++)
{
	for (var yy = 0; yy < ds_grid_height(land_grid); yy++)
	{
		if (land_grid[# xx, yy] == tiles.wetfarm && water_grid[# xx, yy]) 
		{
			if (!irandom(min_length*time_conv.min2hr)) water_grid[# xx, yy]--;
		}
			
		if (land_grid[# xx, yy] == tiles.wetfarm && !water_grid[# xx, yy]) 
		{
			land_grid[# xx, yy] = tiles.dryfarm;
			scr_fix_tile_debug(xx, yy);
		}
	}
}
