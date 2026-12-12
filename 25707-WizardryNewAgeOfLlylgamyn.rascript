// Wizardry: New Age of Llylgamyn
// #ID = 25707

// --- Table of contents ---
//
// Game constants and helper classes        <GAME CONS>
// W4 specific constants                    <W4 CONS>
// W5 specific constants                    <W5 CONS>
// General logic functions                  <GENERAL>
// W4 specific logic functions              <W4 FUNC>
// W5 specific logic functions              <W5 FUNC>
// W4 Classic achievements                  <W4C ACH>
// W4 Arrange achievements                  <W4C ACH>
// W5 achievements                          <W5 ACH>
// Leaderboards                             <LEADER>
// Rich presence                            <RICH>



// --- GAME CONSTANTS   <GAME CONS> ---


GAME_MODE_W4C = 1
GAME_MODE_W4A = 99
GAME_MODE_W5 = 95
GAME_MODE_W4_MUSEUM = 124
GAME_MODE_W5_MUSEUM = 100
GAME_MODE_MENU = 164

DEAD_STATUS_VALUE = 5
ASHES_STATUS_VALUE = 6
LOST_STATUS_VALUE = 7


class Coordinates
{
    floor = -1
    xPosition = -1
    yPosition = -1
}

class Item
{
    offset = -1
    name = ""
    category = ""
}

class Hero
{
    offset = -1
    bitflag = -1
    floor = -1
    name = ""
}

class Monster
{
    offset = -1
    floor = -1
    name = ""
}


// Helper constants for item tags

WEAPON = "weapon"
ARMOR = "armor"
SHIELD = "shield"
HAT = "hat"
GLOVES = "gloves"
MISC = "misc"

ALL = "all"





// --- W4 SPECIFIC CONSTANTS   <W4 CONS> ---


W4_TEXT_IDS = {
    "TITLE_SCREEN_FROM_MAIN_MENU": 0,
    "STARTING_LOADING_FLOOR": 0xd4,  // "Summoning the guardians!"
    "FINISHING_LOADING_FLOOR": 0xd4,  // "Setting up the traps!"
    "AVOIDING_BUTTERFLIES_WITH_AROMATIC_BALL": 0x110,
    "USING_GET_OUT_OF_JAIL_FREE": 0x126,
    "KANDI_SEARCH_SUCCESS": 0x393,  // Searching for "TREBOR" with Kandi
    "SAVELOAD_FILE_CONFIRMATION": 0x17a7,
    "MALOR_TELEPORT_CONFIRMATION": 0x17cb,
    "SAVELOAD_SLOT_SELECTION_MENU": 0x189e,
    "QUICKSAVELOAD_SLOT_SELECTION_MENU": 0x189f,
    "ORACLE_NO_MORE_HINTS": 0x300a,
    "ACCESSING_PENTAGRAM": 0x4c31,
    "CLASSIC_KING_ENDING_FINAL_LINE_JP": 0x5fcb,
    "CLASSIC_KING_ENDING_FINAL_LINE_EN": 0x5fce,
    "CLASSIC_GREEN_SWORD_ENDING_FINAL_LINE": 0x66e9,
    "CLASSIC_BLUE_SWORD_ENDING_FINAL_LINE": 0x6719,
    "CLASSIC_AMBER_SWORD_ENDING_FINAL_LINE": 0x674b,
    "CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_EN": 0x6790,
    "CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_JP": 0x6797,
    "MALOR_CHOOSING_COORDINATES": 0x7869,
    "ARRANGE_KING_ENDING_FINAL_LINE": 0x8739,
    "ARRANGE_CASTLE_FALLS_ENDING_FINAL_LINE": 0x8743,
    "ARRANGE_MARRIAGE_ENDING_FINAL_LINE": 0x87b1,
    "ARRANGE_EVIL_KADORTO_ENDING_FINAL_LINE": 0x88a9,
    "ARRANGE_NEUTRAL_KADORTO_ENDING_FINAL_LINE": 0x88f5,
    "ARRANGE_GOOD_KADORTO_ENDING_FINAL_LINE": 0x8937,
    "ARRANGE_KRIS_OF_TRUTH_ENDING_FINAL_LINE": 0x8968,
    "STARTING_GAME_FROM_TITLE_SCREEN": 0xffea
}

W4_CLASSIC_ENDING_TEXTS = [
    "CLASSIC_KING_ENDING_FINAL_LINE_JP", "CLASSIC_KING_ENDING_FINAL_LINE_EN", "CLASSIC_GREEN_SWORD_ENDING_FINAL_LINE", "CLASSIC_BLUE_SWORD_ENDING_FINAL_LINE",
    "CLASSIC_AMBER_SWORD_ENDING_FINAL_LINE", "CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_EN", "CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_JP"
]

W4_ARRANGE_ENDING_TEXTS = [
    "ARRANGE_KING_ENDING_FINAL_LINE", "ARRANGE_CASTLE_FALLS_ENDING_FINAL_LINE", "ARRANGE_MARRIAGE_ENDING_FINAL_LINE", "ARRANGE_EVIL_KADORTO_ENDING_FINAL_LINE",
    "ARRANGE_NEUTRAL_KADORTO_ENDING_FINAL_LINE", "ARRANGE_GOOD_KADORTO_ENDING_FINAL_LINE", "ARRANGE_KRIS_OF_TRUTH_ENDING_FINAL_LINE"
]

W4_ITEM_OFFSETS = {
    "BLOODSTONE": 0x4e,
    "LANDERS_TURQUOISE": 0x50,
    "AMBER_DRAGON": 0x52,
    "HOLY_HAND_GRENADE": 0x54,
    "DREAMPAINTER_KA": 0x58,
    "EAST_WIND_SWORD": 0x5a,
    "WEST_WIND_SWORD": 0x5c,
    "DRAGONS_CLAW": 0x5e,
    "HOPALONG_CARROT": 0x60,
    "CLEANSING_OIL": 0x62,
    "KRIS_OF_TRUTH": 0x6a,
    "INN_KEY": 0x6c,
    "CRYSTAL_ROSE": 0x6e,
    "DAB_OF_PUCE": 0x70,
    "MAINTENANCE_CAP": 0x74,
    "GOOD_HOPE_CAPE": 0xbc,
    "GET_OUT_OF_JAIL_FREE_CARD": 0xfa,
    "BLUE_RIBBON": 0x10a,
    "ARABIC_DIARY": 0x116,
    "DEMONIC_CHIMES": 0x118,
    "BLACK_CANDLE": 0x11a,
    "BLACK_BOX": 0x11c,
    "ST_TREBORS_RUMP": 0x11e,
    "ARROW_OF_TRUTH": 0x124,
    "ORB_OF_DREAMS": 0x126,
    "MYTHRIL_GLOVE": 0x12c
}

W4_ITEM_IDS = {
    "WINGED_BOOTS": 5,
    "GOOD_HOPE_CAPE": 56,
    "CAPE_OF_HIDE_1": 75,
    "CAPE_OF_HIDE_2": 77,
    "DAGGER_OF_SPEED": 82,
    "ENTROPY_CLOAK": 119
}

// Subset of all summons - values lower than 120 are for summons that exist in Classic mode, which the achievement logic doesn't care about
W4_SUMMON_IDS = {
    "LEECH_LIZARD": 120,
    "LVL_1_NINJA": 121,
    "DEMON_IMP": 122,
    "LVL_3_NINJA": 123,
    "LVL_5_NINJA": 124,
    "LVL_5_MAGE": 125,
    "LVL_7_MAGE": 126,
    "SWORDSMAN": 127,
    "ARMOR_EATER": 128,
    "HALYCON": 129,
    "LVL_9_MAGE": 130,
    "FAERIE": 131,
    "LVL_10_BISHOP": 132,
    "NIGHT_MARE": 133,
    "LVL_11_PRIEST": 134,
    "LVL_9_NINJA": 135,
    "RAVER_LORD": 136,
    "LVL_12_PRIEST": 137,
    "PIT_FIEND": 138,
    "LVL_15_PRIEST": 139,
    // ...
    "SORN": 184
}


// Item's states are tracked as AACE0000, where E = equipped, C = cursed, A = special power activated
W4_ACTIVATED_ITEM_BITMASK = 192  // 0b1100_0000
W4_EQUIPPED_ITEM_BITMASK = 16    // 0b0001_0000
// Werdna's status address is tracked as xxxxASSS, where S = status and A is sometimes set for unknown reasons
WERDNA_STATUS_BITMASK = 7  // 0b0000_0111
// Werdna's character data is tracked as AACCCRRR, where R = race, C = class, A = alignment
WERDNA_ALIGNMENT_BITMASK = 192  // 0b1100_0000

// Output after applying the alignment bitmask
GOOD_ALIGNMENT_W4 = 64     // 0x40
NEUTRAL_ALIGNMENT_W4 = 128 // 0x80
EVIL_ALIGNMENT_W4 = 192    // 0xc0

// When paying the Oracle of Mron in Classic, you're given three options for how to pay: Cash, Charge, Leave
// Index 1 corresponds to "Charge", paying with the Mordorcharge card
ORACLE_MORDORCHARGE_OPTION = 1

W4_MINIMUM_NEW_GAME_PLUS_SUMMON_ID = 140
W4_ACTION_STATE_BATTLE = 9

// Current state of each adventurer. Set to 0x15 when the adventurer is killed until you reload, cast Malor, or change floors
// Not to be mixed up with enemy status values, which are each entity's status in combat
ALIVE = 0
KILLED = 21

ENEMY_PORTRAIT_PYRAMID_GUARD = 36 
ENEMY_PORTRAIT_NULL_VALUE = 0xff

// Inventory holds 8 items in Classic, 10 in Arrange. Each item is 2 bytes (one for ID, one for state)
W4_BASE_INVENTORY_ADDRESS = 0x0C7176
// Black Box holds 19 items in Classic, 120 in Arrange. Each item is 2 bytes (one for ID, one for state, but state is always 0 in Classic)
W4_BASE_BLACK_BOX_CONTENTS_ADDRESS = 0xC77E8

// Note: W4_ENEMY_1_HP_ADDRESS + W4_ENEMY_MODEL_SIZE = Enemy 2 HP address
//       W4_ENEMY_1_HP_ADDRESS + (W4_ENEMY_MODEL_SIZE * 2) = Enemy 3 HP address, etc
W4_ENEMY_MODEL_SIZE = 24
W4_ENEMY_1_HP_ADDRESS = 0xC7D56
W4_ENEMY_1_STATUS_ADDRESS = 0xC7D64

// Action IDs for various actions in battle
BADI_ACTION_ID = 0x17e
MADI_ACTION_ID = 0x223
TILTOWAIT_ACTION_ID = 0x2b95
ATTACK_ACTION_ID = 0xffffffff

// For attacks that are not a single explicit target (e.g Malor affects no one, Tiltowait affects all enemies, Halito affects a random enemy), the target ID is set to 0xffffffff
ATTACK_TARGET_ID_NOT_SINGLE_TARGET = 0xffffffff


// Floor IDs
FLOOR_CASTLE_1F_W4 = 1
FLOOR_B1F_W4 = 2
FLOOR_B2F_W4 = 3
FLOOR_B3F_W4 = 4
FLOOR_B4F_W4 = 5
FLOOR_B5F_W4 = 6
FLOOR_B6F_W4 = 7
FLOOR_B7F_W4 = 8
FLOOR_B8F_W4 = 9
FLOOR_B9F_W4 = 10
FLOOR_B10F_W4 = 11
FLOOR_B11F_W4 = 12
FLOOR_CASTLE_2F_W4 = 13
FLOOR_CASTLE_3F_W4 = 14


// Relevant coordinates for W4 achievements

W4_B8F_ENTRANCE = Coordinates(FLOOR_B8F_W4, 9, 19)

W4_B10F_FIRST_ROOM_DOOR = Coordinates(FLOOR_B10F_W4, 9, 10)
W4_B10F_OUTSIDE_FIRST_ROOM = Coordinates(FLOOR_B10F_W4, 9, 11)
W4_B10F_INNER_GUARDIAN_LOCATION = Coordinates(FLOOR_B10F_W4, 9, 5)
W4_B8F_PYRITE_LOCATION = Coordinates(FLOOR_B8F_W4, 0, 9)
W4_B8F_AMBER_DRAGON_LOCATION = Coordinates(FLOOR_B8F_W4, 0, 5)
W4_B7F_BLIMP_LOCATION = Coordinates(FLOOR_B7F_W4, 17, 14)

W4_CASTLE_1F_OUTSIDE_INN = Coordinates(FLOOR_CASTLE_1F_W4, 17, 9)
W4_CASTLE_1F_INSIDE_INN = Coordinates(FLOOR_CASTLE_1F_W4, 16, 9)
W4_CASTLE_2F_INN_COUNTER = Coordinates(FLOOR_CASTLE_2F_W4, 8, 13)

W4_B4F_LOCKED_CAGE_LOCATIONS = [Coordinates(FLOOR_B4F_W4, 3, 3), Coordinates(FLOOR_B4F_W4, 3, 15), Coordinates(FLOOR_B4F_W4, 6, 11),
    Coordinates(FLOOR_B4F_W4, 8, 14), Coordinates(FLOOR_B4F_W4, 14, 2), Coordinates(FLOOR_B4F_W4, 18, 13)]

W4_CASTLE_1F_HINT_LOCATIONS = [Coordinates(FLOOR_CASTLE_1F_W4, 18, 5), Coordinates(FLOOR_CASTLE_1F_W4, 17, 5), Coordinates(FLOOR_CASTLE_1F_W4, 9, 17),
    Coordinates(FLOOR_CASTLE_1F_W4, 10, 15), Coordinates(FLOOR_CASTLE_1F_W4, 14, 13)]


// List of all items in W4 -- What category they belong to, and what offset their collection is tracked by
W4_ITEMS = [Item(0x4e, "Bloodstone", MISC), Item(0x50, "Lander's Turquoise", MISC), Item(0x52, "Amber Dragon", MISC), Item(0x54, "Holy Hand Grenade", WEAPON),
    Item(0x56, "Winged Boots", MISC), Item(0x58, "Dreampainter Ka", MISC), Item(0x5a, "East Wind Sword", WEAPON), Item(0x5c, "West Wind Sword", WEAPON),
    Item(0x5e, "Dragon's Claw", WEAPON), Item(0x60, "Hopalong Carrot", WEAPON), Item(0x62, "Cleansing Oil", MISC), Item(0x64, "Witching Rod", MISC), Item(0x66, "Aromatic Ball", MISC),
    Item(0x68, "Void Transducer", MISC), Item(0x6a, "Kris of Truth", WEAPON), Item(0x6c, "Inn Key", MISC), Item(0x6e, "Crystal Rose", MISC), Item(0x70, "Dab of Puce", MISC),
    Item(0x72, "Pennonceaux", MISC), Item(0x74, "Maintenance Cap", HAT), Item(0x76, "Long Sword", WEAPON), Item(0x78, "Short Sword", WEAPON), Item(0x7a, "Anointed Mace", WEAPON),
    Item(0x7c, "Anointed Flail", WEAPON), Item(0x7e, "Staff", WEAPON), Item(0x80, "Dagger", WEAPON), Item(0x82, "Small Shield", SHIELD), Item(0x84, "Large Shield", SHIELD),
    Item(0x86, "Robes", ARMOR), Item(0x88, "Leather Armor", ARMOR), Item(0x8a, "Chain Mail", ARMOR), Item(0x8c, "Breast Plate", ARMOR), Item(0x8e, "Plate Mail", ARMOR),
    Item(0x90, "Helm", HAT), Item(0x92, "Potion of Dios", MISC), Item(0x94, "Potion of Porfic", MISC), Item(0x96, "Long Sword +1", WEAPON), Item(0x98, "Short Sword +1", WEAPON),
    Item(0x9a, "Mace +1", WEAPON), Item(0x9c, "Staff of Mogref", WEAPON), Item(0x9e, "Scroll of Katino", MISC), Item(0xa0, "Leather Armor +1", ARMOR), Item(0xa2, "Chain Mail +1", ARMOR),
    Item(0xa4, "Plate Mail +1", ARMOR), Item(0xa6, "Shield +1", SHIELD), Item(0xa8, "St. K.A.'s Foot", MISC), Item(0xaa, "Scroll of Badios", MISC), Item(0xac, "Scroll of Halito", MISC),
    Item(0xae, "Staff +2", WEAPON), Item(0xb0, "Dragon Slayer", WEAPON), Item(0xb2, "Helm +1", HAT), Item(0xb4, "Jeweled Amulet", MISC), Item(0xb6, "Scroll of Badial 1", MISC),
    Item(0xb8, "Potion of Sopic", MISC), Item(0xba, "Long Sword +2", WEAPON), Item(0xbc, "Good Hope Cape", SHIELD), Item(0xbe, "Magician's Hat", HAT), Item(0xc0, "Novice's Cap", HAT),
    Item(0xc2, "Scroll of Dilto", MISC), Item(0xc4, "Copper Gloves", GLOVES), Item(0xc6, "Initiate Turban", HAT), Item(0xc8, "Wizard Skullcap", HAT), Item(0xca, "Plate Mail +2", ARMOR),
    Item(0xcc, "Shield +2", SHIELD), Item(0xce, "Mordorcharge", MISC), Item(0xd0, "Potion of Dial", MISC), Item(0xd2, "Ring of Porfic", MISC), Item(0xd4, "Were Slayer", WEAPON),
    Item(0xd6, "Mage Masher", WEAPON), Item(0xd8, "Mace of Curing", WEAPON), Item(0xda, "Staff of Montino", WEAPON), Item(0xdc, "Blade Cusinart", WEAPON),
    Item(0xde, "Amulet of Manifo", MISC), Item(0xe0, "Rod of Flame", MISC), Item(0xe2, "Cape of Hide 1", SHIELD), Item(0xe4, "Cape of Jackal", SHIELD), Item(0xe6, "Cape of Hide 2", SHIELD),
    Item(0xe8, "Amulet of Makanito", MISC), Item(0xea, "Diadem of Malor", HAT), Item(0xec, "Scroll of Badial 2", MISC), Item(0xee, "Dagger +2", WEAPON),
    Item(0xf0, "Dagger of Speed", WEAPON), Item(0xf2, "Lich's Robes", SHIELD), Item(0xf4, "Skull's Cap", HAT), Item(0xf6, "Potion of Masopic", MISC), Item(0xf8, "Silver Gloves", GLOVES),
    Item(0xfa, "Get Out of Jail Free", MISC), Item(0xfc, "Golden Pyrite", MISC), Item(0xfe, "Oxygen Mask", ARMOR), Item(0x102, "Lord's Garb", ARMOR), Item(0x104, "Muramasa Blade", WEAPON),
    Item(0x106, "Shuriken", WEAPON), Item(0x108, "Chain of Ice", ARMOR), Item(0x10e, "Ring of Healing", MISC), Item(0x110, "Ring of Dispelling", MISC), Item(0x112, "Ring of Death", MISC),
    Item(0x114, "Adept Baldness", HAT), Item(0x116, "Arabic Diary", MISC), Item(0x118, "Demonic Chimes", MISC), Item(0x11a, "Black Candle", MISC), Item(0x11c, "Black Box", MISC),
    Item(0x11e, "St. Trebor Rump", MISC), Item(0x122, "St. Rimbo Digit", GLOVES), Item(0x124, "Arrow of Truth", MISC), Item(0x126, "Orb of Dreams", MISC),
    Item(0x128, "Rallying Horn", MISC), Item(0x12a, "Signet Ring", MISC), Item(0x12c, "Mythril Glove", GLOVES), Item(0x12e, "Holy Limp Wrist", MISC), Item(0x130, "Twilight Cloak", SHIELD),
    Item(0x132, "Shadow Cloak", SHIELD), Item(0x134, "Cone of Silence", HAT), Item(0x136, "Darkness Cloak", SHIELD), Item(0x138, "Night Cloak", SHIELD), Item(0x13a, "Entropy Cloak", SHIELD)
]
// Three items are only available in Arrange Version, not Classic Version
W4_ARRANGE_ONLY_ITEMS = [Item(0x100, "Chronicles of H", MISC), Item(0x10a, "Blue Ribbon", MISC), Item(0x120, "Bish's Tongue", MISC)]


