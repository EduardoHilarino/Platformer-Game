// ** Lantern Rope Settings **

	// * Place the Object At the Ceiling Anchor *
	anchor_x = x;
	anchor_y = y;
	
	rope_cfg = {
		length: 48,
		segments: 8,
		gravity_str: 240,	 // Pixels / second squared
		damping: 1.2,		 // Velocity decay per second
		wind: 2,			 // Horizontal Acceleration
		stretch: 48,		 // Maximum extra length per link
		stiffness: 0.9,		 // Constraint correction per iteration
		iterations: 6,
		body_inv_mass: 0.35, // Lower value make the lantern heavier
		body_radius: 6,	
		node_radius: 0.5,	
		friction: 0.12,	
		impact: 0.9,	
		max_speed: 220
	};
	
	rope_cfg.segment_length = rope_cfg.length / rope_cfg.segments;
	
	// * Create Nodes *
	rope_nodes = [];
	
	for (var _i = 0; _i <= rope_cfg.segments; i++)
	{
		var _ny = archor_y + _i * rope_cfg.segment_length;
		array_push(rope_nodes, { x: anchor_x, y: _ny, old_x: anchor_x, old_y: _ny });
	}

	// * Fixed Time Step *
	rope_dt = 1 / 120;
	rope_accumulator = 0;
	rope_previous_player = undefined;
	rope_angle = 0;
	
	// * Solid Tilemap *
	var _layer = layer_get_id("Solid");
	rope_solid_map = (_layer == -1) ? -1 : layer_tilemap_get_id(_layer);

	// * Lighting *
	lantern_light_radius = 28;
	lantern_light_intensity = 0.3;
	
	lantern_light_r = 1.00;
	lantern_light_g = 0.86;
	lantern_light_b = 0.55;
	
	lantern_light_time = random(6.283185);
	
	// * Clean Edges Uniforms *
	ce_uv = shader_get_uniform(Shd_CleanEdge, "u_uv_rect");
	ce_texel = shader_get_uniform(Shd_CleanEdge, "u_texel");
	ce_size = shader_get_uniform(Shd_CleanEdge, "u__size");
	
	x = anchor_x;
	y = anchor_y + rope_cfg.length;
	
