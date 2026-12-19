-- TotemWatch - Daten
-- Hier kannst du Boss-Empfehlungen, Fear-Zauber und Standard-Totems anpassen.
local ADDON, ns = ...
local L = ns.L

-- Totem-Slots wie GetTotemInfo() sie liefert
ns.FIRE, ns.EARTH, ns.WATER, ns.AIR = 1, 2, 3, 4
ns.SLOT_KEYS  = { [1] = "fire", [2] = "earth", [3] = "water", [4] = "air" }
ns.SLOT_NAMES = { [1] = L["Fire"], [2] = L["Earth"], [3] = L["Water"], [4] = L["Air"] }
ns.SLOT_COLORS = {
  [1] = "ff7f3f", [2] = "c8a050", [3] = "40a0ff", [4] = "b0e0ff",
}

-- Rang-1-Zauber-IDs (Name und Icon werden aus dem Spiel gelesen -> automatisch lokalisiert)
ns.TOTEMS = {
  -- Feuer
  SEARING        = { id = 3599,  slot = 1 },
  FIRE_NOVA      = { id = 1535,  slot = 1 },
  MAGMA          = { id = 8190,  slot = 1 },
  FLAMETONGUE    = { id = 8227,  slot = 1 },
  FROST_RES      = { id = 8181,  slot = 1 },
  TOTEM_OF_WRATH = { id = 30706, slot = 1 }, -- TBC
  -- Erde
  STRENGTH       = { id = 8075,  slot = 2 },
  STONESKIN      = { id = 8071,  slot = 2 },
  TREMOR         = { id = 8143,  slot = 2 },
  EARTHBIND      = { id = 2484,  slot = 2 },
  STONECLAW      = { id = 5730,  slot = 2 },
  -- Wasser
  HEALING_STREAM = { id = 5394,  slot = 3 },
  MANA_SPRING    = { id = 5675,  slot = 3 },
  POISON_CLEANSE = { id = 8166,  slot = 3 },
  DISEASE_CLEANSE= { id = 8170,  slot = 3 },
  FIRE_RES       = { id = 8184,  slot = 3 },
  MANA_TIDE      = { id = 16190, slot = 3 },
  -- Luft
  WINDFURY       = { id = 8512,  slot = 4 },
  GRACE_OF_AIR   = { id = 8835,  slot = 4 },
  GROUNDING      = { id = 8177,  slot = 4 },
  NATURE_RES     = { id = 10595, slot = 4 },
  WINDWALL       = { id = 15107, slot = 4 },
  TRANQUIL_AIR   = { id = 25908, slot = 4 },
  WRATH_OF_AIR   = { id = 3738,  slot = 4 }, -- TBC
}

-- Reihenfolge im Auswahlmenü (Rechtsklick) je Element
ns.FLYOUT = {
  [1] = { "SEARING", "MAGMA", "FIRE_NOVA", "FLAMETONGUE", "FROST_RES", "TOTEM_OF_WRATH" },
  [2] = { "STRENGTH", "STONESKIN", "TREMOR", "EARTHBIND", "STONECLAW" },
  [3] = { "MANA_SPRING", "HEALING_STREAM", "POISON_CLEANSE", "DISEASE_CLEANSE", "FIRE_RES", "MANA_TIDE" },
  [4] = { "WINDFURY", "GRACE_OF_AIR", "WRATH_OF_AIR", "TRANQUIL_AIR", "GROUNDING", "NATURE_RES", "WINDWALL" },
}

