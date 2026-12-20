ACT_MEGA_LUIGI_TRANSFORM = allocate_mario_action(ACT_FLAG_STATIONARY)
ACT_MEGA_LUIGI_TRANSFORM_MID_AIR = allocate_mario_action(ACT_FLAG_AIR | ACT_GROUP_AIRBORNE)
ACT_MEGA_JUMP = allocate_mario_action(ACT_FLAG_MOVING | ACT_FLAG_ATTACKING | ACT_FLAG_AIR | ACT_FLAG_CONTROL_JUMP_HEIGHT | ACT_GROUP_AIRBORNE)
ACT_MEGA_WALK = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_ALLOW_FIRST_PERSON | ACT_FLAG_MOVING | ACT_FLAG_CUSTOM_ACTION)
ACT_MINI_LUIGI_TRANSFORM = allocate_mario_action(ACT_FLAG_STATIONARY)
ACT_MINI_LUIGI_TRANSFORM_MID_AIR = allocate_mario_action(ACT_FLAG_AIR | ACT_GROUP_AIRBORNE)
local LUIGI_GROWTH_ANIM = CHAR_ANIM_MAX + 1003

local LUIGI_GROWTH = audio_sample_load("JLUI_SHROOMGROW.ogg")
local LUIGI_SHRINK = audio_sample_load("JLUI_SHROOMSHRINK.ogg")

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

    play_mario_sound(m, SOUND_OBJ_WATER_BOMB_BOUNCING, 0)
    common_air_action_step(m, ACT_JUMP_LAND, CHAR_ANIM_MAX + 1004, AIR_STEP_CHECK_LEDGE_GRAB | AIR_STEP_CHECK_HANG)

    --[[if m.forwardVel >= 25 then
        m.forwardVel = 25
    end]]

    return false
end

hook_mario_action(ACT_MEGA_JUMP, act_mega_jump)


local function s16(x)
    x = (math.floor(x) & 0xFFFF)
    if x >= 32768 then return x - 65536 end
    return x
end

local function mega_tilt_body_walking(m, startYaw)
    local startYaw = m.faceAngle.y
    local val0C = m.marioBodyState;
    local animID = m.marioObj.header.gfx.animInfo.animID;

    if (animID == get_character_anim(m, CHAR_ANIM_MAX + 1005) or animID == get_character_anim(m, CHAR_ANIM_MAX + 1005)) then
        local dYaw = m.faceAngle.y - startYaw;
        --! (Speed Crash) These casts can cause a crash if (dYaw * forwardVel / 12) or
        --! (forwardVel * 170) exceed or equal 2^31.
        local val02 = -1*s16(dYaw * m.forwardVel / 12.0);
        local val00 = s16(m.forwardVel * 170.0);

        if (val02 > 0x1555) then
            val02 = 0x1555;
        end
        if (val02 < -0x1555) then
            val02 = -0x1555;
        end

        if (val00 > 0x1555) then
            val00 = 0x1555;
        end
        if (val00 < 0) then
            val00 = 0;
        end

        val0C.torsoAngle.z = approach_s32(val0C.torsoAngle.z, val02, 0x400, 0x400);
        val0C.torsoAngle.x = approach_s32(val0C.torsoAngle.x, val00, 0x400, 0x400);
    else 
        val0C.torsoAngle.z = 0;
        val0C.torsoAngle.x = 0;
    end
end

hook_event(HOOK_ON_SET_MARIO_ACTION, mega_tilt_body_walking)

local isInMegaWalk = {}
for i = 0, (MAX_PLAYERS - 1) do
    isInMegaWalk[i] = false
end

