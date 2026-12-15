ACT_MEGA_LUIGI_TRANSFORM = allocate_mario_action(ACT_FLAG_STATIONARY)
ACT_MEGA_LUIGI_TRANSFORM_MID_AIR = allocate_mario_action(ACT_FLAG_AIR | ACT_GROUP_AIRBORNE)
ACT_MEGA_JUMP = allocate_mario_action(ACT_FLAG_MOVING | ACT_FLAG_ATTACKING | ACT_FLAG_AIR | ACT_FLAG_CONTROL_JUMP_HEIGHT | ACT_GROUP_AIRBORNE)
local LUIGI_GROWTH_ANIM = CHAR_ANIM_MAX + 1003

local LUIGI_GROWTH = audio_sample_load("JLUI_SHROOMGROW.ogg")

function act_mega_luigi_transform(m)

    local e = gExtraStates[m.playerIndex]

    if m.actionState == 0 then
        --audio_sample_play(LUNKY_GROWING_SOUND, gMarioStates[0].pos, 1)
        m.actionState = 1
        set_mario_animation(m, LUIGI_GROWTH_ANIM)
        m.marioObj.header.gfx.animInfo.animAccel = 32768 * 2
    end

    if m.actionTimer == 60 then
        set_mario_action(m, ACT_IDLE, 0)
        e.luigiMega = 1
    end

    if m.actionTimer == 3 then
        audio_sample_play(LUIGI_GROWTH, m.pos, 1)
    end

    if m.actionTimer == 0 then
        spawn_triangle_break_particles(7, 139, 0.2, 1)
    elseif m.actionTimer == 12 then
        spawn_triangle_break_particles(7, 139, 0.2, 0)
    elseif m.actionTimer == 25 then
        spawn_triangle_break_particles(7, 139, 0.2, 2)
    elseif m.actionTimer == 37 then
        spawn_triangle_break_particles(7, 139, 0.2, 3)
    end

    m.actionTimer = m.actionTimer + 1
    return 0
end

hook_mario_action(ACT_MEGA_LUIGI_TRANSFORM, act_mega_luigi_transform)

function act_mega_luigi_transform_mid_air(m)

    animation = set_mario_animation(m, CHAR_ANIM_GENERAL_FALL)

    common_air_action_step(m, ACT_MEGA_LUIGI_TRANSFORM, animation, AIR_STEP_CHECK_LEDGE_GRAB)

    m.peakHeight = m.pos.y
    return false
end

hook_mario_action(ACT_MEGA_LUIGI_TRANSFORM_MID_AIR, act_mega_luigi_transform_mid_air)

function act_mega_jump(m)
    if (m == nil) then return 0 end

    if (m.input & INPUT_Z_PRESSED) ~= 0 then
        return set_mario_action(m, ACT_GROUND_POUND, 0)
    end

    play_mario_sound(m, SOUND_ACTION_TERRAIN_JUMP, 0)
    common_air_action_step(m, ACT_JUMP_LAND, CHAR_ANIM_MAX + 1004, AIR_STEP_CHECK_LEDGE_GRAB | AIR_STEP_CHECK_HANG)
    return false
end

hook_mario_action(ACT_MEGA_JUMP, act_mega_jump)