// List of all adventurers in W4 -- What floor they appear on, and what offset and bit their death is tracked by
W4_ADVENTURERS = [Hero(4, 0, FLOOR_B10F_W4, "Rendor"), Hero(4, 1, FLOOR_B10F_W4, "Jiri"), Hero(4, 2, FLOOR_B9F_W4, "Talon"), Hero(4, 3, FLOOR_B9F_W4, "Greyhawk"),
    Hero(4, 4, FLOOR_B8F_W4, "Abduul"), Hero(4, 5, FLOOR_B8F_W4, "Arcturus"), Hero(4, 6, FLOOR_B7F_W4, "Sorriman"), Hero(4, 7, FLOOR_B7F_W4, "Thorin"),
    Hero(5, 0, FLOOR_B6F_W4, "Myriad"), Hero(5, 1, FLOOR_B6F_W4, "Gomez"), Hero(5, 2, FLOOR_B5F_W4, "Raiden"), Hero(5, 3, FLOOR_B5F_W4, "Horin"),
    Hero(5, 4, FLOOR_B4F_W4, "Dorion"), Hero(5, 5, FLOOR_B4F_W4, "Khan"), Hero(5, 6, FLOOR_B3F_W4, "Argon"), Hero(5, 7, FLOOR_B3F_W4, "Blackthorn"),
    Hero(6, 0, FLOOR_B2F_W4, "Joachim Deeg"), Hero(6, 1, FLOOR_B2F_W4, "Elindull"), Hero(6, 2, FLOOR_B1F_W4, "Loktar"), Hero(6, 3, FLOOR_B1F_W4, "Applet"),
    Hero(6, 4, FLOOR_B10F_W4, "Fearless Fred"), Hero(6, 5, FLOOR_B10F_W4, "Lyanna"), Hero(6, 6, FLOOR_B10F_W4, "Bonb"), Hero(6, 7, FLOOR_B10F_W4, "Growler"),
    Hero(7, 0, FLOOR_B10F_W4, "Belgarion"), Hero(7, 1, FLOOR_B10F_W4, "Ironbar"), Hero(7, 2, FLOOR_B10F_W4, "Blue Sonja"), Hero(7, 3, FLOOR_B10F_W4, "Mandorallen"),
    Hero(7, 4, FLOOR_B10F_W4, "Ricatamak"), Hero(7, 5, FLOOR_B10F_W4, "Animotion"), Hero(7, 6, FLOOR_B10F_W4, "Night-Walker"), Hero(7, 7, FLOOR_B10F_W4, "Werty"),
    Hero(8, 0, FLOOR_B10F_W4, "Mighty Moh"), Hero(8, 1, FLOOR_B10F_W4, "Cauldron Born"), Hero(8, 2, FLOOR_B10F_W4, "Pig-I-Iggy"), Hero(8, 3, FLOOR_B10F_W4, "Galvin"),
    Hero(8, 4, FLOOR_B10F_W4, "Balorsk"), Hero(8, 5, FLOOR_B10F_W4, "Rumpel"), Hero(8, 6, FLOOR_B10F_W4, "Capsin"), Hero(8, 7, FLOOR_B10F_W4, "Darkforce"),
    Hero(9, 0, FLOOR_B9F_W4, "Thonolan"), Hero(9, 1, FLOOR_B9F_W4, "Falstaff"), Hero(9, 2, FLOOR_B9F_W4, "Full-Strike"), Hero(9, 3, FLOOR_B9F_W4, "Randalf"),
    Hero(9, 4, FLOOR_B9F_W4, "Tyron"), Hero(9, 5, FLOOR_B9F_W4, "Luke Apple"), Hero(9, 6, FLOOR_B9F_W4, "Jetstream"), Hero(9, 7, FLOOR_B9F_W4, "Ice Fighter"),
    Hero(10, 0, FLOOR_B9F_W4, "Nakon"), Hero(10, 1, FLOOR_B9F_W4, "Persia"), Hero(10, 2, FLOOR_B9F_W4, "Rastlin"), Hero(10, 3, FLOOR_B9F_W4, "Kyoko"),
    Hero(10, 4, FLOOR_B9F_W4, "Ozzy"), Hero(10, 5, FLOOR_B9F_W4, "Bones"), Hero(10, 6, FLOOR_B9F_W4, "Trader"), Hero(10, 7, FLOOR_B9F_W4, "Borehimhere"),
    Hero(11, 0, FLOOR_B9F_W4, "Kenan"), Hero(11, 1, FLOOR_B9F_W4, "Leper"), Hero(11, 2, FLOOR_B9F_W4, "Alannon"), Hero(11, 3, FLOOR_B9F_W4, "Brightblade"),
    Hero(11, 4, FLOOR_B8F_W4, "Lynsing"), Hero(11, 5, FLOOR_B8F_W4, "Daibalo"), Hero(11, 6, FLOOR_B8F_W4, "Dreadnok"), Hero(11, 7, FLOOR_B8F_W4, "Merlin"),
    Hero(12, 0, FLOOR_B8F_W4, "Bananarama"), Hero(12, 1, FLOOR_B8F_W4, "Kazrak"), Hero(12, 2, FLOOR_B8F_W4, "Tars Tarkas"), Hero(12, 3, FLOOR_B8F_W4, "Thalessa"),
    Hero(12, 4, FLOOR_B8F_W4, "Bugnews"), Hero(12, 5, FLOOR_B8F_W4, "Spell-Weaver"), Hero(12, 6, FLOOR_B8F_W4, "Drip"), Hero(12, 7, FLOOR_B8F_W4, "Fank"),
    Hero(13, 0, FLOOR_B8F_W4, "Xenic"), Hero(13, 1, FLOOR_B8F_W4, "Memole"), Hero(13, 2, FLOOR_B8F_W4, "Oger"), Hero(13, 3, FLOOR_B8F_W4, "Gaelen"),
    Hero(13, 4, FLOOR_B8F_W4, "Zacheri"), Hero(13, 5, FLOOR_B8F_W4, "Aspergil"), Hero(13, 6, FLOOR_B8F_W4, "Lord Gwydion"), Hero(13, 7, FLOOR_B8F_W4, "Gytr"),
    Hero(14, 0, FLOOR_B7F_W4, "Exodor"), Hero(14, 1, FLOOR_B7F_W4, "Laenger"), Hero(14, 2, FLOOR_B7F_W4, "Taz"), Hero(14, 3, FLOOR_B7F_W4, "Bonis"),
    Hero(14, 4, FLOOR_B7F_W4, "Lignin Lord"), Hero(14, 5, FLOOR_B7F_W4, "Cutter"), Hero(14, 6, FLOOR_B7F_W4, "Toen"), Hero(14, 7, FLOOR_B7F_W4, "Flint"),
    Hero(15, 0, FLOOR_B7F_W4, "Electro"), Hero(15, 1, FLOOR_B7F_W4, "AC/DC"), Hero(15, 2, FLOOR_B7F_W4, "Sakura"), Hero(15, 3, FLOOR_B7F_W4, "Bankis"),
    Hero(15, 4, FLOOR_B7F_W4, "Ilure"), Hero(15, 5, FLOOR_B7F_W4, "Killer"), Hero(15, 6, FLOOR_B7F_W4, "Vee Dub"), Hero(15, 7, FLOOR_B7F_W4, "Webbiran"),
    Hero(16, 0, FLOOR_B7F_W4, "Lance"), Hero(16, 1, FLOOR_B7F_W4, "Voltar"), Hero(16, 2, FLOOR_B7F_W4, "Tele-Vipers"), Hero(16, 3, FLOOR_B7F_W4, "Warty"),
    Hero(16, 4, FLOOR_B6F_W4, "Arial"), Hero(16, 5, FLOOR_B6F_W4, "Winder"), Hero(16, 6, FLOOR_B6F_W4, "Cadidelhop"), Hero(16, 7, FLOOR_B6F_W4, "Ascii"),
    Hero(17, 0, FLOOR_B6F_W4, "Fearless Farley"), Hero(17, 1, FLOOR_B6F_W4, "Raven"), Hero(17, 2, FLOOR_B6F_W4, "Wacker"), Hero(17, 3, FLOOR_B6F_W4, "Zyxxus"),
    Hero(17, 4, FLOOR_B6F_W4, "Elrik"), Hero(17, 5, FLOOR_B6F_W4, "Chiquita"), Hero(17, 6, FLOOR_B6F_W4, "Tharagorn"), Hero(17, 7, FLOOR_B6F_W4, "Boz"),
    Hero(18, 0, FLOOR_B6F_W4, "Tiltowait"), Hero(18, 1, FLOOR_B6F_W4, "Little Conan"), Hero(18, 2, FLOOR_B6F_W4, "Pedro"), Hero(18, 3, FLOOR_B6F_W4, "Xavier"),
    Hero(18, 4, FLOOR_B6F_W4, "Blackstone"), Hero(18, 5, FLOOR_B6F_W4, "Chico"), Hero(18, 6, FLOOR_B6F_W4, "Gor-Y"), Hero(18, 7, FLOOR_B6F_W4, "Armando"),
    Hero(19, 0, FLOOR_B5F_W4, "Marlin"), Hero(19, 1, FLOOR_B5F_W4, "Naylon"), Hero(19, 2, FLOOR_B5F_W4, "Zandor"), Hero(19, 3, FLOOR_B5F_W4, "Sultan"),
    Hero(19, 4, FLOOR_B5F_W4, "Stilgar"), Hero(19, 5, FLOOR_B5F_W4, "Login"), Hero(19, 6, FLOOR_B5F_W4, "Interface"), Hero(19, 7, FLOOR_B5F_W4, "Saleg"),
    Hero(20, 0, FLOOR_B5F_W4, "Fingers"), Hero(20, 1, FLOOR_B5F_W4, "Quilen"), Hero(20, 2, FLOOR_B5F_W4, "Samson"), Hero(20, 3, FLOOR_B5F_W4, "Sturm"),
    Hero(20, 4, FLOOR_B5F_W4, "Mage Marian"), Hero(20, 5, FLOOR_B5F_W4, "Aurelia"), Hero(20, 6, FLOOR_B5F_W4, "Daja"), Hero(20, 7, FLOOR_B5F_W4, "Airan"),
    Hero(21, 0, FLOOR_B5F_W4, "Wincen"), Hero(21, 1, FLOOR_B5F_W4, "Molyx"), Hero(21, 2, FLOOR_B5F_W4, "Telima"), Hero(21, 3, FLOOR_B5F_W4, "Chryseis"),
    Hero(21, 4, FLOOR_B4F_W4, "Quil"), Hero(21, 5, FLOOR_B4F_W4, "Toran"), Hero(21, 6, FLOOR_B4F_W4, "Darwin"), Hero(21, 7, FLOOR_B4F_W4, "Brud"),
    Hero(22, 0, FLOOR_B4F_W4, "Starleto"), Hero(22, 1, FLOOR_B4F_W4, "Celica"), Hero(22, 2, FLOOR_B4F_W4, "Yuron"), Hero(22, 3, FLOOR_B4F_W4, "Trueno"),
    Hero(22, 4, FLOOR_B4F_W4, "Shandra"), Hero(22, 5, FLOOR_B4F_W4, "Stalker"), Hero(22, 6, FLOOR_B4F_W4, "Demonslayer"), Hero(22, 7, FLOOR_B4F_W4, "Urbo"),
    Hero(23, 0, FLOOR_B4F_W4, "Kotran"), Hero(23, 1, FLOOR_B4F_W4, "Swift-One"), Hero(23, 2, FLOOR_B4F_W4, "Deadly-Hand"), Hero(23, 3, FLOOR_B4F_W4, "Narkneeia"),
    Hero(23, 4, FLOOR_B4F_W4, "Toranga"), Hero(23, 5, FLOOR_B4F_W4, "Double-Strike"), Hero(23, 6, FLOOR_B4F_W4, "Dr X"), Hero(23, 7, FLOOR_B4F_W4, "Fireslinger"),
    Hero(24, 0, FLOOR_B3F_W4, "Pepe La Phew"), Hero(24, 1, FLOOR_B3F_W4, "Quimby"), Hero(24, 2, FLOOR_B3F_W4, "Sinbar"), Hero(24, 3, FLOOR_B3F_W4, "Bilbous Baggins"),
    Hero(24, 4, FLOOR_B3F_W4, "Sly"), Hero(24, 5, FLOOR_B3F_W4, "Frodough"), Hero(24, 6, FLOOR_B3F_W4, "Loco"), Hero(24, 7, FLOOR_B3F_W4, "Zman"),
    Hero(25, 0, FLOOR_B3F_W4, "Chauncy"), Hero(25, 1, FLOOR_B3F_W4, "Sterling"), Hero(25, 2, FLOOR_B3F_W4, "Hunter"), Hero(25, 3, FLOOR_B3F_W4, "Urak"),
    Hero(25, 4, FLOOR_B3F_W4, "Swordwalker"), Hero(25, 5, FLOOR_B3F_W4, "Eowyn"), Hero(25, 6, FLOOR_B3F_W4, "Asgard"), Hero(25, 7, FLOOR_B3F_W4, "Dry Gimli"),
    Hero(26, 0, FLOOR_B3F_W4, "Manta"), Hero(26, 1, FLOOR_B3F_W4, "Desert Hawk"), Hero(26, 2, FLOOR_B3F_W4, "Crow"), Hero(26, 3, FLOOR_B3F_W4, "Uru"),
    Hero(26, 4, FLOOR_B3F_W4, "Teut Weidemann"), Hero(26, 5, FLOOR_B3F_W4, "Darty"), Hero(26, 6, FLOOR_B3F_W4, "Mutha"), Hero(26, 7, FLOOR_B3F_W4, "Yety"),
    Hero(27, 0, FLOOR_B3F_W4, "Jaxom"), Hero(27, 1, FLOOR_B3F_W4, "Orgo"), Hero(27, 2, FLOOR_B3F_W4, "Randal"), Hero(27, 3, FLOOR_B3F_W4, "Elite"),
    Hero(27, 4, FLOOR_B3F_W4, "Nighthawk"), Hero(27, 5, FLOOR_B3F_W4, "Stormer"), Hero(27, 6, FLOOR_B3F_W4, "Blacktooth"), Hero(27, 7, FLOOR_B3F_W4, "Mowran"),
    Hero(28, 0, FLOOR_B3F_W4, "Toshwa"), Hero(28, 1, FLOOR_B3F_W4, "Lancelot"), Hero(28, 2, FLOOR_B3F_W4, "Bytor"), Hero(28, 3, FLOOR_B3F_W4, "The Bros. kohlen"),
    Hero(28, 4, FLOOR_B3F_W4, "Mad Dog"), Hero(28, 5, FLOOR_B3F_W4, "Conan Coffee"), Hero(28, 6, FLOOR_B3F_W4, "Othus"), Hero(28, 7, FLOOR_B3F_W4, "Illuvatar"),
    Hero(29, 0, FLOOR_B2F_W4, "Philthy"), Hero(29, 1, FLOOR_B2F_W4, "Goraukar"), Hero(29, 2, FLOOR_B2F_W4, "Stomach"), Hero(29, 3, FLOOR_B2F_W4, "Colon"),
    Hero(29, 4, FLOOR_B2F_W4, "Yuri"), Hero(29, 5, FLOOR_B2F_W4, "Slik"), Hero(29, 6, FLOOR_B2F_W4, "Lord Donsday"), Hero(29, 7, FLOOR_B2F_W4, "Raist"),
    Hero(30, 0, FLOOR_B2F_W4, "Clalis"), Hero(30, 1, FLOOR_B2F_W4, "Elizar"), Hero(30, 2, FLOOR_B2F_W4, "Scios"), Hero(30, 3, FLOOR_B2F_W4, "Shadow"),
    Hero(30, 4, FLOOR_B2F_W4, "La Spells"), Hero(30, 5, FLOOR_B2F_W4, "Spells=Wishes"), Hero(30, 6, FLOOR_B2F_W4, "Ferman"), Hero(30, 7, FLOOR_B2F_W4, "Gulthalion"),
    Hero(31, 0, FLOOR_B2F_W4, "Armanir"), Hero(31, 1, FLOOR_B2F_W4, "Swords Man"), Hero(31, 2, FLOOR_B2F_W4, "Bomart"), Hero(31, 3, FLOOR_B2F_W4, "Strong Man"),
    Hero(31, 4, FLOOR_B2F_W4, "Eldosaberry"), Hero(31, 5, FLOOR_B2F_W4, "Dallben"), Hero(31, 6, FLOOR_B2F_W4, "Shades"), Hero(31, 7, FLOOR_B2F_W4, "Magister"),
    Hero(32, 0, FLOOR_B2F_W4, "Bink"), Hero(32, 1, FLOOR_B2F_W4, "Firestorm"), Hero(32, 2, FLOOR_B2F_W4, "Sunburst"), Hero(32, 3, FLOOR_B2F_W4, "Spell Bound"),
    Hero(32, 4, FLOOR_B2F_W4, "Master Caster"), Hero(32, 5, FLOOR_B2F_W4, "Trevor Lockleer"), Hero(32, 6, FLOOR_B2F_W4, "Alpine"), Hero(32, 7, FLOOR_B2F_W4, "Excalibur"),
    Hero(33, 0, FLOOR_B2F_W4, "Morgin"), Hero(33, 1, FLOOR_B2F_W4, "Titan"), Hero(33, 2, FLOOR_B2F_W4, "Face of Death"), Hero(33, 3, FLOOR_B2F_W4, "Aneas"),
    Hero(33, 4, FLOOR_B2F_W4, "Andomus"), Hero(33, 5, FLOOR_B2F_W4, "Muratomo"), Hero(33, 6, FLOOR_B2F_W4, "Mjolnir"), Hero(33, 7, FLOOR_B2F_W4, "Black Lantern"),
    Hero(34, 0, FLOOR_B10F_W4, "Nightwind"), Hero(34, 1, FLOOR_B10F_W4, "Nicat"), Hero(34, 2, FLOOR_B10F_W4, "Aman-Rah"), Hero(34, 3, FLOOR_B10F_W4, "Baltec"),
    Hero(34, 4, FLOOR_B10F_W4, "Avenger"), Hero(34, 5, FLOOR_B10F_W4, "Sorceric"), Hero(34, 6, FLOOR_B9F_W4, "Tarn"), Hero(34, 7, FLOOR_B9F_W4, "Aragaunt"),
    Hero(35, 0, FLOOR_B9F_W4, "Legolots"), Hero(35, 1, FLOOR_B9F_W4, "Mystic"), Hero(35, 2, FLOOR_B9F_W4, "Dameon"), Hero(35, 3, FLOOR_B9F_W4, "Drach"),
    Hero(35, 4, FLOOR_B8F_W4, "Morkoth"), Hero(35, 5, FLOOR_B8F_W4, "Caldor"), Hero(35, 6, FLOOR_B8F_W4, "Arhenius"), Hero(35, 7, FLOOR_B8F_W4, "Thor"),
    Hero(36, 0, FLOOR_B8F_W4, "Darkon"), Hero(36, 1, FLOOR_B8F_W4, "Gideo"), Hero(36, 2, FLOOR_B7F_W4, "Warmtung"), Hero(36, 3, FLOOR_B7F_W4, "Sajak"),
    Hero(36, 4, FLOOR_B7F_W4, "Zac"), Hero(36, 5, FLOOR_B7F_W4, "Zarcon"), Hero(36, 6, FLOOR_B7F_W4, "Arawn"), Hero(36, 7, FLOOR_B7F_W4, "Zevs"),
    Hero(37, 0, FLOOR_B6F_W4, "Scorpion"), Hero(37, 1, FLOOR_B6F_W4, "Zodac"), Hero(37, 2, FLOOR_B6F_W4, "Pestilian"), Hero(37, 3, FLOOR_B6F_W4, "Zoidack"),
    Hero(37, 4, FLOOR_B6F_W4, "Dagady"), Hero(37, 5, FLOOR_B6F_W4, "Ross"), Hero(37, 6, FLOOR_B5F_W4, "Telcontar"), Hero(37, 7, FLOOR_B5F_W4, "Jinsu"),
    Hero(38, 0, FLOOR_B5F_W4, "Aurelius"), Hero(38, 1, FLOOR_B5F_W4, "Cantor"), Hero(38, 2, FLOOR_B5F_W4, "Melhemia"), Hero(38, 3, FLOOR_B5F_W4, "Narza"),
    Hero(38, 4, FLOOR_B4F_W4, "Grayrat"), Hero(38, 5, FLOOR_B4F_W4, "Greystone"), Hero(38, 6, FLOOR_B4F_W4, "Reiko"), Hero(38, 7, FLOOR_B4F_W4, "Ice Jaws"),
    Hero(39, 0, FLOOR_B4F_W4, "Greymusser"), Hero(39, 1, FLOOR_B4F_W4, "Deth"), Hero(39, 2, FLOOR_B3F_W4, "Thorninside"), Hero(39, 3, FLOOR_B3F_W4, "Grandoaf"),
    Hero(39, 4, FLOOR_B3F_W4, "Elkrand"), Hero(39, 5, FLOOR_B3F_W4, "Camedhil"), Hero(39, 6, FLOOR_B3F_W4, "Camthauri"), Hero(39, 7, FLOOR_B3F_W4, "Gorlan"),
    Hero(40, 0, FLOOR_B2F_W4, "Schrombo"), Hero(40, 1, FLOOR_B2F_W4, "Mr. Rust"), Hero(40, 2, FLOOR_B2F_W4, "Yps Von Uffel"), Hero(40, 3, FLOOR_B2F_W4, "Sibilant"),
    Hero(40, 4, FLOOR_B2F_W4, "Darkhorse"), Hero(40, 5, FLOOR_B2F_W4, "Falkrin"), Hero(40, 6, FLOOR_B1F_W4, "Arioch the Kind"), Hero(40, 7, FLOOR_B1F_W4, "Raver"),
    Hero(41, 0, FLOOR_B1F_W4, "Megathus"), Hero(41, 1, FLOOR_B1F_W4, "Falon"), Hero(41, 2, FLOOR_B1F_W4, "Meth"), Hero(41, 3, FLOOR_B1F_W4, "Turlach"),
    Hero(41, 4, FLOOR_B1F_W4, "Kane"), Hero(41, 5, FLOOR_B1F_W4, "Guildenstern"), Hero(41, 6, FLOOR_B1F_W4, "Bloodmetal"), Hero(41, 7, FLOOR_B1F_W4, "Squanthead"),
    Hero(42, 0, FLOOR_B1F_W4, "Yorel"), Hero(42, 1, FLOOR_B1F_W4, "Brutus"), Hero(42, 2, FLOOR_B1F_W4, "Shadowstalker"), Hero(42, 3, FLOOR_B1F_W4, "Crom"),
    Hero(42, 4, FLOOR_B1F_W4, "Dead Eye"), Hero(42, 5, FLOOR_B1F_W4, "Grave Eater"), Hero(42, 6, FLOOR_B1F_W4, "Gramore"), Hero(42, 7, FLOOR_B1F_W4, "Mephisto"),
    Hero(43, 0, FLOOR_B1F_W4, "Trath"), Hero(43, 1, FLOOR_B1F_W4, "Black Knight"), Hero(43, 2, FLOOR_B1F_W4, "Bimbo"), Hero(43, 3, FLOOR_B1F_W4, "Asplund"),
    Hero(43, 4, FLOOR_B1F_W4, "Venasus"), Hero(43, 5, FLOOR_B1F_W4, "Jomer"), Hero(43, 6, FLOOR_B1F_W4, "Hawkman"), Hero(43, 7, FLOOR_B1F_W4, "Zirkonian"),
    Hero(44, 0, FLOOR_B1F_W4, "Zapp"), Hero(44, 1, FLOOR_B1F_W4, "Quwert"), Hero(44, 2, FLOOR_B1F_W4, "Thunderwalker"), Hero(44, 3, FLOOR_B1F_W4, "Thor II"),
    Hero(44, 4, FLOOR_B1F_W4, "Darjon'"), Hero(44, 5, FLOOR_B1F_W4, "Sprocket"), Hero(44, 6, FLOOR_B1F_W4, "Grote"), Hero(44, 7, FLOOR_B1F_W4, "Strident"),
    Hero(45, 0, FLOOR_B1F_W4, "Nubs"), Hero(45, 1, FLOOR_B1F_W4, "Fortek"), Hero(45, 2, FLOOR_B1F_W4, "Crysanis"), Hero(45, 3, FLOOR_B1F_W4, "Broadsword"),
    Hero(45, 4, FLOOR_B1F_W4, "Khanical"), Hero(45, 5, FLOOR_B1F_W4, "Omer"), Hero(45, 6, FLOOR_B1F_W4, "Loki"), Hero(45, 7, FLOOR_B1F_W4, "Venim"),
    Hero(46, 0, FLOOR_B1F_W4, "Odin"), Hero(46, 1, FLOOR_B1F_W4, "Diggero"), Hero(46, 2, FLOOR_B1F_W4, "Dalamar"), Hero(46, 3, FLOOR_B1F_W4, "Subati"),
    Hero(46, 4, FLOOR_B1F_W4, "Auggie"), Hero(46, 5, FLOOR_B1F_W4, "Rah"), Hero(46, 6, FLOOR_B1F_W4, "Kefer"), Hero(46, 7, FLOOR_B1F_W4, "Blade"),
    Hero(47, 0, FLOOR_B1F_W4, "Isis"), Hero(47, 1, FLOOR_B1F_W4, "Ares"), Hero(47, 2, FLOOR_B1F_W4, "Raistlin"), Hero(47, 3, FLOOR_B1F_W4, "Less"),
    Hero(47, 4, FLOOR_B1F_W4, "Nermal"), Hero(47, 5, FLOOR_B1F_W4, "Kazy Dain"), Hero(47, 6, FLOOR_B10F_W4, "Inner Guardiant"), Hero(47, 7, FLOOR_B10F_W4, "Middle Guardian"),
    Hero(48, 0, FLOOR_B10F_W4, "Outer Guardian"), Hero(48, 1, FLOOR_B10F_W4, "Pyramid Guard"), Hero(48, 2, FLOOR_B9F_W4, "Private (A)"), Hero(48, 3, FLOOR_B9F_W4, "Private (B)"),
    Hero(48, 4, FLOOR_B9F_W4, "Private (C)"), Hero(48, 5, FLOOR_B9F_W4, "Private (D)"), Hero(48, 6, FLOOR_B9F_W4, "Private (E)"), Hero(48, 7, FLOOR_B9F_W4, "Corporal (A)"),
    Hero(49, 0, FLOOR_B9F_W4, "Corporal (B)"), Hero(49, 1, FLOOR_B9F_W4, "Corporal (C)"), Hero(49, 2, FLOOR_B9F_W4, "Corporal (D)"), Hero(49, 3, FLOOR_B9F_W4, "Corporal (E)"),
    Hero(49, 4, FLOOR_B9F_W4, "Corporal (F)"), Hero(49, 5, FLOOR_B9F_W4, "Sergeant"), Hero(49, 6, FLOOR_B9F_W4, "Lieutenant (A)"), Hero(49, 7, FLOOR_B9F_W4, "Lieutenant (B)"),
    Hero(50, 0, FLOOR_B9F_W4, "Lieutenant (C)"), Hero(50, 1, FLOOR_B9F_W4, "Lieutenant (D)"), Hero(50, 2, FLOOR_B9F_W4, "1st Lieutenant"), Hero(50, 3, FLOOR_B9F_W4, "Captain"),
    Hero(50, 4, FLOOR_B9F_W4, "Hellhound"), Hero(50, 5, FLOOR_B9F_W4, "Hellpuppy"), Hero(50, 6, FLOOR_B8F_W4, "Golem"), Hero(50, 7, FLOOR_B8F_W4, "Glum"),
    Hero(51, 0, FLOOR_B7F_W4, "Dreampainter"), Hero(51, 1, FLOOR_B6F_W4, "Jesse the Smith"), Hero(51, 2, FLOOR_B6F_W4, "Sentinel"), Hero(51, 3, FLOOR_B5F_W4, "Meleager Blue"),
    Hero(51, 4, FLOOR_B5F_W4, "Silverstripe"), Hero(51, 5, FLOOR_B5F_W4, "Purple Emperor"), Hero(51, 6, FLOOR_B5F_W4, "Golden Danaid"), Hero(51, 7, FLOOR_B5F_W4, "Mistress Flavia"),
    Hero(52, 0, FLOOR_B5F_W4, "Io"), Hero(52, 1, FLOOR_B5F_W4, "Lappet"), Hero(52, 2, FLOOR_B5F_W4, "Gaudy Sphinx"), Hero(52, 3, FLOOR_B5F_W4, "Emperor Tau"),
    Hero(52, 4, FLOOR_B5F_W4, "Death's Head"), Hero(52, 5, FLOOR_B5F_W4, "John ap Griffin"), Hero(52, 6, FLOOR_CASTLE_1F_W4, "Crysohon"), Hero(52, 7, FLOOR_CASTLE_1F_W4, "Arthur"),
    Hero(53, 0, FLOOR_CASTLE_1F_W4, "Francis"), Hero(53, 1, FLOOR_CASTLE_1F_W4, "Max"), Hero(53, 2, FLOOR_CASTLE_1F_W4, "Guntar"), Hero(53, 3, FLOOR_CASTLE_1F_W4, "Corwin"),
    Hero(53, 4, FLOOR_CASTLE_1F_W4, "Morton"), Hero(53, 5, FLOOR_CASTLE_1F_W4, "Jocko"), Hero(53, 6, FLOOR_CASTLE_1F_W4, "Vlad"), Hero(53, 7, FLOOR_CASTLE_1F_W4, "Erich"),
    Hero(54, 0, FLOOR_CASTLE_1F_W4, "Tristen"), Hero(54, 1, FLOOR_CASTLE_1F_W4, "1st Sq Albrecht"), Hero(54, 2, FLOOR_CASTLE_1F_W4, "Leopold"), Hero(54, 3, FLOOR_CASTLE_1F_W4, "Severin"),
    Hero(54, 4, FLOOR_CASTLE_1F_W4, "Keene"), Hero(54, 5, FLOOR_CASTLE_1F_W4, "Tenaka"), Hero(54, 6, FLOOR_CASTLE_1F_W4, "Wolfgang"), Hero(54, 7, FLOOR_CASTLE_1F_W4, "Elanor"),
    Hero(55, 0, FLOOR_CASTLE_1F_W4, "Earth"), Hero(55, 1, FLOOR_CASTLE_1F_W4, "Fire"), Hero(55, 2, FLOOR_CASTLE_1F_W4, "Air"), Hero(55, 3, FLOOR_CASTLE_1F_W4, "Water"),
    Hero(55, 4, FLOOR_CASTLE_1F_W4, "Pig-I-Iggy"), Hero(55, 5, FLOOR_CASTLE_1F_W4, "Fireslinger"), Hero(55, 6, FLOOR_CASTLE_1F_W4, "Brightblade"), Hero(55, 7, FLOOR_CASTLE_1F_W4, "Crom"),
    Hero(56, 0, FLOOR_CASTLE_1F_W4, "AC/DC"), Hero(56, 1, FLOOR_CASTLE_1F_W4, "Falon"), Hero(56, 2, FLOOR_CASTLE_2F_W4, "Duchess Khadijah"), Hero(56, 3, FLOOR_CASTLE_2F_W4, "Duchess Wanda"),
    Hero(56, 4, FLOOR_CASTLE_2F_W4, "Duchess Diana"), Hero(56, 5, FLOOR_CASTLE_2F_W4, "Duchess Kuneguna"), Hero(56, 6, FLOOR_CASTLE_2F_W4, "Countess Amber"), Hero(56, 7, FLOOR_CASTLE_2F_W4, "Counteess Mara"),
    Hero(57, 0, FLOOR_CASTLE_2F_W4, "Master El"), Hero(57, 1, FLOOR_CASTLE_2F_W4, "Mistress Aravis"), Hero(57, 2, FLOOR_CASTLE_2F_W4, "Mistress Jaella"), Hero(57, 3, FLOOR_CASTLE_2F_W4, "Mistress Alisoun"),
    Hero(57, 4, FLOOR_CASTLE_2F_W4, "Master Steffan"), Hero(57, 5, FLOOR_CASTLE_2F_W4, "Mistress Anne"), Hero(57, 6, FLOOR_CASTLE_2F_W4, "Baron Goodwyn"), Hero(57, 7, FLOOR_CASTLE_2F_W4, "Master Sigismund"),
    Hero(58, 0, FLOOR_CASTLE_2F_W4, "Master Johannes"), Hero(58, 1, FLOOR_CASTLE_2F_W4, "Mistress Gabriella"), Hero(58, 2, FLOOR_CASTLE_2F_W4, "Mistress Arwen"), Hero(58, 3, FLOOR_CASTLE_2F_W4, "Mistress Salaamallah"),
    Hero(58, 4, FLOOR_CASTLE_2F_W4, "Cormac Kyle"), Hero(58, 5, FLOOR_CASTLE_2F_W4, "Patri"), Hero(58, 6, FLOOR_CASTLE_2F_W4, "Krisha"), Hero(58, 7, FLOOR_CASTLE_2F_W4, "Alison"),
    Hero(59, 0, FLOOR_CASTLE_2F_W4, "Mitchell"), Hero(59, 1, FLOOR_CASTLE_2F_W4, "Luke"), Hero(59, 2, FLOOR_CASTLE_3F_W4, "Sir Manfred"), Hero(59, 3, FLOOR_CASTLE_3F_W4, "Sir Magnus"),
    Hero(59, 4, FLOOR_CASTLE_3F_W4, "Sir Hrymgnar"), Hero(59, 5, FLOOR_CASTLE_3F_W4, "Duke Sir Hanno"), Hero(59, 6, FLOOR_CASTLE_3F_W4, "Master Feral"), Hero(59, 7, FLOOR_CASTLE_3F_W4, "Sir Vykor"),
    Hero(60, 0, FLOOR_CASTLE_2F_W4, "Tuck"), Hero(60, 1, FLOOR_CASTLE_2F_W4, "Sezmar"), Hero(60, 2, FLOOR_CASTLE_2F_W4, "Sarah"), Hero(60, 3, FLOOR_CASTLE_2F_W4, "Moradin"),
    // Offset 60, bit 5 is intentionally unused
    Hero(60, 4, FLOOR_CASTLE_2F_W4, "Prospero"), Hero(60, 6, FLOOR_CASTLE_1F_W4, "Rendor"), Hero(60, 7, FLOOR_CASTLE_1F_W4, "Khan"),
    Hero(61, 0, FLOOR_CASTLE_1F_W4, "Joachim Deeg"), Hero(61, 1, FLOOR_CASTLE_1F_W4, "Sorriman"), Hero(61, 2, FLOOR_CASTLE_1F_W4, "Loktar"), Hero(61, 3, FLOOR_CASTLE_1F_W4, "Gomez"),
    Hero(61, 4, FLOOR_CASTLE_2F_W4, "Sir Patri"), Hero(61, 5, FLOOR_CASTLE_2F_W4, "Baron Elspeth"), Hero(61, 6, FLOOR_CASTLE_2F_W4, "Baron Yosef"), Hero(61, 7, FLOOR_CASTLE_2F_W4, "Baron Eofn"),
    Hero(62, 0, FLOOR_CASTLE_2F_W4, "Baron Leonard"), Hero(62, 1, FLOOR_CASTLE_2F_W4, "Baron Algernon"), Hero(62, 2, FLOOR_CASTLE_3F_W4, "Duke Akbar"), Hero(62, 3, FLOOR_CASTLE_3F_W4, "Duke Siegfried"),
    Hero(62, 4, FLOOR_CASTLE_3F_W4, "Duke Cariadoc"), Hero(62, 5, FLOOR_CASTLE_3F_W4, "Duke Vissevald"), Hero(62, 6, FLOOR_CASTLE_3F_W4, "Duke Hasdrubal"), Hero(62, 7, FLOOR_CASTLE_3F_W4, "Duke Ronald"),
    Hero(63, 0, FLOOR_CASTLE_2F_W4, "Tower Sentry"), Hero(63, 1, FLOOR_CASTLE_2F_W4, "Herald"), Hero(63, 2, FLOOR_CASTLE_2F_W4, "Pikeman (A)"), Hero(63, 3, FLOOR_CASTLE_2F_W4, "Pikeman (B)"),
    Hero(63, 4, FLOOR_CASTLE_2F_W4, "Pikeman (C)"), Hero(63, 5, FLOOR_CASTLE_2F_W4, "Pikeman (D)"), Hero(63, 6, FLOOR_CASTLE_2F_W4, "Pikeman (E)"), Hero(63, 7, FLOOR_CASTLE_2F_W4, "Watch Officer"),
    Hero(64, 0, FLOOR_CASTLE_3F_W4, "Crossbowman (A)"), Hero(64, 1, FLOOR_CASTLE_3F_W4, "Crossbowman (B)"), Hero(64, 2, FLOOR_CASTLE_3F_W4, "Crossbowman (C)"), Hero(64, 3, FLOOR_CASTLE_3F_W4, "Crossbowman (D)"),
    Hero(64, 4, FLOOR_CASTLE_3F_W4, "Crossbowman (E)"), Hero(64, 5, FLOOR_CASTLE_3F_W4, "Crossbowman (F)"), Hero(64, 6, FLOOR_CASTLE_3F_W4, "The Innkeyper"), Hero(64, 7, FLOOR_CASTLE_3F_W4, "Hear No"),
    Hero(65, 0, FLOOR_CASTLE_3F_W4, "See No"), Hero(65, 1, FLOOR_CASTLE_3F_W4, "Speak No"), Hero(65, 2, FLOOR_CASTLE_3F_W4, "Feel No"), Hero(65, 3, FLOOR_CASTLE_3F_W4, "Taste No"),
    // Offset 65, bits 5-7 are intentionally unused
    Hero(65, 4, FLOOR_CASTLE_3F_W4, "Think a Little"),
    Hero(66, 3, FLOOR_CASTLE_3F_W4, "Hawkwind")
]
W4_DUPLICATE_ADVENTURERS = [
    // Four adventurers appear on both B3F and B2F, against the same target address. Same with four adventurers appearing on both B2F and B1F
    // These addresses should contribute to both possible floors, unless we're looking at *all* floors (to prevent double-counting)
    Hero(26, 4, FLOOR_B2F_W4, "Teut Weidemann"), Hero(26, 5, FLOOR_B2F_W4, "Darty"), Hero(28, 3, FLOOR_B2F_W4, "The Bros. kohlen"), Hero(28, 4, FLOOR_B2F_W4, "Mad Dog"),
    Hero(29, 0, FLOOR_B1F_W4, "Philthy"), Hero(29, 1, FLOOR_B1F_W4, "Goraukar"), Hero(30, 7, FLOOR_B1F_W4, "Gulthalion"), Hero(31, 0, FLOOR_B1F_W4, "Armanir"),
]





// --- W5 SPECIFIC CONSTANTS   <W5 CONS> ---


W5_ACTION_STATE = {
    "MAZE": 7,         // Includes post-battle reward screen
    "PRE_BATTLE": 8,   // Includes friendly enemy choice screen
    "BATTLE": 11,
    "NPC_INTERACT": 29
}

W5_TEXT_IDS = {
    "TITLE_SCREEN_FROM_MAIN_MENU": 0,
    "GAME_END_FINAL_TEXT": 0x50,
    "LEVEL_UP_STATS": 0x1ba,
    "OK": 0x270,
    "GAME_END_ABRIEL_SPELL_OFFERING": 0x2c3,
    "POOL_AFFECTED": 0x311,  // "And is affected!"
    "POOL_UNAFFECTED": 0x312,  // "But nothing happened"
    "GENTLE_POOL_HEALED": 0x314,
    "GENTLE_POOL_CURED": 0x316,
    "GENTLE_POOL_REVIVED": 0x317,
    "POST_BATTLE_EXPERIENCE_GAIN": 0x39f,
    "IHALON_FAVOR_CHOICE": 0x3d1,
    "KILLING_MONSTER_WITH_ATTACK": 0x564,
    "DISPELLING_MONSTERS": 0x583,  // Includes failing (dispelling 0 monsters)
    "MONSTER_TAKING_DAMAGE": 0x5b5,
    "GETTING_ITEM": 0x836,
    "SELLING_OR_TRADING_WITH_NPC": 0x2b65,
    "GIVING_GOLD_TO_NPC": 0x2b73,
    "SAFE_DEPOSIT_BOX_OPENING": 0x3ee2,
    "LEAVING_PLAYHOUSE_MYSTERY_THEATRE": 0x40e2,
    "RIDING_ICE_FERRY": 0x4106,
    "AT_STAGNANT_BOG": 0x4151,
    "LAUGHING_KETTLE_100_GP_HINT": 0x479a,
    "LAUGHING_KETTLE_500_GP_HINT": 0x47a4,
    "LAUGHING_KETTLE_1000_GP_HINT": 0x47af,
    "LAUGHING_KETTLE_2500_GP_HINT": 0x47b9,
    "LAUGHING_KETTLE_5000_GP_HINT": 0x47c5,
    "LAUGHING_KETTLE_10000_GP_HINT": 0x47d7,
    "BUYING_INFO_FROM_DWARF_NPC": 0x4998,
    "BUYING_INFO_FROM_THIEF_NPC": 0x4c54,
    "BUYING_INFO_FROM_LADY_NPC": 0x4e48,
    "EVIL_EYES_THIRD_VISION": 0x503d,
    "LORD_OF_CLUBS_TIME_RESPONSE": 0x50ac,
    "LORD_OF_CLUBS_KINGDOM_RESPONSE": 0x50b5,
    "LORD_OF_CLUBS_NATURE_RESPONSE": 0x50bf,
    "LORD_OF_DIAMONDS_TIME_RESPONSE": 0x510f,
    "LORD_OF_DIAMONDS_KINGDOM_RESPONSE": 0x511a,
    "LORD_OF_DIAMONDS_NATURE_RESPONSE": 0x5123,
    "LORD_OF_HEARTS_TIME_RESPONSE": 0x5173,
    "LORD_OF_HEARTS_KINGDOM_RESPONSE": 0x517e,
    "LORD_OF_HEARTS_NATURE_RESPONSE": 0x5187,
    "LORD_OF_SPADES_TIME_RESPONSE": 0x51d7,
    "LORD_OF_SPADES_KINGDOM_RESPONSE": 0x51e2,
    "LORD_OF_SPADES_NATURE_RESPONSE": 0x51eb,
    "MAIN_LLYLGAMYN_MENU": 0x755c,
    "IDENTIFY_ITEM_SUCCESS": 0x75f2,
    "FRIENDLY_MONSTER_CHOOSE": 0x765f,
    "MALOR_CHOOSING_COORDINATES": 0x7868,
    "TITLE_SCREEN_LOADED": 0xfffe  // For W5, the text ID goes from 0 -> 0xfffe when the title screen finishes loading
}