function act_mega_walk(m)    
    isInMegaWalk[m.playerIndex] = true
    local startPos = m.pos
    local startYaw = m.faceAngle.y

    mario_drop_held_object(m)

    if (should_begin_sliding(m) ~= 0) then
        return set_mario_action(m, ACT_BEGIN_SLIDING, 0)
    end

    if (m.input & INPUT_FIRST_PERSON ~= 0) then
        return begin_braking_action(m)
    end

    if (m.input & INPUT_A_PRESSED ~= 0) then
        return set_jump_from_landing(m)
    end

    if (check_ground_dive_or_punch(m) ~= 0) then
        return 1
    end

    if (m.input & INPUT_ZERO_MOVEMENT ~= 0) then
        return begin_braking_action(m);
    end
    
    if (analog_stick_held_back(m) ~= 0 and m.forwardVel >= 16.0) then
        return set_mario_action(m, ACT_TURNING_AROUND, 0);
    end

    m.actionState = 0

    vec3f_copy(startPos, m.pos)
    update_walking_speed(m)

    local stepResult = perform_ground_step(m)
    if (stepResult == GROUND_STEP_LEFT_GROUND) then
        set_mario_action(m, ACT_FREEFALL, 0)
        set_character_animation(m, CHAR_ANIM_GENERAL_FALL)
    elseif (stepResult == GROUND_STEP_NONE) then
        set_character_anim_with_accel(m, CHAR_ANIM_MAX + 1005, 32768 * 8)
        if (m.actionTimer % 9) == 0 then
            play_sound(SOUND_OBJ_POUNDING1, m.marioObj.header.gfx.cameraToObject)
        end
        if ((m.intendedMag - m.forwardVel) > 16.0) then
            set_mario_particle_flags(m, PARTICLE_DUST, 0);
        end
    elseif (stepResult == GROUND_STEP_HIT_WALL) then
        push_or_sidle_wall(m, startPos)
        m.actionTimer = 0
    end

    --[[if m.forwardVel >= 25 then
        m.forwardVel = 25
    end]]

    check_ledge_climb_down(m)
    mega_tilt_body_walking(m, startYaw)
    m.marioBodyState.allowPartRotation = 1
    m.actionTimer = m.actionTimer + 1
    return 0
end

hook_mario_action(ACT_MEGA_WALK, { every_frame = act_mega_walk, gravity = nil } )


local function reset_rotation(m, nextAct, actionArg)
    if isInMegaWalk[m.playerIndex] then
        m.marioBodyState.allowPartRotation = 0
        isInMegaWalk[m.playerIndex] = false
    end
end

hook_event(HOOK_BEFORE_SET_MARIO_ACTION, reset_rotation)

local function reset_pitch(m)
    if m.action == ACT_MEGA_WALK then
        m.marioObj.oMarioWalkingPitch = 0
    end
end

hook_event(HOOK_ON_SET_MARIO_ACTION, reset_pitch)

local function fix_interactions(m, obj, interactType)
    if (m.action == ACT_MEGA_WALK) then
        if (interactType == INTERACT_WARP_DOOR) then
            m.action = ACT_WALKING
            local interaction = interact_warp_door(m, INTERACT_WARP_DOOR, obj)
            if (interaction == 0 and m.action ~= ACT_READING_AUTOMATIC_DIALOG) then
                m.action = ACT_MEGA_WALK
            end
        end
        if (interactType == INTERACT_DOOR) then
            m.action = ACT_WALKING
            local interaction = interact_door(m, INTERACT_DOOR, obj)
            if (interaction == 0 and m.action ~= ACT_READING_AUTOMATIC_DIALOG) then
                m.action = ACT_MEGA_WALK
            end
        end
        if (interactType == INTERACT_KOOPA_SHELL) then
            m.action = ACT_WALKING
            local interaction = interact_koopa_shell(m, INTERACT_KOOPA_SHELL, obj)
            if (interaction == 0) then
                m.action = ACT_MEGA_WALK
            end
        end
    end
end

hook_event(HOOK_ALLOW_INTERACT, fix_interactions)

hook_mario_action(ACT_MEGA_WALK, act_mega_walk)

ACT_MEGA_GROUND_POUND = allocate_mario_action(ACT_FLAG_AIR | ACT_FLAG_ATTACKING)

