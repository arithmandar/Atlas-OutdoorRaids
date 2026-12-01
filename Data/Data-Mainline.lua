--[[

	Atlas, a World of Warcraft instance map browser
	Copyright 2005 ~ 2010 - Dan Gilbert <dan.b.gilbert@gmail.com>
	Copyright 2010 - Lothaer <lothayer@gmail.com>, Atlas Team
	Copyright 2011 ~ 2026 - Arith Hsu, Atlas Team 

	This file is part of Atlas.

	Atlas is free software; you can redistribute it and/or modify
	it under the terms of the GNU General Public License as published by
	the Free Software Foundation; either version 2 of the License, or
	(at your option) any later version.

	Atlas is distributed in the hope that it will be useful,
	but WITHOUT ANY WARRANTY; without even the implied warranty of
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with Atlas; if not, write to the Free Software
	Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA

--]]
local _G = getfenv(0)
local _, private = ...

local LibStub = _G.LibStub
---@type AtlasAddon
local Atlas = LibStub("AceAddon-3.0"):GetAddon("Atlas")

local Client = Atlas.Client

if not Client.isRetail then
	return
end

local BZ = Atlas_GetLocaleLibBabble("LibBabble-SubZone-3.0")
local L = LibStub("AceLocale-3.0"):GetLocale(private.addon_name)
local ALC = LibStub("AceLocale-3.0"):GetLocale("Atlas")

local data = {}
private.data = data


local constants = Atlas.constants
local labelcolors = constants.colors.labels
local BLUE = labelcolors.BLUE
local GREN = labelcolors.GREN
local _RED = labelcolors._RED
local ORNG = labelcolors.ORNG
local PURP = labelcolors.PURP
local WHIT = labelcolors.WHIT
local LBLU = labelcolors.LBLU
local CYAN = labelcolors.CYAN
local GREY = labelcolors.GREY
local INDENT = labelcolors.INDENT

-- local helper functions
local function getBossName(bossname, encounterID, creatureIndex)
	return Atlas:GetBossName(bossname, encounterID, creatureIndex, private.module_name)
end

local function getCreatureName(creatureName, creatureID)
	return Atlas:GetCreatureName(creatureName, creatureID)
end

local function getQuestTitlebyID(title, id)
	return Atlas:GetQuestTitlebyID(title, id)
end

local function getItemTitlebyID(title, id)
	return Atlas:GetItemTitlebyID(title, id)
end

local function getClassName(class)
	return Atlas_GetClassName(class)
end

local function getFactionName(factionName, factionID)
	return Atlas:GetFactionName(factionName, factionID)
end

-- local constants for easier access
local SLASH = ALC["Slash"]
local COLON = ALC["Colon"]
local COMMA = ALC["Comma"]
local L_PAREN = ALC["L-Parenthesis"]
local R_PAREN = ALC["R-Parenthesis"]
local ENTRANCE = ALC["Entrance"]
local WANDERS = ALC["Wanders"]
local UPPER = ALC["Upper"]
local CONNECTION = ALC["Connection"]
local RARE = ALC["Rare"]
local RANDOM = ALC["Random"]
local HYPHEN = ALC["Hyphen"]

