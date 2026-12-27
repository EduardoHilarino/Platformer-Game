// ** Wind Settings **

	wind_speed_min = 1;
	wind_speed_max = 5;
	wind_phase = random(360);
	wind_distance = 0;

	wind_origin_x = x;
	wind_origin_y = y;

// ** Curl Settings **

	curl_enabled = false;
	curl_start = 0;
	curl_span = 0;
	curl_radius = 0;
	curl_direction = 1;

// ** Spawn Settings **

	spawn_margin = 80;
	needs_spawn = true;

// ** Trail Settings **

	trail_max = 40;
	trail_count = 0;
	trail_alpha = random_range(0.4, 0.8);

	trail_x = array_create(trail_max, x);
	trail_y = array_create(trail_max, y);