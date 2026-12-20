-- name: [CS] \\#0055ff\\Jer's Universe 1: \\#ff5555\\Mario \\#ffff22\\63.5
-- description: I seem to have misplaced one of my marios.\n\n\\#ff7777\\This Pack requires Character Select\nto use as a Library!

local TEXT_MOD_NAME = "[CS] Super Mario 63.5"

-- Stops mod from loading if Character Select isn't on
if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

-- Models --
local E_MODEL_J_MARIO = smlua_model_util_get_id("jers_mario_geo")
local E_MODEL_J_LUIGI = smlua_model_util_get_id("jers_luigi_geo")
local E_MODEL_J_OLD_LUIGI = smlua_model_util_get_id("jers_luigi_old_geo")
local E_MODEL_J_FAKE_LUIGI = smlua_model_util_get_id("jers_fake_luigi_geo")
local E_MODEL_GREEN_STAR = smlua_model_util_get_id("green_star_geo")
local E_MODEL_FLUDD_BOX = smlua_model_util_get_id("fludd_box_geo")
local E_MODEL_PURPLE_COIN = smlua_model_util_get_id("jers_63_poin_geo")
local E_MODEL_GREEN_COIN = smlua_model_util_get_id("jers_63_goin_geo")

-- Textures --
local TEX_J_MARIO = get_texture_info("jmar_mario_icon")
local TEX_J_LUIGI = get_texture_info("jmar_luigi_icon")
local TEX_J_OLD_LUIGI = get_texture_info("jmar_old_luigi_icon")
local TEX_J_FAKE_LUIGI = get_texture_info("jmar_fake_luigi_icon")
local TEX_GREEN_STAR = get_texture_info("jlui_green_star")
local TEX_FLUDD_1UP = get_texture_info("jmar_flud_1up")
local TEX_OIN = get_texture_info("oin_icon")

local TEX_J_MARIO_GRAFFITTI =     get_texture_info("char_select_graffiti_mario")
local TEX_J_LUIGI_GRAFFITTI =     get_texture_info("char_select_graffiti_luigi")
local TEX_J_FAKE_LUIGI_GRAFFITTI =    get_texture_info("jmar_luigi_grafitti")

local JLUI_POIN = audio_sample_load("JL_POIN.ogg")
local JLUI_SUPERSHROOM_MUSIC     = audio_stream_load("JLUI_SUPER_MUSHROOM_MUSIC.ogg")
audio_stream_set_loop_points(JLUI_SUPERSHROOM_MUSIC, 76046, 444099)
audio_stream_set_looping(JLUI_SUPERSHROOM_MUSIC, true)
--local JLUI_MINISHROOM_MUSIC     = audio_stream_load("JLUI_MINI_MUSHROOM_MUSIC.ogg")
--audio_stream_set_loop_points(JLUI_MINISHROOM_MUSIC, 46002, 416781)
--audio_stream_set_looping(JLUI_MINISHROOM_MUSIC, true)

local JLUI_MINISHROOM_MUSIC  =  smlua_audio_utils_allocate_sequence()
smlua_audio_utils_replace_sequence(JLUI_MINISHROOM_MUSIC, 0x2a, 100, "smol_guy")

local VOICETABLE_J_MARIO_SM63 = {
    [CHAR_SOUND_YAH_WAH_HOO] = {"JM_YAH.ogg", "JM_WAH.ogg", "JM_HOO2.ogg"},
    [CHAR_SOUND_HOOHOO] = "JM_HOOHOO.ogg",
    [CHAR_SOUND_YAHOO] = "JM_YAHOO.ogg",
    [CHAR_SOUND_UH] = "JM_UH.ogg",
    [CHAR_SOUND_HRMM] = "JM_HRMM.ogg",
    [CHAR_SOUND_WAH2] = "JM_WAH2.ogg",
    [CHAR_SOUND_WHOA] = "JM_WHOA.ogg",
    [CHAR_SOUND_EEUH] = "JM_EEUH.ogg",
    [CHAR_SOUND_ATTACKED] = "JM_DOH.ogg",
    [CHAR_SOUND_OOOF] = "JM_OOOF.ogg",
    [CHAR_SOUND_OOOF2] = "JM_OOOF.ogg",
    [CHAR_SOUND_HERE_WE_GO] = "JM_HERE_WE_GO.ogg",
    [CHAR_SOUND_YAWNING] = "JM_YAWNING.ogg",
    [CHAR_SOUND_SNORING1] = "JM_SNORING1.ogg",
    [CHAR_SOUND_SNORING2] = "JM_SNORING2.ogg",
    [CHAR_SOUND_WAAAOOOW] = "JM_WAAAOOOW.ogg",
    [CHAR_SOUND_HAHA] = "JM_HAHA.ogg",
    [CHAR_SOUND_HAHA_2] = "JM_HAHA.ogg",
    [CHAR_SOUND_UH2] = "JM_UH2.ogg",
    [CHAR_SOUND_UH2_2] = nil,
    [CHAR_SOUND_ON_FIRE] = "JM_ON_FIRE.ogg",
    [CHAR_SOUND_DYING] = "JM_OHHH.ogg",
    [CHAR_SOUND_PANTING_COLD] = "JM_PANTING.ogg",
    [CHAR_SOUND_PANTING] = "JM_PANTING.ogg",
    [CHAR_SOUND_COUGHING1] = "JM_COUGHING.ogg",
    [CHAR_SOUND_COUGHING2] = "JM_COUGHING.ogg",
    [CHAR_SOUND_COUGHING3] = "JM_COUGHING.ogg",
    [CHAR_SOUND_PUNCH_YAH] = "JM_YAH2.ogg",
    [CHAR_SOUND_PUNCH_HOO] = "JM_HOO.ogg",
    [CHAR_SOUND_MAMA_MIA] = "JM_MAMA_MIA.ogg",
    [CHAR_SOUND_GROUND_POUND_WAH] = nil,
    [CHAR_SOUND_DROWNING] = "JM_MAMA_MIA.ogg", --"JM_DROWNING.ogg",
    [CHAR_SOUND_PUNCH_WAH] = "JM_WAH.ogg",
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = "JM_YIPPEE.ogg", --{"JM_YAHOO.ogg", "JM_WAHA.ogg", "JM_YIPPEE.ogg"},
    [CHAR_SOUND_DOH] = "JM_DOH.ogg",
    [CHAR_SOUND_GAME_OVER] = "JM_GAME_OVER.ogg",
    [CHAR_SOUND_HELLO] = "JM_HELLO.ogg",
    [CHAR_SOUND_PRESS_START_TO_PLAY] = "JM_PRESS_START_TO_PLAY.ogg",
    [CHAR_SOUND_TWIRL_BOUNCE] = "JM_TWIRL_BOUNCE.ogg",
    [CHAR_SOUND_SNORING3] = "JM_SNORING3.ogg",
    [CHAR_SOUND_SO_LONGA_BOWSER] = "JM_SO_LONGA_BOWSER.ogg",
    [CHAR_SOUND_IMA_TIRED] = "JM_IMA_TIRED.ogg",
    [CHAR_SOUND_LETS_A_GO] = "JM_LETS_A_GO.ogg",
    [CHAR_SOUND_OKEY_DOKEY] = "JM_OKEY_DOKEY.ogg",
    --CHAR_SOUND_MAX
    --[CHAR_SOUND_YEEHAW] = "JM_YEEHAW.ogg"
}

