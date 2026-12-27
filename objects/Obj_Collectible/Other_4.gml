var _already_collected = false;

for (var i = 0; i < array_length(global.collected_items); i++)
{
	if (global.collected_items[i] == item_id)
	{
		_already_collected = true;
		break;
	}
}

if (_already_collected)
{
	image_alpha = 0.3;	
}