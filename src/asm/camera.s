/* FUNC 0x18E18 0x5810 */
/* DATA 0x111390 */
# The camera and the picture
#
# The camera, and with it the whole picture: once a frame the task "camera" moves the camera and
# then draws effects, fighters and stage in their order, with their light. What the camera does is
# its mode, a number from 0 to 40 at 0xE2 of its record; cam_mode_routines has the routine for
# each. The game has names for the modes, for its debug window CAMERA_INFO (D_7A47C), and the
# routines are named after them: cam_game follows the fight, cam_set shows the scene before it,
# cam_s_replay and cam_replay the replays, cam_nage a throw, cam_victory the winner. Most modes
# come in two halves: _init sets up and goes on to the other. PROTO1 and PROTO2 are trials; PROTO2
# is still used for the replay.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sets what the fight camera goes by: its distance is 1.15 plus 1.4 times that of the fighters,
# its height 1.2 and that of the point it looks at 1.05, and both rise when it is farther away
# than 4.5. The numbers can be changed in the debug window CAMERA_INFO.
func    camera_load_defaults
    getw    r5, camera_ptr
    getf    f1, D_111390                    # 0.45
    getf    f2, D_111394                    # 2.2
    getf    f3, D_111398                    # 1.9
    stfs    f1, 0x28C(r5)
    stfs    f2, 0x290(r5)
    stfs    f3, 0x294(r5)
    li      r3, 0
    li      r4, 512
    sth     r4, 0xA(r5)
    sth     r3, 0xC(r5)
    sth     r3, 0xE(r5)
    sth     r4, 0x298(r5)
    getf    f1, cam_ypos_bias_default       # 0.9
    lfs     f2, FLT_TENTH(0)
    getf    f3, cam_dist_bias_default       # 1.15
    getf    f4, cam_dist_ratio_default      # 1.4
    getf    f5, cam_jump_ratio_default      # 1.55
    getf    f6, cam_height_default          # 1.2
    getf    f7, cam_height_rise_default     # 0.24
    getf    f8, cam_aim_height_default      # 1.05
    getf    f9, cam_aim_rise_default        # 0.21
    stfs    f1, 0x74(r5)
    stfs    f2, 0x78(r5)
    stfs    f3, 0x7C(r5)
    stfs    f4, 0x80(r5)
    stfs    f5, 0x54(r5)
    stfs    f6, 0x44(r5)
    stfs    f7, 0x48(r5)
    stfs    f8, 0x4C(r5)
    stfs    f9, 0x50(r5)
    blr

# Task "camera": sets up the spot light and the light on the fighters, puts the camera at 0, 1, -5
# in mode FIX, then makes camera_draw_view its routine for each frame and calls it for the first
# time.
func    camera
    enter
    li      r3, 6
    li      r4, 16
    li      r5, 16
    lfs     f1, FLT_1(0)
    getf    f2, fighter_spot_extent_default  # 10000.0
    getf    f3, fighter_spot_xpos_default    # 248.0
    getf    f4, fighter_spot_ypos_default    # 192.0
    putb    r3, fighter_spot_col_now
    putb    r3, fighter_spot_col
    putb    r4, fighter_spot_xsize
    putb    r5, fighter_spot_ysize
    putf    f1, fighter_spot_start
    putf    f2, fighter_spot_extent
    putf    f3, fighter_spot_xpos
    putf    f4, fighter_spot_ypos
    lfs     f1, FLT_1(0)
    getf    f2, fighter_ambient_default     # 0.6
    putf    f2, fighter_light_ambient
    putf    f1, fighter_ambient_fog
    putf    f1, fighter_light_intensity
    getf    f1, fighter_light_dist_default  # 30.0
    putf    f1, fighter_light_distance
    li32    r3, 0x9A00
    puth    r3, fighter_light_xang
    puth    r3, fighter_light_yang
    getf    f1, swing_light_x_default       # 0.3
    getf    f2, swing_light_y_default       # -0.4
    getf    f3, swing_light_z_default       # -0.5
    lfs     f4, FLT_0(0)
    getf    f5, swing_light_direct_default  # 0.64
    getf    f6, D_1113E0                    # 0.01
    putf    f1, swing_light_x_vec
    putf    f2, swing_light_y_vec
    putf    f3, swing_light_z_vec
    putf    f4, swing_light_ambi
    putf    f5, swing_light_intensity
    putf    f6, D_581814
    putf    f6, D_581818
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_1(0)
    getf    f3, cam_test_aim_z_start        # 2.0
    getf    f6, cam_z_start                 # -5.0
    stfs    f1, 0xC0(r12)
    stfs    f2, 0xC4(r12)
    stfs    f6, 0xC8(r12)
    stfs    f1, 0xCC(r12)
    stfs    f1, 0xD0(r12)
    stfs    f3, 0xD4(r12)
    stfs    f1, 0x10(r12)
    stfs    f1, 0xA0(r12)
    stfs    f1, 0xA4(r12)
    stfs    f2, 0x14(r12)
    stfs    f6, 0x18(r12)
    li      r3, 0
    sth     r3, 0xA(r12)
    sth     r3, 0xC(r12)
    stb     r3, 0xE5(r12)
    getf    f4, D_1113EC                    # 2.4142137
    stfs    f4, 0xA8(r12)
    stfs    f4, 0xAC(r12)
    li      r2, 0
    stb     r2, 0xE2(r12)                   # FIX
    addr    r2, camera_draw_view
    stw     r2, 4(r12)
    bl      camera_draw_view
    return

# Each frame: calls the routine of the camera's mode (a switch on the board puts it into mode
# TEST), makes the view matrix, shaken if need be, and draws the whole picture: covers and wipes,
# the effects, both fighters and the stage. In the scene before a fight between two people the
# screen is split, with a camera for each fighter; with one player it shows only the opponent.
# While sko_state is 4, the stage is seen by the second camera.
func    camera_draw_view
    enter
    lwz     r3, 0(r12)
    btst    r3, 15
    bne     .L_198E4
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_190F8
    lbz     r3, 0xE2(r12)
    getb    r4, board_switches
    btst    r4, 1
    beq     .L_190CC
    cmpwi   r3, 1                           # TEST
    beq     .L_190E0
    stb     r3, 0xE8(r12)
    li      r3, 1
    stb     r3, 0xE2(r12)                   # TEST
    b       .L_190E0
.L_190CC:
    cmpwi   r3, 1                           # TEST
    bne     .L_190E0
    lbz     r5, 0xE8(r12)
    mr      r3, r5
    stb     r5, 0xE2(r12)
.L_190E0:
    calltab_lr r3, cam_mode_routines
.L_190F8:
    getw    r10, main_mode_mask
    andi.   r0, r10, 0xC00                  # TEST_INT, TEST_DSP
    beq     .L_19128
    getb    r10, sub_mode
    cmpwi   r10, 32
    blt     .L_198E4
    cmpwi   r10, 37
    bgt     .L_19128
    cmpwi   r10, 36
    bge     .L_198E4
.L_19128:
    lhz     r3, 0x29A(r12)
    flag_on pmg_flags, 28
    flag_off pmg_flags, 30
    putw    r3, view_angle
    bl      mtx_identity
    lhz     r3, 0xE(r12)
    neg     r3, r3
    bl      mtx_rot_z
    lhz     r3, 0xA(r12)
    neg     r3, r3
    bl      mtx_rot_x
    lhz     r3, 0xC(r12)
    neg     r3, r3
    bl      mtx_rot_y
    lfs     f1, 0x10(r12)
    lfs     f2, 0x14(r12)
    lfs     f3, 0x18(r12)
    fneg    f1, f1
    fneg    f2, f2
    fneg    f3, f3
    bl      mtx_translate
    getf    f12, cam_shake_decay            # -0.5
    getf    f13, cam_shake_least            # 0.00625
    getw    r16, frame_count
    li      r17, 0
    lwz     r3, 0xA0(r12)
    lwz     r4, 0xA4(r12)
    cmpwi   cr2, r3, 0
    cmpwi   cr3, r4, 0
    beq     cr2, .L_19204
    btst    r16, 0
    bne     .L_19204
    lfs     f1, 0xA0(r12)
    fmadds  f29, f20, f1, f29
    fmadds  f30, f21, f1, f30
    fmadds  f31, f22, f1, f31
    fmuls   f1, f1, f12
    fabs    f2, f1
    fcmpu   cr0, f2, f13
    ble     .L_19200
    stfs    f1, 0xA0(r12)
    b       .L_19204
.L_19200:
    stw     r17, 0xA0(r12)
.L_19204:
    beq     cr3, .L_1923C
    btst    r16, 0
    beq     .L_1923C
    lfs     f1, 0xA4(r12)
    fmadds  f29, f23, f1, f29
    fmadds  f30, f24, f1, f30
    fmadds  f31, f25, f1, f31
    fmuls   f1, f1, f12
    fabs    f2, f1
    fcmpu   cr0, f2, f13
    ble     .L_19238
    stfs    f1, 0xA4(r12)
    b       .L_1923C
.L_19238:
    stw     r17, 0xA4(r12)
.L_1923C:
    addi    r3, r12, 236
    bl      mtx_store
    flag_on pmg_flags, 27
    flag_on pmg_flags, 25
    addr    r3, view_mtx
    bl      mtx_store
    pmg_node
    bl      mtx_identity
    bl      cam_empty3
    getb    r3, sko_cover_frames
    cmpwi   r3, 0
    ble     .L_192D0
    addi    r3, r3, -1
    putb    r3, sko_cover_frames
    bl      sko_draw_cover
.L_192D0:
    bl      fade_to_white
    bl      fade_from_white
    bl      picture_fade_step
    bl      camera_draw_wipe
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x3000                  # ADV_INT, ADV_DSP
    beq     .L_19308
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x10                    # FIGHT_INT
    beq     .L_19308
    bl      camera_start_wipe
    bl      fx37_draw_wipe
.L_19308:
    getb    r3, main_mode
    cmpwi   r3, 5                           # SEL_DSP
    bne     .L_1931C
    bl      draw_select
.L_1931C:
    getb    r3, sko_state
    cmpwi   r3, 4
    beq     .L_195A4
    getw    r4, camera_ptr
    lbz     r3, 0xE2(r4)
    cmpwi   r3, 3                           # SET
    bne     .L_19854
    getb    r3, round_no
    cmpwi   r3, 1
    bne     .L_19854
    getb    r3, who_plays
    cmpwi   r3, 3
    beq     .L_19384
    getb    r3, bonus_stg_flag
    cmpwi   r3, 0
    bne     .L_19714
    getb    r3, opening_stage_view
    cmpwi   r3, 0
    bne     .L_19854
    b       .L_19714
.L_19384:
    lfs     f1, FLT_0(0)
    getf    f2, split_1_top                 # 70.0
    getf    f3, split_1_right               # 247.0
    getf    f4, split_1_bottom              # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    pmg_node
    bl      camera_draw_effects
    bl      camera_draw_player_1
    setb    drawing_view_2, 0
    bl      camera_draw_stage
    bl      draw_trails
    lhz     r3, 0x416(r12)
    flag_on pmg_flags, 28
    flag_off pmg_flags, 30
    putw    r3, view_angle
    bl      mtx_identity
    lhz     r3, 0x414(r12)
    neg     r3, r3
    bl      mtx_rot_z
    lhz     r3, 0x410(r12)
    neg     r3, r3
    bl      mtx_rot_x
    lhz     r3, 0x412(r12)
    neg     r3, r3
    bl      mtx_rot_y
    lfs     f1, 0x3F0(r12)
    lfs     f2, 0x3F4(r12)
    lfs     f3, 0x3F8(r12)
    fneg    f1, f1
    fneg    f2, f2
    fneg    f3, f3
    bl      mtx_translate
    addi    r3, r12, 284
    bl      mtx_store
    flag_on pmg_flags, 27
    flag_on pmg_flags, 25
    addr    r3, view_mtx
    bl      mtx_store
    pmg_node
    getf    f1, split_2_left                # 249.0
    lfs     f2, FLT_0(0)
    getf    f3, split_2_right               # 500.0
    getf    f4, split_2_bottom              # 314.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    pmg_node
    bl      camera_draw_effects
    bl      camera_draw_player_2
    setb    drawing_view_2, 1
    bl      camera_draw_stage
    bl      draw_trails
    b       .L_198E4
.L_195A4:
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    getf    f3, D_111410                    # 496.0
    getf    f4, D_111414                    # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    pmg_node
    bl      camera_draw_effects
    bl      camera_draw_player_1
    bl      camera_draw_player_2
    bl      draw_trails
    lhz     r3, 0x416(r12)
    flag_on pmg_flags, 28
    flag_off pmg_flags, 30
    putw    r3, view_angle
    bl      mtx_identity
    lhz     r3, 0x414(r12)
    neg     r3, r3
    bl      mtx_rot_z
    lhz     r3, 0x410(r12)
    neg     r3, r3
    bl      mtx_rot_x
    lhz     r3, 0x412(r12)
    neg     r3, r3
    bl      mtx_rot_y
    lfs     f1, 0x3F0(r12)
    lfs     f2, 0x3F4(r12)
    lfs     f3, 0x3F8(r12)
    fneg    f1, f1
    fneg    f2, f2
    fneg    f3, f3
    bl      mtx_translate
    flag_on pmg_flags, 27
    flag_on pmg_flags, 25
    addr    r3, view_mtx
    bl      mtx_store
    pmg_node
    bl      camera_draw_stage
    b       .L_198E4
.L_19714:
    li      r3, 0x2800
    flag_on pmg_flags, 28
    flag_off pmg_flags, 30
    putw    r3, view_angle
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_197A8
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    getf    f3, D_111418                    # 496.0
    getf    f4, D_11141C                    # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    b       .L_197F8
.L_197A8:
    lfs     f1, FLT_0(0)
    getf    f2, vs_view_top                 # 62.0
    getf    f3, D_111424                    # 496.0
    getf    f4, D_111428                    # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
.L_197F8:
    pmg_node
    bl      camera_draw_effects
    getb    r3, who_plays
    cmpwi   r3, 1
    beq     .L_19844
    bl      camera_draw_player_1
    b       .L_19848
.L_19844:
    bl      camera_draw_player_2
.L_19848:
    bl      camera_draw_stage
    bl      draw_trails
    b       .L_198E4
.L_19854:
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    getf    f3, D_11142C                    # 496.0
    getf    f4, D_111430                    # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    pmg_node
    bl      camera_draw_effects
    bl      camera_draw_player_1
    bl      camera_draw_player_2
    bl      camera_draw_stage
    bl      draw_trails
.L_198E4:
    return

# Draws the first group of the stage's effects, with priority 3, or 1 in the attract mode.
func    camera_draw_effects
    enter
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x3000                  # ADV_INT, ADV_DSP
    beq     .L_19950
    li      r3, 1
    flag_on pmg_flags, 29
    putw    r3, view_priority
.L_19950:
    pmg_node
    getw    r4, effect_ptr
    lwz     r3, 0(r4)
    btst    r3, 0
    beq     .L_1999C
    li      r3, 1
    bl      effects_draw
.L_1999C:
    return

# Draws player 1: with priority 1, or 2 from READY to JUDGE and in the winner's pose, unless the
# fighter is out of the ring or at a wall. The word at 0xEFB is a slip of the original: wall_stop is a
# byte, so the bit tested here is one of sankaku_stat, the field behind it.
func    camera_draw_player_1
    enter
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    li      r3, 1
    flag_on pmg_flags, 29
    putw    r3, view_priority
    lwz     r3, 0(r14)
    btst    r3, 15                          # ring_out
    bne     .L_19A54
    lwz     r3, 0xEFB(r14)
    btst    r3, 1
    bne     .L_19A54
    lwz     r3, 0x70(r14)
    btst    r3, 22                          # stand_wall
    bne     .L_19A54
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_19A54
    getw    r3, sub_mode_mask
    li32    r2, 0x7E6000
    and.    r0, r2, r3                      # READY_INT, READY_DSP, FIGHT_INT, FIGHT_DSP, JUDGE, JUDGE_DSP, VIC_INT, VIC_DSP
    beq     .L_19A54
    li      r3, 2
    flag_on pmg_flags, 29
    putw    r3, view_priority
.L_19A54:
    pmg_node
    bl      draw_fighter_if_shown
    return

# Draws player 2, with priority 1 or 2 like player 1.
func    camera_draw_player_2
    enter
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    li      r3, 1
    flag_on pmg_flags, 29
    putw    r3, view_priority
    lwz     r3, 0(r14)
    btst    r3, 15                          # ring_out
    bne     .L_19B40
    lwz     r3, 0xEFB(r14)
    btst    r3, 1
    bne     .L_19B40
    lwz     r3, 0x70(r14)
    btst    r3, 22                          # stand_wall
    bne     .L_19B40
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_19B40
    getw    r3, sub_mode_mask
    li32    r2, 0x7E6000
    and.    r0, r2, r3                      # READY_INT, READY_DSP, FIGHT_INT, FIGHT_DSP, JUDGE, JUDGE_DSP, VIC_INT, VIC_DSP
    beq     .L_19B40
    li      r3, 2
    flag_on pmg_flags, 29
    putw    r3, view_priority
.L_19B40:
    pmg_node
    bl      draw_fighter_if_shown
    return

# Draws the second and third group of the stage's effects, then the stage itself with the light
# for it, dimmed or flashing if need be. While a fighter is chosen there is no stage, in the
# attract mode only during the replay and the demo, and never while hide_stage hides it.
func    camera_draw_stage
    enter
    lbz     r3, 0xE2(r12)
    cmpwi   r3, 1                           # TEST
    beql    cam_test_marker
    getw    r4, effect_ptr
    lwz     r3, 0(r4)
    btst    r3, 0
    beq     .L_19C10
    li      r3, 4
    bl      effects_draw
    li      r3, 1
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    li      r3, 2
    bl      effects_draw
.L_19C10:
    getb    r3, main_mode
    cmpwi   r3, 4                           # SEL_INT
    beq     .L_19CCC
    cmpwi   r3, 5                           # SEL_DSP
    beq     .L_19CCC
    cmpwi   r3, 7                           # GAME_DSP
    bge     .L_19C54
    getb    r3, adv_sub_mode
    cmpwi   r3, 10
    beq     .L_19C50
    getb    r3, demo_state
    cmpwi   r3, 2                           # adv_demo_main
    bne     .L_19CCC
.L_19C50:
    bl      adv_dim_light
.L_19C54:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_19C68
    bl      light_flash_step
.L_19C68:
    getb    r3, hide_stage
    cmpwi   r3, 0
    bne     .L_19CCC
    li      r3, 1
    flag_on pmg_flags, 29
    putw    r3, view_priority
    getw    r2, pmg_flags
    btst    r2, 31
    beq     .L_19CB0
    bl      pmg_close_node
    b       .L_19CC4
.L_19CB0:
    flag_on pmg_flags, 31
.L_19CC4:
    bl      pmg_open_node
    bl      draw_stage
.L_19CCC:
    lwz     r2, 0(r12)
    rlwinm  r2, r2, 0, ~0x2
    stw     r2, 0(r12)
    return

# In the survival mode: covers the change from one match to the next with a row of models
# (survival_wipe_models), one a frame, 0.3 in front of the camera. Once the row is through, model
# 0x1002 stays. READY_INT puts it back to the beginning.
func    camera_draw_wipe
    enter
    stw     r16, 4(r1)
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_19E2C
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_19E2C
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x40                    # READY_INT
    beq     .L_19D34
    li      r4, 0
    putb    r4, survival_wipe_place
.L_19D34:
    getb    r5, match_no
    cmpwi   r5, 1
    bne     .L_19D58
    li32    r2, 0xFC011000
    and.    r0, r2, r3                      # ROUND_MASK_INT, ROUND_MASK_IN, ROUND_MASK_DSP, ROUND_MASK_OUT, ROUND_INT, ROUND_DSP, REPLAY_INT, NEXT_PROG_SEL
    beq     .L_19E2C
    b       .L_19D68
.L_19D58:
    li32    r2, 0xFF011000
    and.    r0, r2, r3
    beq     .L_19E2C
.L_19D68:
    addr    r5, survival_wipe_models
    getb    r4, survival_wipe_place
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_19D8C
    li      r16, 0x1002
    b       .L_19DA8
.L_19D8C:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_19DA8
    addi    r4, r4, 4
    putb    r4, survival_wipe_place
.L_19DA8:
    bl      mtx_push
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_invert
    lfs     f1, FLT_0(0)
    getf    f3, survival_wipe_distance      # -0.3
    fmr     f2, f1
    bl      mtx_translate
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_19E2C:
    lwz     r16, 4(r1)
    return

# In the demo: starts the change of picture that demo_wipe_cues has for this scene and frame, by
# setting its kind wipe_kind and first step wipe_place for effect 37.
func    camera_start_wipe
    li      r8, 0
.L_19E44:
    addr    r3, demo_wipe_cues
    add     r4, r3, r8
    getb    r5, demo_scene_no
    lbz     r6, 2(r4)
    cmpw    r5, r6
    bne     .L_19EB0
    lhz     r7, 0(r4)
    geth    r9, demo_frame
    cmpw    r7, r9
    bne     .L_19EB0
    lbz     r10, 3(r4)
    extsb   r10, r10
    cmpwi   r10, -1
    beq     .L_19EC8
    cmpwi   r10, 1
    bne     .L_19E98
    li      r10, 3
    b       .L_19E9C
.L_19E98:
    li      r10, 1
.L_19E9C:
    li      r9, 0
    puth    r10, wipe_kind
    puth    r9, wipe_place
.L_19EB0:
    lbz     r10, 3(r4)
    extsb   r10, r10
    cmpwi   r10, -1
    beq     .L_19EC8
    addi    r8, r8, 4
    b       .L_19E44
.L_19EC8:
    blr

# Lets the fighter flicker: light that comes from the camera, dim and bright by turns, two frames
# each. That marks breaking a fall, the motion HAZUSI_A, motions with the mark "replay" and, until
# the attack is over, those with the mark "g_atk". Not in the demo, nor in the winner's pose, nor
# with the debug switch EFFECT OFF.
func    fighter_flash
    enter
    bl      save_regs
    lbz     r6, 8(r14)
    cmpwi   r6, 0
    beq     .L_19F0C
    getw    r3, fighter_flash_frame
    getw    r4, debug_switches
    btst    r4, 26                          # game stopped
    bne     .L_19F0C
    addi    r3, r3, 1
    putw    r3, fighter_flash_frame
.L_19F0C:
    addr    r5, bookkeep
    lwz     r4, 0x28(r5)
    btst    r4, 4                           # EFFECT OFF
    bne     .L_1A110
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x3000                  # ADV_INT, ADV_DSP
    beq     .L_19F40
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x10                    # FIGHT_INT
    bne     .L_1A110
.L_19F40:
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_19F60
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x6000                  # VIC_INT, VIC_DSP
    bne     .L_1A110
.L_19F60:
    lbz     r3, 0x5DC8(r14)
    cmpwi   r3, 1
    beq     .L_19FA0
    lhz     r3, 0x5C(r14)
    li      r4, 338
    cmpw    r3, r4
    beq     .L_19FA0
    lwz     r3, 0x70(r14)
    btst    r3, 29                          # replay
    bne     .L_19FA0
    btst    r3, 16                          # g_atk
    beq     .L_1A110
    lhz     r4, 0x5E(r14)
    lhz     r5, 0x1A2E(r14)
    cmpw    r4, r5
    bge     .L_1A110
.L_19FA0:
    lfs     f13, 0x94(r14)
    lfs     f14, 0x98(r14)
    lfs     f15, 0x9C(r14)
    getw    r16, camera_ptr
    lfs     f1, 0x10(r16)
    lfs     f2, 0x14(r16)
    lfs     f3, 0x18(r16)
    fsubs   f13, f13, f1
    fsubs   f14, f14, f2
    fsubs   f15, f15, f3
    getw    r3, fighter_flash_frame
    getf    f12, fighter_flash_dim          # 0.02
    btst    r3, 1
    beq     .L_19FE8
    lfs     f12, FLT_1(0)
.L_19FE8:
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    beq     .L_1A06C
    getb    r3, fighter_fog_red
    getb    r4, fighter_fog_green
    getb    r5, fighter_fog_blue
    getf    f1, fighter_fog_den
    getf    f2, fighter_fog_atn
    getf    f3, fighter_fog_ofs
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
.L_1A06C:
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_1(0)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    flag_on pmg_flags, 26
    putf    f12, light_direct
    flag_on pmg_flags, 25
    putf    f13, light_dir_x
    putf    f14, light_dir_y
    putf    f15, light_dir_z
    getw    r2, pmg_flags
    btst    r2, 31
    beq     .L_1A0F8
    bl      pmg_close_node
    b       .L_1A10C
.L_1A0F8:
    flag_on pmg_flags, 31
.L_1A10C:
    bl      pmg_open_node
.L_1A110:
    bl      restore_regs
    return

# Sets the light for a fighter: the spot light, the fog, the ambient light and a lamp 30 away,
# which moves round with the camera. The debug window ROB_LIGHT can change the values. On a split
# screen player 2 gets the light of the second camera.
func    fighter_light
    enter
    bl      save_regs
    bl      fighter_spotlight
    getb    r3, fighter_spot_col_now
    getb    r4, fighter_spot_xsize
    getb    r5, fighter_spot_ysize
    getf    f1, fighter_spot_xpos
    getf    f2, fighter_spot_ypos
    getf    f3, fighter_spot_start
    getf    f4, fighter_spot_extent
    flag_on pmg_flags, 24
    putw    r3, spot_color
    putw    r3, spot_fog_color
    putw    r4, spot_xsize
    putw    r5, spot_ysize
    putf    f1, spot_x
    putf    f2, spot_y
    putf    f3, spot_start
    putf    f4, spot_extent
    pmg_node
    getb    r7, main_mode
    cmpwi   r7, 3                           # ADV_DSP
    bne     .L_1A214
    getb    r7, sub_mode
    cmpwi   r7, 10                          # READY_DSP
    beq     .L_1A4A4
.L_1A214:
    getf    f12, fighter_light_ambient
    getf    f13, fighter_ambient_fog
    getf    f14, fighter_light_intensity
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_1(0)
    li      r3, 0x7038
    getw    r4, camera_ptr
    lhz     r5, 0xC(r4)
    getb    r8, who_plays
    cmpwi   r8, 3
    bne     .L_1A284
    lbz     r6, 8(r14)
    cmpwi   r6, 0
    beq     .L_1A284
    getw    r7, camera_ptr
    lbz     r8, 0xE2(r7)
    cmpwi   r8, 3                           # SET
    bne     .L_1A284
    lhz     r5, 0x412(r4)
.L_1A284:
    add     r3, r3, r5
    puth    r3, fighter_light_yang
    bl      mtx_rot_y
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC00                   # SEL_INT, SEL_DSP
    beq     .L_1A2D4
    getw    r4, sub_mode_mask
    andis.  r0, r4, 0x8000
    beq     .L_1A2D4
    li32    r3, 0xC000
    getf    f1, select_light_distance       # 2.0
    puth    r3, fighter_light_xang
    putf    f1, fighter_light_distance
.L_1A2D4:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_1A314
    getw    r4, sub_mode_mask
    andis.  r0, r4, 0x50                    # READY_INT, FIGHT_INT
    beq     .L_1A314
    li32    r3, 0x9A00
    getf    f1, fight_light_distance        # 30.0
    puth    r3, fighter_light_xang
    putf    f1, fighter_light_distance