local VOICETABLE_J_LUIGI_SM63 = {
    [CHAR_SOUND_YAH_WAH_HOO] = {"JLUI_JUMP1.ogg", "JLUI_JUMP2.ogg", "JLUI_JUMP3.ogg"},
    [CHAR_SOUND_HOOHOO] = "JLUI_DOUBLE_JUMP.ogg",
    [CHAR_SOUND_YAHOO] = "JLUI_LONG_JUMP.ogg",
    [CHAR_SOUND_UH] = nil,
    [CHAR_SOUND_HRMM] = "JLUI_HUH.ogg",
    [CHAR_SOUND_WAH2] = "JLUI_TRIPLEJUMP.ogg",
    [CHAR_SOUND_WHOA] = "JLUI_BONK.ogg",
    [CHAR_SOUND_EEUH] = "JLUI_HUH.ogg",
    [CHAR_SOUND_ATTACKED] = "JLUI_HURT.ogg",
    [CHAR_SOUND_OOOF] = "JLUI_BONK.ogg",
    [CHAR_SOUND_OOOF2] = "JLUI_BONK.ogg",
    [CHAR_SOUND_HERE_WE_GO] = "JLUI_VICTORY.ogg",
    [CHAR_SOUND_YAWNING] = "JLUI_DIED.ogg",
    [CHAR_SOUND_SNORING1] = "JM_SNORING1.ogg",
    [CHAR_SOUND_SNORING2] = "JM_SNORING2.ogg",
    [CHAR_SOUND_WAAAOOOW] = "JLUI_FALLING.ogg",
    [CHAR_SOUND_HAHA] = "JLUI_HAHA.ogg",
    [CHAR_SOUND_HAHA_2] = "JLUI_HAHA.ogg",
    [CHAR_SOUND_UH2] = nil,
    [CHAR_SOUND_UH2_2] = nil,
    [CHAR_SOUND_ON_FIRE] = "JLUI_BURNING.ogg",
    [CHAR_SOUND_DYING] = "JLUI_DIED.ogg",
    [CHAR_SOUND_PANTING_COLD] = "JLUI_PANT.ogg",
    [CHAR_SOUND_PANTING] = "JLUI_PANT.ogg",
    [CHAR_SOUND_COUGHING1] = "JM_COUGHING.ogg",
    [CHAR_SOUND_COUGHING2] = "JM_COUGHING.ogg",
    [CHAR_SOUND_COUGHING3] = "JM_COUGHING.ogg",
    [CHAR_SOUND_PUNCH_YAH] = "JLUI_JUMP1.ogg",
    [CHAR_SOUND_PUNCH_HOO] = "JLUI_LONG_JUMP.ogg",
    [CHAR_SOUND_MAMA_MIA] = {"JLUI_MAMAMIA1.ogg", "JLUI_MAMAMIA2.ogg"},
    [CHAR_SOUND_GROUND_POUND_WAH] = nil,
    [CHAR_SOUND_DROWNING] = "JM_MAMA_MIA.ogg", --"JM_DROWNING.ogg",
    [CHAR_SOUND_PUNCH_WAH] = "JLUI_DOUBLE_JUMP.ogg",
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = "JLUI_TRIPLEJUMP.ogg", --{"JM_YAHOO.ogg", "JM_WAHA.ogg", "JM_YIPPEE.ogg"},
    [CHAR_SOUND_DOH] = "JLUI_BONK.ogg",
    [CHAR_SOUND_GAME_OVER] = "JM_GAME_OVER.ogg",
    [CHAR_SOUND_HELLO] = "JM_HELLO.ogg",
    [CHAR_SOUND_PRESS_START_TO_PLAY] = "JM_PRESS_START_TO_PLAY.ogg",
    [CHAR_SOUND_TWIRL_BOUNCE] = "JLUI_TRIPLEJUMP.ogg",
    [CHAR_SOUND_SNORING3] = nil,
    [CHAR_SOUND_SO_LONGA_BOWSER] = "JLUI_BYEBYE.ogg",
    [CHAR_SOUND_IMA_TIRED] = nil,
    [CHAR_SOUND_LETS_A_GO] = "JLUI_OKIE_DOKIE.ogg",
    [CHAR_SOUND_OKEY_DOKEY] = "JLUI_OKIE_DOKIE.ogg",
    --CHAR_SOUND_MAX
    --[CHAR_SOUND_YEEHAW] = "JM_YEEHAW.ogg"
}

