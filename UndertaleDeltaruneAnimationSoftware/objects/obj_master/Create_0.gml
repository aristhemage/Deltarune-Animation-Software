gpu_set_texfilter(false);
#macro vk_open_bracket 219
#macro vk_close_bracket 221

actor_selected = -1;
debug = false;
cutscene_open = false;

list_chars = [
    // Main cast
    "Kris",
    "Susie",
    "Ralsei",
    "Noelle",
    "Berdly",
    "Lancer",

    // Hometown and returning characters
    "Toriel",
    "Asriel",
    "Asgore",
    "Undyne",
    "Alphys",
    "Rudy",
    "Dess",
    "Sans",
    "Papyrus",
    "Catti",
    "Catty",
    "Bratty",
    "Jockington",
    "Monster Kid",
    "Snowy",
    "Temmie",
    "Alvin",
    "Gerson",
    "Shyren",
    "Napstablook",
    "Mettaton",
    "Onion",
    "Annoying Dog",
    "Everyman",
    "Gaster",

    // Major Dark World characters
    "King",
    "Queen",
    "Jevil",
    "Seam",
    "Rouxls Kaard",
    "Spamton",
    "Spamton NEO",
    "Tenna",
    "Mike",
    "The Knight",
    "Flowery",
    "Carol",

    // Chapter 1: Card Kingdom
    "Clover",
    "K. Round",
    "Rudinn",
    "Hathy",
    "Rabbick",
    "Bloxer",
    "Jigsawry",
    "Starwalker",
    "Malius",
    "Top Chef",

    // Chapter 2: Cyber World
    "Sweet",
    "Capn",
    "K_K",
    "Hacker",
    "Nubert",
    "Swatch",
    "Tasque Manager",
    "Werewire",
    "Maus",
    "GIGA Queen",
    "Addison",

    // Chapter 3: TV World
    "Lanino",
    "Elnina",
    "Shadowguy",
    "Shuttah",
    "Zapper",
    "Ramb",
    "Sphinx-Tenna",
    "Quiz Vortex",
    "Shadow Mantle Holder",
    "HERO_SWORD",
    "HERO_AXE",
    "HERO_SCARF",

    // Chapter 4: Dark Sanctuaries
    "Guei",
    "Balthizard",
    "Bibliox",
    "Mizzle",
    "Miss Mizzle",
    "Jackenstein",
    "Winglade",
    "Organikk",
    "Wicabel",
    "Cuptain",
    "Wafer",
    "Tao",
    "Titan",
    "Titan Spawn",

    // Chapter 5: Flower Kingdom
    "Floradinn",
    "Yellow",
    "Netskie",
    "Green",
    "Aqua",
    "Seth",
    "Shi",
    "Leafling",
    "Kawkaw",
    "Shinobeetle",
    "Terakota",
    "Orange",
    "Blue",
    "Pink",
    "Pinks Body",
    "Shrubbery",
    "Kooby",
    "Doubter",
    "Hopschef",
    "Wave",
    "Spikery",
    "Zenlooker",
    "Tropical Starwalker",
    "Farmer Shi",
    "Ferroll",
    "Windstruggler",
    "Mr. Butterfly",
    "Unoriginal Starwalker"
];


animation_actions = [
        // Movement
        "idle",
        "facing_down",
        "facing_up",
        "facing_left",
        "facing_right",
        "walk_down",
        "walk_up",
        "walk_left",
        "walk_right",

        // Emotions
        "laugh",
        "smiling",
        "angry",
        "sad",
        "crying",
        "surprised",
        "confused",
        "embarrassed",
        "annoyed",
        "scared",
        "determined",
        "thinking",

        // Gestures and special actions
        "talking",
        "pointing",
        "shrugging",
        "nodding",
        "shaking_head",
        "head_scratch",
        "twonk"
];


colours = [
    "aqua",
    "black",
    "blue",
    "dkgray",
    "fuchsia",
    "gray",
    "green",
    "lime",
    "ltgray",
    "maroon",
    "navy",
    "olive",
    "orange",
    "purple",
    "red",
    "silver",
    "teal",
    "white",
    "yellow"
]

node_selected = noone;
cutscene_data = [];
current_actors = [];
current_checkpoints = [];

node_list = [["Move actor to checkpoint directly",spr_move_actor_direct_checkpoint, wrap_text("Moves an actor to a checkpoint directly"), ACTION.MOVE_ACTOR_DIRECT_CHECKPOINT,["","",1,noone]],
			 ["Create Dialouge", spr_create_dialouge,wrap_text("Creates dialouge on the screen, see the dialouge documentation section for more info"), ACTION.DISPLAY_TEXT,["",snd_text,false,1,90,false,-1, -1,2,false,-1,-1,-1,false]]
			 
			 ]