.L_1A314:
    geth    r3, fighter_light_xang
    bl      mtx_rot_x
    getf    f1, fighter_light_distance
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    fmr     f1, f29
    fmr     f2, f30
    fmr     f3, f31
    bl      mtx_mul_point
    fmr     f29, f1
    fmr     f30, f2
    fmr     f31, f3
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    fsubs   f15, f1, f29
    fsubs   f16, f2, f30
    fsubs   f17, f3, f31
    putf    f15, fighter_light_xvec
    putf    f16, fighter_light_yvec
    putf    f17, fighter_light_zvec
    bl      mtx_pop
    getb    r3, sko_state
    cmpwi   r3, 0
    bne     .L_1A408
    getb    r3, fighter_fog_red
    getb    r4, fighter_fog_green
    getb    r5, fighter_fog_blue
    getf    f1, fighter_fog_den
    getf    f2, fighter_fog_atn
    getf    f3, fighter_fog_ofs
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
.L_1A408:
    flag_on pmg_flags, 24
    putf    f12, light_ambient
    putf    f13, fog_ambient
    flag_on pmg_flags, 26
    putf    f14, light_direct
    flag_on pmg_flags, 25
    putf    f15, light_dir_x
    putf    f16, light_dir_y
    putf    f17, light_dir_z
    getw    r2, pmg_flags
    btst    r2, 31
    beq     .L_1A48C
    bl      pmg_close_node
    b       .L_1A4A0
.L_1A48C:
    flag_on pmg_flags, 31
.L_1A4A0:
    bl      pmg_open_node
.L_1A4A4:
    bl      restore_regs
    return

# Sets the light for a fighter in a scene of the attract mode from the scene's own values: the
# ambient light, the direct light and its direction.
func    scene_light
    enter
    pmg_node
    getf    f1, demo_light_ambient
    getf    f2, fighter_ambient_fog
    getf    f3, demo_light_direct
    addr    r3, demo_light_dir
    lfs     f4, 0(r3)
    lfs     f5, 4(r3)
    lfs     f6, 8(r3)
    flag_on pmg_flags, 24
    putf    f1, light_ambient
    putf    f2, fog_ambient
    flag_on pmg_flags, 26
    putf    f3, light_direct
    flag_on pmg_flags, 25
    putf    f4, light_dir_x
    putf    f5, light_dir_y
    putf    f6, light_dir_z
    pmg_node
    return

# Works out colour, place and size of the spot light. When bit 3 of 0x5DC0 is set for one of the
# fighters, it lies round the middle between them, 6 wide for each unit the camera is away, and
# grows by 2 a frame for ten frames; otherwise it keeps its values. At the start of a match, a
# round and a replay it is turned off.
func    fighter_spotlight
    enter
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_1A64C
    andis.  r0, r3, 0x3000                  # ADV_INT, ADV_DSP
    beq     .L_1A600
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x20                    # READY_DSP
    bne     .L_1A64C
.L_1A600:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_1A628
    getw    r3, sub_mode_mask
    li32    r2, 0xA414000
    and.    r0, r2, r3                      # ROUND_INT, SET_INT, READY_INT, REPLAY_INT, VIC_INT
    bne     .L_1A638
.L_1A628:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0xC00                   # SEL_INT, SEL_DSP
    beq     .L_1A64C
.L_1A638:
    li      r3, 0
    putb    r3, fighter_spot_col_now
    putb    r3, fighter_spot_flags
.L_1A64C:
    li      r3, 0
    li      r4, 16
    li      r5, 16
    getf    f3, fighter_spot_start
    getf    f4, fighter_spot_extent
    getf    f1, fighter_spot_xpos
    getf    f2, fighter_spot_ypos
    lhz     r7, 0x5DC0(r14)
    lhz     r8, 0x5DC0(r15)
    or      r7, r7, r8
    btst    r7, 3
    beq     .L_1A744
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    lfs     f4, 0x94(r15)
    lfs     f5, 0x98(r15)
    lfs     f6, 0x9C(r15)
    lfs     f7, FLT_HALF(0)
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    fmuls   f1, f1, f7
    fmuls   f2, f2, f7
    fmuls   f3, f3, f7
    getw    r16, camera_ptr
    lfs     f4, 0x10(r16)
    lfs     f5, 0x14(r16)
    lfs     f6, 0x18(r16)
    fsubs   f1, f4, f1
    fsubs   f7, f5, f2
    fsubs   f0, f6, f3
    fmuls   f1, f1, f1
    fmadds  f1, f7, f7, f1
    fmadds  f1, f0, f0, f1
    bl      sqrt_fast
    fmr     f7, f1
    ftoi_near r4, f7
    mulli   r4, r4, 6
    mr      r5, r4
    putb    r4, fighter_spot_xsize
    putb    r5, fighter_spot_ysize
    addi    r6, r4, 20
    putb    r6, fighter_spot_end_size
    li      r6, 0
    ori     r6, r6, 0x1
    ori     r6, r6, 0x2
    putb    r6, fighter_spot_flags
    b       .L_1A760
.L_1A744:
    getb    r6, fighter_spot_flags
    btst    r6, 0
    beq     .L_1A804
    rlwinm  r6, r6, 0, ~0x2
    putb    r6, fighter_spot_flags
.L_1A760:
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    lfs     f4, 0x94(r15)
    lfs     f5, 0x98(r15)
    lfs     f6, 0x9C(r15)
    lfs     f7, FLT_HALF(0)
    fadds   f1, f1, f4
    fadds   f2, f2, f5
    fadds   f3, f3, f6
    fmuls   f1, f1, f7
    fmuls   f2, f2, f7
    fmuls   f3, f3, f7
    bl      find_on_screen
    li      r3, 6
    getb    r3, fighter_spot_col
    getb    r4, fighter_spot_xsize
    getb    r5, fighter_spot_ysize
    lbz     r6, 8(r14)
    cmpwi   r6, 0
    beq     .L_1A7F4
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_1A7D8
    addi    r4, r4, 2
    addi    r5, r5, 2
.L_1A7D8:
    getb    r6, fighter_spot_end_size
    cmpw    r4, r6
    blt     .L_1A7F4
    li      r6, 0
    putb    r6, fighter_spot_flags
.L_1A7F4:
    getf    f3, fighter_spot_start
    getf    f4, fighter_spot_extent
.L_1A804:
    putb    r3, fighter_spot_col_now
    putb    r4, fighter_spot_xsize
    putb    r5, fighter_spot_ysize
    putf    f1, fighter_spot_xpos
    putf    f2, fighter_spot_ypos
    putf    f3, fighter_spot_start
    putf    f4, fighter_spot_extent
    return

# While fade_to_white_on is set: lets everything fade into white fog, by 1/16 a frame. At the end
# the cover comes in front and the flag is cleared.
func    fade_to_white
    enter
    getb    r3, fade_to_white_on
    cmpwi   r3, 0
    beq     .L_1A948
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_1A948
    lfs     f5, FLT_1(0)
    getf    f3, white_fade
    getf    f4, fade_to_white_step          # 0.0625
    fadds   f3, f3, f4
    fcmpu   cr0, f3, f5
    blt     .L_1A8B8
    li      r7, 0
    putb    r7, fade_to_white_on
    pushf   f3
    bl      sko_draw_cover
    popf    f3
.L_1A8B8:
    putf    f3, white_fade
    li      r3, 255
    li      r4, 255
    li      r5, 255
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_0(0)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    getw    r2, pmg_flags
    btst    r2, 31
    beq     .L_1A930
    bl      pmg_close_node
    b       .L_1A944
.L_1A930:
    flag_on pmg_flags, 31
.L_1A944:
    bl      pmg_open_node
.L_1A948:
    return

# While fade_from_white_on is set: brings the picture back out of the white by 0.05 a frame, until
# the stage's own fog is reached. NEXT_PROG_SEL sets that fog at once.
func    fade_from_white
    enter
    getb    r4, main_mode
    cmpwi   r4, 7                           # GAME_DSP
    bne     .L_1A98C
    getw    r3, sub_mode_mask
    andi.   r0, r3, 0x1000                  # NEXT_PROG_SEL
    beq     .L_1A98C
    bl      set_stage_fog
    b       .L_1AA80
.L_1A98C:
    getb    r3, fade_from_white_on
    cmpwi   r3, 0
    beq     .L_1AA80
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_1AA80
    getw    r6, cur_stage
    li      r3, 255
    li      r4, 255
    li      r5, 255
    lfs     f1, 0x50(r6)
    lfs     f2, 0x54(r6)
    lfs     f5, 0x58(r6)
    getf    f3, white_fade
    getf    f4, fade_from_white_step        # 0.05
    fsubs   f3, f3, f4
    fcmpu   cr0, f3, f5
    bgt     .L_1AA04
    li      r7, 0
    putb    r7, fade_from_white_on
    fmr     f3, f5
    lbz     r3, 0x69(r6)
    lbz     r4, 0x6A(r6)
    lbz     r5, 0x6B(r6)
.L_1AA04:
    putf    f3, white_fade
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    getw    r2, pmg_flags
    btst    r2, 31
    beq     .L_1AA68
    bl      pmg_close_node
    b       .L_1AA7C
.L_1AA68:
    flag_on pmg_flags, 31
.L_1AA7C:
    bl      pmg_open_node
.L_1AA80:
    return

# Sets the fog to that of the stage: colour, density, attenuation and offset from its record, in a
# new node of the display list. Ends a fade from white.
func    set_stage_fog
    enter
    li      r3, 0
    putb    r3, fade_from_white_on
    getw    r6, cur_stage
    lbz     r3, 0x69(r6)
    lbz     r4, 0x6A(r6)
    lbz     r5, 0x6B(r6)
    lfs     f1, 0x50(r6)
    lfs     f2, 0x54(r6)
    lfs     f3, 0x58(r6)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    pmg_node
    return

# Works out where a point of the world (f1 to f3) lies on the screen of 496 by 384: its place in
# f1 and f2, and the answer of project_point in r3 and cr0.
func    find_on_screen
    push    r31, r30
    mflr    r31
    addi    r30, r3, 0
    bl      mtx_push
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_mul_point
    bl      mtx_pop
    getf    f4, screen_angle_left           # -4096.0
    getf    f5, screen_angle_right          # 4096.0
    getf    f6, screen_angle_y_0            # -3072.0
    getf    f7, screen_angle_y_384          # 3072.0
    lfs     f8, FLT_0(0)
    lfs     f9, FLT_0(0)
    getf    f10, D_1114D8                   # 496.0
    getf    f11, D_1114DC                   # 384.0
    bl      project_point
    mtlr    r31
    pop     r31, r30
    blr

# Projects the point f1 to f3, as seen by the camera, onto a window: f4 to f7 are its edges as
# angles (left, right, the two of the height), f8 to f11 as places. Returns the place in f1 and
# f2. r3 is 32 inside the window, 128 beside it, 64 behind the camera and 16 when a number
# overflows; cr0 says the same as eq, lt, gt and so.
func    project_point
    push    r31, r30
    mflr    r31
    bl      mtx_push
    lfs     f21, FLT_1(0)
    mfcr    r30
    fsubs   f20, f21, f21
    fcmpu   cr0, f3, f20
    bso     .L_1AD00
    bge     .L_1ACF0
    fmr     f22, f8
    fmr     f23, f9
    fneg    f0, f3
    fsubs   f24, f10, f8
    fsubs   f25, f11, f9
    fdivs   f26, f1, f0
    fdivs   f27, f2, f3
    fmr     f28, f4
    fmr     f29, f5
    fmr     f30, f6
    fmr     f31, f7
    ftoi_near r3, f28
    bl      tan_angle
    fmr     f28, f1
    ftoi_near r3, f29
    bl      tan_angle
    fmr     f29, f1
    ftoi_near r3, f30
    bl      tan_angle
    fmr     f30, f1
    ftoi_near r3, f31
    bl      tan_angle
    fmr     f31, f1
    fsubs   f1, f29, f28
    fsubs   f2, f26, f28
    fsubs   f3, f31, f30
    fsubs   f4, f27, f30
    fdivs   f1, f2, f1
    fdivs   f3, f4, f3
    fcmpu   cr4, f1, f20
    fcmpu   cr5, f1, f21
    fcmpu   cr6, f3, f20
    fcmpu   cr7, f3, f21
    fmadds  f1, f1, f24, f22
    fmadds  f2, f3, f25, f23
    fcmpu   cr0, f1, f20
    fcmpu   cr1, f2, f20
    blt     cr4, .L_1ACE8
    blt     cr6, .L_1ACE8
    bgt     cr5, .L_1ACE8
    bgt     cr7, .L_1ACE8
    bso     .L_1AD00
    bso     cr1, .L_1AD00
    li      r3, 32
    b       .L_1AD0C
.L_1ACE8:
    li      r3, 128
    b       .L_1AD0C
.L_1ACF0:
    fmr     f1, f20
    li      r3, 64
    fmr     f2, f20
    b       .L_1AD0C
.L_1AD00:
    fmr     f1, f20
    li      r3, 16
    fmr     f2, f20
.L_1AD0C:
    bl      mtx_pop
    mtlr    r31
    rlwimi  r30, r3, 24, 0xFF000000
    mtcrf   0xff, r30
    pop     r31, r30
    blr

table   cam_mode_routines
    .4byte  cam_fix
    .4byte  cam_test
    .4byte  cam_set_init
    .4byte  cam_set
    .4byte  cam_set_to_game
    .4byte  cam_game_init
    .4byte  cam_game
    .4byte  cam_s_rep_init
    .4byte  cam_s_replay
    .4byte  cam_sr_to_game_init
    .4byte  cam_rep_init
    .4byte  cam_replay
    .4byte  cam_adv_rep_init
    .4byte  cam_adv_replay
    .4byte  cam_vic_init
    .4byte  cam_victory
    .4byte  cam_lose_init
    .4byte  cam_lose
    .4byte  cam_game_init
    .4byte  cam_game
    .4byte  cam_game_init
    .4byte  cam_game
    .4byte  cam_sel_init
    .4byte  cam_sel
    .4byte  cam_sic_init
    .4byte  cam_sic
    .4byte  cam_super_ko_init
    .4byte  cam_super_ko
    .4byte  cam_demo_init
    .4byte  cam_demo
    .4byte  cam_nage_init
    .4byte  cam_nage
    .4byte  cam_result_init
    .4byte  cam_result
    .4byte  cam_name_init
    .4byte  cam_name
    .4byte  cam_proto1_init
    .4byte  cam_proto1
    .4byte  cam_proto2_init
    .4byte  cam_proto2
    .4byte  cam_reset_mode

# Camera mode FIX: the camera stays as it is.
func    cam_fix
    blr

# Camera mode TEST: the camera is moved by hand and the keys for it are listed on the screen.
# Player 1's stick moves the camera, player 2's the point it looks at, with punch and kick held
# towards or away from it. Guard twice changes the speed, start with punch, kick or both lets
# player 2 look at player 1, at player 2 or between them, and the same with both by player 1 puts
# everything back.
func    cam_test
    mflr    r2
    bl      save_regs
    getw    r3, main_mode_mask
    getb    r4, sub_mode_request
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    beq     .L_1AE04
    cmplwi  r4, 37
    beq     .L_1B524
    cmplwi  r4, 36
    beq     .L_1B524
.L_1AE04:
    getw    r18, buttons_held
    btst    r18, 8
    beq     .L_1AE54
    btst    r18, 9
    beq     .L_1AE54
    btst    r18, 4
    beq     .L_1AE54
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_1(0)
    getf    f3, cam_test_z_reset            # -5.0
    getf    f4, cam_test_aim_z_reset        # 2.0
    stfs    f1, 0xC0(r12)
    stfs    f2, 0xC4(r12)
    stfs    f3, 0xC8(r12)
    stfs    f1, 0xCC(r12)
    stfs    f1, 0xD0(r12)
    stfs    f4, 0xD4(r12)
.L_1AE54:
    lfs     f12, 0xC0(r12)
    lfs     f13, 0xC4(r12)
    lfs     f14, 0xC8(r12)
    lfs     f15, 0xCC(r12)
    lfs     f16, 0xD0(r12)
    lfs     f17, 0xD4(r12)
    fsubs   f18, f15, f12
    fsubs   f19, f16, f13
    fsubs   f11, f17, f14
    fmuls   f10, f18, f18
    fmadds  f1, f11, f11, f10
    bl      sqrt_fast
    fmr     f10, f1
    fmr     f1, f10
    fmr     f2, f19
    bl      atan2_angle
    addi    r16, r3, 0
    fneg    f10, f18
    fmr     f1, f11
    fmr     f2, f10
    bl      atan2_angle
    addi    r17, r3, 0
    bl      mtx_identity
    addi    r3, r17, 0
    bl      mtx_rot_y
    addi    r3, r16, 0
    bl      mtx_rot_x
    lfs     f18, FLT_0(0)
    lfs     f19, FLT_0(0)
    lfs     f11, FLT_0(0)
    getw    r19, buttons_pressed
    getb    r3, test_guard_frames
    cmpwi   r3, 0
    beq     .L_1AF18
    cmpwi   r3, 15
    bge     .L_1AF30
    btst    r19, 10
    beq     .L_1AF20
    getb    r4, test_step_no
    addi    r4, r4, 1
    cmpwi   r4, 4
    blt     .L_1AF0C
    li      r4, 0
.L_1AF0C:
    putb    r4, test_step_no
    b       .L_1AF30
.L_1AF18:
    btst    r19, 10
    beq     .L_1AF3C
.L_1AF20:
    addi    r3, r3, 1
    putb    r3, test_guard_frames
    b       .L_1AF3C
.L_1AF30:
    li      r3, 0
    putb    r3, test_guard_frames
.L_1AF3C:
    getb    r3, test_step_no
    mulli   r3, r3, 4
    addr    r4, cam_test_steps
    lfsx    f1, r4, r3
    putf    f1, test_step_size
    btst    r18, 8
    beq     .L_1AF7C
    btst    r18, 9
    beq     .L_1AF7C
    btst    r18, 13
    beq     .L_1AF7C
    fadds   f11, f11, f1
    b       .L_1AFD4
.L_1AF7C:
    btst    r18, 8
    beq     .L_1AF9C
    btst    r18, 9
    beq     .L_1AF9C
    btst    r18, 12
    beq     .L_1AF9C
    fsubs   f11, f11, f1
    b       .L_1AFD4
.L_1AF9C:
    btst    r18, 14
    beq     .L_1AFAC
    fadds   f18, f18, f1
    b       .L_1AFB8
.L_1AFAC:
    btst    r18, 15
    beq     .L_1AFB8
    fsubs   f18, f18, f1
.L_1AFB8:
    btst    r18, 13
    beq     .L_1AFC8
    fadds   f19, f19, f1
    b       .L_1AFD4
.L_1AFC8:
    btst    r18, 12
    beq     .L_1AFD4
    fsubs   f19, f19, f1
.L_1AFD4:
    fmr     f1, f18
    fmr     f2, f19
    fmr     f3, f11
    bl      mtx_mul_point
    fmr     f18, f1
    fmr     f19, f2
    fmr     f11, f3
    fadds   f12, f12, f18
    fadds   f13, f13, f19
    fadds   f14, f14, f11
    bl      mtx_identity
    addi    r3, r17, 0
    bl      mtx_rot_y
    addi    r3, r16, 0
    bl      mtx_rot_x
    lfs     f18, FLT_0(0)
    lfs     f19, FLT_0(0)
    lfs     f11, FLT_0(0)
    getf    f1, test_step_size
    btst    r18, 16
    beq     .L_1B044
    btst    r18, 17
    beq     .L_1B044
    btst    r18, 21
    beq     .L_1B044
    fadds   f11, f11, f1
    b       .L_1B09C
.L_1B044:
    btst    r18, 16
    beq     .L_1B064
    btst    r18, 17
    beq     .L_1B064
    btst    r18, 20
    beq     .L_1B064
    fsubs   f11, f11, f1
    b       .L_1B09C
.L_1B064:
    btst    r18, 22
    beq     .L_1B074
    fadds   f18, f18, f1
    b       .L_1B080
.L_1B074:
    btst    r18, 23
    beq     .L_1B080
    fsubs   f18, f18, f1
.L_1B080:
    btst    r18, 21
    beq     .L_1B090
    fadds   f19, f19, f1
    b       .L_1B09C
.L_1B090:
    btst    r18, 20
    beq     .L_1B09C
    fsubs   f19, f19, f1
.L_1B09C:
    fmr     f1, f18
    fmr     f2, f19
    fmr     f3, f11
    bl      mtx_mul_point
    fmr     f18, f1
    fmr     f19, f2
    fmr     f11, f3
    fadds   f15, f15, f18
    fadds   f16, f16, f19
    fadds   f17, f17, f11
    stfs    f12, 0xC0(r12)
    stfs    f13, 0xC4(r12)
    stfs    f14, 0xC8(r12)
    stfs    f15, 0xCC(r12)
    stfs    f16, 0xD0(r12)
    stfs    f17, 0xD4(r12)
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    fsubs   f18, f15, f12
    fsubs   f19, f16, f13
    fsubs   f11, f17, f14
    fmuls   f10, f18, f18
    fmadds  f1, f11, f11, f10
    bl      sqrt_fast
    fmr     f10, f1
    fmr     f1, f10
    fmr     f2, f19
    bl      atan2_angle
    addi    r16, r3, 0
    fneg    f10, f18
    fmr     f1, f11
    fmr     f2, f10
    bl      atan2_angle
    addi    r17, r3, 0
    sth     r16, 0xA(r12)
    sth     r17, 0xC(r12)
    bl      save_regs
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lfs     f15, FLT_HALF(0)
    lfs     f16, 0x10(r14)
    lfs     f17, 0x14(r14)
    lfs     f18, 0x18(r14)
    lfs     f12, 0x10(r15)
    lfs     f13, 0x14(r15)
    lfs     f14, 0x18(r15)
    btst    r18, 16
    beq     .L_1B194
    btst    r18, 17
    beq     .L_1B194
    btst    r18, 5
    beq     .L_1B194
    fsubs   f12, f12, f16
    fsubs   f13, f13, f17
    fsubs   f14, f14, f18
    fmadds  f16, f12, f15, f16
    fmadds  f17, f13, f15, f17
    fmadds  f18, f14, f15, f18
    b       .L_1B1C4
.L_1B194:
    btst    r18, 16
    beq     .L_1B1A8
    btst    r18, 5
    beq     .L_1B1A8
    b       .L_1B1C4
.L_1B1A8:
    btst    r18, 17
    beq     .L_1B1E8
    btst    r18, 5
    beq     .L_1B1E8
    fmr     f16, f12
    fmr     f17, f13
    fmr     f18, f14
.L_1B1C4:
    fmr     f9, f12
    fmr     f10, f13
    fmr     f11, f14
    stfs    f16, 0xCC(r12)
    stfs    f17, 0xD0(r12)
    stfs    f18, 0xD4(r12)
    bl      look_angles
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
.L_1B1E8:
    bl      restore_regs
    lfs     f15, 0xCC(r12)
    lfs     f16, 0xD0(r12)
    lfs     f17, 0xD4(r12)
    addi    r1, r1, -16
    addr    r3, D_888BA                     # "xpos  %8f"
    fmr     f1, f12
    li      r4, 2
    li      r5, 7
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, D_888C4                     # "ypos  %8f"
    fmr     f1, f13
    li      r4, 2
    li      r5, 8
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, D_888CE                     # "zpos  %8f"
    fmr     f1, f14
    li      r4, 2
    li      r5, 9
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, D_888D8                     # "ixpos %8f"
    fmr     f1, f15
    li      r4, 2
    li      r5, 10
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, D_888E2                     # "iypos %8f"
    fmr     f1, f16
    li      r4, 2
    li      r5, 11
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, D_888EC                     # "izpos %8f"
    fmr     f1, f17
    li      r4, 2
    li      r5, 12
    bl      print_float
    addi    r1, r1, 16
    print   D_888F6, 2, 3                   # "camera test mode"
    print   D_88907, 2, 4                   # "speed change(1p:G double click)"
    getf    f1, test_step_size
    addi    r1, r1, -16
    addr    r3, D_88927                     # "SPD: %8f"
    li      r4, 2
    li      r5, 5
    bl      print_float
    addi    r1, r1, 16
    print   D_88930, 35, 3                  # "xpos        (1p: L  , R  )"
    print   D_8894B, 35, 4                  # "ypos        (1p: U  , D  )"
    print   D_88966, 35, 5                  # "zpos        (1p:PK+U,PK+D)"
    print   D_88981, 35, 6                  # "ixpos       (2p: U  , D  )"
    print   D_8899C, 35, 7                  # "iypos       (2p: L  , R  )"
    print   D_889B7, 35, 8                  # "izpos       (2p:PK+L,PK+R)"
    print   D_889D2, 35, 9                  # "speed up pos(1p: G       )"
    print   D_889ED, 35, 11                 # "all pos clr (1p: PK+S    )"
    print   D_88A08, 35, 13                 # "1P look     (2p: P+S     )"
    print   D_88A23, 35, 14                 # "2P look     (2p: K+S     )"
    print   D_88A3E, 35, 15                 # "center look (2p: PK+S    )"
    lfs     f1, 0xC0(r12)
    lfs     f2, 0xC4(r12)
    lfs     f3, 0xC8(r12)
.L_1B524:
    bl      restore_regs
    mtlr    r2
    blr

# Returns the direction in which the point f16 to f18 lies, seen from f9 to f11: yaw in r10, pitch
# in r9.
func    look_angles
    enter
    bl      save_regs
    fsubs   f1, f16, f9
    fsubs   f15, f17, f10
    fsubs   f0, f18, f11
    fmuls   f1, f1, f1
    fmadds  f1, f15, f15, f1
    fmadds  f1, f0, f0, f1
    bl      sqrt_fast
    fmr     f15, f1
    getf    f2, look_angles_least_dist      # 0.01
    fcmpu   cr0, f15, f2
    bgt     .L_1B574
    fmr     f15, f2
.L_1B574:
    fsubs   f1, f11, f18
    fsubs   f2, f9, f16
    bl      atan2_angle
    addi    r10, r3, 0
    fsubs   f16, f17, f10
    fdiv    f18, f16, f15
    fmr     f1, f18
    bl      asin_angle
    addi    r9, r3, 0
    bl      restore_regs
    return

# Camera mode SEL_CAMERA_INIT, for the choice of the fighter: puts the camera at 0, 1.3, -1.2,
# looking straight ahead, and goes to mode SEL_CAMERA.
func    cam_sel_init
    enter
    bl      camera_reset
    getw    r5, camera_ptr
    lfs     f1, FLT_0(0)
    stfs    f1, 0x10(r5)
    getf    f1, cam_select_y                # 1.3
    stfs    f1, 0x14(r5)
    getf    f1, cam_select_z                # -1.2
    stfs    f1, 0x18(r5)
    li      r3, 0
    li      r4, 1
    sth     r3, 0xA(r5)
    sth     r4, 0xC(r5)
    lwz     r2, 0(r5)
    ori     r2, r2, 0x2
    stw     r2, 0(r5)
    li      r2, 23
    stb     r2, 0xE2(r5)                    # SEL_CAMERA
    return

# Camera mode SEL_CAMERA: the camera stays as it is.
func    cam_sel
    blr

