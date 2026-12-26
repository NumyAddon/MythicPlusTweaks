--- @class MPT_NS
local MPT = select(2, ...);
--- @class MPT_Data
local Data = {}
MPT.Data = Data

--- @type table<number, number> # [activityID] = challengeModeMapID - there is currently no in-game way to get the ChallengeModeMapId from the ActivityID, so we have to resort to a hardcoded map
Data.ActivityIdToChallengeMapIdMap = {
    [1192] = 2, -- Temple of the Jade Serpent
    [182] = 161, -- Skyreach
    [1695] = 163, -- Bloodmaul Slag Mines
    [1193] = 165, -- Shadowmoon Burial Grounds
    [183] = 166, -- Grimrail Depot
    [184] = 168, -- The Everbloom
    [180] = 169, -- Iron Docks
    [459] = 197, -- Eye of Azshara
    [1782] = 197, -- Eye of Azshara
    [460] = 198, -- Darkheart Thicket
    [1788] = 198, -- Darkheart Thicket
    [463] = 199, -- Black Rook Hold
    [1790] = 199, -- Black Rook Hold
    [461] = 200, -- Halls of Valor
    [1783] = 200, -- Halls of Valor
    [462] = 206, -- Neltharion's Lair
    [1785] = 206, -- Neltharion's Lair
    [464] = 207, -- Vault of the Wardens
    [1795] = 207, -- Vault of the Wardens
    [465] = 208, -- Maw of Souls
    [1787] = 208, -- Maw of Souls
    [467] = 209, -- The Arcway
    [1791] = 209, -- The Arcway
    [466] = 210, -- Court of Stars
    [1789] = 210, -- Court of Stars
    [476] = 233, -- Cathedral of Eternal Night
    [1945] = 233, -- Cathedral of Eternal Night
    [471] = 227, -- Return to Karazhan: Lower
    [473] = 234, -- Return to Karazhan: Upper
    [1793] = 234, -- Return to Karazhan: Upper
    [1794] = 234, -- Return to Karazhan: Upper
    [502] = 244, -- Atal'Dazar
    [518] = 245, -- Freehold
    [526] = 246, -- Tol Dagor
    [510] = 247, -- The MOTHERLODE!!
    [530] = 248, -- Waycrest Manor
    [514] = 249, -- Kings' Rest
    [661] = 249, -- Kings' Rest
    [504] = 250, -- Temple of Sethraliss
    [507] = 251, -- The Underrot
    [522] = 252, -- Shrine of the Storm
    [534] = 353, -- Siege of Boralus
    [659] = 353, -- Siege of Boralus
    [679] = 369, -- Operation: Mechagon - Junkyard
    [683] = 370, -- Operation: Mechagon - Workshop
    [703] = 375, -- Mists of Tirna Scithe
    [713] = 376, -- The Necrotic Wake
    [695] = 377, -- De Other Side
    [699] = 378, -- Halls of Atonement
    [691] = 379, -- Plaguefall
    [705] = 380, -- Sanguine Depths
    [709] = 381, -- Spires of Ascension
    [717] = 382, -- Theater of Pain
    [1016] = 391, -- Tazavesh: Streets of Wonder
    [1017] = 392, -- Tazavesh: So'leah's Gambit
    [1176] = 399, -- Ruby Life Pools
    [1184] = 400, -- The Nokhud Offensive
    [1180] = 401, -- The Azure Vault
    [1160] = 402, -- Algeth'ar Academy
    [1188] = 403, -- Uldaman: Legacy of Tyr
    [1172] = 404, -- Neltharus
    [1164] = 405, -- Brackenhide Hollow
    [1168] = 406, -- Halls of Infusion
    [1195] = 438, -- The Vortex Pinnacle
    [1274] = 456, -- Throne of the Tides
    [1247] = 463, -- Dawn of the Infinite: Galakrond's Fall
    [1248] = 464, -- Dawn of the Infinite: Murozond's Rise
    [1281] = 499, -- Priory of the Sacred Flame
    [1283] = 500, -- The Rookery
    [1287] = 501, -- The Stonevault
    [1288] = 502, -- City of Threads
    [1284] = 503, -- Ara-Kara, City of Echoes
    [1282] = 504, -- Darkflame Cleft
    [1285] = 505, -- The Dawnbreaker
    [1286] = 506, -- Cinderbrew Meadery
    [1290] = 507, -- Grim Batol
    [1550] = 525, -- Operation: Floodgate
    [1702] = 541, -- The Stonecore
    [1694] = 542, -- Eco-Dome Al'dani
    [1770] = 556, -- Pit of Saron
    [1542] = 557, -- Windrunner Spire
    [1760] = 558, -- Magisters' Terrace
    [1768] = 559, -- Nexus-Point Xenas
    [1764] = 560, -- Maisara Caverns
    [486] = 583, -- Seat of the Triumvirate
    [1949] = 584, -- The Blinding Vale
    [1951] = 585, -- Voidscar Arena
    [1952] = 586, -- Den of Nalorakk
    [1950] = 587, -- Murder Row
    [1933] = 588, -- Altar of Fangs
    [2048] = 593, -- Thraegar's Stand
};