local VOICETABLE_J_FALSE_LUIGI_SM63 = {
    [CHAR_SOUND_YAH_WAH_HOO] = {"JFL_YAH.ogg", "JFL_WAH.ogg"},
    [CHAR_SOUND_HOOHOO] = "JFL_HOOHOO.ogg",
    [CHAR_SOUND_YAHOO] = "JFL_YAHOO.ogg",
    [CHAR_SOUND_UH] = "JFL_UH.ogg",
    [CHAR_SOUND_HRMM] = "JFL_HRMM.ogg",
    [CHAR_SOUND_WAH2] = "JFL_WAH2.ogg",
    [CHAR_SOUND_WHOA] = "JFL_WHOA.ogg",
    [CHAR_SOUND_EEUH] = "JFL_EEUH.ogg",
    [CHAR_SOUND_ATTACKED] = "JFL_DOH.ogg",
    [CHAR_SOUND_OOOF] = "JFL_OOOF.ogg",
    [CHAR_SOUND_OOOF2] = "JFL_OOOF.ogg",
    [CHAR_SOUND_HERE_WE_GO] = "JFL_HERE_WE_GO.ogg",
    [CHAR_SOUND_YAWNING] = "JFL_YAWNING.ogg",
    [CHAR_SOUND_SNORING1] = "JFL_SNORING1.ogg",
    [CHAR_SOUND_SNORING2] = "JFL_SNORING2.ogg",
    [CHAR_SOUND_WAAAOOOW] = "JFL_WAAAOOOW.ogg",
    [CHAR_SOUND_HAHA] = "JFL_HAHA.ogg",
    [CHAR_SOUND_HAHA_2] = "JFL_HAHA.ogg",
    [CHAR_SOUND_UH2] = "JFL_UH2.ogg",
    [CHAR_SOUND_UH2_2] = nil,
    [CHAR_SOUND_ON_FIRE] = "JFL_ON_FIRE.ogg",
    [CHAR_SOUND_DYING] = "JFL_OHHH.ogg",
    [CHAR_SOUND_PANTING_COLD] = "JFL_PANTING.ogg",
    [CHAR_SOUND_PANTING] = "JFL_PANTING.ogg",
    [CHAR_SOUND_COUGHING1] = "JFL_COUGHING.ogg",
    [CHAR_SOUND_COUGHING2] = "JFL_COUGHING.ogg",
    [CHAR_SOUND_COUGHING3] = "JFL_COUGHING.ogg",
    [CHAR_SOUND_PUNCH_YAH] = "JFL_YAH2.ogg",
    [CHAR_SOUND_PUNCH_HOO] = "JFL_HOO.ogg",
    [CHAR_SOUND_MAMA_MIA] = {"JFL_MAMA_MIA.ogg", "JFL_MAMA_MIA2.ogg"},
    [CHAR_SOUND_GROUND_POUND_WAH] = nil,
    [CHAR_SOUND_DROWNING] = "JFL_MAMA_MIA.ogg", --"JL_DROWNING.ogg",
    [CHAR_SOUND_PUNCH_WAH] = "JFL_WAH.ogg",
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = "JFL_YIPPEE.ogg", --{"JL_YAHOO.ogg", "JL_WAHA.ogg", "JL_YIPPEE.ogg"},
    [CHAR_SOUND_DOH] = "JFL_DOH.ogg",
    [CHAR_SOUND_GAME_OVER] = "JFL_GAME_OVER.ogg",
    [CHAR_SOUND_HELLO] = "JFL_HELLO.ogg",
    [CHAR_SOUND_PRESS_START_TO_PLAY] = "JFL_PRESS_START_TO_PLAY.ogg",
    [CHAR_SOUND_TWIRL_BOUNCE] = "JFL_TWIRL_BOUNCE.ogg",
    [CHAR_SOUND_SNORING3] = "JFL_SNORING3.ogg",
    [CHAR_SOUND_SO_LONGA_BOWSER] = "JFL_SO_LONGA_BOWSER.ogg",
    [CHAR_SOUND_IMA_TIRED] = "JFL_IMA_TIRED.ogg",
    [CHAR_SOUND_LETS_A_GO] = "JFL_LETS_A_GO.ogg",
    [CHAR_SOUND_OKEY_DOKEY] = "JFL_OKEY_DOKEY.ogg",
    --CHAR_SOUND_MAX
    --[CHAR_SOUND_YEEHAW] = "JL_YEEHAW.ogg"
}

