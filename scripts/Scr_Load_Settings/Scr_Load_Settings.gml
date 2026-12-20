// ** Load Game Settings **
function Scr_Load_Settings()
{	
	// * Open Settings File *
	ini_open("settings.ini");
	
	// * Graphics Settings *
	global.fullscreen_enabled = ini_read_real("Graphics","Fullscreen", 0) == 1;
	global.particles_enabled = ini_read_real("Graphics","Particles", 1) == 1;
	
	// * Player Controls *
	global.key_left = ini_read_real("Controls","MoveLeft", ord("A"));
	global.key_right = ini_read_real("Controls","MoveRight", ord("D"));
	global.key_up = ini_read_real("Controls","MoveUp", ord("W"));
	global.key_down = ini_read_real("Controls","MoveDown", ord("S"));
	
	global.key_jump = ini_read_real("Controls","Jump", vk_space);
	global.key_dash = ini_read_real("Controls","dash", vk_shift);
	global.key_grab = ini_read_real("Controls","grab", ord("C"));
	
	// * Close Settings File *
	ini_close();
	
	// * Apply Fullscreen *
	window_set_fullscreen(global.fullscreen_enabled);
}