W5_ITEM_IDS = {
    "RUBBER_DUCK": 3,
    "HOLY_BASHER": 12,
    "THIEVES_BOW": 14,
    "LEATHER_PLUS_1": 33,
    "ROBINSWORD": 45,
    "MASTER_KATANA": 47,
    "MAGES_YEW_BOW": 54,
    "CONE_OF_FIRE": 64,
    "BRACERS_PLUS_1": 66,
    "LONG_SWORD_PLUS_3": 67,
    "PLATE_MAIL_PLUS_3": 68,
    "SHIELD_PRO_MAGI": 69,
    "GLOVES_OF_MYRDALL": 72,
    "SYLVAN_BOW": 74,
    "MURAMASA_KATANA": 75,
    "ODINSWORD": 76,
    "GOLD_PLATE_PLUS_5": 77,
    "RING_OF_SOLITUDE": 82,
    "SCROLL_OF_DIALKO": 98,
    "KING_OF_DIAMONDS": 101,
    "QUEEN_OF_HEARTS": 102,
    "JACK_OF_SPADES": 103,
    "ACE_OF_CLUBS": 104,
    "MUNKE_WAND": 105,
    "LIGHTNING_ROD": 106,
    "LARK_IN_A_CAGE": 107,
    "STAFF_OF_WATER": 108,
    "STAFF_OF_FIRE": 109,
    "STAFF_OF_AIR": 110,
    "STAFF_OF_EARTH": 111,
    "GOLD_MEDALLION": 113,
    "ICE_KEY": 114,
    "SKELETON_KEY": 117,
    "POCKETWATCH": 118,
    "PETRIFIED_DEMON": 120,
    "GOLD_KEY": 121,
    "BLUE_CANDLE": 122,
    "JEWELED_SCEPTER": 123,
    "POTION_OF_SPIRIT_AWAY": 124,
    "HACKSAW": 125,
    "BOTTLE_OF_RUM": 126,
    "SILVER_KEY": 127,
    "BAG_OF_TOKENS": 128,
    "BRASS_KEY": 129,
    "ORB_OF_LLYLGAMYN": 130,
    "HOLY_TALISMAN": 132
}

// Items with an identify cost of at least 10,000 G at Boltac's
W5_HIGH_COST_IDENTIFY_ITEMS = [
    "LONG_SWORD_PLUS_3", "PLATE_MAIL_PLUS_3", "SHIELD_PRO_MAGI", "GLOVES_OF_MYRDALL", "SYLVAN_BOW", "MURAMASA_KATANA", "ODINSWORD",
    "GOLD_PLATE_PLUS_5", "RING_OF_SOLITUDE", "MUNKE_WAND", "LIGHTNING_ROD", "LARK_IN_A_CAGE", "STAFF_OF_WATER", "STAFF_OF_FIRE",
    "STAFF_OF_AIR", "STAFF_OF_EARTH", "GOLD_MEDALLION", "POCKETWATCH", "HOLY_TALISMAN"
]

W5_MONSTER_OFFSETS = {
    "LALA_MOO_MOO": 0x15A
}

W5_MONSTER_IDS = {
    "GOLEM_A": 26,
    "SORN": 127,
    "TRITON": 146,
    "LALA_MOO_MOO": 171
}


// Each adventurer's status and alignment is tracked as BxAASSSS, where S = status, A = alignment, and B is sometimes set for unknown reasons
W5_ALIGNMENT_BITMASK = 48  // 0b0011_0000
// Each adventurer's race and class is tracked as xCCCxRRR, where R = race and C = class
W5_CLASS_BITMASK = 112  // 0b0111_0000
// Each item in the inventory is tracked as xxCCEEII, where I = identified, E = equipped, C = cursed
W5_EQUIPPED_ITEM_BITMASK = 3     // 0b0000_0011
W5_IDENTIFIED_ITEM_BITMASK = 12  // 0b0000_1100
W5_CURSED_ITEM_BITMASK = 48      // 0b0011_0000

// Output after applying the alignment bitmask to adventurers
GOOD_ALIGNMENT_W5 = 16     // 0x10
NEUTRAL_ALIGNMENT_W5 = 32  // 0x20
EVIL_ALIGNMENT_W5 = 48     // 0x30
// Output after applying the class bitmask to adventurers
FIGHTER_CLASS_W5 = 0       // 0
MAGE_CLASS_W5 = 16         // 0x10
PRIEST_CLASS_W5 = 32       // 0x20
THIEF_CLASS_W5 = 48        // 0x30
BISHOP_CLASS_W5 = 64       // 0x40
SAMURAI_CLASS_W5 = 80      // 0x50
LORD_CLASS_W5 = 96         // 0x60
NINJA_CLASS_W5 = 112       // 0x70

// Note: W5_P1_INVENTORY_ADDRESS + W5_ADVENTURER_MODEL_SIZE = P2 inventory address
//       W5_P1_INVENTORY_ADDRESS + (W5_ADVENTURER_MODEL_SIZE * 2) = P3 inventory address, etc
W5_ADVENTURER_MODEL_SIZE = 0xD4
W5_P1_RACE_CLASS_ADDRESS = 0xD0512
W5_P1_STATUS_ALIGNMENT_ADDRESS = 0xD0513
W5_P1_KNOWN_MAGE_SPELLS_ADDRESS = 0xD0515
W5_P1_KNOWN_PRIEST_SPELLS_ADDRESS = 0xD0519
W5_P1_REMAINING_MAGE_SPELL_SLOTS_ADDRESS = 0xD051D
W5_P1_REMAINING_PRIEST_SPELL_SLOTS_ADDRESS = 0xD0524
W5_P1_LEVEL_ADDRESS = 0xD0534
W5_P1_MARK_OF_ABRIEL_ADDRESS = 0xD0591
W5_P1_DEATH_COUNT_ADDRESS = 0xD0544
W5_P1_KILL_COUNT_ADDRESS = 0xD0562
W5_P1_INVENTORY_SIZE_ADDRESS = 0xD0564
W5_P1_INVENTORY_ADDRESS = 0xD0565
W5_P1_COMBAT_ACTON_ADDRESS = 0xC2710
// Note: W5_ENEMY_1_GROUP_1_HP_ADDRESS + W5_ENEMY_MODEL_SIZE = HP of enemy 2 in group 1
//       W5_ENEMY_1_GROUP_1_HP_ADDRESS + (W5_ENEMY_MODEL_SIZE * 2) = HP of enemy 3 in group 1
//       W5_ENEMY_1_GROUP_1_HP_ADDRESS + W5_ENEMY_GROUP_MODEL_SIZE + (W5_ENEMY_MODEL_SIZE * 2) = HP of enemy 3 in group 2, etc
W5_ENEMY_MODEL_SIZE = 52
W5_ENEMY_GROUP_MODEL_SIZE = 52
W5_ENEMY_1_GROUP_1_HP_ADDRESS = 0xC3174

W5_NPC_DATA_MODEL_SIZE = 4
W5_BASE_NPC_ALIGNMENT_ADDRESS = 0xC2681

W5_MALOR_ACTION_ID = 0x13a3
W5_ABRIEL_ACTION_ID = 0x13a6

W5_ALL_MAGE_SPELLS = 0xFFFFFFFE  // There is no mage spell at position 1
W5_ALL_PRIEST_SPELLS = 0xFFFFFFFF


// Floor IDs
FLOOR_LLYLGAMYN = 0
FLOOR_B1F_W5 = 1
FLOOR_B2F_W5 = 2
FLOOR_B3F_W5 = 3
FLOOR_B4F_W5 = 4
FLOOR_B5F_W5 = 5
FLOOR_B6F_W5 = 6
FLOOR_B7F_W5 = 7
FLOOR_B8F_W5 = 8
FLOOR_B777F_W5 = 8  // Floor 777 shares the ID with floor 8 - they are only differentiated by their coordinates

// Floors B8F and B777F both have the same ID
// Anything within the bounding box of [(118,118) -> (140,140)] is on B8F. Everywhere else on that floor is B777F
W5_FLOOR_B8F_MINIMUM_XY_POSITION = 118
W5_FLOOR_B8F_MAXIMUM_XY_POSITION = 140


// Relevant coordinates for W5 achievements

W5_B1F_MAZE_ENTRANCE = Coordinates(FLOOR_B1F_W5, 129, 129)
W5_GBLI_GEDOOK_LOCATION = Coordinates(FLOOR_B1F_W5, 137, 153)
W5_B1F_STAIRS_TO_B2F_LOCATION = Coordinates(FLOOR_B1F_W5, 136, 157)
W5_B1F_CHUTE_TO_B6F_LOCATION = Coordinates(FLOOR_B1F_W5, 147, 123)
W5_B2F_RUBY_WARLOCK_LOCATION = Coordinates(FLOOR_B2F_W5, 122, 132)
W5_B2F_DRAGONS_FLAGON_ENTRANCE = Coordinates(FLOOR_B2F_W5, 142, 138)
W5_B2F_FOUL_SMELLING_POOL_LOCATION = Coordinates(FLOOR_B2F_W5, 113, 117)
W5_B3F_MOSERS_MYSTIC_MOAT_LOCATION = Coordinates(FLOOR_B3F_W5, 132, 106)
W5_B4F_ELEVATOR_LOCATION = Coordinates(FLOOR_B4F_W5, 136, 125)
W5_B4F_LONG_HALLWAY_ENTRANCE = Coordinates(FLOOR_B4F_W5, 144, 125)
W5_B4F_FOGGY_POOL_LOCATION = Coordinates(FLOOR_B4F_W5, 138, 120)
W5_B5F_ELEVATOR_LOCATION = Coordinates(FLOOR_B5F_W5, 136, 125)
W5_B5F_CRYSTAL_BALLROOM_ENTRANCE = Coordinates(FLOOR_B5F_W5, 131, 136)
W5_B5F_LADIES_TOILETTE_LOCATION = Coordinates(FLOOR_B5F_W5, 141, 143)
W5_B5F_GENTLE_POOL_LOCATION = Coordinates(FLOOR_B5F_W5, 109, 128)
W5_B5F_SOUTH_STAIRS_TO_B6F_LOCATION = Coordinates(FLOOR_B5F_W5, 123, 98)
W5_B5F_WEST_STAIRS_TO_B6F_LOCATION = Coordinates(FLOOR_B5F_W5, 116, 128)
W5_B5F_EAST_CHUTE_TO_B6F_LOCATION = Coordinates(FLOOR_B5F_W5, 144, 121)
W5_B6F_STAIRS_TO_B7F_LOCATION = Coordinates(FLOOR_B6F_W5, 139, 102)
W5_B6F_STAGNANT_BOG_LOCATION = Coordinates(FLOOR_B6F_W5, 152, 128)
W5_B777F_NORTHWEST_EXIT_LOCATION = Coordinates(FLOOR_B777F_W5, 16, 21)
W5_B777F_NORTHEAST_EXIT_LOCATION = Coordinates(FLOOR_B777F_W5, 206, 69)
W5_B777F_SOUTHWEST_EXIT_LOCATION = Coordinates(FLOOR_B777F_W5, 148, 223)

W5_ALL_LOCATIONS_LEADING_TO_B6F = [
    W5_B1F_CHUTE_TO_B6F_LOCATION, W5_B5F_SOUTH_STAIRS_TO_B6F_LOCATION, W5_B5F_WEST_STAIRS_TO_B6F_LOCATION, W5_B5F_EAST_CHUTE_TO_B6F_LOCATION
]
W5_DRAGONS_FLAGON_ALL_ROOMS = [Coordinates(FLOOR_B2F_W5, 141, 137), Coordinates(FLOOR_B2F_W5, 142, 137), Coordinates(FLOOR_B2F_W5, 143, 137),
    Coordinates(FLOOR_B2F_W5, 141, 138), Coordinates(FLOOR_B2F_W5, 142, 138), Coordinates(FLOOR_B2F_W5, 143, 138)
]
W5_DEN_OF_THIEVES_ALL_ROOMS = [Coordinates(FLOOR_B4F_W5, 138, 126), Coordinates(FLOOR_B4F_W5, 139, 126),
    Coordinates(FLOOR_B4F_W5, 138, 127), Coordinates(FLOOR_B4F_W5, 139, 127)
]
W5_GHOSTS_NEST_ALL_ROOMS = [Coordinates(FLOOR_B777F_W5, 206, 66), Coordinates(FLOOR_B777F_W5, 207, 66), Coordinates(FLOOR_B777F_W5, 209, 66),
    Coordinates(FLOOR_B777F_W5, 208, 65), Coordinates(FLOOR_B777F_W5, 208, 66), Coordinates(FLOOR_B777F_W5, 208, 67)
]

// List of all items in W5 -- What category they belong to, and what offset their collection is tracked by
W5_ITEMS = [Item(0x172, "Rubber Duck", MISC), Item(0x174, "Dagger", WEAPON), Item(0x176, "Staff", WEAPON), Item(0x178, "Short Sword", WEAPON), Item(0x17a, "Long Sword", WEAPON),
    Item(0x17c, "Mace", WEAPON), Item(0x17e, "Battle Axe", WEAPON), Item(0x180, "Pike", WEAPON), Item(0x182, "War Hammer", WEAPON), Item(0x184, "Holy Basher", WEAPON),
    Item(0x186, "Long Bow", WEAPON), Item(0x188, "Thieves Bow", WEAPON), Item(0x18a, "Robes", ARMOR), Item(0x18c, "Leather Armor", ARMOR), Item(0x18e, "Chain Mail", ARMOR),
    Item(0x190, "Scale Mail", ARMOR), Item(0x192, "Plate Mail", ARMOR), Item(0x194, "Target Shield", SHIELD), Item(0x196, "Heater Shield", SHIELD), Item(0x198, "Leather Sallet", HAT),
    Item(0x19a, "Leather Gloves", GLOVES), Item(0x19c, "Short Sword +1", WEAPON), Item(0x19e, "Long Sword +1", WEAPON), Item(0x1a0, "Blackblade", WEAPON), Item(0x1a2, "Katana", WEAPON),
    Item(0x1a4, "Battle Axe +1", WEAPON), Item(0x1a6, "Morningstar", WEAPON), Item(0x1a8, "Runed Flail", WEAPON), Item(0x1aa, "Halberd", WEAPON), Item(0x1ac, "Light Crossbow", WEAPON),
    Item(0x1ae, "Leather Armor +1", ARMOR), Item(0x1b0, "Chain Mail +1", ARMOR), Item(0x1b2, "Scale Mail +1", ARMOR), Item(0x1b4, "Plate Mail +1", ARMOR),
    Item(0x1b6, "Silver Mail", ARMOR), Item(0x1b8, "Target Shield +1", SHIELD), Item(0x1ba, "Heater Shield +1", SHIELD), Item(0x1bc, "Crested Shield", SHIELD),
    Item(0x1be, "Brass Sallet", HAT), Item(0x1c0, "Iron Gloves", GLOVES), Item(0x1c2, "Bracers", MISC), Item(0x1c4, "Long Sword +2", WEAPON), Item(0x1c6, "Robinsword", WEAPON),
    Item(0x1c8, "Sword of Fire", WEAPON), Item(0x1ca, "Master Katana", WEAPON), Item(0x1cc, "Soulstealer", WEAPON), Item(0x1ce, "Battle Axe +2", WEAPON),
    Item(0x1d0, "Axe of Death", WEAPON), Item(0x1d2, "Sacred Basher", WEAPON), Item(0x1d4, "Faust Halbern", WEAPON), Item(0x1d6, "Silver Hammer", WEAPON),
    Item(0x1d8, "Mages Yew Bow", WEAPON), Item(0x1da, "Heavy Crossbow", WEAPON), Item(0x1dc, "Leather Armor +2", ARMOR), Item(0x1de, "Chain Mail +2", ARMOR),
    Item(0x1e0, "Scale Mail +2", ARMOR), Item(0x1e2, "Plate Mail +2", ARMOR), Item(0x1e4, "Scarlet Robes", ARMOR), Item(0x1e6, "Emerald Robes", ARMOR),
    Item(0x1e8, "Heater Shield +2", SHIELD), Item(0x1ea, "Bacinet", HAT), Item(0x1ec, "Cone of Fire", HAT), Item(0x1ee, "Silver Gloves", GLOVES), Item(0x1f0, "Bracers +1", MISC),
    Item(0x1f2, "Long Sword +3", WEAPON), Item(0x1f4, "Plate Mail +3", ARMOR), Item(0x1f6, "Shield Pro Magi", SHIELD), Item(0x1f8, "Jeweled Armet", HAT), Item(0x1fa, "Wizard's Cap", HAT),
    Item(0x1fc, "Gloves of Myrdall", GLOVES), Item(0x1fe, "Cloak of Capricorn", MISC), Item(0x200, "Sylvan Bow", WEAPON), Item(0x202, "Muramasa Katana", WEAPON),
    Item(0x204, "Odinsword", WEAPON), Item(0x206, "Gold Plate +5", ARMOR), Item(0x208, "Ring of Frozz", MISC), Item(0x20a, "Ring of Skulls", MISC), Item(0x20c, "Ring of Madi", MISC),
    Item(0x20e, "Ring of Jade", MISC), Item(0x210, "Ring of Solitude", MISC), Item(0x212, "Ankh of Wonder", MISC), Item(0x214, "Ankh of Power", MISC), Item(0x216, "Ankh of Life", MISC),
    Item(0x218, "Ankh of Intellect", MISC), Item(0x21a, "Ankh of Sanctity", MISC), Item(0x21c, "Ankh of Youth", MISC), Item(0x21e, "Staff of Summoning", WEAPON),
    Item(0x220, "Staff of Death", WEAPON), Item(0x222, "Scroll of Katino", MISC), Item(0x224, "Scroll of Stoning", MISC), Item(0x226, "Scroll of Fire", MISC),
    Item(0x228, "Scroll of Conjuring", MISC), Item(0x22a, "Potion of Dios", MISC), Item(0x22c, "Potion of Charming", MISC), Item(0x22e, "Potion of Latumofis", MISC),
    Item(0x230, "Potion of Dialko", MISC), Item(0x232, "Potion of Wounding", MISC), Item(0x234, "Potion of Madi", MISC), Item(0x236, "King of Diamonds", MISC),
    Item(0x238, "Queen of Hearts", MISC), Item(0x23a, "Jack of Spades", MISC), Item(0x23c, "Ace of Clubs", MISC), Item(0x23e, "Munke Wand", WEAPON), Item(0x240, "Lightning Rod", WEAPON),
    Item(0x242, "Lark in a Cage", MISC), Item(0x244, "Staff of Water", WEAPON), Item(0x246, "Staff of Fire", WEAPON), Item(0x248, "Staff of Air", WEAPON),
    Item(0x24a, "Staff of Earth", WEAPON), Item(0x24c, "Potion of Demon-Out", MISC), Item(0x24e, "Gold Medallion", MISC), Item(0x250, "Ice Key", MISC), Item(0x252, "Ticket Stubs", MISC),
    Item(0x254, "Tickets", MISC), Item(0x256, "Skeleton Key", MISC), Item(0x258, "Pocketwatch", MISC), Item(0x25a, "Battery", MISC), Item(0x25c, "Petrified Demon", MISC),
    Item(0x25e, "Gold Key", MISC), Item(0x260, "Blue Candle", MISC), Item(0x262, "Jeweled Scepter", MISC), Item(0x264, "Potion of Spirit-Away", MISC), Item(0x266, "Hacksaw", MISC),
    Item(0x268, "Bottle of Rum", MISC), Item(0x26a, "Silver Key", MISC), Item(0x26c, "Bag of Tokens", MISC), Item(0x26e, "Brass Key", MISC), Item(0x270, "Orb of Llylgamyn", MISC),
    Item(0x272, "Heart of Abriel", MISC), Item(0x274, "Holy Talisman", MISC), Item(0x276, "Amulet of Rainbows", MISC), Item(0x278, "Amulet of Screens", MISC),
    Item(0x27a, "Amulet of Flames", MISC)
]
// Items that start pre-identified from a new game. These shouldn't contribute to a "identify all misc items" achievement, but they should contribute to the "fill the museum"
// achievement since the player has a tally on the museum screen for "X found, Y remaining".
// Including these in that achievement means the in-game count is accurate compared to the reported measured value
W5_PRE_IDENTIFIED_ITEMS = [Item(0x16e, "Torch", MISC), Item(0x170, "Lantern", MISC)]


// List of all monsters in W5 -- What floor they appear on, and what offset death is tracked by
W5_MONSTERS = [Monster(4, FLOOR_B1F_W5, "Green Slime"), Monster(6, FLOOR_B1F_W5, "Lady Stinger"), Monster(8, FLOOR_B1F_W5, "Blackfly"), Monster(10, FLOOR_B1F_W5, "Leech Lizard"),
    Monster(12, FLOOR_B1F_W5, "Netherman"), Monster(14, FLOOR_B1F_W5, "Bandit"), Monster(16, FLOOR_B1F_W5, "Troll"), Monster(18, FLOOR_B1F_W5, "Magician"),
    Monster(20, FLOOR_B1F_W5, "Acolyte"), Monster(22, FLOOR_B1F_W5, "Undead Warrior"), Monster(24, FLOOR_B1F_W5, "Ice Phantom"), Monster(26, FLOOR_B1F_W5, "Fanged Toad"),
    Monster(28, FLOOR_B2F_W5, "Stilette"), Monster(30, FLOOR_B2F_W5, "Black Bat"), Monster(32, FLOOR_B2F_W5, "Raven"), Monster(34, FLOOR_B2F_W5, "Lvl 4 Fighter"),
    Monster(36, FLOOR_B2F_W5, "Bon Bon"), Monster(38, FLOOR_B2F_W5, "Conjurer"), Monster(40, FLOOR_B2F_W5, "Berserker"), Monster(42, FLOOR_B2F_W5, "Gwylion"),
    Monster(44, FLOOR_B2F_W5, "Scarecrow"), Monster(46, FLOOR_B2F_W5, "Hellhound"), Monster(48, FLOOR_B2F_W5, "Gypsy"), Monster(50, FLOOR_B2F_W5, "Jackalwere"),
    Monster(52, FLOOR_B2F_W5, "Pink Mushroom"), Monster(54, FLOOR_B2F_W5, "Demon Imp"), Monster(56, FLOOR_B2F_W5, "Golem (A)"), Monster(58, FLOOR_B2F_W5, "Mustard Slime"),
    Monster(60, FLOOR_B2F_W5, "Scorpion"), Monster(62, FLOOR_B3F_W5, "Wereboar"), Monster(64, FLOOR_B3F_W5, "Tiger"), Monster(66, FLOOR_B3F_W5, "Giant Spider"),
    Monster(68, FLOOR_B3F_W5, "Magsmen"), Monster(70, FLOOR_B3F_W5, "Amazon"), Monster(72, FLOOR_B3F_W5, "Samurai"), Monster(74, FLOOR_B3F_W5, "Shugenja"),
    Monster(76, FLOOR_B3F_W5, "Toga Llama"), Monster(78, FLOOR_B3F_W5, "Rotted Vapor"), Monster(80, FLOOR_B3F_W5, "Minotaur"), Monster(82, FLOOR_B3F_W5, "King Cobra"),
    Monster(84, FLOOR_B3F_W5, "Wyvern"), Monster(86, FLOOR_B3F_W5, "Demon Dog"), Monster(88, FLOOR_B3F_W5, "Ghoul"), Monster(90, FLOOR_B3F_W5, "Ghast"),
    Monster(92, FLOOR_B4F_W5, "Night Locust"), Monster(94, FLOOR_B4F_W5, "Gorilla"), Monster(96, FLOOR_B4F_W5, "Gargoyle"), Monster(98, FLOOR_B4F_W5, "Basilisk"),
    Monster(100, FLOOR_B4F_W5, "Blackblade"), Monster(102, FLOOR_B4F_W5, "Lvl 8 Thief"), Monster(104, FLOOR_B4F_W5, "Qui-Sang Monk"), Monster(106, FLOOR_B4F_W5, "Warlock"),
    Monster(108, FLOOR_B4F_W5, "Druid"), Monster(110, FLOOR_B4F_W5, "Haudy Bawder"), Monster(112, FLOOR_B4F_W5, "Firedrake"), Monster(114, FLOOR_B4F_W5, "Assassin (A)"),
    Monster(116, FLOOR_B4F_W5, "Medusa"), Monster(118, FLOOR_B4F_W5, "Smoke Demon"), Monster(120, FLOOR_B4F_W5, "Armor Eater"), Monster(122, FLOOR_B4F_W5, "Shigetzu"),
    Monster(124, FLOOR_B4F_W5, "Kalkydri"), Monster(126, FLOOR_B4F_W5, "Wight"), Monster(128, FLOOR_B5F_W5, "Master Thief"), Monster(130, FLOOR_B5F_W5, "Royal Guard"),
    Monster(132, FLOOR_B5F_W5, "Hatamoto"), Monster(134, FLOOR_B5F_W5, "Quack"), Monster(136, FLOOR_B5F_W5, "Joker of Death"), Monster(138, FLOOR_B5F_W5, "Royal Lord"),
    Monster(140, FLOOR_B5F_W5, "Royal Lady"), Monster(142, FLOOR_B5F_W5, "Green Dragon"), Monster(144, FLOOR_B5F_W5, "Werewolf"), Monster(146, FLOOR_B5F_W5, "Vampire"),
    Monster(148, FLOOR_B5F_W5, "Frankenstein"), Monster(150, FLOOR_B5F_W5, "Quasimodo"), Monster(152, FLOOR_B5F_W5, "Black Knight"), Monster(154, FLOOR_B5F_W5, "Night Mare"),
    Monster(156, FLOOR_B5F_W5, "The Beauty"), Monster(158, FLOOR_B5F_W5, "The Beast"), Monster(160, FLOOR_B6F_W5, "Yeti"), Monster(162, FLOOR_B6F_W5, "Barbarian"),
    Monster(164, FLOOR_B6F_W5, "Frost Giant"), Monster(166, FLOOR_B6F_W5, "Snow Cat"), Monster(168, FLOOR_B6F_W5, "Yomama"), Monster(170, FLOOR_B6F_W5, "Ancient"),
    Monster(172, FLOOR_B6F_W5, "Troglodyte"), Monster(174, FLOOR_B6F_W5, "Bloodweir"), Monster(176, FLOOR_B6F_W5, "Freezie"), Monster(178, FLOOR_B6F_W5, "White Mushroom"),
    Monster(180, FLOOR_B6F_W5, "Blank Stare"), Monster(182, FLOOR_B6F_W5, "Swamp Thing"), Monster(184, FLOOR_B6F_W5, "Mighty Oak"), Monster(186, FLOOR_B6F_W5, "Wraith"),
    Monster(188, FLOOR_B6F_W5, "Lich"), Monster(190, FLOOR_B6F_W5, "Efreeti"), Monster(192, FLOOR_B6F_W5, "Will O' Wisp"), Monster(194, FLOOR_B7F_W5, "Fire Elemental"),
    Monster(196, FLOOR_B7F_W5, "Water Elemental"), Monster(198, FLOOR_B7F_W5, "Air Elemental"), Monster(200, FLOOR_B7F_W5, "Earth Elemental"), Monster(202, FLOOR_B7F_W5, "Ropav Dica"),
    Monster(204, FLOOR_B7F_W5, "High Ninja"), Monster(206, FLOOR_B7F_W5, "Silent Knight"), Monster(208, FLOOR_B7F_W5, "Dark Wizard"), Monster(210, FLOOR_B7F_W5, "Cardinal Fang"),
    Monster(212, FLOOR_B7F_W5, "Psyonic"), Monster(214, FLOOR_B7F_W5, "Succubus"), Monster(216, FLOOR_B7F_W5, "Manfretti's Ghost"), Monster(218, FLOOR_B7F_W5, "Unholy Terror"),
    Monster(220, FLOOR_B7F_W5, "Houdini"), Monster(222, FLOOR_B7F_W5, "Indigo Mushroom"), Monster(224, FLOOR_B7F_W5, "Gorgon"), Monster(226, FLOOR_B7F_W5, "Pit Fiend"),
    Monster(228, FLOOR_B7F_W5, "Incubus"), Monster(230, FLOOR_B7F_W5, "Cacodaemon"), Monster(232, FLOOR_B7F_W5, "Spectre"), Monster(234, FLOOR_B7F_W5, "Dragonaire"),
    Monster(236, FLOOR_B4F_W5, "Skeleton"), Monster(238, FLOOR_B7F_W5, "Murphy's Ghost"), Monster(240, FLOOR_B6F_W5, "Mane"), Monster(242, FLOOR_B7F_W5, "Halycon"),
    // Offset 250 is intentionally unused - it maps to a variant of the Air Elemental that only exists as a summoned ally to the player, and thus cannot be killed by the player
    Monster(244, FLOOR_B777F_W5, "Greater Devil"), Monster(246, FLOOR_B6F_W5, "Bleeb"), Monster(248, FLOOR_B3F_W5, "Golem (B)"),
    // Offset 256 is intentionally unused - it maps to The Gatekeeper, who is marked when you beat The SORN
    Monster(252, FLOOR_B7F_W5, "Djinni"), Monster(254, FLOOR_B777F_W5, "Greater Demon"), Monster(258, FLOOR_B8F_W5, "The SORN"),
    Monster(260, FLOOR_B8F_W5, "Clone"), Monster(262, FLOOR_B777F_W5, "Dark Lord"), Monster(264, FLOOR_B777F_W5, "Nether Demon"), Monster(266, FLOOR_B777F_W5, "Archdevil"),
    Monster(268, FLOOR_B1F_W5, "Zombie"), Monster(270, FLOOR_B1F_W5, "Werebat"), Monster(272, FLOOR_B2F_W5, "The Hurkle Beast"), Monster(274, FLOOR_B2F_W5, "The Guardian"),
    Monster(276, FLOOR_B2F_W5, "Spelunker"), Monster(278, FLOOR_B3F_W5, "Dejin Wind King"), Monster(280, FLOOR_B3F_W5, "Makara"), Monster(282, FLOOR_B3F_W5, "Sea Cobra"),
    Monster(284, FLOOR_B4F_W5, "Gold Statue"), Monster(286, FLOOR_B4F_W5, "Nessie"), Monster(288, FLOOR_B4F_W5, "Loch Baby"), Monster(290, FLOOR_B4F_W5, "Copper Demon"),
    Monster(292, FLOOR_B4F_W5, "Sly Nymph"), Monster(294, FLOOR_B6F_W5, "Lady Neptune"), Monster(296, FLOOR_B6F_W5, "Triton"), Monster(298, FLOOR_B6F_W5, "Horbule"),
    Monster(300, FLOOR_B6F_W5, "Robuna Ice King"), Monster(302, FLOOR_B7F_W5, "Kong"), Monster(304, FLOOR_B7F_W5, "Fay"), Monster(306, FLOOR_B7F_W5, "Zana Fire Queen"),
    // Offsets 314 - 344 are intentionally omitted - those map to the death counts of the NPCs, who are not tracked by this array
    Monster(308, FLOOR_B7F_W5, "Kanzi Fire King"), Monster(310, FLOOR_B7F_W5, "Dragonfinn"), Monster(312, FLOOR_B7F_W5, "Phoenix"),
    Monster(346, FLOOR_B777F_W5, "Lala Moo-Moo"), Monster(348, FLOOR_B5F_W5, "High Samurai"), Monster(350, FLOOR_B5F_W5, "Assassin (B)"), Monster(352, FLOOR_B7F_W5, "Enchanted Bard")
    // Technically Lala Moo-Moo appears on B1F instead of B777F. And Greater Devil + Greater Demon appear on both B777F and B1F, since Lala Moo-Moo's zone is in an isolated space of B1F
    // But this achievement set considers that zone to be functionally a part of B777F for its logic
]
W5_DUPLICATE_MONSTERS = [
    // Some monsters appear on multiple floors, against the same target address. These addresses should contribute to every possible floor they can appear on
    // Note that if a monster appears on multiple of B7F, B8F, and B777F, only one of those appearances is tracked in this array
    // (Since the achievement logic always treats all of these floors as a single entity)
    // For reference, duplicates on B7F and B8F: The four elementals, High Ninja, Silent Knight, Dark Wizard, Cardinal Fang, Psionic, Pit Fiend, Incubus, Cacodaemon,
    //                                           Djinni, Efreeti, Kalkydri, Mane, Succubus, Assassin (B), Enchanted Bard
    // Duplicates on B7F and B777F: Pit Fiend, Incubus, Cacodaemon, Succubus, Manfretti's Ghost, Efreeti, Mane
    Monster(6, FLOOR_B2F_W5, "Lady Stinger"),  // in addition to B1F
    Monster(12, FLOOR_B2F_W5, "Netherman"),  // in addition to B1F
    Monster(14, FLOOR_B2F_W5, "Bandit"),  // in addition to B1F
    Monster(22, FLOOR_B2F_W5, "Undead Warrior"), Monster(22, FLOOR_B3F_W5, "Undead Warrior"),  // in addition to B1F
    Monster(24, FLOOR_B2F_W5, "Ice Phantom"),  // in addition to B1F
    Monster(26, FLOOR_B2F_W5, "Fanged Toad"),  // in addition to B1F
    Monster(30, FLOOR_B1F_W5, "Black Bat"),  // in addition to B2F
    Monster(46, FLOOR_B3F_W5, "Hellhound"),  // in addition to B2F
    Monster(56, FLOOR_B1F_W5, "Golem (A)"), Monster(56, FLOOR_B3F_W5, "Golem (A)"),  // in addition to B2F
    Monster(58, FLOOR_B3F_W5, "Mustard Slime"),  // in addition to B2F
    Monster(60, FLOOR_B3F_W5, "Scorpion"),  // in addition to B2F
    Monster(78, FLOOR_B4F_W5, "Rotted Vapor"),  // in addition to B3F
    Monster(120, FLOOR_B1F_W5, "Armor Eater"), Monster(120, FLOOR_B5F_W5, "Armor Eater"), Monster(120, FLOOR_B6F_W5, "Armor Eater"),   // in addition to B4F
    Monster(124, FLOOR_B6F_W5, "Kalkydri"), Monster(124, FLOOR_B7F_W5, "Kalkydri"),  // in addition to B4F
    Monster(126, FLOOR_B5F_W5, "Wight"), Monster(126, FLOOR_B6F_W5, "Wight"),  // in addition to B4F
    Monster(186, FLOOR_B5F_W5, "Wraith"),  // in addition to B6F
    Monster(188, FLOOR_B5F_W5, "Lich"),  // in addition to B6F
    Monster(190, FLOOR_B7F_W5, "Efreeti"),  // in addition to B6F
    Monster(236, FLOOR_B5F_W5, "Skeleton"), Monster(236, FLOOR_B6F_W5, "Skeleton"),  // in addition to B4F
    Monster(240, FLOOR_B7F_W5, "Mane"),  // in addition to B6F
    Monster(248, FLOOR_B4F_W5, "Golem (B)"),  // in addition to B3F
    Monster(268, FLOOR_B3F_W5, "Zombie"),  // in addition to B1F
    Monster(350, FLOOR_B7F_W5, "Assassin (B)")  // in addition to B5F
]





