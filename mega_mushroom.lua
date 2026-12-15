ACT_MEGA_LUIGI_TRANSFORM = allocate_mario_action(ACT_FLAG_STATIONARY)

function act_mega_luigi_transform(m)

    local e = gExtraStates[m.playerIndex]

    if m.actionState == 0 then
        e.luigiMega = 1
        --audio_sample_play(LUNKY_GROWING_SOUND, gMarioStates[0].pos, 1)
        spawn_triangle_break_particles(7, 139, 0.2, 1) 
        m.actionState = 1
        smlua_anim_util_set_animation(m.marioObj, "megamushroomgrowth_anim")
        m.marioObj.header.gfx.animInfo.animAccel = 32768 * 2
    end

    if m.actionTimer == 60 then
        set_mario_action(m, ACT_IDLE, 0)
    end

    m.actionTimer = m.actionTimer + 1
    return 0
end

hook_mario_action(ACT_MEGA_LUIGI_TRANSFORM, act_mega_luigi_transform)