-- //////////////////////////////////////////////////////////////////////////////
data.maps = {
	OR_DragonIsles = {
		ZoneName = { L["Dragon Isles World Bosses"] },
		Location = { BZ["Dragon Isles"] },
		LevelRange = "70+",
		PlayerLimit = "40",
		JournalInstanceID = 1205,
		WorldMapID = 1978,
		ALModule = "Atlas_BattleforAzeroth",
		{ WHIT.." 1) "..getBossName("Strunraan, The Sky's Misery", 2515), 2515 },
		{ WHIT.." 2) "..getBossName("Liskanoth, The Futurebane", 2518), 2518 },
		{ WHIT.." 3) "..getBossName("Bazual, The Dreaded Flame", 2517), 2517 },
		{ WHIT.." 3) "..getBossName("Basrikron, The Shale Wing", 2506), 2506 },
	},
	OR_KulTiras = {
		ZoneName = { L["Kul Tiras World Bosses"] },
		Location = { BZ["Kul Tiras"] },
		LevelRange = "60+",
		PlayerLimit = "40",
		JournalInstanceID = 1028,
		WorldMapID = 876,
		ALModule = "Atlas_BattleforAzeroth",
		{ WHIT.." 1) "..getBossName("Warbringer Yenajz", 2198), 2198 },
		{ WHIT.." 2) "..getBossName("Azurethos, The Winged Typhoon", 2199), 2199 },
		{ WHIT.." 3) "..getBossName("Hailstone Construct", 2197), 2197 },
	},
	OR_Zandalar = {
		ZoneName = { L["Zandalar World Bosses"] },
		Location = { BZ["Zandalar"] },
		LevelRange = "60+",
		PlayerLimit = "40",
		JournalInstanceID = 1028,
		WorldMapID = 875,
		ALModule = "Atlas_BattleforAzeroth",
		{ WHIT.." 1) "..getBossName("Dunegorger Kraulok", 2210), 2210 },
		{ WHIT..INDENT..getBossName("Ravenous Ranishu", 2210, 2) },
		{ WHIT.." 2) "..getBossName("Ji'arak", 2141), 2141 },
		{ WHIT..INDENT..getBossName("Ji'arak Broodling", 2141, 2) },
		{ WHIT.." 3) "..getBossName("T'zane", 2139), 2139 },
	},
	OR_Azeroth = {
		ZoneName = { L["Eastern Kingdoms World Bosses"] },
		Location = { BZ["Eastern Kingdoms"] },
		LevelRange = "60+",
		PlayerLimit = "40",
		JournalInstanceID = 1028,
		WorldMapID = 13,
		ALModule = "Atlas_BattleforAzeroth",
		{ WHIT.." 1) "..getBossName("The Lion's Roar", 2212), 2212 },
		{ WHIT..INDENT..getBossName("Lion's Engineer", 2212, 2) },
		{ WHIT..INDENT..getBossName("Lion's Shieldbearer", 2212, 3) },
		{ WHIT..INDENT..getBossName("Lion's Warcaster", 2212, 4) },
		{ WHIT.." 2) "..getBossName("Doom's Howl", 2213), 2213 },
		{ WHIT..INDENT..getBossName("Doom's Howl Engineer", 2213, 2) },
		{ WHIT..INDENT..getBossName("Doom's Howl Dreadshield", 2213, 3) },
		{ WHIT..INDENT..getBossName("Doom's Howl Warcaster", 2213, 4) },
	},
	OR_Kalimdor = {
		ZoneName = { L["Kalimdor World Bosses"] },
		Location = { BZ["Kalimdor"] },
		LevelRange = "60+",
		PlayerLimit = "40",
		JournalInstanceID = 1028,
		WorldMapID = 12,
		ALModule = "Atlas_BattleforAzeroth",
		{ WHIT.." 1) "..getBossName("Ivus the Forest Lord", 2329), 2329 },
		{ WHIT.." 2) "..getBossName("Ivus the Decayed", 2345), 2345 },
	},
	OR_BrokenIsles = {
		ZoneName = { L["Broken Isles World Bosses"] },
		Location = { BZ["Broken Isles"] },
		LevelRange = "45+",
		PlayerLimit = "40",
		JournalInstanceID = 822,
		WorldMapID = 619,
		LargeMap = "OR_BrokenIsles",
		ALModule = "Atlas_Legion",
		{ WHIT.." 1) "..getBossName("Calamir", 1774)..ORNG..L_PAREN..getFactionName("Court of Farondis", 1900)..R_PAREN, 1774 },		-- (Azsuna)
		{ WHIT.." 2) "..getBossName("Withered J'im", 1796)..ORNG..L_PAREN..getFactionName("The Wardens", 1894)..R_PAREN, 1796 },		-- (Azsuna)
		{ WHIT.." 3) "..getBossName("Levantus", 1769)..ORNG..L_PAREN..getFactionName("Court of Farondis", 1900)..R_PAREN, 1769 },	-- (Azsuna)
		{ WHIT.." 4) "..getBossName("Humongris", 1770), 1770 },				-- (Val'sharah)
		{ WHIT.." 5) "..getBossName("Shar'thos", 1763), 1763 },				-- (Val'sharah)
		{ WHIT.." 6) "..getBossName("Drugon the Frostblood", 1789), 1789 },		-- (Highmountain)
		{ WHIT.." 7) "..getBossName("Flotsam", 1795)..ORNG..L_PAREN..getFactionName("Highmountain Tribe", 1828)..R_PAREN, 1795 },	-- (Highmountain)
		{ WHIT.." 8) "..getBossName("Ana-Mouz", 1790)..ORNG..L_PAREN..getFactionName("The Nightfallen", 1859)..R_PAREN, 1790 },		-- (Stormheim)
		{ WHIT.." 9) "..getBossName("The Soultakers", 1756), 1756 },			-- (Stormheim)
		{ INDENT..WHIT..getBossName("Soultrapper Mevra", 1756, 1), 1756 },
		{ INDENT..WHIT..getBossName("Captain Hring", 1756, 2), 1756 },
		{ INDENT..WHIT..getBossName("Reaver Jdorn", 1756, 3), 1756 },
		{ WHIT.."10) "..getBossName("Nithogg", 1749), 1749 },				-- (Stormheim)
		{ WHIT.."11) "..getBossName("Na'zak the Fiend", 1783), 1783 },			-- (Suramar)
		{ WHIT.."12) "..getBossName("Brutallus", 1883)..ORNG..L_PAREN..getFactionName("Armies of Legionfall", 2045)..R_PAREN, 1883 },
		{ WHIT.."13) "..getBossName("Malificus", 1884)..ORNG..L_PAREN..getFactionName("Armies of Legionfall", 2045)..R_PAREN, 1884 },
		{ WHIT.."14) "..getBossName("Si'vash", 1885)..ORNG..L_PAREN..getFactionName("Armies of Legionfall", 2045)..R_PAREN, 1885 },
		{ WHIT.."15) "..getBossName("Apocron", 1956)..ORNG..L_PAREN..getFactionName("Armies of Legionfall", 2045)..R_PAREN, 1956 },
		{ "" },
		{ LBLU..ACHIEVEMENTS..COLON },
		{ "Unleashed Monstrosities", "ac=11160" },
		{ "Terrors of the Shore", "ac=11786" },
	},
	OR_BrokenShore = {
		ZoneName = { L["Broken Shore World Bosses"] },
		Location = { BZ["Broken Shore"] },
		LevelRange = "45+",
		PlayerLimit = "40",
		JournalInstanceID = 822,
		WorldMapID = 646,
		LargeMap = "OR_BrokenShore",
		ALModule = "Atlas_Legion",
		{ WHIT.."12) "..getBossName("Brutallus", 1883), 1883 },
		{ WHIT.."13) "..getBossName("Malificus", 1884), 1884 },
		{ INDENT..ORNG..L_PAREN..getFactionName("Armies of Legionfall", 2045)..R_PAREN },
		{ WHIT.."14) "..getBossName("Si'vash", 1885), 1885 },
		{ WHIT.."15) "..getBossName("Apocron", 1956), 1956 },
		{ "" },
		{ LBLU..ACHIEVEMENTS..COLON },
		{ "Terrors of the Shore", "ac=11786" },
	},
	OR_Draenor = {
		ZoneName = { L["Draenor World Bosses"] },
		Location = { BZ["Draenor"] },
		LevelRange = "40+",
		PlayerLimit = "--",
		JournalInstanceID = 557,
		WorldMapID = 572,
		LargeMap = "OR_Draenor",
		ALModule = "Atlas_WarlordsofDraenor",
		{ WHIT.." 1) "..getBossName("Drov the Ruiner", 1291), 1291 },
		{ WHIT..INDENT..getBossName("Frenzied Rumbler", 1291, 2), 1291 },
		{ WHIT.." 2) "..getBossName("Tarlna the Ageless", 1211), 1211 },
		{ WHIT..INDENT..getBossName("Giant Lasher", 1211, 3), 1211 },
		{ WHIT..INDENT..getBossName("Untamed Mandragora", 1211, 2), 1211 },
		{ WHIT.." 3) "..getBossName("Rukhmar", 1262), 1262 },
		{ WHIT.." 4) "..getBossName("Supreme Lord Kazzak", 1452), 1452 },
		{ "" },
		{ LBLU..ACHIEVEMENTS..COLON },
		{ "Goliaths of Gorgrond", "ac=9423" },
		{ "So Grossly Incandescent", "ac=9425" },
		{ "The Legion Will NOT Conquer All", "ac=10071" },
	},
	OR_Pandaria = {
		ZoneName = { L["Pandaria World Bosses"] },
		Location = { BZ["Pandaria"] },
		LevelRange = "35+",
		PlayerLimit = "--",
		JournalInstanceID = 322,
		WorldMapID = 424,
		LargeMap = "OR_Pandaria",
		ALModule = "Atlas_MistsofPandaria",
		{ WHIT.." 1) "..getBossName("Nalak, The Storm Lord", 814), 814 },
		{ WHIT.." 2) "..getBossName("Oondasta", 826), 826 },
		{ WHIT.." 3) "..getBossName("Sha of Anger", 691), 691 },
		{ WHIT.." 4) "..getBossName("Salyis's Warband", 725), 725 },
		{ WHIT..INDENT..getBossName("Galleon", 725, 1), 725 },
		{ WHIT..INDENT..getBossName("Chief Salyis", 725, 2), 725 },
		{ WHIT.." 5) "..getBossName("Ordos, Fire-God of the Yaungol", 861), 861 },
		{ WHIT.." 6) "..getFactionName("The August Celestials", 1341) },
		{ WHIT..INDENT..getBossName("Chi-Ji, The Red Crane", 857), 857 },
		{ WHIT..INDENT..getBossName("Niuzao, The Black Ox", 859), 859 },
		{ WHIT..INDENT..getBossName("Xuen, The White Tiger", 860), 860 },
		{ WHIT..INDENT..getBossName("Yu'lon, The Jade Serpent", 858), 858 },
		{ "" },
		{ LBLU..ACHIEVEMENTS..COLON },
		{ "Praise the Sun!", "ac=8028" },
		{ "Millions of Years of Evolution vs. My Fist", "ac=8123" },
		{ "Settle Down, Bro", "ac=6480" },
		{ "Extinction Event", "ac=6517" },
		{ "Celestial Challenge", "ac=8535" },
	},
	OR_Skettis = {
		ZoneName = { BZ["Skettis"] },
		Location = { BZ["Blackwind Valley"]..", "..BZ["Terokkar Forest"] },
		LevelRange = "30+",
		PlayerLimit = "40",
		{ WHIT.."1) "..BZ["Blackwind Landing"], 10001 },
		{ WHIT..INDENT..L["Sky Commander Adaris"] },
		{ WHIT..INDENT..L["Sky Sergeant Doryn"] },
		{ WHIT..INDENT..L["Skyguard Handler Deesak"] },
		{ WHIT..INDENT..L["Severin <Skyguard Medic>"] },
		{ WHIT..INDENT..L["Grella <Skyguard Quartermaster>"] },
		{ WHIT..INDENT..L["Hazzik"] },
		{ WHIT.."2) "..L["Ancient Skull Pile"], 10002 },
		{ WHIT..INDENT..L["Terokk"]..L_PAREN..ALC["Summon"]..R_PAREN },
		{ WHIT.."3) "..L["Sahaak <Keeper of Scrolls>"], 10003 },
		{ WHIT.."4) "..L["Skyguard Prisoner"]..L_PAREN..RANDOM..R_PAREN, 10004 },
		{ WHIT.."5) "..L["Talonpriest Ishaal"], 10005 },
		{ WHIT.."6) "..L["Talonpriest Skizzik"], 10006 },
		{ WHIT.."7) "..L["Talonpriest Zellek"], 10007 },
		{ WHIT.."8) "..L["Hazzik's Package"], 10008 },
		{ WHIT.."9) "..ALC["Graveyard"], 10009 },
		{ GREN.."1') "..L["Skull Pile"], 10010 },
		{ GREN..INDENT..L["Darkscreecher Akkarai"]..L_PAREN..ALC["Summon"]..R_PAREN },
		{ GREN..INDENT..L["Gezzarak the Huntress"]..L_PAREN..ALC["Summon"]..R_PAREN },
		{ GREN..INDENT..L["Karrog"]..L_PAREN..ALC["Summon"]..R_PAREN },
		{ GREN..INDENT..L["Vakkiz the Windrager"]..L_PAREN..ALC["Summon"]..R_PAREN },
	},
	OR_DoomLordKazzak = {
		ZoneName = { getCreatureName("Doom Lord Kazzak", 18728) },
		Location = { BZ["Hellfire Peninsula"] },
		LevelRange = "30+",
		PlayerLimit = "40",
		{ WHIT.."1) "..getCreatureName("Doom Lord Kazzak", 18728), 10001 },
		{ WHIT.."2) "..BZ["Invasion Point: Annihilator"], 10002 },
		{ WHIT.."3) "..BZ["Forge Camp: Rage"], 10003 },
		{ WHIT.."4) "..BZ["Forge Camp: Mageddon"], 10004 },
		{ WHIT.."5) "..BZ["Thrallmar"], 10005 },
	},
	OR_Doomwalker = {
		ZoneName = { getCreatureName("Doomwalker", 17711) },
		Location = { BZ["Shadowmoon Valley"] },
		LevelRange = "30+",
		PlayerLimit = "40",
		{ WHIT.."1) "..getCreatureName("Doomwalker", 17711), 10001 },
	},
}

data.coords = {
	OR_DragonIsles = {
		{ 1, 2515, 294, 348 },
		{ 2, 2518, 20, 20 },
		{ 3, 2517, 20, 60 },
		{ 3, 2506, 20, 100 },
	},
	OR_KulTiras = {
		{ 1, 2198, 407, 128 },
		{ 2, 2199, 310, 247 },
		{ 3, 2197, 197, 399 },
	},
    OR_Zandalar = {
        { "1", 2210, 138, 152 }, -- white
        { "2", 2141, 367, 282 }, -- white
        { "3", 2139, 271, 119 }, -- white
    },
	OR_Azeroth = {
		{ 1, 2212, 283, 147 },
		{ 2, 2213, 276, 155 },
	},
	OR_Kalimdor = {
		{ 1, 2329, 223, 102 },
		{ 2, 2345, 213, 113 },
	},
	OR_DoomLordKazzak = {
		{ 1, 10001, 296, 206 },
		{ 2, 10002, 139, 334 },
		{ 3, 10003, 234, 369 },
		{ 4, 10004, 326, 357 },
		{ 5, 10005, 158, 430 },
	},
	OR_Doomwalker = {
		{ 1, 10001, 271, 247 },
	},
	OR_BrokenIsles = {
		{  1, 1774, 114, 378, 327, 499 }, -- Calamir
		{  2, 1796, 152, 375, 374, 502 }, -- Withered J'im
		{  3, 1769, 130, 347, 341, 460 }, -- Levantus
		{  4, 1770,  78, 201, 281, 274 }, -- Humongris
		{  5, 1763, 149, 159, 363, 209 }, -- Shar'thos
		{  6, 1789, 274, 150, 525, 201 }, -- Drugon the Frostblood
		{  7, 1795, 249,  22, 492, 39 }, -- Flotsam
		{  8, 1790, 217, 261, 457, 342 }, -- Ana-Mouz
		{  9, 1756, 405,  98, 689, 132 }, -- The Soultakers
		{ 10, 1749, 323, 133, 605, 177 }, -- Nithogg
		{ 11, 1783, 180, 232, 412, 310 }, -- Na'zak the Fiend
		{ 12, 1883, 315, 340, 580, 441 }, -- Brutallus
		{ 13, 1884, 308, 333, 570, 438 }, -- Malificus
		{ 14, 1885, 363, 338, 639, 442 }, -- Si'vash
		{ 15, 1956, 315, 369, 581, 482 }, -- Apocron
	},
	OR_BrokenShore = {
		{ 12, 1883, 263, 175, 428, 196 }, -- Brutallus
		{ 13, 1884, 251, 168, 415, 192 }, -- Malificus
		{ 14, 1885, 478, 185, 778, 207 }, -- Si'vash
		{ 15, 1956, 269, 333, 441, 452 }, -- Apocron
	},
	OR_Draenor = {
		{ 1, 1291, 271, 119, 517, 153 }, -- Drov the Ruiner
		{ 2, 1211, 286, 207, 537, 282 }, -- Tarlna the Ageless
		{ 3, 1262, 274, 424, 519, 588 }, -- Rukhmar
		{ 4, 1452, 351, 203, 637, 268 }, -- Supreme Lord Kazzak
	},
	OR_Pandaria = {
		{ 1, 814,  58,  81, 217, 91 }, -- Nalak, The Storm Lord
		{ 2, 826, 219,  70, 475, 66 }, -- Oondasta
		{ 3, 691, 240, 211, 513, 295 }, -- Sha of Anger
		{ 4, 725, 270, 324, 552, 482 }, -- Salyis's Warband
		{ 5, 861, 463, 310, 870, 458 }, -- Ordos, Fire-God of the Yaungol
		{ 6, 857, 450, 321, 849, 473 }, -- Chi-Ji, The Red Crane
		{ 6, 859, 464, 321, 864, 473 }, -- Niuzao, The Black Ox
		{ 6, 860, 450, 337, 850, 494 }, -- Xuen, The White Tiger
		{ 6, 858, 464, 337, 864, 494 }, -- Yu'lon, The Jade Serpent
	},
	OR_Skettis = { 
		{ 1, 10001, 187, 67 },
		{ 2, 10002, 244, 270 },
		{ 3, 10003, 264, 308 },
		{ 4, 10004, 113, 235 },
		{ 4, 10004, 305, 211 },
		{ 4, 10004, 477, 428 },
		{ 5, 10005, 322, 286 },
		{ 6, 10006, 335, 345 },
		{ 7, 10007, 345, 213 },
		{ 8, 10008, 463, 316 },
		{ 9, 10009, 148, 339 },
		{ "1'", 10010, 137, 223 },
		{ "1'", 10010, 119, 284 },
		{ "1'", 10010, 337, 226 },
		{ "1'", 10010, 347, 307 },
		{ "1'", 10010, 349, 375 },
		{ "1'", 10010, 433, 329 },
		{ "1'", 10010, 401, 457 },
		{ "1'", 10010, 479, 337 },
		{ "1'", 10010, 466, 447 },
	},
}

