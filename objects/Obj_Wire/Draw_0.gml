draw_set_colour(make_colour_rgb(55, 55, 55));
draw_set_alpha(1);

var _dx = wire_end_x - wire_start_x;
var _dy = wire_end_y - wire_start_y;
var _length = max(1, point_distance(
    wire_start_x, wire_start_y,
    wire_end_x, wire_end_y
));

var _normal_x = -_dy / _length;
var _normal_y =  _dx / _length;

var _curve_length = _length + 3.14 * (abs(wire_sag) + abs(sway_amplitude));
var _samples = max(1, ceil(_curve_length * 2));

var _pixel_size = 1;

var _previous_x = round(wire_start_x);
var _previous_y = round(wire_start_y);

// Pixel da ponta inicial
draw_rectangle(
    _previous_x,
    _previous_y,
    _previous_x + _pixel_size - 1,
    _previous_y + _pixel_size - 1,
    false
);

for (var i = 1; i <= _samples; i++)
{
    var _t = i / _samples;
    var _bow = dsin(_t * 180);
    var _offset = (wire_sag + dsin(sway_time + sway_phase) * sway_amplitude) * _bow;

    var _px = round(lerp(wire_start_x, wire_end_x, _t) + _normal_x * _offset);
    var _py = round(lerp(wire_start_y, wire_end_y, _t) + _normal_y * _offset);

    var _steps = max(abs(_px - _previous_x), abs(_py - _previous_y));

    for (var j = 1; j <= _steps; j++)
    {
        var _pixel_x = round(lerp(_previous_x, _px, j / _steps));
        var _pixel_y = round(lerp(_previous_y, _py, j / _steps));

        draw_rectangle(
            _pixel_x,
            _pixel_y,
            _pixel_x + _pixel_size - 1,
            _pixel_y + _pixel_size - 1,
            false
        );
    }

    _previous_x = _px;
    _previous_y = _py;
}

draw_set_alpha(1);
draw_set_colour(c_white);