-- Waffenverzauberungen und Schilde (Rang-1-IDs)
ns.WEAPON_SPELLS = {
  8232,  -- Waffe des Windzorns
  8024,  -- Waffe der Flammenzunge
  8033,  -- Waffe des Frostbrands
  8017,  -- Waffe des Felsbeißers
}
ns.SHIELD_SPELLS = {
  24398,  -- Wasserschild (TBC)
  408510, -- Wasserschild (andere ID, z.B. bei Heilern auf WoW Forever gemeldet)
  324,   -- Blitzschlagschild
}
-- Drei verschiedene Zauber (WoW Forever):
--   Totemic Recall:      entfernt alle Totems, gibt Mana zurück
--   Totemic Call:        holt deine Totems zu dir (sie bleiben bestehen)
--   Call of the Elements: stellt alle Totems der Totem-Leiste auf einmal
-- Recall und Call werden zuerst über den Namen erkannt, da die Zauber-ID 36936 je nach
-- Spielversion mal "Totemic Call", mal "Totemic Recall" heißt. Nur wenn kein Name passt
-- (andere Sprache), greifen die IDs von WoW Forever: 36936 = Recall, 437009 = Call.
ns.RECALL_NAMES = { "Totemic Recall", "Totemischer Rückruf", "Rappel totémique" }
ns.MOVE_NAMES   = { "Totemic Call", "Totemruf", "Appel totémique" }
ns.RECALL_IDS   = { 36936 }
ns.MOVE_IDS     = { 437009 }
ns.CALL_IDS     = { 66842 }
-- Die drei Rufe und ihre Seite auf der Totem-Leiste des Spiels (je 4 Totems)
ns.CALLS = {
  { key = "elements",  id = 66842, page = 1, names = { "Call of the Elements", "Ruf der Elemente" } },
  { key = "ancestors", id = 66843, page = 2, names = { "Call of the Ancestors", "Ruf der Ahnen" } },
  { key = "spirits",   id = 66844, page = 3, names = { "Call of the Spirits", "Ruf der Geister" } },
}
ns.CALL_NAMES   = { "Call of the Elements", "Ruf der Elemente" }
-- Aktions-IDs der Totem-Leiste für "Call of the Elements" (Seite 1): 133-136
ns.MULTICAST_BASE = 132

-- Alle Ränge der Schilde (für die Abfrage nach Zauber-ID im Kampf)
ns.SHIELD_AURA_IDS = {
  324, 325, 905, 945, 8134, 10431, 10432, 25469, 25472, -- Blitzschlagschild
  24398, 33736, 408510,                                  -- Wasserschild
}

-- Buffs, die Totems auf Gruppenmitgliedern hinterlassen (für den Reichweiten-Check).
-- Zusätzlich erkennt das Addon Buffs, deren Name im Totemnamen vorkommt
-- (z.B. "Stärke der Erde" in "Totem der Stärke der Erde").
-- Totems ohne Buff (Windzorn, Erdstoß, Reinigung, Feuertotems) werden nicht geprüft.
ns.TOTEM_BUFFS = {
  STRENGTH = 8076, STONESKIN = 8072, GRACE_OF_AIR = 8836, MANA_SPRING = 5677,
  HEALING_STREAM = 5672, FIRE_RES = 8185, FROST_RES = 8182, NATURE_RES = 10596,
  TRANQUIL_AIR = 25909, WINDWALL = 15108,
}

-- Wirkungsradius der Totems in Yards (für die Abstands-Warnung).
-- Vorrang hat die Reichweite aus der Zauberbeschreibung im Spiel ("within 30 yards");
-- diese Tabelle ist nur der Ersatz, falls die Beschreibung keine Zahl liefert.
-- false = nicht prüfen (Feuertotems greifen Gegner an, dein Abstand ist egal).
ns.TOTEM_RANGE_DEFAULT = 20
-- Toleranz in Yards: Totems erscheinen ein Stück neben dir, nicht genau auf deiner Position.
ns.TOTEM_RANGE_TOLERANCE = 2
ns.TOTEM_RANGE = {
  TREMOR = 30, SEARING = false, MAGMA = false, FIRE_NOVA = false, STONECLAW = false, EARTHBIND = false,
}

-- Laufzeit je Rang (Zauber-ID), wo sie sich je Rang unterscheidet.
-- Das Addon lernt außerdem die echte Dauer außerhalb des Kampfes und speichert sie (hat Vorrang).
ns.RANK_DURATION = {
  -- Totem der Verbrennung Rang 1-6
  [3599] = 30, [6363] = 35, [6364] = 40, [6365] = 45, [10437] = 50, [10438] = 55,
}

-- Laufzeit in Sekunden (Ersatzwert, für Totems anderer Schamanen); nicht aufgeführte = 120
ns.TOTEM_DURATION = {
  FIRE_NOVA = 5, MANA_TIDE = 12, STONECLAW = 15, MAGMA = 20, EARTHBIND = 45,
  GROUNDING = 45, SEARING = 55, HEALING_STREAM = 60, MANA_SPRING = 60,
}

