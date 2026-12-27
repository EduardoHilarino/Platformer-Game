if (touched_crystal && crystal_available && crystal_timer <= 0)
{
	collected_crystal = true;
	touched_crystal = false;
	
	sprite_index = Spr_Crystal_Collected;
	image_speed = 1;
	image_index = 0;
	
	crystal_available = false;	
	crystal_timer = crystal_cooldown;
}

if (crystal_timer > 0)
{
	crystal_timer = max(0, crystal_timer - delta_time / 1000000);
}

if (!crystal_available && crystal_timer <= 0 && !crystal_returning)
{
	image_index = image_number - 1;
	image_speed = -1;
	crystal_returning = true;
}	