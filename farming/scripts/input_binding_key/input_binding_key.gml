/// @desc    Creates a keyboard binding. This function accepts vk_* constants and single-letter strings e.g. "A"
/// @param   {Constant.VirtualKey} key Key to bind

function input_binding_key(key)
{
	__input_initialize();
    
    return (new __input_class_binding()).__set_key(key, false);
}