// --- GENERAL LOGIC FUNCTIONS   <GENERAL> ---


// Give an address to normalizedCount and normalizedCountPrevious, and they will return either 0 or 1 if there is any data at that address
function normalizedCount(address) => word(address) / word(address)
function normalizedCountPrevious(address) => prev(word(address)) / prev(word(address))
// Give an address to normalizedCountOfData and normalizedCountOfDataPrevious, and they will return either 0 or 1 if that value is non-zero
function normalizedCountOfData(data) => data / data
function normalizedCountOfDataPrevious(data) => prev(data) / prev(data)

function is32BitNumberNegative(num) => num > 0xFF000000
function gameModeIdentifier() => byte(0x015500)





// --- W4 SPECIFIC LOGIC FUNCTIONS   <W4 FUNC> ---


function w4_isOnTitleScreen() => byte(0x0C6934) == 1
function w4_isOnLoadGameScreen() => byte(0x0CE284) == 0

function w4_fileSaveCount() => word(0x01000C)
function w4_isTreborsCurseLifted() => byte(0x0C7550)
function w4_currentTextBoxId() => word(0x0CF748)
function w4_textBoxSpeed() => byte(0x0CF6A4)

function w4_xPosition() => byte(0x0C7BF8)
function w4_yPosition() => byte(0x0C7BFC)
function w4_floor() => byte(0x0C7C00)

function w4_state() => byte(0x0C75C4)

function w4_playerIsSeeingGameEnding_classic() => any_of(W4_CLASSIC_ENDING_TEXTS, p => w4_currentTextBoxId() == W4_TEXT_IDS[p])
function w4_playerIsSeeingGameEnding_arrange() => any_of(W4_ARRANGE_ENDING_TEXTS, p => w4_currentTextBoxId() == W4_TEXT_IDS[p])

function w4_loadedGame() => prev(w4_currentTextBoxId()) == W4_TEXT_IDS["SAVELOAD_FILE_CONFIRMATION"] &&
        w4_currentTextBoxId() != W4_TEXT_IDS["SAVELOAD_FILE_CONFIRMATION"] &&
        // If the previous text ID was confirming the load and the new text ID is selecting which slot to load again, then the player cancelled loading
        // If the new text ID is anything else, then the player did not cancel and must have confirmed the load
        w4_currentTextBoxId() != W4_TEXT_IDS["SAVELOAD_SLOT_SELECTION_MENU"] &&
        w4_currentTextBoxId() != W4_TEXT_IDS["QUICKSAVELOAD_SLOT_SELECTION_MENU"] &&
        // byte 0x0CC2C0 = 1 while on the save screen and 5 while on the load screen
        w4_isOnLoadGameScreen()

// In W4, you can save and load from anywhere in the maze, so save protection must guard against loading from the title screen and mid-game
// The "loading floor" text always appears:
//   * When starting a new game, after the intro text plays
//   * When loading from either the title screen or mid-game, after the game is loaded and as the floor is loaded
//   * (At other times, such as when changing floors or casting Malor, which is not of consequence for save protection purposes)
// This ensures that, if this text is on-screen, then the pointers and addresses for W4 are all finished populating
// This resets if the player tries to load a new game (from the title screen or mid-game) or returns to the title screen to ensure that save protection
// is always active while the W4 pointers and addresses may be populating
// NOTE - This means that achievements calling w4_saveProtection MUST NOT have any unchecked "never" clauses - resetIf would reset the save protection,
// and cause the achievement to not trigger until the player loads a new floor
function w4_saveProtection(mode) => never(gameModeIdentifier() != mode ||
            w4_isOnTitleScreen() ||
            w4_loadedGame()) &&
            // Uses the final floor load text ID instead of the first floor load text ID
            // This prevents the condition from matching on the same frame that the game loads mid-maze (which would break the save protection)
            once(w4_currentTextBoxId() == W4_TEXT_IDS["FINISHING_LOADING_FLOOR"])
function w4_saveProtection_classic() => w4_saveProtection(GAME_MODE_W4C)
function w4_saveProtection_arrange() => w4_saveProtection(GAME_MODE_W4A)


// Ending-related functions
function w4_getCountOfEndingsSeenOnFile() => bitcount(0x0C8C94)
function w4_hasSeenKingEndingOnFile_classic() => bit1(0x0C8C94) == 1
function w4_hasSeenGreenSwordEndingOnFile_classic() => bit2(0x0C8C94) == 1
function w4_hasSeenBlueSwordEndingOnFile_classic() => bit3(0x0C8C94) == 1
function w4_hasSeenAmberSwordEndingOnFile_classic() => bit4(0x0C8C94) == 1
function w4_hasSeenKrisOfTruthEndingOnFile_classic() => bit5(0x0C8C94) == 1
function w4_hasSeenKingEndingOnFile_arrange() => bit1(0x0C8C94) == 1
function w4_hasSeenGoodKadortoEndingOnFile_arrange() => bit2(0x0C8C94) == 1
function w4_hasSeenKrisOfTruthEndingOnFile_arrange() => bit3(0x0C8C94) == 1
function w4_hasSeenEvilKadortoOnFile_arrange() => bit4(0x0C8C94) == 1
function w4_hasSeenNeutralKadortoOnFile_arrange() => bit5(0x0C8C94) == 1
function w4_hasSeenMarriageEndingOnFile_arrange() => bit6(0x0C8C94) == 1
function w4_hasSeenCastleFallsEndingOnFile_arrange() => bit7(0x0C8C94) == 1

function w4_playerIsSeeingFinalEnding_classic()
{
    conditions = []
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KING_ENDING_FINAL_LINE_EN"] &&
        w4_hasSeenGreenSwordEndingOnFile_classic() &&
        w4_hasSeenBlueSwordEndingOnFile_classic() &&
        w4_hasSeenAmberSwordEndingOnFile_classic() &&
        w4_hasSeenKrisOfTruthEndingOnFile_classic())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KING_ENDING_FINAL_LINE_JP"] &&
        w4_hasSeenGreenSwordEndingOnFile_classic() &&
        w4_hasSeenBlueSwordEndingOnFile_classic() &&
        w4_hasSeenAmberSwordEndingOnFile_classic() &&
        w4_hasSeenKrisOfTruthEndingOnFile_classic())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_GREEN_SWORD_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_classic() &&
        w4_hasSeenBlueSwordEndingOnFile_classic() &&
        w4_hasSeenAmberSwordEndingOnFile_classic() &&
        w4_hasSeenKrisOfTruthEndingOnFile_classic())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_BLUE_SWORD_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_classic() &&
        w4_hasSeenGreenSwordEndingOnFile_classic() &&
        w4_hasSeenAmberSwordEndingOnFile_classic() &&
        w4_hasSeenKrisOfTruthEndingOnFile_classic())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_AMBER_SWORD_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_classic() &&
        w4_hasSeenGreenSwordEndingOnFile_classic() &&
        w4_hasSeenBlueSwordEndingOnFile_classic() &&
        w4_hasSeenKrisOfTruthEndingOnFile_classic())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_EN"] &&
        w4_hasSeenKingEndingOnFile_classic() &&
        w4_hasSeenGreenSwordEndingOnFile_classic() &&
        w4_hasSeenBlueSwordEndingOnFile_classic() &&
        w4_hasSeenAmberSwordEndingOnFile_classic())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_JP"] &&
        w4_hasSeenKingEndingOnFile_classic() &&
        w4_hasSeenGreenSwordEndingOnFile_classic() &&
        w4_hasSeenBlueSwordEndingOnFile_classic() &&
        w4_hasSeenAmberSwordEndingOnFile_classic())
    
    return any_of(conditions, p => p)
}

function w4_playerIsSeeingFinalEnding_arrange()
{
    conditions = []
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_KING_ENDING_FINAL_LINE"] &&
        w4_hasSeenGoodKadortoEndingOnFile_arrange() &&
        w4_hasSeenKrisOfTruthEndingOnFile_arrange() &&
        w4_hasSeenEvilKadortoOnFile_arrange() &&
        w4_hasSeenNeutralKadortoOnFile_arrange() &&
        w4_hasSeenMarriageEndingOnFile_arrange() &&
        w4_hasSeenCastleFallsEndingOnFile_arrange())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_EVIL_KADORTO_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_arrange() &&
        w4_hasSeenGoodKadortoEndingOnFile_arrange() &&
        w4_hasSeenKrisOfTruthEndingOnFile_arrange() &&
        w4_hasSeenNeutralKadortoOnFile_arrange() &&
        w4_hasSeenMarriageEndingOnFile_arrange() &&
        w4_hasSeenCastleFallsEndingOnFile_arrange())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_NEUTRAL_KADORTO_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_arrange() &&
        w4_hasSeenGoodKadortoEndingOnFile_arrange() &&
        w4_hasSeenKrisOfTruthEndingOnFile_arrange() &&
        w4_hasSeenEvilKadortoOnFile_arrange() &&
        w4_hasSeenMarriageEndingOnFile_arrange() &&
        w4_hasSeenCastleFallsEndingOnFile_arrange())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_GOOD_KADORTO_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_arrange() &&
        w4_hasSeenKrisOfTruthEndingOnFile_arrange() &&
        w4_hasSeenEvilKadortoOnFile_arrange() &&
        w4_hasSeenNeutralKadortoOnFile_arrange() &&
        w4_hasSeenMarriageEndingOnFile_arrange() &&
        w4_hasSeenCastleFallsEndingOnFile_arrange())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_KRIS_OF_TRUTH_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_arrange() &&
        w4_hasSeenGoodKadortoEndingOnFile_arrange() &&
        w4_hasSeenEvilKadortoOnFile_arrange() &&
        w4_hasSeenNeutralKadortoOnFile_arrange() &&
        w4_hasSeenMarriageEndingOnFile_arrange() &&
        w4_hasSeenCastleFallsEndingOnFile_arrange())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_MARRIAGE_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_arrange() &&
        w4_hasSeenGoodKadortoEndingOnFile_arrange() &&
        w4_hasSeenKrisOfTruthEndingOnFile_arrange() &&
        w4_hasSeenEvilKadortoOnFile_arrange() &&
        w4_hasSeenNeutralKadortoOnFile_arrange() &&
        w4_hasSeenCastleFallsEndingOnFile_arrange())
    array_push(conditions,
        w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_CASTLE_FALLS_ENDING_FINAL_LINE"] &&
        w4_hasSeenKingEndingOnFile_arrange() &&
        w4_hasSeenGoodKadortoEndingOnFile_arrange() &&
        w4_hasSeenKrisOfTruthEndingOnFile_arrange() &&
        w4_hasSeenEvilKadortoOnFile_arrange() &&
        w4_hasSeenNeutralKadortoOnFile_arrange() &&
        w4_hasSeenMarriageEndingOnFile_arrange())
    
    return any_of(conditions, p => p)
}

// Summon-related functions
function w4_summon1Id() => byte(0x0C6AB8)
function w4_summon1Amount() => byte(0x0C6ABA)
function w4_summon2Id() => byte(0x0C6AD8)
function w4_summon2Amount() => byte(0x0C6ADA)
function w4_summon3Id() => byte(0x0C6AF8)
function w4_summon3Amount() => byte(0x0C6AFA)
function w4_summon4Id() => byte(0x0C6B18)
function w4_summon4Amount() => byte(0x0C6B1A)
function w4_summon5Id() => byte(0x0C6B38)
function w4_summon5Amount() => byte(0x0C6B3A)

W4_SUMMON_ID_AMOUNT_PAIRS = [
    [w4_summon1Id(), w4_summon1Amount()],
    [w4_summon2Id(), w4_summon2Amount()],
    [w4_summon3Id(), w4_summon3Amount()],
    [w4_summon4Id(), w4_summon4Amount()],
    [w4_summon5Id(), w4_summon5Amount()]
]

function w4_hasAnyOfSummon(summonId)
{
    conditions = []
    for pair in W4_SUMMON_ID_AMOUNT_PAIRS
    {
        array_push(conditions, pair[0] == summonId && pair[1] >= 1)
    }
    return any_of(conditions, p => p)
}

function w4_numberOfSummonsInPosition1InBattle() => byte(0x0C7ECE)
function w4_numberOfSummonsInPosition2InBattle() => byte(0x0C8062)
function w4_numberOfSummonsInPosition3InBattle() => byte(0x0C81F6)
function w4_numberOfSummonsInPosition4InBattle() => byte(0x0C838A)
function w4_numberOfSummonsInPosition5InBattle() => byte(0x0C851E)
function w4_numberOfSummonsInPosition6InBattle() => byte(0x0C86B2)


// Enemy state functions
function w4_rendorState() => byte(0x0C6B98)
function w4_jiriState() => byte(0x0C6B99)
function w4_talonState() => byte(0x0C6B9A)
function w4_greyhawkState() => byte(0x0C6B9B)
function w4_abduulState() => byte(0x0C6B9C)
function w4_arcturusState() => byte(0x0C6B9D)
function w4_sorrimanState() => byte(0x0C6B9E)
function w4_thorinState() => byte(0x0C6B9F)
function w4_myriadState() => byte(0x0C6BA0)
function w4_gomezState() => byte(0x0C6BA1)
function w4_raidenState() => byte(0x0C6BA2)
function w4_horinState() => byte(0x0C6BA3)
function w4_dorionState() => byte(0x0C6BA4)
function w4_khanState() => byte(0x0C6BA5)
function w4_argonState() => byte(0x0C6BA6)
function w4_blackthornState() => byte(0x0C6BA7)
function w4_joachimState() => byte(0x0C6BA8)
function w4_elindullState() => byte(0x0C6BA9)
function w4_loktarState() => byte(0x0C6BAA)
function w4_appletState() => byte(0x0C6BAB)
function w4_hawkwindState() => byte(0x0C6D8B)
function w4_earthShopliftingUnitState() => byte(0x0C6D30)
function w4_fireShopliftingUnitState() => byte(0x0C6D31)
function w4_airShopliftingUnitState() => byte(0x0C6D32)
function w4_waterShopliftingUnitState() => byte(0x0C6D33)


// Werdna data functions
function w4_getCurrentAlignment() => byte(0x0C7124) & WERDNA_ALIGNMENT_BITMASK
function w4_getPreviousAlignment() => prev(byte(0x0C7124)) & WERDNA_ALIGNMENT_BITMASK

function w4_werdnaCurrentHpOutsideOfCombat() => word(0x0C712E)

function w4_werdnaLevel() => word(0x0C712C)
function w4_werdnaMaxHp() => word(0x0C7130)
function w4_werdnaStatus() => byte(0x0C7125)
function w4_werdnaIsDead() => w4_werdnaStatus() & WERDNA_STATUS_BITMASK == DEAD_STATUS_VALUE

function w4_keysUpper10000() => word(0x0C7170)
function w4_keysLower10000() => word(0x0C7172)


// Oracle of Mron Functions
function w4_countOracleHintsBought() => byte(0x0C7566)
function w4_oracleOfMronSelection() => byte(0x1FFC2C)


// Item-related functions
function w4_adventurerItemPointer() => tbyte(0x0D4708)

function w4_gainedItem(itemOffset) => prev(word(w4_adventurerItemPointer() + itemOffset)) == 0 && word(w4_adventurerItemPointer() + itemOffset) == 1

function w4_itemIsNotEquipped_arrange(targetItemId)
{
    inventorySize = 10
    blackBoxInventorySize = 120
    conditions = []

    // Ugly hack that relies on the fact that in W4, each item is two 8-bit addresses where the first byte is its ID and the second byte is its status
    // So for [AA BB] where AA is ID and BB is status, we can read it as one 16-bit value 0xBBAA
    // This lets us check both ID and status at the same time in one instruction, which is needed for this specific complex condition
    itemEquippedBitmask_16Bit = 4351  // 0b0001_0000_1111_1111 - all bits from the itemId, and only the "is equipped" bit from the item status
    targetResult = targetItemId + (W4_EQUIPPED_ITEM_BITMASK * 256)

    for itemPosition in range(0, inventorySize - 1)
    {
        array_push(conditions,
            word(W4_BASE_INVENTORY_ADDRESS + 2 * itemPosition) & itemEquippedBitmask_16Bit == targetResult)
    }
    for itemPosition in range(0, blackBoxInventorySize - 1)
    {
        array_push(conditions,
            word(W4_BASE_BLACK_BOX_CONTENTS_ADDRESS + 2 * itemPosition) & itemEquippedBitmask_16Bit == targetResult)
    }
    return none_of(conditions, p => p)
}

function w4_didItemTransform_arrange(sourceItemId, targetItemId)
{
    // There's no need for a Classic variant of this function since we only check for this in the Arrange Version's achievements
    inventorySize = 10
    blackBoxInventorySize = 120
    conditions = []

    for itemPosition in range(0, inventorySize - 1)
    {
        array_push(conditions,
            prev(byte(W4_BASE_INVENTORY_ADDRESS + 2 * itemPosition)) == sourceItemId &&
                byte(W4_BASE_INVENTORY_ADDRESS + 2 * itemPosition) == targetItemId)
    }
    for itemPosition in range(0, blackBoxInventorySize - 1)
    {
        array_push(conditions,
            prev(byte(W4_BASE_BLACK_BOX_CONTENTS_ADDRESS + 2 * itemPosition)) == sourceItemId &&
                byte(W4_BASE_BLACK_BOX_CONTENTS_ADDRESS + 2 * itemPosition) == targetItemId)
    }
    return any_of(conditions, p => p)
}

function w4_isItemOfDesiredStateForGivenAddressRange(itemId, startingAddress, addressRangeSize, stateBitmask)
{
    conditions = []

    for itemPosition in range(0, addressRangeSize - 1)
    {
        array_push(conditions, byte(startingAddress + 2 * itemPosition) == itemId && byte(startingAddress + 2 * itemPosition + 1) & stateBitmask != 0)
    }
    return any_of(conditions, p => p)
}

// TODO - Cleanup if not using the delta check for Good Hope Cape
function w4_wasItemPreviouslyOfDesiredStateForGivenAddressRange(itemId, startingAddress, addressRangeSize, stateBitmask)
{
    conditions = []

    for itemPosition in range(0, addressRangeSize - 1)
    {
        array_push(conditions,
            prev(byte(W4_BASE_INVENTORY_ADDRESS + 2 * itemPosition)) == itemId &&
                prev(byte(W4_BASE_INVENTORY_ADDRESS + 2 * itemPosition + 1)) & W4_ACTIVATED_ITEM_BITMASK != 0)
    }
    return any_of(conditions, p => p)
}

function w4_isItemActivatedInWerdnaInventory(isClassic, itemId)
{
    if (isClassic)
    {
        return w4_isItemOfDesiredStateForGivenAddressRange(itemId, W4_BASE_INVENTORY_ADDRESS, 8, W4_ACTIVATED_ITEM_BITMASK)
    }
    return w4_isItemOfDesiredStateForGivenAddressRange(itemId, W4_BASE_INVENTORY_ADDRESS, 10, W4_ACTIVATED_ITEM_BITMASK)
}

// TODO - Cleanup if not using the delta check for Good Hope Cape
function w4_wasItemPreviouslyActivatedInWerdnaInventory(isClassic, itemId)
{
    if (isClassic)
    {
        return w4_wasItemPreviouslyOfDesiredStateForGivenAddressRange(itemId, W4_BASE_INVENTORY_ADDRESS, 8, W4_ACTIVATED_ITEM_BITMASK)
    }
    return w4_wasItemPreviouslyOfDesiredStateForGivenAddressRange(itemId, W4_BASE_INVENTORY_ADDRESS, 10, W4_ACTIVATED_ITEM_BITMASK)
}

// Items can only be activated while in the Black Box in Arrange Version, not in Classic Version, so we don't need a Classic variant of these functions
function w4_isItemActivatedInBlackBox(itemId)
{
    return w4_isItemOfDesiredStateForGivenAddressRange(itemId, W4_BASE_BLACK_BOX_CONTENTS_ADDRESS, 120, W4_ACTIVATED_ITEM_BITMASK)
}

// TODO - Cleanup if not using the delta check for Good Hope Cape
function w4_wasItemPreviouslyActivatedInBlackBox(itemId)
{
    return w4_wasItemPreviouslyOfDesiredStateForGivenAddressRange(itemId, W4_BASE_BLACK_BOX_CONTENTS_ADDRESS, 120, W4_ACTIVATED_ITEM_BITMASK)
}


// Battle-related functions
function w4_isInBattle() => w4_state() == W4_ACTION_STATE_BATTLE
function w4_wasInBattle() => prev(w4_state()) == W4_ACTION_STATE_BATTLE

function w4_enemy1PortraitId() => byte(0x0C7D34)

function w4_enemy1Status() => byte(0x0C7D64)
function w4_enemy2Status() => byte(0x0C7D7C)
function w4_enemy3Status() => byte(0x0C7D94)
function w4_enemy4Status() => byte(0x0C7DAC)
function w4_enemy5Status() => byte(0x0C7DC4)
function w4_enemy6Status() => byte(0x0C7DDC)

function w4_werdnaCurrentHpInCombat() => word(0x0C7DE6)
function w4_werdnaActionTargetInCombat() => word(0x0C7DEA)
function w4_werdnaPhysicalAttackDamage() => word(0x1FF9A4)

function w4_battleActionSource() => byte(0x0C887C)
function w4_currentBattleAction() => dword(0x0C8904)
// 0 for the source group is either Werdna or any enemy adventurer, 6 for the source entity is either Werdna or the sixth summon of any summon group
function w4_werdnaIsActingInCombat() => byte(0x0c8908) == 6 && w4_battleActionSource() == 0

function w4_attackTarget() => dword(0x0C8910)

// We want to track that:
//   1. The enemies are all incapacitated (dead/petrified/asleep/paralyzed)
//   2. The round is over and no sleeping enemies have woken (since the battle only ends if no sleeping enemies awaken)
//   3. Werdna is not dead (since it's possible to die and have your summons kill all remaining enemies in the same round)
// We also want to ensure that we don't treat a scenario where the player runs from combat as a won battle
function w4_battleIsWon() => w4_isInBattle() &&
        // Enemy status is set as soon as the enemy is impacted by that status, so it doesn't work well for validating case #2
        // Portrait IDs only update between rounds. And between rounds, incapacitated adventurers move down the list.
        // So if adventurers 1+2+3 are incapacitated but adventurer 4 is alive, then the portrait ID list will be [state4, 0xff, 0xff, 0xff]
        // Because of this, position 1 is only ever 0xff if *all* adventurers are incapacitated at the end of the round
        // The portrait ID list is also not updated if the player runs away, so that won't trigger a false positive
        prev(w4_enemy1PortraitId()) != ENEMY_PORTRAIT_NULL_VALUE &&
        w4_enemy1PortraitId() == ENEMY_PORTRAIT_NULL_VALUE &&
        !w4_werdnaIsDead()

function w4_werdnaIsAttacking() => w4_isInBattle() &&
        w4_werdnaIsActingInCombat() &&
        w4_currentBattleAction() == ATTACK_ACTION_ID

function w4_getPreviousHpOfWerdnasTarget()
{
    attackTarget = w4_werdnaActionTargetInCombat()
    targetHpAddress = W4_ENEMY_1_HP_ADDRESS + (attackTarget * W4_ENEMY_MODEL_SIZE)
    return prev(word(targetHpAddress))
}

function w4_getDamageDealtToWerdnasTarget()
{
    attackTarget = w4_werdnaActionTargetInCombat()
    targetHpAddress = W4_ENEMY_1_HP_ADDRESS + (attackTarget * W4_ENEMY_MODEL_SIZE)
    return prev(word(targetHpAddress)) - word(targetHpAddress)
}

function w4_werdnasAttackTargetIsDead()
{
    attackTarget = w4_werdnaActionTargetInCombat()
    targetStatusAddress = W4_ENEMY_1_STATUS_ADDRESS + (attackTarget * W4_ENEMY_MODEL_SIZE)
    return prev(byte(targetStatusAddress)) != DEAD_STATUS_VALUE && byte(targetStatusAddress) == DEAD_STATUS_VALUE
}

function w4_anyEnemyHasJustDied()
{
    enemyStatus = [w4_enemy1Status(), w4_enemy2Status(), w4_enemy3Status(), w4_enemy4Status(), w4_enemy5Status(), w4_enemy6Status()]
    return any_of(enemyStatus, p => prev(p) != DEAD_STATUS_VALUE && p == DEAD_STATUS_VALUE)
}


// Collection-related functions

function w4_getAllItemOffsetsByTag(itemTag, includeArrangeExclusiveItems)
{
    targetOffsets = []
    for item in W4_ITEMS
    {
        if item.category == itemTag || itemTag == ALL
        {
            array_push(targetOffsets, item.offset)
        }
    }
    if includeArrangeExclusiveItems
    {
        for item in W4_ARRANGE_ONLY_ITEMS
        {
            if item.category == itemTag || itemTag == ALL
            {
                array_push(targetOffsets, item.offset)
            }
        }
    }
    return targetOffsets
}

function w4_getNormalizedCountOfItemsEqualsTotalByTag(itemTag, includeArrangeExclusiveItems)
{
    targetOffsets = w4_getAllItemOffsetsByTag(itemTag, includeArrangeExclusiveItems)
    return sum_of(targetOffsets, p => normalizedCount(w4_adventurerItemPointer() + p)) == length(targetOffsets)
}

function w4_getPreviousNormalizedCountOfItemsEqualsTotalMinusOneByTag(itemTag, includeArrangeExclusiveItems)
{
    targetOffsets = w4_getAllItemOffsetsByTag(itemTag, includeArrangeExclusiveItems)
    return sum_of(targetOffsets, p => normalizedCountPrevious(w4_adventurerItemPointer() + p)) == length(targetOffsets) - 1
}

function w4_getAllAdventurerBitflagsByFloors(floorsToTarget)
{
    targetBitflags = []
    for adventurer in W4_ADVENTURERS
    {
        if array_contains(floorsToTarget, adventurer.floor) || array_contains(floorsToTarget, ALL)
        {
            array_push(targetBitflags, [adventurer.bitflag, adventurer.offset])
        }
    }
    // Skip the duplicate adventurer list if we're looking at all floors, as they're necessarily already counted in the primary list
    if !array_contains(floorsToTarget, ALL)
    {
    for adventurer in W4_DUPLICATE_ADVENTURERS
        {
            if array_contains(floorsToTarget, adventurer.floor) || array_contains(floorsToTarget, ALL)
            {
                array_push(targetBitflags, [adventurer.bitflag, adventurer.offset])
            }
        }
    }
    return targetBitflags
}

function w4_getCountOfAdventurersEqualsTotalByFloors(floorsToTarget)
{
    targetBitflags = w4_getAllAdventurerBitflagsByFloors(floorsToTarget)
    return sum_of(targetBitflags, p => bit(p[0], w4_adventurerItemPointer() + p[1])) == length(targetBitflags)
}

function w4_getPreviousCountOfAdventurersEqualsTotalMinusOneByFloors(floorsToTarget)
{
    targetBitflags = w4_getAllAdventurerBitflagsByFloors(floorsToTarget)
    return sum_of(targetBitflags, p => prev(bit(p[0], w4_adventurerItemPointer() + p[1]))) == length(targetBitflags) - 1
}

function w4_getAllItemsAndAdventurersForMuseumEqualsTotal(includeArrangeExclusiveItems)
{
    itemOffsets = w4_getAllItemOffsetsByTag(ALL, includeArrangeExclusiveItems)
    adventurerBitflags = w4_getAllAdventurerBitflagsByFloors([ALL])
    return sum_of(itemOffsets, p => normalizedCount(w4_adventurerItemPointer() + p)) +
        sum_of(adventurerBitflags, p => bit(p[0], w4_adventurerItemPointer() + p[1])) == length(itemOffsets) + length(adventurerBitflags)
}

