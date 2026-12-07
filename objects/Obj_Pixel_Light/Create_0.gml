// ** Pixel Light Settings **

	// * Draw Depth *
		depth = -100000;

	// * Light Appearance *
		light_radius = 30;
		light_pixel_size = 1;
		light_intensity = 0.45;

	// * Ambient Darkness *
		light_ambient_darkness = 0.38;

	// * Light Color *
		light_color_r = 1.0;
		light_color_g = 0.55;
		light_color_b = 0.25;

// ** Occluder Layers **

	// * Tile Layers *
		light_tile_layers = ["Tilesets"];

	// * Sprite Asset Layers *
		light_asset_layers = ["Assets_Characters"];

	// * Excluded Sprites *
		light_excluded_sprites = [Sprite32_2];
 
// ** Light Surface **

	// * Surface Settings *
		light_mask_surface = -1;
		light_mask_width = 0;
		light_mask_height = 0;

	// ** Shader Uniforms **
	
	// * Surface Dimensions *
		light_uniform_surface_size = shader_get_uniform(Shd_Pixel_Light, "u_surface_size");
	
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

// ** Animation **

	light_time = 0;