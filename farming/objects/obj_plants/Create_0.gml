/// @description Insert description here

globalvar plant_id;
plant_id = id;


function plant_count()
{
    var w = ds_grid_width(plant_grid);
    var h = ds_grid_height(plant_grid);
 
	var count = 0;
    for (var i=0; i<w; i++)
    {
        for (var j=0; j<h; j++)
        {	
			if (is_struct(plant_grid[# i, j])) count++;
        }
    }
	
	return count;
}

debug_func = function()
{
	draw_sprite_color(spr_debugicons,2,window_get_width()/2+48,24,c_red,.75);
	
	var yy = window_get_height()-string_height("strign");
	
	draw_text(0,yy-16*1, string(object_get_name(object_index)) + "-" + string_digits(id));
	draw_text(0,yy-16*0, "Plant Count: " + string(plant_count()));
}