-- Zauber, gegen die Totem des Erdstoßes (Tremor) hilft: Furcht, Bezauberung, Schlaf.
ns.FEAR_SPELLS = {
  [5782] = true, [6213] = true, [6215] = true,          -- Furcht (Hexer)
  [5484] = true, [17928] = true,                        -- Schreckensgeheul
  [8122] = true, [8124] = true, [10888] = true, [10890] = true, -- Psychischer Schrei
  [5246] = true,                                        -- Drohruf
  [6358] = true,                                        -- Verführung (Sukkubus)
  [18431] = true,                                       -- Onyxia: Dröhnendes Gebrüll
  [22686] = true,                                       -- Nefarian: Dröhnendes Gebrüll
  [19408] = true,                                       -- Magmadar: Panik
  [29685] = true,                                       -- Gluth: Furchterregendes Gebrüll
  [26580] = true,                                       -- Prinzessin Yauj: Furcht
  [23918] = true,                                       -- Jeklik: Schrei
  [7399]  = true,                                       -- Schrecken (Mobs)
}

-- Stichworte in DBM-/BigWigs-Timern oder Zaubernamen, die auf Furcht hindeuten (klein geschrieben)
ns.FEAR_KEYWORDS = {
  "fear", "furcht", "roar", "gebrüll", "scream", "schrei", "panic", "panik",
  "terrify", "schreck", "howl", "geheul", "bellowing", "dröhnend",
}

-- Boss recommendations, key = encounterID (ENCOUNTER_START / DBM / BigWigs).
-- Each element list is tried in order; the first known totem wins.
-- avoid = totems you should NOT drop on this boss.
-- Names and reasons are translated via Locales.lua.
local function T(key, reason) return { key, L[reason] } end

ns.BOSSES = {
  ---------------------------------------------------------------- Molten Core
  [663] = { name = L["Lucifron"],   earth = { T("TREMOR", "Mind control (charm)") } },
  [664] = { name = L["Magmadar"],   earth = { T("TREMOR", "Panic (fear)") },
                                    water = { T("FIRE_RES", "Lava bombs / fire damage") } },
  [668] = { name = L["Baron Geddon"], water = { T("FIRE_RES", "Inferno / fire damage") } },
  [670] = { name = L["Golemagg"],   water = { T("FIRE_RES", "Fire damage") } },
  [672] = { name = L["Ragnaros"],   water = { T("FIRE_RES", "Massive fire damage") } },
  ---------------------------------------------------------------- Onyxia
  [1084] = { name = L["Onyxia"],    earth = { T("TREMOR", "Bellowing Roar in phase 3") },
                                    water = { T("FIRE_RES", "Flame Breath / Deep Breath") } },
  ---------------------------------------------------------------- Blackwing Lair
  [611] = { name = L["Vaelastrasz"], water = { T("FIRE_RES", "Flame Breath") } },
  [613] = { name = L["Firemaw"],    water = { T("FIRE_RES", "Flame Buffet") } },
  [614] = { name = L["Ebonroc"],    water = { T("FIRE_RES", "Shadow Flame") } },
  [615] = { name = L["Flamegor"],   water = { T("FIRE_RES", "Shadow Flame / Fire Nova") } },
  [616] = { name = L["Chromaggus"], water = { T("POISON_CLEANSE", "Brood Affliction: Green (poison)"),
                                              T("FIRE_RES", "Breath attacks") },
                                    note = L["Watch the breath type: drop Frost/Nature Resistance if needed"] },
  [617] = { name = L["Nefarian"],   earth = { T("TREMOR", "Bellowing Roar (fear)") },
                                    water = { T("FIRE_RES", "Shadow Flame") } },
  ---------------------------------------------------------------- Zul'Gurub
  [784] = { name = L["Venoxis"],    water = { T("POISON_CLEANSE", "Poison clouds / poison") },
                                    air   = { T("NATURE_RES", "Nature damage") } },
  [785] = { name = L["Jeklik"],     earth = { T("TREMOR", "Screech (fear)") } },
  [786] = { name = L["Mar'li"],     water = { T("POISON_CLEANSE", "Poison Bolt Volley") },
                                    air   = { T("NATURE_RES", "Nature damage") } },
  [793] = { name = L["Hakkar"],     earth = { T("TREMOR", "Cause Insanity (charm)") },
                                    avoid = { POISON_CLEANSE = L["Poison is needed against Blood Siphon!"] } },
  ---------------------------------------------------------------- AQ40
  [710] = { name = L["Bug Trio"],   earth = { T("TREMOR", "Princess Yauj: fear") } },
  [713] = { name = L["Viscidus"],   water = { T("POISON_CLEANSE", "Poison Bolt Volley") },
                                    air   = { T("NATURE_RES", "Nature damage") } },
  [714] = { name = L["Princess Huhuran"], water = { T("POISON_CLEANSE", "Wyvern Sting / poison") },
                                    air   = { T("NATURE_RES", "Noxious Poison – nature damage") } },
  ---------------------------------------------------------------- Naxxramas
  [1108] = { name = L["Gluth"],     earth = { T("TREMOR", "Terrifying Roar") } },
  [1110] = { name = L["Grand Widow Faerlina"], water = { T("FIRE_RES", "Rain of Fire") } },
  [1112] = { name = L["Heigan the Unclean"], water = { T("DISEASE_CLEANSE", "Decrepit Fever (disease)") } },
  [1116] = { name = L["Maexxna"],   water = { T("POISON_CLEANSE", "Poison Shock volley") },
                                    air   = { T("NATURE_RES", "Nature damage") } },
  [1119] = { name = L["Sapphiron"], fire  = { T("FROST_RES", "Frost Aura / Frost Breath") } },
  [1114] = { name = L["Kel'Thuzad"], fire = { T("FROST_RES", "Frostbolts / Frost Blast") } },
  [1120] = { name = L["Thaddius"],  air   = { T("NATURE_RES", "Chain Lightning / Polarity") } },
}

