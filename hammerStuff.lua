local CHAR_ANIM_HAMMER_CHARGE =    CHAR_ANIM_MAX + 1000 -- Animation index for when the player is charging the hammer, add this to the animation table in CS.
local CHAR_ANIM_HAMMER_SLAM =      CHAR_ANIM_MAX + 1001 -- Animation index for when the player is slamming the hammer onto the ground, add this to the animation table in CS.
local CHAR_ANIM_HAMMER_BLUNDER =   CHAR_ANIM_MAX + 1002 -- Animation index for when the player holds the hammer for too long.
local SLAM_FRAME = 30 -- The exact frame of the "CHAR_ANIM_HAMMER_SLAM" animation where the hammer slams onto the ground
local E_MODEL_JAMMER = smlua_model_util_get_id('jers_hammer_geo')

ACT_HAMMER_CHARGE = allocate_mario_action(ACT_GROUP_STATIONARY | ACT_FLAG_MOVING| ACT_FLAG_THROWING)

function act_hammer_charge(m)
    local oEffect = obj_get_first_with_behavior_id(id_bhvJammer)

    local effectExists = false

    while oEffect do
        
        if oEffect.globalPlayerIndex == network_global_index_from_local(0) then
            effectExists = true
            break
        end

        -- Leave last.
        oEffect = obj_get_next_with_same_behavior_id(oEffect)
    end

    if not effectExists then
        spawn_non_sync_object(id_bhvJammer, E_MODEL_JAMMER, m.pos.x, m.pos.y, m.pos.z, function(oEffect)
            oEffect.globalPlayerIndex = network_global_index_from_local(0)
            oEffect.oAction = 0
        end)
    end
    
    set_mario_animation(m, CHAR_ANIM_HAMMER_CHARGE)
    m.actionTimer = m.actionTimer + 1
    m.vel.x, m.vel.z = 0, 0
    if m.intendedMag > 0 then
        m.faceAngle.y = approach_s16_symmetric(m.faceAngle.y, m.intendedYaw, 2500) -- Turns the player based on the angle of the stick.
    end
    if (m.controller.buttonDown & B_BUTTON) == 0 then
        return set_mario_action(m, ACT_HAMMER_SLAM, math.min(math.floor(m.actionTimer / 4), SLAM_FRAME + 1)) -- Makes the given arg smaller to set animation frame to.
    end
    local stepCase = perform_ground_step(m)
    if stepCase == GROUND_STEP_LEFT_GROUND then set_mario_action(m, ACT_FREEFALL, 0) end
end
hook_mario_action(ACT_HAMMER_CHARGE, act_hammer_charge)

ACT_HAMMER_SLAM = allocate_mario_action(ACT_FLAG_ATTACKING | ACT_FLAG_STATIONARY | ACT_FLAG_THROWING)
function act_hammer_slam(m)
    if not m then return 0 end
    if (m.input & INPUT_UNKNOWN_10) ~= 0 then return drop_and_set_mario_action(m, ACT_SHOCKWAVE_BOUNCE, 0) end
    if (m.input & INPUT_OFF_FLOOR) ~= 0 then return drop_and_set_mario_action(m, ACT_FREEFALL, 0) end

    if m.actionArg >= SLAM_FRAME + 1 then
        set_mario_animation(m, CHAR_ANIM_HAMMER_BLUNDER)
    else
        set_mario_animation(m, m.actionArg >= SLAM_FRAME + 1 and CHAR_ANIM_HAMMER_BLUNDER or CHAR_ANIM_HAMMER_SLAM)
        local frame = m.marioObj.header.gfx.animInfo.animFrame
        if m.actionTimer == 0 then
            m.marioObj.header.gfx.animInfo.animFrame = m.actionArg -- Sets the frame based on the given arg.
            m.actionTimer = 1
            m.particleFlags = m.particleFlags | PARTICLE_HORIZONTAL_STAR
            play_mario_heavy_landing_sound(m, SOUND_ACTION_TERRAIN_HEAVY_LANDING);
        end

        if frame == SLAM_FRAME then
            m.particleFlags = m.particleFlags | PARTICLE_HORIZONTAL_STAR
            play_mario_heavy_landing_sound(m, SOUND_ACTION_TERRAIN_HEAVY_LANDING);
        end

        m.flags = m.flags | MARIO_PUNCHING -- This should be enough, maybe?
    end

    m.vel.x, m.vel.z = 0, 0
    stationary_ground_step(m)
    if is_anim_at_end(m) ~= 0 then
        set_mario_action(m, ACT_IDLE, 0)
    end
end
hook_mario_action(ACT_HAMMER_SLAM, act_hammer_slam)