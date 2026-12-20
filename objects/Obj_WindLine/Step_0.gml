x -= wind_speed;
wind_phase += 8;

if (x < -wind_length)
{
	x = room_width + wind_length;	
}