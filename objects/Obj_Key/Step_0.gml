	var _dx = x_to - x;
	var _dy = y_to - y;

	x += _dx / 15;
	y += _dy / 15;
	
	if (following)
	{
		x_to = round(Obj_Player.x);
		y_to = round(Obj_Player.y);
		
		if (Obj_Player.state == PlayerState.DEATH)
		{
			x_to = ix_to;
			y_to = iy_to;
			following = false;
		}	
	}
