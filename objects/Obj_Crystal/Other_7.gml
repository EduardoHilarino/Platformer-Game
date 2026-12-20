if (crystal_returning)
{
	sprite_index = Spr_Crystal;
	image_speed = 1;
	image_index = 0;
	
	touched_crystal = false;
	crystal_available = true;
	crystal_returning = false;
}

else if (sprite_index != Spr_Crystal)
{
	image_index = image_number - 1;
	image_speed = 0;
}
