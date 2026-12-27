// ** Pixel Light Settings **

	// * Draw Depth *
	var _bg_layer = layer_get_id("Bg_Tilesets");

	if (_bg_layer != -1)
	{
		depth = layer_get_depth(_bg_layer) - 1;
	}

	// * Light Appearance *
	light_radius = 30;
	light_pixel_size = 1;
	light_intensity = 0.55;

	// * Ambient Darkness *
	light_ambient_darkness = 0.38;

	// * Light Color *
	light_color_r = 1.0;
	light_color_g = 0.55;
	light_color_b = 0.25;

// ** Light Receiver Layer **

	light_receiver_layer = "Bg_Tilesets";

// ** Occluder Layers **

	// * Tile Layers *
	light_tile_layers = ["Tilesets"];

	// * Sprite Asset Layers *
	light_asset_layers = ["Assets_Characters"];

	// * Excluded Sprites *
	light_excluded_sprites = [Sprite32_2];
	
// ** Occlusion Camera **
	light_mask_camera = camera_create_view(0, 0, 1, 1, 0, noone, -1, -1, -1, -1);

// ** Light Surface **

	// * Surface Settings *
	light_mask_surface = -1;
	light_mask_width = 0;
	light_mask_height = 0;

// ** Shader Uniforms **

	// * Light Pass *
	light_uniform_pass = shader_get_uniform(Shd_Pixel_Light, "u_light_pass");
	
	// * Texture Sampler *
	light_sampler = shader_get_sampler_index(Shd_Pixel_Light, "u_occluder");

	// * Light Position *
	light_uniform_pos = shader_get_uniform(Shd_Pixel_Light, "u_light_pos");

	// * View Position *
	light_uniform_view_pos = shader_get_uniform(Shd_Pixel_Light, "u_view_pos");

	// * View Size *
	light_uniform_view_size = shader_get_uniform(Shd_Pixel_Light, "u_view_size");

	// * Light Radius *
	light_uniform_radius = shader_get_uniform(Shd_Pixel_Light, "u_radius");

	// * Pixel Size *
	light_uniform_pixel_size = shader_get_uniform(Shd_Pixel_Light, "u_pixel_size");

	// * Light Intensity *
	light_uniform_intensity = shader_get_uniform(Shd_Pixel_Light, "u_intensity");

	// * Light Color *
	light_uniform_color = shader_get_uniform(Shd_Pixel_Light, "u_light_color");
	
	// * Ambient Brightness *
	light_ambient = 0.30;

	light_uniform_ambient = shader_get_uniform(Shd_Pixel_Light, "u_ambient");

// ** Animation **

	light_time = 0;