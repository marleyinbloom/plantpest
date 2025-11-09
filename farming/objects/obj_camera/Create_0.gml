/// @description Insert description here

globalvar camera_id;
camera_id = id;

cam_w = 416;
cam_h = 260;

cam_id = camera_create();

var vm = matrix_build_lookat(x,y,-10,x,y,0,0,1,0);
var pm = matrix_build_projection_ortho(cam_w,cam_h,-5000,1000);

camera_set_view_mat(cam_id, vm);
camera_set_proj_mat(cam_id, pm);

view_camera[0] = cam_id;

follow = obj_player;

target_x = x;
target_y = y;
lerp_spd = .5;

base_w = cam_w;
base_h = cam_h;
target_w = cam_w;
target_h = cam_h;
zoom = 1;


debug_func = function()
{
	draw_sprite_color(spr_debugicons,0,window_get_width()/2-48,24,c_red,.75);
	
	var yy = window_get_height()-string_height("strign");
	
	var str = "Following: ";
	if (instance_exists(follow)) str += string(object_get_name(follow.object_index)) + "-" + string(follow.id);
	else str += "Nothing"
	
	draw_text(0,yy-16*6, string(object_get_name(object_index)) + "-" + string_digits(id));
	draw_text(0,yy-16*5, str);
	
	draw_text(0,yy-16*3, "Current Position: " + string(x) + ", " + string(y));
	draw_text(0,yy-16*2, "Target Position: " + string(target_x) + ", " + string(target_y));
	draw_text(0,yy-16*1, "Current Dimensions: " + string(cam_w) + ", " + string(cam_h));
	draw_text(0,yy-16*0, "Target Dimensions: " + string(target_w) + ", " + string(target_h));
}