-- Bosse ohne bekannte Encounter-ID (z. B. die neuen WoW-Forever-Dungeons): Erkennung über den
-- Namen des Ziels bzw. der Boss-Einheit. Schlüssel = Name klein geschrieben (englisch und deutsch).
-- VORLÄUFIG: Mechaniken aus ersten Guides nach dem Start (November 2026), noch nicht überall bestätigt.
ns.BOSS_NAMES = {
  ---------------------------------------------------------------- Ruins of Lordaeron (15-22)
  ["witherfang"]       = { name = "Witherfang",       water = { T("POISON_CLEANSE", "Leech Poison on the tank") } },
  ["viktor the vile"]  = { name = "Viktor the Vile",  water = { T("POISON_CLEANSE", "Leech Poison on the tank") } },
  ["the abandoned"]    = { name = "The Abandoned",    fire = { T("FROST_RES", "Frost Nova") } },
  ["rath'mael"]        = { name = "Rath'mael",        water = { T("FIRE_RES", "Flamestrike") } },
  ---------------------------------------------------------------- Classic-Dungeons (vorläufig)
  -- Wailing Caverns
  ["lady anacondra"]   = { name = "Lady Anacondra",   earth = { T("TREMOR", "Sleep") } },
  ["lord pythas"]      = { name = "Lord Pythas",      earth = { T("TREMOR", "Sleep") } },
  ["lord serpentis"]   = { name = "Lord Serpentis",   earth = { T("TREMOR", "Sleep") } },
  ["lord cobrahn"]     = { name = "Lord Cobrahn",     water = { T("POISON_CLEANSE", "Poison") } },
  ["mutanus the devourer"] = { name = "Mutanus the Devourer", earth = { T("TREMOR", "Fear and sleep") } },
  -- Blackfathom Deeps
  ["twilight lord kelris"] = { name = "Twilight Lord Kelris", earth = { T("TREMOR", "Sleep") } },
  -- Scarlet Monastery
  ["high inquisitor whitemane"] = { name = "High Inquisitor Whitemane", earth = { T("TREMOR", "Deep Sleep") } },
  -- Razorfen Downs
  ["amnennar the coldbringer"] = { name = "Amnennar the Coldbringer", fire = { T("FROST_RES", "Frost damage") } },
  -- Maraudon
  ["noxxion"]          = { name = "Noxxion",          water = { T("POISON_CLEANSE", "Poison") } },
  -- Sunken Temple
  ["shade of eranikus"] = { name = "Shade of Eranikus", earth = { T("TREMOR", "Deep Sleep") } },
  -- Blackrock Depths
  ["lord incendius"]   = { name = "Lord Incendius",   water = { T("FIRE_RES", "Fire damage") } },
  ["ambassador flamelash"] = { name = "Ambassador Flamelash", water = { T("FIRE_RES", "Fire damage") } },
  ["magmus"]           = { name = "Magmus",           water = { T("FIRE_RES", "Fire damage") } },
  ["emperor dagran thaurissan"] = { name = "Emperor Dagran Thaurissan", water = { T("FIRE_RES", "Fire damage") } },
  -- Lower / Upper Blackrock Spire
  ["mother smolderweb"] = { name = "Mother Smolderweb", water = { T("POISON_CLEANSE", "Poison") } },
  ["pyroguard emberseer"] = { name = "Pyroguard Emberseer", water = { T("FIRE_RES", "Fire damage") } },
  ["the beast"]        = { name = "The Beast",        earth = { T("TREMOR", "Terrifying Roar (fear)") },
                                                      water = { T("FIRE_RES", "Fire damage") } },
  ["general drakkisath"] = { name = "General Drakkisath", water = { T("FIRE_RES", "Fire damage") } },
  -- Scholomance
  ["lady illucia barov"] = { name = "Lady Illucia Barov", earth = { T("TREMOR", "Fear and charm") } },
  ["ras frostwhisper"] = { name = "Ras Frostwhisper",  fire = { T("FROST_RES", "Frost damage") } },
  ["lorekeeper polkelt"] = { name = "Lorekeeper Polkelt", water = { T("DISEASE_CLEANSE", "Disease") } },
  -- Stratholme
  ["nerub'enkan"]      = { name = "Nerub'enkan",      water = { T("POISON_CLEANSE", "Poison") } },
  ["maleki the pallid"] = { name = "Maleki the Pallid", fire = { T("FROST_RES", "Frost damage") } },
  ["hearthsinger forresten"] = { name = "Hearthsinger Forresten", earth = { T("TREMOR", "Sleep") } },
  -- Dire Maul
  ["captain kromcrush"] = { name = "Captain Kromcrush", earth = { T("TREMOR", "Fear") } },
  ["hydrospawn"]       = { name = "Hydrospawn",       fire = { T("FROST_RES", "Frost damage") } },
}

