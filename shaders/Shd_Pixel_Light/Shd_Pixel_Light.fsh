varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_world_pos;

uniform sampler2D u_occluder;

uniform vec2 u_view_pos;
uniform vec2 u_view_size;
uniform vec2 u_light_pos;

uniform float u_radius;
uniform float u_light_pass;
uniform float u_pixel_size;
uniform float u_intensity;

uniform vec3 u_light_color;

void main()
{
	vec4 tile_color = vec4(1.0);

	if (u_light_pass > 0.5)
	{
	    tile_color = texture2D(gm_BaseTexture, v_vTexcoord) * v_vColour;
	}
	
    float pixel_size = max(u_pixel_size, 1.0);
    vec2 view_size = max(u_view_size, vec2(1.0));

// ** Pixel Position **

    vec2 pixel_pos = (floor(v_world_pos / pixel_size) + 0.5) * pixel_size;

// ** Light Distance **

    vec2 ray = pixel_pos - u_light_pos;
    float dist = length(ray);

    if (dist >= u_radius)
    {
        gl_FragColor = vec4(0.0);
        return;
    }

// ** Shadow Calculation **

    if (dist > pixel_size * 1.5)
    {
        vec2 direction = ray / dist;

        for (int i = 1; i < 128; i++)
        {
            float travel = float(i) * pixel_size;

            if (travel >= dist - pixel_size * 1.5)
                break;

            vec2 sample_world = u_light_pos + direction * travel;

            vec2 sample_uv = (sample_world - u_view_pos) / view_size;

            if (sample_uv.x >= 0.0 && sample_uv.x <= 1.0 && sample_uv.y >= 0.0 && sample_uv.y <= 1.0)
            {
                float occlusion = texture2D(u_occluder, sample_uv).a;

                if (occlusion > 0.5)
                {
                    gl_FragColor = vec4(0.0);
                    return;
                }
            }
        }
    }

// ** Light Falloff **

    float falloff = 1.0 - smoothstep(0.0, u_radius, dist);

    falloff = floor(falloff * 6.0 + 0.5) / 6.0;

    float strength = falloff * u_intensity;

    gl_FragColor = vec4(u_light_color, strength) * v_vColour;
}