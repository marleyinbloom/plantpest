/// @description Insert description here

/*
var str = string(hour) + ":" + string_replace(string_format(minute,2,0)," ","0");
draw_text(window_get_width()-string_width(str),0,str);

draw_text(window_get_width()-string_width(day),16,day);

draw_text(window_get_width()-string_width(time),32,time);
*/

display_set_gui_size(window_get_width()/4,window_get_height()/4);

var hour_real = hour + minute/60;

var min_angle = 360-(minute/60*360)+90;
var hr_angle = 360-(hour_real/12*360)+90;

var xx, yy;
xx = display_get_gui_width()-sprite_get_width(spr_clock_base);
yy = 0;

var c_min, c_hr;
c_min = $43608e;
c_hr = $2e3c6d;
draw_sprite(spr_clock_back,0,xx,yy);

draw_line_width_color(xx+23,yy+20,xx+23+lengthdir_x(7,min_angle),yy+20+lengthdir_y(7,min_angle),1,c_min,c_min);
draw_line_width_color(xx+23,yy+20,xx+23+lengthdir_x(5,hr_angle),yy+20+lengthdir_y(5,hr_angle),1,c_hr,c_hr);

draw_sprite(spr_clock_base,0,xx,yy);



/*
draw_set_color(c_red);
draw_line_width(xx,yy,xx+lengthdir_x(32,min_angle),yy+lengthdir_y(32,min_angle),2);
draw_set_color(c_blue);
draw_line_width(xx,yy,xx+lengthdir_x(24,hr_angle),yy+lengthdir_y(24,hr_angle),2);
draw_set_color(c_white);
*/