function w4_getAllItemsAndAdventurersForMuseumPreviousEqualsTotalMinusOne(includeArrangeExclusiveItems)
{
    itemOffsets = w4_getAllItemOffsetsByTag(ALL, includeArrangeExclusiveItems)
    adventurerBitflags = w4_getAllAdventurerBitflagsByFloors([ALL])
    return sum_of(itemOffsets, p => normalizedCountPrevious(w4_adventurerItemPointer() + p)) +
        sum_of(adventurerBitflags, p => prev(bit(p[0], w4_adventurerItemPointer() + p[1]))) == length(itemOffsets) + length(adventurerBitflags) - 1
}


// Generator functions for achievements
function w4_achievementLogicForFloorTransition_classic(previousFloor, targetFloor) => gameModeIdentifier() == GAME_MODE_W4C &&
        w4_saveProtection_classic() &&
        prev(w4_floor()) == previousFloor && w4_floor() == targetFloor
function w4_achievementLogicForFloorTransition_arrange(previousFloor, targetFloor) => gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        prev(w4_floor()) == previousFloor && w4_floor() == targetFloor

function w4_achievementLogicForGainingItem_classic(itemOffset) => gameModeIdentifier() == GAME_MODE_W4C &&
        w4_saveProtection_classic() &&
        w4_gainedItem(itemOffset)
function w4_achievementLogicForGainingItem_arrange(itemOffset) => gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        w4_gainedItem(itemOffset)

function w4_achievementLogicForKillingParties_classic(targetParty1State, targetParty2State, targetFloor) => gameModeIdentifier() == GAME_MODE_W4C &&
        w4_saveProtection_classic() &&
        once(targetParty1State == ALIVE && targetParty2State == ALIVE &&
            never(w4_floor() != targetFloor ||
                w4_currentTextBoxId() == W4_TEXT_IDS["STARTING_LOADING_FLOOR"] ||
                w4_currentTextBoxId() == W4_TEXT_IDS["ACCESSING_PENTAGRAM"])
        ) &&
        targetParty1State == KILLED && targetParty2State == KILLED
function w4_achievementLogicForKillingAdventurerWithSummon_arrange(targetEnemyState, summonId) => gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        w4_wasInBattle() &&
        prev(targetEnemyState) == ALIVE && targetEnemyState == KILLED &&
        w4_hasAnyOfSummon(summonId)

function w4_achievementLogicForAllItemsWithTag_classic(itemTag) => w4_getPreviousNormalizedCountOfItemsEqualsTotalMinusOneByTag(itemTag, false) &&
        measured(w4_getNormalizedCountOfItemsEqualsTotalByTag(itemTag, false),
            when=w4_saveProtection_classic() && gameModeIdentifier() == GAME_MODE_W4C)
function w4_achievementLogicForAllItemsWithTag_arrange(itemTag) => w4_getPreviousNormalizedCountOfItemsEqualsTotalMinusOneByTag(itemTag, true) &&
        measured(w4_getNormalizedCountOfItemsEqualsTotalByTag(itemTag, true),
            when=w4_saveProtection_arrange() && gameModeIdentifier() == GAME_MODE_W4A)

function w4_achievementLogicForAllAdventurersOnFloors_classic(floorsToTarget) => w4_getPreviousCountOfAdventurersEqualsTotalMinusOneByFloors(floorsToTarget) &&
        measured(w4_getCountOfAdventurersEqualsTotalByFloors(floorsToTarget),
            when=w4_saveProtection_classic() && gameModeIdentifier() == GAME_MODE_W4C)
function w4_achievementLogicForAllAdventurersOnFloors_arrange(floorsToTarget) => w4_getPreviousCountOfAdventurersEqualsTotalMinusOneByFloors(floorsToTarget) &&
        measured(w4_getCountOfAdventurersEqualsTotalByFloors(floorsToTarget),
            when=w4_saveProtection_arrange() && gameModeIdentifier() == GAME_MODE_W4A)

function w4_achievementLogicForFullMuseum_classic() => w4_getAllItemsAndAdventurersForMuseumPreviousEqualsTotalMinusOne(false) &&
        measured(w4_getAllItemsAndAdventurersForMuseumEqualsTotal(false),
            when=w4_saveProtection_classic() && gameModeIdentifier() == GAME_MODE_W4C)
function w4_achievementLogicForFullMuseum_arrange() => w4_getAllItemsAndAdventurersForMuseumPreviousEqualsTotalMinusOne(true) &&
        measured(w4_getAllItemsAndAdventurersForMuseumEqualsTotal(true),
            when=w4_saveProtection_arrange() && gameModeIdentifier() == GAME_MODE_W4A)





// --- W5 SPECIFIC LOGIC FUNCTIONS   <W5 FUNC> ---


function w5_isOnTitleScreen() => byte(0x0EABAC) == 1
function w5_currentTextBoxId() => word(0x0E5700)

function w5_justEnteredMaze() => byte(0x0C1AFC) == 1
// These variables are all set on the stack in memory, and unfortunately there's no easy way to read them
// (0xc1c1c tracks which adventurer you're hovering over before you inspect them, but then nothing but the stack variable keeps track as you tab through adventurers with L/R)
// So we need to be a bit ugly with the code here and hard code the scenarios
// When inspecting adventurers and their items in town at Gilgamesh's Tavern, these are the addresses to use
function w5_campIndexOfInspectedAdventurer_atTavern() => byte(0x1FFA64)
function w5_campIdentifyTargetItem_atTavern() => byte(0x1FFD54)
// When you have just entered the maze and not yet left camp (!w5_justEnteredMaze), these addresses are to be used
function w5_campIndexOfInspectedAdventurer_inMazeNormally() => byte(0x1FF98C)
function w5_campIdentifyTargetItem_inMazeNormally() => byte(0x1FFC7C)
function w5_ihalonFavorChoice_inMazeNormally() => byte(0x1FFB80)
// These three functions are only to be used if w5_justEnteredMaze()
function w5_campIndexOfInspectedAdventurer_justEnteredMaze() => byte(0x1FFA4C)
function w5_campIdentifyTargetItem_justEnteredMaze() => byte(0x1FFD3C)
function w5_ihalonFavorChoice_justEnteredMaze() => byte(0x1FFC40)

function w5_xPosition() => byte(0x0C3F70)
function w5_yPosition() => byte(0x0C3F74)
function w5_floor() => byte(0x0C3F7C)

function w5_targetSwimDepth() => byte(0x1FF114)
function w5_currentDivingAdventurerId() => byte(0x1FF21A)

function w5_state() => byte(0x0C2674)

function w5_isAtCoordinates(coordinates) => w5_xPosition() == coordinates.xPosition &&
        w5_yPosition() == coordinates.yPosition &&
        w5_floor() == coordinates.floor
function w5_isAtAnyOfCoordinatesOnCurrentFloor(coordinateList) => any_of(
        coordinateList,
        p => w5_xPosition() == p.xPosition && w5_yPosition() == p.yPosition)
function w5_isOnB8F() => w5_floor() == FLOOR_B8F_W5 &&
        w5_xPosition() >= W5_FLOOR_B8F_MINIMUM_XY_POSITION &&
        w5_xPosition() <= W5_FLOOR_B8F_MAXIMUM_XY_POSITION &&
        w5_yPosition() >= W5_FLOOR_B8F_MINIMUM_XY_POSITION &&
        w5_yPosition() <= W5_FLOOR_B8F_MAXIMUM_XY_POSITION

// In W5, you cannot load a save mid-game, only from the W5 title screen
// So save protection here is entirely focused on not triggering achievements early as a player loads a game from the title screen
// This pauses all achievements while on the title screen, or while loading the title screen
// (since some values can be volatile then, and the game mode is set to W5 a slight amount of time before isOnTitleScreen is set to true)
// Since a loaded game always starts the player off in Llylgamyn (even if they saved mid-maze), the save protection turns off as soon as
// the player reaches the Llylgamyn menu (which will be after the pointers and addresses for W5 are populated)
function w5_saveProtection() => disable_when(
                prev(w5_isOnTitleScreen()) || w5_currentTextBoxId() == W5_TEXT_IDS["TITLE_SCREEN_FROM_MAIN_MENU"],
            until=w5_currentTextBoxId() == W5_TEXT_IDS["MAIN_LLYLGAMYN_MENU"])


// NPC-related functions
function w5_currentNpcId() => byte(0x0C2728)

function w5_gbliGedookMet() => byte(0x0C2680)
function w5_ironoseMet() => byte(0x0C2684)
function w5_rubyWarlockMet() => byte(0x0C2688)
function w5_duckOfSparksMet() => byte(0x0C268C)
function w5_lordHienmiteyMet() => byte(0x0C2690)
function w5_loonMet() => byte(0x0C2694)
function w5_bigMaxMet() => byte(0x0C2698)
function w5_mightyYogMet() => byte(0x0C269C)
function w5_evilEyesMet() => byte(0x0C26A0)
function w5_madStomperMet() => byte(0x0C26A4)
function w5_snatchMet() => byte(0x0C26A8)
function w5_lordOfSpadesMet() => byte(0x0C26AC)
function w5_lordOfHeartsMet() => byte(0x0C26B0)
function w5_lordOfDiamondsMet() => byte(0x0C26B4)
function w5_lordOfClubsMet() => byte(0x0C26B8)
function w5_laughingKettleMet() => byte(0x0C26C4)

W5_NPC_MET_ADDRESSES = [w5_gbliGedookMet(), w5_ironoseMet(), w5_rubyWarlockMet(), w5_duckOfSparksMet(), w5_lordHienmiteyMet(),
    w5_loonMet(), w5_bigMaxMet(), w5_mightyYogMet(), w5_evilEyesMet(), w5_madStomperMet(), w5_snatchMet(), w5_lordOfSpadesMet(),
    w5_lordOfHeartsMet(), w5_lordOfDiamondsMet(), w5_lordOfClubsMet(), w5_laughingKettleMet()
]

function w5_getNormalizedCountOfNpcsMetEqualsTotal() => sum_of(W5_NPC_MET_ADDRESSES,
        p => normalizedCountOfData(p)) == length(W5_NPC_MET_ADDRESSES)
function w5_getPreviousNormalizedCountOfNpcsMetEqualsTotalMinusOne() => sum_of(W5_NPC_MET_ADDRESSES,
        p => normalizedCountOfDataPrevious(p)) == length(W5_NPC_MET_ADDRESSES) - 1

function w5_npcGoldGiftUpperFourDigits() => word(0x1FEC12)
function w5_indexOfAdventurerInteractingWithNpc() => byte(0x1FF1E8)

function w5_currentNpcAlignmentShiftedToParty()
{
    currentNpcAlignment = byte(W5_BASE_NPC_ALIGNMENT_ADDRESS + prev(w5_currentNpcId()) * W5_NPC_DATA_MODEL_SIZE)
    return prev(currentNpcAlignment) != currentNpcAlignment &&
        // For each of the six slots in your party, that adventurer must not match the NPC's old alignment
        // (e.g., if the NPC went from good -> evil, every party member must be evil or neutral)
        // This is skipped for slots above your current party size - those should not contribute
        all_of(range(0, 5),
            adventurerId => __ornext(
                w5_getCurrentAlignmentForAdventurer(adventurerId) != prev(currentNpcAlignment) ||
                w5_partySize() <= adventurerId))
}


// Party data functions
function w5_partySize() => byte(0x0D041C)

function w5_getClassForAdventurer(adventurerId) => byte(W5_P1_RACE_CLASS_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE) & W5_CLASS_BITMASK
function w5_getLevelForAdventurer(adventurerId) => word(W5_P1_LEVEL_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)
function w5_getCurrentAlignmentForAdventurer(adventurerId) => byte(W5_P1_STATUS_ALIGNMENT_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE) & W5_ALIGNMENT_BITMASK
function w5_getPreviousAlignmentForAdventurer(adventurerId) => prev(byte(W5_P1_STATUS_ALIGNMENT_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)) & W5_ALIGNMENT_BITMASK
function w5_getMarkOfAbrielSetForAdventurer(adventurerId) => bit7(W5_P1_MARK_OF_ABRIEL_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)
function w5_getDeathCountForAdventurer(adventurerId) => word(W5_P1_DEATH_COUNT_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)
function w5_getKillCountForAdventurer(adventurerId) => word(W5_P1_KILL_COUNT_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)
function w5_getKnownMageSpellsForAdventurer(adventurerId) => dword(W5_P1_KNOWN_MAGE_SPELLS_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)
function w5_getKnownPriestSpellsForAdventurer(adventurerId) => dword(W5_P1_KNOWN_PRIEST_SPELLS_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)

function w5_anyAdventurerKnowsSpells(isMageSpells, targetOutput)
{
    conditions = []
    for adventurerId in range(0, 5)
    {
        if isMageSpells
        {
            array_push(conditions,
                prev(w5_getKnownMageSpellsForAdventurer(adventurerId)) < targetOutput &&
                w5_getKnownMageSpellsForAdventurer(adventurerId) == targetOutput &&
                w5_partySize() > adventurerId)
        }
        else
        {
            array_push(conditions,
                prev(w5_getKnownPriestSpellsForAdventurer(adventurerId)) < targetOutput &&
                w5_getKnownPriestSpellsForAdventurer(adventurerId) == targetOutput &&
                w5_partySize() > adventurerId)
        }
    }
    return any_of(conditions, p => p)
}

function w5_targetAdventurerIsAlive(targetAdventurerId)
{
    statusAddressBeingChecked = W5_P1_STATUS_ALIGNMENT_ADDRESS + targetAdventurerId * W5_ADVENTURER_MODEL_SIZE
    return low4(statusAddressBeingChecked) != 5 && low4(statusAddressBeingChecked) != 6 && low4(statusAddressBeingChecked) != 7
}

function w5_targetAdventurerWasNotAlive(targetAdventurerId)
{
    statusAddressBeingChecked = W5_P1_STATUS_ALIGNMENT_ADDRESS + targetAdventurerId * W5_ADVENTURER_MODEL_SIZE
    return prev(low4(statusAddressBeingChecked)) == DEAD_STATUS_VALUE ||
        prev(low4(statusAddressBeingChecked)) == ASHES_STATUS_VALUE ||
        prev(low4(statusAddressBeingChecked)) == LOST_STATUS_VALUE
}

function w5_anyAdventurersAlignmentShifted()
{
    conditions = []
    for adventurerId in range(0, 5)
    {
        // When shifting from good to evil, battle is about to begin (because you are fighting friendly monsters)
        array_push(conditions,
            w5_getPreviousAlignmentForAdventurer(adventurerId) == GOOD_ALIGNMENT_W5 &&
            w5_getCurrentAlignmentForAdventurer(adventurerId) == EVIL_ALIGNMENT_W5 &&
            w5_partySize() > adventurerId &&
            w5_state() == W5_ACTION_STATE["PRE_BATTLE"])
        // When shifting from evil to good, the player is in the maze (because you are ignoring friendly monsters)
        array_push(conditions,
            w5_getPreviousAlignmentForAdventurer(adventurerId) == EVIL_ALIGNMENT_W5 &&
            w5_getCurrentAlignmentForAdventurer(adventurerId) == GOOD_ALIGNMENT_W5 &&
            w5_partySize() > adventurerId &&
            w5_state() == W5_ACTION_STATE["MAZE"])
    }
    return any_of(conditions, p => p)
}

function w5_targetAdventurerRecoveredSpellSlots(adventurerId)
{
    conditions = []

    currentSpellSlotAddressBeingChecked = W5_P1_REMAINING_MAGE_SPELL_SLOTS_ADDRESS + (adventurerId * W5_ADVENTURER_MODEL_SIZE)
    array_push(conditions,
        dword(currentSpellSlotAddressBeingChecked) > prev(dword(currentSpellSlotAddressBeingChecked)) &&
        w5_currentDivingAdventurerId() == adventurerId)
    array_push(conditions,
        tbyte(currentSpellSlotAddressBeingChecked + 4) > prev(tbyte(currentSpellSlotAddressBeingChecked + 4)) &&
        w5_currentDivingAdventurerId() == adventurerId)
    
    currentSpellSlotAddressBeingChecked = W5_P1_REMAINING_PRIEST_SPELL_SLOTS_ADDRESS + (adventurerId * W5_ADVENTURER_MODEL_SIZE)
    array_push(conditions,
        dword(currentSpellSlotAddressBeingChecked) > prev(dword(currentSpellSlotAddressBeingChecked)) &&
        w5_currentDivingAdventurerId() == adventurerId)
    array_push(conditions,
        tbyte(currentSpellSlotAddressBeingChecked + 4) > prev(tbyte(currentSpellSlotAddressBeingChecked + 4)) &&
        w5_currentDivingAdventurerId() == adventurerId)

    return any_of(conditions, p => p)
}

function w5_isHighLevelBishopIdentifyingHighCostItem(isAtTavern, justEnteredMaze)
{
    if isAtTavern
    {
        adventurerIndex = w5_campIndexOfInspectedAdventurer_atTavern()
        itemIndex = w5_campIdentifyTargetItem_atTavern()
    }
    else if justEnteredMaze
    {
        adventurerIndex = w5_campIndexOfInspectedAdventurer_justEnteredMaze()
        itemIndex = w5_campIdentifyTargetItem_justEnteredMaze()
        // return any_of(W5_HIGH_COST_IDENTIFY_ITEMS,
        //     p => byte(W5_P1_INVENTORY_ADDRESS + w5_campIndexOfInspectedAdventurer_address2() * W5_ADVENTURER_MODEL_SIZE +
        //         w5_campIdentifyTargetItem_address2() * 4 + 1) == W5_ITEM_IDS[p]
        // ) &&
        // w5_getLevelForAdventurer(w5_campIndexOfInspectedAdventurer_address2()) >= 9 &&
        // w5_getClassForAdventurer(w5_campIndexOfInspectedAdventurer_address2()) == BISHOP_CLASS_W5
    }
    else
    {
        adventurerIndex = w5_campIndexOfInspectedAdventurer_inMazeNormally()
        itemIndex = w5_campIdentifyTargetItem_inMazeNormally()
    }
    return any_of(W5_HIGH_COST_IDENTIFY_ITEMS,
            p => byte(W5_P1_INVENTORY_ADDRESS + adventurerIndex * W5_ADVENTURER_MODEL_SIZE + itemIndex * 4 + 1) == W5_ITEM_IDS[p]) &&
        w5_getLevelForAdventurer(adventurerIndex) >= 9 &&
        w5_getClassForAdventurer(adventurerIndex) == BISHOP_CLASS_W5
}

function w5_anyAdventurerIsHighLevelBishop()
{
    conditions = []
    for adventurerId in range(0, 5)
    {
        array_push(conditions, 
            w5_getLevelForAdventurer(adventurerId) >= 9 &&
            w5_getClassForAdventurer(adventurerId) == BISHOP_CLASS_W5)
    }
    return any_of(conditions, p => p)
}



// Item-related functions

function w5_adventurerLastInventorySlotHasItem(adventurerId, itemId)
{
    // Inventory is 0-indexed, so subtract 1 from the targetInventorySize for calculating which address to check
    targetInventorySize = byte(W5_P1_INVENTORY_SIZE_ADDRESS + (adventurerId * W5_ADVENTURER_MODEL_SIZE)) - 1
    targetInventoryFirstItemAddress = W5_P1_INVENTORY_ADDRESS + (adventurerId * W5_ADVENTURER_MODEL_SIZE)
    targetInventoryLastItemAddress = targetInventoryFirstItemAddress + 4 * targetInventorySize
    return byte(targetInventoryLastItemAddress + 1) == itemId
}

function w5_adventurerItemCountIncrementedWithNoOthersDecrementing(targetAdventurerId)
{
    conditions = []
    targetInventorySizeAddress = W5_P1_INVENTORY_SIZE_ADDRESS + (targetAdventurerId * W5_ADVENTURER_MODEL_SIZE)
    array_push(conditions, prev(byte(targetInventorySizeAddress)) == byte(targetInventorySizeAddress) - 1)
    for adventurerId in range(0, 5)
    {
        if adventurerId != targetAdventurerId
        {
            array_push(conditions,
                prev(byte(W5_P1_INVENTORY_SIZE_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE)) == byte(W5_P1_INVENTORY_SIZE_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE))
        }
    }
    return all_of(conditions, p => p)
}

function w5_interactingAdventurerTradedForItem(sourceItemId, targetItemId)
{
    conditions = []
    for itemPosition in range(0, 7)
    {
        currentItemAddressBeingChecked = W5_P1_INVENTORY_ADDRESS +
            w5_indexOfAdventurerInteractingWithNpc() * W5_ADVENTURER_MODEL_SIZE + 4 * itemPosition + 1
        array_push(conditions, w5_indexOfAdventurerInteractingWithNpc() == w5_indexOfAdventurerInteractingWithNpc() &&
            prev(byte(currentItemAddressBeingChecked)) == sourceItemId && byte(currentItemAddressBeingChecked) == targetItemId)
    }
    return w5_currentTextBoxId() == W5_TEXT_IDS["SELLING_OR_TRADING_WITH_NPC"] && any_of(conditions, p => p)
}

function w5_anyAdventurerPickedUpItem(itemId)
{
    conditions = []
    for adventurerId in range(0, 5)
    {
        array_push(conditions,
            w5_adventurerItemCountIncrementedWithNoOthersDecrementing(adventurerId) && w5_adventurerLastInventorySlotHasItem(adventurerId, itemId))
    }
    return w5_partySize() == prev(w5_partySize()) && any_of(conditions, p => p)
}

function w5_targetAdventurerDoesNotHaveItem(targetAdventurerId, targetItemId)
{
    conditions = []
    for itemPosition in range(0, 7)
    {
        currentItemAddressBeingChecked = W5_P1_INVENTORY_ADDRESS + targetAdventurerId * W5_ADVENTURER_MODEL_SIZE + 4 * itemPosition + 1
        array_push(conditions, byte(currentItemAddressBeingChecked) == targetItemId)
    }
    return none_of(conditions, p => p)
}

function w5_noAdventurerHasItem(targetItemId)
{
    conditions = []
    for adventurerId in range(0, 5)
    {
        array_push(conditions, w5_targetAdventurerDoesNotHaveItem(adventurerId, targetItemId) || w5_partySize() <= adventurerId)
    }
    return all_of(conditions, p => p)
}

function w5_anyAdventurerUncursedItem()
{
    conditions = []
    for adventurerId in range(0, 5)
    {
        for itemPosition in range(0, 7)
        {
            currentItemStatusAddressBeingChecked = W5_P1_INVENTORY_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE + 4 * itemPosition + 3
            array_push(conditions,
                prev(byte(currentItemStatusAddressBeingChecked)) & W5_CURSED_ITEM_BITMASK != 0 &&
                    byte(currentItemStatusAddressBeingChecked) & W5_CURSED_ITEM_BITMASK == 0)
        }
    }
    return any_of(conditions, p => p)
}

function w5_adventurerHasSpecificEquippedItem(targetAdventurerId, itemId)
{
    conditions = []
    for itemPosition in range(0, 7)
    {
        currentItemAddressBeingChecked = W5_P1_INVENTORY_ADDRESS + targetAdventurerId * W5_ADVENTURER_MODEL_SIZE + 4 * itemPosition + 1
        array_push(conditions, byte(currentItemAddressBeingChecked) == itemId && byte(currentItemAddressBeingChecked + 2) & W5_EQUIPPED_ITEM_BITMASK != 0)
    }
    return any_of(conditions, p => p)
}

function w5_adventurerHasNoEquippedItems(adventurerId)
{
    conditions = []
    for itemPosition in range(0, 7)
    {
        currentItemAddressBeingChecked = W5_P1_INVENTORY_ADDRESS + adventurerId * W5_ADVENTURER_MODEL_SIZE + 4 * itemPosition + 3
        array_push(conditions, byte(currentItemAddressBeingChecked) & W5_EQUIPPED_ITEM_BITMASK == 0)
    }
    return all_of(conditions, p => p)
}


// Battle-related functions
function w5_attackIsCritical() => byte(0x0C2D62) == 1
function w5_monsterGroup1Id() => byte(0x0C3150)

function w5_monsterItemPointer() => tbyte(0x0EA6B8)

function w5_indexOfAttackingAdventurerInBattle() => byte(0x1FF198)
function w5_indexOfDispellingAdventurerInBattle() => byte(0x1FF1C8)
function w5_indexOfSpellcastingAdventurerInBattle() => byte(0x1FF1E0) 

function w5_battleEnemiesDispelledCount() => byte(0x1FF00C)

// When casting a single target spell (Halito, Abriel, Badios...), which group your spell hits (from 1-4) and which entity within that group is hit
function w5_randomSingleTargetSpell_whichGroupHit() => byte(0x1FF138)
function w5_randomSingleTargetSpell_whichEnemyHit() => byte(0x1FF13C)

function w5_currentActingGroupInCombat() => word(0x1FF219)
function w5_groupTargetedByAttack() => byte(0x1FF158)

function w5_getCurrentSpellCastInCombat() => word(W5_P1_COMBAT_ACTON_ADDRESS + w5_indexOfSpellcastingAdventurerInBattle() * 4)
function w5_adventurersAreActingInCombat() => w5_currentActingGroupInCombat() == 0

function w5_enemyWasKilledBySingleTargetSpell()
{
    // Due to timing issues and the pointer chain, we can't just check "prev > 0 and current < 0"
    // Instead we just check that the text box is showing damage values, and the current target's HP is <= 0
    targetEnemyHpAddress = (W5_ENEMY_1_GROUP_1_HP_ADDRESS +
        w5_randomSingleTargetSpell_whichEnemyHit() * W5_ENEMY_MODEL_SIZE +
        (w5_randomSingleTargetSpell_whichGroupHit() - 1) * W5_ENEMY_GROUP_MODEL_SIZE)
    return (dword(targetEnemyHpAddress) == 0 || is32BitNumberNegative(dword(targetEnemyHpAddress))) &&
        w5_currentTextBoxId() == W5_TEXT_IDS["MONSTER_TAKING_DAMAGE"]
}


// Collection-related functions

function w5_getAllItemOffsetsByTag(itemTag)
{
    targetOffsets = []
    for item in W5_ITEMS
    {
        if item.category == itemTag || itemTag == ALL
        {
            array_push(targetOffsets, item.offset)
        }
    }
    // Only include the pre-identified items for the full museum total
    if itemTag == ALL
    {
        for item in W5_PRE_IDENTIFIED_ITEMS
        {
            array_push(targetOffsets, item.offset)
        }
    }
    return targetOffsets
}

function w5_getNormalizedCountOfItemsEqualsTotalByTag(itemTag)
{
    targetOffsets = w5_getAllItemOffsetsByTag(itemTag)
    return sum_of(targetOffsets, p => normalizedCount(w5_monsterItemPointer() + p)) == length(targetOffsets)
}

function w5_getPreviousNormalizedCountOfItemsEqualsTotalMinusOneByTag(itemTag)
{
    targetOffsets = w5_getAllItemOffsetsByTag(itemTag)
    return sum_of(targetOffsets, p => normalizedCountPrevious(w5_monsterItemPointer() + p)) == length(targetOffsets) - 1
}

function w5_getAllMonsterOffsetsByFloors(floorsToTarget)
{
    targetOffsets = []
    for monster in W5_MONSTERS
    {
        if array_contains(floorsToTarget, monster.floor) || array_contains(floorsToTarget, ALL)
        {
            array_push(targetOffsets, monster.offset)
        }
    }
    // Skip the duplicate monster list if we're looking at all floors, as they're necessarily already counted in the primary list
    if !array_contains(floorsToTarget, ALL)
    {
    for monster in W5_DUPLICATE_MONSTERS
        {
            if array_contains(floorsToTarget, monster.floor) || array_contains(floorsToTarget, ALL)
            {
                array_push(targetOffsets, monster.offset)
            }
        }
    }
    return targetOffsets
}

function w5_getNormalizedCountOfMonstersEqualsTotalByFloors(floorsToTarget)
{
    targetOffsets = w5_getAllMonsterOffsetsByFloors(floorsToTarget)
    return sum_of(targetOffsets, p => normalizedCount(w5_monsterItemPointer() + p)) == length(targetOffsets)
}

function w5_getPreviousNormalizedCountOfMonstersEqualsTotalMinusOneByFloors(floorsToTarget)
{
    targetOffsets = w5_getAllMonsterOffsetsByFloors(floorsToTarget)
    return sum_of(targetOffsets, p => normalizedCountPrevious(w5_monsterItemPointer() + p)) == length(targetOffsets) - 1
}

function w5_getAllItemsAndMonstersAndNpcsForMuseumEqualsTotal()
{
    itemOffsets = w5_getAllItemOffsetsByTag(ALL)
    monsterOffsets = w5_getAllMonsterOffsetsByFloors([ALL])
    return sum_of(itemOffsets, p => normalizedCount(w5_monsterItemPointer() + p)) +
        sum_of(monsterOffsets, p => normalizedCount(w5_monsterItemPointer() + p)) +
        sum_of(W5_NPC_MET_ADDRESSES, p => normalizedCountOfData(p)) == length(itemOffsets) + length(monsterOffsets) + length(W5_NPC_MET_ADDRESSES)
}

function w5_getAllItemsAndMonstersAndNpcsForMuseumPreviousEqualsTotalMinusOne()
{
    itemOffsets = w5_getAllItemOffsetsByTag(ALL)
    monsterOffsets = w5_getAllMonsterOffsetsByFloors([ALL])
    return sum_of(itemOffsets, p => normalizedCountPrevious(w5_monsterItemPointer() + p)) +
        sum_of(monsterOffsets, p => normalizedCountPrevious(w5_monsterItemPointer() + p)) +
        sum_of(W5_NPC_MET_ADDRESSES, p => normalizedCountOfDataPrevious(p)) == length(itemOffsets) + length(monsterOffsets) + length(W5_NPC_MET_ADDRESSES) - 1
}



// Generator functions for achievements
function w5_walkToCoordinatesWithoutCastingMalor(startingPosition, targetPosition) => once(
            (prev(w5_xPosition()) != startingPosition.xPosition || prev(w5_yPosition()) != startingPosition.yPosition || prev(w5_floor()) != startingPosition.floor) &&
            w5_isAtCoordinates(startingPosition)
        ) &&
        trigger_when(w5_isAtCoordinates(targetPosition)) &&
        never(w5_floor() == FLOOR_LLYLGAMYN) &&
        never(w5_currentTextBoxId() == W5_TEXT_IDS["MALOR_CHOOSING_COORDINATES"]) &&
        never((w5_getCurrentSpellCastInCombat() == W5_MALOR_ACTION_ID) && w5_state() == W5_ACTION_STATE["BATTLE"] && w5_adventurersAreActingInCombat())

function w5_walkToCoordinatesWithoutCastingMalorFromMultipleStartingLocations(startingPositions, targetPosition) => any_of(
        startingPositions, p => w5_walkToCoordinatesWithoutCastingMalor(p, targetPosition))

function w5_achievementLogicForWalkingToCoordinates(startingPosition, targetPosition) => gameModeIdentifier() == GAME_MODE_W5 &&
        w5_saveProtection() &&
        w5_walkToCoordinatesWithoutCastingMalor(startingPosition, targetPosition)