local PALETTES_MARIO = {
    {
        name = "Default",
        [PANTS]  = "001e7f",
        [SHIRT]  = "f5140a",
        [GLOVES] = "ffc4c5",
        [SHOES]  = "842c07",
        [HAIR]   = "571714",
        [SKIN]   = "ff966a",
        [CAP]    = "f5140a",
        [EMBLEM] = "ff0000",
    },
    {
        name = "Classic",
        [PANTS]  = "0000ff",
        [SHIRT]  = "ff0000",
        [GLOVES] = "ffffff",
        [SHOES]  = "721c0e",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "ff0000",
        [EMBLEM] = "ff0000",
    },
    {
        name = "Skyward Highway",
        [PANTS]  = "194ba3",
        [SHIRT]  = "ff3033",
        [GLOVES] = "dddddd",
        [SHOES]  = "512800",
        [HAIR]   = "580900",
        [SKIN]   = "ffaf8c",
        [CAP]    = "ff3033",
        [EMBLEM] = "ff3033",
    },
    {
        name = "Fortunate Feline",
        [PANTS]  = "0099ff",
        [SHIRT]  = "ff0024",
        [GLOVES] = "ffffff",
        [SHOES]  = "e1b858",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "ff0024",
        [EMBLEM] = "ff0024",
    },
    {
        name = "Clay Court Comeback",
        [PANTS]  = "002886",
        [SHIRT]  = "FF0000",
        [GLOVES] = "ffffff",
        [SHOES]  = "472708",
        [HAIR]   = "472708",
        [SKIN]   = "FFEF9C",
        [CAP]    = "FF0000",
        [EMBLEM] = "FF0000",
    },
    {
        name = "Blue Brawler",
        [PANTS]  = "d32210",
        [SHIRT]  = "4231b6",
        [GLOVES] = "ffffff",
        [SHOES]  = "472708",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "4231b6",
        [EMBLEM] = "4231b6",
    },
    {
        name = "Aged Beige",
        [PANTS]  = "4b1d00",
        [SHIRT]  = "bdb66c",
        [GLOVES] = "ffffff",
        [SHOES]  = "18275d",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "4b1d00",
        [EMBLEM] = "4b1d00",
    },
    {
        name = "Clumsy In Nature",
        [PANTS]  = "ffffff",
        [SHIRT]  = "ff0000",
        [GLOVES] = "ffa674",
        [SHOES]  = "333333",
        [HAIR]   = "730600",
        [SKIN]   = "ffa674",
        [CAP]    = "ffffff",
        [EMBLEM] = "ff0000",
    },
    {
        name = "Neighbourly Painter",
        [PANTS]  = "00ff00",
        [SHIRT]  = "000000",
        [GLOVES] = "ffff00",
        [SHOES]  = "ff0000",
        [HAIR]   = "000000",
        [SKIN]   = "ffff00",
        [CAP]    = "000000",
        [EMBLEM] = "000000",
    },
}

local PALETTES_LUIGI =  {
    {
        [PANTS]  = "1A2055",
        [SHIRT]  = "108C00",
        [GLOVES] = "e1ffe1",
        [SHOES]  = "4B1D09",
        [HAIR]   = "571714",
        [SKIN]   = "ff966a",
        [CAP]    = "108C00",
        [EMBLEM] = "108C00",
    },
    {
        name = "Classic",
        [PANTS]  = "0000ff",
        [SHIRT]  = "008C00",
        [GLOVES] = "ffffff",
        [SHOES]  = "501607",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "008C00",
        [EMBLEM] = "008C00",
    },
    {
        name = "Frenchie",
        [PANTS]  = "371785",
        [SHIRT]  = "008519",
        [GLOVES] = "ffffff",
        [SHOES]  = "721C0E",
        [HAIR]   = "721C0E",
        [SKIN]   = "FEC179",
        [CAP]    = "008519",
        [EMBLEM] = "008519",
    },
}

local PALETTES_FAKE_LUIGI =  {
    {
        name = "Default",
        [PANTS]  = "132166",
        [SHIRT]  = "008c1b",
        [GLOVES] = "e1ffe1",
        [SHOES]  = "842c07",
        [HAIR]   = "571714",
        [SKIN]   = "ff966a",
        [CAP]    = "008c1b",
        [EMBLEM] = "008c1b",
    },
    {
        name = "Classic",
        [PANTS]  = "0000ff",
        [SHIRT]  = "008C00",
        [GLOVES] = "ffffff",
        [SHOES]  = "501607",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "008C00",
        [EMBLEM] = "008C00",
    },
    {
        name = "Frenchie",
        [PANTS]  = "371785",
        [SHIRT]  = "008519",
        [GLOVES] = "ffffff",
        [SHOES]  = "721C0E",
        [HAIR]   = "721C0E",
        [SKIN]   = "FEC179",
        [CAP]    = "008519",
        [EMBLEM] = "008519",
    },
}

local PALETTES_OLD_LUIGI =  {
    {
        name = "Default",
        [PANTS]  = "1A2055",
        [SHIRT]  = "108C00",
        [GLOVES] = "e1ffe1",
        [SHOES]  = "4B1D09",
        [HAIR]   = "571714",
        [SKIN]   = "ff966a",
        [CAP]    = "108C00",
        [EMBLEM] = "ffffff",
    },
    {
        name = "Classic",
        [PANTS]  = "0000ff",
        [SHIRT]  = "008C00",
        [GLOVES] = "ffffff",
        [SHOES]  = "501607",
        [HAIR]   = "730600",
        [SKIN]   = "fec179",
        [CAP]    = "008C00",
        [EMBLEM] = "ffffff",
    },
    {
        name = "Frenchie",
        [PANTS]  = "371785",
        [SHIRT]  = "008519",
        [GLOVES] = "ffffff",
        [SHOES]  = "721C0E",
        [HAIR]   = "721C0E",
        [SKIN]   = "FEC179",
        [CAP]    = "008519",
        [EMBLEM] = "ffffff",
    },
}

local CAP_MARIO = {
    normal = E_MODEL_MARIOS_CAP,
    wing = E_MODEL_MARIOS_WING_CAP,
    metal = E_MODEL_MARIOS_METAL_CAP,
    metalWing = E_MODEL_MARIOS_WINGED_METAL_CAP
}

