// ** Speedrun HUD **

    // * Time Conversion *
    var _total_cs = floor(run_time * 100);
    var _minutes = _total_cs div 6000;
    var _seconds = (_total_cs div 100) mod 60;
    var _centiseconds = _total_cs mod 100;

    // * Format Time *
    var _time_text =
        string_pad(_minutes, 2) + ":" +
        string_pad(_seconds, 2) + "." +
        string_pad(_centiseconds, 2);

    // * HUD Position *
    var _hud_x = 2;
    var _hud_y = 2;

    // * HUD Spacing *
    var _icon_size = 6;
    var _icon_gap = 2;
    var _row_spacing = 8;

    // * Draw Settings *
    draw_set_font(global.font_main);

    draw_set_colour(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);

    // * Draw Timer Icon *
    draw_sprite_stretched(	Spr_Timer, 0, _hud_x, _hud_y, _icon_size, _icon_size);

    // * Draw Timer Text *
    draw_text_transformed(_hud_x + _icon_size + _icon_gap, _hud_y + _icon_size / 2, _time_text, 0.5, 0.5, 0);

    // * Draw Death Icon *
    draw_sprite_stretched(Spr_Death_Counter, 0, _hud_x, _hud_y + _row_spacing, _icon_size, _icon_size);

    // * Draw Death Counter *
    draw_text_transformed(_hud_x + _icon_size + _icon_gap, _hud_y + _row_spacing + _icon_size / 2, string(run_deaths), 0.5, 0.5, 0);

    // * Restore Draw Settings *
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_colour(c_white);
    draw_set_alpha(1);


// ** Best Time Formatting **

    // * Default Best Time *
    var _best_time_text = "--:--.--";

    // * Check Existing Record *
    if (best_time >= 0)
    {
        // * Time Conversion *
        var _best_cs = floor(best_time * 100);

        var _best_minutes = _best_cs div 6000;
        var _best_seconds = (_best_cs div 100) mod 60;
        var _best_centiseconds = _best_cs mod 100;

        // * Format Best Time *
        _best_time_text =
            string_pad(_best_minutes, 2) + ":" +
            string_pad(_best_seconds, 2) + "." +
            string_pad(_best_centiseconds, 2);
    }


// ** Victory Screen **

