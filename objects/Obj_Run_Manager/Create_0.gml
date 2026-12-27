
// ** Run Manager Settings **

	display_set_gui_size(320, 240);
			
	// * Settings Fallback *
	if (!variable_global_exists("particles_enabled"))
	{
		global.particles_enabled = true;
	}
	
	// * Timer *
		run_time = 0;
		run_active = true;
		run_finished = false;

	// * Death Counter *
		run_deaths = 0;

	// ** Victory Screen Settings **
		victory_screen = false;

	// ** Personal Records Settings **

	// * Record Variables *
		best_time = -1;
		best_deaths = -1;

	// * Load Records *
		ini_open("records.ini");
		
		current_room = room;
		
		best_time = ini_read_real(room_get_name(current_room) + "Records", "BestTime", -1);
		best_deaths = ini_read_real(room_get_name(current_room)  + "Records", "BestDeaths", -1);

		ini_close();

	// * Record Control *
		records_saved = false;

	// * New Records *
		new_best_time = false;
		new_best_deaths = false;

// ** Victory Screen Animations **  

	// * Victory Title Animation *
		victory_title_timer = 0;
		victory_title_started = false;
		victory_title_finished = false;
	
	// * Victory Timer Animation *
		victory_time_timer = 0;
		victory_time_duration = 3.5;
		
	// * Number Animation *
		victory_time_pulse = 0;
		victory_time_last_tick = -1;
		
	// * Victory Timer Digit Animation *
	
	// Individual Digit Stretch
		victory_time_previous_text = "00:00.00";
		victory_time_digit_pulse = array_create(8, 0)
		
	// Digit Stretch Speed
		victory_digit_recovery = 9;
		
	// * Victory Timer Particles *
	
	// Particle Settings
		victory_particle_count = 14;
		victory_particle_radius = 32;
		
	// Particles Arrays
		victory_particle_x = array_create(victory_particle_count, 0);
		victory_particle_y = array_create(victory_particle_count, 0);
		victory_particle_progress = array_create(victory_particle_count, 0);
		victory_particle_speed = array_create(victory_particle_count, 0);
		
	// Inicializate Particles
		for (var i = 0; i < victory_particle_count; i++)
		{
			var _angle = random(2 * pi);
			
			var _radius = sqrt(random(1)) * victory_particle_radius;
			
			victory_particle_x[i] = cos(_angle) * _radius;
			victory_particle_y[i] = sin(_angle) * _radius;
			
			victory_particle_progress[i] = random(1);
			victory_particle_speed[i] = random_range(0.6, 1.4);
		}
		
// ** Victory Death Counter Animation **

	// * Death Counter Settings *
		victory_death_count = 0;
		victory_death_finished = false;
		victory_death_started = false;

	// * Skull Animation *
		victory_skull_active = false;
		victory_skull_progress = 0;
		victory_skull_duration = 0.7;

	// * Skull Spawn Settings *
		victory_skull_radius = 32;
		victory_skull_x = 0;
		victory_skull_y = 0;

	// * Skull Rotation *
		victory_skull_angle = 0;
		victory_skull_rotation_speed = 0;

	// * Number Animation *
		victory_death_pulse = 0;

// ** Multiple Skull Particles **

	// * Active Skull List *
		victory_skulls = [];

	// * Spawn Timer *
		victory_skull_spawn_timer = 0;

	// * Spawned Skull Count *
		victory_skulls_spawned = 0;

	// * Animation Settings *
		victory_skull_spawn_interval = 0.5;
		victory_skull_travel_duration = 0.8;

	// * Safety Limit *
		victory_skull_max_active = 12;

		room_restart();
		
	