local CAP_LUIGI = {
    normal = smlua_model_util_get_id("jlui_minishroom_geo"),
    wing = smlua_model_util_get_id("jlui_redstar_geo"),
    metal = smlua_model_util_get_id("jlui_supershroom_geo"),
    metalWing = smlua_model_util_get_id("jlui_redstar_geo"),
}

local ANIMS_J_MARIO = {
    [_G.charSelect.CS_ANIM_MENU]            = "mario_anim_cs_menu",
    [CHAR_ANIM_RUNNING]                     = "JMAR_RUN",
    [CHAR_ANIM_SINGLE_JUMP]                 = "JMAR_SINGLE_JUMP",
    [CHAR_ANIM_GROUND_POUND_LANDING]        = "JMAR_GP_LANDING",
    [CHAR_ANIM_TRIPLE_JUMP_GROUND_POUND]    = "JMAR_START_GP",
    [CHAR_ANIM_START_GROUND_POUND]          = "JMAR_START_GP",
    [CHAR_ANIM_GROUND_POUND]                = "JMAR_GP",
    [CHAR_ANIM_MAX + 1001]               = function(m, frame) m.marioObj.header.gfx.pos.y = m.pos.y + 50 return "test1" end,
    [CHAR_ANIM_MAX + 1000]                 = function(m, frame) m.marioObj.header.gfx.pos.y = m.pos.y + 50 return "test2" end,
    [CHAR_ANIM_MAX + 1002]              = function(m, frame) m.marioObj.header.gfx.pos.y = m.pos.y + 50 return "test2" end,
}
local ANIMS_J_LUIGI = {
    [_G.charSelect.CS_ANIM_MENU]            = "mario_anim_cs_menu",
    [CHAR_ANIM_PUT_CAP_ON]                  = function(m, frame) m.marioObj.header.gfx.animInfo.animAccel = 32768 * 2 return "megamushroomgrowth_anim" end,
    [CHAR_ANIM_RUNNING]                     = "JLUI_RUN",
    [CHAR_ANIM_SINGLE_JUMP]                 = function(m, frame) if m.vel.y >= -15 then return "JLUI_SINGLE_JUMP" else m.marioObj.header.gfx.animInfo.animAccel = 32768 * 5 return "JLUI_FLUTTER" end end,
    [CHAR_ANIM_DOUBLE_JUMP_FALL]            = function(m, frame) m.marioObj.header.gfx.animInfo.animAccel = 32768 * 5 return "JLUI_FLUTTER" end,
    [CHAR_ANIM_TRIPLE_JUMP]                 = function(m, frame) 
                                                if m.vel.y >= 30 then 
                                                    m.marioObj.header.gfx.animInfo.animAccel = 32768 * 15 
                                                    m.marioObj.header.gfx.angle.x = -0x1000 
                                                    m.marioObj.header.gfx.pos.x = m.pos.x + 10
                                                    return "JLUI_FLUTTER_2" 
                                                else 
                                                    m.marioObj.header.gfx.animInfo.animAccel = 32768 * 0.01 
                                                    m.marioObj.header.gfx.angle.x = -0x1000 
                                                    m.marioObj.header.gfx.pos.x = m.pos.x + 10 
                                                    m.marioObj.header.gfx.pos.y = m.pos.y + 10 
                                                    if m.vel.y == 29 then
                                                        set_anim_to_frame(m, 13)
                                                    end
                                                    smlua_anim_util_set_animation(m.marioObj, "JLUI_SINGLE_JUMP")
                                                end 
                                              end,
    [CHAR_ANIM_GENERAL_FALL]                = function(m, frame) m.marioObj.header.gfx.animInfo.animAccel = 32768 * 5 return "JLUI_FLUTTER" end,
    [CHAR_ANIM_BACKFLIP]                    = function(m, frame) if m.actionTimer >= 28 then m.marioObj.header.gfx.animInfo.animAccel = 32768 * 5 return "JLUI_FLUTTER" end end,
    [CHAR_ANIM_GROUND_POUND_LANDING]        = "JMAR_GP_LANDING",
    [CHAR_ANIM_TRIPLE_JUMP_GROUND_POUND]    = "JMAR_START_GP",
    [CHAR_ANIM_START_GROUND_POUND]          = "JMAR_START_GP",
    [CHAR_ANIM_GROUND_POUND]                = "JMAR_GP",
    [CHAR_ANIM_DIVE] = "JMAR_START_GP",
    [CHAR_ANIM_MAX + 1001]               = function(m, frame) m.marioObj.header.gfx.pos.y = m.pos.y + 50 return "test1" end,
    [CHAR_ANIM_MAX + 1000]                 = function(m, frame) m.marioObj.header.gfx.pos.y = m.pos.y + 50 return "test2" end,
    [CHAR_ANIM_MAX + 1002]              = function(m, frame) m.marioObj.header.gfx.pos.y = m.pos.y + 50 return "test2" end,
    [CHAR_ANIM_MAX + 1003] = "megamushroomgrowth_anim",
    [CHAR_ANIM_MAX + 1004] = "JMAR_SINGLE_JUMP",
    [CHAR_ANIM_MAX + 1005] = "MEGA_RUN"
}
local ANIMS_J_FAKE_LUIGI = {
    [_G.charSelect.CS_ANIM_MENU]            = "luigi_anim_cs_menu",
    [CHAR_ANIM_RUNNING]                     = function(m, frame)
    m.marioBodyState.torsoAngle.x = (m.marioBodyState.torsoAngle.x * -1)
    m.marioBodyState.torsoAngle.z = (m.marioBodyState.torsoAngle.z * -1)
    m.marioBodyState.torsoAngle.y = (m.marioBodyState.torsoAngle.y * -1)
    return"JLUI_RUN"
    end,
    [CHAR_ANIM_SINGLE_JUMP]                 = "JLUI_SINGLE_JUMP",
    [CHAR_ANIM_DOUBLE_JUMP_RISE]            = "JLUI_SINGLE_JUMP",
    [CHAR_ANIM_DOUBLE_JUMP_FALL]            = function(m, frame) m.marioObj.header.gfx.animInfo.animAccel = 32768 * 250 return "JLUI_SINGLE_JUMP" end,
    [CHAR_ANIM_TRIPLE_JUMP]                 = "JLUI_SINGLE_JUMP",
    [CHAR_ANIM_TRIPLE_JUMP_FLY]             = "JLUI_SINGLE_JUMP",
    [CHAR_ANIM_GROUND_POUND_LANDING]        = "JMAR_GP_LANDING",
    [CHAR_ANIM_TRIPLE_JUMP_GROUND_POUND]    = "JMAR_START_GP",
    [CHAR_ANIM_START_GROUND_POUND]          = "JMAR_START_GP",
    [CHAR_ANIM_GROUND_POUND]                = "JMAR_GP",
}
local EYES_J_MARIO = {
    [_G.charSelect.CS_ANIM_MENU]            = MARIO_EYES_LOOK_RIGHT,
    [CHAR_ANIM_IDLE_HEAD_LEFT]              = MARIO_EYES_LOOK_RIGHT,
    [CHAR_ANIM_IDLE_HEAD_RIGHT]             = MARIO_EYES_LOOK_LEFT,
    [CHAR_ANIM_GROUND_POUND_LANDING]        = MARIO_EYES_DEAD,
    [CHAR_ANIM_TRIPLE_JUMP_GROUND_POUND]    = MARIO_EYES_DEAD,
    [CHAR_ANIM_START_GROUND_POUND]          = MARIO_EYES_DEAD,
    [CHAR_ANIM_GROUND_POUND]                = MARIO_EYES_DEAD,
    [CHAR_ANIM_SOFT_BACK_KB]                = MARIO_EYES_DEAD,
    [CHAR_ANIM_SOFT_FRONT_KB]               = MARIO_EYES_DEAD,
    [CHAR_ANIM_BACKWARD_KB]                 = MARIO_EYES_DEAD,
    [CHAR_ANIM_FORWARD_KB]                  = MARIO_EYES_DEAD,
    [CHAR_ANIM_BACKWARDS_WATER_KB]          = MARIO_EYES_DEAD,
    [CHAR_ANIM_WATER_FORWARD_KB]            = MARIO_EYES_DEAD,
    [CHAR_ANIM_BACKWARD_AIR_KB]             = MARIO_EYES_DEAD,
    [CHAR_ANIM_AIR_FORWARD_KB]              = MARIO_EYES_DEAD,
    [CHAR_ANIM_FALL_OVER_BACKWARDS]         = MARIO_EYES_DEAD,
    [CHAR_ANIM_STAR_DANCE]                  = function(m, frame) if frame > 37 then return MARIO_EYES_LOOK_DOWN end end,
    [CHAR_ANIM_WATER_STAR_DANCE]            = function(m, frame) if frame > 68 then return MARIO_EYES_LOOK_DOWN end end,
}
local HANDS_J_MARIO = {
    [CHAR_ANIM_TRIPLE_JUMP_GROUND_POUND]    = function(m, frame) if frame < 7 then return MARIO_HAND_OPEN end end,
    [CHAR_ANIM_START_GROUND_POUND]          = function(m, frame) if frame < 7 then return MARIO_HAND_OPEN end end,
    [CHAR_ANIM_TWIRL]                       = MARIO_HAND_OPEN,
}

