/// @description Insert description here

// plants in front of the player
for (var xx = 0; xx < ds_grid_width(plant_grid); xx++)
{
	for (var yy = (player_id.y div grid_h) + 1; yy < ds_grid_height(plant_grid); yy++)
	{
		if (is_struct(plant_grid[# xx, yy]))
		{
			var _st = plant_grid[# xx, yy];
			
			// if plant is a seed _wilt is the seed sprite
			var _wilt;
			if (_st.grow_stage == 0) _wilt = _st.seed;
			else _wilt = _st.wilt;
			
			draw_sprite_part(_st.sprite, 0, _st.grow_stage*_st.w, _wilt*_st.h, _st.w, _st.h, xx*grid_w-sprite_get_xoffset(_st.sprite), yy*grid_h-sprite_get_yoffset(_st.sprite));
		}
	}
}

