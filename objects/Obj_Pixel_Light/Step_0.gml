// ** Light Animation **

	// * Update Timer *
	light_time += delta_time / 1000000;

	// * Radius Flicker *
	light_radius = 32
	    + sin(light_time * 4.3) * 1.5;

	// * Intensity Flicker *
	light_intensity = 0.25 + sin(light_time * 9.0) * 0.035 + sin(light_time * 14.0) * 0.015;