function w5_achievementLogicForGettingItem(itemId) => gameModeIdentifier() == GAME_MODE_W5 &&
        w5_saveProtection() &&
        w5_anyAdventurerPickedUpItem(itemId)

function w5_achievementLogicForTradingItem(sourceItemId, targetItemId) => gameModeIdentifier() == GAME_MODE_W5 &&
        w5_saveProtection() &&
        w5_interactingAdventurerTradedForItem(sourceItemId, targetItemId)

function w5_achievementLogicForAllItemsWithTag(itemTag) => w5_getPreviousNormalizedCountOfItemsEqualsTotalMinusOneByTag(itemTag) &&
        measured(w5_getNormalizedCountOfItemsEqualsTotalByTag(itemTag),
            when=gameModeIdentifier() == GAME_MODE_W5) &&
        w5_saveProtection()

function w5_achievementLogicForAllMonstersOnFloors(floorsToTarget) => w5_getPreviousNormalizedCountOfMonstersEqualsTotalMinusOneByFloors(floorsToTarget) &&
        measured(w5_getNormalizedCountOfMonstersEqualsTotalByFloors(floorsToTarget),
            when=gameModeIdentifier() == GAME_MODE_W5) &&
        w5_saveProtection()

function w5_achievementLogicForAllNpcs() => w5_getPreviousNormalizedCountOfNpcsMetEqualsTotalMinusOne() &&
        measured(w5_getNormalizedCountOfNpcsMetEqualsTotal(),
            when=gameModeIdentifier() == GAME_MODE_W5) &&
        w5_saveProtection()

function w5_achievementLogicForFullMuseum() => w5_getAllItemsAndMonstersAndNpcsForMuseumPreviousEqualsTotalMinusOne() &&
        measured(w5_getAllItemsAndMonstersAndNpcsForMuseumEqualsTotal(),
            when=gameModeIdentifier() == GAME_MODE_W5) &&
        w5_saveProtection()





// --- W4 CLASSIC ACHIEVEMENTS   <W4C ACH> ---


achievement(
    title = "Opened the Enclosed Hint Envelope", points = 1, type="progression",
    description = "[W4 Classic] Exit the first room of the maze",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            prev(w4_xPosition()) == W4_B10F_FIRST_ROOM_DOOR.xPosition &&
            prev(w4_yPosition()) == W4_B10F_FIRST_ROOM_DOOR.yPosition &&
            w4_xPosition() == W4_B10F_OUTSIDE_FIRST_ROOM.xPosition &&
            w4_yPosition() == W4_B10F_OUTSIDE_FIRST_ROOM.yPosition
)

achievement(
    title = "The Rough Jungle Cats", points = 3,
    description = "[W4 Classic] Defeat both Jiri's Jaguars and Rendor's Roughnecks without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_jiriState(), w4_rendorState(), FLOOR_B10F_W4)
)

achievement(
    title = "The Catacombs", points = 5, type="progression",
    description = "[W4 Classic] Reach B9F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B10F_W4, FLOOR_B9F_W4)
)

achievement(
    title = "The Spectral Safari", points = 3,
    description = "[W4 Classic] Defeat both Greyhawk's Ghostbusters and Talon's Tigers without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_greyhawkState(), w4_talonState(), FLOOR_B9F_W4)
)

achievement(
    title = "The Death of a Thousand Cuts", points = 5, type="progression",
    description = "[W4 Classic] Reach B8F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B9F_W4, FLOOR_B8F_W4)
)

achievement(
    title = "All That Glitters", points = 5,
    description = "[W4 Classic] Get the Bloodstone, Lander's Turquoise, and Amber Dragon",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            (prev(word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["BLOODSTONE"])) == 0 ||
                prev(word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["LANDERS_TURQUOISE"])) == 0 ||
                prev(word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["AMBER_DRAGON"])) == 0) &&
            (word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["BLOODSTONE"]) >= 1 &&
                word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["LANDERS_TURQUOISE"]) >= 1 &&
                word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["AMBER_DRAGON"]) >= 1)
)

achievement(
    title = "Land, Mine", points = 5,
    description = "[W4 Classic] Without using the Winged Boots, casting Malor outside of battle, or loading a save: Start from the stairs down on B8F and get both the Golden Pyrite and the Amber Dragon",
    // This achievement intentionally does not use w4_saveProtection
    // The required "never" conditions in this achievement would break that, and this achievement is not one that can realistically trigger falsely on load
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            // Use once(once(A) && B) to ensure it's done in order A -> B
            trigger_when(once(once(
                w4_floor() == W4_B8F_ENTRANCE.floor &&
                    w4_xPosition() == W4_B8F_ENTRANCE.xPosition
                    && w4_yPosition() == W4_B8F_ENTRANCE.yPosition) &&
                w4_floor() == W4_B8F_AMBER_DRAGON_LOCATION.floor &&
                    w4_xPosition() == W4_B8F_AMBER_DRAGON_LOCATION.xPosition &&
                    w4_yPosition() == W4_B8F_AMBER_DRAGON_LOCATION.yPosition)
            ) &&
            trigger_when(once(
                once(
                    w4_floor() == W4_B8F_ENTRANCE.floor &&
                    w4_xPosition() == W4_B8F_ENTRANCE.xPosition &&
                    w4_yPosition() == W4_B8F_ENTRANCE.yPosition) &&
                w4_floor() == W4_B8F_PYRITE_LOCATION.floor &&
                w4_xPosition() == W4_B8F_PYRITE_LOCATION.xPosition &&
                w4_yPosition() == W4_B8F_PYRITE_LOCATION.yPosition)
            ) &&
            once(w4_floor() == W4_B8F_ENTRANCE.floor &&
                w4_xPosition() == W4_B8F_ENTRANCE.xPosition &&
                w4_yPosition() == W4_B8F_ENTRANCE.yPosition) &&
            never(w4_werdnaIsDead()) &&
            never(w4_currentTextBoxId() == W4_TEXT_IDS["STARTING_LOADING_FLOOR"]) &&
            never(w4_currentTextBoxId() == W4_TEXT_IDS["MALOR_CHOOSING_COORDINATES"]) &&
            never(w4_isItemActivatedInWerdnaInventory(true, W4_ITEM_IDS["WINGED_BOOTS"]))
)

achievement(
    title = "Your Future is Black", points = 2,
    description = "[W4 Classic] Get the Black Box",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["BLACK_BOX"])
)

achievement(
    title = "The A-Teams", points = 3,
    description = "[W4 Classic] Defeat both Abduul's Artful Dodgers and Arcturus's Avengers without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_abduulState(), w4_arcturusState(), FLOOR_B8F_W4)
)

achievement(
    title = "The Temple of the Dreampainter", points = 5, type="progression",
    description = "[W4 Classic] Reach B7F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B8F_W4, FLOOR_B7F_W4)
)

achievement(
    title = "Sword and Sorcery", points = 5,
    description = "[W4 Classic] Get a sword from the Dreampainter's temple",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            (w4_gainedItem(W4_ITEM_OFFSETS["WEST_WIND_SWORD"]) ||
                w4_gainedItem(W4_ITEM_OFFSETS["EAST_WIND_SWORD"]) ||
                w4_gainedItem(W4_ITEM_OFFSETS["DRAGONS_CLAW"]))
)

achievement(
    title = "The Arcane Steps", points = 3,
    description = "[W4 Classic] Defeat both Sorriman's Sorcerers and Thorin's Tramplers without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_sorrimanState(), w4_thorinState(), FLOOR_B7F_W4)
)

achievement(
    title = "The Realm of the Whirling Dervish", points = 5, type="progression",
    description = "[W4 Classic] Reach B6F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B7F_W4, FLOOR_B6F_W4)
)

achievement(
    title = "What Do You Seek the Most?", points = 3,
    description = "[W4 Classic] Get the Good Hope Cape",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["GOOD_HOPE_CAPE"])
)

achievement(
    title = "The Zoo Pillagers", points = 3,
    description = "[W4 Classic] Defeat both Gomez's Gorillas and Myriad's Marauders without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_gomezState(), w4_myriadState(), FLOOR_B6F_W4)
)

achievement(
    title = "Creatures of Light and Darkness", points = 5, type="progression",
    description = "[W4 Classic] Reach B5F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B6F_W4, FLOOR_B5F_W4)
)

achievement(
    title = "The Crusaders", points = 3,
    description = "[W4 Classic] Defeat both Horin's Holy Rollers and Raiden's Raiders without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_horinState(), w4_raidenState(), FLOOR_B5F_W4)
)

achievement(
    title = "Seek the Soul", points = 3, type="progression",
    description = "[W4 Classic] Get the Dreampainter Ka",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["DREAMPAINTER_KA"])
)

achievement(
    title = "Boltac's Blimp", points = 2,
    description = "[W4 Classic] Read Boltac's advertising blimp in the sky by the Dreampainter's temple",
    trigger = gameModeIdentifier() == GAME_MODE_W4C && 
            w4_saveProtection_classic() &&
            (prev(w4_floor()) != W4_B7F_BLIMP_LOCATION.floor ||
                prev(w4_xPosition()) != W4_B7F_BLIMP_LOCATION.xPosition ||
                prev(w4_yPosition()) != W4_B7F_BLIMP_LOCATION.yPosition) &&
            w4_floor() == W4_B7F_BLIMP_LOCATION.floor &&
            w4_xPosition() == W4_B7F_BLIMP_LOCATION.xPosition &&
            w4_yPosition() == W4_B7F_BLIMP_LOCATION.yPosition
)

achievement(
    title = "Holy Hell", points = 10, type="progression",
    description = "[W4 Classic] Get the Holy Hand Grenade of Aunty Ock",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["HOLY_HAND_GRENADE"])
)

achievement(
    title = "The Maze of Wandering", points = 5, type="progression",
    description = "[W4 Classic] Reach B4F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B5F_W4, FLOOR_B4F_W4)
)

achievement(
    title = "PH Neutral", points = 3,
    description = "[W4 Classic] Wade into the pool on B4F",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            w4_floor() == FLOOR_B4F_W4 &&
            w4_getPreviousAlignment() == EVIL_ALIGNMENT_W4 &&
            w4_getCurrentAlignment() == NEUTRAL_ALIGNMENT_W4
)

achievement(
    title = "Roll Doubles", points = 2,
    description = "[W4 Classic] Get the Get Out of Jail Free card",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["GET_OUT_OF_JAIL_FREE_CARD"])
)

achievement(
    title = "The Dark Greys", points = 3,
    description = "[W4 Classic] Defeat both Khan's Kosmic Killers and Dorion's Greys without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_khanState(), w4_dorionState(), FLOOR_B4F_W4)
)

achievement(
    title = "The Cosmic Cube", points = 5, type="progression",
    description = "[W4 Classic] Reach B1F",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B4F_W4, FLOOR_B1F_W4)
)

achievement(
    title = "Reclaimed Power", points = 5, type="progression",
    description = "[W4 Classic] Become a level 10 Mage",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            prev(w4_werdnaLevel()) == 9 && w4_werdnaLevel() == 10
)

achievement(
    title = "Make Life's Wrinkles Disappear", points = 3, type="progression",
    description = "[W4 Classic] Get the Cleansing Oil",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["CLEANSING_OIL"])
)

achievement(
    title = "Buy Some \"You Know What\"", points = 3,
    description = "[W4 Classic] Get St. Trebor's Rump",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["ST_TREBORS_RUMP"])
)

achievement(
    title = "The Ringwraiths", points = 5,
    description = "[W4 Classic] Defeat both The Company and Blackthorn's Blackguards without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_argonState(), w4_blackthornState(), FLOOR_B3F_W4)
)

achievement(
    title = "The Wicked Warriors", points = 5,
    description = "[W4 Classic] Defeat both Joachim's Jihad and Elindull's Evil Elites without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_joachimState(), w4_elindullState(), FLOOR_B2F_W4)
)

achievement(
    title = "The Saints", points = 5,
    description = "[W4 Classic] Defeat both Loktar's Lucky Ladies and Applet's Angels without changing floors, reloading, or visiting a pentagram",
    trigger = w4_achievementLogicForKillingParties_classic(w4_loktarState(), w4_appletState(), FLOOR_B1F_W4)
)

achievement(
    title = "Llylgamyn", points = 10, type="progression",
    description = "[W4 Classic] Reach the surface",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B1F_W4, FLOOR_CASTLE_1F_W4)
)

achievement(
    title = "A Promise in Puce", points = 10,
    description = "[W4 Classic] Get the Dab of Puce",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["DAB_OF_PUCE"])
)

achievement(
    title = "The Mage Is a Thief", points = 3,
    description = "[W4 Classic] Kill all four members of Boltac's Anti-Shoplifting Unit (if the fight ends with Earth killed and any others alive, must reload the floor to retry)",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            prev(w4_earthShopliftingUnitState()) == ALIVE &&
            w4_earthShopliftingUnitState() == KILLED && w4_fireShopliftingUnitState() == KILLED &&
            w4_airShopliftingUnitState() == KILLED && w4_waterShopliftingUnitState() == KILLED
)

achievement(
    title = "Open Sesame", points = 2, type="progression",
    description = "[W4 Classic] Get the Inn Key",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["INN_KEY"])
)

achievement(
    title = "Rally 'Round the Banner, Cubs!", points = 2,
    description = "[W4 Classic] Get the Orb of Dreams",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["ORB_OF_DREAMS"])
)

achievement(
    title = "Accolade of the Laurels", points = 3,
    description = "[W4 Classic] Get the Arrow of Truth",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["ARROW_OF_TRUTH"])
)

achievement(
    title = "Peers of the Realm", points = 2,
    description = "[W4 Classic] Get the Maintenance Cap",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["MAINTENANCE_CAP"])
)

achievement(
    title = "Token of Grace", points = 5,
    description = "[W4 Classic] Get the Crystal Rose",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["CRYSTAL_ROSE"])
)

achievement(
    title = "A Handy Item", points = 2,
    description = "[W4 Classic] Get the Mythril Glove",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["MYTHRIL_GLOVE"])
)

achievement(
    title = "Cenotaph Secrets", points = 3,
    description = "[W4 Classic] Reach the hidden floor of the maze",
    trigger = w4_achievementLogicForFloorTransition_classic(FLOOR_B10F_W4, FLOOR_B11F_W4)
)

achievement(
    title = "Walk the Path", points = 5,
    description = "[W4 Classic] Get the Kris of Truth",
    trigger = w4_achievementLogicForGainingItem_classic(W4_ITEM_OFFSETS["KRIS_OF_TRUTH"])
)

achievement(
    title = "Put It on My Tab", points = 2,
    description = "[W4 Classic] Successfully use the Mordorcharge card to buy a hint from the Oracle of Mron",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            w4_oracleOfMronSelection() == ORACLE_MORDORCHARGE_OPTION &&
            (w4_countOracleHintsBought() > prev(w4_countOracleHintsBought()) ||
                w4_currentTextBoxId() == W4_TEXT_IDS["ORACLE_NO_MORE_HINTS"])
)

achievement(
    title = "Out of Service", points = 10,
    description = "[W4 Classic] Buy all hints from the Oracle of Mron",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            prev(w4_countOracleHintsBought()) == 41 &&
            w4_countOracleHintsBought() == 42
)

achievement(
    title = "Wizardry Master Adventurer", points = 25, type="progression",
    description = "[W4 Classic] Reach one of the five endings",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            w4_playerIsSeeingGameEnding_classic()
)

achievement(
    title = "The Overlord Werdna", points = 10,
    description = "[W4 Classic] Reach the king ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            (w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KING_ENDING_FINAL_LINE_EN"] ||
                w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KING_ENDING_FINAL_LINE_JP"])
)

achievement(
    title = "A God Am I", points = 10,
    description = "[W4 Classic] Reach any of the three normal Kadorto endings",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            (w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_GREEN_SWORD_ENDING_FINAL_LINE"] ||
                w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_BLUE_SWORD_ENDING_FINAL_LINE"] ||
                w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_AMBER_SWORD_ENDING_FINAL_LINE"])
)

achievement(
    title = "Wizardry Grandmaster Adventurer", points = 25,
    description = "[W4 Classic] Reach the enlightenment ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            (w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_EN"] ||
                w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KRIS_OF_TRUTH_ENDING_FINAL_LINE_JP"])
)

achievement(
    title = "Have You Forgotten Something?", points = 5, type="missable",
    description = "[W4 Classic] Reach one of the five endings without ever lifting the curse on Trebor",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            w4_isTreborsCurseLifted() == 0 &&
            w4_playerIsSeeingGameEnding_classic()
)

achievement(
    title = "The Stench of Power", points = 5,
    description = "[W4 Classic] Reach the king ending with Werdna's alignment set to evil",
    trigger = gameModeIdentifier() == GAME_MODE_W4C &&
            w4_saveProtection_classic() &&
            (w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KING_ENDING_FINAL_LINE_EN"] ||
                w4_currentTextBoxId() == W4_TEXT_IDS["CLASSIC_KING_ENDING_FINAL_LINE_JP"]) &&
            w4_getCurrentAlignment() == EVIL_ALIGNMENT_W4
)

achievement(
    title = "Arcanist's Arsenal", points = 10,
    description = "[W4 Classic] Get all 28 weapons across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_classic(WEAPON)
)

achievement(
    title = "Sorcerer's Suits", points = 5,
    description = "[W4 Classic] Get all 12 armors across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_classic(ARMOR)
)

achievement(
    title = "Conjurer's Cloaks", points = 10,
    description = "[W4 Classic] Get all 14 shields and cloaks across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_classic(SHIELD)
)

achievement(
    title = "Caster's Caps", points = 5,
    description = "[W4 Classic] Get all 11 helmets across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_classic(HAT)
)

achievement(
    title = "Mage's Mitts", points = 5,
    description = "[W4 Classic] Get all 4 gloves across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_classic(GLOVES)
)

achievement(
    title = "Werdna's Wares", points = 10,
    description = "[W4 Classic] Get all 46 miscellaneous items across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_classic(MISC)
)

achievement(
    title = "Purging the Prison", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B10F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B10F_W4])
)

achievement(
    title = "Clearing the Catacombs", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B9F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B9F_W4])
)

achievement(
    title = "Sweeping the Minefield", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B8F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B8F_W4])
)

achievement(
    title = "Desecrating the Temple", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B7F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B7F_W4])
)

achievement(
    title = "Stopping the Spinners", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B6F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B6F_W4])
)

achievement(
    title = "Exterminating the Insects", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B5F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B5F_W4])
)

achievement(
    title = "Traversing the Maze", points = 5,
    description = "[W4 Classic] Defeat all adventurers on B4F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B4F_W4])
)

achievement(
    title = "Dropping the Chutes", points = 10,
    description = "[W4 Classic] Defeat all adventurers on B3F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B3F_W4])
)

achievement(
    title = "Wasting the Warps", points = 10,
    description = "[W4 Classic] Defeat all adventurers on B2F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B2F_W4])
)

achievement(
    title = "Crushing the Cube", points = 10,
    description = "[W4 Classic] Defeat all adventurers on B1F across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_B1F_W4])
)

achievement(
    title = "Storming the Castle", points = 5,
    description = "[W4 Classic] Defeat all adventurers on the three castle floors across a playthrough, adding them to the Gallery of Werdna",
    trigger =  w4_achievementLogicForAllAdventurersOnFloors_classic([FLOOR_CASTLE_1F_W4, FLOOR_CASTLE_2F_W4, FLOOR_CASTLE_3F_W4])
)

achievement(
    title = "Don't Worry, You Haven't Forgotten Something", points = 50,
    description = "[W4 Classic] Completely fill the Gallery of Werdna's Classic Version pages",
    trigger = w4_achievementLogicForFullMuseum_classic()
)





// --- W4 ARRANGE ACHIEVEMENTS   <W4A ACH> ---


achievement(
    title = "Direct Control", points = 1, type="missable",
    description = "[W4 Arrange] Exit the first room of the maze without ever entering any battles (start a new game to retry)",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            trigger_when(w4_saveProtection_arrange()) &&
            w4_floor() == FLOOR_B10F_W4 &&
            trigger_when(prev(w4_xPosition()) == W4_B10F_FIRST_ROOM_DOOR.xPosition) &&
            trigger_when(prev(w4_yPosition()) == W4_B10F_FIRST_ROOM_DOOR.yPosition) &&
            trigger_when(w4_xPosition() == W4_B10F_OUTSIDE_FIRST_ROOM.xPosition) &&
            trigger_when(w4_yPosition() == W4_B10F_OUTSIDE_FIRST_ROOM.yPosition) &&
            once(w4_werdnaLevel() == 0) &&  // Ensures that this is done from a fresh save
            never(w4_isInBattle())  // Intentionally resets the save protection as well
)

achievement(
    title = "Cutthroat Throat-Cutters", points = 2,
    description = "[W4 Arrange] Defeat Rendor's Roughnecks with a Lvl 1 Ninja among your summons (Rendor must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_rendorState(), W4_SUMMON_IDS["LVL_1_NINJA"])
)

achievement(
    title = "Rainforest Rumble", points = 2,
    description = "[W4 Arrange] Defeat Jiri's Jaguars with a Leech Lizard among your summons (Jiri must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_jiriState(), W4_SUMMON_IDS["LEECH_LIZARD"])
)

achievement(
    title = "Where the Dead Live Again", points = 5, type="progression",
    description = "[W4 Arrange] Reach B9F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B10F_W4, FLOOR_B9F_W4)
)

achievement(
    title = "Impossible to Bust", points = 2,
    description = "[W4 Arrange] Defeat Greyhawk's Ghostbusters with a Demon Imp among your summons (Greyhawk must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_greyhawkState(), W4_SUMMON_IDS["DEMON_IMP"])
)

achievement(
    title = "Skinned Tigers", points = 2,
    description = "[W4 Arrange] Defeat Talon's Tigers with a Lvl 3 Ninja among your summons (Talon must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_talonState(), W4_SUMMON_IDS["LVL_3_NINJA"])
)

achievement(
    title = "Kablam!", points = 5, type="progression",
    description = "[W4 Arrange] Reach B8F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B9F_W4, FLOOR_B8F_W4)
)

achievement(
    title = "Dowsing for Spirits", points = 2,
    description = "[W4 Arrange] Locate Trebor's ghost with the Witching Rod",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["KANDI_SEARCH_SUCCESS"]
)

achievement(
    title = "Infinite Inventory", points = 2,
    description = "[W4 Arrange] Get the Black Box",
    trigger = w4_achievementLogicForGainingItem_arrange(W4_ITEM_OFFSETS["BLACK_BOX"])
)

achievement(
    title = "Adventure Cut Short", points = 2,
    description = "[W4 Arrange] Defeat Arcturus's Adventurers with a Lvl 5 Ninja among your summons (Arcturus must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_arcturusState(), W4_SUMMON_IDS["LVL_5_NINJA"])
)

achievement(
    title = "Half Damage on a Successful Dodge", points = 2,
    description = "[W4 Arrange] Defeat Abduul's Artful Dodgers with a Lvl 5 Mage among your summons (Abduul must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_abduulState(), W4_SUMMON_IDS["LVL_5_MAGE"])
)

achievement(
    title = "Art-Deco Ziggurat", points = 5, type="progression",
    description = "[W4 Arrange] Reach B7F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B8F_W4, FLOOR_B7F_W4)
)

achievement(
    title = "Counterspell", points = 2,
    description = "[W4 Arrange] Defeat Sorriman's Sorcerers with a Lvl 7 Mage among your summons (Sorriman must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_sorrimanState(), W4_SUMMON_IDS["LVL_7_MAGE"])
)

achievement(
    title = "Amputate", points = 2,
    description = "[W4 Arrange] Defeat Thorin's Tramplers with a Swordsman among your summons (Thorin must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_thorinState(), W4_SUMMON_IDS["SWORDSMAN"])
)

achievement(
    title = "What Just Happened Here?", points = 5, type="progression",
    description = "[W4 Arrange] Reach B6F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B7F_W4, FLOOR_B6F_W4)
)

achievement(
    title = "Give Them the Finger", points = 3, type="missable",
    description = "[W4 Arrange] Use an item to cast Tiltowait before becoming a level 7 Mage",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_isInBattle() &&
            w4_attackTarget() == ATTACK_TARGET_ID_NOT_SINGLE_TARGET &&
            w4_werdnaIsActingInCombat() &&
            w4_currentBattleAction() == TILTOWAIT_ACTION_ID &&
            w4_werdnaLevel() < 7
)

achievement(
    title = "Dare to Hope", points = 3,
    description = "[W4 Arrange] Activate the power of the Good Hope Cape to reduce all damage dealt to Werdna",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            // TODO - Remove delta check
            // !w4_wasItemPreviouslyActivatedInWerdnaInventory(false, W4_ITEM_IDS["GOOD_HOPE_CAPE"]) &&
            // !w4_wasItemPreviouslyActivatedInBlackBox(W4_ITEM_IDS["GOOD_HOPE_CAPE"]) &&
            (w4_isItemActivatedInWerdnaInventory(false, W4_ITEM_IDS["GOOD_HOPE_CAPE"]) || w4_isItemActivatedInBlackBox(W4_ITEM_IDS["GOOD_HOPE_CAPE"]))
)

achievement(
    title = "Bell, Book, and Candle", points = 5, type="progression",
    description = "[W4 Arrange] Get the Demonic Chimes, Arabic Diary, and Black Candle",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
                w4_saveProtection_arrange() &&
                (prev(word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["DEMONIC_CHIMES"])) == 0 ||
                    prev(word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["ARABIC_DIARY"])) == 0 ||
                    prev(word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["BLACK_CANDLE"])) == 0) &&
                (word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["DEMONIC_CHIMES"]) >= 1 &&
                    word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["ARABIC_DIARY"]) >= 1 &&
                    word(w4_adventurerItemPointer() + W4_ITEM_OFFSETS["BLACK_CANDLE"]) >= 1)
)

achievement(
    title = "With Strange Aeons, Even Death May Die", points = 2,
    description = "[W4 Arrange] Kill an enemy by reading from the Arabic Diary",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_isInBattle() &&
            w4_attackTarget() == ATTACK_TARGET_ID_NOT_SINGLE_TARGET &&
            w4_werdnaIsActingInCombat() &&
            w4_currentBattleAction() == BADI_ACTION_ID &&
            w4_anyEnemyHasJustDied()
)

achievement(
    title = "Bare-Chested Gorillas", points = 2,
    description = "[W4 Arrange] Defeat Gomez' Gorillas with an Armor Eater among your summons (Gomez must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_gomezState(), W4_SUMMON_IDS["ARMOR_EATER"])
)

achievement(
    title = "Punished Plunderers", points = 2,
    description = "[W4 Arrange] Defeat Myriad's Marauders with a Halycon among your summons (Myriad must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_myriadState(), W4_SUMMON_IDS["HALYCON"])
)

achievement(
    title = "The Silent Screams of Butterflies", points = 5, type="progression",
    description = "[W4 Arrange] Reach B5F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B6F_W4, FLOOR_B5F_W4)
)

achievement(
    title = "The Magical Transforming Cape", points = 2,
    description = "[W4 Arrange] Use the Cape of Hide to cast Malor",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_didItemTransform_arrange(W4_ITEM_IDS["CAPE_OF_HIDE_1"], W4_ITEM_IDS["CAPE_OF_HIDE_2"])
)

achievement(
    title = "Raiders of the Lost Arcana", points = 2,
    description = "[W4 Arrange] Defeat Raiden's Raiders with a Lvl 9 Mage among your summons (Raiden must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_raidenState(), W4_SUMMON_IDS["LVL_9_MAGE"])
)

achievement(
    title = "Fae Over Faith", points = 2,
    description = "[W4 Arrange] Defeat Horin's Holy Rollers with a Fairie among your summons (Horin must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_horinState(), W4_SUMMON_IDS["FAERIE"])
)

achievement(
    title = "What's East Doc?", points = 2,
    description = "[W4 Arrange] Get the Hopalong Carrot",
    trigger = w4_achievementLogicForGainingItem_arrange(W4_ITEM_OFFSETS["HOPALONG_CARROT"])
)

achievement(
    title = "Miracles on Call", points = 3,
    description = "[W4 Arrange] Use the Dreampainter Ka to heal Werdna in battle",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_isInBattle() &&
            w4_attackTarget() == 6 &&  // Werdna is target ID 6 for an action targeting an ally
            w4_werdnaIsActingInCombat() &&
            w4_currentBattleAction() == MADI_ACTION_ID &&
            prev(w4_werdnaCurrentHpInCombat()) < w4_werdnaMaxHp() &&
            w4_werdnaCurrentHpInCombat() == w4_werdnaMaxHp()
)

achievement(
    title = "Watch Where You Step!", points = 5, type="progression",
    description = "[W4 Arrange] Reach B4F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B5F_W4, FLOOR_B4F_W4)
)

achievement(
    title = "A Brilliant Escape", points = 2,
    description = "[W4 Arrange] Escape a locked cage on B4F without casting Malor",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            prev(w4_currentTextBoxId()) == W4_TEXT_IDS["USING_GET_OUT_OF_JAIL_FREE"] &&
            (w4_xPosition() != prev(w4_xPosition()) || w4_yPosition() != prev(w4_yPosition())) &&
            w4_floor() == FLOOR_B4F_W4 &&
            any_of(W4_B4F_LOCKED_CAGE_LOCATIONS, p => (prev(w4_xPosition()) == p.xPosition && prev(w4_yPosition()) == p.yPosition))
)

achievement(
    title = "Repent, Sinners!", points = 2,
    description = "[W4 Arrange] Defeat Khan's Kosmic Killers with a Lvl 10 Bishop among your summons (Khan must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_khanState(), W4_SUMMON_IDS["LVL_10_BISHOP"])
)

achievement(
    title = "Dark as Night", points = 2,
    description = "[W4 Arrange] Defeat Dorion's Greys with a Night Mare among your summons (Dorion must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_dorionState(), W4_SUMMON_IDS["NIGHT_MARE"])
)

achievement(
    title = "Insecticide", points = 3,
    description = "[W4 Arrange] Avoid a battle with a creature of light or darkness by using the Aromatic Ball",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_floor() == FLOOR_B5F_W4 &&
            w4_currentTextBoxId() == W4_TEXT_IDS["AVOIDING_BUTTERFLIES_WITH_AROMATIC_BALL"]
)

achievement(
    title = "Spend a Lifetime or Two Having Fun", points = 5, type="progression",
    description = "[W4 Arrange] Reach B1F",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B4F_W4, FLOOR_B1F_W4)
)

achievement(
    title = "Almighty Mage", points = 5,
    description = "[W4 Arrange] Become a level 10 Mage",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            prev(w4_werdnaLevel()) == 9 && w4_werdnaLevel() == 10
)

achievement(
    title = "His Holy Ass", points = 3,
    description = "[W4 Arrange] Get St. Trebor's Rump",
    trigger = w4_achievementLogicForGainingItem_arrange(W4_ITEM_OFFSETS["ST_TREBORS_RUMP"])
)

achievement(
    title = "Pirates vs Ninjas", points = 2,
    description = "[W4 Arrange] Defeat Blackthorn's Blackguards with a Lvl 9 Ninja among your summons (Blackthorn must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_blackthornState(), W4_SUMMON_IDS["LVL_9_NINJA"])
)

achievement(
    title = "Call Upon the Valar", points = 2,
    description = "[W4 Arrange] Defeat The Company with a Lvl 11 Priest among your summons (Argon must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_argonState(), W4_SUMMON_IDS["LVL_11_PRIEST"])
)