--- @type table<number, number> # [challengeModeMapID] = EJ button texture
Data.IconMap = {
    [2] = 632276, -- Temple of the Jade Serpent
    [56] = 632275, -- Stormstout Brewery
    [57] = 632270, -- Gate of the Setting Sun
    [58] = 632274, -- Shado-Pan Monastery
    [59] = 643263, -- Siege of Niuzao Temple
    [60] = 632272, -- Mogu'shan Palace
    [76] = 608215, -- Scholomance
    [77] = 643262, -- Scarlet Halls
    [78] = 608214, -- Scarlet Monastery
    [161] = 1041999, -- Skyreach
    [163] = 1041994, -- Bloodmaul Slag Mines
    [164] = 1041992, -- Auchindoun
    [165] = 1041998, -- Shadowmoon Burial Grounds
    [166] = 1041996, -- Grimrail Depot
    [167] = 1042000, -- Upper Blackrock Spire
    [168] = 1060547, -- The Everbloom
    [169] = 1060548, -- Iron Docks
    [197] = 1498157, -- Eye of Azshara
    [198] = 1411855, -- Darkheart Thicket
    [199] = 1411853, -- Black Rook Hold
    [200] = 1498158, -- Halls of Valor
    [206] = 1450574, -- Neltharion's Lair
    [207] = 1411858, -- Vault of the Wardens
    [208] = 1411856, -- Maw of Souls
    [209] = 1411857, -- The Arcway
    [210] = 1498156, -- Court of Stars
    [227] = 1537283, -- Return to Karazhan: Lower
    [233] = 1616922, -- Cathedral of Eternal Night
    [234] = 1537283, -- Return to Karazhan: Upper
    [239] = 1718213, -- Seat of the Triumvirate
    [244] = 1778892, -- Atal'Dazar
    [245] = 1778893, -- Freehold
    [246] = 2178276, -- Tol Dagor
    [247] = 2178274, -- The MOTHERLODE!!
    [248] = 2178278, -- Waycrest Manor
    [249] = 2178269, -- Kings' Rest
    [250] = 2178273, -- Temple of Sethraliss
    [251] = 2178275, -- The Underrot
    [252] = 2178271, -- Shrine of the Storm
    [353] = 2178272, -- Siege of Boralus
    [369] = 3025325, -- Operation: Mechagon - Junkyard
    [370] = 3025325, -- Operation: Mechagon - Workshop
    [375] = 3759909, -- Mists of Tirna Scithe
    [376] = 3759910, -- The Necrotic Wake
    [377] = 3759915, -- De Other Side
    [378] = 3759908, -- Halls of Atonement
    [379] = 3759911, -- Plaguefall
    [380] = 3759912, -- Sanguine Depths
    [381] = 3759913, -- Spires of Ascension
    [382] = 3759914, -- Theater of Pain
    [391] = 4182022, -- Tazavesh: Streets of Wonder
    [392] = 4182022, -- Tazavesh: So'leah's Gambit
    [399] = 4742927, -- Ruby Life Pools
    [400] = 4742924, -- The Nokhud Offensive
    [401] = 4742829, -- The Azure Vault
    [402] = 4742929, -- Algeth'ar Academy
    [403] = 4742930, -- Uldaman: Legacy of Tyr
    [404] = 4742928, -- Neltharus
    [405] = 4742923, -- Brackenhide Hollow
    [406] = 4742926, -- Halls of Infusion
    [438] = 522361, -- The Vortex Pinnacle
    [456] = 522362, -- Throne of the Tides
    [463] = 5221768, -- Dawn of the Infinite: Galakrond's Fall
    [464] = 5221768, -- Dawn of the Infinite: Murozond's Rise
    [499] = 5912551, -- Priory of the Sacred Flame
    [500] = 5912553, -- The Rookery
    [501] = 5912554, -- The Stonevault
    [502] = 5912548, -- City of Threads
    [503] = 5912546, -- Ara-Kara, City of Echoes
    [504] = 5912549, -- Darkflame Cleft
    [505] = 5912552, -- The Dawnbreaker
    [506] = 5912547, -- Cinderbrew Meadery
    [507] = 522354, -- Grim Batol
    [525] = 6422412, -- Operation: Floodgate
    [541] = 522360, -- The Stonecore
    [542] = 7074042, -- Eco-Dome Al'dani
    [556] = 608210, -- Pit of Saron
    [557] = 7464937, -- Windrunner Spire
    [558] = 7467174, -- Magisters' Terrace
    [559] = 7570501, -- Nexus-Point Xenas
    [560] = 7478529, -- Maisara Caverns
    [583] = 1718213, -- Seat of the Triumvirate
    [584] = 7478528, -- The Blinding Vale
    [585] = 7479110, -- Voidscar Arena
    [586] = 7478530, -- Den of Nalorakk
    [587] = 7467175, -- Murder Row
    [588] = 7956179, -- Altar of Fangs
    [592] = 522356, -- Halls of Origination
    [593] = 8500169, -- Thraegar's Stand
};