if (victory_screen)
{
    // * GUI Dimensions *
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    // * Screen Center *
    var _cx = _gui_w / 2;
    var _cy = _gui_h / 2;

    // * Background Overlay *
    draw_set_color(c_black);
    draw_set_alpha(0.6);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);

    // * Draw Settings *
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);


	// ** Victory Title Animation **

    if (!victory_title_finished)
    {
        // * Sprite Settings *
        var _title_spr = Spr_Level_won;

        // * Total Animation Frames *
        var _title_frames = max(1, sprite_get_number(_title_spr));

        // * Sprite Animation Speed *
        var _title_speed = sprite_get_speed(_title_spr);

        if (sprite_get_speed_type(_title_spr) == spritespeed_framespergameframe)
        {
            _title_speed *= game_get_speed(gamespeed_fps);
        }

        // * Calculate Animation Frame *
        var _title_frame = min(_title_frames - 1, floor(victory_title_timer * max(0.01, _title_speed)));

        // * Title Position *
        var _title_x = _cx;
        var _title_y = _gui_h * 0.25;

        // * Center Sprite Regardless of Origin *
        var _title_draw_x = _title_x + sprite_get_xoffset(_title_spr) - sprite_get_width(_title_spr) * 0.5;

        var _title_draw_y = _title_y + sprite_get_yoffset(_title_spr) - sprite_get_height(_title_spr) * 0.5;

        // * Draw Animated Title *
        draw_sprite(_title_spr, _title_frame, _title_draw_x, _title_draw_y);
    }


    // ** Final Statistics **

    if (victory_title_finished)
    {
		// ** Timer Animation **

	        // * Animation Progress *
	        var _progress = clamp(victory_time_timer / victory_time_duration, 0, 1);

	        // * Displayed Time *
	        var _display_time = run_time * _progress;

	        // * Time Conversion *
	        var _display_cs = floor(_display_time * 100);

	        var _display_minutes = _display_cs div 6000;
	        var _display_seconds = (_display_cs div 100) mod 60;
	        var _display_centiseconds = _display_cs mod 100;

	        // * Format Time *
	        var _display_text =
	            string_pad(_display_minutes, 2) + ":" +
	            string_pad(_display_seconds, 2) + "." +
	            string_pad(_display_centiseconds, 2);

	        // * Timer Position *
	        var _timer_x = _cx + 10;
	        var _timer_y = _cy - 10;


		// ** Timer Display **

	        // * Timer Settings *
	        var _victory_icon_size = 10;
	        var _victory_icon_gap = 4;

	        // * Draw Settings *
	        draw_set_font(global.font_main);
	        draw_set_color(c_white);
	        draw_set_alpha(1);
	        draw_set_halign(fa_center);
	        draw_set_valign(fa_middle);

	        // * Calculate Text Width *
	        var _victory_text_width = string_width(_display_text);

	        // * Calculate Total Width *
	        var _victory_total_width = _victory_icon_size + _victory_icon_gap + _victory_text_width;

	        // * Center Timer Group *
	        var _victory_group_x = _cx - _victory_total_width * 0.5;

	        // * Text Start Position *
	        var _victory_text_x = _victory_group_x + _victory_icon_size + _victory_icon_gap;

	        // * Timer Center *
	        var _victory_particle_cx =
	            _victory_text_x + _victory_text_width * 0.5;

	        var _victory_particle_cy = _timer_y;


        // ** Timer Particles **

        if (_progress < 1)
        {
            // * Particle Color *
            draw_set_color(make_colour_rgb(200, 180, 255));

            for (var i = 0; i < victory_particle_count; i++)
            {
                // * Particle Progress *
                var _phase = victory_particle_progress[i];

                // * Move Towards Center *
                var _px = _victory_particle_cx + victory_particle_x[i] * (1 - _phase);
                var _py = _victory_particle_cy + victory_particle_y[i] * (1 - _phase);

                // * Particle Transparency *
                draw_set_alpha(1 - _phase);

                // * Draw Particle *
                draw_rectangle(round(_px), round(_py), round(_px) + 1, round(_py) + 1, false);
            }

            // * Reset Draw Settings *
            draw_set_alpha(1);
            draw_set_color(c_white);
        }


        // ** Timer Icon **

	        // * Draw Timer Icon *
	        draw_sprite_stretched(Spr_Timer, 0, round(_victory_group_x), round(_timer_y - _victory_icon_size * 0.5), _victory_icon_size, _victory_icon_size);

        // ** Individual Digit Stretch **

	        // * Current Character Position *
	        var _char_x = _victory_text_x;

	        for (var i = 0; i < string_length(_display_text); i++)
	        {
	            // * Current Character *
	            var _char = string_char_at(_display_text, i + 1);

	            // * Character Width *
	            var _char_width = string_width(_char);

	            // * Individual Stretch *
	            var _pulse = victory_time_digit_pulse[i];

	            var _scale_x = 1 + _pulse * 0.14;
	            var _scale_y = 1 - _pulse * 0.14;

	            // * Character Center *
	            var _center_x = _char_x + _char_width * 0.5;

	            // * Draw Character *
	            draw_text_transformed(round(_center_x), round(_timer_y), _char, _scale_x, _scale_y, 0);

	            // * Next Character Position *
	            _char_x += _char_width;
	        }


        // ** Victory Death Counter Display **

	        if (victory_time_timer >= victory_time_duration)
	        {
	            // * Counter Position *
	            var _death_y = _cy + 10;

	            // * Death Icon Settings *
	            var _death_icon_size = 10;
	            var _death_icon_gap = 4;

	            // * Format Death Counter *
	            var _death_text = string_pad(victory_death_count, 3);

	            // * Draw Settings *
	            draw_set_font(global.font_main);
	            draw_set_color(c_white);
	            draw_set_alpha(1);
	            draw_set_halign(fa_center);
	            draw_set_valign(fa_middle);

	            // * Number Stretch *
	            var _death_scale_x = 1 + victory_death_pulse * 0.14;

	            var _death_scale_y = 1 - victory_death_pulse * 0.07;

	            // * Counter Dimensions *
	            var _death_text_width = string_width(_death_text);

	            // * Group Width *
	            var _death_total_width = _death_icon_size + _death_icon_gap + _death_text_width;

	            // * Group Position *
	            var _death_group_x = _cx - _death_total_width * 0.5;

	            // * Death Text Position *
	            var _death_text_x = _death_group_x + _death_icon_size + _death_icon_gap;

	            // * Counter Center *
	            var _death_x = _death_text_x + _death_text_width * 0.5;

	            // * Draw Death Icon *
	            draw_sprite_stretched(Spr_Death_Counter, 0, round(_death_group_x), round(_death_y - _death_icon_size * 0.5), _death_icon_size, _death_icon_size);

	            // * Draw Death Counter *
	            draw_text_transformed(round(_death_x), round(_death_y), _death_text, _death_scale_x, _death_scale_y, 0);

            // ** Animated Skull Particles **

	            for (var i = 0; i < array_length(victory_skulls); i++)
	            {
	                // * Current Skull *
	                var _skull = victory_skulls[i];

	                // * Animation Progress *
	                var _skull_progress = _skull.progress;

	                // * Smooth Movement *
	                var _skull_ease = _skull_progress * _skull_progress * (3 - 2 * _skull_progress);

	                // * Skull Position *
	                var _skull_x = _death_x + _skull.x * (1 - _skull_ease);

	                var _skull_y = _death_y + _skull.y * (1 - _skull_ease);

	                // * Skull Scale *
	                var _skull_size = 0.06;

	                // * Sprite Origin *
	                var _skull_spr = Spr_Death_Counter;

	                // * Sprite Center Offset *
	                var _offset_x = (sprite_get_xoffset(_skull_spr) - sprite_get_width(_skull_spr) * 0.5) * _skull_size;

	                var _offset_y = (sprite_get_yoffset(_skull_spr) - sprite_get_height(_skull_spr) * 0.5) * _skull_size;

	                // * Rotation *
	                var _angle = _skull.angle;

	                // * Draw Skull *
	                draw_sprite_ext(_skull_spr, 0, round(_skull_x + _offset_x), round(_skull_y + _offset_y), _skull_size, _skull_size, _angle, c_white, 1);
	            }

	            // * Restore Draw Settings *
	            draw_set_alpha(1);
	            draw_set_color(c_white);
	            draw_set_halign(fa_center);
	            draw_set_valign(fa_middle);
	        }


        // ** Personal Record Display **

	        // * Best Time *
	        draw_text(_cx, _cy + 30, "BEST TIME: " + _best_time_text);

	        // * Fewest Deaths *
	        var _best_deaths_text = "--";

	        if (best_deaths >= 0)
	        {
	            _best_deaths_text = string(best_deaths);
	        }

	        draw_text(_cx, _cy + 45, "FEWEST DEATHS: " + _best_deaths_text);

	        // * New Record Notification *
	        if (new_best_time || new_best_deaths)
	        {
	            draw_text(_cx, _cy + 65, "NEW PERSONAL RECORD!");
	        }
	    }

	    // * Restore Draw Settings *
	    draw_set_halign(fa_left);
	    draw_set_valign(fa_top);
	    draw_set_colour(c_white);
	    draw_set_alpha(1);
		
		if (victory_death_finished)
		{
			draw_text_transformed(100, _cy + 80, "Press Enter To Continue...", 1, 1, 0)
		}
}
