// ** Speedrun Timer **
	
    if (run_active && !run_finished)
    {
        // * Delta Time In Seconds *
        var _run_dt = delta_time / 1000000;

        // * Update Timer *
        run_time += _run_dt;
    }


// ** Victory Title Animation **

    // * Start Title Animation *
    if (victory_screen && !victory_title_started)
    {
        victory_title_started = true;
        victory_title_finished = false;
        victory_title_timer = 0;
    }

    // * Update Title Animation *
    if (victory_screen && !victory_title_finished)
    {
        // Sprite Settings
        var _spr = Spr_Level_won;

        var _frames = max(1, sprite_get_number(_spr));

        // Sprite Animation Speed
        var _speed = sprite_get_speed(_spr);

        if (sprite_get_speed_type(_spr) == spritespeed_framespergameframe)
        {
            _speed *= game_get_speed(gamespeed_fps);
        }

        // Animation Duration
        var _duration = _frames / max(0.01, _speed);

        // Update Timer
        victory_title_timer += delta_time / 1000000;

        // Finish Animation
        if (victory_title_timer >= _duration)
        {
            victory_title_timer = _duration;
            victory_title_finished = true;
        }
    }

    // * Reset Animation *
    if (!victory_screen)
    {
        victory_title_started = false;
        victory_title_finished = false;
        victory_title_timer = 0;
    }


// ** Victory Timer Animation **

    // * Update Timer After Title *
    if (victory_screen && victory_title_finished)
    {
        // * Delta Time *
        var _timer_dt = delta_time / 1000000;

        // * Update Timer *
        victory_time_timer = min(victory_time_timer + _timer_dt, victory_time_duration);

        // * Animation Progress *
        var _progress = clamp(victory_time_timer / victory_time_duration, 0, 1);

        // * Current Displayed Time *
        var _display_cs = floor(run_time * 100 * _progress);

        // * Time Conversion *
        var _minutes = _display_cs div 6000;
        var _seconds = (_display_cs div 100) mod 60;
        var _centiseconds = _display_cs mod 100;

        // * Format Time *
        var _current_text =
            string_pad(_minutes, 2) + ":" +
            string_pad(_seconds, 2) + "." +
            string_pad(_centiseconds, 2);

        // * Update Individual Digit Stretch *
        if (array_length(victory_time_digit_pulse) != string_length(_current_text))
        {
            victory_time_digit_pulse = array_create(string_length(_current_text), 0);
        }

        for (var i = 0; i < string_length(_current_text); i++)
        {
            // Reduce Digit Stretch
            victory_time_digit_pulse[i] = max(0, victory_time_digit_pulse[i] - _timer_dt * victory_digit_recovery);

            // Check Digit Change
            var _new_char = string_char_at(_current_text, i + 1);
            var _old_char = string_char_at(victory_time_previous_text, i + 1);

            if (_new_char != _old_char)
            {
                victory_time_digit_pulse[i] = 1;
            }
        }

        // * Save Previous Time *
        victory_time_previous_text = _current_text;


        // ** Timer Particle Animation **

        if (_progress < 1)
        {
            for (var i = 0; i < victory_particle_count; i++)
            {
                // * Update Particle Progress *
                victory_particle_progress[i] +=
                    _timer_dt * victory_particle_speed[i];

                // * Respawm Particle *
                if (victory_particle_progress[i] >= 1)
                {
                    var _particle_angle = random(2 * pi);
                    var _particle_radius = sqrt(random(1)) * victory_particle_radius;

                    victory_particle_x[i] = cos(_particle_angle) * _particle_radius;

                    victory_particle_y[i] = sin(_particle_angle) * _particle_radius;

                    victory_particle_progress[i] = 0;
                    victory_particle_speed[i] = random_range(0.6, 1.4);
                }
            }
        }
    }

    // * Reset Timer Animation *
    if (!victory_screen)
    {
        victory_time_timer = 0;
        victory_time_pulse = 0;
        victory_time_last_tick = -1;

        victory_time_previous_text = "00:00.00";
        victory_time_digit_pulse = array_create(8, 0);
    }


