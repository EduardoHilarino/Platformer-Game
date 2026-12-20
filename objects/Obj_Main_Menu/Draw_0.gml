// ** Main Menu Background Drawing **

// * Camera Dimensions *
var _cam = view_camera[0];
var _view_x = 0;
var _view_y = 0;
var _view_w = room_width;
var _view_h = room_height;

// * Get Active	Camera *
if (view_enabled && view_camera[0] != -1)
{
	_view_x = camera_get_view_x(_cam);
	_view_y = camera_get_view_y(_cam);
	_view_w = camera_get_view_width(_cam);
	_view_h = camera_get_view_height(_cam);
}

// * Pixel Art Scale *
var _scale = max(1,	floor(_view_h / 240));

// * Reset Draw Settings *
draw_set_colour(c_white);
draw_set_alpha(1);

// ** Sky Background **

// * Draw Sky *
draw_sprite_stretched(Spr_Menu_background, 0, _view_x, _view_y, _view_w, _view_h);

// ** Montain Layers **

// * Draw Each Layer *
for (var i = 0;	i < array_length(menu_bg_layers); i++)
{
	// Get Layer Sprite  	
	var _spr = menu_bg_layers[i];
	
	// Sprite Dimensions
	var _tile_width = sprite_get_width(_spr) * _scale;
	var _tile_height = sprite_get_height(_spr) * _scale;	
	
	// Mouse Movement
	var _mouse_offset_x = -menu_bg_mouse_x * menu_bg_mouse_strength[i] * _scale;
	var _mouse_offset_y = -menu_bg_mouse_y * menu_bg_mouse_strength[i] * _scale * 0.5;

	// Layer Position
	var _y = _view_y + _view_h - _tile_height + _mouse_offset_y;
	
	// Draw Repeating Sprites
	for (var _x = _view_x + _mouse_offset_x - _tile_width; _x < _view_x + _view_w + _tile_width; _x += _tile_width)
	{
	    draw_sprite_ext(_spr, 0, round(_x), round(_y), _scale, _scale, 0, c_white, 1);
	}
}

// * Reset Draw Settings *
draw_set_colour(c_white);
draw_set_alpha(1)	