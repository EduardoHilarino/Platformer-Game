// ** Pixel Chain **

	var _old_color = draw_get_color();
	var _old_alpha = draw_get_alpha();	
	
	draw_set_alpha(1);
	draw_set_color(c_dkgray);

	for (var i = 1; i <= array_length(rope_nodes); i++)
	{
	    var _a = rope_nodes[i - 1]
	    var _b = rope_nodes[i]
		
	}

	// * Small Chain Highlights *
	draw_set_colour(c_gray);
	
	for (var _i = 1; _i < array_length(rope_nodes) - 1; _i += 2)
	{
		draw_point(round(rope_nodes[_i].x), round(rope_nodes[_i].y));
	}
		
// ** CleanEdge Lantern **

	cleanedge_draw(Spr_Lantern, 0, x, y, rope_angle, ce_uv, ce_texel, ce_size);
	draw_set_colour(_old_color);
	draw_set_alpha(_old_alpha);