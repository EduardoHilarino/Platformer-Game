draw_set_colour(c_white);
draw_set_alpha(trail_alpha);

for (var i = 1; i < trail_count; i++)
{	
	
	var _x0 = round(trail_x[i - 1]);
	var _y0 = round(trail_y[i - 1]);
	var _x1 = round(trail_x[i]);
	var _y1 = round(trail_y[i]);
	
	var _steps = max(abs(_x1 - _x0), abs(_y1 - _y0), 1);
	
	for (var j = 0; j <= _steps; j++)
	{
		var _px = round(lerp(_x0, _x1, j / _steps));
		var _py = round(lerp(_y0, _y1, j / _steps));
	
		draw_rectangle(_px, _py, _px, _py, false);
	}	
}



draw_set_alpha(1);
draw_set_colour(c_white);