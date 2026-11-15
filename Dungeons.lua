-- TotemWatch - Dungeon-Bosse aus PullCoach (automatisch erzeugt, NICHT von Hand ändern)
-- Erzeugt mit tools/pullcoach2totemwatch.pl aus den PullCoach-Daten (Wowhead Forever + eigene Testläufe).
-- PullCoach-Tags -> Totems: Furcht/Schlaf/Gedankenkontrolle -> Erdstoß, Gift/Krankheit -> Reinigung,
-- Feuer-/Frost-/Naturschaden -> passende Widerstandstotems. Erkennung über Bossname (englisch + deutsch)
-- und, wo im Spiel bestätigt, über die Encounter-ID. Ersetzt gleichnamige Einträge aus Data.lua.
local ADDON, ns = ...
local L = ns.L
local function T(key, reason) return { key, L[reason] } end
local B, N = ns.BOSSES, ns.BOSS_NAMES
local function Add(names, encs, def)
  def.name = names[1]
  for _, n in ipairs(names) do N[n:lower()] = def end
  for _, id in ipairs(encs) do B[id] = def end
end

-- Razorfen Downs
Add({ "Tuten'kash" }, { 2780 }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "Plaguemaw the Rotting" }, { 2781 }, { water = { T("DISEASE_CLEANSE", "Disease") } })
Add({ "Mordresh Fire Eye", "Mordresh Feuerauge" }, { 2782 }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Glutton", "Vielfraß" }, { 2784 }, { water = { T("DISEASE_CLEANSE", "Disease") } })
Add({ "Ragglesnout" }, { 2783 }, { earth = { T("TREMOR", "Fear and charm") } })
Add({ "Amnennar the Coldbringer", "Amnennar der Kältebringer" }, { 2785 }, { fire = { T("FROST_RES", "Frost damage") } })

-- The Hall of Thanes
Add({ "Magmatus" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Durgen Dirgehammer" }, {  }, { earth = { T("TREMOR", "Fear") } })

-- The Stockade
Add({ "Hamhock" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Dextren Ward" }, {  }, { earth = { T("TREMOR", "Fear") } })

-- Ragefire Chasm
Add({ "Taragaman the Hungerer", "Taragaman der Hungerleider" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Bazzalan" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })

-- Wailing Caverns
Add({ "Lady Anacondra" }, {  }, { earth = { T("TREMOR", "Sleep") }, air = { T("NATURE_RES", "Nature damage") } })
Add({ "Lord Cobrahn", "Lord Kobrahn" }, {  }, { earth = { T("TREMOR", "Sleep") } })
Add({ "Lord Pythas" }, {  }, { earth = { T("TREMOR", "Sleep") } })
Add({ "Lord Serpentis" }, {  }, { earth = { T("TREMOR", "Sleep") } })
Add({ "Mutanus the Devourer", "Mutanus der Verschlinger" }, {  }, { earth = { T("TREMOR", "Fear and sleep") } })

-- The Deadmines
Add({ "Sneed's Shredder", "Sneeds Schredder", "Sneed", "Sneed's Shredder & Sneed" }, {  }, { earth = { T("TREMOR", "Fear") } })
Add({ "Captain Greenskin" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })

-- Ruins of Lordaeron
Add({ "Witherfang", "Welkzahn" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "Viktor the Vile", "Viktor der Üble" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "The Abandoned", "Der Verlassene" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })
Add({ "Rath'Mael" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })

-- Shadowfang Keep
Add({ "Fenrus the Devourer", "Fenrus der Verschlinger" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })

-- Blackfathom Deeps
Add({ "Lady Sarevess" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })
Add({ "Twilight Lord Kelris", "Twilight-Lord Kelris" }, {  }, { earth = { T("TREMOR", "Sleep") } })
Add({ "Aku'mai" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })

-- Excavation Site: Wetlands
Add({ "Shadetooth", "Schemenzahn" }, {  }, { earth = { T("TREMOR", "Fear") }, water = { T("DISEASE_CLEANSE", "Disease") } })

-- Gnomeregan
Add({ "Electrocutioner 6000", "Elektrokutor 6000" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Dark Iron Ambassador", "Botschafter der Dunkeleisenzwerge" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })

-- Razorfen Kraul
Add({ "Death Speaker Jargba", "Todessprecher Jargba" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })

-- Scarlet Monastery: Graveyard
Add({ "Bloodmage Thalnos", "Blutmagier Thalnos" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Azshir the Sleepless", "Azshir der Schlaflose" }, {  }, { earth = { T("TREMOR", "Fear") } })
Add({ "Ironspine", "Eisenrücken" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })

-- Scarlet Monastery: Cathedral
Add({ "High Inquisitor Fairbanks", "Hochinquisitor Fairbanks" }, {  }, { earth = { T("TREMOR", "Fear and sleep") } })
Add({ "Scarlet Commander Mograine", "Scharlachroter Kommandant Mograine", "High Inquisitor Whitemane", "Scarlet Commander Mograine & High Inquisitor Whitemane", "Mograine and Whitemane" }, {  }, { earth = { T("TREMOR", "Sleep") } })

-- Uldaman
Add({ "Revelosh" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Galgann Firehammer", "Galgann Feuerhammer" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })

-- Zul'Farrak
Add({ "Theka the Martyr", "Theka der Märtyrer" }, {  }, { water = { T("DISEASE_CLEANSE", "Disease") } })
Add({ "Nekrum Gutchewer", "Nekrum der Ausweider", "Shadowpriest Sezz'ziz", "Nekrum Gutchewer & Shadowpriest Sezz'ziz" }, {  }, { earth = { T("TREMOR", "Fear") }, water = { T("DISEASE_CLEANSE", "Disease") } })
Add({ "Gahz'rilla" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })

-- Maraudon
Add({ "Noxxion" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "Celebras the Cursed", "Celebras der Verfluchte" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Tinkerer Gizlock", "Tüftler Gizlock" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })

-- The Temple of Atal'Hakkar
Add({ "Jammal'an the Prophet", "Jammal'an der Prophet", "Ogom the Wretched", "Jammal'an the Prophet & Ogom the Wretched" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })
Add({ "Weaver", "Wirker", "Dreamscythe", "Weaver & Dreamscythe" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Hazzas", "Morphaz", "Hazzas & Morphaz" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Shade of Eranikus", "Eranikus' Schemen" }, {  }, { earth = { T("TREMOR", "Sleep") } })
Add({ "Avatar of Hakkar", "Avatar von Hakkar" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })

-- The Drowned City
Add({ "Var'Taka" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })
Add({ "Primeval Elemental", "Urtümlicher Elementar" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })
Add({ "Min'loth the Serpent", "Min'loth die Schlange" }, {  }, { earth = { T("TREMOR", "Fear") }, water = { T("POISON_CLEANSE", "Poison") } })

-- Krol'dok Stronghold
Add({ "Nar'gurk", "Nar'guk" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })

-- Blackrock Depths
Add({ "High Interrogator Gerstahn", "Verhörmeisterin Gerstahn" }, {  }, { earth = { T("TREMOR", "Fear") } })
Add({ "Lord Roccor" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Ring of the Law", "Ring des Gesetzes", "Gorosh the Dervish", "Grizzle", "Eviscerator", "Ok'thor the Breaker", "Anub'shiah", "Hedrum the Creeper" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "Pyromancer Loregrain", "Pyromant Weisenkorn" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Bael'gar" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Lord Incendius" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Golem Lord Argelmach", "Golemlord Argelmach" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Phalanx" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Hurley Blackbreath", "Hurley Pestatem" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Magmus" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Emperor Dagran Thaurissan", "Imperator Dagran Thaurissan", "Princess Moira Bronzebeard" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Warder Stilgiss", "Wärter Stilgiss", "Verek" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })

-- Dire Maul: East
Add({ "Pusillin" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Alzzin the Wildshaper", "Alzzin der Wildformer" }, {  }, { water = { T("POISON_CLEANSE", "Poison"), T("DISEASE_CLEANSE", "Disease") } })

-- Dire Maul: West
Add({ "Illyanna Ravenoak", "Illyanna Rabeneiche" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Magister Kalendris" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })
Add({ "Immol'thar" }, {  }, { water = { T("DISEASE_CLEANSE", "Disease") } })

-- Dire Maul: North
Add({ "Captain Kromcrush" }, {  }, { earth = { T("TREMOR", "Fear") } })
Add({ "King Gordok", "König Gordok", "Cho'Rush the Observer" }, {  }, { earth = { T("TREMOR", "Fear") } })

-- Scholomance
Add({ "Blood Steward of Kirtonos", "Blutdiener von Kirtonos" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "Kirtonos the Herald", "Kirtonos der Herold" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })
Add({ "Vectus" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Ras Frostwhisper", "Ras Frostraunen" }, {  }, { earth = { T("TREMOR", "Fear") }, fire = { T("FROST_RES", "Frost damage") } })
Add({ "Lorekeeper Polkelt", "Hüter des Wissens Polkelt" }, {  }, { water = { T("DISEASE_CLEANSE", "Disease") } })
Add({ "Lady Illucia Barov" }, {  }, { earth = { T("TREMOR", "Fear and charm") } })

-- Stratholme: Main Gate
Add({ "Skul" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })
Add({ "Hearthsinger Forresten", "Herdsinger Forresten" }, {  }, { earth = { T("TREMOR", "Sleep") } })
Add({ "Ezra Grimm" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "The Unforgiven", "Der Unverziehene" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })
Add({ "Postmaster Malown", "Postmeister Malown" }, {  }, { earth = { T("TREMOR", "Fear") } })
Add({ "Archivist Galford", "Archivar Galford" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Balnazzar", "Grand Crusader Dathrohan" }, {  }, { earth = { T("TREMOR", "Fear and charm") } })

-- Stratholme: Service Entrance
Add({ "Baroness Anastari" }, {  }, { earth = { T("TREMOR", "Mind control (charm)") } })
Add({ "Maleki the Pallid", "Maleki der Leichenblasse" }, {  }, { fire = { T("FROST_RES", "Frost damage") } })

-- Lower Blackrock Spire
Add({ "Mor Grayhoof" }, {  }, { air = { T("NATURE_RES", "Nature damage") } })
Add({ "Mother Smolderweb", "Mutter Glimmernetz" }, {  }, { water = { T("POISON_CLEANSE", "Poison") } })
Add({ "Urok Doomhowl", "Urok Schreckensbote" }, {  }, { earth = { T("TREMOR", "Fear") } })
Add({ "Gizrul the Slavener", "Gizrul der Geifernde" }, {  }, { water = { T("DISEASE_CLEANSE", "Disease") } })

-- Upper Blackrock Spire
Add({ "Pyroguard Emberseer", "Feuerwache Glutseher" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
Add({ "Warchief Rend Blackhand", "Kriegshäuptling Rend Blackhand", "Gyth" }, {  }, { water = { T("FIRE_RES", "Fire damage") }, fire = { T("FROST_RES", "Frost damage") } })
Add({ "The Beast", "Die Bestie" }, {  }, { earth = { T("TREMOR", "Fear") }, water = { T("FIRE_RES", "Fire damage") } })
Add({ "General Drakkisath" }, {  }, { water = { T("FIRE_RES", "Fire damage") } })
