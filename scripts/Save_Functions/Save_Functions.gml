// Room Saving
function Save_File_Name(_slot)
{
	return "savedata_" + string(_slot) + ".sav";
}

function Save_Read_Slot(_slot)
{
	var _filename = Save_File_Name(_slot);
	
	if (!file_exists(_filename))
	{
		return undefined;	
	}
	
	var _buffer = buffer_load(_filename);
	var _json = buffer_read(_buffer, buffer_string);
	buffer_delete(_buffer);
	
	var _data = json_parse(_json);
	
	if (!is_array(_data) || array_length(_data) < 2)
	{
		return undefined;
	}
	
	return _data;
}

function Save_Slot_Label(_slot)
{
	var _data = Save_Read_Slot(_slot);
	
	if (is_undefined(_data))
	{
		return "Save File " + string(_slot) + " - Empty";	
	}
	
	var _stats = _data[0];
	var _rm = _stats.save_rm;
	
	if (_rm == "Rm_Tutorial")
	{
		_rm = "Tutorial"	
	}
	
	else if (_rm == "Rm_Level_2")
	{
		_rm = "Level 1"	
	}
	
	else if (_rm == "Rm_Level_3")
	{
		_rm = "Level 2"	
	}
	
	else 
	{
		_rm = undefined;	
	}
	
	return "Save file " + string(_slot) + " - Deaths: " + string(_stats.deaths) + " - Level: " + string(_rm) + " - Cartridges: " + string(_stats.items) + " / " + "8";
}	

function Save_Game(_slot)
{ 
	if (_slot < 1 || _slot > 3)
	{
		return false;	
	}
	
	global.StatData.deaths = global.deaths;
	global.StatData.items = global.items;
	global.StatData.collect = global.collected_items;
	
	var _saveArray = [global.StatData, global.LevelData]; 
	
	var _json = json_stringify(_saveArray);
	var _filename = Save_File_Name(_slot);
	var _buffer = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _json);
	buffer_save(_buffer, _filename);
	buffer_delete(_buffer);
	
	return true;
}

function Save_Set_Checkpoint(_x, _y)
{
	// Set and Save stat related stuff
	global.StatData.save_rm = room_get_name(room);
	
	Save_Game(global.current_save_slot);
}

function Save_Start_New_Game(_slot)
{
	global.current_save_slot = _slot;
	global.deaths = 0;
	global.items = 0;
	global.collected_items = [];
	global.load_pending = false;
	
	global.StatData =
	{
	    save_rm: "Rm_Tutorial",
	    deaths: 0,
	    items: 0,
	    collect: []
	};
	
	global.LevelData = 
	{
		tutorial : 0, 
		level_2 : 0,
	}
	
	room_goto(Rm_Tutorial);
}

function Load_Game(_slot)
{
	// Loading our Saved Data
	var _data = Save_Read_Slot(_slot);
	
	if (is_undefined(_data))
	{
		return false;	
	}
	
	global.current_save_slot = _slot;
	global.StatData = _data[0];
	global.LevelData = _data[1];
	global.deaths = global.StatData.deaths;
	global.items = global.StatData.items;

	if (is_array(global.StatData.collect))
	{
	    global.collected_items = global.StatData.collect;
	}
	
	else
	{
	    global.collected_items = [];
	}
	
	
	var _loadroom = asset_get_index(global.StatData.save_rm);
	
	if (_loadroom == -1)
	{
		return false;	
	}
	
	global.load_pending = true;
	room_goto(_loadroom);  
	
	return true;
}