function act_mega_ground_pound(m)

	local yOffset

    angleVariable = -0x2000

	if (m.actionState == 0) then
		if (m.actionTimer < 3) then
			yOffset = 20 - 3 * m.actionTimer
			if (m.pos.y + yOffset + 160.0 < m.ceilHeight) then
				m.pos.y = m.pos.y + yOffset
				m.peakHeight = m.pos.y
				vec3f_copy(m.marioObj.header.gfx.pos, m.pos)
			end
		end

		m.vel.y = -80.0;
		mario_set_forward_vel(m, 0.0)

		if (m.actionArg == 0) then
            set_character_animation(m, CHAR_ANIM_GROUND_POUND)
            m.marioBodyState.eyeState = MARIO_EYES_LOOK_DOWN
			m.marioObj.header.gfx.animInfo.animAccel = 32768 * 0.2
            m.marioObj.header.gfx.angle.x = math.lerp(m.marioObj.header.gfx.angle.x, angleVariable, 0.2)
		else
			set_character_animation(m, CHAR_ANIM_GROUND_POUND)
            m.marioBodyState.eyeState = MARIO_EYES_LOOK_DOWN
			m.marioObj.header.gfx.animInfo.animAccel = 32768 * 0.2
		end
		if (m.actionTimer == 0) then
			play_sound(SOUND_ACTION_TWIRL, m.marioObj.header.gfx.cameraToObject)
		end

		m.actionTimer = m.actionTimer + 1
		if (m.actionTimer >= 10) then
			m.actionState = 1
		end
	else
		set_character_animation(m, CHAR_ANIM_GROUND_POUND)
        m.marioBodyState.eyeState = MARIO_EYES_LOOK_DOWN
		local stepResult = perform_air_step(m, 0)
		if (stepResult == AIR_STEP_LANDED) then
			if (should_get_stuck_in_ground(m) ~= 0) then
				queue_rumble_data_mario(m, 5, 80)
			else
                play_sound(SOUND_GENERAL_WALL_EXPLOSION, m.marioObj.header.gfx.cameraToObject) 
                if (check_fall_damage(m, ACT_HARD_BACKWARD_GROUND_KB) ~= 1) then
                    set_mario_particle_flags(m, (PARTICLE_MIST_CIRCLE), 0)
                    set_mario_action(m, ACT_GROUND_POUND_LAND, 0)
                    if m.vel.y == -75 then
                        m.vel.y = 0
                    end
                end
                queue_rumble_data_mario(m, 0, 60)
            end
            if (m.playerIndex == 0) then set_camera_shake_from_hit(SHAKE_ENV_BOWSER_JUMP) end
        elseif (stepResult == AIR_STEP_HIT_WALL) then
            if (gLevelValues.fixCollisionBugs and gLevelValues.fixCollisionBugsGroundPoundBonks) then
                -- do nothing
            else
                mario_set_forward_vel(m, -16.0)
                if (m.vel.y > 0.0) then
                    m.vel.y = 0.0
                end

                set_mario_particle_flags(m, PARTICLE_VERTICAL_STAR, 0)
                set_mario_action(m, ACT_BACKWARD_AIR_KB, 0)
            end
        end
    end

    return false
end

hook_mario_action(ACT_MEGA_GROUND_POUND, act_mega_ground_pound, INT_GROUND_POUND)



-- The two actions for the mini Mushroom, since the mini shroom will use the default moveset with lower gravity and instant-kill.

function act_mini_luigi_transform(m)

    local e = gExtraStates[m.playerIndex]

    if m.actionState == 0 then
        set_mario_animation(m, CHAR_ANIM_FIRST_PERSON)
        m.actionState = 1
    end

    if m.actionTimer == 37 then
        set_mario_action(m, ACT_IDLE, 0)
        e.luigiMini = 1
    end

    if m.actionTimer == 3 then
        audio_sample_play(LUIGI_SHRINK, m.pos, 1)
    end

    if m.actionTimer == 37 then
        m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
    end

    m.actionTimer = m.actionTimer + 1
    return 0
end

hook_mario_action(ACT_MINI_LUIGI_TRANSFORM, act_mini_luigi_transform)

function act_mini_luigi_transform_mid_air(m)

    animation = set_mario_animation(m, CHAR_ANIM_GENERAL_FALL)

    common_air_action_step(m, ACT_MINI_LUIGI_TRANSFORM, animation, AIR_STEP_CHECK_LEDGE_GRAB)

    m.peakHeight = m.pos.y
    return false
end

hook_mario_action(ACT_MINI_LUIGI_TRANSFORM_MID_AIR, act_mini_luigi_transform_mid_air)