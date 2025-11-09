
enum season { winter, spring, summer, autumn }
enum time_conv { min2day = 1440, min2hr = 60, hr2day = 24}

/// @desc		Creates a new plant at a position.
/// @param		{struct}	plant	Struct of plant to create
/// @param		{real}		xx		X position on DS grid that the plant is placed on
/// @param		{real}		yy		Y position on DS grid that the plant is placed on
/// @returns	{struct}	Struct of the new plant

function plant_create(plant, xx, yy) constructor
{
	grid_x = xx;
	grid_y = yy;
	age = 0;
	wilt = 0;
	grow_stage = 0;
	
	var age_percent = map_value(1, 0, array_length(plant.wilt_stage), 0, 1);
	
	grow_time = plant.grow_time * time_conv.min2day;
	light_min = plant.light_min;
	light_max = plant.light_max;
	water_ret = 0;
	max_ret = plant.water_ret * time_conv.min2hr;
	hardiness = (plant.hardiness * time_conv.min2hr) * age_percent;
	max_hard = plant.hardiness * time_conv.min2hr;
	best_seas = plant.best_seas;
	dies_seas = plant.dies_seas;
	hp = plant.hp * age_percent;
	max_hp = plant.hp;
	
	wilt_stage = plant.wilt_stage;
	sprite = plant.sprite;
	seed = irandom(plant.wilt_stage[0]-1);
	w = sprite_get_width(plant.sprite)/array_length(plant.wilt_stage);
	h = sprite_get_height(plant.sprite)/array_max(plant.wilt_stage);
	
	on_step = plant.on_step;
	on_destroy = plant.on_destroy;
	on_interact = plant.on_interact;
	
	plant_name = plant.plant_name;
	
	show_debug_message(string(plant.plant_name) + " created on tile " + string(xx) + ", " + string(yy));
}

/// @desc		Destroys plant at a position.
/// @param		{real}		xx			X position on DS grid that the plant is placed on
/// @param		{real}		yy			Y position on DS grid that the plant is placed on
/// @param		{bool}		destroy		Should the plant's destroy method be ran
/// @returns	{bool}		If plant was destroyed

function plant_destroy(xx, yy, destroy = true) 
{
	if (is_struct(plant_grid[# xx, yy]))
	{
		var _st = plant_grid[# xx, yy];
		
		if (is_method(_st.on_destroy)) _st.on_destroy();
		
		delete plant_grid[# xx, yy];
	} else return false;
	
	if (plant_grid[# xx, yy] == undefined) return true;
}

#region Plant Structs

globalvar plant_test;
plant_test = {
	grow_time: .25, // in days
	light_min: 75, 
	light_max: 100,
	water_ret: 1, // in hours
	hardiness: 1, // in hours
	best_seas: season.spring,
	dies_seas: season.winter,
	hp: 50,
	
	wilt_stage: [2, 2, 3, 4, 4], // seeds do not wilt, wilt_stage[0] could just be how many alt seed sprites there are or smth
	sprite: spr_plant_test,
	
	on_step: function(struct) {},
	on_destroy: function(struct) { show_debug_message("ow") },
	on_interact: function(struct) {},
	
	plant_name: "test_plant"
}

#endregion