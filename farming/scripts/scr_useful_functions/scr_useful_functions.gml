/// @desc		Remaps a value from one range to another.
///
/// @param		{real} val Value to remap
/// @param		{real} min1 Low end of original range
/// @param		{real} max1 High end of original range
/// @param		{real} min2 Low end of new range
/// @param		{real} max2 High end of new range
/// @returns	{real} Value remapped

function map_value(val, min1, max1, min2, max2)
{	
	var total = max1 - min1;
	var percent = (val - min1) / total;
	
	return lerp(min2, max2, percent);
}


/// @desc   Draws the data of a given grid at a screen location.
///
/// @param  {Id.DsGrid} index The index of the grid to draw
/// @param  {real} x x-coordinate
/// @param  {real} y y-coordinate
 
function ds_grid_draw(index, x, y)
{
    var w = ds_grid_width(index);
    var h = ds_grid_height(index);
 
    var M = ds_grid_get_max(index, 0, 0, w-1, h-1);
    var m = ds_grid_get_min(index, 0, 0, w-1, h-1);
    if (M == m) var f = 0 else var f = 1 / (M - m);
 
    for (var i=0; i<w; i++)
    {
        for (var j=0; j<h; j++)
        {
            var value = f * (ds_grid_get(index, i, j) - m);
			var col = make_color_hsv(0, 0, clamp(255*value, 0, 255));
            draw_rectangle_color(x+i, y+j, x+i, y+j, col, col, col, col, 0);
        }
    }
}


/// @desc		Finds highest value in an array
///
/// @param		{array} array Array to find the max of
/// @returns	{real} Highest value in array

function array_max(array)
{
	var a = [];
	array_copy(a,0,array,0,array_length(array));
	array_sort(a,false);
	
	return(a[0]);
}


/// @desc		Finds lowest value in an array
///
/// @param		{array} array Array to find the max of
/// @returns	{real} Lowest value in array

function array_min(array)
{
	var a = [];
	array_copy(a,0,array,0,array_length(array));
	array_sort(a,true);
	
	return(a[0]);
}


// method for detecting if we're running on steamdeck in GMS2
// super flakey as maybe things will change but works good enough for now!
// gist: https://gist.github.com/ellraiser/308eff835695e39c10e2d13eed9b9490
 
/*
 *  @method - sc_is_running_steamdeck()
 *  @desc - checks if GMS2 is running on a steamdeck by checking some vendor info
 * 
 *  @return {struct} - returns a struct with two keys, "is_steamdeck" (bool) and "gamepad_index" (int)
 */
function sc_is_running_steamdeck() {
    
  // logs
  // show_debug_message("[sc_is_running_steamdeck] Checking Device..");
  
  // get device info
  var info = os_get_info();
  var gamepad_index = -1;
  var is_steamdeck = false;
  if (ds_map_find_value(info, "gl_vendor_string") == undefined)
  {	  
	return {
		vendor: "undefined",
		renderer: "undefined",
		is_steamdeck: is_steamdeck,
		gamepad_index: gamepad_index
	}
  }
  
  
  var vendor = info[? "gl_vendor_string"] + " " + info[? "gl_version_string"]; 
  var renderer = info[? "gl_renderer_string"];
  
  // find the device for the deck
  var devices = gamepad_get_device_count();
  for (var i = 0; i < devices; i++;) {
    if (gamepad_is_connected(i)) {
      var desc = gamepad_get_description(i);
      // on steamdeck the gamepad is called "Valve Streaming Gamepad"
      // use this index as normal for your gamepad controls
      // there can be other "blank" devices picked up as well 
      if (desc != "" && string_pos("Valve", desc) != 0) {
        gamepad_index = i;
      }
    }
  }
    
  // logs
  // show_debug_message("[sc_is_running_steamdeck] Vendor is: " + vendor);
  // show_debug_message("[sc_is_running_steamdeck] Renderer is: " + renderer);
  
  // on steamdeck the vendor + version should be like "AMD 4.6 Mesa 22.0.0"
  // on steamdeck the renderer should be like "AMD Custom GPU 0405 (LLVM 13.0.0, DRM 3.45, 5.13.0-valve)"
  if (string_pos("AMD", vendor) != 0 && string_pos("Mesa", vendor) != 0 &&
    string_pos("AMD", renderer) != 0 && string_pos("valve", renderer) != 0) {
    is_steamdeck = true;
  }
    
  // return vals
  return {
	vendor: vendor,
	renderer: renderer,
    is_steamdeck: is_steamdeck,
    gamepad_index: gamepad_index
  }
}

function draw_sprite_color(sprite, subimg, xx, yy, col, alpha)
{
	draw_sprite_ext(sprite,subimg,xx,yy,1,1,0,col,alpha);
} 

function draw_HUD()
{
   draw_set_color(c_white);
   draw_set_alpha(0.5);
   draw_rectangle(0,0,room_width,32,0);
   draw_set_color(c_black);
   draw_set_alpha(1);
   draw_text(32,16,"HUD");
}