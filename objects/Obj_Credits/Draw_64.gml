display_set_gui_size(global.gui_largura, global.gui_altura);

var _width = display_get_gui_width();

draw_set_font(global.font_main);

for (var i = 0; i < array_length(credits); i++)
{
	var _text = credits[i];
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	
	// Title
	if (_text == "CREDITS")
	{
		draw_set_colour(c_yellow);
		draw_text_transformed(_width / 2, pos_y + i * spacing, _text, 3, 3, 0);	
	}
	
	else
	{
		draw_set_colour(c_white);
		draw_text_transformed(_width / 2, pos_y + i * spacing, _text, 2, 2, 0);	
	}
}


draw_set_color(c_white);
draw_set_alpha(1);

draw_set_halign(fa_left);
draw_set_valign(fa_top);