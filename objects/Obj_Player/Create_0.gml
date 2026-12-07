// ** 1. Default Key Bindings **

	if (!variable_global_exists("key_left")) global.key_left = ord("A");
	if (!variable_global_exists("key_right")) global.key_right = ord("D");
	if (!variable_global_exists("key_up")) global.key_up = ord("W");
	if (!variable_global_exists("key_down")) global.key_down = ord("S");

	if (!variable_global_exists("key_jump")) global.key_jump = vk_space;
	if (!variable_global_exists("key_dash")) global.key_dash = vk_shift;
	if (!variable_global_exists("key_grab")) global.key_grab = ord("C");

// ** 2. Player Core Initialization **

    // * Fixed Physics Frame Rate *
		game_set_speed(60, gamespeed_fps);

    // * Preserve The Visual Sprite Origin *
    // The Core Physics Position Uses The Center Of The Feet
	    core_origin_offset_x = ((bbox_left + bbox_right + 1) * 0.5) - x;
	    core_origin_offset_y = (bbox_bottom + 1) - y;

    // * Initialize The Core Physics Controller *
		var _solid_layer = layer_get_id("Solid");
		
		if (_solid_layer == -1)
		{
			show_error("Tile Layer 'Solid' was not found!", true);
		}
		
		var _solid_tilemap = layer_tilemap_get_id(_solid_layer)
		
		if (_solid_tilemap == -1)
		{
			show_error("Layer 'Solid' must be a Tile Layer!", true);
		}
		
		core_world = {solids: [], platforms: [], solid_tilemap: _solid_tilemap};
	
	// * One Way Platform Inicialization *
		core_player = player_create(x + core_origin_offset_x, y + core_origin_offset_y);
		
	// * Squash And Stretch Inicialization*
	
	// Current Visual Scale
		squash_x = 1;
		squash_y = 1;
		
	// Previous Ground State
		squash_was_grounded = core_player.grounded;
	
	// Animation Smoothness
		squash_speed = 0.20;
		
	// Squash And Stretch Intensity
		squash_intensity = 2;
		
	// * Squash Event Initialization *
		squash_jump_next = false;
		squash_was_dashing = false;
		
// ** 3. Player Visual Initialization **

    // * Initialize Animation State *
	    state = PlayerState.IDLE;
	    Scr_Player_Animation(state);

	// * Initialize Turn Animation *
		core_turning = false;
	
	// * Turn Animation Facing *
		core_turn_facing = 1;

	// * Remember Previous Movement Input *
		core_last_move_input = 0;

    // * Initialize Dash Effects *
	    core_last_event = core_player.last_event;
	    core_dash_trail_counter = 0;
	
	// * Dash Trail Position *
		core_dash_trail_last_x = x;
		core_dash_trail_last_y = y;
	
	// * Dust Effects Inicialization *
		
	// Running Dust Timer
		dust_run_timer = 0;
	// Jumping Dust
		dust_last_jump_id = core_player.jump_fx_id
		
	// Wall Slide Dust Inicialization
		dust_slide_timer = 0;
	
// ** 4. Independent Game Systems **

	
	// * Checkpoint *
		respawn_x = x;
		respawn_y = y;
		
		if (global.load_pending)
		{
			x = global.StatData.save_x;
			y = global.StatData.save_y
			
			respawn_x = global.StatData.save_x;
			respawn_y = global.StatData.save_y
			
			global.load_pending = false;
		}
		
		else
		{
			if (global.StatData.save_x == 0 && global.StatData.save_y == 0)
			{
				respawn_x = x;
				respawn_y = y;
				
				global.StatData.save_x = x;
		        global.StatData.save_y = y;
		        global.StatData.save_rm = room_get_name(room);
			}
		}
		
		Save_Game(global.current_save_slot);

	// * Collision Mask *
		mask_index = Spr_Player_Idle_old;

	// * Camera *
		if (!instance_exists(obj_player_pixel))
		{
		    instance_create_layer(x, y, "Camera", obj_player_pixel);
		}

	// * Win *
		win = false;
	
	// ** Death System **
		is_dead = false;
		
	// * Death Transition Settings *
		death_transition = false;
		death_flash_active = false;		
		
	// ** Movement Debug **

    // * Debug Configuration *
	    debug_movement = false;
	    debug_frame = 0;
	    debug_last_x = x;
		
	// ** Dash Particle Settings **
		dash_gravity = 0;
		dash_variant = irandom(3);

