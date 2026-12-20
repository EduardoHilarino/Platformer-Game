// * Saves Previous Position *
previous_x = x;
previous_y = y;	

// * Set Movement Positions *
var _left_end = start_x;
var _right_end = start_x + travel_x;
var _next_x = x + move_direction * move_speed / 60;

// * Change Direction if It Reaches the Right End *
if (_next_x >= _right_end)
{
	_next_x = _right_end;
	move_direction = -1;
}

// * Change Direction if It Reaches the Left End *
else if (_next_x <= _left_end)
{
	_next_x = _left_end;
	move_direction = 1;
}

// * Moves Platform *
x = _next_x;

platform_dx = x - previous_x;
platform_dy = y - previous_y;