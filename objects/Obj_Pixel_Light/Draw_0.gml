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
	
	var _old_view = matrix_get(matrix_view);
	var _old_projection = matrix_get(matrix_projection);
	var _old_world = matrix_get(matrix_world);

	camera_set_view_pos(light_mask_camera, _view_x, _view_y);
	camera_set_view_size(light_mask_camera, _view_w, _view_h);
	
	surface_set_target(light_mask_surface);
	
	camera_apply(light_mask_camera);
	matrix_set(matrix_world, matrix_build_identity());
	
	draw_clear_alpha(c_black, 0);

	gpu_set_blendmode(bm_normal);

	draw_set_color(c_white);
	draw_set_alpha(1);
	
	shader_set_uniform_f(light_uniform_pass, 1);
	gpu_set_blendmode(bm_normal);
	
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
	            draw_tilemap(_tilemap_id, tilemap_get_x(_tilemap_id), tilemap_get_y(_tilemap_id));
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

// ** Apply Pixel Light Shader **
	
	// * Additive Lighting *
	gpu_set_blendmode(bm_normal);

	shader_set(Shd_Pixel_Light);

	// * Bind Occlusion Texture *
	texture_set_stage(light_sampler, surface_get_texture(light_mask_surface));

	// * Set Light Position *
	shader_set_uniform_f(light_uniform_pos, x, y);
	
	// * Set Light Ambient *
	shader_set_uniform_f(light_uniform_ambient, light_ambient);

	// * Set Camera Position *
	shader_set_uniform_f(light_uniform_view_pos, _view_x, _view_y);

	// * Set Camera Dimensions * 
	shader_set_uniform_f(light_uniform_view_size, _view_w, _view_h);

	// * Set Light Radius *
	shader_set_uniform_f(light_uniform_radius, light_radius);

	// * Set Pixel Size *
 	shader_set_uniform_f(light_uniform_pixel_size, light_pixel_size);

	// * Set Intensity *
	shader_set_uniform_f(light_uniform_intensity, light_intensity);

	// * Set Light Color *
	shader_set_uniform_f(light_uniform_color, light_color_r, light_color_g, light_color_b);
	
	
// ** Illuminate Selected Tile Layer **
	
	var _receiver_layer  = layer_get_id(light_receiver_layer);
	
	if (_receiver_layer != -1)
	{
		var _receiver_tilemap = layer_tilemap_get_id(_receiver_layer);	
	
		if (_receiver_tilemap != -1)
		{
			draw_tilemap(_receiver_tilemap, tilemap_get_x(_receiver_tilemap),tilemap_get_y(_receiver_tilemap));
		}
	}

// ** Lantern Lights **

	var _lantern_count = instance_number(Obj_Lantern);

	for (var i = 0; i < _lantern_count; i++)
	{
	    var _lantern = instance_find(Obj_Lantern, i);

	    shader_set_uniform_f(light_uniform_pos, _lantern.x, _lantern.y);

	    shader_set_uniform_f(light_uniform_radius, _lantern.lantern_light_radius);

	    shader_set_uniform_f(light_uniform_intensity, _lantern.lantern_light_intensity);

	    shader_set_uniform_f(light_uniform_color, _lantern.lantern_light_r, _lantern.lantern_light_g, _lantern.lantern_light_b);

	    var _lx = _lantern.x;
	    var _ly = _lantern.y;
	    var _lr = _lantern.lantern_light_radius;

		var _layer = layer_get_id(light_receiver_layer);

		if (_layer != -1)
		{
		    var _map = layer_tilemap_get_id(_layer);

		    if (_map != -1)
		    {
		        draw_tilemap(_map, tilemap_get_x(_map), tilemap_get_y(_map));
		    }
		}
	}

// ** Reset Drawing Settings **

	shader_reset();

	gpu_set_blendmode(bm_normal);

	draw_set_color(c_white);
	draw_set_alpha(1);