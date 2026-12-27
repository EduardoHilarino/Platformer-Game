// ** Reusable CleanEdge Sprite Drawing **
function cleanedge_draw(_sprite, _frame, _x, _y, _angle, _uv_handle, _texel_handle, _size_handle)
{
	var _texture = sprite_get_texture(_sprite, _frame);
	var _uv = sprite_get_uvs(_sprite, _frame);
	var _tw = texture_get_texel_width(_texture);
	var _th = texture_get_texel_height(_texture);
	var _w = round((_uv[2] - _uv[0]) / _tw);
	var _h = round((_uv[3] - _uv[1]) / _th);
	
	if (_w <= 0 || _h <= 0) return;
	
	var _filter = gpu_get_texfilter();
	gpu_set_texfilter(false);
	
	shader_set(Shd_CleanEdge);
	
	shader_set_uniform_f(_uv_handle, _uv[0], _uv[1], _uv[2], _uv[3]);
	shader_set_uniform_f(_texel_handle, _tw, _th);
	shader_set_uniform_f(_size_handle, _w, _h);
	
	draw_sprite_ext(_sprite, _frame, round(_x), round(_y), 1, 1, _angle, c_white, 1);
	
	shader_reset();
	
	gpu_set_texfilter(_filter);
}