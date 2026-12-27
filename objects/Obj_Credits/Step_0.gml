pos_y -= spd;

// Verify if the Credit Went Past the Screen
if (pos_y + array_length(credits) * spacing < 0)
{	
	display_set_gui_size(global.gui_largura, global.gui_altura);
	room_goto(Rm_Main_Menu);
}