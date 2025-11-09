/// @description Insert description here

if (instance_exists(follow))
{
	target_x = follow.x+8;
	target_y = follow.y+8;
}

if (keyboard_check_pressed(187)) zoom = zoom/2;
if (keyboard_check_pressed(189)) zoom = zoom*2;
target_w = base_w*zoom;
target_h = base_h*zoom;

if (target_x != x || target_y != y || target_w != cam_w || target_h != cam_h)
{
	x = lerp(x, target_x, lerp_spd);
	y = lerp(y, target_y, lerp_spd);
	
	cam_w = lerp(cam_w, target_w, lerp_spd/5);
	cam_h = lerp(cam_h, target_h, lerp_spd/5);
	
	var vm = matrix_build_lookat(x,y,-10,x,y,0,0,1,0);
	var pm = matrix_build_projection_ortho(cam_w,cam_h,-5000,1000);

	camera_set_view_mat(cam_id, vm);
	camera_set_proj_mat(cam_id, pm);
}



