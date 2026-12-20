// ** Get Keyboard Key Name **

function Scr_Key_Name(_key)
{
    // * Special Keys *
    switch (_key)
    {
        case vk_space: return "SPACE";
        case vk_shift: return "SHIFT";
        case vk_control: return "CTRL";
        case vk_alt: return "ALT";
        case vk_enter: return "ENTER";
        case vk_escape: return "ESC";
        case vk_tab: return "TAB";
        case vk_backspace: return "BACKSPACE";

        case vk_up: return "UP";
        case vk_down: return "DOWN";
        case vk_left: return "LEFT";
        case vk_right: return "RIGHT";

        case vk_insert: return "INSERT";
        case vk_delete: return "DELETE";
        case vk_home: return "HOME";
        case vk_end: return "END";
        case vk_pageup: return "PAGE UP";
        case vk_pagedown: return "PAGE DOWN";

        case vk_f1: return "F1";
        case vk_f2: return "F2";
        case vk_f3: return "F3";
        case vk_f4: return "F4";
        case vk_f5: return "F5";
        case vk_f6: return "F6";
        case vk_f7: return "F7";
        case vk_f8: return "F8";
        case vk_f9: return "F9";
        case vk_f10: return "F10";
        case vk_f11: return "F11";
        case vk_f12: return "F12";
    }

    // * Letters *
    if (_key >= ord("A") && _key <= ord("Z"))
    {
        return chr(_key);
    }

    // * Numbers *
    if (_key >= ord("0") && _key <= ord("9"))
    {
        return chr(_key);
    }

    return "KEY " + string(_key);
}