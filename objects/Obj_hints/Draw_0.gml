draw_set_font(global.font_main);

if (image_index == 0)
{
	draw_text_transformed(x + 5 / (string_length(jump_key) / 2), y + 6, jump_key, 0.5, 0.5, 0);
}
else if (image_index == 1)
{
	draw_text_transformed(x + 5 / (string_length(grab_key) / 2), y + 6, grab_key, 0.5, 0.5, 0);
}

else if (image_index == 2)
{
	draw_text_transformed(x + 5 / (string_length(dash_key) / 2), y + 6, dash_key, 0.5, 0.5, 0);
}

draw_self();