-- Designs (Skins) der Leiste. Auswahl im Menü oder mit /tw skin <name>.
--   btn      Knopfgröße          gap      Abstand zwischen Knöpfen
--   inset    Rahmenbreite um das Icon
--   title    Titel "TotemWatch" oben anzeigen
--   timer    Restzeit: "below" (unter dem Knopf), "inside" (im Icon), "none"
--   strip    Status als Farbstreifen unten im Icon (statt farbigem Rahmen)
--   elemStrip  Element-Farbleiste über dem Knopf  (runde Icons gibt es nicht: Masken lassen WoW Forever abstürzen)
--   bar      Zeitbalken: "below" (unter dem Knopf) oder "right" (Balken mit Name rechts)
--   bg/edge  Hintergrund- und Rahmenfarbe der Leiste, edgeFile/edgeSize = Rahmenart
local WHITE = "Interface\Buttons\WHITE8X8"
local TOOLTIP_EDGE = "Interface\Tooltips\UI-Tooltip-Border"
ns.SKIN_ORDER = { "classic", "minimal", "pillars", "bars", "compact", "focus", "stacked", "column" }
ns.SKINS = {
  classic = {
    name = "Classic", btn = 40, gap = 6, inset = 2, title = true, timer = "below",
    bg = { 0.106, 0.086, 0.067, 0.95 }, edge = { 0.72, 0.57, 0.25, 1 }, edgeFile = TOOLTIP_EDGE, edgeSize = 12,
    hintBg = { 0.106, 0.086, 0.067, 0.92 }, hintEdge = { 0.72, 0.57, 0.25, 1 },
  },
  minimal = {
    name = "Minimal", btn = 36, gap = 2, inset = 1, title = false, timer = "inside", strip = true,
    bg = { 0, 0, 0, 0.85 }, edge = { 0, 0, 0, 1 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0, 0, 0, 0.75 }, hintEdge = { 0, 0, 0, 1 },
  },
  pillars = {
    name = "Pillars", btn = 34, gap = 12, inset = 2, title = false, timer = "below",
    elemStrip = true, bar = "below",
    bg = { 0.08, 0.10, 0.12, 0.92 }, edge = { 0.22, 0.26, 0.30, 1 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0.08, 0.10, 0.12, 0.90 }, hintEdge = { 0.22, 0.26, 0.30, 1 },
  },
  bars = {
    name = "Bars", btn = 24, gap = 3, inset = 1, title = false, timer = "none", bar = "right", barWidth = 200, hints = 0,   -- Balken zeigen den Status schon als Text
    extraBtn = 34,   -- Größe der Zusatzknöpfe (ALLE, Call, Recall, Waffe, Schild) unter den Balken
    bg = { 0, 0, 0, 0.55 }, edge = { 0, 0, 0, 1 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0, 0, 0, 0.75 }, hintEdge = { 0, 0, 0, 1 },
  },
  -- Weitere Designs
  compact = {
    name = "Compact", btn = 26, gap = 3, inset = 1, title = false, timer = "inside",
    extraBtn = 18, more = true, hints = 1,
    bg = { 0, 0, 0, 0.6 }, edge = { 0, 0, 0, 1 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0, 0, 0, 0.6 }, hintEdge = { 0, 0, 0, 1 },
  },
  focus = {
    name = "Focus", btn = 30, gap = 4, inset = 1, title = false, timer = "below",
    focus = true, hints = 1,
    bg = { 0, 0, 0, 0 }, edge = { 0, 0, 0, 0 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0, 0, 0, 0.6 }, hintEdge = { 0, 0, 0, 1 },
  },
  stacked = {
    name = "Two rows", btn = 30, gap = 3, inset = 1, title = false, timer = "inside",
    extraBtn = 16, extrasBelow = true, hints = 0,
    bg = { 0, 0, 0, 0.6 }, edge = { 0, 0, 0, 1 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0, 0, 0, 0.6 }, hintEdge = { 0, 0, 0, 1 },
  },
  column = {
    name = "Column", btn = 24, gap = 3, inset = 1, title = false, timer = "right",
    extraBtn = 16, vertical = true, hints = 0,
    bg = { 0, 0, 0, 0 }, edge = { 0, 0, 0, 0 }, edgeFile = WHITE, edgeSize = 1,
    hintBg = { 0, 0, 0, 0.6 }, hintEdge = { 0, 0, 0, 1 },
  },
}