achievement(
    title = "Evil Lord Against Evil Lord", points = 2,
    description = "[W4 Arrange] Defeat Elindull's Evil Elites with a Raver Lord among your summons (Elindull must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_elindullState(), W4_SUMMON_IDS["RAVER_LORD"])
)

achievement(
    title = "Peace Be Upon You", points = 2,
    description = "[W4 Arrange] Defeat Joachim's Jihad with a Lvl 12 Priest among your summons (Joachim must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_joachimState(), W4_SUMMON_IDS["LVL_12_PRIEST"])
)

achievement(
    title = "God Doesn't Play Dice", points = 2,
    description = "[W4 Arrange] Defeat Loktar's Lucky Ladies with a Lvl 15 Priest among your summons (Loktar must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_loktarState(), W4_SUMMON_IDS["LVL_15_PRIEST"])
)

achievement(
    title = "Fallen Angels", points = 2,
    description = "[W4 Arrange] Defeat Applet's Angels with a Pit Fiend among your summons (Applet must be killed in the fight)",
    trigger = w4_achievementLogicForKillingAdventurerWithSummon_arrange(w4_appletState(), W4_SUMMON_IDS["PIT_FIEND"])
)

achievement(
    title = "This Time You Were Clever Enough to Escape", points = 10, type="progression",
    description = "[W4 Arrange] Reach the surface",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B1F_W4, FLOOR_CASTLE_1F_W4)
)

achievement(
    title = "Castle Chit-Chat", points = 2,
    description = "[W4 Arrange] Find all five puzzle hints on the first floor of the castle in one visit",
    trigger = gameModeIdentifier() == 99 &&
            w4_saveProtection_arrange() &&
            never(w4_floor() != FLOOR_CASTLE_1F_W4) &&
            measured(
                tally_of(W4_CASTLE_1F_HINT_LOCATIONS, 5,
                    p => once(w4_floor() == p.floor &&
                        w4_xPosition() == p.xPosition &&
                        w4_yPosition() == p.yPosition))
            )
)

achievement(
    title = "Let Us Inn", points = 2,
    description = "[W4 Arrange] Unlock the door to the Adventurer's Inn",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_floor() == W4_CASTLE_1F_INSIDE_INN.floor && 
            prev(w4_xPosition()) == W4_CASTLE_1F_OUTSIDE_INN.xPosition &&
            prev(w4_yPosition()) == W4_CASTLE_1F_OUTSIDE_INN.yPosition &&
            w4_xPosition() == W4_CASTLE_1F_INSIDE_INN.xPosition &&
            w4_yPosition() == W4_CASTLE_1F_INSIDE_INN.yPosition
)

achievement(
    title = "Personally, I Miss the Stables", points = 2,
    description = "[W4 Arrange] Defeat a group of adventurers in the Adventurer's Inn toilets",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_battleIsWon() &&
            w4_floor() == W4_CASTLE_2F_INN_COUNTER.floor &&
            w4_xPosition() == W4_CASTLE_2F_INN_COUNTER.xPosition &&
            w4_yPosition() == W4_CASTLE_2F_INN_COUNTER.yPosition
)

achievement(
    title = "Now Where's the Elevator?", points = 10,
    description = "[W4 Arrange] Get the Blue Ribbon at the Adventurer's Inn",
    trigger = w4_achievementLogicForGainingItem_arrange(W4_ITEM_OFFSETS["BLUE_RIBBON"])
)

achievement(
    title = "Too Fast! Slow Down!", points = 3,
    description = "[W4 Arrange] Win a battle after using the Dagger of Speed and not disabling its effect",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            trigger_when(w4_battleIsWon()) &&
            w4_textBoxSpeed() == 1 &&
            (w4_isItemActivatedInWerdnaInventory(false, W4_ITEM_IDS["DAGGER_OF_SPEED"]) ||
                w4_isItemActivatedInBlackBox(W4_ITEM_IDS["DAGGER_OF_SPEED"]))
)

achievement(
    title = "The 11F Survey Team", points = 3,
    description = "[W4 Arrange] Reach the hidden floor of the maze",
    trigger = w4_achievementLogicForFloorTransition_arrange(FLOOR_B10F_W4, FLOOR_B11F_W4)
)

achievement(
    title = "One with Everything", points = 5,
    description = "[W4 Arrange] Get the Kris of Truth",
    trigger = w4_achievementLogicForGainingItem_arrange(W4_ITEM_OFFSETS["KRIS_OF_TRUTH"])
)

achievement(
    title = "Summons' Summons", points = 3,
    description = "[W4 Arrange] Win a battle with at least 10 summons alive in total",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_battleIsWon() &&
            // The last ordinal summon group with 1 summon in it is Werdna
            // Counting up to (and not including) that group, we must sum to 10+ summons
            ((w4_numberOfSummonsInPosition6InBattle() == 1 &&
                    (prev(w4_numberOfSummonsInPosition1InBattle()) + prev(w4_numberOfSummonsInPosition2InBattle()) +
                        prev(w4_numberOfSummonsInPosition3InBattle()) + prev(w4_numberOfSummonsInPosition4InBattle()) +
                        prev(w4_numberOfSummonsInPosition5InBattle())) >= 10) ||
                (w4_numberOfSummonsInPosition6InBattle() == 0 && w4_numberOfSummonsInPosition5InBattle() == 1 &&
                    (prev(w4_numberOfSummonsInPosition1InBattle()) + prev(w4_numberOfSummonsInPosition2InBattle()) +
                        prev(w4_numberOfSummonsInPosition3InBattle()) + prev(w4_numberOfSummonsInPosition4InBattle())) >= 10) ||
                (w4_numberOfSummonsInPosition6InBattle() == 0 && w4_numberOfSummonsInPosition5InBattle() == 0 &&
                    w4_numberOfSummonsInPosition4InBattle() == 1 &&
                    (prev(w4_numberOfSummonsInPosition1InBattle()) + prev(w4_numberOfSummonsInPosition2InBattle()) +
                        prev(w4_numberOfSummonsInPosition3InBattle())) >= 10) ||
                (w4_numberOfSummonsInPosition6InBattle() == 0 && w4_numberOfSummonsInPosition5InBattle() == 0 &&
                    w4_numberOfSummonsInPosition4InBattle() == 0 && w4_numberOfSummonsInPosition3InBattle() == 1 &&
                    (prev(w4_numberOfSummonsInPosition1InBattle()) + prev(w4_numberOfSummonsInPosition2InBattle())) >= 10) ||
                (w4_numberOfSummonsInPosition6InBattle() == 0 && w4_numberOfSummonsInPosition5InBattle() == 0 &&
                    w4_numberOfSummonsInPosition4InBattle() == 0 && w4_numberOfSummonsInPosition3InBattle() == 0 &&
                    w4_numberOfSummonsInPosition2InBattle() == 1 &&
                    prev(w4_numberOfSummonsInPosition1InBattle()) >= 10))
)

achievement(
    title = "Hurricane Force", points = 3,
    description = "[W4 Arrange] Deal 25 or more damage with a physical attack from Werdna",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_werdnaIsAttacking() &&
            w4_werdnaPhysicalAttackDamage() >= 25 &&
            w4_getDamageDealtToWerdnasTarget() > 0
)

achievement(
    title = "Dual Classing Into Ninja", points = 3,
    description = "[W4 Arrange] Get a critical hit with a physical attack from Werdna",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_werdnaIsAttacking() &&
            // Werdna did not do enough damage to kill the enemy (their HP last frame was more than the damage dealt)...
            w4_getPreviousHpOfWerdnasTarget() > w4_werdnaPhysicalAttackDamage() &&
            // ...but they are dead anyway -> Werdna got a critical hit
            w4_werdnasAttackTargetIsDead()
)

achievement(
    title = "Life Finds a Way", points = 3,
    description = "[W4 Arrange] Take 50 steps with the Entropy Cloak equipped without losing HP outside of battle",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            unless(w4_isInBattle()) &&
            measured(repeated(50,
                // Teleporting with Malor is not taking a step. If your x/y position changes but the last text box was teleport confirmation, that does not count
                w4_currentTextBoxId() != W4_TEXT_IDS["MALOR_TELEPORT_CONFIRMATION"] &&
                // Using a staircase is also not taking a step. If your x/y position changes but your floor also changes, that does not count
                w4_floor() == prev(w4_floor()) &&
                (w4_xPosition() != prev(w4_xPosition()) || w4_yPosition() != prev(w4_yPosition())) &&
                // If you lose any HP outside of combat, reset the counter
                never(w4_werdnaCurrentHpOutsideOfCombat() < prev(w4_werdnaCurrentHpOutsideOfCombat())) &&
                never(w4_itemIsNotEquipped_arrange(W4_ITEM_IDS["ENTROPY_CLOAK"])))
            )
)

achievement(
    title = "Arranged Aftermath", points = 10, type="progression",
    description = "[W4 Arrange] Reach one of the seven endings",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_playerIsSeeingGameEnding_arrange()
)

achievement(
    title = "King Me", points = 10,
    description = "[W4 Arrange] Reach the king ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_KING_ENDING_FINAL_LINE"]
)

achievement(
    title = "Deicide", points = 10, type="missable",
    description = "[W4 Arrange] Reach the evil version of the Kadorto ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_EVIL_KADORTO_ENDING_FINAL_LINE"]
)

achievement(
    title = "Become a God and Rule", points = 10, type="missable",
    description = "[W4 Arrange] Reach the neutral version of the Kadorto ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_NEUTRAL_KADORTO_ENDING_FINAL_LINE"]
)

achievement(
    title = "Peace and Order", points = 10, type="missable",
    description = "[W4 Arrange] Reach the good version of the Kadorto ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_GOOD_KADORTO_ENDING_FINAL_LINE"]
)

achievement(
    title = "The World Is Yours", points = 25,
    description = "[W4 Arrange] Reach the enlightenment ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_KRIS_OF_TRUTH_ENDING_FINAL_LINE"]
)

achievement(
    title = "The End of the Human World", points = 5,
    description = "[W4 Arrange] Reach the fall of Llylgamyn ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_CASTLE_FALLS_ENDING_FINAL_LINE"]
)

achievement(
    title = "Werdna's Wedding March", points = 25,
    description = "[W4 Arrange] Reach the marriage ending",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_currentTextBoxId() == W4_TEXT_IDS["ARRANGE_MARRIAGE_ENDING_FINAL_LINE"]
)

achievement(
    title = "Secret Second Summons", points = 25,
    description = "[W4 Arrange] Defeat Hawkwind with at least three surviving summons exclusive to New Game Plus",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            prev(w4_hawkwindState()) == ALIVE && w4_hawkwindState() == KILLED &&
            tally_of(W4_SUMMON_ID_AMOUNT_PAIRS, 3,
                pair => pair[0] >= W4_MINIMUM_NEW_GAME_PLUS_SUMMON_ID && pair[1] >= 1)
)

achievement(
    title = "Warden from the Wife", points = 5,
    description = "[W4 Arrange] Defeat the Inner Guardian with The S*O*R*N among your summons",
    trigger = gameModeIdentifier() == GAME_MODE_W4A &&
            w4_saveProtection_arrange() &&
            w4_isInBattle() &&
            prev(w4_enemy1PortraitId()) == ENEMY_PORTRAIT_PYRAMID_GUARD &&
            w4_battleIsWon() &&
            w4_floor() == W4_B10F_INNER_GUARDIAN_LOCATION.floor &&
            w4_xPosition() == W4_B10F_INNER_GUARDIAN_LOCATION.xPosition &&
            w4_yPosition() == W4_B10F_INNER_GUARDIAN_LOCATION.yPosition &&
            w4_hasAnyOfSummon(W4_SUMMON_IDS["SORN"])
)

achievement(
    title = "Weapons of Woe", points = 10,
    description = "[W4 Arrange] Get all 28 weapons across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_arrange(WEAPON)
)

achievement(
    title = "Armors of Agony", points = 5,
    description = "[W4 Arrange] Get all 12 armors across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_arrange(ARMOR)
)

achievement(
    title = "Mantles of Malice", points = 10,
    description = "[W4 Arrange] Get all 14 shields and cloaks across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_arrange(SHIELD)
)

achievement(
    title = "Crowns of Curses", points = 5,
    description = "[W4 Arrange] Get all 11 helmets across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_arrange(HAT)
)

achievement(
    title = "Gloves of the Grave", points = 5,
    description = "[W4 Arrange] Get all 4 gloves across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_arrange(GLOVES)
)

achievement(
    title = "Relics of Ruin", points = 25,
    description = "[W4 Arrange] Get all 49 miscellaneous items across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllItemsWithTag_arrange(MISC)
)

achievement(
    title = "Pyramid Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B10F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B10F_W4])
)

achievement(
    title = "Tomb Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B9F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B9F_W4])
)

achievement(
    title = "Explosive Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B8F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B8F_W4])
)

achievement(
    title = "Ziggurat Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B7F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B7F_W4])
)

achievement(
    title = "Turntable Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B6F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B6F_W4])
)

achievement(
    title = "Butterfly Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B5F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B5F_W4])
)

achievement(
    title = "Labyrinth Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on B4F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B4F_W4])
)

achievement(
    title = "Cosmic Hit List - Level N", points = 10,
    description = "[W4 Arrange] Defeat all adventurers on B3F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B3F_W4])
)

achievement(
    title = "Cosmic Hit List - Level I", points = 10,
    description = "[W4 Arrange] Defeat all adventurers on B2F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B2F_W4])
)

achievement(
    title = "Cosmic Hit List - Level D", points = 10,
    description = "[W4 Arrange] Defeat all adventurers on B1F across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_B1F_W4])
)

achievement(
    title = "Surface Hit List", points = 5,
    description = "[W4 Arrange] Defeat all adventurers on the three castle floors across a playthrough, adding them to the Gallery of Werdna",
    trigger = w4_achievementLogicForAllAdventurersOnFloors_arrange([FLOOR_CASTLE_1F_W4, FLOOR_CASTLE_2F_W4, FLOOR_CASTLE_3F_W4])
)

achievement(
    title = "A Fully Arranged Gallery", points = 50,
    description = "[W4 Arrange] Completely fill the Gallery of Werdna's Arrange Version pages",
    trigger = w4_achievementLogicForFullMuseum_arrange()
)





// --- W5 ACHIEVEMENTS   <W5 ACH> ---


achievement(
    title = "The Temple's Backdoor", points = 2,
    description = "[W5] From the maze entrance, reach G'bil Gedook's space without holding the Orb of Llylgamyn or casting Malor",
    trigger = w5_achievementLogicForWalkingToCoordinates(W5_B1F_MAZE_ENTRANCE, W5_GBLI_GEDOOK_LOCATION) &&
            w5_noAdventurerHasItem(W5_ITEM_IDS["ORB_OF_LLYLGAMYN"])
)

achievement(
    title = "Tarnished Legacy", points = 3, type="progression",
    description = "[W5] Get the Orb of Llylgamyn",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["ORB_OF_LLYLGAMYN"])
)

achievement(
    title = "Dwarven Locksmithing", points = 3,
    description = "[W5] Get the Brass Key",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["BRASS_KEY"])
)

achievement(
    title = "Bow Barter", points = 5,
    description = "[W5] Exchange a Thieves Bow with Ironose (using \"sell item\", not \"give item\")",
    trigger = w5_achievementLogicForTradingItem(W5_ITEM_IDS["THIEVES_BOW"], W5_ITEM_IDS["LEATHER_PLUS_1"])
)

achievement(
    title = "A Token Gesture of Sympathy", points = 4,
    description = "[W5] Get the Bag of Tokens",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["BAG_OF_TOKENS"])
)

achievement(
    title = "Silver Wares", points = 3,
    description = "[W5] Get the Silver Key",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["SILVER_KEY"])
)

achievement(
    title = "Granite Guardian", points = 5,
    description = "[W5] Defeat a Golem on B1F",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_floor() == FLOOR_B1F_W5 &&
            w5_monsterGroup1Id() == W5_MONSTER_IDS["GOLEM_A"] &&
            w5_currentTextBoxId() == W5_TEXT_IDS["POST_BATTLE_EXPERIENCE_GAIN"]
)

achievement(
    title = "Worth Its Weight in Gold", points = 5,
    description = "[W5] Buy all hints from The Laughing Kettle in one session, including the hint offered when using the \"ASPECT\" keyword",
    trigger = never(gameModeIdentifier() != GAME_MODE_W5) &&
            w5_saveProtection() &&
            once(prev(w5_currentTextBoxId()) == W5_TEXT_IDS["LAUGHING_KETTLE_100_GP_HINT"]) &&
            once(prev(w5_currentTextBoxId()) == W5_TEXT_IDS["LAUGHING_KETTLE_500_GP_HINT"]) &&
            once(prev(w5_currentTextBoxId()) == W5_TEXT_IDS["LAUGHING_KETTLE_1000_GP_HINT"]) &&
            once(prev(w5_currentTextBoxId()) == W5_TEXT_IDS["LAUGHING_KETTLE_2500_GP_HINT"]) &&
            once(prev(w5_currentTextBoxId()) == W5_TEXT_IDS["LAUGHING_KETTLE_5000_GP_HINT"]) &&
            once(prev(w5_currentTextBoxId()) == W5_TEXT_IDS["LAUGHING_KETTLE_10000_GP_HINT"])
)

achievement(
    title = "Prohibition", points = 3,
    description = "[W5] From the staircase down to B2F, reach Ye Dragon's Flagon without passing the Ruby Warlock's space or casting Malor",
    trigger = w5_achievementLogicForWalkingToCoordinates(W5_B1F_STAIRS_TO_B2F_LOCATION, W5_B2F_DRAGONS_FLAGON_ENTRANCE) &&
            never(w5_isAtCoordinates(W5_B2F_RUBY_WARLOCK_LOCATION))
)

achievement(
    title = "Ruby Rum", points = 3,
    description = "[W5] Get the Bottle of Rum",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["BOTTLE_OF_RUM"])
)

achievement(
    title = "Shot for Shot", points = 3,
    description = "[W5] Exchange a Bottle of Rum with The Ruby Warlock (using \"sell item\", not \"give item\")",
    trigger = w5_achievementLogicForTradingItem(W5_ITEM_IDS["BOTTLE_OF_RUM"], W5_ITEM_IDS["SCROLL_OF_DIALKO"])
)

achievement(
    title = "I Saw a Hidden Compartment", points = 5,
    description = "[W5] Get the Hacksaw",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["HACKSAW"])
)

achievement(
    title = "Good for Ails of a Spiritual Nature", points = 5, type="progression",
    description = "[W5] Get the Potion of Spirit-Away",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["POTION_OF_SPIRIT_AWAY"])
)

achievement(
    title = "A High and Mighty Staff", points = 5, type="progression",
    description = "[W5] Get the Jeweled Scepter",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["JEWELED_SCEPTER"])
)

achievement(
    title = "A Round on the House", points = 3,
    description = "[W5] Buy a drink for the dwarves in Ye Dragon's Flagon",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_floor() == FLOOR_B2F_W5 &&
            trigger_when(w5_currentTextBoxId() == W5_TEXT_IDS["BUYING_INFO_FROM_DWARF_NPC"]) &&
            w5_isAtAnyOfCoordinatesOnCurrentFloor(W5_DRAGONS_FLAGON_ALL_ROOMS)
)

achievement(
    title = "Potion Plunge", points = 5,
    description = "[W5] Recover some magic charges on level E of the foul smelling pool",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_isAtCoordinates(W5_B2F_FOUL_SMELLING_POOL_LOCATION) &&
            w5_targetSwimDepth() == 4 &&
            w5_currentTextBoxId() == W5_TEXT_IDS["POOL_AFFECTED"] &&
            w5_targetAdventurerRecoveredSpellSlots(w5_currentDivingAdventurerId())
)

achievement(
    title = "Floaties", points = 5,
    description = "[W5] Get the Rubber Duck",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_partySize() == prev(w5_partySize()) &&
            (w5_achievementLogicForGettingItem(W5_ITEM_IDS["RUBBER_DUCK"]) ||
                w5_achievementLogicForTradingItem(W5_ITEM_IDS["HOLY_BASHER"], W5_ITEM_IDS["RUBBER_DUCK"]))
)

achievement(
    title = "Ducky Discount", points = 5,
    description = "[W5] Exchange a Holy Basher with The Mad Stomper (using \"sell item\", not \"give item\")",
    trigger = w5_achievementLogicForTradingItem(W5_ITEM_IDS["HOLY_BASHER"], W5_ITEM_IDS["RUBBER_DUCK"])
)

achievement(
    title = "One Flame Per Screen", points = 5, type="progression",
    description = "[W5] Get the Blue Candle",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["BLUE_CANDLE"])
)

achievement(
    title = "An Iron Figurine", points = 5, type="progression",
    description = "[W5] Get the Petrified Demon",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["PETRIFIED_DEMON"])
)

achievement(
    title = "Liquid Gold", points = 5, type="progression",
    description = "[W5] Get the Gold Key",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["GOLD_KEY"])
)

achievement(
    title = "Hold Your Breath", points = 5,
    description = "[W5] Swim to the bottom of Moser's Mystic Moat and survive without the Rubber Duck equipped",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_isAtCoordinates(W5_B3F_MOSERS_MYSTIC_MOAT_LOCATION) &&
            w5_targetSwimDepth() == 4 &&
            (w5_currentTextBoxId() == W5_TEXT_IDS["POOL_AFFECTED"] || w5_currentTextBoxId() == W5_TEXT_IDS["POOL_UNAFFECTED"]) &&
            w5_targetAdventurerIsAlive(w5_currentDivingAdventurerId()) &&
            w5_targetAdventurerDoesNotHaveItem(w5_currentDivingAdventurerId(), W5_ITEM_IDS["RUBBER_DUCK"])
)

achievement(
    title = "Munke Business", points = 5, type="progression",
    description = "[W5] Get the Munke Wand",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_partySize() == prev(w5_partySize()) &&
            (w5_achievementLogicForGettingItem(W5_ITEM_IDS["MUNKE_WAND"]) ||
                w5_achievementLogicForTradingItem(W5_ITEM_IDS["RUBBER_DUCK"], W5_ITEM_IDS["MUNKE_WAND"]))
)

achievement(
    title = "Safe and Sound", points = 3,
    description = "[W5] Find an item in one of the B4F safe deposit boxes",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            prev(w5_currentTextBoxId()) == W5_TEXT_IDS["SAFE_DEPOSIT_BOX_OPENING"] &&
            w5_currentTextBoxId() == W5_TEXT_IDS["GETTING_ITEM"]
)

achievement(
    title = "Jack in the Box", points = 10, type="progression",
    description = "[W5] Get the Jack of Spades",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["JACK_OF_SPADES"])
)

achievement(
    title = "No Five-Finger Discount", points = 3,
    description = "[W5] Buy information from the thieves in the Den of Thieves",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_floor() == FLOOR_B4F_W5 &&
            trigger_when(w5_currentTextBoxId() == W5_TEXT_IDS["BUYING_INFO_FROM_THIEF_NPC"]) &&
            w5_isAtAnyOfCoordinatesOnCurrentFloor(W5_DEN_OF_THIEVES_ALL_ROOMS)
)

achievement(
    title = "Dungeon Hall Detour", points = 1,
    description = "[W5] From the B4F elevator, reach the foggy pool without walking down the long hallway or casting Malor",
    trigger = w5_achievementLogicForWalkingToCoordinates(W5_B4F_ELEVATOR_LOCATION, W5_B4F_FOGGY_POOL_LOCATION) &&
            never(w5_isAtCoordinates(W5_B4F_LONG_HALLWAY_ENTRANCE))
)

achievement(
    title = "Loch and Key", points = 5, type="progression",
    description = "[W5] Get the Skeleton Key",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["SKELETON_KEY"])
)

achievement(
    title = "Time in a Timeless Room", points = 5, type="progression",
    description = "[W5] Get the Pocketwatch",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["POCKETWATCH"])
)

achievement(
    title = "Loony Bird", points = 5, type="progression",
    description = "[W5] Get the Lark in a Cage",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["LARK_IN_A_CAGE"])
)

achievement(
    title = "Cut the Line", points = 2,
    description = "[W5] From the B5F elevator, reach Ye Ladies Toilette Royale without entering the crystal ballroom or casting Malor",
    trigger = w5_achievementLogicForWalkingToCoordinates(W5_B5F_ELEVATOR_LOCATION, W5_B5F_LADIES_TOILETTE_LOCATION) &&
            never(w5_isAtCoordinates(W5_B5F_CRYSTAL_BALLROOM_ENTRANCE))
)

achievement(
    title = "Royal Pardon", points = 2,
    description = "[W5] Pay off the royal ladies in Ye Ladies Toilette Royale",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_isAtCoordinates(W5_B5F_LADIES_TOILETTE_LOCATION) &&
            trigger_when(w5_currentTextBoxId() == W5_TEXT_IDS["BUYING_INFO_FROM_LADY_NPC"])
)

achievement(
    title = "Hope You Enjoyed the Show!", points = 3,
    description = "[W5] Escape the Playhouse Mystery Theatre",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_currentTextBoxId() == W5_TEXT_IDS["LEAVING_PLAYHOUSE_MYSTERY_THEATRE"]
)

achievement(
    title = "Holy Water", points = 2,
    description = "[W5] Revive an adventurer who is dead, turned to ashes, or lost on the bottom of the gentle pool",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_isAtCoordinates(W5_B5F_GENTLE_POOL_LOCATION) &&
            (w5_currentTextBoxId() == W5_TEXT_IDS["GENTLE_POOL_HEALED"] ||
                w5_currentTextBoxId() == W5_TEXT_IDS["GENTLE_POOL_CURED"] ||
                w5_currentTextBoxId() == W5_TEXT_IDS["GENTLE_POOL_REVIVED"]
            ) &&
            w5_targetAdventurerWasNotAlive(w5_currentDivingAdventurerId())
)

achievement(
    title = "Arms Deal", points = 5,
    description = "[W5] Exchange a Robinsword with The Snatch (using \"sell item\", not \"give item\")",
    trigger = w5_achievementLogicForTradingItem(W5_ITEM_IDS["ROBINSWORD"], W5_ITEM_IDS["BRACERS_PLUS_1"])
)

achievement(
    title = "A Cool Shortcut", points = 3,
    description = "[W5] From any staircase down to B6F, reach the stairs to B7F without riding the ice ferry or casting Malor",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            never(w5_currentTextBoxId() == W5_TEXT_IDS["RIDING_ICE_FERRY"]) &&
            w5_walkToCoordinatesWithoutCastingMalorFromMultipleStartingLocations(W5_ALL_LOCATIONS_LEADING_TO_B6F, W5_B6F_STAIRS_TO_B7F_LOCATION)
)

achievement(
    title = "Queen of the Sea", points = 10, type="progression",
    description = "[W5] Get the Queen of Hearts",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["QUEEN_OF_HEARTS"])
)

achievement(
    title = "Didn't See That Coming", points = 5,
    description = "[W5] Get the Gold Medallion",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["GOLD_MEDALLION"])
)

achievement(
    title = "Perfect Vision", points = 3,
    description = "[W5] Buy three visions from Evil Eyes",
    trigger = gameModeIdentifier() == GAME_MODE_W5 && w5_saveProtection() && w5_currentTextBoxId() == W5_TEXT_IDS["EVIL_EYES_THIRD_VISION"]
)

achievement(
    title = "Seeing Red", points = 5,
    description = "[W5] Exchange a Mages Yew Bow with Evil Eyes (using \"sell item\", not \"give item\")",
    trigger = w5_achievementLogicForTradingItem(W5_ITEM_IDS["MAGES_YEW_BOW"], W5_ITEM_IDS["CONE_OF_FIRE"])
)

achievement(
    title = "Locked Out in the Cold", points = 5, type="progression",
    description = "[W5] Get the Ice Key",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["ICE_KEY"])
)

achievement(
    title = "Beneath the Bog", points = 5,
    description = "[W5] Defeat a group of Tritons on the bottom of the stagnant bog",
    trigger = never(gameModeIdentifier() != GAME_MODE_W5) &&
            w5_saveProtection() &&
            w5_isAtCoordinates(W5_B6F_STAGNANT_BOG_LOCATION) &&
            once(
                (w5_currentTextBoxId() == W5_TEXT_IDS["POOL_AFFECTED"] ||
                    w5_currentTextBoxId() == W5_TEXT_IDS["POOL_UNAFFECTED"]) &&
                w5_targetSwimDepth() == 11
            ) &&
            w5_state() == W5_ACTION_STATE["MAZE"] &&
            w5_monsterGroup1Id() == W5_MONSTER_IDS["TRITON"] &&
            w5_currentTextBoxId() == W5_TEXT_IDS["POST_BATTLE_EXPERIENCE_GAIN"] &&
            never(w5_xPosition() != prev(w5_xPosition())) &&
            never(w5_yPosition() != prev(w5_yPosition())) &&
            never(w5_floor() != prev(w5_floor())) &&
            never(w5_currentTextBoxId() == W5_TEXT_IDS["AT_STAGNANT_BOG"])
)

achievement(
    title = "Cold Gold", points = 5,
    description = "[W5] Exchange a Gold Medallion with The Mighty Yog (using \"sell item\", not \"give item\")",
    trigger = w5_achievementLogicForTradingItem(W5_ITEM_IDS["GOLD_MEDALLION"], W5_ITEM_IDS["RING_OF_SOLITUDE"])
)

achievement(
    title = "King of Kings", points = 10, type="progression",
    description = "[W5] Get the King of Diamonds",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["KING_OF_DIAMONDS"])
)

achievement(
    title = "Deepest Depths", points = 10, type="progression",
    description = "[W5] Get the Staff of Water",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["STAFF_OF_WATER"])
)

achievement(
    title = "State of the Empire", points = 10, type="progression",
    description = "[W5] Get the Staff of Earth",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["STAFF_OF_EARTH"])
)

achievement(
    title = "Rod of Rebirth", points = 10, type="progression",
    description = "[W5] Get the Staff of Air",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["STAFF_OF_AIR"])
)

achievement(
    title = "Ashen Abdication", points = 10, type="progression",
    description = "[W5] Get the Staff of Fire",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["STAFF_OF_FIRE"])
)

achievement(
    title = "Deal with the Lords", points = 3,
    description = "[W5] In one session, ask all four card lords about \"TIME\", \"KINGDOM\", and \"NATURE\"",
    trigger = never(gameModeIdentifier() != GAME_MODE_W5) &&
            w5_saveProtection() &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_SPADES_TIME_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_SPADES_KINGDOM_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_SPADES_NATURE_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_HEARTS_TIME_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_HEARTS_KINGDOM_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_HEARTS_NATURE_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_DIAMONDS_TIME_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_DIAMONDS_KINGDOM_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_DIAMONDS_NATURE_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_CLUBS_TIME_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_CLUBS_KINGDOM_RESPONSE"]) &&
            once(w5_currentTextBoxId() == W5_TEXT_IDS["LORD_OF_CLUBS_NATURE_RESPONSE"])
)

achievement(
    title = "Ace in the Hole", points = 10, type="progression",
    description = "[W5] Get the Ace of Clubs",
    trigger = w5_achievementLogicForGettingItem(W5_ITEM_IDS["ACE_OF_CLUBS"])
)

achievement(
    title = "Triaxial Triumph", points = 25, type="progression",
    description = "[W5] Return to the castle with the Heart of Abriel",
    trigger = gameModeIdentifier() == GAME_MODE_W5 && w5_saveProtection() && w5_currentTextBoxId() == W5_TEXT_IDS["GAME_END_FINAL_TEXT"]
)

