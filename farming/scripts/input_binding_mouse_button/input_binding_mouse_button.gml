/// @desc    Creates a mouse button binding. This function accepts mb_* constants
/// @param   {Constant.MouseButton} button Mouse button to bind

function input_binding_mouse_button(button)
{
	__input_initialize();
    
    return (new __input_class_binding()).__set_mouse_button(button);
}