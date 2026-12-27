// ** Restore Original Layers **

var _layers = ["Bg_Tilesets", "Tilesets"];

for (var i = 0; i < array_length(_layers); i++)
{
    var _layer = layer_get_id(_layers[i]);

    if (_layer != -1)
    {
        layer_script_begin(_layer, -1);
        layer_script_end(_layer, -1);
        layer_set_visible(_layer, true);
    }
}