# Does nothing; called each frame before anything is drawn.
func    cam_empty3
    blr

# Takes over the stage's light from its record at r3: direction, strength, ambient light and the
# ambient light of the fog.
func    load_stage_light
    enter
    lhz     r5, 0x60(r3)
    lhz     r6, 0x62(r3)
    lfs     f1, 0x44(r3)
    lfs     f2, 0x48(r3)
    lfs     f3, 0x4C(r3)
    puth    r5, light_xang
    puth    r6, light_yang
    putf    f1, light_direct
    putf    f2, light_ambient
    putf    f3, fog_ambient
    mr      r3, r5
    mr      r4, r6
    li      r5, 0
    bl      set_light_angles
    lis     r3, 0x700
    getw    r4, pmg_flags
    or      r4, r4, r3
    putw    r4, pmg_flags
    return

# Takes over the stage's fog from its record at r3: colour, density, attenuation and offset.
func    load_stage_fog
    lbz     r5, 0x69(r3)
    lbz     r6, 0x6A(r3)
    lbz     r7, 0x6B(r3)
    lfs     f1, 0x50(r3)
    lfs     f2, 0x54(r3)
    lfs     f3, 0x58(r3)
    lfs     f4, 0x4C(r3)
    lfs     f5, 0x44(r3)
    putw    r5, fog_r
    putw    r6, fog_g
    putw    r7, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    lis     r3, 0x700
    getw    r4, pmg_flags
    or      r4, r4, r3
    putw    r4, pmg_flags
    blr

# Does nothing.
func    cam_empty4
    enter
    return

# Does nothing.
func    cam_empty5
    blr

# Does nothing.
func    cam_empty6
    blr

# Camera mode TEST: marks the point the camera looks at with a small ball, and draws another
# marker near the ground.
func    cam_test_marker
    getw    r3, buttons_held
    li32    r4, 0x80800
    and.    r0, r3, r4
    bnelr
    mflr    r2
    bl      save_regs
    bl      mtx_push
    lfs     f18, FLT_1(0)
    getf    f17, cam_test_ball_size         # 0.05
    fsubs   f19, f18, f18
    lfs     f12, 0xCC(r12)
    lfs     f13, 0xD0(r12)
    lfs     f14, 0xD4(r12)
    fmuls   f29, f12, f18
    fmuls   f30, f13, f18
    fmuls   f31, f14, f18
    fmr     f21, f19
    fmr     f22, f19
    fmr     f23, f19
    fmr     f25, f19
    fmr     f26, f19
    fmr     f27, f19
    fmr     f20, f17
    fmr     f24, f17
    fmr     f28, f17
    li      r3, 0x124A
    bl      pmg_draw_model
    lfs     f15, 0x10(r12)
    lfs     f16, 0x18(r12)
    getf    f1, cam_test_marker_step        # 0.04
    fsubs   f15, f15, f12
    fsubs   f16, f16, f14
    fmuls   f15, f15, f1
    fmuls   f16, f16, f1
    li      r0, 1
    mtctr   r0
.L_1B7D0:
    fmr     f1, f12
    fmr     f3, f14
    bl      height_above_ground
    bl      return_zero_cb
    andi.   r3, r3, 0x7C
    srwi    r3, r3, 1
    addr    r4, cam_test_marker_models
    lhzx    r16, r3, r4
    fmuls   f29, f1, f18
    fmuls   f30, f2, f18
    fmuls   f31, f3, f18
entry   lbl_1B800
    addi    r3, r16, 0
    bl      pmg_draw_model
    fadds   f12, f12, f15
    fadds   f14, f14, f16
    bdnz    .L_1B7D0
    bl      mtx_pop
    bl      restore_regs
    mtlr    r2
    blr

# Camera mode RESET: puts roll and view angle back and goes to mode FIX.
func    cam_reset_mode
    enter
    bl      camera_reset
    li      r0, 0
    stb     r0, 0xE2(r12)                   # FIX
    return

# Camera modes GAME_INIT, CONT_INIT and END_INIT: puts the camera at its place for the fight at
# once and goes to mode GAME.
func    cam_game_init
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    bl      camera_reset
    getf    f1, D_111510                    # 0.7
    stfs    f1, 0x2B0(r12)
    li      r3, 0
    stb     r3, 0x378(r12)
    sth     r3, 0x374(r12)
    bl      fight_camera_jump
    li      r0, 6
    stb     r0, 0xE2(r12)                   # GAME
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Camera modes GAME, CONTINUE and ENDING: follows the fight from the side, looking at the middle
# between the fighters, and as far away as they need room. When a fighter has lost and 0x5DD2 of
# the record is 5 or 11, the camera stays where it is and only turns to that fighter. The view
# angle goes back to 45 degrees, a quarter of the difference a frame.
func    cam_game
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    li      r3, 0x2000
    lhz     r4, 0x29A(r12)
    subf    r3, r4, r3
    srwi    r3, r3, 2
    add     r4, r3, r4
    sth     r4, 0x29A(r12)
    mr      r4, r14
    lwz     r3, 0(r4)
    btst    r3, 26                          # lost
    bne     .L_1B920
    mr      r4, r15
    lwz     r3, 0(r4)
    btst    r3, 26                          # lost
    beq     .L_1BA74
.L_1B920:
    lbz     r3, 0x5DD2(r4)
    cmpwi   r3, 5
    beq     .L_1B934
    cmpwi   r3, 11
    bne     .L_1BA74
.L_1B934:
    lwz     r2, 0x6C(r4)
    btst    r2, 26                          # move
    bne     .L_1B954
    btst    r2, 22                          # kamae
    bne     .L_1B960
    btst    r2, 18                          # guard
    bne     .L_1B960
    b       .L_1B960
.L_1B954:
    lfs     f16, 0x94(r4)
    lfs     f18, 0x9C(r4)
    b       .L_1B968
.L_1B960:
    lfs     f16, 0x10(r4)
    lfs     f18, 0x18(r4)
.L_1B968:
    btst    r2, 15                          # down_pose
    bne     .L_1B998
    btst    r2, 17                          # down
    bne     .L_1B998
    btst    r2, 13                          # nage
    bne     .L_1B998
    btst    r2, 12                          # nagerare
    bne     .L_1B998
    btst    r2, 19                          # jump
    bne     .L_1B998
    btst    r2, 27                          # air
    beq     .L_1B9A0
.L_1B998:
    lfs     f17, 0x98(r4)
    b       .L_1B9AC
.L_1B9A0:
    lfs     f17, 0x14(r4)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
.L_1B9AC:
    lfs     f17, FLT_1(0)
    lfs     f12, 0x10(r12)
    lfs     f13, 0x14(r12)
    lfs     f14, 0x18(r12)
    stfs    f16, 0x2A4(r12)
    stfs    f17, 0x2A8(r12)
    stfs    f18, 0x2AC(r12)
    lfs     f5, 0x58(r12)
    lfs     f6, 0x5C(r12)
    lfs     f7, 0x60(r12)
    fsubs   f1, f16, f5
    fsubs   f2, f17, f6
    fsubs   f3, f18, f7
    getf    f4, D_111514                    # 0.12
    getf    f8, cam_lost_near               # 2.0
    fcmpu   cr0, f19, f8
    bgt     .L_1BA04
    getf    f4, cam_lost_rate_near          # 0.07
    b       .L_1BA40
.L_1BA04:
    getf    f8, cam_lost_far                # 5.0
    fmr     f4, f19
    fcmpu   cr0, f19, f8
    ble     .L_1BA1C
    fmr     f4, f8
.L_1BA1C:
    getf    f8, cam_lost_near_again         # 2.0
    fsubs   f4, f4, f8
    getf    f8, cam_lost_rate_slope         # 0.31
    fmuls   f4, f4, f8
    getf    f8, cam_lost_rate_least         # 0.07
    fadds   f4, f4, f8
.L_1BA40:
    fmuls   f1, f1, f4
    fmuls   f2, f2, f4
    fmuls   f3, f3, f4
    fadds   f16, f5, f1
    fadds   f17, f6, f2
    fadds   f18, f7, f3
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    b       .L_1BAB8
.L_1BA74:
    bl      fight_camera_focus
    stfs    f16, 0x2A4(r12)
    stfs    f17, 0x2A8(r12)
    stfs    f18, 0x2AC(r12)
    bl      fight_camera_follow
    bl      fight_camera_turn
    sth     r17, 0xC(r12)
    bl      fight_camera_move
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    bl      fight_camera_check_line
.L_1BAB8:
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Works out what the fight camera has to show: the middle between the fighters in f16 and f18, the
# room they need in f19 (their distance, or the height of the higher one times jump_ratio if that
# is more, from 2 to 15) and the angle across the line between them in r17.
func    fight_camera_focus
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1BB40
    btst    r2, 22                          # kamae
    bne     .L_1BB4C
    btst    r2, 18                          # guard
    bne     .L_1BB4C
    b       .L_1BB4C
.L_1BB40:
    lfs     f12, 0x94(r14)
    lfs     f13, 0x9C(r14)
    b       .L_1BB54
.L_1BB4C:
    lfs     f12, 0x10(r14)
    lfs     f13, 0x18(r14)
.L_1BB54:
    btst    r2, 15                          # down_pose
    bne     .L_1BB84
    btst    r2, 17                          # down
    bne     .L_1BB84
    btst    r2, 13                          # nage
    bne     .L_1BB84
    btst    r2, 12                          # nagerare
    bne     .L_1BB84
    btst    r2, 19                          # jump
    bne     .L_1BB84
    btst    r2, 27                          # air
    beq     .L_1BB8C
.L_1BB84:
    lfs     f17, 0x98(r14)
    b       .L_1BB98
.L_1BB8C:
    lfs     f17, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
.L_1BB98:
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1BBB8
    btst    r2, 22                          # kamae
    bne     .L_1BBC4
    btst    r2, 18                          # guard
    bne     .L_1BBC4
    b       .L_1BBC4
.L_1BBB8:
    lfs     f14, 0x94(r15)
    lfs     f15, 0x9C(r15)
    b       .L_1BBCC
.L_1BBC4:
    lfs     f14, 0x10(r15)
    lfs     f15, 0x18(r15)
.L_1BBCC:
    btst    r2, 15                          # down_pose
    bne     .L_1BBFC
    btst    r2, 17                          # down
    bne     .L_1BBFC
    btst    r2, 13                          # nage
    bne     .L_1BBFC
    btst    r2, 12                          # nagerare
    bne     .L_1BBFC
    btst    r2, 19                          # jump
    bne     .L_1BBFC
    btst    r2, 27                          # air
    beq     .L_1BC04
.L_1BBFC:
    lfs     f1, 0x98(r15)
    b       .L_1BC10
.L_1BC04:
    lfs     f1, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f1, f1, f2
.L_1BC10:
    fsub    f2, f17, f1
    fsel    f17, f2, f17, f1
    lfs     f1, 0x54(r12)
    fmuls   f17, f17, f1
    fsubs   f1, f14, f12
    fsubs   f19, f15, f13
    fmuls   f1, f1, f1
    fmadds  f1, f19, f19, f1
    bl      sqrt_fast
    fmr     f19, f1
    fsub    f1, f19, f17
    fsel    f19, f1, f19, f17
    fsubs   f1, f13, f15
    fsubs   f2, f12, f14
    bl      atan2_angle
    addi    r17, r3, 0
    addi    r17, r17, 0x4000
    lfs     f1, FLT_1(0)
    fcmpu   cr0, f19, f1
    bgt     .L_1BC64
    fmr     f19, f1
.L_1BC64:
    getf    f1, cam_room_least              # 2.0
    fcmpu   cr0, f19, f1
    bgt     .L_1BC78
    fmr     f19, f1
.L_1BC78:
    getf    f1, cam_room_most               # 15.0
    fcmpu   cr0, f19, f1
    ble     .L_1BC8C
    fmr     f19, f1
.L_1BC8C:
    lfs     f8, FLT_HALF(0)
    fadd    f16, f12, f14
    fmuls   f16, f16, f8
    fadd    f18, f13, f15
    fmuls   f18, f18, f8
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Moves the point looked at towards f16 to f18: 6 % of the way a frame, 10 % during a throw. While
# a motion carries a fighter along and the two are more than 2 apart, the faster the farther, up
# to the whole way at 5.
func    fight_camera_follow
    enter
    lfs     f5, 0x58(r12)
    lfs     f6, 0x5C(r12)
    lfs     f7, 0x60(r12)
    fsubs   f1, f16, f5
    fsubs   f2, f17, f6
    fsubs   f3, f18, f7
    lwz     r3, 0x6C(r14)
    lwz     r4, 0x6C(r15)
    or      r3, r3, r4
    btst    r3, 26                          # move
    beq     .L_1BD10
    btst    r3, 13                          # nage
    bne     .L_1BD1C
    getf    f4, D_111538                    # 0.12
    getf    f8, cam_follow_near             # 2.0
    fcmpu   cr0, f19, f8
    bgt     .L_1BD24
.L_1BD10:
    getf    f4, cam_follow_rate             # 0.06
    b       .L_1BD60
.L_1BD1C:
    lfs     f4, FLT_TENTH(0)
    b       .L_1BD60
.L_1BD24:
    getf    f8, cam_follow_far              # 5.0
    fmr     f4, f19
    fcmpu   cr0, f19, f8
    ble     .L_1BD3C
    fmr     f4, f8
.L_1BD3C:
    getf    f8, cam_follow_near_again       # 2.0
    fsubs   f4, f4, f8
    getf    f8, cam_follow_rate_slope       # 0.31
    fmuls   f4, f4, f8
    getf    f8, cam_follow_rate_least       # 0.07
    fadds   f4, f4, f8
.L_1BD60:
    fmuls   f1, f1, f4
    fmuls   f2, f2, f4
    fmuls   f3, f3, f4
    fadds   f16, f5, f1
    fadds   f17, f6, f2
    fadds   f18, f7, f3
    return

# Turns the camera towards the angle r17, or the one opposite if that is nearer: 1/16 of the way a
# frame, 1/32 during a throw.
func    fight_camera_turn
    enter
    lha     r3, 0xC(r12)
    subf    r3, r17, r3
    addi    r3, r3, 0x4000
    btst    r3, 15
    beq     .L_1BDAC
    xori    r17, r17, 0x8000
.L_1BDAC:
    getf    f1, cam_turn_near               # 0.95
    fcmpu   cr0, f19, f1
    bgt     .L_1BDC0
    lhz     r17, 0x2BA(r12)
.L_1BDC0:
    sth     r17, 0x2BA(r12)
    lhz     r4, 0xC(r12)
    slwi    r3, r17, 16
    slwi    r4, r4, 16
    subf    r3, r4, r3
    li      r5, 16
    lwz     r6, 0x6C(r14)
    lwz     r7, 0x6C(r15)
    or      r6, r6, r7
    btst    r6, 13                          # nage
    beq     .L_1BDF0
    li      r5, 32
.L_1BDF0:
    divw    r3, r3, r5
    add     r17, r3, r4
    srwi    r17, r17, 16
    return

# Moves the fight camera. Its distance grows by 30 % of what is missing, at once when both motions
# have just changed or someone is in the air, and shrinks by only 5 % a frame. From angle and
# distance follows the camera's place, and it goes half of the way there, or 90 % while a fighter
# escapes.
func    fight_camera_move
    enter
    bl      mtx_push
    bl      mtx_identity
    lfs     f7, 0x74(r12)
    lfs     f1, 0x78(r12)
    fmuls   f1, f19, f1
    fadd    f17, f7, f1
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_translate
    addi    r3, r17, 0
    bl      mtx_rot_y
    lfs     f10, 0x7C(r12)
    lfs     f9, 0x80(r12)
    fmadd   f9, f19, f9, f10
    lfs     f1, 0x2CC(r12)
    fcmpu   cr0, f9, f1
    blt     .L_1BE98
    lwz     r3, 0x6C(r14)
    lwz     r4, 0x6C(r15)
    and     r5, r3, r4
    or      r3, r3, r4
    btst    r5, 31                          # change
    bne     .L_1BF14
    btst    r3, 27                          # air
    bne     .L_1BF14
    getf    f2, cam_dist_grow_rate          # 0.3
    fsubs   f3, f9, f1
    fmuls   f3, f3, f2
    fadds   f9, f1, f3
    b       .L_1BF14
.L_1BE98:
    lwz     r3, 0x6C(r14)
    btst    r3, 31                          # change
    beq     .L_1BEB4
    li32    r2, 0x28000
    and.    r0, r2, r3                      # down, down_pose
    beq     .L_1BF00
.L_1BEB4:
    lwz     r3, 0x6C(r15)
    btst    r3, 31                          # change
    beq     .L_1BF00
    li32    r2, 0x28000
    and.    r0, r2, r3                      # down, down_pose
    beq     .L_1BF00
    lwz     r3, 0x6C(r14)
    lwz     r4, 0x6C(r15)
    or      r3, r3, r4
    btst    r3, 26                          # move
    bne     .L_1BF00
    getf    f2, cam_dist_keep_limit         # 1.1
    fsubs   f3, f1, f9
    fcmpu   cr0, f3, f2
    bgt     .L_1BF00
    fmr     f9, f1
    b       .L_1BF14
.L_1BF00:
    getf    f2, cam_dist_shrink_rate        # 0.05
    fsubs   f3, f1, f9
    fmuls   f3, f3, f2
    fsubs   f9, f1, f3
.L_1BF14:
    stfs    f9, 0x2CC(r12)
    fmadds  f12, f26, f9, f29
    fmadds  f13, f27, f9, f30
    fmadds  f14, f28, f9, f31
    bl      mtx_pop
    lfs     f9, 0x2CC(r12)
    lfs     f13, 0x44(r12)
    lfs     f17, 0x4C(r12)
    getf    f4, cam_rise_dist               # 4.5
    fcmpu   cr0, f9, f4
    ble     .L_1BF64
    fsubs   f8, f9, f4
    lfs     f6, 0x48(r12)
    fmuls   f7, f8, f6
    fadds   f13, f13, f7
    fsubs   f8, f9, f4
    lfs     f6, 0x50(r12)
    fmuls   f7, f8, f6
    fadds   f17, f17, f7
.L_1BF64:
    lfs     f1, 0x10(r12)
    lfs     f2, 0x14(r12)
    lfs     f3, 0x18(r12)
    fsubs   f12, f12, f1
    fsubs   f13, f13, f2
    fsubs   f14, f14, f3
    lfs     f4, FLT_HALF(0)
    lwz     r3, 0x70(r14)
    lwz     r4, 0x70(r15)
    or      r3, r3, r4
    btst    r3, 5                           # escape
    beq     .L_1BF9C
    getf    f4, cam_escape_rate             # 0.9
.L_1BF9C:
    fmuls   f12, f12, f4
    fmuls   f13, f13, f4
    fmuls   f14, f14, f4
    fadds   f12, f12, f1
    fadds   f13, f13, f2
    fadds   f14, f14, f3
    bl      vec_to_yaw_pitch
    return

# When the camera is within 25 degrees of the line through both fighters, so that one would hide
# the other, puts it at its right place at once. Not when a motion has just changed, nor during
# jumps and throws.
func    fight_camera_check_line
    enter
    bl      save_regs
    lwz     r3, 0x6C(r14)
    lwz     r4, 0x6C(r15)
    or      r3, r3, r4
    li32    r2, 0x88083200
    and.    r3, r2, r3                      # change, air, jump, nage, nagerare, ride_on
    bne     .L_1C164
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1C024
    btst    r2, 22                          # kamae
    bne     .L_1C030
    btst    r2, 18                          # guard
    bne     .L_1C030
    b       .L_1C030
.L_1C024:
    lfs     f14, 0x94(r14)
    lfs     f16, 0x9C(r14)
    b       .L_1C038
.L_1C030:
    lfs     f14, 0x10(r14)
    lfs     f16, 0x18(r14)
.L_1C038:
    btst    r2, 15                          # down_pose
    bne     .L_1C068
    btst    r2, 17                          # down
    bne     .L_1C068
    btst    r2, 13                          # nage
    bne     .L_1C068
    btst    r2, 12                          # nagerare
    bne     .L_1C068
    btst    r2, 19                          # jump
    bne     .L_1C068
    btst    r2, 27                          # air
    beq     .L_1C070
.L_1C068:
    lfs     f15, 0x98(r14)
    b       .L_1C07C
.L_1C070:
    lfs     f15, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f15, f15, f2
.L_1C07C:
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1C09C
    btst    r2, 22                          # kamae
    bne     .L_1C0A8
    btst    r2, 18                          # guard
    bne     .L_1C0A8
    b       .L_1C0A8
.L_1C09C:
    lfs     f17, 0x94(r15)
    lfs     f19, 0x9C(r15)
    b       .L_1C0B0
.L_1C0A8:
    lfs     f17, 0x10(r15)
    lfs     f19, 0x18(r15)
.L_1C0B0:
    btst    r2, 15                          # down_pose
    bne     .L_1C0E0
    btst    r2, 17                          # down
    bne     .L_1C0E0
    btst    r2, 13                          # nage
    bne     .L_1C0E0
    btst    r2, 12                          # nagerare
    bne     .L_1C0E0
    btst    r2, 19                          # jump
    bne     .L_1C0E0
    btst    r2, 27                          # air
    beq     .L_1C0E8
.L_1C0E0:
    lfs     f18, 0x98(r15)
    b       .L_1C0F4
.L_1C0E8:
    lfs     f18, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f18, f18, f2
.L_1C0F4:
    fsubs   f1, f16, f19
    fsubs   f2, f14, f17
    bl      atan2_angle
    addi    r17, r3, 0
    sth     r17, 0x2D0(r12)
    lfs     f17, 0x10(r12)
    lfs     f19, 0x18(r12)
    fsubs   f1, f16, f19
    fsubs   f2, f14, f17
    bl      atan2_angle
    addi    r18, r3, 0
    sth     r18, 0x2D2(r12)
    subf    r17, r18, r17
    xori    r18, r17, 0x8000
    extsh   r18, r18
    sth     r18, 0x2D4(r12)
    cmpwi   r18, 0x11C6
    cmpwi   cr1, r18, -0x11C6
    bgt     .L_1C14C
    blt     cr1, .L_1C14C
    bl      fight_camera_jump
    b       .L_1C164
.L_1C14C:
    extsh   r17, r17
    cmpwi   r17, 0x11C6
    cmpwi   cr1, r17, -0x11C6
    bgt     .L_1C164
    blt     cr1, .L_1C164
    bl      fight_camera_jump
.L_1C164:
    bl      restore_regs
    return

# Puts the fight camera at its right place at once, without easing.
func    fight_camera_jump
    enter
    bl      fight_camera_focus
    bl      mtx_push
    bl      mtx_identity
    lfs     f7, 0x74(r12)
    lfs     f1, 0x78(r12)
    fmuls   f1, f19, f1
    fadd    f17, f7, f1
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_translate
    addi    r3, r17, 0
    bl      mtx_rot_y
    lfs     f10, 0x7C(r12)
    lfs     f9, 0x80(r12)
    fmadd   f9, f19, f9, f10
    stfs    f9, 0x2CC(r12)
    fmadds  f12, f26, f9, f29
    fmadds  f13, f27, f9, f30
    fmadds  f14, f28, f9, f31
    bl      mtx_pop
    lfs     f9, 0x2CC(r12)
    lfs     f13, 0x44(r12)
    lfs     f17, 0x4C(r12)
    getf    f4, cam_rise_dist_jump          # 4.5
    fcmpu   cr0, f9, f4
    ble     .L_1C214
    fsubs   f8, f9, f4
    lfs     f6, 0x48(r12)
    fmuls   f7, f8, f6
    fadds   f13, f13, f7
    fsubs   f8, f9, f4
    lfs     f6, 0x50(r12)
    fmuls   f7, f8, f6
    fadds   f17, f17, f7
