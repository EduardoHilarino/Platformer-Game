// ** Accumulate Physics Time **
	
	// Run The Simulation In End Step, After The Player Movement Step.
	rope_accumulator += clamp(delta_time / 1000000, 0, 1 / 30);
	
// ** Light Flicker **

	lantern_light_time += _dt;
	
	lantern_light_intensity = 0.30 + sin(lantern_light_time * 3.1) * 0.012 + sin(lantern_light_time * 6.3) * 0.006;	