local HEALTH_METER_MARIO = {
    label = {
        left = get_texture_info("jmar_hud_health_left"),
        right = get_texture_info("jmar_hud_health_right"),
    },
    pie = {
        [1] = get_texture_info("jj-pie-1"),
        [2] = get_texture_info("jj-pie-2"),
        [3] = get_texture_info("jj-pie-3"),
        [4] = get_texture_info("jj-pie-4"),
        [5] = get_texture_info("jj-pie-5"),
        [6] = get_texture_info("jj-pie-6"),
        [7] = get_texture_info("jj-pie-7"),
        [8] = get_texture_info("jj-pie-8"),
    }
}
local HEALTH_METER_LUIGI = {
    label = {
        left  = get_texture_info("jlui_hud_health_left"),
        right = get_texture_info("jlui_hud_health_right"),
    },
    pie = {
        [1] = get_texture_info("jj-pie-1"),
        [2] = get_texture_info("jj-pie-2"),
        [3] = get_texture_info("jj-pie-3"),
        [4] = get_texture_info("jj-pie-4"),
        [5] = get_texture_info("jj-pie-5"),
        [6] = get_texture_info("jj-pie-6"),
        [7] = get_texture_info("jj-pie-7"),
        [8] = get_texture_info("jj-pie-8"),
    }
}
local HEALTH_METER_LUIGI_OLD = {
    label = {
        left  = get_texture_info("old_jlui_hud_health_left"),
        right = get_texture_info("old_jlui_hud_health_right"),
    },
    pie = {
        [1] = get_texture_info("jj-pie-1"),
        [2] = get_texture_info("jj-pie-2"),
        [3] = get_texture_info("jj-pie-3"),
        [4] = get_texture_info("jj-pie-4"),
        [5] = get_texture_info("jj-pie-5"),
        [6] = get_texture_info("jj-pie-6"),
        [7] = get_texture_info("jj-pie-7"),
        [8] = get_texture_info("jj-pie-8"),
    }
}

