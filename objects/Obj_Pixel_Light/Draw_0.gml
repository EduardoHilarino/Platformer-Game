// *** Pixel Light Rendering ***

// ** Camera Settings **

	var _view_x = 0;
	var _view_y = 0;

	var _view_w = room_width;
	var _view_h = room_height;

	// * Get Active Camera *
	if (view_enabled && view_camera[0] != -1)
	{
	    var _cam = view_camera[0];

	    _view_x = camera_get_view_x(_cam);
	    _view_y = camera_get_view_y(_cam);

	    _view_w = camera_get_view_width(_cam);
	    _view_h = camera_get_view_height(_cam);
	}

// ** Surface Settings **

	// * Application Surface Dimensions *
	var _surface_w = surface_get_width(application_surface);
	var _surface_h = surface_get_height(application_surface);

	if (_surface_w <= 0 || _surface_h <= 0)
	{
	    exit;
	}

	// * Recreate Surface When Needed *
	if (!surface_exists(light_mask_surface) || light_mask_width != _surface_w || light_mask_height != _surface_h)
	{
	    if (surface_exists(light_mask_surface))
	    {
	        surface_free(light_mask_surface);
	    }

	    light_mask_surface = surface_create(_surface_w, _surface_h);

	    light_mask_width = _surface_w;
	    light_mask_height = _surface_h;
	}

	if (!surface_exists(light_mask_surface))
	{
	    exit;
	}

// ** Build Occlusion Mask **

	surface_set_target(light_mask_surface);

	draw_clear_alpha(c_black, 0);

	gpu_set_blendmode(bm_normal);

	draw_set_color(c_white);
	draw_set_alpha(1);

// ** Tile Occluders **

	// * Draw Tile Layers *
	for (var i = 0; i < array_length(light_tile_layers); i++)
	{
	    var _layer_id = layer_get_id(light_tile_layers[i]);

	    if (_layer_id != -1)
	    {
	        var _tilemap_id = layer_tilemap_get_id(_layer_id);

	        if (_tilemap_id != -1)
	        {
	            draw_tilemap(_tilemap_id, layer_get_x(_layer_id), layer_get_y(_layer_id));
	        }
	    }
	}

// ** Sprite Occluders **

	// * Draw Asset Layers *
	for (var i = 0; i < array_length(light_asset_layers); i++)
	{
	    var _layer_id = layer_get_id(light_asset_layers[i]);

	    if (_layer_id != -1)
	    {
	        var _elements = layer_get_all_elements(_layer_id);

	        if (is_array(_elements))
	        {
	            for (var j = 0; j < array_length(_elements); j++)
	            {
	                var _element = _elements[j];

	                if (layer_get_element_type(_element) == layerelementtype_sprite)
	                {
	                    var _sprite = layer_sprite_get_sprite(_element);

	                    // * Exclude Light Sources *
	                    var _excluded = false;

	                    for (var k = 0; k < array_length(light_excluded_sprites); k++)
	                    {
	                        if (_sprite == light_excluded_sprites[k])
	                        {
	                            _excluded = true;
	                            break;
	                        }
	                    }

	                    if (!_excluded && _sprite != -1)
	                    {
	                        var _frame = layer_sprite_get_index(_element);
	                        var _alpha = layer_sprite_get_alpha(_element);

	                        draw_sprite_ext(
	                            _sprite,
	                            _frame,
	                            layer_sprite_get_x(_element),
	                            layer_sprite_get_y(_element),
	                            layer_sprite_get_xscale(_element),
	                            layer_sprite_get_yscale(_element),
	                            layer_sprite_get_angle(_element),
	                            c_white,
	                            _alpha
	                        );
	                    }
	                }
	            }
	        }
	    }
	}
 
// ** Finish Occlusion Mask **

	surface_reset_target();

// ** Ambient Darkness **

	// * Darken Scene *
	gpu_set_blendmode(bm_normal);

	draw_set_color(c_black);
	draw_set_alpha(light_ambient_darkness);

	draw_rectangle(_view_x, _view_y, _view_x + _view_w, _view_y + _view_h, false);

	// * Reset Draw Color *
	draw_set_color(c_white);
	draw_set_alpha(1);

// ** Apply Pixel Light Shader **

	// * Additive Lighting *
	gpu_set_blendmode_ext(bm_src_alpha, bm_one);

	shader_set(Shd_Pixel_Light);

	// * Bind Occlusion Texture *
	texture_set_stage(light_sampler, surface_get_texture(light_mask_surface));

	// * Set Light Position *
	shader_set_uniform_f(light_uniform_pos, x, y);

	// * Set Camera Position *
	shader_set_uniform_f(light_uniform_view_pos, _view_x - 5, _view_y + 100);

	// * Set Camera Dimensions * 
	shader_set_uniform_f(light_uniform_view_size, _view_w, _view_h);

	// * Set Surface Dimensions *
	shader_set_uniform_f(light_uniform_surface_size, _surface_w, _surface_h);

	// * Set Light Radius *
	shader_set_uniform_f(light_uniform_radius, light_radius);

	// * Set Pixel Size *
 	shader_set_uniform_f(light_uniform_pixel_size, light_pixel_size);

	// * Set Intensity *
	shader_set_uniform_f(light_uniform_intensity, light_intensity);

	// * Set Light Color *
	shader_set_uniform_f(light_uniform_color, light_color_r, light_color_g, light_color_b);

	// * Draw Light Quad *
	draw_sprite_stretched(Spr_LightQuad, 0, _view_x, _view_y, _view_w, _view_h);

// ** Reset Drawing Settings **

	shader_reset();

	gpu_set_blendmode(bm_normal);

	draw_set_color(c_white);
	draw_set_alpha(1);