-- Notfall-Knöpfe: Stichworte in feindlichen Zaubern (Namensplaketten/Ziel/Boss) und in
-- DBM-/BigWigs-Timern, bei denen der jeweilige Notfall-Knopf aufleuchtet (klein geschrieben).
ns.EMERGENCY_KEYWORDS = {
  POISON_CLEANSE = {
    "poison", "venom", "toxic", "toxin", "sting", "wyvern",
    "gift", "toxisch", "stich",
  },
  DISEASE_CLEANSE = {
    "disease", "plague", "fever", "pestilence", "rotting", "putrid", "decrepit",
    "krankheit", "seuche", "fieber", "fäule",
  },
  GROUNDING = {
    "polymorph", "hex", "mind control", "dominate", "charm", "sheep", "seduction", "sleep",
    "frostbolt", "shadow bolt", "fireball", "chain lightning", "lightning bolt", "mana burn",
    "verwandlung", "verhexung", "gedankenkontrolle", "beherrschung", "verführung", "schlaf",
    "frostblitz", "schattenblitz", "feuerball", "kettenblitz", "blitzschlag", "manabrand",
  },
}

-- Gefährliche Monster (keine Bosse): exakter Name oder Stichwort im Namen (klein geschrieben).
-- Wird im Kampf über Namensplaketten und Ziel erkannt und als Empfehlung mit niedriger Priorität
-- (nach Boss-Regeln, vor dem Standard) genutzt. VORLÄUFIG.
ns.MOB_NAMES = {
  ["druid of the fang"] = { "TREMOR", "Sleep" },
}
ns.MOB_KEYWORDS = {
  -- Gift
  { "POISON_CLEANSE", "Poison", { "spider", "widow", "recluse", "tarantula", "scorpid", "scorpion", "venom",
                                  "adder", "viper", "cobra", "spinne", "witwe", "skorpid", "skorpion", "natter", "viper", "kobra" } },
  -- Krankheit
  { "DISEASE_CLEANSE", "Disease", { "ghoul", "plague", "rotting", "diseased", "zombie", "festering", "ghast",
                                    "ghul", "seuchen", "verrott", "verfaul" } },
  -- Furcht
  { "TREMOR", "Fear", { "warlock", "banshee", "hexenmeister", "todesfee" } },
  -- Feuer
  { "FIRE_RES", "Fire damage", { "fire elemental", "flamewaker", "firelord", "lava surger", "feuerelementar", "flammenschuppe" } },
}