// ** Victory Death Counter Animation **

    // * Start After Timer Animation *
    if (
        victory_screen
        && victory_title_finished
        && victory_time_timer >= victory_time_duration
        && !victory_death_finished
    )
    {
        // * Delta Time *
        var _death_dt = min(delta_time / 1000000, 0.1);

        // * Start Death Counter *
        if (!victory_death_started)
        {
            victory_death_started = true;
            victory_death_count = 0;

            victory_skulls = [];
            victory_skulls_spawned = 0;
            victory_skull_spawn_timer = 0;

            // * Adjust Speed Based on Total Deaths *
            victory_skull_spawn_interval = clamp(0.55 / sqrt(max(1, run_deaths)), 0.035, 0.55);

            victory_skull_travel_duration = clamp(1.0 / sqrt(max(1, run_deaths)), 0.12, 1.0);
        }

        // * Update Number Stretch *
        victory_death_pulse = max(0, victory_death_pulse - _death_dt * 7);


        // ** Spawn Skull Particles **

        // * Update Spawn Timer *
        victory_skull_spawn_timer = max(0, victory_skull_spawn_timer - _death_dt);

        // * Spawn One Skull Per Frame *
        if (victory_skulls_spawned < run_deaths && victory_skull_spawn_timer <= 0 && array_length(victory_skulls) < victory_skull_max_active)
        {
            // * Random Spawn Position *
            var _skull_spawn_angle = random(2 * pi);

            var _skull_spawn_radius = random_range(victory_skull_radius * 0.65, victory_skull_radius);

            // * Create Skull Data *
            var _new_skull =
			{
                x: cos(_skull_spawn_angle) * _skull_spawn_radius,
                y: sin(_skull_spawn_angle) * _skull_spawn_radius,
                progress: 0,
                duration: max(0.12, victory_skull_travel_duration * random_range(0.85, 1.15)),
                angle: random(360),
                rotation_speed: choose(-1, 1) * random_range(180, 720)
            };

            // * Add Skull *
            array_push(victory_skulls, _new_skull);

            // * Count Spawned Skull *
            victory_skulls_spawned++;

            // * Next Spawn *
            victory_skull_spawn_timer =
                victory_skull_spawn_interval;
        }


        // ** Update Skull Particles **

        for (var i = array_length(victory_skulls) - 1; i >= 0; i--)
        {
            // * Current Skull *
            var _skull = victory_skulls[i];

            // * Update Movement *
            _skull.progress = min(1, _skull.progress + _death_dt / _skull.duration);

            // * Update Rotation *
            _skull.angle += _skull.rotation_speed * _death_dt;

            // * Check Skull Arrival *
            if (_skull.progress >= 1)
            {
                // * Increase Death Counter *
                victory_death_count++;

                // * Trigger Number Stretch *
                victory_death_pulse = 1;

                // * Remove Arrived Skull *
                array_delete(victory_skulls, i, 1);
            }
			
            else
            {
                // * Save Updated Skull *
                victory_skulls[i] = _skull;
            }
        }

        // * Finish Death Counter *
        if (victory_skulls_spawned >= run_deaths && array_length(victory_skulls) == 0)
        {
            victory_death_count = run_deaths;
            victory_death_finished = true;
        }
    }

    // * Reset Death Counter Animation *
    if (!victory_screen)
    {
        victory_death_count = 0;
        victory_death_finished = false;
        victory_death_started = false;

        victory_skull_active = false;
        victory_skull_progress = 0;

        victory_skulls = [];
        victory_skulls_spawned = 0;
        victory_skull_spawn_timer = 0;

        victory_death_pulse = 0;
    }
	
	// * Let Player Go To Next Level *
	continua = keyboard_check_pressed(vk_enter);

	if (victory_death_finished && continua)
	{	
		room_persistent = false;
		room_goto_next();
	}
