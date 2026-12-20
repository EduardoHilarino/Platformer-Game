other.win = true;

sprite_index = Spr_goal_win
other.state = PlayerState.WIN;

with (Obj_Run_Manager)
{
	run_active = false;
	run_finished = true;
	victory_screen = true;
	
	// * Save Personal Records *
	Scr_Save_Records();

}