--local CAP_J_MARIO = {
--    normal = smlua_model_util_get_id("cap_normal_geo"),
--    wing = smlua_model_util_get_id("cap_wing_geo"),
--    metal = smlua_model_util_get_id("cap_metal_geo"),
--    metalWing = smlua_model_util_get_id("cap_metal_wing_geo")
--}

if _G.charSelectExists then
    CT_J_MARIO = _G.charSelect.character_add("Mario", {"Let's the go!!!"}, "JerThePear", {r = 255, g = 000, b = 000}, E_MODEL_J_MARIO, CT_MARIO, TEX_J_MARIO)
    CT_J_FAKE_LUIGI = _G.charSelect.character_add_costume(CT_J_MARIO, "Luigi?", {"Who dis jolly green feller..."}, "JerThePear", {r = 0, g = 255, b = 000}, E_MODEL_J_FAKE_LUIGI, CT_LUIGI, TEX_J_FAKE_LUIGI)
    CT_J_LUIGI = _G.charSelect.character_add("Luigi", {"Okie-ma-dokie!!!"}, "JerThePear", {r = 0, g = 255, b = 000}, E_MODEL_J_LUIGI, CT_LUIGI, TEX_J_LUIGI)
    CT_J_FAKE_LUIGI = _G.charSelect.character_add_costume(CT_J_LUIGI, "Luigi (OLD)", {"Who dis jolly green feller..."}, "JerThePear", {r = 0, g = 255, b = 000}, E_MODEL_J_OLD_LUIGI, CT_LUIGI, TEX_J_OLD_LUIGI)
end

local CSloaded = false
local function on_character_select_load()
    for i = 1, #PALETTES_MARIO do
        _G.charSelect.character_add_palette_preset(E_MODEL_J_MARIO, PALETTES_MARIO[i], PALETTES_MARIO[i].name)
	end
    for i = 1, #PALETTES_LUIGI do
        _G.charSelect.character_add_palette_preset(E_MODEL_J_FAKE_LUIGI, PALETTES_FAKE_LUIGI[i], PALETTES_FAKE_LUIGI[i].name)
	end
    for i = 1, #PALETTES_LUIGI do
        _G.charSelect.character_add_palette_preset(E_MODEL_J_LUIGI, PALETTES_LUIGI[i], PALETTES_LUIGI[i].name)
	end
    for i = 1, #PALETTES_LUIGI do
        _G.charSelect.character_add_palette_preset(E_MODEL_J_OLD_LUIGI, PALETTES_OLD_LUIGI[i], PALETTES_OLD_LUIGI[i].name)
	end
    _G.charSelect.character_add_voice(              E_MODEL_J_MARIO, VOICETABLE_J_MARIO_SM63)
    _G.charSelect.character_add_animations(         E_MODEL_J_MARIO, ANIMS_J_MARIO, EYES_J_MARIO, HANDS_J_MARIO)
    _G.charSelect.character_add_health_meter(       CT_J_MARIO, HEALTH_METER_MARIO)
    _G.charSelect.character_add_celebration_star(   E_MODEL_J_LUIGI, E_MODEL_GREEN_STAR, TEX_GREEN_STAR)
    _G.charSelect.character_add_voice(              E_MODEL_J_LUIGI, VOICETABLE_J_LUIGI_SM63)
    _G.charSelect.character_add_voice(              E_MODEL_J_OLD_LUIGI, VOICETABLE_J_LUIGI_SM63)
    _G.charSelect.character_add_animations(         E_MODEL_J_LUIGI, ANIMS_J_LUIGI, EYES_J_MARIO, HANDS_J_MARIO)
    _G.charSelect.character_add_animations(         E_MODEL_J_OLD_LUIGI, ANIMS_J_LUIGI, EYES_J_MARIO, HANDS_J_MARIO)
    _G.charSelect.character_add_health_meter(       CT_J_LUIGI, HEALTH_METER_LUIGI)
    _G.charSelect.character_add_costume_health_meter(       CT_J_LUIGI, 2, HEALTH_METER_LUIGI_OLD)
    _G.charSelect.character_add_sound_replacement(CT_LUIGI, SOUND_MENU_COLLECT_RED_COIN, JLUI_POIN)

    _G.charSelect.character_add_texture_replacement(CT_J_MARIO, "texture_hud_char_coin", TEX_OIN)
    _G.charSelect.character_add_texture_replacement(CT_J_LUIGI, "texture_hud_char_coin", TEX_OIN)
    _G.charSelect.character_add_voice(              E_MODEL_J_FAKE_LUIGI, VOICETABLE_J_FALSE_LUIGI_SM63)
    _G.charSelect.character_add_animations(         E_MODEL_J_FAKE_LUIGI, ANIMS_J_FAKE_LUIGI, EYES_J_MARIO, HANDS_J_MARIO)
    --_G.charSelect.character_add_celebration_star(   E_MODEL_J_LUIGI, E_MODEL_SHINE_SPRITE, TEX_SHINE_SPRITE)
    charSelect.character_set_category(CT_J_MARIO, "Jer's Universe")
    charSelect.character_set_category(CT_J_LUIGI, "Jer's Universe")
    _G.charSelect.character_add_caps(E_MODEL_J_MARIO, CAP_MARIO)
    _G.charSelect.character_add_caps(E_MODEL_J_LUIGI, CAP_LUIGI)

    CSloaded = true
end

customCoinSound = false
customRedCoinSound = false

local function on_coin_sound(sound, pos)
    if (sound == SOUND_GENERAL_COIN or sound == SOUND_GENERAL_COIN_WATER) and not customCoinSound then
        return NO_SOUND
    end
    customCoinSound = false
