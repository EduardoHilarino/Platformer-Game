	// * Accept Key *
	accept_key = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

	
	// * Give the Text Box a Position *
	textbox_x = camera_get_view_x(view_camera[0]);
	textbox_y = camera_get_view_y(view_camera[0]) + 120;
	
// ** Setup **
	if (setup == false)
	{
		setup = true;
		
		// * Draw Font *
		draw_set_font(global.font_main); 
		draw_set_valign(fa_center);
		draw_set_valign(fa_top);

		// * Loop Through Pages *
		page_number = array_length(text);
		
		for (var p = 0; p < page_number; p++)
		{
			
			// Check how many characters the current page's text has and save it to the array
			text_length[p] = string_length(text[p]);
			
			// Gets the X Position to the Text Box
				// Without a Character (Centers the Text Box)
				text_x_offset[p] = 44;
		}
	}
	
// ** Writes the Text **
	
	if (draw_char < text_length[page])
	{
		draw_char += text_speed;
		draw_char = clamp(draw_char, 0, text_length[page]);
	}
	
// ** Turn the Pages **
	if (accept_key)
	{
		// * If Wrote Everything *
		if (draw_char == text_length[page])
		{	
			if (page < page_number - 1)
			{
				page++;
				draw_char = 0;
			}
		
			// Destroy Text Box
			else
			{
				instance_destroy();			
			}	
		}
		
		// * If It Not Wrote Everything *
		else if (draw_char != text_length[page] && draw_char > 1)
		{
			draw_char = text_length[page];
		}
	}	
	
// ** Draw Text Box **

	text_img += text_img_speed;
	text_spr_w = sprite_get_width(textbox_spr);
	text_spr_h = sprite_get_height(textbox_spr);
	
	// * Draw Text Box Background *
	draw_sprite_ext(textbox_spr, text_img, textbox_x + text_x_offset[page], textbox_y, textbox_width / text_spr_w, textbox_height / text_spr_h, 0, c_white, 1);
	
	// * Draw Text *
	var _draw_text = string_copy(text[page], 1, draw_char);
	draw_text_ext_transformed_colour(textbox_x + text_x_offset[page] + border, textbox_y + border, _draw_text, line_sep, line_width, 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);
	