/// @description Insert description here

interacted = false;

wait_state = function()
{
	if (interacted) 
	{
		show_debug_message("interaction started with instance " + string(id));
		state = interact_state;
	}
}

interact_state = function()
{
	interacted = false;
	state = wait_state;
}

state = wait_state;