Data.Portals = {};
do
    --- @enum MPT_TeleportImplType
    Data.Portals.Types = {
        DUNGEON_PORTAL = 'dungeon_portal',
        TOY = 'toy',
        CLASS_TELEPORT = 'mage_teleport',
        HEARTHSTONE = 'hearthstone',
        --- not used directly, but as a subtype for TYPE_HEARTHSTONE
        ITEM = 'item',
    }
    local types = Data.Portals.Types

    --- @param itemID number
    --- @return MPT_ItemTeleportImpl
    local function toy(itemID)
        return {
            icon = select(5, C_Item.GetItemInfoInstant(itemID)),
            itemID = itemID,
            available = function()
                return PlayerHasToy(itemID) and C_ToyBox.IsToyUsable(itemID);
            end,
            cooldown = function() return C_Item.GetItemCooldown(itemID); end,
            type = types.TOY,
        };
    end
    --- @param itemID number
    --- @param optionType MPT_TeleportImplType?
    --- @return MPT_ItemTeleportImpl
    local function item(itemID, optionType)
        return {
            icon = select(5, C_Item.GetItemInfoInstant(itemID)),
            itemID = itemID,
            available = function()
                return C_Item.GetItemCount(itemID) > 0 and C_Item.IsUsableItem(itemID);
            end,
            cooldown = function() return C_Item.GetItemCooldown(itemID); end,
            type = types.ITEM,
            optionType = optionType or types.TOY,
        };
    end
    --- @param spellIDs number[]
    --- @param type MPT_TeleportImplType
    --- @return MPT_SpellTeleportImpl
    local function spell(spellIDs, type)
        local function getSpellID()
            for _, spellID in ipairs(spellIDs) do
                if C_SpellBook.IsSpellInSpellBook(spellID, Enum.SpellBookSpellBank.Player, false) then
                    return spellID;
                end
            end

            return nil;
        end

        return {
            icon = C_Spell.GetSpellTexture(getSpellID() or spellIDs[1]),
            spellID = function() return getSpellID() or spellIDs[1] end,
            available = function()
                return nil ~= getSpellID();
            end,
            cooldown = function()
                local spellCooldownInfo = C_Spell.GetSpellCooldown(getSpellID() or spellIDs[1]);
                if spellCooldownInfo then
                    return spellCooldownInfo.startTime, spellCooldownInfo.duration, spellCooldownInfo.isEnabled;
                end
            end,
            type = type,
        };
    end
    --- @param spellID number
    --- @param ... number
    --- @return MPT_SpellTeleportImpl
    local function dungeonPortal(spellID, ...)
        return spell({ spellID, ... }, types.DUNGEON_PORTAL);
    end
    --- @param spellID number
    --- @return MPT_SpellTeleportImpl
    local function classTeleport(spellID)
        return spell({ spellID }, types.CLASS_TELEPORT);
    end
    --- @type MPT_TeleportImpl[][] # implementations that share a cooldown, go into the same subtable
    local hearthstoneImplementations = {
        {
            classTeleport(556), -- Astral Recall
        },
        {
            item(6948, types.HEARTHSTONE), -- Hearthstone
            toy(166747), -- Brewfest Reveler's Hearthstone
            toy(190237), -- Broker Translocation Matrix
            toy(265100), -- Corewarden's Hearthstone
            toy(246565), -- Cosmic Hearthstone
            toy(93672), -- Dark Portal
            toy(208704), -- Deepdweller's Earthen Hearthstone
            toy(188952), -- Dominated Hearthstone
            toy(210455), -- Draenic Hologem
            toy(190196), -- Enlightened Hearthstone
            toy(172179), -- Eternal Traveler's Hearthstone
            toy(54452), -- Ethereal Portal
            toy(236687), -- Explosive Hearthstone
            toy(166746), -- Fire Eater's Hearthstone
            toy(162973), -- Greatfather Winter's Hearthstone
            toy(163045), -- Headless Horseman's Hearthstone
            toy(209035), -- Hearthstone of the Flame
            toy(281136), -- Hiveborne Hearthstone
            toy(168907), -- Holographic Digitalization Hearthstone
            toy(184353), -- Kyrian Hearthstone
            toy(257736), -- Lightcalled Hearthstone
            toy(276370), -- Lightveil Hearth Beacon
            toy(165669), -- Lunar Elder's Hearthstone
            toy(264367), -- Mycomancer's Hearthspore
            toy(263489), -- Naaru's Enfold
            toy(182773), -- Necrolord Hearthstone
            toy(180290), -- Night Fae Hearthstone
            toy(165802), -- Noble Gardener's Hearthstone
            toy(228940), -- Notorious Thread's Hearthstone
            toy(200630), -- Ohn'ir Windsage's Hearthstone
            toy(245970), -- P.O.S.T. Master's Express Hearthstone
            toy(206195), -- Path of the Naaru
            toy(165670), -- Peddlefeet's Lovely Hearthstone
            toy(263933), -- Preyseeker's Hearthstone
            toy(235016), -- Redeployment Module
            toy(281615), -- Shadeweaver's Hearthstone
            toy(212337), -- Stone of the Hearth
            toy(64488), -- The Innkeeper's Daughter
            toy(193588), -- Timewalker's Hearthstone
            toy(142542), -- Tome of Town Portal
            toy(183716), -- Venthyr Sinstone
            toy(288912), -- Wood-Cursed Hearthstone
        },
    };
    --- @param areaID number
    --- @return MPT_HearthstoneTeleportImpl
    local function hearthstone(areaID)
        local areaName = C_Map.GetAreaInfo(areaID);

        return {
            available = function()
                return GetBindLocation() == areaName;
            end,
            type = types.HEARTHSTONE,
            implementations = hearthstoneImplementations,
        };
    end

    --- @type table<string, MPT_SpellTeleportImpl>
    Data.Portals.dungeonPortals = {
        TempleoftheJadeSerpent = dungeonPortal(131204),
        StormstoutBrewery = dungeonPortal(131205),
        GateoftheSettingSun = dungeonPortal(131225),
        ShadoPanMonastery = dungeonPortal(131206),
        SiegeofNiuzaoTemple = dungeonPortal(131228),
        MogushanPalace = dungeonPortal(131222),
        Scholomance = dungeonPortal(131232),
        ScarletHalls = dungeonPortal(131231),
        ScarletMonastery = dungeonPortal(131229),
        Skyreach = dungeonPortal(159898, 1254557),
        BloodmaulSlagMines = dungeonPortal(159895),
        Auchindoun = dungeonPortal(159897),
        ShadowmoonBurialGrounds = dungeonPortal(159899),
        GrimrailDepot = dungeonPortal(159900),
        UpperBlackrockSpire = dungeonPortal(159902),
        TheEverbloom = dungeonPortal(159901),
        IronDocks = dungeonPortal(159896),
        DarkheartThicket = dungeonPortal(424163),
        BlackRookHold = dungeonPortal(424153),
        HallsofValor = dungeonPortal(393764),
        NeltharionsLair = dungeonPortal(410078),
        CourtofStars = dungeonPortal(393766),
        ReturntoKarazhan = dungeonPortal(373262),
        SeatoftheTriumvirate = dungeonPortal(1254551),
        AtalDazar = dungeonPortal(424187),
        Freehold = dungeonPortal(410071),
        TheMOTHERLODE = dungeonPortal(467553, 467555),
        WaycrestManor = dungeonPortal(424167),
        KingsRest = dungeonPortal(1286831),
        TempleofSethraliss = dungeonPortal(1286828),
        TheUnderrot = dungeonPortal(410074),
        SiegeofBoralus = dungeonPortal(445418, 464256),
        OperationMechagon = dungeonPortal(373274),
        MistsofTirnaScithe = dungeonPortal(354464),
        TheNecroticWake = dungeonPortal(354462),
        DeOtherSide = dungeonPortal(354468),
        HallsofAtonement = dungeonPortal(354465),
        Plaguefall = dungeonPortal(354463),
        SanguineDepths = dungeonPortal(354469),
        SpiresofAscension = dungeonPortal(354466),
        TheaterofPain = dungeonPortal(354467),
        Tazavesh = dungeonPortal(367416),
        RubyLifePools = dungeonPortal(393256),
        TheNokhudOffensive = dungeonPortal(393262),
        TheAzureVault = dungeonPortal(393279),
        AlgetharAcademy = dungeonPortal(393273),
        UldamanLegacyofTyr = dungeonPortal(393222),
        Neltharus = dungeonPortal(393276),
        BrackenhideHollow = dungeonPortal(393267),
        HallsofInfusion = dungeonPortal(393283),
        TheVortexPinnacle = dungeonPortal(410080),
        ThroneoftheTides = dungeonPortal(424142),
        DawnoftheInfinite = dungeonPortal(424197),
        PrioryoftheSacredFlame = dungeonPortal(445444),
        TheRookery = dungeonPortal(445443),
        TheStonevault = dungeonPortal(445269),
        CityofThreads = dungeonPortal(445416),
        AraKaraCityofEchoes = dungeonPortal(445417),
        DarkflameCleft = dungeonPortal(445441),
        TheDawnbreaker = dungeonPortal(445414),
        CinderbrewMeadery = dungeonPortal(445440, 467546),
        GrimBatol = dungeonPortal(445424),
        OperationFloodgate = dungeonPortal(1216786),
        TheStonecore = dungeonPortal(1326101),
        EcoDomeAldani = dungeonPortal(1237215),
        PitofSaron = dungeonPortal(1254555),
        WindrunnerSpire = dungeonPortal(1254400),
        MagistersTerrace = dungeonPortal(1254572),
        NexusPointXenas = dungeonPortal(1254563),
        MaisaraCaverns = dungeonPortal(1254559),
        TheBlindingVale = dungeonPortal(1286801),
        VoidscarArena = dungeonPortal(1286804),
        DenofNalorakk = dungeonPortal(1286807),
        MurderRow = dungeonPortal(1286809),
        AltarofFangs = dungeonPortal(1286812),
        ThraegarsStand = dungeonPortal(1326003),
    };

    --- @type table<number, string> # [mapID] = map key
    Data.Portals.maps = {
        [2] = 'TempleoftheJadeSerpent',
        [56] = 'StormstoutBrewery',
        [57] = 'GateoftheSettingSun',
        [58] = 'ShadoPanMonastery',
        [59] = 'SiegeofNiuzaoTemple',
        [60] = 'MogushanPalace',
        [76] = 'Scholomance',
        [77] = 'ScarletHalls',
        [78] = 'ScarletMonastery',
        [161] = 'Skyreach',
        [163] = 'BloodmaulSlagMines',
        [164] = 'Auchindoun',
        [165] = 'ShadowmoonBurialGrounds',
        [166] = 'GrimrailDepot',
        [167] = 'UpperBlackrockSpire',
        [168] = 'TheEverbloom',
        [169] = 'IronDocks',
        [197] = 'EyeofAzshara',
        [198] = 'DarkheartThicket',
        [199] = 'BlackRookHold',
        [200] = 'HallsofValor',
        [206] = 'NeltharionsLair',
        [207] = 'VaultoftheWardens',
        [208] = 'MawofSouls',
        [209] = 'TheArcway',
        [210] = 'CourtofStars',
        [227] = 'ReturntoKarazhan',
        [233] = 'CathedralofEternalNight',
        [234] = 'ReturntoKarazhan',
        [239] = 'SeatoftheTriumvirate',
        [244] = 'AtalDazar',
        [245] = 'Freehold',
        [246] = 'TolDagor',
        [247] = 'TheMOTHERLODE',
        [248] = 'WaycrestManor',
        [249] = 'KingsRest',
        [250] = 'TempleofSethraliss',
        [251] = 'TheUnderrot',
        [252] = 'ShrineoftheStorm',
        [353] = 'SiegeofBoralus',
        [369] = 'OperationMechagon',
        [370] = 'OperationMechagon',
        [375] = 'MistsofTirnaScithe',
        [376] = 'TheNecroticWake',
        [377] = 'DeOtherSide',
        [378] = 'HallsofAtonement',
        [379] = 'Plaguefall',
        [380] = 'SanguineDepths',
        [381] = 'SpiresofAscension',
        [382] = 'TheaterofPain',
        [391] = 'Tazavesh',
        [392] = 'Tazavesh',
        [399] = 'RubyLifePools',
        [400] = 'TheNokhudOffensive',
        [401] = 'TheAzureVault',
        [402] = 'AlgetharAcademy',
        [403] = 'UldamanLegacyofTyr',
        [404] = 'Neltharus',
        [405] = 'BrackenhideHollow',
        [406] = 'HallsofInfusion',
        [438] = 'TheVortexPinnacle',
        [456] = 'ThroneoftheTides',
        [463] = 'DawnoftheInfinite',
        [464] = 'DawnoftheInfinite',
        [499] = 'PrioryoftheSacredFlame',
        [500] = 'TheRookery',
        [501] = 'TheStonevault',
        [502] = 'CityofThreads',
        [503] = 'AraKaraCityofEchoes',
        [504] = 'DarkflameCleft',
        [505] = 'TheDawnbreaker',
        [506] = 'CinderbrewMeadery',
        [507] = 'GrimBatol',
        [525] = 'OperationFloodgate',
        [541] = 'TheStonecore',
        [542] = 'EcoDomeAldani',
        [556] = 'PitofSaron',
        [557] = 'WindrunnerSpire',
        [558] = 'MagistersTerrace',
        [559] = 'NexusPointXenas',
        [560] = 'MaisaraCaverns',
        [583] = 'SeatoftheTriumvirate',
        [584] = 'TheBlindingVale',
        [585] = 'VoidscarArena',
        [586] = 'DenofNalorakk',
        [587] = 'MurderRow',
        [588] = 'AltarofFangs',
        [592] = 'HallsofOrigination',
        [593] = 'ThraegarsStand',
    };

    local dungeon = Data.Portals.dungeonPortals;

    local hearthstones = {
        SilvermoonMidnight = hearthstone(16645),
        Tazavesh = hearthstone(15781),
        Dornogal = hearthstone(14771),
        Valdrakken = hearthstone(13862),
    };

    local toys = {
        SilvermoonMidnightArcantina = toy(253629), -- exits out into silvermoon city
        DalaranNorthrend = item(52251), -- Jaina's Locket
        GarrisonHearthstone = toy(110560),
        DalaranHearthstone = toy(140192),
        EngiWormholeDraenor = toy(112059), -- Engineering, can select which zone to go to
        EngiWormholeNorthrend = toy(48933), -- Engineering, can't select zone
        EngiWormholePandaria = toy(87215), -- Engineering, can't select zone
        EngiWormholeArgus = toy(151652), -- Engineering, can't select zone
        EngiWormholeZandalar = toy(168808), -- Engineering, can't select zone
        EngiWormholeKulTiras = toy(168807), -- Engineering, can't select zone
        EngiWormholeShadowlands = toy(172924), -- Engineering, can select which zone to go to
        EngiWormholeDragonIsles = toy(198156), -- Engineering, can select which zone to go to
        EngiWormholeKhazAlgar = toy(221966), -- Engineering, can select which zone to go to
        EngiWormholeQuelThalas = toy(248485), -- Engineering, can select which zone to go to
        EngiToshelysStation = toy(30544), -- Gnomish Engineering, Blade's Edge Mountains, northern Outland
        EngiGadgetzan = toy(18986), -- Gnomish Engineering, Tanaris, north-east of Uldum
        EngiArea52 = toy(30542), -- Goblin Engineering, Netherstorm, northern Outland
        EngiEverlook = toy(18984), -- Goblin Engineering, Winterspring, north of Mount Hyjal, probably kinda useless for this ;)
    };
    local mage = {
        Dazaralor = classTeleport(281404),
        Stormshield = classTeleport(176248),
        ValeofEternalBlossoms1 = classTeleport(132621),
        ValeofEternalBlossoms2 = classTeleport(132627),
        Warspear = classTeleport(176242),
        LegionOrderHall = classTeleport(193759), -- Hall of the Guardian, useful for all legion locations
        Boralus = classTeleport(281403),
        DalaranBrokenIsles = classTeleport(224869),
        DalaranNorthrend = classTeleport(53140),
        Darnassus = classTeleport(3565),
        Exodar = classTeleport(32271),
        Ironforge = classTeleport(3562),
        Orgrimmar = classTeleport(3567),
        Shattrath1 = classTeleport(33690),
        Shattrath2 = classTeleport(35715),
        SilvermoonTbc = classTeleport(32272),
        Stonard = classTeleport(49358),
        Stormwind = classTeleport(3561),
        Theramore = classTeleport(49359),
        ThunderBluff = classTeleport(3566),
        TolBarad1 = classTeleport(88342),
        TolBarad2 = classTeleport(88344),
        Undercity = classTeleport(3563),
        DalaranCrater = classTeleport(120145),
        Oribos = classTeleport(344587),
        Valdrakken = classTeleport(395277),
        Dornogal = classTeleport(446540),
        SilvermoonMidnight = classTeleport(1259190),
    };
    local others = {
        DruidDreamwalk = classTeleport(193753),
        CastleNathria = dungeonPortal(373190), -- requires clearing on mythic in SL S4
    };
    local locations = {
        SilvermoonMidnight = {
            hearthstones.SilvermoonMidnight,
            mage.SilvermoonMidnight,
            toys.SilvermoonMidnightArcantina,
            toys.EngiWormholeQuelThalas,
            dungeon.MurderRow,
        },
        Dornogal = {
            hearthstones.Dornogal,
            mage.Dornogal,
        },
        Valdrakken = {
            hearthstones.Valdrakken,
            mage.Valdrakken,
        },
        currentHub = {
            hearthstones.SilvermoonMidnight,
            mage.SilvermoonMidnight,
            toys.SilvermoonMidnightArcantina,
            dungeon.MurderRow,
        },
    };
    for _, location in pairs(locations) do locations[location] = location; end

    --- @type table<string, table<MPT_TeleportImpl|MPT_HearthstoneTeleportImpl>>
    Data.Portals.alternates = {
        TempleoftheJadeSerpent = {},
        StormstoutBrewery = {},
        GateoftheSettingSun = {},
        ShadoPanMonastery = {},
        SiegeofNiuzaoTemple = {},
        MogushanPalace = {},
        Scholomance = {},
        ScarletHalls = {},
        ScarletMonastery = {},
        Skyreach = {
            locations.currentHub,
            dungeon.Auchindoun,
            dungeon.ShadowmoonBurialGrounds,
            toys.EngiWormholeDraenor,
        },
        BloodmaulSlagMines = {},
        Auchindoun = {},
        ShadowmoonBurialGrounds = {},
        GrimrailDepot = {},
        UpperBlackrockSpire = {},
        TheEverbloom = {
            dungeon.GrimrailDepot,
            dungeon.IronDocks,
            locations.currentHub,
            toys.EngiWormholeDraenor,
        },
        IronDocks = {
            locations.currentHub,
            dungeon.GrimrailDepot,
            dungeon.TheEverbloom,
            toys.EngiWormholeDraenor,
        },
        EyeofAzshara = {},
        DarkheartThicket = {
            dungeon.BlackRookHold,
            others.DruidDreamwalk,
            locations.currentHub,
            dungeon.NeltharionsLair,
            dungeon.CourtofStars,
            toys.DalaranHearthstone,
            mage.LegionOrderHall,
        },
        BlackRookHold = {
            dungeon.DarkheartThicket,
            others.DruidDreamwalk,
            locations.currentHub,
            dungeon.NeltharionsLair,
            dungeon.CourtofStars,
            mage.LegionOrderHall,
            toys.DalaranHearthstone,
        },
        HallsofValor = {},
        NeltharionsLair = {},
        VaultoftheWardens = {},
        MawofSouls = {},
        TheArcway = {},
        CourtofStars = {},
        ReturntoKarazhan = {},
        CathedralofEternalNight = {},
        SeatoftheTriumvirate = {
            locations.currentHub,
            toys.EngiWormholeArgus,
            toys.DalaranHearthstone,
        },
        AtalDazar = {
            dungeon.KingsRest,
            mage.Dazaralor,
            dungeon.TheMOTHERLODE,
            locations.currentHub,
            toys.EngiWormholeZandalar,
            dungeon.TheUnderrot,
        },
        Freehold = {},
        TolDagor = {},
        TheMOTHERLODE = {
            mage.Dazaralor,
            dungeon.AtalDazar,
            locations.currentHub,
            toys.EngiWormholeZandalar,
            dungeon.TheUnderrot,
        },
        WaycrestManor = {
            dungeon.Freehold,
            locations.currentHub,
            toys.EngiWormholeKulTiras,
            mage.Boralus,
            dungeon.OperationMechagon,
        },
        KingsRest = {
            dungeon.AtalDazar,
            mage.Dazaralor,
            dungeon.TheMOTHERLODE,
            locations.currentHub,
            toys.EngiWormholeZandalar,
            dungeon.TheUnderrot,
        },
        TempleofSethraliss = {
            locations.currentHub,
            dungeon.TheUnderrot,
            toys.EngiWormholeZandalar,
            mage.Dazaralor,
            dungeon.AtalDazar,
            dungeon.TheMOTHERLODE,
        },
        TheUnderrot = {
            locations.currentHub,
            toys.EngiWormholeZandalar,
            mage.Dazaralor,
            dungeon.AtalDazar,
            dungeon.KingsRest,
            dungeon.TempleofSethraliss,
        },
        ShrineoftheStorm = {},
        SiegeofBoralus = {
            mage.Boralus,
            dungeon.Freehold,
            toys.EngiWormholeKulTiras,
            locations.currentHub,
        },
        OperationMechagon = {
            locations.currentHub,
        },
        MistsofTirnaScithe = {
            dungeon.DeOtherSide,
            locations.currentHub,
            toys.EngiWormholeShadowlands,
            mage.Oribos,
        },
        TheNecroticWake = {
            dungeon.SpiresofAscension,
            locations.currentHub,
            toys.EngiWormholeShadowlands,
            mage.Oribos,
        },
        DeOtherSide = {
            dungeon.MistsofTirnaScithe,
            locations.currentHub,
            toys.EngiWormholeShadowlands,
            mage.Oribos,
        },
        HallsofAtonement = {
            dungeon.SanguineDepths,
            others.CastleNathria,
            locations.currentHub,
            toys.EngiWormholeShadowlands,
        },
        Plaguefall = {},
        SanguineDepths = {
            others.CastleNathria,
            locations.currentHub,
            dungeon.HallsofAtonement,
            toys.EngiWormholeShadowlands,
        },
        SpiresofAscension = {
            dungeon.TheNecroticWake,
            locations.currentHub,
            toys.EngiWormholeShadowlands,
            mage.Oribos,
        },
        TheaterofPain = {
            dungeon.Plaguefall,
            locations.currentHub,
        },
        Tazavesh = {
            dungeon.EcoDomeAldani,
            hearthstones.Tazavesh,
            locations.currentHub,
            mage.Oribos,
            toys.EngiWormholeShadowlands,
        },
        RubyLifePools = {
            locations.Valdrakken,
            toys.EngiWormholeDragonIsles,
            locations.currentHub,
            dungeon.Neltharus, -- not so great options frankly
            dungeon.AlgetharAcademy,
        },
        TheNokhudOffensive = {
            toys.EngiWormholeDragonIsles,
            locations.Valdrakken,
            locations.currentHub,
            dungeon.RubyLifePools, -- not great
            dungeon.Neltharus,
        },
        TheAzureVault = {
            dungeon.BrackenhideHollow,
            toys.EngiWormholeDragonIsles,
            locations.currentHub,
        },
        AlgetharAcademy = {
            dungeon.HallsofInfusion,
            dungeon.DawnoftheInfinite,
            locations.Valdrakken,
            dungeon.RubyLifePools,
            locations.currentHub,
        },
        UldamanLegacyofTyr = {
            locations.currentHub,
            locations.Valdrakken, -- tbh, there isn't really any 'good' alternative for this one
            dungeon.GrimBatol,
        },
        Neltharus = {
            dungeon.RubyLifePools,
            dungeon.TheNokhudOffensive,
            toys.EngiWormholeDragonIsles,
            locations.Valdrakken,
            locations.currentHub,
        },
        BrackenhideHollow = {
            dungeon.TheAzureVault,
            toys.EngiWormholeDragonIsles,
            locations.currentHub,
        },
        HallsofInfusion = {
            dungeon.DawnoftheInfinite,
            dungeon.AlgetharAcademy,
            toys.EngiWormholeDragonIsles,
            locations.Valdrakken,
            locations.currentHub,
        },
        TheVortexPinnacle = {
            locations.currentHub,
            dungeon.HallsofOrigination,
        },
        ThroneoftheTides = {
            locations.currentHub, -- tbh, there isn't really any 'good' alternative for this one
        },
        DawnoftheInfinite = {
            dungeon.HallsofInfusion,
            dungeon.AlgetharAcademy,
            toys.EngiWormholeDragonIsles,
            locations.Valdrakken,
            dungeon.RubyLifePools,
            locations.currentHub,
        },
        PrioryoftheSacredFlame = {
            dungeon.TheDawnbreaker,
            toys.EngiWormholeKhazAlgar,
            locations.Dornogal,
        },
        TheRookery = {
            locations.Dornogal,
            dungeon.CinderbrewMeadery,
            toys.EngiWormholeKhazAlgar,
        },
        TheStonevault = {
            dungeon.DarkflameCleft,
            dungeon.OperationFloodgate,
            locations.Dornogal,
            toys.EngiWormholeKhazAlgar,
        },
        CityofThreads = {
            dungeon.AraKaraCityofEchoes,
            locations.Dornogal,
            toys.EngiWormholeKhazAlgar,
        },
        AraKaraCityofEchoes = {
            dungeon.CityofThreads,
            locations.Dornogal,
            toys.EngiWormholeKhazAlgar,
        },
        DarkflameCleft = {
            dungeon.TheStonevault,
            dungeon.OperationFloodgate,
            locations.Dornogal,
            toys.EngiWormholeKhazAlgar,
        },
        TheDawnbreaker = {
            dungeon.PrioryoftheSacredFlame,
            toys.EngiWormholeKhazAlgar,
            locations.Dornogal,
        },
        CinderbrewMeadery = {
            locations.Dornogal,
            dungeon.TheRookery,
            toys.EngiWormholeKhazAlgar,
        },
        GrimBatol = {
            dungeon.UldamanLegacyofTyr, -- not great still :/
            locations.currentHub,
        },
        OperationFloodgate = {
            dungeon.TheStonevault,
            dungeon.DarkflameCleft,
            locations.Dornogal,
            toys.EngiWormholeKhazAlgar,
        },
        TheStonecore = {
            locations.currentHub,
            mage.Orgrimmar, -- pretty bad
            mage.Stormwind, -- pretty bad
        },
        EcoDomeAldani = {
            dungeon.Tazavesh,
            hearthstones.Tazavesh,
            locations.currentHub,
        },
        PitofSaron = {
            mage.DalaranNorthrend,
            toys.DalaranNorthrend,
            locations.currentHub,
            toys.EngiWormholeNorthrend,
        },
        WindrunnerSpire = {
            locations.currentHub,
            locations.SilvermoonMidnight,
            dungeon.MaisaraCaverns,
            dungeon.DenofNalorakk,
        },
        MagistersTerrace = {
            locations.currentHub,
            locations.SilvermoonMidnight,
        },
        NexusPointXenas = {
            locations.currentHub,
            locations.SilvermoonMidnight,
            dungeon.VoidscarArena,
        },
        MaisaraCaverns = {
            locations.currentHub,
            locations.SilvermoonMidnight,
            dungeon.WindrunnerSpire,
            dungeon.DenofNalorakk,
        },
        TheBlindingVale = {
            locations.currentHub,
            locations.SilvermoonMidnight,
        },
        VoidscarArena = {
            dungeon.NexusPointXenas,
            locations.currentHub,
            locations.SilvermoonMidnight,
        },
        DenofNalorakk = {
            dungeon.MaisaraCaverns,
            dungeon.WindrunnerSpire,
            locations.currentHub,
            locations.SilvermoonMidnight,
        },
        MurderRow = {
            locations.currentHub,
            locations.SilvermoonMidnight,
        },
        AltarofFangs = {
            dungeon.MaisaraCaverns,
            locations.currentHub,
            locations.SilvermoonMidnight,
            dungeon.DenofNalorakk,
        },
        HallsofOrigination = {
            locations.currentHub,
            dungeon.TheVortexPinnacle,
        },
        ThraegarsStand = {
            locations.currentHub,
            locations.SilvermoonMidnight,
        },
    };

    for _, alternates in pairs(Data.Portals.alternates) do
        for i, alternate in ipairs(alternates) do
            if locations[alternate] or not alternate.available then
                table.remove(alternates, i);
                for j, subAlternate in ipairs(alternate) do
                    if not tIndexOf(alternates, subAlternate) then
                        table.insert(alternates, i + j - 1, subAlternate);
                    end
                end
            end
        end
    end
end
