 // ** Main Menu Drawing **
		
	// * GUI Dimensions *
	var _gui_w = display_get_gui_width();
	var _gui_h = display_get_gui_height();

	var _cx = _gui_w * 0.5;
	
	// * Menu Title *
	var _menu_title = "";
	var _option_scale = option_scale;
	
	if (menu_page == "settings")
	{
		_menu_title = "SETTINGS";
		_option_scale = 4;
	}
	 
	if (menu_page == "keybinds")
	{
		_menu_title = "KEYBINDS";
		_option_scale = 3.5;
	}
	
	if (menu_page == "save files")
	{
		_menu_title = "SAVE FILES";
		_option_scale = 3.5;
	}
	
// ** Animated Menu Title **

	// * Title Position *
	var _title_y = round(menu_title_y + sin(menu_anim) * 2);
	var _x = display_get_gui_width() / 2;
	var _main_title_y = round(menu_title_y + sin(menu_anim) * 2 + 140);
	 
	// * Text Alignment *
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	
	// * Title Shadow *
	draw_set_colour(make_colour_rgb(88, 60, 135));
	
	draw_text_transformed(_cx + 2, _title_y + 2, _menu_title, title_scale, title_scale, 0);
	
	// * Main Title *
	draw_set_color(c_white);
	
	if (menu_page == "main")
	{	
		draw_sprite_ext(Spr_logo, 0, _x + 4, _main_title_y + 4, 6, 6, 0, make_colour_rgb(88, 60, 135), 1);
		draw_sprite_ext(Spr_logo, 0, _x, _main_title_y, 6, 6, 0, c_white, 1);
	}
	
	draw_text_transformed(_cx, _title_y, _menu_title, title_scale, title_scale, 0);

// ** Menu Selection Visuals **

	// * Panel Dimensions *
	var _panel_half = (menu_page == "keybinds") ? min(360, max(180, _gui_w * 0.42)) : min(180, max(90, _gui_w * 0.3));
	
	var _panel_x1 = round(_cx - _panel_half);
	var _panel_x2 = round(_cx + _panel_half);
	
	var _panel_y1 = round(menu_indicator_y - menu_spacing * 0.45);
	var _panel_y2 = round(menu_indicator_y + menu_spacing * 0.45);
	
	var _sel_option_scale = round(_option_scale / 0.80);
	
	// * Panel Shadow *
	draw_set_color(c_black);
	draw_set_alpha(0.45);
	
	draw_rectangle(_panel_x1, _panel_y1, _panel_x2, _panel_y2, false);
	
	// * Panel Outline *
	draw_set_color(make_colour_rgb(175, 145, 255));
	
	draw_rectangle(_panel_x1, _panel_y1, _panel_x2, _panel_y2, true);
	
	// * Reset Draw Settings *
	draw_set_alpha(1);
	draw_set_color(c_white);
	
	
// * Draw Menu Options *
for (var i = 0; i < array_length(menu_options); i ++)
{
	var _y = menu_options_y + i * menu_spacing;
	
	if (i == menu_index)
	{
		draw_set_color(menu_selected_color);
		draw_text_transformed(_cx, _y, "> " + menu_options[i] + " <",  _sel_option_scale, _sel_option_scale, 0);
	}
	
	else
	{
		draw_set_color(menu_color);
		draw_text_transformed(_cx, _y, menu_options[i], _option_scale, _option_scale, 0);
	}
}

// * Reset Draw Settings *
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// ** Animated Controls Hint **

	// * Hint Position *
	var _hint_x = _gui_w * 0.5;
	var _hint_y = _gui_h - 18;

	// * Hint Text *
	var _hint_text = "W/S - ENTER - MOUSE";

	if (menu_page == "settings")
	{
	    _hint_text = "W/S - ENTER - ESC - MOUSE";
	}

	if (menu_page == "keybinds")
	{
	    _hint_text = "W/S - ENTER - ESC - MOUSE";
	}
	
	if (menu_page == "save files")
	{
	    _hint_text = "W/S - ENTER - ESC - MOUSE";
	}

	if (menu_waiting_for_key)
	{
	    _hint_text = "PRESS A KEY - ESC TO CANCEL";
	}

	// * Pulsing Animation *
	var _hint_alpha = 0.65 + sin(menu_bg_time * 2.5) * 0.25;

	// * Text Settings *
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	// * Hint Shadow *
	draw_set_alpha(_hint_alpha * 0.5);
	draw_set_color(c_black);

	draw_text_transformed(_hint_x + 1, _hint_y + 1, _hint_text, 1, 1, 0);

	// * Hint Text *
	draw_set_alpha(_hint_alpha);
	draw_set_color(make_colour_rgb(200, 185, 255));

	draw_text_transformed(_hint_x, _hint_y, _hint_text, 1, 1, 0);

	// * Key Binding Message *
	if (menu_key_message_time > 0 && menu_key_message != "")
	{
	    draw_set_alpha(1);
	    draw_set_color(make_colour_rgb(255, 210, 120));

	    draw_text_transformed(_hint_x, _gui_h - 48, menu_key_message, 1.5, 1.5, 0);
	}

	// * Reset Draw Settings *
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);

// ** Menu Intro Animation **

	// * Intro Progress *
	var _intro_progress = clamp(menu_intro_time / menu_intro_duration, 0, 1);
	
	// * Smoothness Easing *
	var _intro_ease = _intro_progress *	(3 - 2 * _intro_progress);
	
	// * Intro Fade *
	var _intro_alpha = 1 - _intro_ease;
	
	// * Draw Fade Overlay *
	if (_intro_alpha > 0)
	{
		draw_set_alpha(_intro_alpha)
		draw_set_colour(c_black);
		
		draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
	}
	
	// * Reset Draw Settings *
	draw_set_alpha(1);
	draw_set_color(c_white);