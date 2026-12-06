
//
// Pixel Light - Fragment Shader
//

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

// ** Light Settings **

uniform sampler2D u_occluder;

uniform vec2 u_view_pos;
uniform vec2 u_view_size;
uniform vec2 u_surface_size;
uniform vec2 u_light_pos;

uniform float u_radius;
uniform float u_pixel_size;
uniform float u_intensity;

uniform vec3 u_light_color;

void main()
{
    // ** Screen Position **
    
    vec2 _surface_size = max(u_surface_size, vec2(1.0));

    // * Convert Fragment Position To Screen UV *
    vec2 _screen_uv = gl_FragCoord.xy / _surface_size;

    // * Convert OpenGL Coordinates To GameMaker Coordinates *
    _screen_uv.y = 1.0 - _screen_uv.y;

    // ** World Position **

    vec2 _view_size = max(u_view_size, vec2(1.0));

    vec2 _world_pos = u_view_pos + _screen_uv * _view_size;

    // ** Pixel Quantization **

    float _pixel_size = max(u_pixel_size, 1.0);

    vec2 _pixel_pos = (floor(_world_pos / _pixel_size) + vec2(0.5)) * _pixel_size;

    // ** Distance From Light **

    vec2 _ray = _pixel_pos - u_light_pos;

    float _distance = length(_ray);

    if (_distance > u_radius)
    {
        gl_FragColor = vec4(0.0);
        return;
    }

    // ** Shadow Calculation **

    float _blocked = 0.0;

    if (_distance > _pixel_size * 1.5)
    {
        vec2 _direction = _ray / _distance;

        for (int i = 1; i < 128; i++)
        {
            float _travel = float(i) * _pixel_size;

            if (_travel >= _distance - _pixel_size * 1.5)
            {
                break;
            }

            vec2 _sample_world = u_light_pos + _direction * _travel;

            vec2 _sample_uv = (_sample_world - u_view_pos) / _view_size;

            // * Check Screen Bounds *
            if (
                _sample_uv.x >= 0.0 &&
                _sample_uv.x <= 1.0 &&
                _sample_uv.y >= 0.0 &&
                _sample_uv.y <= 1.0
            )
            {
                float _occlusion = texture2D(u_occluder,
                
				vec2(_sample_uv.x, 1.0 - _sample_uv.y)).a;

                if (_occlusion > 0.5)
                {
                    _blocked = 1.0;
                    break;
                }
            }
        }
    }

    // ** Apply Shadows **

    if (_blocked > 0.5)
    {
        gl_FragColor = vec4(0.0);
        return;
    }

    // ** Light Falloff **

    float _falloff = 1.0 - smoothstep(0.0, u_radius, _distance);

    float _strength = pow(max(_falloff, 0.0), 1.2) * u_intensity;

    // ** Final Light Color **

    gl_FragColor = vec4( u_light_color, _strength) * v_vColour;
}
