	
// ** Inicialize Game Settings **
Scr_Load_Settings();
global.gui_largura = display_get_gui_width();
global.gui_altura = display_get_gui_height();

// ** Main Menu Settings **

// * Menu Options *
main_menu_options = 
[
	"Start Game",
	"Settings",
	"Quit Game"
];

menu_page = "main";
menu_options = main_menu_options;

// * Menu Seletion *
menu_index = 0;

// * Key Binding Settings *
menu_waiting_for_key = false;
menu_rebind_index = -1;

// * Key Binding Messages *
menu_key_message = ""
menu_key_message_time = 0;

// * Menu Appearance *
menu_spacing = 150;
menu_title_y = 65;
menu_options_y = 400;

// * Menu Colors *
menu_color = c_white;
menu_selected_color = make_colour_rgb(180, 150, 255);

// ** Font Settings **
title_scale = 9;
option_scale = 5;

// ** Menu Animation Settings **

// * Selection Indicator *
menu_indicator_y = menu_options_y;
menu_indicator_speed = 0.25;

// * Mouse Tracking *
menu_last_mouse_x = device_mouse_x_to_gui(0);
menu_last_mouse_y = device_mouse_y_to_gui(0);

// * Menu Animation *
menu_anim = 0;


// ** Parallax Background Layers ** 

// * Animation Timer *
menu_bg_time = 0;

// * Background Layers *
menu_bg_layers = [
	Spr_Menu_background_1,
	Spr_Menu_background_2,
	Spr_Menu_background_3
]

// * Mouse Movement Strength *
menu_bg_mouse_strength = [
	6, 12, 20 ];
	
// * Mouse Moviment *
menu_bg_mouse_x = 0;
menu_bg_mouse_y = 0;
menu_bg_mouse_target_x = 0;
menu_bg_mouse_target_y = 0;
menu_bg_mouse_smooth = 0.08;
	
// ** Menu Intro Animation **

// * Intro Settings *
menu_intro_time = 0;
menu_intro_duration = 3;


	

