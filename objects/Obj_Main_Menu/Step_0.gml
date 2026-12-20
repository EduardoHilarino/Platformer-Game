// ** Menu Animation **

	menu_anim += 0.045;

// ** Menu Intro Timer **

	if (menu_intro_time < menu_intro_duration)
	{
	    menu_intro_time += delta_time / 1000000;
	    menu_intro_time = min(menu_intro_time, menu_intro_duration);
	}

// ** Key Binding Message Timer **

	if (menu_key_message_time > 0)
	{
	    menu_key_message_time -= delta_time / 1000000;

	    if (menu_key_message_time <= 0)
	    {
	        menu_key_message = "";
	    }
	}

// ** Menu Page Configuration **

	var _gui_h = display_get_gui_height();

	switch (menu_page)
	{
	    case "main":
			room_persistent = false;
	        menu_options = main_menu_options;

	        menu_options_y = round(_gui_h * 0.43);
	        menu_spacing = _gui_h * 0.17;

	        break;

	    case "settings":

	        menu_options = [
	            "Fullscreen: " + (global.fullscreen_enabled ? "ON" : "OFF"),
	            "Particles: " + (global.particles_enabled ? "ON" : "OFF"),
	            "Key Bindings",
	            "Back"
	        ];

	        menu_options_y = round(_gui_h * 0.39);
	        menu_spacing = _gui_h * 0.105;

	        break;

	    case "keybinds":

	        menu_options = [
	            "Move Left: " + Scr_Key_Name(global.key_left),
	            "Move Right: " + Scr_Key_Name(global.key_right),
	            "Move Up: " + Scr_Key_Name(global.key_up),
	            "Move Down: " + Scr_Key_Name(global.key_down),
	            "Jump: " + Scr_Key_Name(global.key_jump),
	            "Dash: " + Scr_Key_Name(global.key_dash),
	            "Grab: " + Scr_Key_Name(global.key_grab),
	            "Back"
	        ];

	        menu_options_y = round(_gui_h * 0.25);
	        menu_spacing = _gui_h * 0.07;

	        if (menu_waiting_for_key && menu_rebind_index >= 0)
	        {
	            menu_options[menu_rebind_index] = "Press a key...";
	        }

	        break;
		
		 case "save files":
			menu_options = global.save_slot_labels;
			
			menu_options_y = round(_gui_h * 0.43);
	        menu_spacing = _gui_h * 0.17;
			break;
	}

// ** Main Menu Controls **

	// * Navigation *
	var _up = keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up);
	var _down = keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down);

	var _confirm = keyboard_check_pressed(vk_enter);
	var _back = keyboard_check_pressed(vk_escape);

	var _was_waiting_for_key = menu_waiting_for_key;

// ** Key Capture **

	if (_was_waiting_for_key)
	{
	    // * Cancel Key Capture *
	    if (_back)
	    {
	        menu_waiting_for_key = false;
	        menu_rebind_index = -1;

	        menu_key_message = "CANCELLED";
	        menu_key_message_time = 1;

	        _back = false;
	    }

	    // * Capture New Key *
	    else if (keyboard_check_pressed(vk_anykey))
	    {
	        var _new_key = keyboard_lastkey;

	        // * Current Key Assignments *
	        var _keys = [
	            global.key_left,
	            global.key_right,
	            global.key_up,
	            global.key_down,
	            global.key_jump,
	            global.key_dash,
	            global.key_grab
	        ];

	        // * Check Duplicate Keys *
	        var _duplicate = false;

	        for (var i = 0; i < array_length(_keys); i++)
	        {
	            if (i != menu_rebind_index && _keys[i] == _new_key)
	            {
	                _duplicate = true;
	                break;
	            }
	        }

	        if (_duplicate)
	        {
	            menu_key_message = "KEY ALREADY IN USE";
	            menu_key_message_time = 1.5;
	        }

	        else
	        {
	            // * Apply New Key *
	            switch (menu_rebind_index)
	            {
	                case 0: global.key_left = _new_key; break;
	                case 1: global.key_right = _new_key; break;
	                case 2: global.key_up = _new_key; break;
	                case 3: global.key_down = _new_key; break;
	                case 4: global.key_jump = _new_key; break;
	                case 5: global.key_dash = _new_key; break;
	                case 6: global.key_grab = _new_key; break;
	            }

	            // * Save Settings *
	            Scr_Save_Settings();

	            // * Finish Key Capture *
	            menu_waiting_for_key = false;
	            menu_rebind_index = -1;

	            menu_key_message = "KEY UPDATED";
	            menu_key_message_time = 1.2;
	        }
	    }

	    // * Block Other Menu Inputs *
	    _up = false;
	    _down = false;
	    _confirm = false;
	}

// ** Menu Navigation **

	if (!_was_waiting_for_key)
	{
	    // * Move Selection Up *
	    if (_up)
	    {
	        menu_index--;

	        if (menu_index < 0)
	        {
	            menu_index = array_length(menu_options) - 1;
	        }
	    }

	    // * Move Selection Down *
	    if (_down)
	    {
	        menu_index++;

	        if (menu_index >= array_length(menu_options))
	        {
	            menu_index = 0;
	        }
	    }
	}

