
function Scr_Text(_text)
{
	text[page_number] = _text
	page_number++;
}

function create_textbox(_text_id)
{
	if (!instance_exists(Obj_Text_Box))
	{
		with (instance_create_depth(0, 0, -9999, Obj_Text_Box))
		{
			Scr_Game_Text(_text_id)	// Temporary
		}
	}
}