achievement(
    title = "A Hot Tip", points = 3,
    description = "[W5] Buy a secret from the ghosts in The Ghost's Nest",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_floor() == FLOOR_B777F_W5 &&
            trigger_when(w5_currentTextBoxId() == 4040) &&
            w5_isAtAnyOfCoordinatesOnCurrentFloor(W5_GHOSTS_NEST_ALL_ROOMS)
)

achievement(
    title = "Cerberus Was on Break", points = 3,
    description = "[W5] Take the stairs back to the town from B777F",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_floor() == FLOOR_LLYLGAMYN &&
            prev(w5_floor()) == FLOOR_B777F_W5 &&
            ((prev(w5_xPosition()) == W5_B777F_NORTHEAST_EXIT_LOCATION.xPosition && prev(w5_yPosition()) == W5_B777F_NORTHEAST_EXIT_LOCATION.yPosition) ||
                (prev(w5_xPosition()) == W5_B777F_NORTHWEST_EXIT_LOCATION.xPosition && prev(w5_yPosition()) == W5_B777F_NORTHWEST_EXIT_LOCATION.yPosition) ||
                (prev(w5_xPosition()) == W5_B777F_SOUTHWEST_EXIT_LOCATION.xPosition && prev(w5_yPosition()) == W5_B777F_SOUTHWEST_EXIT_LOCATION.yPosition))
)

achievement(
    title = "La-La Be Praised!", points = 25,
    description = "[W5] Defeat Lala Moo-Moo",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            prev(word(w5_monsterItemPointer() + W5_MONSTER_OFFSETS["LALA_MOO_MOO"])) == 0 &&
            word(w5_monsterItemPointer() + W5_MONSTER_OFFSETS["LALA_MOO_MOO"]) == 1
)

achievement(
    title = "Supreme Scholar", points = 10,
    description = "[W5] Learn all Mage spells with an adventurer",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_partySize() == prev(w5_partySize()) &&
            (w5_currentTextBoxId() == W5_TEXT_IDS["LEVEL_UP_STATS"] || w5_currentTextBoxId() == W5_TEXT_IDS["GAME_END_ABRIEL_SPELL_OFFERING"]) &&
            w5_anyAdventurerKnowsSpells(true, W5_ALL_MAGE_SPELLS)
)

achievement(
    title = "Definitive Devout", points = 10,
    description = "[W5] Learn all Priest spells with an adventurer",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_partySize() == prev(w5_partySize()) &&
            w5_currentTextBoxId() == W5_TEXT_IDS["LEVEL_UP_STATS"] &&
            w5_anyAdventurerKnowsSpells(false, W5_ALL_PRIEST_SPELLS)
)

achievement(
    title = "Gift of the Gatekeeper", points = 10,
    description = "[W5] Cast Abriel to kill an enemy",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_state() == W5_ACTION_STATE["BATTLE"] &&
            w5_adventurersAreActingInCombat() &&
            w5_getCurrentSpellCastInCombat() == W5_ABRIEL_ACTION_ID &&
            w5_enemyWasKilledBySingleTargetSpell()
)

achievement(
    title = "Still a Better Deal than Boltac's", points = 10,
    description = "[W5] Cast Ihalon to remove a cursed item",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() && 
            ((!w5_justEnteredMaze() && prev(w5_ihalonFavorChoice_inMazeNormally()) == 7) ||
                (w5_justEnteredMaze() && prev(w5_ihalonFavorChoice_justEnteredMaze()) == 7)) &&
            prev(w5_currentTextBoxId()) == W5_TEXT_IDS["IHALON_FAVOR_CHOICE"] &&
            w5_currentTextBoxId() == W5_TEXT_IDS["OK"] &&
            w5_anyAdventurerUncursedItem()
)

achievement(
    title = "Antique Appraisal", points = 5,
    description = "[W5] With a level 9 or higher Bishop, identify an item that would cost at least 10,000 G to have Boltac identify",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_currentTextBoxId() == W5_TEXT_IDS["IDENTIFY_ITEM_SUCCESS"] &&
            ((w5_floor() == 0 && w5_isHighLevelBishopIdentifyingHighCostItem(true, false)) ||
                (w5_floor() > 0 && !w5_justEnteredMaze() && w5_isHighLevelBishopIdentifyingHighCostItem(false, false)) ||
                (w5_floor() > 0 && w5_justEnteredMaze() && w5_isHighLevelBishopIdentifyingHighCostItem(false, true)))
)

achievement(
    title = "Bushido Blade", points = 5,
    description = "[W5] With a level 9 or higher Samuari, get a critical hit while using a Master Katana",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_currentTextBoxId() == W5_TEXT_IDS["KILLING_MONSTER_WITH_ATTACK"] &&
            w5_adventurersAreActingInCombat() &&
            w5_indexOfDispellingAdventurerInBattle() < w5_partySize() &&
            w5_getLevelForAdventurer(w5_indexOfAttackingAdventurerInBattle()) >= 9 &&
            w5_getClassForAdventurer(w5_indexOfAttackingAdventurerInBattle()) == SAMURAI_CLASS_W5 &&
            w5_adventurerHasSpecificEquippedItem(w5_indexOfAttackingAdventurerInBattle(), W5_ITEM_IDS["MASTER_KATANA"]) &&
            w5_attackIsCritical()
)

achievement(
    title = "Deliver Us from Evil", points = 5,
    description = "[W5] With a level 9 or higher Lord, dispell at least 3 monsters at once",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_currentTextBoxId() == W5_TEXT_IDS["DISPELLING_MONSTERS"] &&
            w5_adventurersAreActingInCombat() &&
            w5_indexOfDispellingAdventurerInBattle() < w5_partySize() &&
            w5_getLevelForAdventurer(w5_indexOfDispellingAdventurerInBattle()) >= 9 &&
            w5_getClassForAdventurer(w5_indexOfDispellingAdventurerInBattle()) == LORD_CLASS_W5 &&
            w5_battleEnemiesDispelledCount() >= 3
)

achievement(
    title = "Ki Attack", points = 5,
    description = "[W5] With a level 9 or higher Ninja, kill an enemy in the third position with an attack while not equipped with any items",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            w5_currentTextBoxId() == W5_TEXT_IDS["KILLING_MONSTER_WITH_ATTACK"] &&
            w5_adventurersAreActingInCombat() &&
            prev(w5_groupTargetedByAttack()) == 3 &&
            w5_indexOfAttackingAdventurerInBattle() < w5_partySize() &&
            w5_getLevelForAdventurer(w5_indexOfAttackingAdventurerInBattle()) >= 9 &&
            w5_getClassForAdventurer(w5_indexOfAttackingAdventurerInBattle()) == NINJA_CLASS_W5 &&
            w5_adventurerHasNoEquippedItems(w5_indexOfAttackingAdventurerInBattle())
)

achievement(
    title = "Misaligned", points = 3,
    description = "[W5] Have an adventurer change alignment by fighting or ignoring friendly enemies",
    trigger = gameModeIdentifier() == GAME_MODE_W5 &&
            w5_saveProtection() &&
            prev(w5_currentTextBoxId()) == W5_TEXT_IDS["FRIENDLY_MONSTER_CHOOSE"] &&
            prev(w5_state()) == W5_ACTION_STATE["PRE_BATTLE"] &&
            w5_anyAdventurersAlignmentShifted()
)

achievement(
    title = "Restitution", points = 5,
    description = "[W5] Make a hostile NPC become friendly by giving them 10,000 gold without having both good and evil characters in your party (NPCs don't become friendly until after ending the interaction by leaving or fighting)",
    trigger = never(gameModeIdentifier() != GAME_MODE_W5) &&
            w5_saveProtection() &&
            never(prev(w5_state()) != W5_ACTION_STATE["NPC_INTERACT"]) &&
            (w5_state() == W5_ACTION_STATE["MAZE"] || w5_state() == W5_ACTION_STATE["PRE_BATTLE"]) &&
            once(
                w5_currentTextBoxId() == W5_TEXT_IDS["GIVING_GOLD_TO_NPC"] &&
                prev(w5_currentTextBoxId()) != W5_TEXT_IDS["GIVING_GOLD_TO_NPC"] &&
                prev(w5_npcGoldGiftUpperFourDigits()) >= 1
            ) &&
            w5_currentNpcAlignmentShiftedToParty()
)

achievement(
    title = "The Weapon Wing", points = 10,
    description = "[W5] Identify all 44 weapons, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllItemsWithTag(WEAPON)
)

achievement(
    title = "The Mail Museum", points = 10,
    description = "[W5] Identify all 18 armors, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllItemsWithTag(ARMOR)
)

achievement(
    title = "The Defensive Display", points = 5,
    description = "[W5] Identify all 7 shields, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllItemsWithTag(SHIELD)
)

achievement(
    title = "The Helmet Hall", points = 5,
    description = "[W5] Identify all 6 helmets, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllItemsWithTag(HAT)
)

achievement(
    title = "The Glove Gallery", points = 5,
    description = "[W5] Identify all 4 gloves, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllItemsWithTag(GLOVES)
)

achievement(
    title = "The Equipment Exhibit", points = 10,
    description = "[W5] Identify all 54 miscellaneous items, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllItemsWithTag(MISC)
)

achievement(
    title = "First Floor Fights", points = 5,
    description = "[W5] Defeat all enemies available on B1F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B1F from fighting NPCs)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B1F_W5])
)

achievement(
    title = "Barside Beat-Up", points = 5,
    description = "[W5] Defeat all enemies available on B2F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B2F from fighting NPCs)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B2F_W5])
)

achievement(
    title = "Spiral Slaughter", points = 5,
    description = "[W5] Defeat all enemies available on B3F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B3F from fighting NPCs)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B3F_W5])
)

achievement(
    title = "Hostile Takeover", points = 5,
    description = "[W5] Defeat all enemies available on B4F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B4F from fighting NPCs)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B4F_W5])
)

achievement(
    title = "Manfretti's Monsters", points = 5,
    description = "[W5] Defeat all enemies available on B5F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B5F from fighting NPCs)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B5F_W5])
)

achievement(
    title = "Evil at the Underworld's Entrance", points = 10,
    description = "[W5] Defeat all enemies available on B6F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B6F from fighting NPCs)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B6F_W5])
)

achievement(
    title = "Humbled Hades' Horrors", points = 10,
    description = "[W5] Defeat all enemies available on B7F, B8F, and B777F while they're identified, adding them to the Museum of Llylgamyn (excludes enemies only found on B7F from fighting NPCs, but includes Lala Moo-Moo)",
    trigger = w5_achievementLogicForAllMonstersOnFloors([FLOOR_B7F_W5, FLOOR_B8F_W5, FLOOR_B777F_W5])
)

achievement(
    title = "Greet Everyone With a Hearty \"Hail\"!", points = 5,
    description = "[W5] Meet all 16 major NPCs, adding them to the Museum of Llylgamyn",
    trigger = w5_achievementLogicForAllNpcs()
)

achievement(
    title = "A Complete Collection", points = 50,
    description = "[W5] Completely fill the Museum of Llylgamyn",
    trigger = w5_achievementLogicForFullMuseum()
)





// --- LEADERBOARDS   <LEADER> ---


leaderboard(
    title = "Most Keys - Classic",
    description = "Most keys remaining when reaching any ending of Wizardry 4 Classic",
    start = gameModeIdentifier() == GAME_MODE_W4C &&
        w4_saveProtection_classic() &&
        w4_playerIsSeeingGameEnding_classic(),
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_keysUpper10000() * 10000 + w4_keysLower10000())
)

leaderboard(
    title = "Most Keys - Arrange",
    description = "Most keys remaining when reaching any ending of Wizardry 4 Arrange from a save without any endings unlocked",
    start = gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        w4_playerIsSeeingGameEnding_arrange() &&
        w4_getCountOfEndingsSeenOnFile() == 0,
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_keysUpper10000() * 10000 + w4_keysLower10000())
)

leaderboard(
    title = "Most Keys - Arrange (New Game+)",
    description = "Most keys remaining when reaching any ending of Wizardry 4 Arrange from a save with at least one ending unlocked",
    start = gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        w4_playerIsSeeingGameEnding_arrange() &&
        w4_getCountOfEndingsSeenOnFile() > 0,
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_keysUpper10000() * 10000 + w4_keysLower10000())
)

leaderboard(
    title = "Fewest Saves - Classic",
    description = "Fewest total saves on the file when reaching any ending of Wizardry 4 Classic",
    start = gameModeIdentifier() == GAME_MODE_W4C &&
        w4_saveProtection_classic() &&
        w4_playerIsSeeingGameEnding_classic(),
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_fileSaveCount()),
    lower_is_better = true
)

leaderboard(
    title = "Fewest Saves - Arrange",
    description = "Fewest total saves on the file when reaching any ending of Wizardry 4 Arrange",
    start = gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        w4_playerIsSeeingGameEnding_arrange(),
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_fileSaveCount()),
    lower_is_better = true
)

leaderboard(
    title = "Fewest Saves - Classic (all endings)",
    description = "Fewest total saves on the file when reaching the last ending of Wizardry 4 Classic on that file",
    start = gameModeIdentifier() == GAME_MODE_W4C &&
        w4_saveProtection_classic() &&
        w4_playerIsSeeingFinalEnding_classic(),
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_fileSaveCount()),
    lower_is_better = true
)

leaderboard(
    title = "Fewest Saves - Arrange (all endings)",
    description = "Fewest total saves on the file when reaching the last ending of Wizardry 4 Arrange on that file",
    start = gameModeIdentifier() == GAME_MODE_W4A &&
        w4_saveProtection_arrange() &&
        w4_playerIsSeeingFinalEnding_arrange(),
    cancel = always_false(),
    submit = always_true(),
    value = measured(w4_fileSaveCount()),
    lower_is_better = true
)

leaderboard(
    title = "Lowest Max Level Adventurer - The S*O*R*N",
    description = "When defeating The S*O*R*N in Wizardry 5, the highest level among all adventurers in your party (Lower values earn higher leaderboard placements)",
    start = gameModeIdentifier() == GAME_MODE_W5 &&
        w5_floor() == FLOOR_B8F_W5 &&
        w5_monsterGroup1Id() == W5_MONSTER_IDS["SORN"] &&
        w5_currentTextBoxId() == W5_TEXT_IDS["POST_BATTLE_EXPERIENCE_GAIN"],
    cancel = always_false(),
    submit = always_true(),
    value = max_of(
        measured(w5_getLevelForAdventurer(0), when=w5_partySize() >= 1),
        measured(w5_getLevelForAdventurer(1), when=w5_partySize() >= 2),
        measured(w5_getLevelForAdventurer(2), when=w5_partySize() >= 3),
        measured(w5_getLevelForAdventurer(3), when=w5_partySize() >= 4),
        measured(w5_getLevelForAdventurer(4), when=w5_partySize() >= 5),
        measured(w5_getLevelForAdventurer(5), when=w5_partySize() >= 6)
    ),
    lower_is_better = true
)

leaderboard(
    title = "Lowest Max Level Adventurer - Lala Moo-Moo",
    description = "When defeating Lala Moo-Moo in Wizardry 5, the highest level among all adventurers in your party (Lower values earn higher leaderboard placements)",
    start = gameModeIdentifier() == GAME_MODE_W5 &&
        w5_floor() == FLOOR_B1F_W5 &&
        w5_monsterGroup1Id() == W5_MONSTER_IDS["LALA_MOO_MOO"] &&
        w5_currentTextBoxId() == W5_TEXT_IDS["POST_BATTLE_EXPERIENCE_GAIN"],
    cancel = always_false(),
    submit = always_true(),
    value = max_of(
        measured(w5_getLevelForAdventurer(0), when=w5_partySize() >= 1),
        measured(w5_getLevelForAdventurer(1), when=w5_partySize() >= 2),
        measured(w5_getLevelForAdventurer(2), when=w5_partySize() >= 3),
        measured(w5_getLevelForAdventurer(3), when=w5_partySize() >= 4),
        measured(w5_getLevelForAdventurer(4), when=w5_partySize() >= 5),
        measured(w5_getLevelForAdventurer(5), when=w5_partySize() >= 6)
    ),
    lower_is_better = true
)





// --- RICH PRESENCE   <RICH> ---


W4_FLOOR_LOOKUP = {
    FLOOR_CASTLE_1F_W4: "in the Castle 1F",
    FLOOR_B1F_W4: "on B1F",
    FLOOR_B2F_W4: "on B2F",
    FLOOR_B3F_W4: "on B3F",
    FLOOR_B4F_W4: "on B4F",
    FLOOR_B5F_W4: "on B5F",
    FLOOR_B6F_W4: "on B6F",
    FLOOR_B7F_W4: "on B7F",
    FLOOR_B8F_W4: "on B8F",
    FLOOR_B9F_W4: "on B9F",
    FLOOR_B10F_W4: "on B10F",
    FLOOR_B11F_W4: "on B11F",
    FLOOR_CASTLE_2F_W4: "in the Castle 2F",
    FLOOR_CASTLE_3F_W4: "in the Castle 3F",
}

W4_ALIGNMENT_LOOKUP = {
    GOOD_ALIGNMENT_W4: "good",
    NEUTRAL_ALIGNMENT_W4: "neutral",
    EVIL_ALIGNMENT_W4: "evil",
}

W5_FLOOR_LOOKUP = {
    FLOOR_LLYLGAMYN: "In Llylgamyn",
    FLOOR_B1F_W5: "Floor 1",
    FLOOR_B2F_W5: "Floor 2",
    FLOOR_B3F_W5: "Floor 3",
    FLOOR_B4F_W5: "Floor 4",
    FLOOR_B5F_W5: "Floor 5",
    FLOOR_B6F_W5: "Floor 6",
    FLOOR_B7F_W5: "Floor 7",
    FLOOR_B777F_W5: "Floor 777"
}

W5_CLASS_LOOKUP = {
    FIGHTER_CLASS_W5: "Fig",
    MAGE_CLASS_W5: "Mag",
    PRIEST_CLASS_W5: "Pri",
    THIEF_CLASS_W5: "Thi",
    BISHOP_CLASS_W5: "Bis",
    SAMURAI_CLASS_W5: "Sam",
    LORD_CLASS_W5: "Lor",
    NINJA_CLASS_W5: "Nin"
}

W5_ALIGNMENT_LOOKUP = {
    GOOD_ALIGNMENT_W5: "G",
    NEUTRAL_ALIGNMENT_W5: "N",
    EVIL_ALIGNMENT_W5: "E"
}

W5_MARK_OF_ABRIEL_LOOKUP = {
    1: "@"
}


// Sample output (with variables placed in {braces} for visibility here)
// "<W4 Classic> Werdna the L{10} {evil} Mage is {on B1F} · Saves: {100} · Endings: {5}/5"
// "<W4 Arrange> Werdna the L{10} {evil} Mage is {on B1F} · Saves: {100} · Endings: {5}/7"
function buildW4RichPresence(isClassic)
{
    if (isClassic)
    {
        endingCount = 5
        mode = GAME_MODE_W4C
        modeText = "Classic"
    }
    else
    {
        endingCount = 7
        mode = GAME_MODE_W4A
        modeText = "Arrange"
    }

    rich_presence_conditional_display(
        gameModeIdentifier() == mode,
        "<W4 {0}> Werdna the L{1} {2} Mage is {3} · Saves: {4} · Endings: {5}/" + endingCount,
        modeText,
        rich_presence_value("Number", w4_werdnaLevel()),
        rich_presence_lookup("W4Alignment", w4_getCurrentAlignment(), W4_ALIGNMENT_LOOKUP, fallback="morally-ambiguous"),
        rich_presence_lookup("W4Floor", w4_floor(), W4_FLOOR_LOOKUP, fallback="lost somewhere"),
        rich_presence_value("Number", w4_fileSaveCount()),
        rich_presence_value("Number", w4_getCountOfEndingsSeenOnFile())
    )
}


// Sample output (with variables placed in {braces} for visibility here)
// "<W5> {Floor 1} [L{10} {G}-{Fig} · {100}☠️ · {200}⚔️]"
// "<W5> {Floor 777} [L{10} {G}-{Fig}{@} · {100}☠️ · {200}⚔️] [L{9} {N}-{Mage}{@} · {0}☠️ · {0}⚔️] [L{6} {N}-{Nin}{@} · {0}☠️ · {50}⚔️]"
function buildW5RichPresence(partySize, hardcodedFloorValue, additionalFloorCondition)
{
    // Unfortunately there's no easy way to do a loop with variable amounts of "rich_presence_value" args returned,
    // and no way to dynamically set progressive numbers in placeholders in strings
    // So we have to be a bit ugly and rewrite the code six times, one for each possible party size

    // "<W5> {Floor} [L{level} {alignment}-{class}{@} · {deaths}☠️ · {kills}⚔️]"
    displayString = "<W5> {0} [L{1} {2}-{3}{4} · {5}☠️ · {6}⚔️]"
    lookupsAndValues = [rich_presence_lookup("W5Floor", w5_floor(), W5_FLOOR_LOOKUP, fallback="???")]
    displayCondition = gameModeIdentifier() == GAME_MODE_W5 && w5_partySize() == partySize
    if (hardcodedFloorValue != "")
    {
        displayString = "<W5> " + hardcodedFloorValue + " [L{1} {2}-{3}{4} · {5}☠️ · {6}⚔️]"
        lookupsAndValues = [always_true()]
        displayCondition = displayCondition && additionalFloorCondition
    }

    if partySize == 1
    {
        rich_presence_conditional_display(displayCondition, displayString,
            lookupsAndValues[0],
            rich_presence_value("Number", w5_getLevelForAdventurer(0)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(0), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(0), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(0), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(0)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(0))
        )
        return ""
    }

    displayString = displayString + " [L{7} {8}-{9}{10} · {11}☠️ · {12}⚔️]"
    if partySize == 2
    {
        rich_presence_conditional_display(displayCondition, displayString,
            lookupsAndValues[0],
            rich_presence_value("Number", w5_getLevelForAdventurer(0)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(0), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(0), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(0), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(0)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(0)),
            // p2
            rich_presence_value("Number", w5_getLevelForAdventurer(1)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(1), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(1), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(1), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(1)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(1))
        )
        return ""
    }

    displayString = displayString + " [L{13} {14}-{15}{16} · {17}☠️ · {18}⚔️]"
    if partySize == 3
    {
        rich_presence_conditional_display(displayCondition, displayString,
            lookupsAndValues[0],
            rich_presence_value("Number", w5_getLevelForAdventurer(0)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(0), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(0), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(0), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(0)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(0)),
            // p2
            rich_presence_value("Number", w5_getLevelForAdventurer(1)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(1), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(1), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(1), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(1)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(1)),
            // p3
            rich_presence_value("Number", w5_getLevelForAdventurer(2)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(2), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(2), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(2), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(2)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(2))
        )
        return ""
    }

    displayString = displayString + " [L{19} {20}-{21}{22} · {23}☠️ · {24}⚔️]"
    if partySize == 4
    {
        rich_presence_conditional_display(displayCondition, displayString,
            lookupsAndValues[0],
            rich_presence_value("Number", w5_getLevelForAdventurer(0)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(0), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(0), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(0), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(0)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(0)),
            // p2
            rich_presence_value("Number", w5_getLevelForAdventurer(1)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(1), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(1), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(1), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(1)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(1)),
            // p3
            rich_presence_value("Number", w5_getLevelForAdventurer(2)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(2), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(2), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(2), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(2)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(2)),
            // p4
            rich_presence_value("Number", w5_getLevelForAdventurer(3)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(3), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(3), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(3), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(3)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(3))
        )
        return ""
    }

    displayString = displayString + " [L{25} {26}-{27}{28} · {29}☠️ · {30}⚔️]"
    if partySize == 5
    {
        rich_presence_conditional_display(displayCondition, displayString,
            lookupsAndValues[0],
            rich_presence_value("Number", w5_getLevelForAdventurer(0)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(0), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(0), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(0), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(0)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(0)),
            // p2
            rich_presence_value("Number", w5_getLevelForAdventurer(1)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(1), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(1), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(1), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(1)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(1)),
            // p3
            rich_presence_value("Number", w5_getLevelForAdventurer(2)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(2), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(2), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(2), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(2)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(2)),
            // p4
            rich_presence_value("Number", w5_getLevelForAdventurer(3)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(3), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(3), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(3), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(3)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(3)),
            // p5
            rich_presence_value("Number", w5_getLevelForAdventurer(4)),
            rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(4), W5_ALIGNMENT_LOOKUP, fallback="?"),
            rich_presence_lookup("W5Class", w5_getClassForAdventurer(4), W5_CLASS_LOOKUP, fallback="???"),
            rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(4), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
            rich_presence_value("Number", w5_getDeathCountForAdventurer(4)),
            rich_presence_value("Number", w5_getKillCountForAdventurer(4))
        )
        return ""
    }

    displayString = displayString + " [L{31} {32}-{33}{34} · {35}☠️ · {36}⚔️]"
    rich_presence_conditional_display(displayCondition, displayString,
        lookupsAndValues[0],
        rich_presence_value("Number", w5_getLevelForAdventurer(0)),
        rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(0), W5_ALIGNMENT_LOOKUP, fallback="?"),
        rich_presence_lookup("W5Class", w5_getClassForAdventurer(0), W5_CLASS_LOOKUP, fallback="???"),
        rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(0), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
        rich_presence_value("Number", w5_getDeathCountForAdventurer(0)),
        rich_presence_value("Number", w5_getKillCountForAdventurer(0)),
        // p2
        rich_presence_value("Number", w5_getLevelForAdventurer(1)),
        rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(1), W5_ALIGNMENT_LOOKUP, fallback="?"),
        rich_presence_lookup("W5Class", w5_getClassForAdventurer(1), W5_CLASS_LOOKUP, fallback="???"),
        rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(1), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
        rich_presence_value("Number", w5_getDeathCountForAdventurer(1)),
        rich_presence_value("Number", w5_getKillCountForAdventurer(1)),
        // p3
        rich_presence_value("Number", w5_getLevelForAdventurer(2)),
        rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(2), W5_ALIGNMENT_LOOKUP, fallback="?"),
        rich_presence_lookup("W5Class", w5_getClassForAdventurer(2), W5_CLASS_LOOKUP, fallback="???"),
        rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(2), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
        rich_presence_value("Number", w5_getDeathCountForAdventurer(2)),
        rich_presence_value("Number", w5_getKillCountForAdventurer(2)),
        // p4
        rich_presence_value("Number", w5_getLevelForAdventurer(3)),
        rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(3), W5_ALIGNMENT_LOOKUP, fallback="?"),
        rich_presence_lookup("W5Class", w5_getClassForAdventurer(3), W5_CLASS_LOOKUP, fallback="???"),
        rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(3), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
        rich_presence_value("Number", w5_getDeathCountForAdventurer(3)),
        rich_presence_value("Number", w5_getKillCountForAdventurer(3)),
        // p5
        rich_presence_value("Number", w5_getLevelForAdventurer(4)),
        rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(4), W5_ALIGNMENT_LOOKUP, fallback="?"),
        rich_presence_lookup("W5Class", w5_getClassForAdventurer(4), W5_CLASS_LOOKUP, fallback="???"),
        rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(4), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
        rich_presence_value("Number", w5_getDeathCountForAdventurer(4)),
        rich_presence_value("Number", w5_getKillCountForAdventurer(4)),
        // p6
        rich_presence_value("Number", w5_getLevelForAdventurer(5)),
        rich_presence_lookup("W5Alignment", w5_getCurrentAlignmentForAdventurer(5), W5_ALIGNMENT_LOOKUP, fallback="?"),
        rich_presence_lookup("W5Class", w5_getClassForAdventurer(5), W5_CLASS_LOOKUP, fallback="???"),
        rich_presence_lookup("W5Mark", w5_getMarkOfAbrielSetForAdventurer(5), W5_MARK_OF_ABRIEL_LOOKUP, fallback=""),
        rich_presence_value("Number", w5_getDeathCountForAdventurer(5)),
        rich_presence_value("Number", w5_getKillCountForAdventurer(5))
    )
}

// Save/load file confirmations are all in the 0xc3XX range, based on whether any save data exists or how the player navigates the load menu
// Since RP can't handle the complex save protection of "If was on title, wait until you see the loading text",
// we just accept that anything on the save/load screen is unstable for RP purposes and report the default text in that scenario
MINIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN = 0xc300
MAXIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN = 0xc3ff

// RP in order:
// - In either game's museum
// - W4 Classic default RP (for when the player is not in-game, or is on the save/load screen)
// - W4 Arrange default RP (for when the player is not in-game, or is on the save/load screen)
// - W4 Classic in-game RP
// - W4 Arrange in-game RP
// - W5 default RP (for when the player is not in-game)
// - Six RP values for being on Floor 8 in W5 with varying party sizes
// - Six RP values for being anywhere else in W5 with varying party sizes
// - Fallback default RP for e.g. the main menu title
rich_presence_conditional_display(gameModeIdentifier() == GAME_MODE_W4_MUSEUM, "Browsing the treasure vaults and hit lists in the Gallery of Werdna")
rich_presence_conditional_display(gameModeIdentifier() == GAME_MODE_W5_MUSEUM, "Browsing the exhibits in the Museum of Llylgamyn")

rich_presence_conditional_display(gameModeIdentifier() == GAME_MODE_W4C &&
        ((w4_currentTextBoxId() <= MAXIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN && w4_currentTextBoxId() >= MINIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN) ||
        w4_isOnTitleScreen() ||
        w4_currentTextBoxId() == W4_TEXT_IDS["TITLE_SCREEN_FROM_MAIN_MENU"] ||
        w4_currentTextBoxId() == W4_TEXT_IDS["STARTING_GAME_FROM_TITLE_SCREEN"]),
        "<W4 Classic> Werdna is planning to get revenge on Llylgamyn")

rich_presence_conditional_display(gameModeIdentifier() == GAME_MODE_W4A &&
        ((w4_currentTextBoxId() <= MAXIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN && w4_currentTextBoxId() >= MINIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN) ||
        w4_isOnTitleScreen() ||
        w4_currentTextBoxId() == W4_TEXT_IDS["TITLE_SCREEN_FROM_MAIN_MENU"] ||
        w4_currentTextBoxId() == W4_TEXT_IDS["STARTING_GAME_FROM_TITLE_SCREEN"]),
        "<W4 Arrange> Werdna is planning to get revenge on Llylgamyn")


buildW4RichPresence(true)
buildW4RichPresence(false)


rich_presence_conditional_display(gameModeIdentifier() == GAME_MODE_W5 &&
    ((w5_currentTextBoxId() <= MAXIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN && w5_currentTextBoxId() >= MINIMUM_TEXT_ID_FOR_SAVELOAD_SCREEN) ||
        w5_isOnTitleScreen() ||
        w5_currentTextBoxId() == W5_TEXT_IDS["TITLE_SCREEN_FROM_MAIN_MENU"] ||
        w5_currentTextBoxId() == W5_TEXT_IDS["TITLE_SCREEN_LOADED"]),
        "<W5> The adventurers are preparing to restore balance to the four elemental forces")


// Floor 8 has condition for being in the bounds of the floor 8 box
for partySize in range(1, 6)
{
    buildW5RichPresence(partySize, "Floor 8", w5_isOnB8F())
}
for partySize in range(1, 6)
{
    buildW5RichPresence(partySize, "", always_true())
}

rich_presence_display("Choosing between helping evil rise and helping good descend")