.L_1C214:
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x2A4(r12)
    stfs    f17, 0x2A8(r12)
    stfs    f18, 0x2AC(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    return

# Camera mode S_REP_INIT, for the short replay in a fight: takes view 0x38D out of one of four
# lists of views, by whether the fighters are farther apart than one is above the other. A view
# says from whom to keep what distance, whom to look at, and the view angle. The camera stays
# above the ground. Then goes to mode S_REPLAY.
func    cam_s_rep_init
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    bl      save_regs
    bl      camera_reset
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lfs     f12, 0x190(r14)
    lfs     f13, 0x194(r14)
    lfs     f14, 0x198(r14)
    lfs     f15, 0x190(r15)
    lfs     f16, 0x194(r15)
    lfs     f17, 0x198(r15)
    fsubs   f1, f15, f12
    fsubs   f18, f17, f14
    fmuls   f1, f1, f1
    fmadds  f1, f18, f18, f1
    bl      sqrt_fast
    fmr     f18, f1
    fsubs   f19, f13, f16
    fabs    f19, f19
    lbz     r4, 0x38D(r12)
    lwz     r5, 0x3B8(r12)
    fcmpu   cr0, f18, f19
    bgt     .L_1C2F0
    ori     r5, r5, 0x4
    addr    r3, s_rep_views_above+24
    btst    r5, 1
    bne     .L_1C2EC
    addr    r3, s_rep_views_above
.L_1C2EC:
    b       .L_1C30C
.L_1C2F0:
    ori     r5, r5, 0x8
    addr    r3, s_rep_views_beside+24
    btst    r5, 1
    bne     .L_1C30C
    addr    r3, s_rep_views_beside
.L_1C30C:
    cmpwi   r4, 9
    blt     .L_1C318
    li      r4, 1
.L_1C318:
    stb     r4, 0x38D(r12)
    stw     r5, 0x3B8(r12)
    mr      r17, r3
    li      r0, 8
    stb     r0, 0xE2(r12)                   # S_REPLAY
    lbz     r5, 0x38D(r12)
    addi    r5, r5, -1
    mulli   r5, r5, 24
    add     r17, r17, r5
    lfs     f12, 0(r17)
    stfs    f12, 0x3AC(r12)
    lfsu    f13, 4(r17)
    stfs    f13, 0x3B0(r12)
    lfsu    f14, 4(r17)
    stfs    f14, 0x3B4(r12)
    lwzu    r6, 4(r17)
    lwzu    r7, 4(r17)
    lhzu    r3, 4(r17)
    sth     r3, 0x29A(r12)
    lwzx    r18, r7, r12
    stw     r18, 0x3C4(r12)
    lwzx    r19, r6, r12
    lfs     f16, 0x190(r19)
    lfs     f17, 0x194(r19)
    lfs     f18, 0x198(r19)
    lfs     f5, 0x190(r18)
    lfs     f6, 0x194(r18)
    lfs     f7, 0x198(r18)
    fsubs   f1, f18, f7
    fsubs   f2, f16, f5
    bl      atan2_angle
    addi    r20, r3, 0
    bl      mtx_push
    bl      mtx_identity
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_translate
    addi    r3, r20, 0
    bl      mtx_rot_y
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_point
    fmr     f16, f1
    fmr     f17, f2
    fmr     f18, f3
    bl      mtx_pop
    getf    f1, s_rep_y_least_out           # 0.56
    fabs    f2, f16
    fabs    f3, f18
    getf    f4, s_rep_ring_edge             # 4.9
    fcmpu   cr0, f2, f4
    bgt     .L_1C408
    fcmpu   cr0, f3, f4
    bgt     .L_1C408
    getf    f1, s_rep_y_least               # 0.05
.L_1C408:
    fcmpu   cr0, f17, f1
    bgt     .L_1C414
    fmr     f17, f1
.L_1C414:
    stfs    f16, 0x10(r12)
    stfs    f17, 0x14(r12)
    stfs    f18, 0x18(r12)
    bl      cam_s_replay
    bl      restore_regs
    return

# Camera mode S_REPLAY: stays in place and keeps looking at the middle of the fighter the view is
# meant for.
func    cam_s_replay
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    bl      save_regs
    lwz     r5, 0x3C4(r12)
    lfs     f16, 0x94(r5)
    lfs     f18, 0x9C(r5)
    lfs     f17, 0x98(r5)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    lfs     f12, 0x10(r12)
    lfs     f13, 0x14(r12)
    lfs     f14, 0x18(r12)
    bl      vec_to_yaw_pitch
    sth     r10, 0xC(r12)
    sth     r9, 0xA(r12)
    bl      restore_regs
    return

# Camera mode SR2GAME_INIT: takes the camera back to the place and direction it had before the
# short replay and goes to mode GAME.
func    cam_sr_to_game_init
    enter
    bl      camera_reset
    lfs     f1, 0x394(r12)
    lfs     f2, 0x398(r12)
    lfs     f3, 0x39C(r12)
    lhz     r3, 0x390(r12)
    stfs    f1, 0x10(r12)
    stfs    f2, 0x14(r12)
    stfs    f3, 0x18(r12)
    sth     r3, 0xC(r12)
    li      r0, 6
    stb     r0, 0xE2(r12)                   # GAME
    leave
    b       cam_game

# Camera mode VIC_INIT: starts the winner's track at its first frame and goes to mode VICTORY.
func    cam_vic_init
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    bl      camera_reset
    li      r3, 0
    sth     r3, 0x3EC(r12)
    li      r0, 15
    stb     r0, 0xE2(r12)                   # VICTORY
    bl      cam_victory
    return

# Camera mode VICTORY: goes along the track for the winner's pose, by fighter and pose in
# victory_camera_tracks, or along tetsuzan_camera_track when tetsuzan_finish is 2.
func    cam_victory
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getw    r5, winner_player
    lbz     r3, 0xB8(r5)
    mulli   r3, r3, 204
    addr    r4, victory_camera_tracks
    add     r4, r4, r3
    lbz     r3, 0x5DD4(r5)
    mulli   r3, r3, 68
    add     r3, r4, r3
    getb    r4, tetsuzan_finish
    cmpwi   r4, 2
    bne     .L_1C5BC
    addr    r3, tetsuzan_camera_track
.L_1C5BC:
    lhz     r4, 0x3EC(r12)
    bl      camera_track_at_fighter
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    sth     r17, 0x29A(r12)
    sth     r18, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    lhz     r3, 0x3EC(r12)
    addi    r3, r3, 1
    sth     r3, 0x3EC(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Camera mode REP_INIT: works out direction and middle of the line between two points of its
# record and goes to mode REPLAY.
func    cam_rep_init
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      camera_reset
    lfs     f7, 0x300(r12)
    lfs     f2, 0x304(r12)
    lfs     f3, 0x308(r12)
    lfs     f4, 0x30C(r12)
    lfs     f5, 0x310(r12)
    lfs     f6, 0x314(r12)
    fsubs   f1, f3, f6
    fsubs   f2, f7, f4
    bl      atan2_angle
    addi    r10, r3, 0
    sth     r10, 0x326(r12)
    lfs     f8, FLT_HALF(0)
    fadds   f12, f7, f4
    fmuls   f12, f12, f8
    fadds   f13, f2, f5
    fmuls   f13, f13, f8
    fadds   f14, f3, f6
    fmuls   f14, f14, f8
    stfs    f12, 0x318(r12)
    stfs    f13, 0x31C(r12)
    stfs    f14, 0x320(r12)
    bl      cam_replay
    li      r0, 11
    stb     r0, 0xE2(r12)                   # REPLAY
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Camera mode REPLAY: looks from 4.72, 3.5, 4.72, high above a corner, at the middle between the
# fighters; or, when a fighter has lost and 0x5DD2 of the record is 5 or 11, at that fighter from
# the winner's place.
func    cam_replay
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    push    r14, r15
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lwz     r3, 0(r14)
    btst    r3, 26                          # lost
    bne     .L_1C7B8
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
    lwz     r3, 0(r14)
    btst    r3, 26                          # lost
    beq     .L_1C8CC
.L_1C7B8:
    lbz     r3, 0x5DD2(r14)
    cmpwi   r3, 5
    beq     .L_1C7CC
    cmpwi   r3, 11
    bne     .L_1C8CC
.L_1C7CC:
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1C7EC
    btst    r2, 22                          # kamae
    bne     .L_1C7F8
    btst    r2, 18                          # guard
    bne     .L_1C7F8
    b       .L_1C7F8
.L_1C7EC:
    lfs     f16, 0x94(r14)
    lfs     f18, 0x9C(r14)
    b       .L_1C800
.L_1C7F8:
    lfs     f16, 0x10(r14)
    lfs     f18, 0x18(r14)
.L_1C800:
    btst    r2, 15                          # down_pose
    bne     .L_1C830
    btst    r2, 17                          # down
    bne     .L_1C830
    btst    r2, 13                          # nage
    bne     .L_1C830
    btst    r2, 12                          # nagerare
    bne     .L_1C830
    btst    r2, 19                          # jump
    bne     .L_1C830
    btst    r2, 27                          # air
    beq     .L_1C838
.L_1C830:
    lfs     f17, 0x98(r14)
    b       .L_1C844
.L_1C838:
    lfs     f17, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
.L_1C844:
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1C864
    btst    r2, 22                          # kamae
    bne     .L_1C870
    btst    r2, 18                          # guard
    bne     .L_1C870
    b       .L_1C870
.L_1C864:
    lfs     f12, 0x94(r15)
    lfs     f14, 0x9C(r15)
    b       .L_1C878
.L_1C870:
    lfs     f12, 0x10(r15)
    lfs     f14, 0x18(r15)
.L_1C878:
    btst    r2, 15                          # down_pose
    bne     .L_1C8A8
    btst    r2, 17                          # down
    bne     .L_1C8A8
    btst    r2, 13                          # nage
    bne     .L_1C8A8
    btst    r2, 12                          # nagerare
    bne     .L_1C8A8
    btst    r2, 19                          # jump
    bne     .L_1C8A8
    btst    r2, 27                          # air
    beq     .L_1C8B0
.L_1C8A8:
    lfs     f13, 0x98(r15)
    b       .L_1C8BC
.L_1C8B0:
    lfs     f13, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f13, f13, f2
.L_1C8BC:
    lfs     f12, 0x10(r12)
    lfs     f13, 0x14(r12)
    lfs     f14, 0x18(r12)
    b       .L_1CA14
.L_1C8CC:
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1C8EC
    btst    r2, 22                          # kamae
    bne     .L_1C8F8
    btst    r2, 18                          # guard
    bne     .L_1C8F8
    b       .L_1C8F8
.L_1C8EC:
    lfs     f12, 0x94(r14)
    lfs     f14, 0x9C(r14)
    b       .L_1C900
.L_1C8F8:
    lfs     f12, 0x10(r14)
    lfs     f14, 0x18(r14)
.L_1C900:
    btst    r2, 15                          # down_pose
    bne     .L_1C930
    btst    r2, 17                          # down
    bne     .L_1C930
    btst    r2, 13                          # nage
    bne     .L_1C930
    btst    r2, 12                          # nagerare
    bne     .L_1C930
    btst    r2, 19                          # jump
    bne     .L_1C930
    btst    r2, 27                          # air
    beq     .L_1C938
.L_1C930:
    lfs     f13, 0x98(r14)
    b       .L_1C944
.L_1C938:
    lfs     f13, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f13, f13, f2
.L_1C944:
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1C964
    btst    r2, 22                          # kamae
    bne     .L_1C970
    btst    r2, 18                          # guard
    bne     .L_1C970
    b       .L_1C970
.L_1C964:
    lfs     f15, 0x94(r15)
    lfs     f17, 0x9C(r15)
    b       .L_1C978
.L_1C970:
    lfs     f15, 0x10(r15)
    lfs     f17, 0x18(r15)
.L_1C978:
    btst    r2, 15                          # down_pose
    bne     .L_1C9A8
    btst    r2, 17                          # down
    bne     .L_1C9A8
    btst    r2, 13                          # nage
    bne     .L_1C9A8
    btst    r2, 12                          # nagerare
    bne     .L_1C9A8
    btst    r2, 19                          # jump
    bne     .L_1C9A8
    btst    r2, 27                          # air
    beq     .L_1C9B0
.L_1C9A8:
    lfs     f16, 0x98(r15)
    b       .L_1C9BC
.L_1C9B0:
    lfs     f16, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f16, f16, f2
.L_1C9BC:
    lfs     f8, FLT_HALF(0)
    fadd    f5, f12, f15
    fmuls   f5, f5, f8
    fadd    f6, f13, f16
    fmuls   f6, f6, f8
    fadd    f7, f14, f17
    fmuls   f7, f7, f8
    stfs    f5, 0x58(r12)
    stfs    f6, 0x5C(r12)
    stfs    f7, 0x60(r12)
    fmr     f16, f5
    fmr     f17, f6
    fmr     f18, f7
    getf    f12, cam_replay_x               # 4.72
    getf    f13, cam_replay_y               # 3.5
    getf    f14, cam_replay_z               # 4.72
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
.L_1CA14:
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    pop     r14, r15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Puts the roll of both cameras back to 0 and their view angle to 45 degrees.
func    camera_reset
    push    r3
    getw    r3, camera_ptr
    li      r0, 0
    sth     r0, 0xE(r3)
    sth     r0, 0x414(r3)
    li      r0, 0x2000
    sth     r0, 0x29A(r3)
    sth     r0, 0x416(r3)
    pop     r3
    blr

# Camera mode SET_INIT: starts the scene before a fight at its first frame and goes to mode SET.
func    cam_set_init
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    bl      camera_reset
    li      r3, 0
    sth     r3, 0x3EC(r12)
    li      r0, 3
    stb     r0, 0xE2(r12)                   # SET
    bl      cam_set
    return

# Camera mode SET, the scene before a fight: the first camera goes along a track around player 1,
# the second one around player 2, chosen by fighter and pose (opening_camera_tracks). When player
# 1 plays alone, the second becomes the first, so that the opponent is seen. With one player and
# opening_stage_view set, it is the stage's own track (stage_camera_tracks) instead.
func    cam_set
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getb    r3, who_plays
    cmpwi   r3, 3
    beq     .L_1CBC8
    getb    r3, bonus_stg_flag
    cmpwi   r3, 0
    bne     .L_1CBC8
    getb    r3, opening_stage_view
    cmpwi   r3, 0
    beq     .L_1CBC8
    getb    r4, stage_no
    addr    r5, stage_camera_tracks
    slwi    r4, r4, 2
    lwzx    r3, r4, r5
    cmpwi   r3, 0
    bne     .L_1CB90
    addr    r3, default_stage_track
.L_1CB90:
    lhz     r4, 0x3EC(r12)
    bl      camera_track_sample
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    sth     r17, 0x29A(r12)
    sth     r18, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    b       .L_1CD84
.L_1CBC8:
    getw    r5, player0_ptr
    lbz     r3, 0xB8(r5)
    mulli   r3, r3, 204
    addr    r4, opening_camera_tracks
    add     r4, r4, r3
    lbz     r3, 0x5DD4(r5)
    cmpwi   r3, 3
    bne     .L_1CBFC
    addr    r3, opening_camera_track_3
    b       .L_1CC04
.L_1CBFC:
    mulli   r3, r3, 68
    add     r3, r4, r3
.L_1CC04:
    lhz     r4, 0x3EC(r12)
    bl      camera_track_at_fighter
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    sth     r17, 0x29A(r12)
    sth     r18, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    getw    r5, player1_ptr
    lbz     r3, 0xB8(r5)
    mulli   r3, r3, 204
    addr    r4, opening_camera_tracks
    add     r4, r4, r3
    lbz     r3, 0x5DD4(r5)
    cmpwi   r3, 3
    bne     .L_1CC6C
    addr    r3, opening_camera_track_3
    b       .L_1CC74
.L_1CC6C:
    mulli   r3, r3, 68
    add     r3, r4, r3
.L_1CC74:
    lhz     r4, 0x3EC(r12)
    bl      camera_track_sample
    push    r17
    lfs     f1, 0x10(r5)
    lfs     f2, 0x14(r5)
    lfs     f3, 0x18(r5)
    lhz     r17, 0xC(r5)
    bl      mtx_push
    bl      mtx_identity
    bl      mtx_translate
    neg     r3, r17
    bl      mtx_rot_y
    pop     r17
    fneg    f12, f12
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_mul_point
    fmr     f16, f1
    fmr     f17, f2
    fmr     f18, f3
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      mtx_pop
    stfs    f12, 0x3F0(r12)
    stfs    f13, 0x3F4(r12)
    stfs    f14, 0x3F8(r12)
    stfs    f16, 0x3FC(r12)
    stfs    f17, 0x400(r12)
    stfs    f18, 0x404(r12)
    sth     r17, 0x416(r12)
    sth     r18, 0x414(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0x410(r12)
    sth     r10, 0x412(r12)
    getb    r3, who_plays
    cmpwi   r3, 3
    beq     .L_1CD84
    cmpwi   r3, 1
    bne     .L_1CD84
    lfs     f1, 0x3F0(r12)
    lfs     f2, 0x3F4(r12)
    lfs     f3, 0x3F8(r12)
    lfs     f5, 0x3FC(r12)
    lfs     f6, 0x400(r12)
    lfs     f7, 0x404(r12)
    lhz     r3, 0x416(r12)
    lhz     r4, 0x414(r12)
    lhz     r5, 0x410(r12)
    lhz     r6, 0x412(r12)
    stfs    f1, 0x10(r12)
    stfs    f2, 0x14(r12)
    stfs    f3, 0x18(r12)
    stfs    f5, 0x58(r12)
    stfs    f6, 0x5C(r12)
    stfs    f7, 0x60(r12)
    sth     r3, 0x29A(r12)
    sth     r4, 0xE(r12)
    sth     r5, 0xA(r12)
    sth     r6, 0xC(r12)
.L_1CD84:
    lhz     r3, 0x3EC(r12)
    addi    r3, r3, 1
    sth     r3, 0x3EC(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Like camera_track_sample, for a track that is meant from where the fighter r5 stands: moves and
# turns it there, mirrored if the fighter is.
func    camera_track_at_fighter
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    stw     r5, 0xC(r1)
    bl      camera_track_sample
    push    r17
    lwz     r3, 0(r5)
    btst    r3, 25
    beq     .L_1CE0C
    fneg    f16, f16
    fneg    f12, f12
.L_1CE0C:
    lfs     f1, 0x10(r5)
    lfs     f2, 0x14(r5)
    lfs     f3, 0x18(r5)
    lhz     r17, 0xC(r5)
    bl      mtx_push
    bl      mtx_identity
    bl      mtx_translate
    neg     r3, r17
    bl      mtx_rot_y
    pop     r17
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_mul_point
    fmr     f16, f1
    fmr     f17, f2
    fmr     f18, f3
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      mtx_pop
    lwz     r5, 0xC(r1)
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    return

# Camera mode SET2GAME: passes from the scene before the fight to the fight camera without a jump,
# starting 1.3 away from the point last looked at, and goes to mode GAME.
func    cam_set_to_game
    enter
    bl      camera_reset
    getf    f4, D_111588                    # 2.4142
    stfs    f4, 0xA8(r12)
    getf    f1, D_11158C                    # 0.7
    stfs    f1, 0x2B0(r12)
    lfs     f1, 0x58(r12)
    lfs     f2, 0x5C(r12)
    lfs     f3, 0x60(r12)
    stfs    f1, 0x2A4(r12)
    stfs    f2, 0x2A8(r12)
    stfs    f3, 0x2AC(r12)
    stfs    f1, 0x58(r12)
    stfs    f2, 0x5C(r12)
    stfs    f3, 0x60(r12)
    getf    f1, cam_set_to_game_dist        # 1.3
    stfs    f1, 0x2CC(r12)
    li      r3, 0
    stb     r3, 0x378(r12)
    sth     r3, 0x374(r12)
    li      r0, 6
    stb     r0, 0xE2(r12)                   # GAME
    bl      cam_game
    return

# Camera mode LOSE_INIT: looks from the loser's place, 0.1 above the ground, up at the winner,
# with a wide view angle of 90 degrees and tilted by 42. Then goes to mode FIX, so that it stays
# there.
func    cam_lose_init
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      camera_reset
    getw    r4, winner_player
    getw    r5, loser_player
    lwz     r2, 0x6C(r4)
    btst    r2, 26                          # move
    bne     .L_1CF88
    btst    r2, 22                          # kamae
    bne     .L_1CF94
    btst    r2, 18                          # guard
    bne     .L_1CF94
    b       .L_1CF94
.L_1CF88:
    lfs     f16, 0x94(r4)
    lfs     f18, 0x9C(r4)
    b       .L_1CF9C
.L_1CF94:
    lfs     f16, 0x10(r4)
    lfs     f18, 0x18(r4)
.L_1CF9C:
    btst    r2, 15                          # down_pose
    bne     .L_1CFCC
    btst    r2, 17                          # down
    bne     .L_1CFCC
    btst    r2, 13                          # nage
    bne     .L_1CFCC
    btst    r2, 12                          # nagerare
    bne     .L_1CFCC
    btst    r2, 19                          # jump
    bne     .L_1CFCC
    btst    r2, 27                          # air
    beq     .L_1CFD4
.L_1CFCC:
    lfs     f17, 0x98(r4)
    b       .L_1CFE0
.L_1CFD4:
    lfs     f17, 0x14(r4)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
.L_1CFE0:
    lwz     r2, 0x6C(r5)
    btst    r2, 26                          # move
    bne     .L_1D000
    btst    r2, 22                          # kamae
    bne     .L_1D00C
    btst    r2, 18                          # guard
    bne     .L_1D00C
    b       .L_1D00C
.L_1D000:
    lfs     f12, 0x94(r5)
    lfs     f14, 0x9C(r5)
    b       .L_1D014
.L_1D00C:
    lfs     f12, 0x10(r5)
    lfs     f14, 0x18(r5)
.L_1D014:
    btst    r2, 15                          # down_pose
    bne     .L_1D044
    btst    r2, 17                          # down
    bne     .L_1D044
    btst    r2, 13                          # nage
    bne     .L_1D044
    btst    r2, 12                          # nagerare
    bne     .L_1D044
    btst    r2, 19                          # jump
    bne     .L_1D044
    btst    r2, 27                          # air
    beq     .L_1D04C
.L_1D044:
    lfs     f13, 0x98(r5)
    b       .L_1D058
.L_1D04C:
    lfs     f13, 0x14(r5)
    lfs     f2, FLT_1(0)
    fadds   f13, f13, f2
.L_1D058:
    lfs     f13, FLT_TENTH(0)
    lfs     f17, FLT_1(0)
    li      r3, 0x4000
    sth     r3, 0x29A(r12)
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    li      r3, 0x1E00
    sth     r3, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    li      r0, 0
    stb     r0, 0xE2(r12)                   # FIX
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    return

# Camera mode LOSE: turns the camera to the point it looks at.
func    cam_lose
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Camera mode SIC_INIT: starts the flight at its first frame and goes to mode SIC.
func    cam_sic_init
    enter
    bl      camera_reset
    li      r3, 0
    sth     r3, 0x3EC(r12)
    li      r0, 25
    stb     r0, 0xE2(r12)                   # SIC
    bl      cam_sic
    return

# Camera mode SIC: flies along track tower_flight_track, the one of the stage TOWER, moved by
# 219.494, -46.548, 375.332.
func    cam_sic
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    addr    r3, tower_flight_track
    lhz     r4, 0x3EC(r12)
    bl      camera_track_sample
    addi    r4, r4, 1
    sth     r4, 0x3EC(r12)
    getf    f1, cam_sic_shift_x             # 219.494
    getf    f2, cam_sic_shift_y             # -46.54846
    getf    f3, cam_sic_shift_z             # 375.332
    fadds   f12, f12, f1
    fadds   f13, f13, f2
    fadds   f14, f14, f3
    fadds   f16, f16, f1
    fadds   f17, f17, f2
    fadds   f18, f18, f3
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    sth     r17, 0x29A(r12)
    sth     r18, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Reads the camera track r3 at frame r4: returns the camera's place in f12 to f14, the point it
# looks at in f16 to f18, the view angle in r17 and the roll in r18.
func    camera_track_sample
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    stw     r5, 0xC(r1)
    lbz     r5, 0(r3)
    addi    r3, r3, 4
    cmpwi   r5, 0
    beq     .L_1D2D0
    bl      camera_track_smooth
    b       .L_1D2D4
.L_1D2D0:
    bl      camera_track_linear
.L_1D2D4:
    getw    r3, camera_ptr
    lfs     f12, 0x3CC(r3)
    lfs     f13, 0x3D0(r3)
    lfs     f14, 0x3D4(r3)
    lfs     f16, 0x3D8(r3)
    lfs     f17, 0x3DC(r3)
    lfs     f18, 0x3E0(r3)
    lhz     r17, 0x3E8(r3)
    lhz     r18, 0x3EA(r3)
    lwz     r5, 0xC(r1)
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    return

# Camera mode ADV_REP_INIT: starts at the first frame and goes to mode ADV_REPLAY.
func    cam_adv_rep_init
    enter
    bl      camera_reset
    li      r3, 0
    sth     r3, 0x3EC(r12)
    sth     r3, 0x384(r12)
    sth     r3, 0x385(r12)
    sth     r3, 0x386(r12)
    sth     r3, 0x388(r12)
    li      r0, 13
    stb     r0, 0xE2(r12)                   # ADV_REPLAY
    lfs     f1, FLT_0(0)
    stfs    f1, 0x58(r12)
    stfs    f1, 0x5C(r12)
    stfs    f1, 0x60(r12)
    bl      cam_adv_replay
    return

# Camera mode ADV_REPLAY, the replay in the attract mode: takes its place from track
# adv_replay_track and looks at the middle between the fighters, which it follows smoothly.
func    cam_adv_replay
    enter
    bl      save_regs
    lhz     r4, 0x3EC(r12)
    addr    r3, adv_replay_track
    lbz     r5, 0(r3)
    addi    r3, r3, 4
    cmpwi   r5, 0
    beq     .L_1D3A0
    bl      camera_track_smooth
    b       .L_1D3A4
.L_1D3A0:
    bl      camera_track_linear
.L_1D3A4:
    lhz     r3, 0x3EC(r12)
    addi    r3, r3, 1
    sth     r3, 0x3EC(r12)
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1D3D0
    btst    r2, 22                          # kamae
    bne     .L_1D3DC
    btst    r2, 18                          # guard
    bne     .L_1D3DC
    b       .L_1D3DC
.L_1D3D0:
    lfs     f12, 0x94(r14)
    lfs     f13, 0x9C(r14)
    b       .L_1D3E4
.L_1D3DC:
    lfs     f12, 0x10(r14)
    lfs     f13, 0x18(r14)
.L_1D3E4:
    btst    r2, 15                          # down_pose
    bne     .L_1D414
    btst    r2, 17                          # down
    bne     .L_1D414
    btst    r2, 13                          # nage
    bne     .L_1D414
    btst    r2, 12                          # nagerare
    bne     .L_1D414
    btst    r2, 19                          # jump
    bne     .L_1D414
    btst    r2, 27                          # air
    beq     .L_1D41C
.L_1D414:
    lfs     f17, 0x98(r14)
    b       .L_1D428
.L_1D41C:
    lfs     f17, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
.L_1D428:
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1D448
    btst    r2, 22                          # kamae
    bne     .L_1D454
    btst    r2, 18                          # guard
    bne     .L_1D454
    b       .L_1D454
.L_1D448:
    lfs     f14, 0x94(r15)
    lfs     f15, 0x9C(r15)
    b       .L_1D45C
.L_1D454:
    lfs     f14, 0x10(r15)
    lfs     f15, 0x18(r15)
.L_1D45C:
    btst    r2, 15                          # down_pose
    bne     .L_1D48C
    btst    r2, 17                          # down
    bne     .L_1D48C
    btst    r2, 13                          # nage
    bne     .L_1D48C
    btst    r2, 12                          # nagerare
    bne     .L_1D48C
    btst    r2, 19                          # jump
    bne     .L_1D48C
    btst    r2, 27                          # air
    beq     .L_1D494
.L_1D48C:
    lfs     f1, 0x98(r15)
    b       .L_1D4A0
.L_1D494:
    lfs     f1, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f1, f1, f2
.L_1D4A0:
    lfs     f8, FLT_HALF(0)
    fadd    f16, f12, f14
    fmuls   f16, f16, f8
    fadd    f18, f13, f15
    fmuls   f18, f18, f8
    lfs     f12, 0x3CC(r12)
    lfs     f13, 0x3D0(r12)
    lfs     f14, 0x3D4(r12)
    stfs    f16, 0x2A4(r12)
    stfs    f17, 0x2A8(r12)
    stfs    f18, 0x2AC(r12)
    lfs     f5, 0x58(r12)
    lfs     f6, 0x5C(r12)
    lfs     f7, 0x60(r12)
    fsubs   f1, f16, f5
    fsubs   f2, f17, f6
    fsubs   f3, f18, f7
    getf    f4, D_1115A0                    # 0.12
    getf    f8, cam_adv_near                # 2.0
    fcmpu   cr0, f19, f8
    bgt     .L_1D508
    getf    f4, cam_adv_rate_near           # 0.07
    b       .L_1D544
.L_1D508:
    getf    f8, cam_adv_far                 # 5.0
    fmr     f4, f19
    fcmpu   cr0, f19, f8
    ble     .L_1D520
    fmr     f4, f8
.L_1D520:
    getf    f8, cam_adv_near_again          # 2.0
    fsubs   f4, f4, f8
    getf    f8, cam_adv_rate_slope          # 0.31
    fmuls   f4, f4, f8
    getf    f8, cam_adv_rate_least          # 0.07
    fadds   f4, f4, f8
.L_1D544:
    fmuls   f1, f1, f4
    fmuls   f2, f2, f4
    fmuls   f3, f3, f4
    fadds   f16, f5, f1
    fadds   f17, f6, f2
    fadds   f18, f7, f3
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    lhz     r3, 0x3E8(r12)
    sth     r3, 0x29A(r12)
    lhz     r3, 0x3EA(r12)
    sth     r3, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    bl      restore_regs
    return

# Camera mode SUPER_KO_INIT: starts the track of the picture that follows a super K.O. at its
# first frame and goes to mode SUPER_KO.
func    cam_super_ko_init
    enter
    stw     r16, 4(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      camera_reset
    li      r3, 0
    sth     r3, 0x3EC(r12)
    bl      cam_super_ko
    li      r0, 27
    stb     r0, 0xE2(r12)                   # SUPER_KO
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r16, 4(r1)
    return

# Camera mode SUPER_KO: the first camera goes on as in the fight, for the fighters, and the second
# one, for the picture behind them, follows its track in sko_camera_tracks.
func    cam_super_ko
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      cam_game
    getb    r4, sko_camera_track
    slwi    r4, r4, 2
    addr    r5, sko_camera_tracks
    lwzx    r3, r4, r5
    lhz     r4, 0x3EC(r12)
    bl      camera_track_sample
    addi    r4, r4, 1
    sth     r4, 0x3EC(r12)
    stfs    f12, 0x3F0(r12)
    stfs    f13, 0x3F4(r12)
    stfs    f14, 0x3F8(r12)
    stfs    f16, 0x3FC(r12)
    stfs    f17, 0x400(r12)
    stfs    f18, 0x404(r12)
    sth     r17, 0x416(r12)
    sth     r18, 0x414(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0x410(r12)
    sth     r10, 0x412(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Camera mode DEMO_INIT: goes to the first frame of the scene's track and to mode DEMO.
func    cam_demo_init
    enter
    stw     r16, 4(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      camera_reset
    bl      cam_demo
    li      r0, 29
    stb     r0, 0xE2(r12)                   # DEMO
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r16, 4(r1)
    return

# Camera mode DEMO: goes along the track of the demo's scene (demo_track) by its frame counter
# demo_frame, raised by demo_height.
func    cam_demo
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getw    r3, demo_track
    geth    r4, demo_frame
    addi    r4, r4, -1
    bl      camera_track_sample
    addi    r4, r4, 1
    sth     r4, 0x3EC(r12)
    getf    f8, demo_height
    fadds   f13, f13, f8
    fadds   f17, f17, f8
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    sth     r17, 0x29A(r12)
    sth     r18, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Camera mode NAGE_CAM_INIT: takes the track for a throw out of nage_camera_tracks, the mirrored
# one if need be, and goes to mode NAGE_CAMERA.
func    cam_nage_init
    enter
    bl      save_regs
    bl      camera_reset
    li      r0, 31
    stb     r0, 0xE2(r12)                   # NAGE_CAMERA
    li      r10, 0
    lbz     r4, 0x378(r12)
    addr    r5, nage_camera_tracks
    slwi    r4, r4, 2
    lwzx    r3, r4, r5
    lwz     r5, 0x380(r12)
    lwz     r4, 0(r5)
    btst    r4, 30
    beq     .L_1D8C4
    ori     r10, r10, 0x2
.L_1D8C4:
    btst    r4, 25
    beq     .L_1D8D0
    xori    r10, r10, 0x2
.L_1D8D0:
    sth     r10, 0x37A(r12)
    bl      cam_nage
    bl      restore_regs
    return

# Camera mode NAGE_CAMERA: goes along the track of the throw, relative to the fighter who throws,
# from frame 0x37C to 0x374 of the record, then goes to the mode noted at 0x379.
func    cam_nage
    enter
    bl      save_regs
    lbz     r4, 0x378(r12)
    addr    r5, nage_camera_tracks
    slwi    r4, r4, 2
    lwzx    r3, r4, r5
    lhz     r4, 0x37A(r12)
    btst    r4, 1
    beq     .L_1D920
    addi    r3, r3, 68
.L_1D920:
    lwz     r5, 0x380(r12)
    lhz     r4, 0x37C(r12)
    bl      camera_track_at_fighter
    addi    r4, r4, 1
    sth     r4, 0x37C(r12)
    lhz     r3, 0x374(r12)
    cmpw    r4, r3
    blt     .L_1D948
    lbz     r3, 0x379(r12)
    stb     r3, 0xE2(r12)
.L_1D948:
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    sth     r17, 0x29A(r12)
    sth     r18, 0xE(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    bl      restore_regs
    return

# Camera mode PROTO1_INIT, a trial: puts roll and view angle back and goes to mode PROTO1.
func    cam_proto1_init
    enter
    bl      camera_reset
    bl      cam_proto1
    li      r0, 37
    stb     r0, 0xE2(r12)                   # PROTO1
    return

# Camera mode PROTO1, a trial: looks over the shoulder of the fighter r14, from 3.0 behind and
# 1.65 above the third body part, at the same part of the opponent.
func    cam_proto1
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    push    r16, r17, r18
    bl      mtx_push
    bl      mtx_identity
    li      r4, 3
    mulli   r5, r4, 48
    addi    r6, r14, 0x6338
    add     r6, r6, r5
    lfs     f29, 0x24(r6)
    lfs     f30, 0x28(r6)
    lfs     f31, 0x2C(r6)
    getf    f8, cam_proto1_behind           # -3.0
    fmadds  f12, f26, f8, f29
    fmadds  f13, f27, f8, f30
    fmadds  f14, f28, f8, f31
    bl      mtx_pop
    getf    f8, cam_proto1_above            # 1.65
    fadds   f13, f13, f8
    bl      mtx_push
    bl      mtx_identity
    li      r4, 3
    mulli   r5, r4, 48
    addi    r6, r15, 0x6338
    add     r6, r6, r5
    lfs     f29, 0x24(r6)
    lfs     f30, 0x28(r6)
    lfs     f31, 0x2C(r6)
    lfs     f8, FLT_0(0)
    fmadds  f16, f23, f8, f29
    fmadds  f17, f24, f8, f30
    fmadds  f18, f25, f8, f31
    bl      mtx_pop
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    pop     r16, r17, r18
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Camera mode PROTO2_INIT: chooses by chance a place, an angle and whom to look at later, and goes
# to mode PROTO2. Used for the replay and the winner's pose. The index into the angles
# proto2_angles is shifted by 16 bits instead of 1, a mistake of the original.
func    cam_proto2_init
    enter
    bl      save_regs
    bl      camera_reset
    bl      rand_next
    andi.   r3, r3, 0x3
    stb     r3, 0x338(r12)
    addr    r4, proto2_starts
    mulli   r3, r3, 12
    add     r3, r3, r4
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    stfs    f1, 0x10(r12)
    stfs    f2, 0x14(r12)
    stfs    f3, 0x18(r12)
    bl      rand_next
    andi.   r3, r3, 0x3
    addr    r4, proto2_angles
    slwi    r3, r3, 16
    add     r3, r3, r4
    lhz     r4, 0(r3)
    sth     r4, 0x33A(r12)
    li      r3, 0x2400
    sth     r3, 0x29A(r12)
    lfs     f1, FLT_0(0)
    stfs    f1, 0x58(r12)
    stfs    f1, 0x5C(r12)
    stfs    f1, 0x60(r12)
    bl      rand_next
    andi.   r3, r3, 0x3
    stb     r3, 0x339(r12)
    bl      cam_proto2
    li      r0, 39
    stb     r0, 0xE2(r12)                   # PROTO2
    bl      restore_regs
    return

# Like fight_camera_focus, for camera mode PROTO2.
func    proto2_focus
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1DB94
    btst    r2, 22                          # kamae
    bne     .L_1DBA0
    btst    r2, 18                          # guard
    bne     .L_1DBA0
    b       .L_1DBA0
.L_1DB94:
    lfs     f12, 0x94(r14)
    lfs     f13, 0x9C(r14)
    b       .L_1DBA8
.L_1DBA0:
    lfs     f12, 0x10(r14)
    lfs     f13, 0x18(r14)
.L_1DBA8:
    btst    r2, 15                          # down_pose
    bne     .L_1DBD8
    btst    r2, 17                          # down
    bne     .L_1DBD8
    btst    r2, 13                          # nage
    bne     .L_1DBD8
    btst    r2, 12                          # nagerare
    bne     .L_1DBD8
    btst    r2, 19                          # jump
    bne     .L_1DBD8
    btst    r2, 27                          # air
    beq     .L_1DBE0
.L_1DBD8:
    lfs     f17, 0x98(r14)
    b       .L_1DBEC
.L_1DBE0:
    lfs     f17, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
.L_1DBEC:
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1DC0C
    btst    r2, 22                          # kamae
    bne     .L_1DC18
    btst    r2, 18                          # guard
    bne     .L_1DC18
    b       .L_1DC18
.L_1DC0C:
    lfs     f14, 0x94(r15)
    lfs     f15, 0x9C(r15)
    b       .L_1DC20
.L_1DC18:
    lfs     f14, 0x10(r15)
    lfs     f15, 0x18(r15)
.L_1DC20:
    btst    r2, 15                          # down_pose
    bne     .L_1DC50
    btst    r2, 17                          # down
    bne     .L_1DC50
    btst    r2, 13                          # nage
    bne     .L_1DC50
    btst    r2, 12                          # nagerare
    bne     .L_1DC50
    btst    r2, 19                          # jump
    bne     .L_1DC50
    btst    r2, 27                          # air
    beq     .L_1DC58
.L_1DC50:
    lfs     f16, 0x98(r15)
    b       .L_1DC64
.L_1DC58:
    lfs     f16, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f16, f16, f2
.L_1DC64:
    fsub    f2, f17, f16
    fsel    f17, f2, f17, f16
    lfs     f1, 0x54(r12)
    fmuls   f17, f17, f1
    fsubs   f1, f14, f12
    fsubs   f19, f15, f13
    fmuls   f1, f1, f1
    fmadds  f1, f19, f19, f1
    bl      sqrt_fast
    fmr     f19, f1
    fsub    f1, f19, f17
    fsel    f19, f1, f19, f17
    fsubs   f1, f13, f15
    fsubs   f2, f12, f14
    bl      atan2_angle
    addi    r17, r3, 0
    addi    r17, r17, 0x4000
    lfs     f1, FLT_1(0)
    fcmpu   cr0, f19, f1
    bgt     .L_1DCB8
    fmr     f19, f1
.L_1DCB8:
    getf    f1, proto2_room_least           # 2.0
    fcmpu   cr0, f19, f1
    bgt     .L_1DCCC
    fmr     f19, f1
.L_1DCCC:
    getf    f1, proto2_room_most            # 15.0
    fcmpu   cr0, f19, f1
    ble     .L_1DCE0
    fmr     f19, f1
.L_1DCE0:
    lfs     f8, FLT_HALF(0)
    fadd    f16, f12, f14
    fmuls   f16, f16, f8
    fadd    f18, f13, f15
    fmuls   f18, f18, f8
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Like fight_camera_turn, for camera mode PROTO2.
func    proto2_turn
    enter
    lha     r3, 0xC(r12)
    subf    r3, r17, r3
    addi    r3, r3, 0x1000
    btst    r3, 15
    beq     .L_1DD30
    xori    r17, r17, 0x8000
.L_1DD30:
    lhz     r4, 0xC(r12)
    slwi    r3, r17, 16
    slwi    r4, r4, 16
    subf    r3, r4, r3
    li      r5, 16
    divw    r3, r3, r5
    add     r17, r3, r4
    srwi    r17, r17, 16
    return

# Camera mode PROTO2: like the fight camera, but slower and from the place chosen by chance. Once
# a fighter has lost, it turns to that one if 0x339 of its record is 1 or 0x5DD2 of the fighter's
# record is 5, 6 or 11.
func    cam_proto2
    enter
    bl      save_regs
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lwz     r3, 0(r14)
    btst    r3, 26                          # lost
    bne     .L_1DDA4
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
    lwz     r3, 0(r14)
    btst    r3, 26                          # lost
    beq     .L_1DF90
    # The loser is looked at if 0x339 is 1 or the loser's 0x5DD2 is 5, 6 or 11.
.L_1DDA4:
    lbz     r3, 0x339(r12)
    cmpwi   r3, 1
    beq     .L_1DDCC
    lbz     r3, 0x5DD2(r14)
    cmpwi   r3, 5
    cmpwi   cr1, r3, 11
    cmpwi   cr2, r3, 6
    beq     .L_1DDCC
    beq     cr1, .L_1DDCC
    bne     cr2, .L_1DF90
    # The place of the body while the fighter moves, else the fighter's own.
.L_1DDCC:
    lwz     r2, 0x6C(r14)
    btst    r2, 26                          # move
    bne     .L_1DDEC
    btst    r2, 22                          # kamae
    bne     .L_1DDF8
    btst    r2, 18                          # guard
    bne     .L_1DDF8
    b       .L_1DDF8
.L_1DDEC:
    lfs     f16, 0x94(r14)
    lfs     f18, 0x9C(r14)
    b       .L_1DE00
.L_1DDF8:
    lfs     f16, 0x10(r14)
    lfs     f18, 0x18(r14)
    # Picks its height.
.L_1DE00:
    btst    r2, 15                          # down_pose
    bne     .L_1DE30
    btst    r2, 17                          # down
    bne     .L_1DE30
    btst    r2, 13                          # nage
    bne     .L_1DE30
    btst    r2, 12                          # nagerare
    bne     .L_1DE30
    btst    r2, 19                          # jump
    bne     .L_1DE30
    btst    r2, 27                          # air
    beq     .L_1DE38
.L_1DE30:
    lfs     f17, 0x98(r14)
    b       .L_1DE44
.L_1DE38:
    lfs     f17, 0x14(r14)
    lfs     f2, FLT_1(0)
    fadds   f17, f17, f2
    # At least -2.0 high. The point looked at goes 0.23 of the way there.
.L_1DE44:
    getf    f1, proto2_aim_y_least          # -2.0
    fcmpu   cr0, f17, f1
    bgt     .L_1DE58
    fmr     f17, f1
.L_1DE58:
    getf    f1, proto2_aim_rate             # 0.23
    lfs     f5, 0x58(r12)
    lfs     f6, 0x5C(r12)
    lfs     f7, 0x60(r12)
    fsubs   f16, f16, f5
    fsubs   f17, f17, f6
    fsubs   f18, f18, f7
    fmuls   f16, f16, f1
    fmuls   f17, f17, f1
    fmuls   f18, f18, f1
    fadds   f16, f16, f5
    fadds   f17, f17, f6
    fadds   f18, f18, f7
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    lwz     r2, 0x6C(r15)
    btst    r2, 26                          # move
    bne     .L_1DEBC
    btst    r2, 22                          # kamae
    bne     .L_1DEC8
    btst    r2, 18                          # guard
    bne     .L_1DEC8
    b       .L_1DEC8
    # Picks the opponent's focus point the same way.
.L_1DEBC:
    lfs     f12, 0x94(r15)
    lfs     f14, 0x9C(r15)
    b       .L_1DED0
.L_1DEC8:
    lfs     f12, 0x10(r15)
    lfs     f14, 0x18(r15)
.L_1DED0:
    btst    r2, 15                          # down_pose
    bne     .L_1DF00
    btst    r2, 17                          # down
    bne     .L_1DF00
    btst    r2, 13                          # nage
    bne     .L_1DF00
    btst    r2, 12                          # nagerare
    bne     .L_1DF00
    btst    r2, 19                          # jump
    bne     .L_1DF00
    btst    r2, 27                          # air
    beq     .L_1DF08
.L_1DF00:
    lfs     f13, 0x98(r15)
    b       .L_1DF14
.L_1DF08:
    lfs     f13, 0x14(r15)
    lfs     f2, FLT_1(0)
    fadds   f13, f13, f2
    # Turns toward the opponent and transforms a table point.
.L_1DF14:
    fsubs   f1, f14, f18
    fsubs   f2, f12, f16
    bl      atan2_angle
    addi    r17, r3, 0
    bl      mtx_push
    bl      mtx_identity
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    addi    r3, r17, 0
    bl      mtx_rot_y
    lbz     r3, 0x338(r12)
    addr    r4, proto2_aims
    mulli   r3, r3, 12
    add     r3, r3, r4
    lfs     f5, 0(r3)
    lfs     f6, 4(r3)
    lfs     f7, 8(r3)
    fmr     f1, f5
    fmr     f2, f6
    fmr     f3, f7
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      mtx_pop
    getf    f4, proto2_lost_rate            # 0.05
    b       .L_1E0C0
    # Normal path: focus from both fighters, smooth follow, angle.
.L_1DF90:
    bl      proto2_focus
    stfs    f16, 0x2A4(r12)
    stfs    f17, 0x2A8(r12)
    stfs    f18, 0x2AC(r12)
    bl      fight_camera_follow
    bl      proto2_turn
    bl      mtx_push
    bl      mtx_identity
    lfs     f7, 0x74(r12)
    lfs     f1, 0x78(r12)
    fmuls   f1, f19, f1
    fadd    f17, f7, f1
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_translate
    addi    r3, r17, 0
    bl      mtx_rot_y
    lfs     f10, FLT_1(0)
    getf    f9, proto2_dist_ratio           # 1.3
    fmadd   f9, f19, f9, f10
    lfs     f1, 0x2CC(r12)
    fcmpu   cr0, f9, f1
    blt     .L_1E02C
    lwz     r3, 0x6C(r14)
    lwz     r4, 0x6C(r15)
    and     r5, r3, r4
    or      r3, r3, r4
    btst    r5, 31                          # change
    bne     .L_1E0A8
    btst    r3, 27                          # air
    bne     .L_1E0A8
    getf    f2, proto2_dist_grow_rate       # 0.3
    fsubs   f3, f9, f1
    fmuls   f3, f3, f2
    fadds   f9, f1, f3
    b       .L_1E0A8
    # Adjusts the camera distance using both fighters' status bits.
.L_1E02C:
    lwz     r3, 0x6C(r14)
    btst    r3, 31                          # change
    beq     .L_1E048
    li32    r2, 0x28000
    and.    r0, r2, r3                      # down, down_pose
    beq     .L_1E094
.L_1E048:
    lwz     r3, 0x6C(r15)
    btst    r3, 31                          # change
    beq     .L_1E094
    li32    r2, 0x28000
    and.    r0, r2, r3                      # down, down_pose
    beq     .L_1E094
    lwz     r3, 0x6C(r14)
    lwz     r4, 0x6C(r15)
    or      r3, r3, r4
    btst    r3, 26                          # move
    bne     .L_1E094
    getf    f2, proto2_dist_keep_limit      # 1.1
    fsubs   f3, f1, f9
    fcmpu   cr0, f3, f2
    bgt     .L_1E094
    fmr     f9, f1
    b       .L_1E0A8
.L_1E094:
    getf    f2, proto2_dist_shrink_rate     # 0.05
    fsubs   f3, f1, f9
    fmuls   f3, f3, f2
    fsubs   f9, f1, f3
    # Places the camera behind along the matrix Z axis.
.L_1E0A8:
    stfs    f9, 0x2CC(r12)
    fmadds  f12, f26, f9, f29
    fmadds  f13, f27, f9, f30
    fmadds  f14, f28, f9, f31
    bl      mtx_pop
    lfs     f4, FLT_HALF(0)
    # Moves the camera toward that point, stores angles and focus.
.L_1E0C0:
    lfs     f1, 0x10(r12)
    lfs     f2, 0x14(r12)
    lfs     f3, 0x18(r12)
    fsubs   f12, f12, f1
    fsubs   f13, f13, f2
    fsubs   f14, f14, f3
    fmuls   f12, f12, f4
    fmuls   f13, f13, f4
    fmuls   f14, f14, f4
    fadds   f12, f12, f1
    fadds   f13, f13, f2
    fadds   f14, f14, f3
    getf    f1, proto2_y_least              # 0.05
    fcmpu   cr0, f13, f1
    bgt     .L_1E104
    fmr     f13, f1
.L_1E104:
    bl      vec_to_yaw_pitch
    sth     r9, 0xA(r12)
    sth     r10, 0xC(r12)
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    bl      restore_regs
    return

# Puts roll and view angle back and goes to mode SEL_CAMERA. Nothing calls it.
func    cam_sel_reset
    enter
    bl      camera_reset
    bl      cam_empty7
    li      r0, 23
    stb     r0, 0xE2(r12)                   # SEL_CAMERA
    return

# Does nothing.
func    cam_empty7
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    push    r16, r17, r18
    pop     r16, r17, r18
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# Returns the direction in which a camera at f12 to f14 sees the point f16 to f18: yaw in r10,
# pitch in r9.
func    vec_to_yaw_pitch
    enter
    bl      save_regs
    fsubs   f1, f16, f12
    fsubs   f15, f17, f13
    fsubs   f0, f18, f14
    fmuls   f1, f1, f1
    fmadds  f1, f15, f15, f1
    fmadds  f1, f0, f0, f1
    bl      sqrt_fast
    fmr     f15, f1
    getf    f1, vec_to_yaw_least_dist       # 0.01
    fcmpu   cr0, f15, f1
    bgt     .L_1E1F8
    fmr     f15, f1
.L_1E1F8:
    fsubs   f1, f14, f18
    fsubs   f2, f12, f16
    bl      atan2_angle
    addi    r10, r3, 0
    fsubs   f16, f17, f13
    fdiv    f18, f16, f15
    fmr     f1, f18
    bl      asin_angle
    addi    r9, r3, 0
    bl      restore_regs
    return

# For the debug window CAMERA_TEST: player 1's stick moves the camera, player 2's the point it
# looks at, along the directions of the view. Draws a marker at that point and its shadow on the
# ground.
func    camera_move
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r12, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getw    r12, camera_ptr
    lfs     f12, 0x10(r12)
    lfs     f13, 0x14(r12)
    lfs     f14, 0x18(r12)
    lfs     f16, 0x58(r12)
    lfs     f17, 0x5C(r12)
    lfs     f18, 0x60(r12)
    fsubs   f1, f16, f12
    fsubs   f19, f17, f13
    fsubs   f0, f18, f14
    fmuls   f1, f1, f1
    fmadds  f1, f19, f19, f1
    fmadds  f1, f0, f0, f1
    bl      sqrt_fast
    fmr     f19, f1
    lfs     f1, FLT_TENTH(0)
    fcmpu   cr0, f19, f1
    bge     .L_1E2C0
    fmr     f19, f1
.L_1E2C0:
    getf    f1, camera_move_speed           # 0.012
    fmuls   f19, f1, f19
    bl      mtx_push
    bl      mtx_identity
    lhz     r3, 0xC(r12)
    bl      mtx_rot_y
    lhz     r3, 0xA(r12)
    bl      mtx_rot_x
    li      r3, 0
    fmr     f1, f19
    bl      camera_button_axes
    bl      mtx_mul_point
    fadd    f12, f12, f1
    fadd    f13, f13, f2
    fadd    f14, f14, f3
    bl      mtx_pop
    bl      mtx_push
    bl      mtx_identity
    lhz     r3, 0xC(r12)
    bl      mtx_rot_y
    li      r3, 1
    fmr     f1, f19
    bl      camera_button_axes
    bl      mtx_mul_point
    fadd    f16, f16, f1
    fadd    f17, f17, f2
    fadd    f18, f18, f3
    bl      mtx_pop
    stfs    f12, 0x10(r12)
    stfs    f13, 0x14(r12)
    stfs    f14, 0x18(r12)
    stfs    f16, 0x58(r12)
    stfs    f17, 0x5C(r12)
    stfs    f18, 0x60(r12)
    fsubs   f1, f14, f18
    fsubs   f2, f12, f16
    bl      atan2_angle
    addi    r10, r3, 0
    sth     r10, 0xC(r12)
    fsubs   f1, f16, f12
    fsubs   f8, f18, f14
    fmuls   f1, f1, f1
    fmadds  f1, f8, f8, f1
    bl      sqrt_fast
    fmr     f8, f1
    fsubs   f9, f17, f13
    fmr     f1, f8
    fmr     f2, f9
    bl      atan2_angle
    addi    r9, r3, 0
    sth     r9, 0xA(r12)
    bl      mtx_push
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_translate
    addr    r4, cam_marker_sizes
    getw    r5, cam_marker_size_time
    addi    r5, r5, 1
    andi.   r5, r5, 0xF
    putw    r5, cam_marker_size_time
    slwi    r5, r5, 1
    andi.   r5, r5, 0xFC
    lfsx    f1, r4, r5
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addr    r4, cam_marker_models
    getw    r5, cam_marker_model_no
    addi    r5, r5, 1
    andi.   r5, r5, 0x7
    putw    r5, cam_marker_model_no
    slwi    r5, r5, 2
    lwzx    r3, r4, r5
    bl      pmg_draw_model
    bl      mtx_pop
    bl      mtx_push
    lfs     f1, FLT_0(0)
    getf    f2, camera_move_shadow_y        # 0.001
    fmr     f3, f1
    bl      mtx_translate
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    fmr     f3, f1
    bl      mtx_scale
    fmr     f1, f16
    fmr     f2, f17
    fmr     f3, f18
    bl      mtx_translate
    lfs     f1, FLT_10(0)
    lfs     f2, FLT_10(0)
    fmr     f3, f1
    bl      mtx_scale
    addr    r4, cam_marker_sizes
    getw    r5, cam_marker_size_time
    slwi    r5, r5, 1
    andi.   r5, r5, 0xFC
    lfsx    f1, r4, r5
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x1236
    bl      pmg_draw_model
    bl      mtx_pop
    popf    f16, f17, f18
    popf    f12, f13, f14
    lwz     r12, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Turns a player's stick into a step for camera_move: left and right along x, up and down along y,
# with guard held along z.
func    camera_button_axes
    getw    r16, buttons_held
    mulli   r5, r3, -8
    fmr     f4, f1
    lfs     f1, FLT_0(0)
    fmr     f2, f1
    fmr     f3, f1
    addi    r4, r5, 16
    rlwnm.  r2, r16, r4, 0x80000000
    beq     .L_1E4F0
    fneg    f1, f4
.L_1E4F0:
    addi    r4, r5, 17
    rlwnm.  r2, r16, r4, 0x80000000
    beq     .L_1E500
    fmr     f1, f4
.L_1E500:
    addi    r4, r5, 21
    rlwnm.  r2, r16, r4, 0x80000000
    bne     .L_1E530
    addi    r4, r5, 18
    rlwnm.  r2, r16, r4, 0x80000000
    beq     .L_1E51C
    fmr     f2, f4
.L_1E51C:
    addi    r4, r5, 19
    rlwnm.  r2, r16, r4, 0x80000000
    beq     .L_1E52C
    fneg    f2, f4
.L_1E52C:
    b       .L_1E550
.L_1E530:
    addi    r4, r5, 18
    rlwnm.  r2, r16, r4, 0x80000000
    beq     .L_1E540
    fneg    f3, f4
.L_1E540:
    addi    r4, r5, 19
    rlwnm.  r2, r16, r4, 0x80000000
    beq     .L_1E550
    fmr     f3, f4
.L_1E550:
    blr

# Draws a marker at the point the camera looks at and another at the one it should look at.
# Nothing calls it.
func    camera_draw_markers
    enter
    stw     r12, 4(r1)
    pushf   f12, f13, f14
    bl      mtx_push
    bl      mtx_identity
    getw    r12, camera_ptr
    lfs     f12, 0x58(r12)
    lfs     f13, 0x5C(r12)
    lfs     f14, 0x60(r12)
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    lfs     f1, FLT_TENTH(0)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x124A
    bl      pmg_draw_model
    bl      mtx_pop
    bl      mtx_push
    bl      mtx_identity
    getw    r12, camera_ptr
    lfs     f12, 0x2A4(r12)
    lfs     f13, 0x2A8(r12)
    lfs     f14, 0x2AC(r12)
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    lfs     f1, FLT_TENTH(0)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    li      r3, 0x120A
    bl      pmg_draw_model
    bl      mtx_pop
    popf    f12, f13, f14
    lwz     r12, 4(r1)
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   D_111390
    .float  0.45

entry   D_111394
    .float  2.2

entry   D_111398
    .float  1.9

entry   cam_ypos_bias_default
    .float  0.9

entry   cam_dist_bias_default
    .float  1.15

entry   cam_dist_ratio_default
    .float  1.4

entry   cam_jump_ratio_default
    .float  1.55

entry   cam_height_default
    .float  1.2

entry   cam_height_rise_default
    .float  0.24

entry   cam_aim_height_default
    .float  1.05

entry   cam_aim_rise_default
    .float  0.21

entry   fighter_spot_extent_default
    .float  10000.0

entry   fighter_spot_xpos_default
    .float  248.0

entry   fighter_spot_ypos_default
    .float  192.0

entry   fighter_ambient_default
    .float  0.6

entry   fighter_light_dist_default
    .float  30.0

entry   swing_light_x_default
    .float  0.3

entry   swing_light_y_default
    .float  -0.4

entry   swing_light_z_default
    .float  -0.5

entry   swing_light_direct_default
    .float  0.64

entry   D_1113E0
    .float  0.01

entry   cam_test_aim_z_start
    .float  2.0

entry   cam_z_start
    .float  -5.0

entry   D_1113EC
    .float  2.4142137

entry   cam_shake_decay
    .float  -0.5

entry   cam_shake_least
    .float  0.00625

entry   split_1_top
    .float  70.0

entry   split_1_right
    .float  247.0

entry   split_1_bottom
    .float  384.0

entry   split_2_left
    .float  249.0

entry   split_2_right
    .float  500.0

entry   split_2_bottom
    .float  314.0

entry   D_111410
    .float  496.0

entry   D_111414
    .float  384.0

entry   D_111418
    .float  496.0

entry   D_11141C
    .float  384.0

entry   vs_view_top
    .float  62.0

entry   D_111424
    .float  496.0

entry   D_111428
    .float  384.0

entry   D_11142C
    .float  496.0

entry   D_111430
    .float  384.0

entry   survival_wipe_distance
    .float  -0.3

# The changes of picture in the demo, one a line: the frame, the scene, and 0 for kind 1 of effect 37
# or 1 for kind 3. A kind of -1 ends the list.
# Used by camera_start_wipe.
entry   demo_wipe_cues
    .2byte  2; .byte   0, 0; .2byte  2; .byte   1, 0
    .2byte  79; .byte   1, 0; .2byte  2; .byte   2, 0
    .2byte  127; .byte   2, 1; .2byte  2; .byte   3, 0
    .2byte  59; .byte   3, 0; .2byte  132; .byte   3, 0
    .2byte  190; .byte   3, 1; .2byte  88; .byte   14, 1
    .2byte  88; .byte   14, -1
    .space  12

# The cover between two matches of the survival mode: 16 models, one a frame, ended by -1.
# Used by camera_draw_wipe.
entry   survival_wipe_models
    .4byte  4107, 4105, 4111, 4109, 4101, 4099, 4103, 4102
    .4byte  4113, 4112, 4106, 4104, 4110, 4108, 4100, 4098
    .4byte  -1

entry   fighter_flash_dim
    .float  0.02

entry   select_light_distance
    .float  2.0

entry   fight_light_distance
    .float  30.0

entry   fade_to_white_step
    .float  0.0625

entry   fade_from_white_step
    .float  0.05

entry   screen_angle_left
    .float  -4096.0

entry   screen_angle_right
    .float  4096.0

entry   screen_angle_y_0
    .float  -3072.0

entry   screen_angle_y_384
    .float  3072.0

entry   D_1114D8
    .float  496.0

entry   D_1114DC
    .float  384.0

entry   cam_test_z_reset
    .float  -5.0

entry   cam_test_aim_z_reset
    .float  2.0

# Used by look_angles.
entry   look_angles_least_dist
    .float  0.01, 0.0

# How far one step of the camera test goes: guard twice chooses the next (test_step_no).
# Used by cam_test.
entry   cam_test_steps
    .float  0.001, 0.01, 0.1, 1.0

entry   cam_select_y
    .float  1.3

entry   cam_select_z
    .float  -1.2

entry   cam_test_ball_size
    .float  0.05

entry   cam_test_marker_step
    .float  0.04

entry   D_111510
    .float  0.7

entry   D_111514
    .float  0.12

entry   cam_lost_near
    .float  2.0

entry   cam_lost_rate_near
    .float  0.07

entry   cam_lost_far
    .float  5.0

entry   cam_lost_near_again
    .float  2.0

entry   cam_lost_rate_slope
    .float  0.31

entry   cam_lost_rate_least
    .float  0.07

entry   cam_room_least
    .float  2.0

entry   cam_room_most
    .float  15.0

entry   D_111538
    .float  0.12

entry   cam_follow_near
    .float  2.0

entry   cam_follow_rate
    .float  0.06

entry   cam_follow_far
    .float  5.0

entry   cam_follow_near_again
    .float  2.0

entry   cam_follow_rate_slope
    .float  0.31

entry   cam_follow_rate_least
    .float  0.07

entry   cam_turn_near
    .float  0.95

entry   cam_dist_grow_rate
    .float  0.3

entry   cam_dist_keep_limit
    .float  1.1

entry   cam_dist_shrink_rate
    .float  0.05

entry   cam_rise_dist
    .float  4.5

entry   cam_escape_rate
    .float  0.9

entry   cam_rise_dist_jump
    .float  4.5

entry   s_rep_y_least_out
    .float  0.56

entry   s_rep_ring_edge
    .float  4.9

entry   s_rep_y_least
    .float  0.05

entry   cam_replay_x
    .float  4.72

entry   cam_replay_y
    .float  3.5

entry   cam_replay_z
    .float  4.72

entry   D_111588
    .float  2.4142

entry   D_11158C
    .float  0.7

entry   cam_set_to_game_dist
    .float  1.3

entry   cam_sic_shift_x
    .float  219.494

entry   cam_sic_shift_y
    .float  -46.54846

entry   cam_sic_shift_z
    .float  375.332

entry   D_1115A0
    .float  0.12

entry   cam_adv_near
    .float  2.0

entry   cam_adv_rate_near
    .float  0.07

entry   cam_adv_far
    .float  5.0

entry   cam_adv_near_again
    .float  2.0

entry   cam_adv_rate_slope
    .float  0.31

entry   cam_adv_rate_least
    .float  0.07

entry   cam_proto1_behind
    .float  -3.0

entry   cam_proto1_above
    .float  1.65

entry   proto2_room_least
    .float  2.0

entry   proto2_room_most
    .float  15.0

entry   proto2_aim_y_least
    .float  -2.0

entry   proto2_aim_rate
    .float  0.23

entry   proto2_lost_rate
    .float  0.05

entry   proto2_dist_ratio
    .float  1.3

entry   proto2_dist_grow_rate
    .float  0.3

entry   proto2_dist_keep_limit
    .float  1.1

entry   proto2_dist_shrink_rate
    .float  0.05

entry   proto2_y_least
    .float  0.05

entry   vec_to_yaw_least_dist
    .float  0.01

entry   camera_move_speed
    .float  0.012

entry   camera_move_shadow_y
    .float  0.001

# Camera mode PROTO2: the place beside the fighter it turns to, by the number of its start
# (proto2_starts). Used by cam_proto2.
entry   proto2_aims
    .float  1.01, 0.5, 2.16, -1.05, 0.8, 2.3
    .float  0.3, 1.2, 3.0, -1.05, 0.5, 3.0

# Camera mode PROTO2: four places to start from. The number is drawn by lot and kept at 0x338 of the
# camera's record.
# Used by cam_proto2_init.
entry   proto2_starts
    .float  6.0, 1.0, 6.0, 5.5, 0.56, 2.5
    .float  -6.0, 4.0, -5.4, -4.7, 0.56, 4.7

# Camera mode PROTO2: four angles, one to be drawn by lot. By a mistake only the first is ever read:
# the others are looked for 64, 128 and 192 KB further on.
# Used by cam_proto2_init.
entry   proto2_angles
    .2byte  4096, 6144, 8192, 10240

# Views for the short replay in a fight, for fighters above one another: the camera's place beside one
# of them, which one (956, 0x3BC, or 960, 0x3C0, in the camera's record), which one it looks at, and
# the view angle. With bit 1 of 0x3B8 set the list begins one view later.
# Used by cam_s_rep_init.
entry   s_rep_views_above
    .float  2.2, -2.0, 0.8; .4byte  0x000003BC, 0x000003C0; .2byte  14336, 0
    .float  0.35, 0.5, 0.5; .4byte  0x000003C0, 0x000003BC; .2byte  12288, 0
    .float  0.5, 0.3, 1.05; .4byte  0x000003BC, 0x000003BC; .2byte  13312, 0
    .float  -3.2, -2.0, 0.5; .4byte  0x000003C0, 0x000003C0; .2byte  8192, 0
    .float  1.0, -2.0, 1.0; .4byte  0x000003BC, 0x000003BC; .2byte  16384, 0
    .float  0.35, 0.5, 0.5; .4byte  0x000003C0, 0x000003BC; .2byte  12288, 0
    .float  0.5, 0.3, 1.05; .4byte  0x000003BC, 0x000003BC; .2byte  13312, 0
    .float  -3.2, -2.0, 0.5; .4byte  0x000003C0, 0x000003C0; .2byte  8192, 0
    .float  0.35, 0.5, 0.5; .4byte  0x000003C0, 0x000003BC; .2byte  12288, 0

# The same for fighters side by side. With that bit set this list too begins one view later.
# Used by cam_s_rep_init.
entry   s_rep_views_beside
    .float  -1.0, -1.0, 2.0; .4byte  0x000003BC, 0x000003C0; .2byte  8192, 0
    .float  -0.4, 0.8, 1.0; .4byte  0x000003C0, 0x000003BC; .2byte  14336, 0
    .float  0.8, -2.0, 1.0; .4byte  0x000003C0, 0x000003BC; .2byte  14336, 0
    .float  2.6, 2.0, 2.3; .4byte  0x000003BC, 0x000003C0; .2byte  10240, 0
    .float  1.9, -2.0, 0.4; .4byte  0x000003C0, 0x000003BC; .2byte  14336, 0
    .float  1.1, 0.5, -1.9; .4byte  0x000003BC, 0x000003C0; .2byte  10240, 0
    .float  -3.2, -0.3, 1.4; .4byte  0x000003BC, 0x000003C0; .2byte  9984, 0
    .float  1.0, 0.3, 1.0; .4byte  0x000003BC, 0x000003C0; .2byte  10240, 0
    .float  -1.0, -1.0, 2.0; .4byte  0x000003BC, 0x000003C0; .2byte  8192, 0

# The marker of the camera test: eight models, one a frame.
# Used by camera_move.
entry   cam_marker_models
    .4byte  4618, 4810, 4810, 4683, 4683, 4714, 4714, 4682

entry   cam_marker_model_no
    .space  4

# The sizes of the marker, each for two frames.
# Used by camera_move.
entry   cam_marker_sizes
    .float  0.07, 0.077, 0.084, 0.091, 0.098, 0.1
    .float  0.08, 0.074

entry   cam_marker_size_time
    .space  4

# The tracks of the camera for the pictures after a super K.O., by sko_camera_track.
# Used by cam_super_ko.
entry   sko_camera_tracks
    .4byte  D_111874, D_1118B8, D_1118FC, D_111940, D_111984, D_1119C8
    .4byte  D_1119C8

# Track 0 of sko_camera_tracks.
entry   D_111874
    .4byte  0, D_291CF8, D_291D18, D_291D1C, D_291D3C, D_291D40
    .4byte  D_291D60, D_291D64, D_291D74, D_291D78, D_291D88, D_291D8C
    .4byte  D_291D9C, D_291DA0, D_291DB0, D_291DB4, D_291DC4

# Track 1 of sko_camera_tracks.
entry   D_1118B8
    .4byte  0, D_291DC8, D_291E08, D_291E0C, D_291E4C, D_291E50
    .4byte  D_291E90, D_291E94, D_291EC4, D_291EC8, D_291EF8, D_291EFC
    .4byte  D_291F2C, D_291F30, D_291F40, D_291F44, D_291F54

# Track 2 of sko_camera_tracks.
entry   D_1118FC
    .4byte  0, D_28B6AC, D_28B6CC, D_28B6D0, D_28B6F0, D_28B6F4
    .4byte  D_28B714, D_28B718, D_28B728, D_28B72C, D_28B73C, D_28B740
    .4byte  D_28B750, D_28B754, D_28B764, D_28B768, D_28B778

# Track 3 of sko_camera_tracks.
entry   D_111940
    .4byte  0, D_28A7B8, D_28A7F8, D_28A7FC, D_28A83C, D_28A840
    .4byte  D_28A880, D_28A884, D_28A8B4, D_28A8B8, D_28A8E8, D_28A8EC
    .4byte  D_28A91C, D_28A920, D_28A930, D_28A934, D_28A964

# Track 4 of sko_camera_tracks.
entry   D_111984
    .4byte  0, D_28B5AC, D_28B5CC, D_28B5D0, D_28B5F0, D_28B5F4
    .4byte  D_28B614, D_28B618, D_28B638, D_28B63C, D_28B65C, D_28B660
    .4byte  D_28B680, D_28B684, D_28B694, D_28B698, D_28B6A8

# Track 5 of sko_camera_tracks.
entry   D_1119C8
    .2byte  256, 0; .4byte  D_28B4BC, D_28B4DC, D_28B4E0, D_28B510, D_28B514, D_28B544, D_28B548
        .4byte  D_28B558, D_28B55C, D_28B56C, D_28B570, D_28B580, D_28B584, D_28B594, D_28B598, D_28B5A8
entry   D_111A0C
    .2byte  256, 0; .4byte  D_285318, D_285368, D_28536C, D_2853BC, D_2853C0, D_285450, D_285454
        .4byte  D_2854A4, D_2854A8, D_2854F8, D_2854FC, D_28554C, D_285550, D_2855A0, D_2855A4, D_2855F4
entry   D_111A50
    .2byte  256, 0; .4byte  D_287A18, D_287A58, D_287A5C, D_287A9C, D_287AA0, D_287AE0, D_287AE4
        .4byte  D_287B24, D_287B28, D_287B68, D_287B6C, D_287BAC, D_287BB0, D_287BF0, D_287BF4, D_287C34
entry   D_111A94
    .2byte  256, 0; .4byte  D_2883E8, D_288448, D_28844C, D_2884AC, D_2884B0, D_288510, D_288514
        .4byte  D_288574, D_288578, D_2885D8, D_2885DC, D_28863C, D_288640, D_2886A0, D_2886A4, D_288704
entry   D_111AD8
    .2byte  256, 0; .4byte  D_288708, D_288778, D_28877C, D_2887EC, D_2887F0, D_288860, D_288864
        .4byte  D_2888D4, D_2888D8, D_288948, D_28894C, D_2889CC, D_2889D0, D_288A40, D_288A44, D_288AB4
entry   D_111B1C
    .2byte  256, 0; .4byte  D_287678, D_2876E8, D_2876EC, D_28775C, D_287760, D_2877D0, D_2877D4
        .4byte  D_287844, D_287848, D_2878B8, D_2878BC, D_28792C, D_287930, D_2879A0, D_2879A4, D_287A14
entry   D_111B60
    .2byte  256, 0; .4byte  D_288AB8, D_288B28, D_288B2C, D_288B9C, D_288BA0, D_288C10, D_288C14
        .4byte  D_288C84, D_288C88, D_288CF8, D_288CFC, D_288D6C, D_288D70, D_288DE0, D_288DE4, D_288E54
entry   D_111BA4
    .2byte  256, 0; .4byte  D_2855F8, D_285668, D_28566C, D_2856DC, D_2856E0, D_285750, D_285754
        .4byte  D_2857C4, D_2857C8, D_285838, D_28583C, D_2858AC, D_2858B0, D_285920, D_285924, D_285994
entry   D_111BE8
    .2byte  256, 0; .4byte  D_288E58, D_288EB8, D_288EBC, D_288F1C, D_288F20, D_288F80, D_288F84
        .4byte  D_288FE4, D_288FE8, D_289048, D_28904C, D_2890AC, D_2890B0, D_289110, D_289114, D_289174
entry   D_111C2C
    .2byte  256, 0; .4byte  D_289178, D_289298, D_28929C, D_2893BC, D_2893C0, D_2894E0, D_2894E4
        .4byte  D_289604, D_289608, D_289728, D_28972C, D_28984C, D_289850, D_289970, D_289974, D_289A94
entry   D_111C70
    .2byte  256, 0; .4byte  D_285998, D_285A08, D_285A0C, D_285A7C, D_285A80, D_285AF0, D_285AF4
        .4byte  D_285B64, D_285B68, D_285BD8, D_285BDC, D_285C4C, D_285C50, D_285CC0, D_285CC4, D_285D34
entry   D_111CB4
    .2byte  256, 0; .4byte  D_289A98, D_289AF8, D_289AFC, D_289B5C, D_289B60, D_289BC0, D_289BC4
        .4byte  D_289C24, D_289C28, D_289C88, D_289C8C, D_289CEC, D_289CF0, D_289D50, D_289D54, D_289DB4
entry   D_111CF8
    .2byte  256, 0; .4byte  D_289DB8, D_289E28, D_289E2C, D_289E9C, D_289EA0, D_289F10, D_289F14
        .4byte  D_289F84, D_289F88, D_289FF8, D_289FFC, D_28A06C, D_28A070, D_28A0E0, D_28A0E4, D_28A154
entry   D_111D3C
    .2byte  256, 0; .4byte  D_28A158, D_28A178, D_28A17C, D_28A19C, D_28A1A0, D_28A1C0, D_28A1C4
        .4byte  D_28A1E4, D_28A1E8, D_28A208, D_28A20C, D_28A22C, D_28A230, D_28A250, D_28A254, D_28A274
entry   D_111D80
    .2byte  256, 0; .4byte  D_28A278, D_28A2B8, D_28A2BC, D_28A2FC, D_28A300, D_28A340, D_28A344
        .4byte  D_28A384, D_28A388, D_28A3C8, D_28A3CC, D_28A40C, D_28A410, D_28A450, D_28A454, D_28A494
entry   D_111DC4
    .2byte  256, 0; .4byte  D_28A498, D_28A4F8, D_28A4FC, D_28A55C, D_28A560, D_28A5C0, D_28A5C4
        .4byte  D_28A624, D_28A628, D_28A688, D_28A68C, D_28A6EC, D_28A6F0, D_28A750, D_28A754, D_28A7B4
    .2byte  256, 0; .4byte  D_28E3B8, D_28E408, D_28E40C, D_28E43C, D_28E440, D_28E470, D_28E474
        .4byte  D_28E494, D_28E498, D_28E4B8, D_28E4BC, D_28E4DC, D_28E4E0, D_28E500, D_28E504, D_28E524

# The track of the replay in the attract mode; a second one follows that nothing uses.
# Used by cam_adv_replay.
entry   adv_replay_track
    .byte   0, 0, 0, 0; .4byte  D_287070, D_287180, D_287184, D_2871A4, D_2871A8, D_2872B8, D_2872BC
        .4byte  D_2872DC, D_2872E0, D_287300, D_287304, D_287324, D_287328, D_287348, D_28734C, D_28736C
    .byte   1, 0, 0, 0; .4byte  D_287370, D_287390, D_287394, D_2873B4, D_2873B8, D_2873D8, D_2873DC
        .4byte  D_28740C, D_287410, D_287430, D_287434, D_287454, D_279C08, D_279C18, D_279C1C, D_279C2C

# Track 2 and its mirror image.
entry   D_111ED4
    .byte   1, 0, 0, 0; .4byte  D_27F0BC, D_27F0EC, D_27F0F0, D_27F120, D_27F124, D_27F144, D_27F148
        .4byte  D_27F168, D_27F16C, D_27F1BC, D_27F1C0, D_27F1E0, D_27F1E4, D_27F1F4, D_27F1F8, D_27F208
    .byte   1, 0, 0, 0; .4byte  D_27EF6C, D_27EF9C, D_27EFA0, D_27EFD0, D_27EFD4, D_27EFF4, D_27EFF8
        .4byte  D_27F018, D_27F01C, D_27F06C, D_27F070, D_27F090, D_27F094, D_27F0A4, D_27F0A8, D_27F0B8

# Track 13 and its mirror image.
entry   D_111F5C
    .byte   1, 0, 0, 0; .4byte  D_27F20C, D_27F22C, D_27F230, D_27F250, D_27F254, D_27F274, D_27F278
        .4byte  D_27F298, D_27F29C, D_27F2BC, D_27F2C0, D_27F2E0, D_27F2E4, D_27F2F4, D_27F2F8, D_27F308
    .byte   1, 0, 0, 0; .4byte  D_27F30C, D_27F32C, D_27F330, D_27F350, D_27F354, D_27F374, D_27F378
        .4byte  D_27F398, D_27F39C, D_27F3BC, D_27F3C0, D_27F3E0, D_27F3E4, D_27F3F4, D_27F3F8, D_27F408

# Track 24 and its mirror image.
entry   D_111FE4
    .byte   1, 0, 0, 0; .4byte  D_27AFCC, D_27AFEC, D_27AFF0, D_27B010, D_27B014, D_27B034, D_27B038
        .4byte  D_27B058, D_27B05C, D_27B07C, D_27B080, D_27B0A0, D_27B0A4, D_27B0E4, D_27B0E8, D_27B108
    .byte   1, 0, 0, 0; .4byte  D_27AE8C, D_27AEAC, D_27AEB0, D_27AED0, D_27AED4, D_27AEF4, D_27AEF8
        .4byte  D_27AF18, D_27AF1C, D_27AF3C, D_27AF40, D_27AF60, D_27AF64, D_27AFA4, D_27AFA8, D_27AFC8

# Track 6 and its mirror image.
entry   D_11206C
    .byte   1, 0, 0, 0; .4byte  D_2805A8, D_2805C8, D_2805CC, D_2805EC, D_2805F0, D_280610, D_280614
        .4byte  D_280634, D_280638, D_280658, D_28065C, D_28068C, D_280690, D_2806B0, D_2806B4, D_2806D4
    .byte   1, 0, 0, 0; .4byte  D_280478, D_280498, D_28049C, D_2804BC, D_2804C0, D_2804E0, D_2804E4
        .4byte  D_280504, D_280508, D_280528, D_28052C, D_28055C, D_280560, D_280580, D_280584, D_2805A4

# Track 4 and its mirror image.
entry   D_1120F4
    .byte   1, 0, 0, 0; .4byte  D_27B51C, D_27B53C, D_27B540, D_27B560, D_27B564, D_27B584, D_27B588
        .4byte  D_27B5A8, D_27B5AC, D_27B5CC, D_27B5D0, D_27B610, D_27B614, D_27B634, D_27B638, D_27B658
    .byte   1, 0, 0, 0; .4byte  D_27B65C, D_27B67C, D_27B680, D_27B6A0, D_27B6A4, D_27B6C4, D_27B6C8
        .4byte  D_27B6E8, D_27B6EC, D_27B70C, D_27B710, D_27B750, D_27B754, D_27B774, D_27B778, D_27B798

# Track 5 and its mirror image.
entry   D_11217C
    .byte   1, 0, 0, 0; .4byte  D_280848, D_280888, D_28088C, D_2808CC, D_2808D0, D_280910, D_280914
        .4byte  D_280934, D_280938, D_280958, D_28095C, D_28097C, D_280980, D_2809A0, D_2809A4, D_2809B4
    .byte   1, 0, 0, 0; .4byte  D_2806D8, D_280718, D_28071C, D_28075C, D_280760, D_2807A0, D_2807A4
        .4byte  D_2807C4, D_2807C8, D_2807E8, D_2807EC, D_28080C, D_280810, D_280830, D_280834, D_280844

# Track 9 and its mirror image.
entry   D_112204
    .byte   1, 0, 0, 0; .4byte  D_27B79C, D_27B7BC, D_27B7C0, D_27B7E0, D_27B7E4, D_27B804, D_27B808
        .4byte  D_27B828, D_27B82C, D_27B87C, D_27B880, D_27B8A0, D_27B8A4, D_27B8B4, D_27B8B8, D_27B8C8
    .byte   1, 0, 0, 0; .4byte  D_27B8CC, D_27B8EC, D_27B8F0, D_27B910, D_27B914, D_27B934, D_27B938
        .4byte  D_27B958, D_27B95C, D_27B9AC, D_27B9B0, D_27B9D0, D_27B9D4, D_27B9E4, D_27B9E8, D_27B9F8

# Track 16 and its mirror image.
entry   D_11228C
    .byte   1, 0, 0, 0; .4byte  D_27C55C, D_27C57C, D_27C580, D_27C5A0, D_27C5A4, D_27C5C4, D_27C5C8
        .4byte  D_27C5E8, D_27C5EC, D_27C60C, D_27C610, D_27C650, D_27C654, D_27C664, D_27C668, D_27C678
    .byte   1, 0, 0, 0; .4byte  D_27C43C, D_27C45C, D_27C460, D_27C480, D_27C484, D_27C4A4, D_27C4A8
        .4byte  D_27C4C8, D_27C4CC, D_27C4EC, D_27C4F0, D_27C530, D_27C534, D_27C544, D_27C548, D_27C558

# Track 11 and its mirror image.
entry   D_112314
    .byte   1, 0, 0, 0; .4byte  D_280EC8, D_280EE8, D_280EEC, D_280F0C, D_280F10, D_280F30, D_280F34
        .4byte  D_280F54, D_280F58, D_280F78, D_280F7C, D_280F9C, D_280FA0, D_280FB0, D_280FB4, D_280FC4
    .byte   1, 0, 0, 0; .4byte  D_280DB8, D_280DE8, D_280DEC, D_280E0C, D_280E10, D_280E30, D_280E34
        .4byte  D_280E54, D_280E58, D_280E78, D_280E7C, D_280E9C, D_280EA0, D_280EB0, D_280EB4, D_280EC4

# Track 18 and its mirror image.
entry   D_11239C
    .byte   1, 0, 0, 0; .4byte  D_27C67C, D_27C69C, D_27C6A0, D_27C6C0, D_27C6C4, D_27C6E4, D_27C6E8
        .4byte  D_27C728, D_27C72C, D_27C76C, D_27C770, D_27C7B0, D_27C7B4, D_27C7E4, D_27C7E8, D_27C7F8
    .byte   1, 0, 0, 0; .4byte  D_27C7FC, D_27C81C, D_27C820, D_27C840, D_27C844, D_27C864, D_27C868
        .4byte  D_27C8A8, D_27C8AC, D_27C8EC, D_27C8F0, D_27C930, D_27C934, D_27C964, D_27C968, D_27C978

# Track 3 and its mirror image.
entry   D_112424
    .byte   1, 0, 0, 0; .4byte  D_27CB1C, D_27CB5C, D_27CB60, D_27CBA0, D_27CBA4, D_27CBE4, D_27CBE8
        .4byte  D_27CC08, D_27CC0C, D_27CC4C, D_27CC50, D_27CC90, D_27CC94, D_27CCA4, D_27CCA8, D_27CCB8
    .byte   1, 0, 0, 0; .4byte  D_27C97C, D_27C9BC, D_27C9C0, D_27CA00, D_27CA04, D_27CA44, D_27CA48
        .4byte  D_27CA68, D_27CA6C, D_27CAAC, D_27CAB0, D_27CAF0, D_27CAF4, D_27CB04, D_27CB08, D_27CB18

# Track 7 and its mirror image.
entry   D_1124AC
    .byte   1, 0, 0, 0; .4byte  D_2810D8, D_2810F8, D_2810FC, D_28111C, D_281120, D_281140, D_281144
        .4byte  D_281154, D_281158, D_281178, D_28117C, D_2811AC, D_2811B0, D_2811D0, D_2811D4, D_2811E4
    .byte   1, 0, 0, 0; .4byte  D_280FC8, D_280FE8, D_280FEC, D_28100C, D_281010, D_281030, D_281034
        .4byte  D_281044, D_281048, D_281068, D_28106C, D_28109C, D_2810A0, D_2810C0, D_2810C4, D_2810D4

# Track 15 and its mirror image.
entry   D_112534
    .byte   1, 0, 0, 0; .4byte  D_2816C0, D_2816E0, D_2816E4, D_281704, D_281708, D_281728, D_28172C
        .4byte  D_28174C, D_281750, D_281770, D_281774, D_281794, D_281798, D_2817A8, D_2817AC, D_2817BC
    .byte   1, 0, 0, 0; .4byte  D_2817C0, D_2817E0, D_2817E4, D_281804, D_281808, D_281828, D_28182C
        .4byte  D_28184C, D_281850, D_281870, D_281874, D_281894, D_281898, D_2818A8, D_2818AC, D_2818BC

# Track 10 and its mirror image.
entry   D_1125BC
    .byte   1, 0, 0, 0; .4byte  D_27D14C, D_27D16C, D_27D170, D_27D190, D_27D194, D_27D1B4, D_27D1B8
        .4byte  D_27D1D8, D_27D1DC, D_27D1FC, D_27D200, D_27D220, D_27D224, D_27D274, D_27D278, D_27D298
    .byte   1, 0, 0, 0; .4byte  D_27CFFC, D_27D01C, D_27D020, D_27D040, D_27D044, D_27D064, D_27D068
        .4byte  D_27D088, D_27D08C, D_27D0AC, D_27D0B0, D_27D0D0, D_27D0D4, D_27D124, D_27D128, D_27D148

# Track 26 and its mirror image.
entry   D_112644
    .byte   1, 0, 0, 0; .4byte  D_281DE0, D_281E00, D_281E04, D_281E24, D_281E28, D_281E48, D_281E4C
        .4byte  D_281E6C, D_281E70, D_281E90, D_281E94, D_281EB4, D_281EB8, D_281F08, D_281F0C, D_281F1C
    .byte   1, 0, 0, 0; .4byte  D_281CA0, D_281CC0, D_281CC4, D_281CE4, D_281CE8, D_281D08, D_281D0C
        .4byte  D_281D2C, D_281D30, D_281D50, D_281D54, D_281D74, D_281D78, D_281DC8, D_281DCC, D_281DDC

# Track 21 and its mirror image.
entry   D_1126CC
    .byte   1, 0, 0, 0; .4byte  D_27D54C, D_27D56C, D_27D570, D_27D590, D_27D594, D_27D5B4, D_27D5B8
        .4byte  D_27D5D8, D_27D5DC, D_27D62C, D_27D630, D_27D670, D_27D674, D_27D6A4, D_27D6A8, D_27D6B8
    .byte   1, 0, 0, 0; .4byte  D_27D6BC, D_27D6DC, D_27D6E0, D_27D700, D_27D704, D_27D724, D_27D728
        .4byte  D_27D748, D_27D74C, D_27D79C, D_27D7A0, D_27D7E0, D_27D7E4, D_27D814, D_27D818, D_27D828

# Track 25 and its mirror image.
entry   D_112754
    .byte   1, 0, 0, 0; .4byte  D_27D97C, D_27D99C, D_27D9A0, D_27D9C0, D_27D9C4, D_27D9E4, D_27D9E8
        .4byte  D_27DA08, D_27DA0C, D_27DA2C, D_27DA30, D_27DA60, D_27DA64, D_27DAA4, D_27DAA8, D_27DAC8
    .byte   1, 0, 0, 0; .4byte  D_27D82C, D_27D84C, D_27D850, D_27D870, D_27D874, D_27D894, D_27D898
        .4byte  D_27D8B8, D_27D8BC, D_27D8DC, D_27D8E0, D_27D910, D_27D914, D_27D954, D_27D958, D_27D978

# Track 14 and its mirror image.
entry   D_1127DC
    .byte   1, 0, 0, 0; .4byte  D_282040, D_282050, D_282054, D_282074, D_282078, D_282088, D_28208C
        .4byte  D_2820AC, D_2820B0, D_2820E0, D_2820E4, D_282104, D_282108, D_282158, D_28215C, D_28216C
    .byte   1, 0, 0, 0; .4byte  D_282170, D_282180, D_282184, D_2821A4, D_2821A8, D_2821B8, D_2821BC
        .4byte  D_2821DC, D_2821E0, D_282210, D_282214, D_282234, D_282238, D_282288, D_28228C, D_28229C

# Track 20 and its mirror image.
entry   D_112864
    .byte   1, 0, 0, 0; .4byte  D_27BCBC, D_27BCDC, D_27BCE0, D_27BD00, D_27BD04, D_27BD24, D_27BD28
        .4byte  D_27BD48, D_27BD4C, D_27BD9C, D_27BDA0, D_27BDC0, D_27BDC4, D_27BE14, D_27BE18, D_27BE38
    .byte   1, 0, 0, 0; .4byte  D_27BB3C, D_27BB5C, D_27BB60, D_27BB80, D_27BB84, D_27BBA4, D_27BBA8
        .4byte  D_27BBC8, D_27BBCC, D_27BC1C, D_27BC20, D_27BC40, D_27BC44, D_27BC94, D_27BC98, D_27BCB8

# Track 17 and its mirror image.
entry   D_1128EC
    .byte   1, 0, 0, 0; .4byte  D_27BE3C, D_27BE5C, D_27BE60, D_27BE80, D_27BE84, D_27BEA4, D_27BEA8
        .4byte  D_27BEC8, D_27BECC, D_27BF0C, D_27BF10, D_27BF30, D_27BF34, D_27BF54, D_27BF58, D_27BF78
    .byte   1, 0, 0, 0; .4byte  D_27BF7C, D_27BF9C, D_27BFA0, D_27BFC0, D_27BFC4, D_27BFE4, D_27BFE8
        .4byte  D_27C008, D_27C00C, D_27C04C, D_27C050, D_27C070, D_27C074, D_27C094, D_27C098, D_27C0B8

# Track 1 and its mirror image.
entry   D_112974
    .byte   1, 0, 0, 0; .4byte  D_2826B0, D_2826F0, D_2826F4, D_282734, D_282738, D_282778, D_28277C
        .4byte  D_2827CC, D_2827D0, D_282830, D_282834, D_282864, D_282868, D_282888, D_28288C, D_28289C
    .byte   1, 0, 0, 0; .4byte  D_2824C0, D_282500, D_282504, D_282544, D_282548, D_282588, D_28258C
        .4byte  D_2825DC, D_2825E0, D_282640, D_282644, D_282674, D_282678, D_282698, D_28269C, D_2826AC

# Track 19 and its mirror image.
entry   D_1129FC
    .byte   1, 0, 0, 0; .4byte  D_282DB0, D_282DD0, D_282DD4, D_282DF4, D_282DF8, D_282E18, D_282E1C
        .4byte  D_282E3C, D_282E40, D_282EB0, D_282EB4, D_282F04, D_282F08, D_282F48, D_282F4C, D_282F5C
    .byte   1, 0, 0, 0; .4byte  D_282C00, D_282C20, D_282C24, D_282C44, D_282C48, D_282C68, D_282C6C
        .4byte  D_282C8C, D_282C90, D_282D00, D_282D04, D_282D54, D_282D58, D_282D98, D_282D9C, D_282DAC

# Track 22 and its mirror image.
entry   D_112A84
    .byte   1, 0, 0, 0; .4byte  D_27DACC, D_27DAEC, D_27DAF0, D_27DB10, D_27DB14, D_27DB34, D_27DB38
        .4byte  D_27DB58, D_27DB5C, D_27DB8C, D_27DB90, D_27DBB0, D_27DBB4, D_27DC04, D_27DC08, D_27DC18
    .byte   1, 0, 0, 0; .4byte  D_27DC1C, D_27DC3C, D_27DC40, D_27DC60, D_27DC64, D_27DC84, D_27DC88
        .4byte  D_27DCA8, D_27DCAC, D_27DCDC, D_27DCE0, D_27DD00, D_27DD04, D_27DD54, D_27DD58, D_27DD68

# Track 12 and its mirror image.
entry   D_112B0C
    .byte   1, 0, 0, 0; .4byte  D_27DD6C, D_27DD8C, D_27DD90, D_27DDB0, D_27DDB4, D_27DDD4, D_27DDD8
        .4byte  D_27DDF8, D_27DDFC, D_27DE1C, D_27DE20, D_27DE40, D_27DE44, D_27DE54, D_27DE58, D_27DE68
    .byte   1, 0, 0, 0; .4byte  D_27DE6C, D_27DE8C, D_27DE90, D_27DEB0, D_27DEB4, D_27DED4, D_27DED8
        .4byte  D_27DEF8, D_27DEFC, D_27DF1C, D_27DF20, D_27DF40, D_27DF44, D_27DF54, D_27DF58, D_27DF68

# Track 23 and its mirror image.
entry   D_112B94
    .byte   1, 0, 0, 0; .4byte  D_27E35C, D_27E37C, D_27E380, D_27E3A0, D_27E3A4, D_27E3C4, D_27E3C8
        .4byte  D_27E3E8, D_27E3EC, D_27E41C, D_27E420, D_27E440, D_27E444, D_27E494, D_27E498, D_27E4A8
    .byte   1, 0, 0, 0; .4byte  D_27E20C, D_27E22C, D_27E230, D_27E250, D_27E254, D_27E274, D_27E278
        .4byte  D_27E298, D_27E29C, D_27E2CC, D_27E2D0, D_27E2F0, D_27E2F4, D_27E344, D_27E348, D_27E358

# Track 8 and its mirror image.
entry   D_112C1C
    .byte   1, 0, 0, 0; .4byte  D_27E4AC, D_27E4EC, D_27E4F0, D_27E530, D_27E534, D_27E574, D_27E578
        .4byte  D_27E598, D_27E59C, D_27E5DC, D_27E5E0, D_27E620, D_27E624, D_27E644, D_27E648, D_27E658
    .byte   1, 0, 0, 0; .4byte  D_27E65C, D_27E69C, D_27E6A0, D_27E6E0, D_27E6E4, D_27E724, D_27E728
        .4byte  D_27E748, D_27E74C, D_27E78C, D_27E790, D_27E7D0, D_27E7D4, D_27E7F4, D_27E7F8, D_27E808

# Track 27 and its mirror image.
entry   D_112CA4
    .byte   1, 0, 0, 0; .4byte  D_27FD1C, D_27FD3C, D_27FD40, D_27FD60, D_27FD64, D_27FD84, D_27FD88
        .4byte  D_27FDB8, D_27FDBC, D_27FDEC, D_27FDF0, D_27FE20, D_27FE24, D_27FE34, D_27FE38, D_27FE48
    .byte   1, 0, 0, 0; .4byte  D_27FE4C, D_27FE6C, D_27FE70, D_27FE90, D_27FE94, D_27FEB4, D_27FEB8
        .4byte  D_27FEE8, D_27FEEC, D_27FF1C, D_27FF20, D_27FF50, D_27FF54, D_27FF64, D_27FF68, D_27FF78

# Track 28 and its mirror image.
entry   D_112D2C
    .byte   1, 0, 0, 0; .4byte  D_27CE5C, D_27CE9C, D_27CEA0, D_27CEE0, D_27CEE4, D_27CF24, D_27CF28
        .4byte  D_27CF58, D_27CF5C, D_27CF8C, D_27CF90, D_27CFC0, D_27CFC4, D_27CFE4, D_27CFE8, D_27CFF8
    .byte   1, 0, 0, 0; .4byte  D_27CCBC, D_27CCFC, D_27CD00, D_27CD40, D_27CD44, D_27CD84, D_27CD88
        .4byte  D_27CDB8, D_27CDBC, D_27CDEC, D_27CDF0, D_27CE20, D_27CE24, D_27CE44, D_27CE48, D_27CE58

# Track 29 and its mirror image.
entry   D_112DB4
    .byte   1, 0, 0, 0; .4byte  D_27E0BC, D_27E0DC, D_27E0E0, D_27E100, D_27E104, D_27E124, D_27E128
        .4byte  D_27E148, D_27E14C, D_27E16C, D_27E170, D_27E190, D_27E194, D_27E1E4, D_27E1E8, D_27E208
    .byte   1, 0, 0, 0; .4byte  D_27DF6C, D_27DF8C, D_27DF90, D_27DFB0, D_27DFB4, D_27DFD4, D_27DFD8
        .4byte  D_27DFF8, D_27DFFC, D_27E01C, D_27E020, D_27E040, D_27E044, D_27E094, D_27E098, D_27E0B8

# Track 30 and its mirror image.
entry   D_112E3C
    .byte   1, 0, 0, 0; .4byte  D_27C27C, D_27C2AC, D_27C2B0, D_27C2E0, D_27C2E4, D_27C314, D_27C318
        .4byte  D_27C358, D_27C35C, D_27C39C, D_27C3A0, D_27C3E0, D_27C3E4, D_27C424, D_27C428, D_27C438
    .byte   1, 0, 0, 0; .4byte  D_27C0BC, D_27C0EC, D_27C0F0, D_27C120, D_27C124, D_27C154, D_27C158
        .4byte  D_27C198, D_27C19C, D_27C1DC, D_27C1E0, D_27C220, D_27C224, D_27C264, D_27C268, D_27C278

# The tracks for replays and throws by number, 32; each is followed by its mirror image.
# Used by cam_nage_init, cam_nage.
entry   nage_camera_tracks
    .4byte  0, D_112974, D_111ED4, D_112424, D_1120F4, D_11217C
    .4byte  D_11206C, D_1124AC, D_112C1C, D_112204, D_1125BC, D_112314
    .4byte  D_112B0C, D_111F5C, D_1127DC, D_112534, D_11228C, D_1128EC
    .4byte  D_11239C, D_1129FC, D_112864, D_1126CC, D_112A84, D_112B94
    .4byte  D_111FE4, D_112754, D_112644, D_112CA4, D_112D2C, D_112DB4
    .4byte  D_112E3C, 0

# The track for each stage (0: default_stage_track), and seven more.
# Used by cam_set.
entry   stage_camera_tracks
    .4byte  0, D_1132B8, D_1131EC, D_113164, D_113120, D_1131A8
    .4byte  D_1132FC, D_113274, D_113230, D_113054, D_1130DC, D_113098
    .4byte  D_113010
    .space  84

# The track for stages without one of their own.
# Used by cam_set.
entry   default_stage_track
    .byte   1, 0, 0, 0; .4byte  D_291F58, D_291F78, D_291F7C, D_291F9C, D_291FA0, D_291FC0, D_291FC4
        .4byte  D_291FE4, D_291FE8, D_292008, D_29200C, D_29202C, D_292030, D_292050, D_292054, D_292064

# MUSEUM: the camera's way at the start of a match.
entry   D_113010
    .byte   1, 0, 0, 0; .4byte  D_28327C, D_2832FC, D_283300, D_283380, D_283384, D_283404, D_283408
        .4byte  D_283488, D_28348C, D_28350C, D_283510, D_283590, D_283594, D_2835A4, D_2835A8, D_283628

# DAM: the camera's way at the start of a match.
entry   D_113054
    .byte   1, 0, 0, 0; .4byte  D_283180, D_2831A0, D_2831A4, D_2831C4, D_2831C8, D_2831F8, D_2831FC
        .4byte  D_28321C, D_283220, D_283240, D_283244, D_283264, D_283268, D_283278, D_279C1C, D_279C2C

# BUILDING: the camera's way at the start of a match.
entry   D_113098
    .byte   1, 0, 0, 0; .4byte  D_284640, D_284720, D_284724, D_284804, D_284808, D_284918, D_28491C
        .4byte  D_28493C, D_284940, D_284960, D_284964, D_284984, D_279C08, D_279C18, D_279C1C, D_279C2C

# TOWER: the camera's way at the start of a match.
entry   D_1130DC
    .byte   1, 0, 0, 0; .4byte  D_284988, D_284A48, D_284A4C, D_284AFC, D_284B00, D_284B70, D_284B74
        .4byte  D_284C14, D_284C18, D_284CC8, D_284CCC, D_284D3C, D_279C08, D_279C18, D_279C1C, D_279C2C

# GREAT_BM: the camera's way at the start of a match.
entry   D_113120
    .byte   1, 0, 0, 0; .4byte  D_284FB8, D_285008, D_28500C, D_28506C, D_285070, D_2850E0, D_2850E4
        .4byte  D_285114, D_285118, D_285148, D_28514C, D_28517C, D_279C08, D_279C18, D_279C1C, D_279C2C

# ROOM_00: the camera's way at the start of a match.
entry   D_113164
    .byte   1, 0, 0, 0; .4byte  D_284D40, D_284DF0, D_284DF4, D_284E94, D_284E98, D_284F28, D_284F2C
        .4byte  D_284F4C, D_284F50, D_284F90, D_284F94, D_284FB4, D_279C08, D_279C18, D_279C1C, D_279C2C

# FURNACE: the camera's way at the start of a match.
entry   D_1131A8
    .byte   1, 0, 0, 0; .4byte  D_285180, D_2851C0, D_2851C4, D_285204, D_285208, D_285248, D_28524C
        .4byte  D_28528C, D_285290, D_2852D0, D_2852D4, D_285314, D_279C08, D_279C18, D_279C1C, D_279C2C

# AC_CARRIER: the camera's way at the start of a match.
entry   D_1131EC
    .byte   1, 0, 0, 0; .4byte  D_283A38, D_283AA8, D_283AAC, D_283B1C, D_283B20, D_283B90, D_283B94
        .4byte  D_283C04, D_283C08, D_283C78, D_283C7C, D_283CEC, D_279C08, D_279C18, D_279C1C, D_279C2C

# CAPSULE: the camera's way at the start of a match.
entry   D_113230
    .byte   1, 0, 0, 0; .4byte  D_283CF0, D_283D40, D_283D44, D_283D94, D_283D98, D_283DD8, D_283DDC
        .4byte  D_283E2C, D_283E30, D_283E80, D_283E84, D_283ED4, D_279C08, D_279C18, D_279C1C, D_279C2C

# HANGAR: the camera's way at the start of a match.
entry   D_113274
    .byte   1, 0, 0, 0; .4byte  D_283ED8, D_283F28, D_283F2C, D_283F7C, D_283F80, D_283FD0, D_283FD4
        .4byte  D_284054, D_284058, D_2840E8, D_2840EC, D_28414C, D_279C08, D_279C18, D_279C1C, D_279C2C

# WESTERN: the camera's way at the start of a match.
entry   D_1132B8
    .byte   1, 0, 0, 0; .4byte  D_284318, D_2843A8, D_2843AC, D_28440C, D_284410, D_284470, D_284474
        .4byte  D_284524, D_284528, D_2845B8, D_2845BC, D_28463C, D_279C08, D_279C18, D_279C1C, D_279C2C

# STORE: the camera's way at the start of a match.
entry   D_1132FC
    .byte   1, 0, 0, 0; .4byte  D_284150, D_2841A0, D_2841A4, D_2841F4, D_2841F8, D_284248, D_28424C
        .4byte  D_28428C, D_284290, D_2842D0, D_2842D4, D_284314, D_279C08, D_279C18, D_279C1C, D_279C2C

# A track of the attract mode.
# Used by building_draw.
entry   building_flight_track
    .byte   1, 0, 0, 0; .4byte  D_286AD4, D_286CC4, D_286CC8, D_286E38, D_286E3C, D_28706C, D_279C30
        .4byte  D_279C40, D_279C44, D_279C54, D_279C58, D_279C68, D_279C08, D_279C18, D_279C1C, D_279C2C

# TOWER: the way of the helicopter. Camera mode SIC flies along it too.
# Used by tower_draw, cam_sic.
entry   tower_flight_track
    .byte   1, 0, 0, 0; .4byte  D_2860C8, D_286488, D_28648C, D_2866DC, D_2866E0, D_286AD0, D_279C30
        .4byte  D_279C40, D_279C44, D_279C54, D_279C58, D_279C68, D_279C08, D_279C18, D_279C1C, D_279C2C

# The way of a model in the attract mode's stages.
# Used by building_draw.
entry   building_harrier_track_1
    .byte   1, 0, 0, 0; .4byte  D_28BA98, D_28BB18, D_28BB1C, D_28BB8C, D_28BB90, D_28BC00, D_279C30
        .4byte  D_279C40, D_279C44, D_279C54, D_279C58, D_279C68, D_279C08, D_279C18, D_279C1C, D_279C2C

# The way of the second model.
# Used by building_draw.
entry   building_harrier_track_2
    .byte   1, 0, 0, 0; .4byte  D_28BC48, D_28BC98, D_28BC9C, D_28BCEC, D_28BCF0, D_28BD40, D_279C30
        .4byte  D_279C40, D_279C44, D_279C54, D_279C58, D_279C68, D_279C08, D_279C18, D_279C1C, D_279C2C

# Three tracks for each fighter: 204 bytes.
# Used by cam_set.
entry   opening_camera_tracks
    .byte   1, 0, 0, 0; .4byte  D_27A244, D_27A2A4, D_27A2A8, D_27A308, D_27A30C, D_27A36C, D_27A370
        .4byte  D_27A3D0, D_27A3D4, D_27A434, D_27A438, D_27A498, D_27A49C, D_27A4AC, D_27A4B0, D_27A4D0
    .byte   1, 0, 0, 0; .4byte  D_2809B8, D_280A18, D_280A1C, D_280A7C, D_280A80, D_280AE0, D_280AE4
        .4byte  D_280B44, D_280B48, D_280BA8, D_280BAC, D_280C0C, D_280C10, D_280C40, D_280C44, D_280C54
    .byte   1, 0, 0, 0; .4byte  D_280C58, D_280C88, D_280C8C, D_280CBC, D_280CC0, D_280CE0, D_280CE4
        .4byte  D_280D04, D_280D08, D_280D38, D_280D3C, D_280D6C, D_280D70, D_280D90, D_280D94, D_280DB4
    .byte   1, 0, 0, 0; .4byte  D_290A58, D_290A78, D_290A7C, D_290A9C, D_290AA0, D_290AE0, D_290AE4
        .4byte  D_290B04, D_290B08, D_290B38, D_290B3C, D_290B7C, D_290B80, D_290B90, D_290B94, D_290BA4
    .byte   1, 0, 0, 0; .4byte  D_290BA8, D_290BD8, D_290BDC, D_290BFC, D_290C00, D_290C40, D_290C44
        .4byte  D_290C74, D_290C78, D_290CB8, D_290CBC, D_290CDC, D_290CE0, D_290CF0, D_290CF4, D_290D04
    .byte   1, 0, 0, 0; .4byte  D_290D08, D_290D38, D_290D3C, D_290D5C, D_290D60, D_290DA0, D_290DA4
        .4byte  D_290DC4, D_290DC8, D_290DE8, D_290DEC, D_290E0C, D_290E10, D_290E20, D_290E24, D_290E34
    .byte   1, 0, 0, 0; .4byte  D_28A968, D_28A9A8, D_28A9AC, D_28A9EC, D_28A9F0, D_28AA30, D_28AA34
        .4byte  D_28AA74, D_28AA78, D_28AAB8, D_28AABC, D_28AAFC, D_28AB00, D_28AB20, D_28AB24, D_28AB34
    .byte   1, 0, 0, 0; .4byte  D_27A4D4, D_27A534, D_27A538, D_27A598, D_27A59C, D_27A5FC, D_27A600
        .4byte  D_27A670, D_27A674, D_27A6D4, D_27A6D8, D_27A748, D_27A74C, D_27A76C, D_27A770, D_27A790
    .byte   1, 0, 0, 0; .4byte  D_28B240, D_28B2A0, D_28B2A4, D_28B304, D_28B308, D_28B368, D_28B36C
        .4byte  D_28B38C, D_28B390, D_28B3F0, D_28B3F4, D_28B454, D_28B458, D_28B4B8, D_28AD78, D_28AD88
    .byte   1, 0, 0, 0; .4byte  D_290488, D_2904B8, D_2904BC, D_2904DC, D_2904E0, D_290500, D_290504
        .4byte  D_290524, D_290528, D_290558, D_29055C, D_29058C, D_290590, D_2905A0, D_2905A4, D_2905B4
    .byte   1, 0, 0, 0; .4byte  D_2908F8, D_290928, D_29092C, D_29095C, D_290960, D_290990, D_290994
        .4byte  D_2909C4, D_2909C8, D_2909F8, D_2909FC, D_290A2C, D_290A30, D_290A40, D_290A44, D_290A54
    .byte   1, 0, 0, 0; .4byte  D_2905B8, D_2905D8, D_2905DC, D_2905FC, D_290600, D_290620, D_290624
        .4byte  D_290644, D_290648, D_290678, D_29067C, D_2906AC, D_2906B0, D_2906C0, D_2906C4, D_2906D4
    .byte   1, 0, 0, 0; .4byte  D_27AC8C, D_27ACCC, D_27ACD0, D_27AD10, D_27AD14, D_27AD64, D_27AD68
        .4byte  D_27ADA8, D_27ADAC, D_27ADFC, D_27AE00, D_27AE60, D_27AE64, D_27AE74, D_27AE78, D_27AE88
    .byte   1, 0, 0, 0; .4byte  D_2914E8, D_291538, D_29153C, D_29157C, D_291580, D_2915C0, D_2915C4
        .4byte  D_291604, D_291608, D_291648, D_29164C, D_29168C, D_291690, D_2916A0, D_2916A4, D_2916B4
    .byte   1, 0, 0, 0; .4byte  D_27B38C, D_27B3CC, D_27B3D0, D_27B410, D_27B414, D_27B454, D_27B458
        .4byte  D_27B488, D_27B48C, D_27B4BC, D_27B4C0, D_27B4F0, D_27B4F4, D_27B504, D_27B508, D_27B518
    .byte   1, 0, 0, 0; .4byte  D_2811E8, D_281228, D_28122C, D_28125C, D_281260, D_281290, D_281294
        .4byte  D_2812B4, D_2812B8, D_2812D8, D_2812DC, D_2812FC, D_279C08, D_279C18, D_279C1C, D_279C2C
    .byte   1, 0, 0, 0; .4byte  D_290E38, D_290E68, D_290E6C, D_290E9C, D_290EA0, D_290ED0, D_290ED4
        .4byte  D_290F04, D_290F08, D_290F38, D_290F3C, D_290F6C, D_290F70, D_290F80, D_290F84, D_290F94
    .byte   1, 0, 0, 0; .4byte  D_290318, D_290348, D_29034C, D_29037C, D_290380, D_2903C0, D_2903C4
        .4byte  D_2903E4, D_2903E8, D_290418, D_29041C, D_29045C, D_290460, D_290470, D_290474, D_290484
    .byte   1, 0, 0, 0; .4byte  D_279E3C, D_279E7C, D_279E80, D_279EC0, D_279EC4, D_279F04, D_279F08
        .4byte  D_279F28, D_279F2C, D_279FBC, D_279FC0, D_27A000, D_27A004, D_27A024, D_27A028, D_27A0A8
    .byte   1, 0, 0, 0; .4byte  D_279C6C, D_279CAC, D_279CB0, D_279CF0, D_279CF4, D_279D44, D_279D48
        .4byte  D_279D88, D_279D8C, D_279DCC, D_279DD0, D_279E10, D_279E14, D_279E24, D_279E28, D_279E38
    .byte   1, 0, 0, 0; .4byte  D_27A0AC, D_27A10C, D_27A110, D_27A170, D_27A174, D_27A1D4, D_27A1D8
        .4byte  D_27A1F8, D_27A1FC, D_27A21C, D_27A220, D_27A240, D_279C08, D_279C18, D_279C1C, D_279C2C
    .byte   1, 0, 0, 0; .4byte  D_28F898, D_28F8E8, D_28F8EC, D_28F92C, D_28F930, D_28F980, D_28F984
        .4byte  D_28F9A4, D_28F9A8, D_28F9D8, D_28F9DC, D_28F9FC, D_28FA00, D_28FA10, D_28FA14, D_28FA24
    .byte   1, 0, 0, 0; .4byte  D_28B084, D_28B0C4, D_28B0C8, D_28B108, D_28B10C, D_28B14C, D_28B150
        .4byte  D_28B190, D_28B194, D_28B1B4, D_28B1B8, D_28B1F8, D_28B1FC, D_28B23C, D_28AD8C, D_28AD9C
    .byte   1, 0, 0, 0; .4byte  D_290098, D_2900C8, D_2900CC, D_2900EC, D_2900F0, D_290110, D_290114
        .4byte  D_290144, D_290148, D_290168, D_29016C, D_2901AC, D_2901B0, D_2901C0, D_2901C4, D_2901D4
    .byte   1, 0, 0, 0; .4byte  D_27B9FC, D_27BA2C, D_27BA30, D_27BA70, D_27BA74, D_27BA94, D_27BA98
        .4byte  D_27BAB8, D_27BABC, D_27BADC, D_27BAE0, D_27BB00, D_27BB04, D_27BB24, D_27BB28, D_27BB38
    .byte   1, 0, 0, 0; .4byte  D_27A92C, D_27A96C, D_27A970, D_27A9B0, D_27A9B4, D_27A9F4, D_27A9F8
        .4byte  D_27AA18, D_27AA1C, D_27AA3C, D_27AA40, D_27AA80, D_27AA84, D_27AAA4, D_27AAA8, D_27AAB8
    .byte   1, 0, 0, 0; .4byte  D_27AABC, D_27AB0C, D_27AB10, D_27AB50, D_27AB54, D_27AB94, D_27AB98
        .4byte  D_27ABD8, D_27ABDC, D_27AC1C, D_27AC20, D_27AC60, D_27AC64, D_27AC74, D_27AC78, D_27AC88
    .byte   1, 0, 0, 0; .4byte  D_28AB38, D_28AB98, D_28AB9C, D_28ABFC, D_28AC00, D_28AC60, D_28AC64
        .4byte  D_28ACA4, D_28ACA8, D_28ACE8, D_28ACEC, D_28AD2C, D_28AD30, D_28AD50, D_28AD54, D_28AD74
    .byte   1, 0, 0, 0; .4byte  D_28AB38, D_28AB98, D_28AB9C, D_28ABFC, D_28AC00, D_28AC60, D_28AC64
        .4byte  D_28ACA4, D_28ACA8, D_28ACE8, D_28ACEC, D_28AD2C, D_28AD30, D_28AD50, D_28AD54, D_28AD74
    .byte   1, 0, 0, 0; .4byte  D_28AB38, D_28AB98, D_28AB9C, D_28ABFC, D_28AC00, D_28AC60, D_28AC64
        .4byte  D_28ACA4, D_28ACA8, D_28ACE8, D_28ACEC, D_28AD2C, D_28AD30, D_28AD50, D_28AD54, D_28AD74
    .byte   1, 0, 0, 0; .4byte  D_28FC88, D_28FCB8, D_28FCBC, D_28FCDC, D_28FCE0, D_28FD10, D_28FD14
        .4byte  D_28FD34, D_28FD38, D_28FD58, D_28FD5C, D_28FD8C, D_28FD90, D_28FDA0, D_28FDA4, D_28FDB4
    .byte   1, 0, 0, 0; .4byte  D_27FF7C, D_27FFBC, D_27FFC0, D_280000, D_280004, D_280044, D_280048
        .4byte  D_280088, D_28008C, D_2800CC, D_2800D0, D_280110, D_280114, D_280164, D_280168, D_280178
    .byte   1, 0, 0, 0; .4byte  D_28017C, D_2801BC, D_2801C0, D_280200, D_280204, D_280244, D_280248
        .4byte  D_280288, D_28028C, D_2802CC, D_2802D0, D_280310, D_280314, D_280334, D_28ADA0, D_28ADB0
    .byte   1, 0, 0, 0; .4byte  D_28FA28, D_28FA58, D_28FA5C, D_28FA7C, D_28FA80, D_28FAB0, D_28FAB4
        .4byte  D_28FAD4, D_28FAD8, D_28FAF8, D_28FAFC, D_28FB2C, D_28FB30, D_28FB40, D_28FB44, D_28FB54
    .byte   1, 0, 0, 0; .4byte  D_28FB58, D_28FB88, D_28FB8C, D_28FBBC, D_28FBC0, D_28FBF0, D_28FBF4
        .4byte  D_28FC14, D_28FC18, D_28FC38, D_28FC3C, D_28FC5C, D_28FC60, D_28FC70, D_28FC74, D_28FC84
    .byte   1, 0, 0, 0; .4byte  D_27A794, D_27A7D4, D_27A7D8, D_27A818, D_27A81C, D_27A85C, D_27A860
        .4byte  D_27A890, D_27A894, D_27A8D4, D_27A8D8, D_27A928, D_279C08, D_279C18, D_279C1C, D_279C2C
    .byte   1, 0, 0, 0; .4byte  D_27D3FC, D_27D41C, D_27D420, D_27D440, D_27D444, D_27D464, D_27D468
        .4byte  D_27D498, D_27D49C, D_27D4CC, D_27D4D0, D_27D510, D_27D514, D_27D524, D_27D528, D_27D548
    .byte   1, 0, 0, 0; .4byte  D_2818C0, D_281920, D_281924, D_281984, D_281988, D_2819E8, D_2819EC
        .4byte  D_281A2C, D_281A30, D_281A70, D_281A74, D_281AB4, D_281AB8, D_281AC8, D_281ACC, D_281ADC
    .byte   1, 0, 0, 0; .4byte  D_27D29C, D_27D2BC, D_27D2C0, D_27D2E0, D_27D2E4, D_27D304, D_27D308
        .4byte  D_27D328, D_27D32C, D_27D34C, D_27D350, D_27D3A0, D_27D3A4, D_27D3D4, D_27D3D8, D_27D3F8
    .byte   1, 0, 0, 0; .4byte  D_27D3FC, D_27D41C, D_27D420, D_27D440, D_27D444, D_27D464, D_27D468
        .4byte  D_27D498, D_27D49C, D_27D4CC, D_27D4D0, D_27D510, D_27D514, D_27D524, D_27D528, D_27D548
    .byte   1, 0, 0, 0; .4byte  D_2818C0, D_281920, D_281924, D_281984, D_281988, D_2819E8, D_2819EC
        .4byte  D_281A2C, D_281A30, D_281A70, D_281A74, D_281AB4, D_281AB8, D_281AC8, D_281ACC, D_281ADC
    .byte   1, 0, 0, 0; .4byte  D_27D29C, D_27D2BC, D_27D2C0, D_27D2E0, D_27D2E4, D_27D304, D_27D308
        .4byte  D_27D328, D_27D32C, D_27D34C, D_27D350, D_27D3A0, D_27D3A4, D_27D3D4, D_27D3D8, D_27D3F8
    .byte   1, 0, 0, 0; .4byte  D_290488, D_2904B8, D_2904BC, D_2904DC, D_2904E0, D_290500, D_290504
        .4byte  D_290524, D_290528, D_290558, D_29055C, D_29058C, D_290590, D_2905A0, D_2905A4, D_2905B4
    .byte   1, 0, 0, 0; .4byte  D_2908F8, D_290928, D_29092C, D_29095C, D_290960, D_290990, D_290994
        .4byte  D_2909C4, D_2909C8, D_2909F8, D_2909FC, D_290A2C, D_290A30, D_290A40, D_290A44, D_290A54
    .byte   1, 0, 0, 0; .4byte  D_2905B8, D_2905D8, D_2905DC, D_2905FC, D_290600, D_290620, D_290624
        .4byte  D_290644, D_290648, D_290678, D_29067C, D_2906AC, D_2906B0, D_2906C0, D_2906C4, D_2906D4
    .byte   1, 0, 0, 0; .4byte  D_290488, D_2904B8, D_2904BC, D_2904DC, D_2904E0, D_290500, D_290504
        .4byte  D_290524, D_290528, D_290558, D_29055C, D_29058C, D_290590, D_2905A0, D_2905A4, D_2905B4
    .byte   1, 0, 0, 0; .4byte  D_2908F8, D_290928, D_29092C, D_29095C, D_290960, D_290990, D_290994
        .4byte  D_2909C4, D_2909C8, D_2909F8, D_2909FC, D_290A2C, D_290A30, D_290A40, D_290A44, D_290A54
    .byte   1, 0, 0, 0; .4byte  D_280338, D_280368, D_28036C, D_28039C, D_2803A0, D_2803D0, D_2803D4
        .4byte  D_2803F4, D_2803F8, D_280418, D_28041C, D_28043C, D_280440, D_280460, D_280464, D_280474
    .byte   1, 0, 0, 0; .4byte  D_290488, D_2904B8, D_2904BC, D_2904DC, D_2904E0, D_290500, D_290504
        .4byte  D_290524, D_290528, D_290558, D_29055C, D_29058C, D_290590, D_2905A0, D_2905A4, D_2905B4
    .byte   1, 0, 0, 0; .4byte  D_2908F8, D_290928, D_29092C, D_29095C, D_290960, D_290990, D_290994
        .4byte  D_2909C4, D_2909C8, D_2909F8, D_2909FC, D_290A2C, D_290A30, D_290A40, D_290A44, D_290A54
    .byte   1, 0, 0, 0; .4byte  D_2905B8, D_2905D8, D_2905DC, D_2905FC, D_290600, D_290620, D_290624
        .4byte  D_290644, D_290648, D_290678, D_29067C, D_2906AC, D_2906B0, D_2906C0, D_2906C4, D_2906D4

# The track for all fighters when the byte 0x5DD4 is 3.
# Used by cam_set.
entry   opening_camera_track_3
    .byte   1, 0, 0, 0; .4byte  D_27B10C, D_27B16C, D_27B170, D_27B1D0, D_27B1D4, D_27B234, D_27B238
        .4byte  D_27B278, D_27B27C, D_27B2BC, D_27B2C0, D_27B300, D_27B304, D_27B324, D_27B328, D_27B388

# The same at the end of a match, when tetsuzan_finish is 2.
# Used by cam_victory.
entry   tetsuzan_camera_track
    .byte   1, 0, 0, 0; .4byte  D_27F97C, D_27F9EC, D_27F9F0, D_27FA60, D_27FA64, D_27FAD4, D_27FAD8
        .4byte  D_27FB48, D_27FB4C, D_27FBBC, D_27FBC0, D_27FC30, D_27FC34, D_27FCA4, D_27FCA8, D_27FD18

# GRACE: three camera tracks for the end of a match, by the byte 0x5DD4.
# Used by cam_victory.
entry   victory_camera_tracks
    .byte   1, 0, 0, 0; .4byte  D_28C778, D_28C7B8, D_28C7BC, D_28C7FC, D_28C800, D_28C840, D_28C844
        .4byte  D_28C884, D_28C888, D_28C8C8, D_28C8CC, D_28C90C, D_28C910, D_28C950, D_28C954, D_28C994
    .byte   1, 0, 0, 0; .4byte  D_28C998, D_28C9C8, D_28C9CC, D_28CA0C, D_28CA10, D_28CA50, D_28CA54
        .4byte  D_28CAA4, D_28CAA8, D_28CAD8, D_28CADC, D_28CB1C, D_28CB20, D_28CB50, D_28CB54, D_28CB84
    .byte   1, 0, 0, 0; .4byte  D_28CB88, D_28CBD8, D_28CBDC, D_28CC3C, D_28CC40, D_28CC90, D_28CC94
        .4byte  D_28CCF4, D_28CCF8, D_28CD58, D_28CD5C, D_28CDAC, D_28CDB0, D_28CE00, D_28CE04, D_28CE54
    .byte   1, 0, 0, 0; .4byte  D_27F40C, D_27F44C, D_27F450, D_27F490, D_27F494, D_27F4D4, D_27F4D8
        .4byte  D_27F518, D_27F51C, D_27F55C, D_27F560, D_27F5A0, D_27F5A4, D_27F5E4, D_27F5E8, D_27F628
    .byte   1, 0, 0, 0; .4byte  D_27F62C, D_27F66C, D_27F670, D_27F6B0, D_27F6B4, D_27F6F4, D_27F6F8
        .4byte  D_27F738, D_27F73C, D_27F77C, D_27F780, D_27F7C0, D_27F7C4, D_27F804, D_27F808, D_27F848
    .byte   1, 0, 0, 0; .4byte  D_27F84C, D_27F86C, D_27F870, D_27F890, D_27F894, D_27F8B4, D_27F8B8
        .4byte  D_27F8D8, D_27F8DC, D_27F90C, D_27F910, D_27F930, D_27F934, D_27F954, D_27F958, D_27F978
    .byte   1, 0, 0, 0; .4byte  D_28D398, D_28D3D8, D_28D3DC, D_28D41C, D_28D420, D_28D460, D_28D464
        .4byte  D_28D4A4, D_28D4A8, D_28D4E8, D_28D4EC, D_28D52C, D_28D530, D_28D570, D_28D574, D_28D5B4
    .byte   1, 0, 0, 0; .4byte  D_287458, D_287498, D_28749C, D_2874DC, D_2874E0, D_287520, D_287524
        .4byte  D_287564, D_287568, D_2875A8, D_2875AC, D_2875EC, D_2875F0, D_287630, D_287634, D_287674
    .byte   1, 0, 0, 0; .4byte  D_28D5B8, D_28D628, D_28D62C, D_28D68C, D_28D690, D_28D6F0, D_28D6F4
        .4byte  D_28D764, D_28D768, D_28D7E8, D_28D7EC, D_28D85C, D_28D860, D_28D8C0, D_28D8C4, D_28D924
    .byte   1, 0, 0, 0; .4byte  D_282F60, D_282FA0, D_282FA4, D_282FE4, D_282FE8, D_283028, D_28302C
        .4byte  D_28306C, D_283070, D_2830B0, D_2830B4, D_2830F4, D_2830F8, D_283138, D_28313C, D_28317C
    .byte   1, 0, 0, 0; .4byte  D_27E80C, D_27E84C, D_27E850, D_27E890, D_27E894, D_27E8D4, D_27E8D8
        .4byte  D_27E918, D_27E91C, D_27E95C, D_27E960, D_27E9A0, D_27E9A4, D_27E9E4, D_27E9E8, D_27EA28
    .byte   1, 0, 0, 0; .4byte  D_27ED4C, D_27ED8C, D_27ED90, D_27EDD0, D_27EDD4, D_27EE14, D_27EE18
        .4byte  D_27EE58, D_27EE5C, D_27EE9C, D_27EEA0, D_27EEE0, D_27EEE4, D_27EF24, D_27EF28, D_27EF68
    .byte   1, 0, 0, 0; .4byte  D_291828, D_291868, D_29186C, D_2918AC, D_2918B0, D_2918F0, D_2918F4
        .4byte  D_291934, D_291938, D_291978, D_29197C, D_2919BC, D_2919C0, D_291A00, D_291A04, D_291A44
    .byte   1, 0, 0, 0; .4byte  D_28DF78, D_28DFB8, D_28DFBC, D_28DFFC, D_28E000, D_28E040, D_28E044
        .4byte  D_28E084, D_28E088, D_28E0C8, D_28E0CC, D_28E10C, D_28E110, D_28E150, D_28E154, D_28E194
    .byte   1, 0, 0, 0; .4byte  D_2822A0, D_2822E0, D_2822E4, D_282324, D_282328, D_282368, D_28236C
        .4byte  D_2823AC, D_2823B0, D_2823F0, D_2823F4, D_282434, D_282438, D_282478, D_28247C, D_2824BC
    .byte   1, 0, 0, 0; .4byte  D_281300, D_281340, D_281344, D_281384, D_281388, D_2813D8, D_2813DC
        .4byte  D_28141C, D_281420, D_281460, D_281464, D_2814A4, D_2814A8, D_2814E8, D_2814EC, D_28152C
    .byte   1, 0, 0, 0; .4byte  D_27EA2C, D_27EA8C, D_27EA90, D_27EAF0, D_27EAF4, D_27EB54, D_27EB58
        .4byte  D_27EBB8, D_27EBBC, D_27EC1C, D_27EC20, D_27EC80, D_27EC84, D_27ECE4, D_27ECE8, D_27ED48
    .byte   1, 0, 0, 0; .4byte  D_281530, D_281560, D_281564, D_281594, D_281598, D_2815D8, D_2815DC
        .4byte  D_28160C, D_281610, D_281640, D_281644, D_281674, D_281678, D_281698, D_28169C, D_2816BC
    .byte   1, 0, 0, 0; .4byte  D_28E8F8, D_28E918, D_28E91C, D_28E93C, D_28E940, D_28E960, D_28E964
        .4byte  D_28E984, D_28E988, D_28E9A8, D_28E9AC, D_28E9CC, D_28E9D0, D_28E9F0, D_28E9F4, D_28EA14
    .byte   1, 0, 0, 0; .4byte  D_28EA18, D_28EA68, D_28EA6C, D_28EABC, D_28EAC0, D_28EB10, D_28EB14
        .4byte  D_28EB64, D_28EB68, D_28EBB8, D_28EBBC, D_28EC0C, D_28EC10, D_28EC30, D_28EC34, D_28EC54
    .byte   1, 0, 0, 0; .4byte  D_28EC58, D_28ECB8, D_28ECBC, D_28ED0C, D_28ED10, D_28ED60, D_28ED64
        .4byte  D_28EDB4, D_28EDB8, D_28EE08, D_28EE0C, D_28EE5C, D_28EE60, D_28EEB0, D_28EEB4, D_28EF04
    .byte   1, 0, 0, 0; .4byte  D_28BD88, D_28BE08, D_28BE0C, D_28BE8C, D_28BE90, D_28BF20, D_28BF24
        .4byte  D_28BFA4, D_28BFA8, D_28C028, D_28C02C, D_28C0BC, D_28C0C0, D_28C140, D_28C144, D_28C1C4
    .byte   1, 0, 0, 0; .4byte  D_28C1C8, D_28C218, D_28C21C, D_28C26C, D_28C270, D_28C2C0, D_28C2C4
        .4byte  D_28C304, D_28C308, D_28C358, D_28C35C, D_28C3AC, D_28C3B0, D_28C400, D_28C404, D_28C454
    .byte   1, 0, 0, 0; .4byte  D_28F228, D_28F268, D_28F26C, D_28F2AC, D_28F2B0, D_28F2F0, D_28F2F4
        .4byte  D_28F334, D_28F338, D_28F378, D_28F37C, D_28F3BC, D_28F3C0, D_28F400, D_28F404, D_28F444
    .byte   1, 0, 0, 0; .4byte  D_28C458, D_28C4B8, D_28C4BC, D_28C51C, D_28C520, D_28C580, D_28C584
        .4byte  D_28C5E4, D_28C5E8, D_28C648, D_28C64C, D_28C6AC, D_28C6B0, D_28C710, D_28C714, D_28C774
    .byte   1, 0, 0, 0; .4byte  D_281F20, D_281F40, D_281F44, D_281F64, D_281F68, D_281F88, D_281F8C
        .4byte  D_281FAC, D_281FB0, D_281FD0, D_281FD4, D_281FF4, D_281FF8, D_282018, D_28201C, D_28203C
    .byte   1, 0, 0, 0; .4byte  D_28D278, D_28D298, D_28D29C, D_28D2BC, D_28D2C0, D_28D2E0, D_28D2E4
        .4byte  D_28D304, D_28D308, D_28D328, D_28D32C, D_28D34C, D_28D350, D_28D370, D_28D374, D_28D394
    .byte   1, 0, 0, 0; .4byte  D_28E528, D_28E558, D_28E55C, D_28E58C, D_28E590, D_28E5C0, D_28E5C4
        .4byte  D_28E5F4, D_28E5F8, D_28E638, D_28E63C, D_28E66C, D_28E670, D_28E690, D_28E694, D_28E6B4
    .byte   1, 0, 0, 0; .4byte  D_28E528, D_28E558, D_28E55C, D_28E58C, D_28E590, D_28E5C0, D_28E5C4
        .4byte  D_28E5F4, D_28E5F8, D_28E638, D_28E63C, D_28E66C, D_28E670, D_28E690, D_28E694, D_28E6B4
    .byte   1, 0, 0, 0; .4byte  D_28E528, D_28E558, D_28E55C, D_28E58C, D_28E590, D_28E5C0, D_28E5C4
        .4byte  D_28E5F4, D_28E5F8, D_28E638, D_28E63C, D_28E66C, D_28E670, D_28E690, D_28E694, D_28E6B4
    .byte   1, 0, 0, 0; .4byte  D_28FDB8, D_28FE28, D_28FE2C, D_28FE9C, D_28FEA0, D_28FF10, D_28FF14
        .4byte  D_28FF84, D_28FF88, D_28FFF8, D_28FFFC, D_29006C, D_290070, D_290080, D_290084, D_290094
    .byte   1, 0, 0, 0; .4byte  D_28ADDC, D_28ADFC, D_28AE00, D_28AE20, D_28AE24, D_28AE44, D_28AE48
        .4byte  D_28AE68, D_28AE6C, D_28AE8C, D_28AE90, D_28AEB0, D_28AEB4, D_28AF04, D_28ADB4, D_28ADC4
    .byte   1, 0, 0, 0; .4byte  D_28AF08, D_28AF48, D_28AF4C, D_28AF8C, D_28AF90, D_28AFD0, D_28AFD4
        .4byte  D_28AFF4, D_28AFF8, D_28B018, D_28B01C, D_28B03C, D_28B040, D_28B080, D_28ADC8, D_28ADD8
    .byte   1, 0, 0, 0; .4byte  D_28F448, D_28F488, D_28F48C, D_28F4CC, D_28F4D0, D_28F510, D_28F514
        .4byte  D_28F554, D_28F558, D_28F5A8, D_28F5AC, D_28F5EC, D_28F5F0, D_28F630, D_28F634, D_28F674
    .byte   1, 0, 0, 0; .4byte  D_2906D8, D_290718, D_29071C, D_29075C, D_290760, D_2907A0, D_2907A4
        .4byte  D_2907E4, D_2907E8, D_290828, D_29082C, D_29086C, D_290870, D_2908B0, D_2908B4, D_2908F4
    .byte   1, 0, 0, 0; .4byte  D_28F678, D_28F6B8, D_28F6BC, D_28F6FC, D_28F700, D_28F740, D_28F744
        .4byte  D_28F784, D_28F788, D_28F7C8, D_28F7CC, D_28F80C, D_28F810, D_28F850, D_28F854, D_28F894
    .byte   1, 0, 0, 0; .4byte  D_28D928, D_28D988, D_28D98C, D_28D9EC, D_28D9F0, D_28DA50, D_28DA54
        .4byte  D_28DAB4, D_28DAB8, D_28DB28, D_28DB2C, D_28DB8C, D_28DB90, D_28DBF0, D_28DBF4, D_28DC54
    .byte   1, 0, 0, 0; .4byte  D_281AE0, D_281B20, D_281B24, D_281B64, D_281B68, D_281BA8, D_281BAC
        .4byte  D_281BEC, D_281BF0, D_281C30, D_281C34, D_281C74, D_281C78, D_281C88, D_281C8C, D_281C9C
    .byte   1, 0, 0, 0; .4byte  D_28DC58, D_28DCB8, D_28DCBC, D_28DD1C, D_28DD20, D_28DD80, D_28DD84
        .4byte  D_28DDE4, D_28DDE8, D_28DE48, D_28DE4C, D_28DEAC, D_28DEB0, D_28DF10, D_28DF14, D_28DF74
    .byte   1, 0, 0, 0; .4byte  D_28D928, D_28D988, D_28D98C, D_28D9EC, D_28D9F0, D_28DA50, D_28DA54
        .4byte  D_28DAB4, D_28DAB8, D_28DB28, D_28DB2C, D_28DB8C, D_28DB90, D_28DBF0, D_28DBF4, D_28DC54
    .byte   1, 0, 0, 0; .4byte  D_281AE0, D_281B20, D_281B24, D_281B64, D_281B68, D_281BA8, D_281BAC
        .4byte  D_281BEC, D_281BF0, D_281C30, D_281C34, D_281C74, D_281C78, D_281C88, D_281C8C, D_281C9C
    .byte   1, 0, 0, 0; .4byte  D_28DC58, D_28DCB8, D_28DCBC, D_28DD1C, D_28DD20, D_28DD80, D_28DD84
        .4byte  D_28DDE4, D_28DDE8, D_28DE48, D_28DE4C, D_28DEAC, D_28DEB0, D_28DF10, D_28DF14, D_28DF74
    .byte   1, 0, 0, 0; .4byte  D_285F98, D_285FB8, D_285FBC, D_285FDC, D_285FE0, D_286000, D_286004
        .4byte  D_286034, D_286038, D_286068, D_28606C, D_28609C, D_2860A0, D_2860B0, D_2860B4, D_2860C4
    .byte   1, 0, 0, 0; .4byte  D_285E68, D_285E88, D_285E8C, D_285EAC, D_285EB0, D_285ED0, D_285ED4
        .4byte  D_285F04, D_285F08, D_285F38, D_285F3C, D_285F6C, D_285F70, D_285F80, D_285F84, D_285F94
    .byte   1, 0, 0, 0; .4byte  D_285D38, D_285D58, D_285D5C, D_285D7C, D_285D80, D_285DA0, D_285DA4
        .4byte  D_285DD4, D_285DD8, D_285E08, D_285E0C, D_285E3C, D_285E40, D_285E50, D_285E54, D_285E64
    .byte   1, 0, 0, 0; .4byte  D_291A48, D_291A68, D_291A6C, D_291A8C, D_291A90, D_291AB0, D_291AB4
        .4byte  D_291AD4, D_291AD8, D_291AF8, D_291AFC, D_291B1C, D_291B20, D_291B30, D_291B34, D_291B44
    .byte   1, 0, 0, 0; .4byte  D_291A48, D_291A68, D_291A6C, D_291A8C, D_291A90, D_291AB0, D_291AB4
        .4byte  D_291AD4, D_291AD8, D_291AF8, D_291AFC, D_291B1C, D_291B20, D_291B30, D_291B34, D_291B44
    .byte   1, 0, 0, 0; .4byte  D_291A48, D_291A68, D_291A6C, D_291A8C, D_291A90, D_291AB0, D_291AB4
        .4byte  D_291AD4, D_291AD8, D_291AF8, D_291AFC, D_291B1C, D_291B20, D_291B30, D_291B34, D_291B44
