/// @description Insert description here

// temporary planting function
if (input_check_pressed("item_l"))
{
	var xx, yy;
	xx = player_id.look_x/grid_w;
	yy = player_id.look_y/grid_h
	
	if (land_grid[# xx,yy] >= tiles.dryfarm && !is_struct(plant_grid[# xx, yy])) plant_grid[# xx,yy] = new plant_create(plant_test, xx, yy);
}



for (var xx = 0; xx < ds_grid_width(plant_grid); xx++)
{
	for (var yy = 0; yy < ds_grid_height(plant_grid); yy++)
	{
		if (is_struct(plant_grid[# xx, yy]))
		{
			var _st = plant_grid[# xx, yy];
			var _stage = _st.grow_stage;
			
			// how long in minutes does each stage last
			var _stage_length = _st.grow_time/(array_length(_st.wilt_stage)-1); 
			
			// Is plant watered
			var _watered;
			if (land_grid[# xx,yy] == tiles.wetfarm) _watered = true;
			else _watered = false;
			
			// remap growth stage/max growth stage to a percentage
			var age_percent = map_value(_st.grow_stage+1, 0, array_length(_st.wilt_stage), 0, 1);
			
			// plant not seed
			if (_stage != 0)
			{
				// plant not watered
				if (!_watered)
				{
					// decrease water retention
					if (run_time%min_length == 0) _st.water_ret = max(0, _st.water_ret-1);
					
					// decrease hardiness if water retention is 0
					if (_st.water_ret == 0 && run_time%min_length == 0) _st.hardiness = max(0, _st.hardiness-1);
					
					// increase wilt stage and reset hardiness if hardiness reaches 0
					if (_st.hardiness == 0) 
					{
						_st.wilt++;
						_st.hardiness = _st.max_hard * age_percent;
					}
					
					// destroy plant if max wilt is reached
					if (_st.wilt == _st.wilt_stage[_stage]) plant_destroy(xx, yy, true);
				}
				// plant watered
				else
				{
					// increase water retention until max
					if (run_time%(min_length*2) == 0) _st.water_ret = min(_st.max_ret, _st.water_ret+1);
				}
			}
			
			// age plant around once per minute
			if (_watered && !irandom(min_length)) _st.age = min(_st.age+1, _st.grow_time);
			
			// if age passes current growth stage age, go to next growth stage
			if (_st.age >= _stage_length*(_stage+1)) 
			{
				_st.grow_stage++;
				
				var old_hard, old_hp;
				old_hard = _st.max_hard * age_percent;
				old_hp = _st.max_hp * age_percent;
				var age_percent = map_value(_st.grow_stage+1, 0, array_length(_st.wilt_stage), 0, 1);
				
				// remap hardiness and hp
				_st.hardiness = round(map_value(_st.hardiness, 0, old_hard, 0, _st.max_hard * age_percent));
				_st.hp = round(map_value(_st.hp, 0, old_hp, 0, _st.max_hp * age_percent));
			}
			
			// 
			if (is_method(_st.on_step)) _st.on_step(_st);
		}
	}
}
