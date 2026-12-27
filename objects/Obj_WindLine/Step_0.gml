// ** Time **

	var _dt = min(delta_time / 1000000, 0.05);

// ** Camera Bounds **

	var _cam_x = 0;
	var _cam_y = 0;
	var _cam_w = room_width;
	var _cam_h = room_height;

	if (view_enabled && view_camera[0] != -1)
	{
	    var _cam = view_camera[0];

	    _cam_x = camera_get_view_x(_cam);
	    _cam_y = camera_get_view_y(_cam);
	    _cam_w = camera_get_view_width(_cam);
	    _cam_h = camera_get_view_height(_cam);
	}

// ** Spawn and Respawn **

	var _restart = needs_spawn;

	if (trail_count > 0)
	{
	    if (trail_x[0] > _cam_x + _cam_w + spawn_margin)
	    {
	        _restart = true;
	    }
	}

	if (wind_origin_x + wind_distance < _cam_x - spawn_margin - 300)
	{
	    _restart = true;
	}

	if (_restart)
	{	
	    wind_origin_x = _cam_x - random_range(spawn_margin, spawn_margin + 80);

	    wind_origin_y = random_range(_cam_y, _cam_y + _cam_h);

	    wind_distance = 0;
	    wind_phase = random(360);
	    wind_speed = random_range(60, 80);

	    trail_count = 0;
		trail_alpha = random_range(0.4, 0.8)
	    needs_spawn = false;

	    // * Rare Curl *
	    curl_enabled = random(1) < 0.15;
	    curl_direction = choose(-1, 1);

	    curl_start = (_cam_x - wind_origin_x) + random_range(20, max(20, _cam_w - 20));

		curl_span = random_range(45, 65);
		curl_radius = curl_span * random_range(0.24, 0.27);
	}

// ** Wind Movement **

	wind_distance += wind_speed * _dt;

	var _base_x = wind_origin_x + wind_distance;

	// * Gentle Wind Curves *
	var _wave_a = dsin(wind_phase + wind_distance * 1.4) - dsin(wind_phase);
	var _wave_b = dsin(wind_phase * 1.7 + wind_distance * 3.1) - dsin(wind_phase * 1.7);

	var _base_y = wind_origin_y + _wave_a * 4 + _wave_b * 2;

	var _offset_x = 0;
	var _offset_y = 0;

// ** Natural Curl **

	if (curl_enabled)
	{
	    var _t = (wind_distance - curl_start) / curl_span;

	    if (_t > 0 && _t < 1)
	    {
	        // * Smooth Entry and Exit *
	        var _blend = sqr(dsin(_t * 180));

	        _offset_x = curl_radius * dsin(_t * 360) * _blend;

	        _offset_y = curl_direction * curl_radius * (1 - dcos(_t * 360)) * _blend * 0.55;
	    }
	}

	x = _base_x + _offset_x;
	y = _base_y + _offset_y;

// ** Store Trail **

	if (trail_count < trail_max)
	{
	    trail_x[trail_count] = x;
	    trail_y[trail_count] = y;
	    trail_count++;
	}
	
	else
	{
	    for (var i = 0; i < trail_max - 1; i++)
	    {
	        trail_x[i] = trail_x[i + 1];
	        trail_y[i] = trail_y[i + 1];
	    }

	    trail_x[trail_max - 1] = x;
	    trail_y[trail_max - 1] = y;
	}