/// @description Insert description here

globalvar control_id;
control_id = id;

steam = sc_is_running_steamdeck();
if (steam.is_steamdeck) window_set_fullscreen(1);

// time system
globalvar min_length;
min_length = 60;

globalvar minute, hour, day;
time = 0;

minute = 0;
hour = 0;
day = 1;

globalvar run_time;
run_time = 0;

globalvar land_grid, water_grid;
land_grid = ds_grid_create(room_width/grid_w, room_height/grid_h);
water_grid = ds_grid_create(room_width/grid_w, room_height/grid_h);
globalvar plant_grid;
plant_grid = ds_grid_create(room_width/grid_w, room_height/grid_h);
instance_create_depth(0,0,0,obj_plants);
instance_create_depth(player_id.x,player_id.y,0,obj_camera);

var lay_id = layer_get_id("Floor");
var tile_id = layer_tilemap_get_id(lay_id);

for (var _x = 0; _x < ds_grid_width(land_grid); _x++)
{
	for (var _y = 0; _y < ds_grid_height(land_grid); _y++)
	{
		land_grid[# _x, _y] = tilemap_get(tile_id, _x, _y);
	}
}

// Auto water farmland near water tiles

function auto_water()
{
	var xx, yy, x1, x2, y1, y2;
	xx = irandom(ds_grid_width(land_grid)-1);
	yy = irandom(ds_grid_height(land_grid)-1);
	x1 = max(0,xx-2);
	y1 = max(0,yy-2);
	x2 = min(ds_grid_width(land_grid)-1,xx+2);
	y2 = min(ds_grid_height(land_grid)-1,yy+2);
	
	if (land_grid[# xx, yy] == tiles.wetfarm || land_grid[# xx, yy] == tiles.ukwn || land_grid[# xx, yy] == tiles.water) random_tick = 0;
	
	if (land_grid[# xx, yy] >= tiles.dryfarm && ds_grid_value_exists(land_grid, x1, y1, x2, y2, tiles.water))
	{
		land_grid[# xx, yy] = tiles.wetfarm;
		water_grid[# xx, yy] = 99;
		scr_fix_tile_debug(xx, yy);
		
		//show_debug_message("tile " + string(xx) + ", " + string(yy) + " auto watered.");
	}
}


debug_func = function()
{
	draw_sprite_color(spr_debugicons,1,window_get_width()/2,24,c_red,.75);
	
	var yy = window_get_height()-string_height("strign");
	
	draw_text(0,yy-16*4, string(object_get_name(object_index)) + "-" + string_digits(id));
	draw_text(0,yy-16*3, "Runtime: " + string(run_time));
	
	draw_text(0,yy-16*1, "Minute Length: " + string(min_length));
	draw_text(0,yy-16*0, "Time: Day " + string(day) + ", " + string_replace(string_format(hour,2,0)," ","0") + ":" + string_replace(string_format(minute,2,0)," ","0"));
}