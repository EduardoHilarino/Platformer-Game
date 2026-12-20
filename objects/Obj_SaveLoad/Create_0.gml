global.deaths = 0; 
global.items = 0;
global.collected_items = [];

global.current_save_slot = 1;
global.load_pending = false;

global.StatData =
{
    save_rm: "Rm_Tutorial",
    deaths: 0,
    items: 0,
    collect: []
};

global.LevelData = 
{
	tutorial : 0,
	level_2 : 0,
	level_3 : 0,
}

global.save_slot_labels =
[
	"Save File 1 - Empty",
	"Save File 2 - Empty", 
	"Save File 3 - Empty"
];