// ** Load Game Settings **
function Scr_Save_Settings()
{	
	// * Open Settings File *
	ini_open("settings.ini");
	
	// * Graphics Settings *
	ini_write_real("Graphics", "Fullscreen", global.fullscreen_enabled ? 1 : 0);
	ini_write_real("Graphics", "Particles", global.particles_enabled ? 1 : 0);
	
	// * Player Controls *
	ini_write_real("Controls", "MoveLeft", global.key_left);
	ini_write_real("Controls", "MoveRight", global.key_right);
	ini_write_real("Controls", "MoveUp", global.key_up);
	ini_write_real("Controls", "MoveDown", global.key_down);
	
	ini_write_real("Controls", "Jump", global.key_jump);
	ini_write_real("Controls", "dash", global.key_dash);
	ini_write_real("Controls", "grab", global.key_grab);
	
	// * Close Settings File *
	ini_close();
}