// ** Mouse Navigation **

	var _mx = device_mouse_x_to_gui(0);
	var _my = device_mouse_y_to_gui(0);

	var _cx = display_get_gui_width() * 0.5;

	var _half_width = (menu_page == "keybinds") ? min(360, max(180, display_get_gui_width() * 0.42)) : min(180, max(90, display_get_gui_width() * 0.3));

	var _mouse_moved = (_mx != menu_last_mouse_x || _my != menu_last_mouse_y);

	var _mouse_option = -1;

	// * Check Menu Options *
	if (!_was_waiting_for_key)
	{
	    for (var i = 0; i < array_length(menu_options); i++)
	    {
	        var _y = menu_options_y + i * menu_spacing;

	        if (abs(_mx - _cx) <= _half_width && abs(_my - _y) <= menu_spacing * 0.45)
	        {
	            _mouse_option = i;
	            break;
	        }
	    }

	    // * Update Selection On Hover *
	    if (_mouse_moved && _mouse_option >= 0)
	    {
	        menu_index = _mouse_option;
	    }

	    // * Mouse Click *
	    if (mouse_check_button_pressed(mb_left) && _mouse_option >= 0)
	    {
	        menu_index = _mouse_option;
	        _confirm = true;
	    }
	}

	// * Save Mouse Position *
	menu_last_mouse_x = _mx;
	menu_last_mouse_y = _my;

// ** Mouse-Driven Parallax **

	// * Calculate Mouse Position *
	var _gui_width = display_get_gui_width();
	var _gui_height = display_get_gui_height();

	menu_bg_mouse_target_x = clamp((_mx / _gui_width - 0.5) * 2, -1, 1);
	menu_bg_mouse_target_y = clamp((_my / _gui_height - 0.5) * 2, -1, 1);

	// * Smooth Background Movement *
	menu_bg_mouse_x = lerp(menu_bg_mouse_x, menu_bg_mouse_target_x, menu_bg_mouse_smooth);
	menu_bg_mouse_y = lerp(menu_bg_mouse_y, menu_bg_mouse_target_y, menu_bg_mouse_smooth);

// ** Return To Previous Menu **

	if (_back && !_was_waiting_for_key)
	{
	    if (menu_page == "settings")
	    {
	        menu_page = "main";
	        menu_index = 1;
	    }

	    else if (menu_page == "keybinds")
	    {
	        menu_page = "settings";
	        menu_index = 2;
	    }

		else if (menu_page == "save files")
	    {
	        menu_page = "main";
	        menu_index = 0;
	    }
	
	    _confirm = false;
	}

// ** Selection Indicator **

	var _target_y = menu_options_y + menu_index * menu_spacing;

	menu_indicator_y = lerp(menu_indicator_y, _target_y, menu_indicator_speed);

// ** Block Confirmation During Intro **

	_confirm = _confirm && menu_intro_time >= menu_intro_duration;

// ** Confirm Selection **

	if (_confirm)
	{
	    switch (menu_page)
	    {
	        case "main":

	            switch (menu_index)
	            {
	                case 0:
					
						global.save_slot_labels = 
						[
							Save_Slot_Label(1),
							Save_Slot_Label(2),
							Save_Slot_Label(3)
						];
						
	                    menu_page = "save files";
						menu_index = 0;
	                    break;

	                case 1:

	                    menu_page = "settings";
	                    menu_index = 0;
	                    break;

	                case 2:

	                    game_end();
	                    break;
	            }

	            break;

	        case "settings":

	            switch (menu_index)
	            {
	                case 0:

	                    // * Toggle Fullscreen *
	                    global.fullscreen_enabled = !global.fullscreen_enabled;

	                    window_set_fullscreen(global.fullscreen_enabled);

	                    Scr_Save_Settings();

	                    break;

	                case 1:

	                    // * Toggle Particles *
	                    global.particles_enabled = !global.particles_enabled;

	                    Scr_Save_Settings();

	                    break;

	                case 2:

	                    // * Open Key Bindings *
	                    menu_page = "keybinds";
	                    menu_index = 0;

	                    break;

	                case 3:

	                    // * Return To Main Menu *
	                    menu_page = "main";
	                    menu_index = 1;

	                    break;
	            }

	            break;

	        case "keybinds":

	            if (menu_index < 7)
	            {
	                // * Start Key Capture *
	                menu_waiting_for_key = true;
	                menu_rebind_index = menu_index;

	                menu_key_message = "PRESS A KEY - ESC TO CANCEL";
	                menu_key_message_time = 0;
	            }

	            else
	            {
	                // * Return To Settings *
	                menu_page = "settings";
	                menu_index = 2;
	            }

	            break;
		
			case "save files":
				var _slot = menu_index + 1;
				
				if (file_exists(Save_File_Name(_slot)))
				{
					Load_Game(_slot);	
				}
				
				else 
				{
					Save_Start_New_Game(_slot);
				}
		}
	}

// ** Parallax Animation **

	// * Update Background Timer *
	menu_bg_time += delta_time / 1000000;