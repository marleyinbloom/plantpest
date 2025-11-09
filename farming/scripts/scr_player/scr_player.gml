function scr_player_input()
{	
	ipt_x = input_check_long("right")-input_check_long("left");
	ipt_y = input_check_long("down")-input_check_long("up");
	
	var ix, iy, move_verbs;
	ix = 0;
	iy = 0;
	move_verbs = ["up", "down", "left", "right"];
	
	switch (input_check_press_most_recent(move_verbs))
	{
		case "up":
		case "down":
		{
			iy = input_check("down")-input_check("up");
		}
		break;
		case "left":
		case "right":
		{
			ix = input_check("right")-input_check("left");
		}
		break;
	}
	
	if (abs(ix) || abs(iy)) dir = point_direction(0,0,ix,iy);
	
	// shoddy code, will probably lock diagonals and use an rpgmaker-esque input system later
	if (abs(ipt_x) || abs(ipt_y))
	{
		target_x = (x+ipt_x*grid_w) div grid_w * grid_w * abs(ix);
		target_y = (y+ipt_y*grid_h) div grid_h * grid_h * abs(iy);
	}
	
	if (land_grid[# target_x div grid_w, y div grid_h] < 3)
	{
		target_x = x;
	}
	
	if (land_grid[# x div grid_w, target_y div grid_h] < 3)
	{
		target_y = y;
	}
}

function scr_fix_tile_debug(xx, yy)
{
	var lay_id = layer_get_id("Floor");
	var tile_id = layer_tilemap_get_id(lay_id);
	
	tilemap_set(tile_id, land_grid[# xx, yy], xx, yy);
}