end

local function on_red_coin_sound(sound, pos)
    if (sound == SOUND_GENERAL_RED_COIN or sound == SOUND_MENU_COLLECT_RED_COIN) and not customCoinSound then
        return NO_SOUND
    end
    customRedCoinSound = false
end

local function oneUpModel(o)
	local model = obj_get_model_id_extended(o) or E_MODEL_NONE
    if o.oBehParams2ndByte ~= CAMERA_LAKITU_BP_FOLLOW_CAMERA then
        if o.oAction == 0 then
            cur_obj_hide()
        else
            cur_obj_unhide()
        end
    end
	if _G.charSelect.character_get_current_number() == CT_J_MARIO and model ~= E_MODEL_NONE then
		obj_set_model_extended(o, E_MODEL_FLUDD_BOX)
	else
		obj_set_model_extended(o, E_MODEL_1UP)
	end
end

local function oneUpRemoveOneUp(o)
	if _G.charSelect.character_get_current_number() == CT_J_MARIO then
        o.header.gfx.node.flags = o.header.gfx.node.flags & ~GRAPH_RENDER_BILLBOARD
    else
        obj_set_billboard(o)
	end
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhv1Up, E_MODEL_FLUDD_BOX)
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhv1upWalking, E_MODEL_FLUDD_BOX)
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhv1upSliding, E_MODEL_FLUDD_BOX)
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhv1upRunningAway, E_MODEL_FLUDD_BOX)
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhv1upJumpOnApproach, E_MODEL_FLUDD_BOX)
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhvHidden1up, E_MODEL_FLUDD_BOX)
    _G.charSelect.character_add_model_replacement(CT_J_MARIO, id_bhvHidden1upInPoleSpawner, E_MODEL_FLUDD_BOX)
end

---@param m MarioState
local function interact(m, o, int)
    if int == INTERACT_COIN then
        local freqScale = 1.045
        local l = gLakituState
        customCoinSound = true

        play_sound_with_freq_scale((l.pos.y > find_water_level(l.pos.x, l.pos.z) - 10) and SOUND_GENERAL_COIN or SOUND_GENERAL_COIN_WATER, gGlobalSoundSource, freqScale)
    end
end


local function graffiti_mario()
	local graffiti_table = {
	TEX_J_MARIO_GRAFFITTI,
	TEX_J_FAKE_LUIGI_GRAFFITTI,
	}
	local costume = charSelect.character_get_current_costume()
	charSelect.character_add_graffiti(CT_J_MARIO, graffiti_table[costume])
end
charSelect.hook_render_in_menu(graffiti_mario)

charSelect.character_add_graffiti(CT_J_LUIGI, TEX_J_LUIGI_GRAFFITTI)

local function on_character_sound(m, sound)
    if not CSloaded then return end
    if _G.charSelect.character_get_voice(m) == VOICETABLE_J_MARIO_SM63 then return _G.charSelect.voice.sound(m, sound) end
    --if _G.charSelect.character_get_voice(m) == VOICETABLE_J_LUIGI_SM63 then return _G.charSelect.voice.sound(m, sound) end
end

local function on_character_snore(m)
    if not CSloaded then return end
    if _G.charSelect.character_get_voice(m) == VOICETABLE_J_MARIO_SM63 then return _G.charSelect.voice.snore(m) end
    --if _G.charSelect.character_get_voice(m) == VOICETABLE_J_LUIGI_SM63 then return _G.charSelect.voice.snore(m) end
end

hook_behavior(id_bhv1Up, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhv1Up, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")
hook_behavior(id_bhv1upWalking, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhv1upWalking, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")
hook_behavior(id_bhv1upSliding, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhv1upSliding, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")
hook_behavior(id_bhv1upRunningAway, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhv1upRunningAway, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")
hook_behavior(id_bhv1upJumpOnApproach, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhv1upJumpOnApproach, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")
hook_behavior(id_bhvHidden1up, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhvHidden1up, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")
hook_behavior(id_bhvHidden1upInPoleSpawner, OBJ_LIST_LEVEL, false, nil, oneUpModel, "id_bhvFluddBox")
hook_behavior(id_bhvHidden1upInPoleSpawner, OBJ_LIST_LEVEL, false, nil, oneUpRemoveOneUp, "id_bhvFluddBox")

_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvRedCoin, E_MODEL_PURPLE_COIN)
_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvBlueCoinJumping, E_MODEL_GREEN_COIN)
_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvBlueCoinSliding, E_MODEL_GREEN_COIN)
_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvBlueCoinNumber, E_MODEL_GREEN_COIN)
_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvHiddenBlueCoin, E_MODEL_GREEN_COIN)
_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvHiddenBlueCoin, E_MODEL_GREEN_COIN)
_G.charSelect.character_add_model_replacement(CT_J_LUIGI, id_bhvMrIBlueCoin, E_MODEL_GREEN_COIN)

_G.charSelect.character_add_sequence_replacement(CT_J_LUIGI, SEQ_EVENT_METAL_CAP, JLUI_SUPERSHROOM_MUSIC)
_G.charSelect.character_add_sequence_replacement(CT_J_LUIGI, SEQ_EVENT_POWERUP, JLUI_MINISHROOM_MUSIC)

hook_event(HOOK_ON_MODS_LOADED, on_character_select_load)
hook_event(HOOK_CHARACTER_SOUND, on_character_sound)
hook_event(HOOK_MARIO_UPDATE, on_character_snore)
hook_event(HOOK_ON_INTERACT, interact)
hook_event(HOOK_ON_PLAY_SOUND, on_coin_sound)