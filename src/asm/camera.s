/* FUNC 0x18E18 0x5810 */
/* DATA 0x111390 */
# The camera and the picture
#
# The camera, and with it the whole picture: once a frame the task "camera" moves the camera and
# then draws effects, fighters and stage in their order, with their light. What the camera does is
# its mode, a number from 0 to 40 at 0xE2 of its record; cam_mode_routines has the routine for
  # each. The game has names for the modes, for its debug window CAMERA_INFO (cam_mode_words), and the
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
    getf    f1, camera_load_defaults_0_45   # 0.45
    getf    f2, camera_load_defaults_2_2    # 2.2
    getf    f3, camera_load_defaults_1_9    # 1.9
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
    getf    f6, camera_0_01                 # 0.01
    putf    f1, swing_light_x_vec
    putf    f2, swing_light_y_vec
    putf    f3, swing_light_z_vec
    putf    f4, swing_light_ambi
    putf    f5, swing_light_intensity
    putf    f6, camera_written_only_1
    putf    f6, camera_written_only_2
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
    getf    f4, camera_2_4142137            # 2.4142137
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
    getf    f3, camera_draw_view_window_right  # 496.0
    getf    f4, camera_draw_view_window_bottom  # 384.0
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
    getf    f3, camera_draw_view_window_right_2  # 496.0
    getf    f4, camera_draw_view_window_bottom_2  # 384.0
    flag_on pmg_flags, 28
    putf    f1, view_window_left
    putf    f2, view_window_top
    putf    f3, view_window_right
    putf    f4, view_window_bottom
    b       .L_197F8
.L_197A8:
    lfs     f1, FLT_0(0)
    getf    f2, vs_view_top                 # 62.0
    getf    f3, camera_draw_view_window_right_3  # 496.0
    getf    f4, camera_draw_view_window_bottom_3  # 384.0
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
    getf    f3, camera_draw_view_window_right_4  # 496.0
    getf    f4, camera_draw_view_window_bottom_4  # 384.0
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
    getf    f10, find_on_screen_496         # 496.0
    getf    f11, find_on_screen_384         # 384.0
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
    addr    r3, xpos_text                   # "xpos  %8f"
    fmr     f1, f12
    li      r4, 2
    li      r5, 7
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, ypos_text                   # "ypos  %8f"
    fmr     f1, f13
    li      r4, 2
    li      r5, 8
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, zpos_text                   # "zpos  %8f"
    fmr     f1, f14
    li      r4, 2
    li      r5, 9
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, ixpos_text                  # "ixpos %8f"
    fmr     f1, f15
    li      r4, 2
    li      r5, 10
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, iypos_text                  # "iypos %8f"
    fmr     f1, f16
    li      r4, 2
    li      r5, 11
    bl      print_float
    addi    r1, r1, 16
    addi    r1, r1, -16
    addr    r3, izpos_text                  # "izpos %8f"
    fmr     f1, f17
    li      r4, 2
    li      r5, 12
    bl      print_float
    addi    r1, r1, 16
    print   camera_test_mode_text, 2, 3     # "camera test mode"
    print   speed_change_1p_g_double_text_2, 2, 4  # "speed change(1p:G double click)"
    getf    f1, test_step_size
    addi    r1, r1, -16
    addr    r3, spd_text_2                  # "SPD: %8f"
    li      r4, 2
    li      r5, 5
    bl      print_float
    addi    r1, r1, 16
    print   xpos_1p_l_r_text_2, 35, 3       # "xpos        (1p: L  , R  )"
    print   ypos_1p_u_d_text_2, 35, 4       # "ypos        (1p: U  , D  )"
    print   zpos_1p_pk_u_pk_d_text_2, 35, 5  # "zpos        (1p:PK+U,PK+D)"
    print   ixpos_2p_u_d_text, 35, 6        # "ixpos       (2p: U  , D  )"
    print   iypos_2p_l_r_text, 35, 7        # "iypos       (2p: L  , R  )"
    print   izpos_2p_pk_l_pk_r_text, 35, 8  # "izpos       (2p:PK+L,PK+R)"
    print   speed_up_pos_1p_g_text_2, 35, 9  # "speed up pos(1p: G       )"
    print   all_pos_clr_1p_pk_s_text, 35, 11  # "all pos clr (1p: PK+S    )"
    print   text_1p_look_2p_p_s, 35, 13     # "1P look     (2p: P+S     )"
    print   text_2p_look_2p_k_s, 35, 14     # "2P look     (2p: K+S     )"
    print   center_look_2p_pk_s_text, 35, 15  # "center look (2p: PK+S    )"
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
    getf    f1, cam_game_init_0_7           # 0.7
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
    getf    f4, cam_game_0_12               # 0.12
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
    getf    f4, fight_camera_follow_0_12    # 0.12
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
    getf    f4, cam_set_to_game_2_4142      # 2.4142
    stfs    f4, 0xA8(r12)
    getf    f1, cam_set_to_game_0_7         # 0.7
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
    getf    f4, cam_adv_replay_0_12         # 0.12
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

entry   camera_load_defaults_0_45
    .float  0.45

entry   camera_load_defaults_2_2
    .float  2.2

entry   camera_load_defaults_1_9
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

entry   camera_0_01
    .float  0.01

entry   cam_test_aim_z_start
    .float  2.0

entry   cam_z_start
    .float  -5.0

entry   camera_2_4142137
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

entry   camera_draw_view_window_right
    .float  496.0

entry   camera_draw_view_window_bottom
    .float  384.0

entry   camera_draw_view_window_right_2
    .float  496.0

entry   camera_draw_view_window_bottom_2
    .float  384.0

entry   vs_view_top
    .float  62.0

entry   camera_draw_view_window_right_3
    .float  496.0

entry   camera_draw_view_window_bottom_3
    .float  384.0

entry   camera_draw_view_window_right_4
    .float  496.0

entry   camera_draw_view_window_bottom_4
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

entry   find_on_screen_496
    .float  496.0

entry   find_on_screen_384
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

entry   cam_game_init_0_7
    .float  0.7

entry   cam_game_0_12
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

entry   fight_camera_follow_0_12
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

entry   cam_set_to_game_2_4142
    .float  2.4142

entry   cam_set_to_game_0_7
    .float  0.7

entry   cam_set_to_game_dist
    .float  1.3

entry   cam_sic_shift_x
    .float  219.494

entry   cam_sic_shift_y
    .float  -46.54846

entry   cam_sic_shift_z
    .float  375.332

entry   cam_adv_replay_0_12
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
    .4byte  sko_0_track, sko_1_track, sko_2_track, sko_3_track, sko_4_track, sko_5_track
    .4byte  sko_5_track

# Track 0 of sko_camera_tracks.
entry   sko_0_track
    .4byte  0, sko_0_x, sko_0_x_n, sko_0_y, sko_0_y_n, sko_0_z
    .4byte  sko_0_z_n, sko_0_at_x, sko_0_at_x_n, sko_0_at_y, sko_0_at_y_n, sko_0_at_z
    .4byte  sko_0_at_z_n, sko_0_view_ang, sko_0_view_ang_n, sko_0_zang, sko_0_zang_n

# Track 1 of sko_camera_tracks.
entry   sko_1_track
    .4byte  0, sko_1_x, sko_1_x_n, sko_1_y, sko_1_y_n, sko_1_z
    .4byte  sko_1_z_n, sko_1_at_x, sko_1_at_x_n, sko_1_at_y, sko_1_at_y_n, sko_1_at_z
    .4byte  sko_1_at_z_n, sko_1_view_ang, sko_1_view_ang_n, sko_1_zang, sko_1_zang_n

# Track 2 of sko_camera_tracks.
entry   sko_2_track
    .4byte  0, sko_2_x, sko_2_x_n, sko_2_y, sko_2_y_n, sko_2_z
    .4byte  sko_2_z_n, sko_2_at_x, sko_2_at_x_n, sko_2_at_y, sko_2_at_y_n, sko_2_at_z
    .4byte  sko_2_at_z_n, sko_2_view_ang, sko_2_view_ang_n, sko_2_zang, sko_2_zang_n

# Track 3 of sko_camera_tracks.
entry   sko_3_track
    .4byte  0, sko_3_x, sko_3_x_n, sko_3_y, sko_3_y_n, sko_3_z
    .4byte  sko_3_z_n, sko_3_at_x, sko_3_at_x_n, sko_3_at_y, sko_3_at_y_n, sko_3_at_z
    .4byte  sko_3_at_z_n, sko_3_view_ang, sko_3_view_ang_n, sko_3_zang, sko_3_zang_n

# Track 4 of sko_camera_tracks.
entry   sko_4_track
    .4byte  0, sko_4_x, sko_4_x_n, sko_4_y, sko_4_y_n, sko_4_z
    .4byte  sko_4_z_n, sko_4_at_x, sko_4_at_x_n, sko_4_at_y, sko_4_at_y_n, sko_4_at_z
    .4byte  sko_4_at_z_n, sko_4_view_ang, sko_4_view_ang_n, sko_4_zang, sko_4_zang_n

# Track 5 of sko_camera_tracks.
entry   sko_5_track
    .2byte  256, 0; .4byte  sko_5_x, sko_5_x_n, sko_5_y, sko_5_y_n, sko_5_z, sko_5_z_n, sko_5_at_x
        .4byte  sko_5_at_x_n, sko_5_at_y, sko_5_at_y_n, sko_5_at_z, sko_5_at_z_n, sko_5_view_ang
        .4byte  sko_5_view_ang_n, sko_5_zang, sko_5_zang_n
entry   scene_9_track
    .2byte  256, 0
        .4byte  scene_9_x, scene_9_x_n, scene_9_y, scene_9_y_n, scene_9_z, scene_9_z_n, scene_9_at_x
        .4byte  scene_9_at_x_n, scene_9_at_y, scene_9_at_y_n, scene_9_at_z, scene_9_at_z_n
        .4byte  scene_9_view_ang, scene_9_view_ang_n, scene_9_zang, scene_9_zang_n
entry   scene_14_track
    .2byte  256, 0
        .4byte  scene_14_x, scene_14_x_n, scene_14_y, scene_14_y_n, scene_14_z, scene_14_z_n
        .4byte  scene_14_at_x, scene_14_at_x_n, scene_14_at_y, scene_14_at_y_n, scene_14_at_z
        .4byte  scene_14_at_z_n, scene_14_view_ang, scene_14_view_ang_n, scene_14_zang, scene_14_zang_n
entry   scene_1_track
    .2byte  256, 0
        .4byte  scene_1_x, scene_1_x_n, scene_1_y, scene_1_y_n, scene_1_z, scene_1_z_n, scene_1_at_x
        .4byte  scene_1_at_x_n, scene_1_at_y, scene_1_at_y_n, scene_1_at_z, scene_1_at_z_n
        .4byte  scene_1_view_ang, scene_1_view_ang_n, scene_1_zang, scene_1_zang_n
entry   scene_5_track
    .2byte  256, 0
        .4byte  scene_5_x, scene_5_x_n, scene_5_y, scene_5_y_n, scene_5_z, scene_5_z_n, scene_5_at_x
        .4byte  scene_5_at_x_n, scene_5_at_y, scene_5_at_y_n, scene_5_at_z, scene_5_at_z_n
        .4byte  scene_5_view_ang, scene_5_view_ang_n, scene_5_zang, scene_5_zang_n
entry   scene_4_track
    .2byte  256, 0
        .4byte  scene_4_x, scene_4_x_n, scene_4_y, scene_4_y_n, scene_4_z, scene_4_z_n, scene_4_at_x
        .4byte  scene_4_at_x_n, scene_4_at_y, scene_4_at_y_n, scene_4_at_z, scene_4_at_z_n
        .4byte  scene_4_view_ang, scene_4_view_ang_n, scene_4_zang, scene_4_zang_n
entry   scene_6_track
    .2byte  256, 0
        .4byte  scene_6_x, scene_6_x_n, scene_6_y, scene_6_y_n, scene_6_z, scene_6_z_n, scene_6_at_x
        .4byte  scene_6_at_x_n, scene_6_at_y, scene_6_at_y_n, scene_6_at_z, scene_6_at_z_n
        .4byte  scene_6_view_ang, scene_6_view_ang_n, scene_6_zang, scene_6_zang_n
entry   scene_13_track
    .2byte  256, 0
        .4byte  scene_13_x, scene_13_x_n, scene_13_y, scene_13_y_n, scene_13_z, scene_13_z_n
        .4byte  scene_13_at_x, scene_13_at_x_n, scene_13_at_y, scene_13_at_y_n, scene_13_at_z
        .4byte  scene_13_at_z_n, scene_13_view_ang, scene_13_view_ang_n, scene_13_zang, scene_13_zang_n
entry   scene_2_track
    .2byte  256, 0
        .4byte  scene_2_x, scene_2_x_n, scene_2_y, scene_2_y_n, scene_2_z, scene_2_z_n, scene_2_at_x
        .4byte  scene_2_at_x_n, scene_2_at_y, scene_2_at_y_n, scene_2_at_z, scene_2_at_z_n
        .4byte  scene_2_view_ang, scene_2_view_ang_n, scene_2_zang, scene_2_zang_n
entry   scene_8_track
    .2byte  256, 0
        .4byte  scene_8_x, scene_8_x_n, scene_8_y, scene_8_y_n, scene_8_z, scene_8_z_n, scene_8_at_x
        .4byte  scene_8_at_x_n, scene_8_at_y, scene_8_at_y_n, scene_8_at_z, scene_8_at_z_n
        .4byte  scene_8_view_ang, scene_8_view_ang_n, scene_8_zang, scene_8_zang_n
entry   scene_10_track
    .2byte  256, 0
        .4byte  scene_10_x, scene_10_x_n, scene_10_y, scene_10_y_n, scene_10_z, scene_10_z_n
        .4byte  scene_10_at_x, scene_10_at_x_n, scene_10_at_y, scene_10_at_y_n, scene_10_at_z
        .4byte  scene_10_at_z_n, scene_10_view_ang, scene_10_view_ang_n, scene_10_zang, scene_10_zang_n
entry   scene_3_track
    .2byte  256, 0
        .4byte  scene_3_x, scene_3_x_n, scene_3_y, scene_3_y_n, scene_3_z, scene_3_z_n, scene_3_at_x
        .4byte  scene_3_at_x_n, scene_3_at_y, scene_3_at_y_n, scene_3_at_z, scene_3_at_z_n
        .4byte  scene_3_view_ang, scene_3_view_ang_n, scene_3_zang, scene_3_zang_n
entry   scene_12_track
    .2byte  256, 0
        .4byte  scene_12_x, scene_12_x_n, scene_12_y, scene_12_y_n, scene_12_z, scene_12_z_n
        .4byte  scene_12_at_x, scene_12_at_x_n, scene_12_at_y, scene_12_at_y_n, scene_12_at_z
        .4byte  scene_12_at_z_n, scene_12_view_ang, scene_12_view_ang_n, scene_12_zang, scene_12_zang_n
entry   scene_11_track
    .2byte  256, 0
        .4byte  scene_11_x, scene_11_x_n, scene_11_y, scene_11_y_n, scene_11_z, scene_11_z_n
        .4byte  scene_11_at_x, scene_11_at_x_n, scene_11_at_y, scene_11_at_y_n, scene_11_at_z
        .4byte  scene_11_at_z_n, scene_11_view_ang, scene_11_view_ang_n, scene_11_zang, scene_11_zang_n
entry   scene_7_track
    .2byte  256, 0
        .4byte  scene_7_x, scene_7_x_n, scene_7_y, scene_7_y_n, scene_7_z, scene_7_z_n, scene_7_at_x
        .4byte  scene_7_at_x_n, scene_7_at_y, scene_7_at_y_n, scene_7_at_z, scene_7_at_z_n
        .4byte  scene_7_view_ang, scene_7_view_ang_n, scene_7_zang, scene_7_zang_n
entry   scene_0_track
    .2byte  256, 0
        .4byte  scene_0_x, scene_0_x_n, scene_0_y, scene_0_y_n, scene_0_z, scene_0_z_n, scene_0_at_x
        .4byte  scene_0_at_x_n, scene_0_at_y, scene_0_at_y_n, scene_0_at_z, scene_0_at_z_n
        .4byte  scene_0_view_ang, scene_0_view_ang_n, scene_0_zang, scene_0_zang_n
    .2byte  256, 0
        .4byte  scene_0_b_x, scene_0_b_x_n, scene_0_b_y, scene_0_b_y_n, scene_0_b_z, scene_0_b_z_n
        .4byte  scene_0_b_at_x, scene_0_b_at_x_n, scene_0_b_at_y, scene_0_b_at_y_n, scene_0_b_at_z
        .4byte  scene_0_b_at_z_n, scene_0_b_view_ang, scene_0_b_view_ang_n, scene_0_b_zang
        .4byte  scene_0_b_zang_n

# The track of the replay in the attract mode; a second one follows that nothing uses.
# Used by cam_adv_replay.
entry   adv_replay_track
    .byte   0, 0, 0, 0
        .4byte  adv_replay_0_x, adv_replay_0_x_n, adv_replay_0_y, adv_replay_0_y_n, adv_replay_0_z
        .4byte  adv_replay_0_z_n, adv_replay_0_at_x, adv_replay_0_at_x_n, adv_replay_0_at_y
        .4byte  adv_replay_0_at_y_n, adv_replay_0_at_z, adv_replay_0_at_z_n, adv_replay_0_view_ang
        .4byte  adv_replay_0_view_ang_n, adv_replay_0_zang, adv_replay_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  adv_replay_1_x, adv_replay_1_x_n, adv_replay_1_y, adv_replay_1_y_n, adv_replay_1_z
        .4byte  adv_replay_1_z_n, adv_replay_1_at_x, adv_replay_1_at_x_n, adv_replay_1_at_y
        .4byte  adv_replay_1_at_y_n, adv_replay_1_at_z, adv_replay_1_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# Track 2 and its mirror image.
entry   nage_2_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_2_x, nage_2_x_n, nage_2_y, nage_2_y_n, nage_2_z, nage_2_z_n, nage_2_at_x
        .4byte  nage_2_at_x_n, nage_2_at_y, nage_2_at_y_n, nage_2_at_z, nage_2_at_z_n, nage_2_view_ang
        .4byte  nage_2_view_ang_n, nage_2_zang, nage_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_2_mirror_x, nage_2_mirror_x_n, nage_2_mirror_y, nage_2_mirror_y_n, nage_2_mirror_z
        .4byte  nage_2_mirror_z_n, nage_2_mirror_at_x, nage_2_mirror_at_x_n, nage_2_mirror_at_y
        .4byte  nage_2_mirror_at_y_n, nage_2_mirror_at_z, nage_2_mirror_at_z_n, nage_2_mirror_view_ang
        .4byte  nage_2_mirror_view_ang_n, nage_2_mirror_zang, nage_2_mirror_zang_n

# Track 13 and its mirror image.
entry   nage_13_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_13_x, nage_13_x_n, nage_13_y, nage_13_y_n, nage_13_z, nage_13_z_n, nage_13_at_x
        .4byte  nage_13_at_x_n, nage_13_at_y, nage_13_at_y_n, nage_13_at_z, nage_13_at_z_n
        .4byte  nage_13_view_ang, nage_13_view_ang_n, nage_13_zang, nage_13_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_13_mirror_x, nage_13_mirror_x_n, nage_13_mirror_y, nage_13_mirror_y_n
        .4byte  nage_13_mirror_z, nage_13_mirror_z_n, nage_13_mirror_at_x, nage_13_mirror_at_x_n
        .4byte  nage_13_mirror_at_y, nage_13_mirror_at_y_n, nage_13_mirror_at_z, nage_13_mirror_at_z_n
        .4byte  nage_13_mirror_view_ang, nage_13_mirror_view_ang_n, nage_13_mirror_zang
        .4byte  nage_13_mirror_zang_n

# Track 24 and its mirror image.
entry   nage_24_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_24_x, nage_24_x_n, nage_24_y, nage_24_y_n, nage_24_z, nage_24_z_n, nage_24_at_x
        .4byte  nage_24_at_x_n, nage_24_at_y, nage_24_at_y_n, nage_24_at_z, nage_24_at_z_n
        .4byte  nage_24_view_ang, nage_24_view_ang_n, nage_24_zang, nage_24_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_24_mirror_x, nage_24_mirror_x_n, nage_24_mirror_y, nage_24_mirror_y_n
        .4byte  nage_24_mirror_z, nage_24_mirror_z_n, nage_24_mirror_at_x, nage_24_mirror_at_x_n
        .4byte  nage_24_mirror_at_y, nage_24_mirror_at_y_n, nage_24_mirror_at_z, nage_24_mirror_at_z_n
        .4byte  nage_24_mirror_view_ang, nage_24_mirror_view_ang_n, nage_24_mirror_zang
        .4byte  nage_24_mirror_zang_n

# Track 6 and its mirror image.
entry   nage_6_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_6_x, nage_6_x_n, nage_6_y, nage_6_y_n, nage_6_z, nage_6_z_n, nage_6_at_x
        .4byte  nage_6_at_x_n, nage_6_at_y, nage_6_at_y_n, nage_6_at_z, nage_6_at_z_n, nage_6_view_ang
        .4byte  nage_6_view_ang_n, nage_6_zang, nage_6_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_6_mirror_x, nage_6_mirror_x_n, nage_6_mirror_y, nage_6_mirror_y_n, nage_6_mirror_z
        .4byte  nage_6_mirror_z_n, nage_6_mirror_at_x, nage_6_mirror_at_x_n, nage_6_mirror_at_y
        .4byte  nage_6_mirror_at_y_n, nage_6_mirror_at_z, nage_6_mirror_at_z_n, nage_6_mirror_view_ang
        .4byte  nage_6_mirror_view_ang_n, nage_6_mirror_zang, nage_6_mirror_zang_n

# Track 4 and its mirror image.
entry   nage_4_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_4_x, nage_4_x_n, nage_4_y, nage_4_y_n, nage_4_z, nage_4_z_n, nage_4_at_x
        .4byte  nage_4_at_x_n, nage_4_at_y, nage_4_at_y_n, nage_4_at_z, nage_4_at_z_n, nage_4_view_ang
        .4byte  nage_4_view_ang_n, nage_4_zang, nage_4_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_4_mirror_x, nage_4_mirror_x_n, nage_4_mirror_y, nage_4_mirror_y_n, nage_4_mirror_z
        .4byte  nage_4_mirror_z_n, nage_4_mirror_at_x, nage_4_mirror_at_x_n, nage_4_mirror_at_y
        .4byte  nage_4_mirror_at_y_n, nage_4_mirror_at_z, nage_4_mirror_at_z_n, nage_4_mirror_view_ang
        .4byte  nage_4_mirror_view_ang_n, nage_4_mirror_zang, nage_4_mirror_zang_n

# Track 5 and its mirror image.
entry   nage_5_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_5_x, nage_5_x_n, nage_5_y, nage_5_y_n, nage_5_z, nage_5_z_n, nage_5_at_x
        .4byte  nage_5_at_x_n, nage_5_at_y, nage_5_at_y_n, nage_5_at_z, nage_5_at_z_n, nage_5_view_ang
        .4byte  nage_5_view_ang_n, nage_5_zang, nage_5_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_5_mirror_x, nage_5_mirror_x_n, nage_5_mirror_y, nage_5_mirror_y_n, nage_5_mirror_z
        .4byte  nage_5_mirror_z_n, nage_5_mirror_at_x, nage_5_mirror_at_x_n, nage_5_mirror_at_y
        .4byte  nage_5_mirror_at_y_n, nage_5_mirror_at_z, nage_5_mirror_at_z_n, nage_5_mirror_view_ang
        .4byte  nage_5_mirror_view_ang_n, nage_5_mirror_zang, nage_5_mirror_zang_n

# Track 9 and its mirror image.
entry   nage_9_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_9_x, nage_9_x_n, nage_9_y, nage_9_y_n, nage_9_z, nage_9_z_n, nage_9_at_x
        .4byte  nage_9_at_x_n, nage_9_at_y, nage_9_at_y_n, nage_9_at_z, nage_9_at_z_n, nage_9_view_ang
        .4byte  nage_9_view_ang_n, nage_9_zang, nage_9_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_9_mirror_x, nage_9_mirror_x_n, nage_9_mirror_y, nage_9_mirror_y_n, nage_9_mirror_z
        .4byte  nage_9_mirror_z_n, nage_9_mirror_at_x, nage_9_mirror_at_x_n, nage_9_mirror_at_y
        .4byte  nage_9_mirror_at_y_n, nage_9_mirror_at_z, nage_9_mirror_at_z_n, nage_9_mirror_view_ang
        .4byte  nage_9_mirror_view_ang_n, nage_9_mirror_zang, nage_9_mirror_zang_n

# Track 16 and its mirror image.
entry   nage_16_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_16_x, nage_16_x_n, nage_16_y, nage_16_y_n, nage_16_z, nage_16_z_n, nage_16_at_x
        .4byte  nage_16_at_x_n, nage_16_at_y, nage_16_at_y_n, nage_16_at_z, nage_16_at_z_n
        .4byte  nage_16_view_ang, nage_16_view_ang_n, nage_16_zang, nage_16_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_16_mirror_x, nage_16_mirror_x_n, nage_16_mirror_y, nage_16_mirror_y_n
        .4byte  nage_16_mirror_z, nage_16_mirror_z_n, nage_16_mirror_at_x, nage_16_mirror_at_x_n
        .4byte  nage_16_mirror_at_y, nage_16_mirror_at_y_n, nage_16_mirror_at_z, nage_16_mirror_at_z_n
        .4byte  nage_16_mirror_view_ang, nage_16_mirror_view_ang_n, nage_16_mirror_zang
        .4byte  nage_16_mirror_zang_n

# Track 11 and its mirror image.
entry   nage_11_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_11_x, nage_11_x_n, nage_11_y, nage_11_y_n, nage_11_z, nage_11_z_n, nage_11_at_x
        .4byte  nage_11_at_x_n, nage_11_at_y, nage_11_at_y_n, nage_11_at_z, nage_11_at_z_n
        .4byte  nage_11_view_ang, nage_11_view_ang_n, nage_11_zang, nage_11_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_11_mirror_x, nage_11_mirror_x_n, nage_11_mirror_y, nage_11_mirror_y_n
        .4byte  nage_11_mirror_z, nage_11_mirror_z_n, nage_11_mirror_at_x, nage_11_mirror_at_x_n
        .4byte  nage_11_mirror_at_y, nage_11_mirror_at_y_n, nage_11_mirror_at_z, nage_11_mirror_at_z_n
        .4byte  nage_11_mirror_view_ang, nage_11_mirror_view_ang_n, nage_11_mirror_zang
        .4byte  nage_11_mirror_zang_n

# Track 18 and its mirror image.
entry   nage_18_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_18_x, nage_18_x_n, nage_18_y, nage_18_y_n, nage_18_z, nage_18_z_n, nage_18_at_x
        .4byte  nage_18_at_x_n, nage_18_at_y, nage_18_at_y_n, nage_18_at_z, nage_18_at_z_n
        .4byte  nage_18_view_ang, nage_18_view_ang_n, nage_18_zang, nage_18_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_18_mirror_x, nage_18_mirror_x_n, nage_18_mirror_y, nage_18_mirror_y_n
        .4byte  nage_18_mirror_z, nage_18_mirror_z_n, nage_18_mirror_at_x, nage_18_mirror_at_x_n
        .4byte  nage_18_mirror_at_y, nage_18_mirror_at_y_n, nage_18_mirror_at_z, nage_18_mirror_at_z_n
        .4byte  nage_18_mirror_view_ang, nage_18_mirror_view_ang_n, nage_18_mirror_zang
        .4byte  nage_18_mirror_zang_n

# Track 3 and its mirror image.
entry   nage_3_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_3_x, nage_3_x_n, nage_3_y, nage_3_y_n, nage_3_z, nage_3_z_n, nage_3_at_x
        .4byte  nage_3_at_x_n, nage_3_at_y, nage_3_at_y_n, nage_3_at_z, nage_3_at_z_n, nage_3_view_ang
        .4byte  nage_3_view_ang_n, nage_3_zang, nage_3_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_3_mirror_x, nage_3_mirror_x_n, nage_3_mirror_y, nage_3_mirror_y_n, nage_3_mirror_z
        .4byte  nage_3_mirror_z_n, nage_3_mirror_at_x, nage_3_mirror_at_x_n, nage_3_mirror_at_y
        .4byte  nage_3_mirror_at_y_n, nage_3_mirror_at_z, nage_3_mirror_at_z_n, nage_3_mirror_view_ang
        .4byte  nage_3_mirror_view_ang_n, nage_3_mirror_zang, nage_3_mirror_zang_n

# Track 7 and its mirror image.
entry   nage_7_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_7_x, nage_7_x_n, nage_7_y, nage_7_y_n, nage_7_z, nage_7_z_n, nage_7_at_x
        .4byte  nage_7_at_x_n, nage_7_at_y, nage_7_at_y_n, nage_7_at_z, nage_7_at_z_n, nage_7_view_ang
        .4byte  nage_7_view_ang_n, nage_7_zang, nage_7_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_7_mirror_x, nage_7_mirror_x_n, nage_7_mirror_y, nage_7_mirror_y_n, nage_7_mirror_z
        .4byte  nage_7_mirror_z_n, nage_7_mirror_at_x, nage_7_mirror_at_x_n, nage_7_mirror_at_y
        .4byte  nage_7_mirror_at_y_n, nage_7_mirror_at_z, nage_7_mirror_at_z_n, nage_7_mirror_view_ang
        .4byte  nage_7_mirror_view_ang_n, nage_7_mirror_zang, nage_7_mirror_zang_n

# Track 15 and its mirror image.
entry   nage_15_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_15_x, nage_15_x_n, nage_15_y, nage_15_y_n, nage_15_z, nage_15_z_n, nage_15_at_x
        .4byte  nage_15_at_x_n, nage_15_at_y, nage_15_at_y_n, nage_15_at_z, nage_15_at_z_n
        .4byte  nage_15_view_ang, nage_15_view_ang_n, nage_15_zang, nage_15_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_15_mirror_x, nage_15_mirror_x_n, nage_15_mirror_y, nage_15_mirror_y_n
        .4byte  nage_15_mirror_z, nage_15_mirror_z_n, nage_15_mirror_at_x, nage_15_mirror_at_x_n
        .4byte  nage_15_mirror_at_y, nage_15_mirror_at_y_n, nage_15_mirror_at_z, nage_15_mirror_at_z_n
        .4byte  nage_15_mirror_view_ang, nage_15_mirror_view_ang_n, nage_15_mirror_zang
        .4byte  nage_15_mirror_zang_n

# Track 10 and its mirror image.
entry   nage_10_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_10_x, nage_10_x_n, nage_10_y, nage_10_y_n, nage_10_z, nage_10_z_n, nage_10_at_x
        .4byte  nage_10_at_x_n, nage_10_at_y, nage_10_at_y_n, nage_10_at_z, nage_10_at_z_n
        .4byte  nage_10_view_ang, nage_10_view_ang_n, nage_10_zang, nage_10_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_10_mirror_x, nage_10_mirror_x_n, nage_10_mirror_y, nage_10_mirror_y_n
        .4byte  nage_10_mirror_z, nage_10_mirror_z_n, nage_10_mirror_at_x, nage_10_mirror_at_x_n
        .4byte  nage_10_mirror_at_y, nage_10_mirror_at_y_n, nage_10_mirror_at_z, nage_10_mirror_at_z_n
        .4byte  nage_10_mirror_view_ang, nage_10_mirror_view_ang_n, nage_10_mirror_zang
        .4byte  nage_10_mirror_zang_n

# Track 26 and its mirror image.
entry   nage_26_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_26_x, nage_26_x_n, nage_26_y, nage_26_y_n, nage_26_z, nage_26_z_n, nage_26_at_x
        .4byte  nage_26_at_x_n, nage_26_at_y, nage_26_at_y_n, nage_26_at_z, nage_26_at_z_n
        .4byte  nage_26_view_ang, nage_26_view_ang_n, nage_26_zang, nage_26_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_26_mirror_x, nage_26_mirror_x_n, nage_26_mirror_y, nage_26_mirror_y_n
        .4byte  nage_26_mirror_z, nage_26_mirror_z_n, nage_26_mirror_at_x, nage_26_mirror_at_x_n
        .4byte  nage_26_mirror_at_y, nage_26_mirror_at_y_n, nage_26_mirror_at_z, nage_26_mirror_at_z_n
        .4byte  nage_26_mirror_view_ang, nage_26_mirror_view_ang_n, nage_26_mirror_zang
        .4byte  nage_26_mirror_zang_n

# Track 21 and its mirror image.
entry   nage_21_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_21_x, nage_21_x_n, nage_21_y, nage_21_y_n, nage_21_z, nage_21_z_n, nage_21_at_x
        .4byte  nage_21_at_x_n, nage_21_at_y, nage_21_at_y_n, nage_21_at_z, nage_21_at_z_n
        .4byte  nage_21_view_ang, nage_21_view_ang_n, nage_21_zang, nage_21_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_21_mirror_x, nage_21_mirror_x_n, nage_21_mirror_y, nage_21_mirror_y_n
        .4byte  nage_21_mirror_z, nage_21_mirror_z_n, nage_21_mirror_at_x, nage_21_mirror_at_x_n
        .4byte  nage_21_mirror_at_y, nage_21_mirror_at_y_n, nage_21_mirror_at_z, nage_21_mirror_at_z_n
        .4byte  nage_21_mirror_view_ang, nage_21_mirror_view_ang_n, nage_21_mirror_zang
        .4byte  nage_21_mirror_zang_n

# Track 25 and its mirror image.
entry   nage_25_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_25_x, nage_25_x_n, nage_25_y, nage_25_y_n, nage_25_z, nage_25_z_n, nage_25_at_x
        .4byte  nage_25_at_x_n, nage_25_at_y, nage_25_at_y_n, nage_25_at_z, nage_25_at_z_n
        .4byte  nage_25_view_ang, nage_25_view_ang_n, nage_25_zang, nage_25_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_25_mirror_x, nage_25_mirror_x_n, nage_25_mirror_y, nage_25_mirror_y_n
        .4byte  nage_25_mirror_z, nage_25_mirror_z_n, nage_25_mirror_at_x, nage_25_mirror_at_x_n
        .4byte  nage_25_mirror_at_y, nage_25_mirror_at_y_n, nage_25_mirror_at_z, nage_25_mirror_at_z_n
        .4byte  nage_25_mirror_view_ang, nage_25_mirror_view_ang_n, nage_25_mirror_zang
        .4byte  nage_25_mirror_zang_n

# Track 14 and its mirror image.
entry   nage_14_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_14_x, nage_14_x_n, nage_14_y, nage_14_y_n, nage_14_z, nage_14_z_n, nage_14_at_x
        .4byte  nage_14_at_x_n, nage_14_at_y, nage_14_at_y_n, nage_14_at_z, nage_14_at_z_n
        .4byte  nage_14_view_ang, nage_14_view_ang_n, nage_14_zang, nage_14_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_14_mirror_x, nage_14_mirror_x_n, nage_14_mirror_y, nage_14_mirror_y_n
        .4byte  nage_14_mirror_z, nage_14_mirror_z_n, nage_14_mirror_at_x, nage_14_mirror_at_x_n
        .4byte  nage_14_mirror_at_y, nage_14_mirror_at_y_n, nage_14_mirror_at_z, nage_14_mirror_at_z_n
        .4byte  nage_14_mirror_view_ang, nage_14_mirror_view_ang_n, nage_14_mirror_zang
        .4byte  nage_14_mirror_zang_n

# Track 20 and its mirror image.
entry   nage_20_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_20_x, nage_20_x_n, nage_20_y, nage_20_y_n, nage_20_z, nage_20_z_n, nage_20_at_x
        .4byte  nage_20_at_x_n, nage_20_at_y, nage_20_at_y_n, nage_20_at_z, nage_20_at_z_n
        .4byte  nage_20_view_ang, nage_20_view_ang_n, nage_20_zang, nage_20_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_20_mirror_x, nage_20_mirror_x_n, nage_20_mirror_y, nage_20_mirror_y_n
        .4byte  nage_20_mirror_z, nage_20_mirror_z_n, nage_20_mirror_at_x, nage_20_mirror_at_x_n
        .4byte  nage_20_mirror_at_y, nage_20_mirror_at_y_n, nage_20_mirror_at_z, nage_20_mirror_at_z_n
        .4byte  nage_20_mirror_view_ang, nage_20_mirror_view_ang_n, nage_20_mirror_zang
        .4byte  nage_20_mirror_zang_n

# Track 17 and its mirror image.
entry   nage_17_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_17_x, nage_17_x_n, nage_17_y, nage_17_y_n, nage_17_z, nage_17_z_n, nage_17_at_x
        .4byte  nage_17_at_x_n, nage_17_at_y, nage_17_at_y_n, nage_17_at_z, nage_17_at_z_n
        .4byte  nage_17_view_ang, nage_17_view_ang_n, nage_17_zang, nage_17_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_17_mirror_x, nage_17_mirror_x_n, nage_17_mirror_y, nage_17_mirror_y_n
        .4byte  nage_17_mirror_z, nage_17_mirror_z_n, nage_17_mirror_at_x, nage_17_mirror_at_x_n
        .4byte  nage_17_mirror_at_y, nage_17_mirror_at_y_n, nage_17_mirror_at_z, nage_17_mirror_at_z_n
        .4byte  nage_17_mirror_view_ang, nage_17_mirror_view_ang_n, nage_17_mirror_zang
        .4byte  nage_17_mirror_zang_n

# Track 1 and its mirror image.
entry   nage_1_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_1_x, nage_1_x_n, nage_1_y, nage_1_y_n, nage_1_z, nage_1_z_n, nage_1_at_x
        .4byte  nage_1_at_x_n, nage_1_at_y, nage_1_at_y_n, nage_1_at_z, nage_1_at_z_n, nage_1_view_ang
        .4byte  nage_1_view_ang_n, nage_1_zang, nage_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_1_mirror_x, nage_1_mirror_x_n, nage_1_mirror_y, nage_1_mirror_y_n, nage_1_mirror_z
        .4byte  nage_1_mirror_z_n, nage_1_mirror_at_x, nage_1_mirror_at_x_n, nage_1_mirror_at_y
        .4byte  nage_1_mirror_at_y_n, nage_1_mirror_at_z, nage_1_mirror_at_z_n, nage_1_mirror_view_ang
        .4byte  nage_1_mirror_view_ang_n, nage_1_mirror_zang, nage_1_mirror_zang_n

# Track 19 and its mirror image.
entry   nage_19_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_19_x, nage_19_x_n, nage_19_y, nage_19_y_n, nage_19_z, nage_19_z_n, nage_19_at_x
        .4byte  nage_19_at_x_n, nage_19_at_y, nage_19_at_y_n, nage_19_at_z, nage_19_at_z_n
        .4byte  nage_19_view_ang, nage_19_view_ang_n, nage_19_zang, nage_19_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_19_mirror_x, nage_19_mirror_x_n, nage_19_mirror_y, nage_19_mirror_y_n
        .4byte  nage_19_mirror_z, nage_19_mirror_z_n, nage_19_mirror_at_x, nage_19_mirror_at_x_n
        .4byte  nage_19_mirror_at_y, nage_19_mirror_at_y_n, nage_19_mirror_at_z, nage_19_mirror_at_z_n
        .4byte  nage_19_mirror_view_ang, nage_19_mirror_view_ang_n, nage_19_mirror_zang
        .4byte  nage_19_mirror_zang_n

# Track 22 and its mirror image.
entry   nage_22_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_22_x, nage_22_x_n, nage_22_y, nage_22_y_n, nage_22_z, nage_22_z_n, nage_22_at_x
        .4byte  nage_22_at_x_n, nage_22_at_y, nage_22_at_y_n, nage_22_at_z, nage_22_at_z_n
        .4byte  nage_22_view_ang, nage_22_view_ang_n, nage_22_zang, nage_22_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_22_mirror_x, nage_22_mirror_x_n, nage_22_mirror_y, nage_22_mirror_y_n
        .4byte  nage_22_mirror_z, nage_22_mirror_z_n, nage_22_mirror_at_x, nage_22_mirror_at_x_n
        .4byte  nage_22_mirror_at_y, nage_22_mirror_at_y_n, nage_22_mirror_at_z, nage_22_mirror_at_z_n
        .4byte  nage_22_mirror_view_ang, nage_22_mirror_view_ang_n, nage_22_mirror_zang
        .4byte  nage_22_mirror_zang_n

# Track 12 and its mirror image.
entry   nage_12_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_12_x, nage_12_x_n, nage_12_y, nage_12_y_n, nage_12_z, nage_12_z_n, nage_12_at_x
        .4byte  nage_12_at_x_n, nage_12_at_y, nage_12_at_y_n, nage_12_at_z, nage_12_at_z_n
        .4byte  nage_12_view_ang, nage_12_view_ang_n, nage_12_zang, nage_12_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_12_mirror_x, nage_12_mirror_x_n, nage_12_mirror_y, nage_12_mirror_y_n
        .4byte  nage_12_mirror_z, nage_12_mirror_z_n, nage_12_mirror_at_x, nage_12_mirror_at_x_n
        .4byte  nage_12_mirror_at_y, nage_12_mirror_at_y_n, nage_12_mirror_at_z, nage_12_mirror_at_z_n
        .4byte  nage_12_mirror_view_ang, nage_12_mirror_view_ang_n, nage_12_mirror_zang
        .4byte  nage_12_mirror_zang_n

# Track 23 and its mirror image.
entry   nage_23_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_23_x, nage_23_x_n, nage_23_y, nage_23_y_n, nage_23_z, nage_23_z_n, nage_23_at_x
        .4byte  nage_23_at_x_n, nage_23_at_y, nage_23_at_y_n, nage_23_at_z, nage_23_at_z_n
        .4byte  nage_23_view_ang, nage_23_view_ang_n, nage_23_zang, nage_23_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_23_mirror_x, nage_23_mirror_x_n, nage_23_mirror_y, nage_23_mirror_y_n
        .4byte  nage_23_mirror_z, nage_23_mirror_z_n, nage_23_mirror_at_x, nage_23_mirror_at_x_n
        .4byte  nage_23_mirror_at_y, nage_23_mirror_at_y_n, nage_23_mirror_at_z, nage_23_mirror_at_z_n
        .4byte  nage_23_mirror_view_ang, nage_23_mirror_view_ang_n, nage_23_mirror_zang
        .4byte  nage_23_mirror_zang_n

# Track 8 and its mirror image.
entry   nage_8_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_8_x, nage_8_x_n, nage_8_y, nage_8_y_n, nage_8_z, nage_8_z_n, nage_8_at_x
        .4byte  nage_8_at_x_n, nage_8_at_y, nage_8_at_y_n, nage_8_at_z, nage_8_at_z_n, nage_8_view_ang
        .4byte  nage_8_view_ang_n, nage_8_zang, nage_8_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_8_mirror_x, nage_8_mirror_x_n, nage_8_mirror_y, nage_8_mirror_y_n, nage_8_mirror_z
        .4byte  nage_8_mirror_z_n, nage_8_mirror_at_x, nage_8_mirror_at_x_n, nage_8_mirror_at_y
        .4byte  nage_8_mirror_at_y_n, nage_8_mirror_at_z, nage_8_mirror_at_z_n, nage_8_mirror_view_ang
        .4byte  nage_8_mirror_view_ang_n, nage_8_mirror_zang, nage_8_mirror_zang_n

# Track 27 and its mirror image.
entry   nage_27_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_27_x, nage_27_x_n, nage_27_y, nage_27_y_n, nage_27_z, nage_27_z_n, nage_27_at_x
        .4byte  nage_27_at_x_n, nage_27_at_y, nage_27_at_y_n, nage_27_at_z, nage_27_at_z_n
        .4byte  nage_27_view_ang, nage_27_view_ang_n, nage_27_zang, nage_27_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_27_mirror_x, nage_27_mirror_x_n, nage_27_mirror_y, nage_27_mirror_y_n
        .4byte  nage_27_mirror_z, nage_27_mirror_z_n, nage_27_mirror_at_x, nage_27_mirror_at_x_n
        .4byte  nage_27_mirror_at_y, nage_27_mirror_at_y_n, nage_27_mirror_at_z, nage_27_mirror_at_z_n
        .4byte  nage_27_mirror_view_ang, nage_27_mirror_view_ang_n, nage_27_mirror_zang
        .4byte  nage_27_mirror_zang_n

# Track 28 and its mirror image.
entry   nage_28_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_28_x, nage_28_x_n, nage_28_y, nage_28_y_n, nage_28_z, nage_28_z_n, nage_28_at_x
        .4byte  nage_28_at_x_n, nage_28_at_y, nage_28_at_y_n, nage_28_at_z, nage_28_at_z_n
        .4byte  nage_28_view_ang, nage_28_view_ang_n, nage_28_zang, nage_28_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_28_mirror_x, nage_28_mirror_x_n, nage_28_mirror_y, nage_28_mirror_y_n
        .4byte  nage_28_mirror_z, nage_28_mirror_z_n, nage_28_mirror_at_x, nage_28_mirror_at_x_n
        .4byte  nage_28_mirror_at_y, nage_28_mirror_at_y_n, nage_28_mirror_at_z, nage_28_mirror_at_z_n
        .4byte  nage_28_mirror_view_ang, nage_28_mirror_view_ang_n, nage_28_mirror_zang
        .4byte  nage_28_mirror_zang_n

# Track 29 and its mirror image.
entry   nage_29_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_29_x, nage_29_x_n, nage_29_y, nage_29_y_n, nage_29_z, nage_29_z_n, nage_29_at_x
        .4byte  nage_29_at_x_n, nage_29_at_y, nage_29_at_y_n, nage_29_at_z, nage_29_at_z_n
        .4byte  nage_29_view_ang, nage_29_view_ang_n, nage_29_zang, nage_29_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_29_mirror_x, nage_29_mirror_x_n, nage_29_mirror_y, nage_29_mirror_y_n
        .4byte  nage_29_mirror_z, nage_29_mirror_z_n, nage_29_mirror_at_x, nage_29_mirror_at_x_n
        .4byte  nage_29_mirror_at_y, nage_29_mirror_at_y_n, nage_29_mirror_at_z, nage_29_mirror_at_z_n
        .4byte  nage_29_mirror_view_ang, nage_29_mirror_view_ang_n, nage_29_mirror_zang
        .4byte  nage_29_mirror_zang_n

# Track 30 and its mirror image.
entry   nage_30_tracks
    .byte   1, 0, 0, 0
        .4byte  nage_30_x, nage_30_x_n, nage_30_y, nage_30_y_n, nage_30_z, nage_30_z_n, nage_30_at_x
        .4byte  nage_30_at_x_n, nage_30_at_y, nage_30_at_y_n, nage_30_at_z, nage_30_at_z_n
        .4byte  nage_30_view_ang, nage_30_view_ang_n, nage_30_zang, nage_30_zang_n
    .byte   1, 0, 0, 0
        .4byte  nage_30_mirror_x, nage_30_mirror_x_n, nage_30_mirror_y, nage_30_mirror_y_n
        .4byte  nage_30_mirror_z, nage_30_mirror_z_n, nage_30_mirror_at_x, nage_30_mirror_at_x_n
        .4byte  nage_30_mirror_at_y, nage_30_mirror_at_y_n, nage_30_mirror_at_z, nage_30_mirror_at_z_n
        .4byte  nage_30_mirror_view_ang, nage_30_mirror_view_ang_n, nage_30_mirror_zang
        .4byte  nage_30_mirror_zang_n

# The tracks for replays and throws by number, 32; each is followed by its mirror image.
# Used by cam_nage_init, cam_nage.
entry   nage_camera_tracks
    .4byte  0, nage_1_tracks, nage_2_tracks, nage_3_tracks, nage_4_tracks, nage_5_tracks, nage_6_tracks
    .4byte  nage_7_tracks, nage_8_tracks, nage_9_tracks, nage_10_tracks, nage_11_tracks, nage_12_tracks
    .4byte  nage_13_tracks, nage_14_tracks, nage_15_tracks, nage_16_tracks, nage_17_tracks
    .4byte  nage_18_tracks, nage_19_tracks, nage_20_tracks, nage_21_tracks, nage_22_tracks
    .4byte  nage_23_tracks, nage_24_tracks, nage_25_tracks, nage_26_tracks, nage_27_tracks
    .4byte  nage_28_tracks, nage_29_tracks, nage_30_tracks, 0

# The track for each stage (0: default_stage_track), and seven more.
# Used by cam_set.
entry   stage_camera_tracks
    .4byte  0, western_stage_track, ac_carrier_stage_track, room_00_stage_track, great_bm_stage_track
    .4byte  furnace_stage_track, store_stage_track, hangar_stage_track, capsule_stage_track
    .4byte  dam_stage_track, tower_stage_track, building_stage_track, museum_stage_track
    .space  84

# The track for stages without one of their own.
# Used by cam_set.
entry   default_stage_track
    .byte   1, 0, 0, 0
        .4byte  default_stage_x, default_stage_x_n, default_stage_y, default_stage_y_n, default_stage_z
        .4byte  default_stage_z_n, default_stage_at_x, default_stage_at_x_n, default_stage_at_y
        .4byte  default_stage_at_y_n, default_stage_at_z, default_stage_at_z_n, default_stage_view_ang
        .4byte  default_stage_view_ang_n, default_stage_zang, default_stage_zang_n

# MUSEUM: the camera's way at the start of a match.
entry   museum_stage_track
    .byte   1, 0, 0, 0
        .4byte  museum_stage_x, museum_stage_x_n, museum_stage_y, museum_stage_y_n, museum_stage_z
        .4byte  museum_stage_z_n, museum_stage_at_x, museum_stage_at_x_n, museum_stage_at_y
        .4byte  museum_stage_at_y_n, museum_stage_at_z, museum_stage_at_z_n, museum_stage_view_ang
        .4byte  museum_stage_view_ang_n, museum_stage_zang, museum_stage_zang_n

# DAM: the camera's way at the start of a match.
entry   dam_stage_track
    .byte   1, 0, 0, 0
        .4byte  dam_stage_x, dam_stage_x_n, dam_stage_y, dam_stage_y_n, dam_stage_z, dam_stage_z_n
        .4byte  dam_stage_at_x, dam_stage_at_x_n, dam_stage_at_y, dam_stage_at_y_n, dam_stage_at_z
        .4byte  dam_stage_at_z_n, dam_stage_view_ang, dam_stage_view_ang_n, zang_0
        .4byte  zang_0_n

# BUILDING: the camera's way at the start of a match.
entry   building_stage_track
    .byte   1, 0, 0, 0
        .4byte  building_stage_x, building_stage_x_n, building_stage_y, building_stage_y_n
        .4byte  building_stage_z, building_stage_z_n, building_stage_at_x, building_stage_at_x_n
        .4byte  building_stage_at_y, building_stage_at_y_n, building_stage_at_z, building_stage_at_z_n
        .4byte  view_ang_45, view_ang_45_n, zang_0
        .4byte  zang_0_n

# TOWER: the camera's way at the start of a match.
entry   tower_stage_track
    .byte   1, 0, 0, 0
        .4byte  tower_stage_x, tower_stage_x_n, tower_stage_y, tower_stage_y_n, tower_stage_z
        .4byte  tower_stage_z_n, tower_stage_at_x, tower_stage_at_x_n, tower_stage_at_y
        .4byte  tower_stage_at_y_n, tower_stage_at_z, tower_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# GREAT_BM: the camera's way at the start of a match.
entry   great_bm_stage_track
    .byte   1, 0, 0, 0
        .4byte  great_bm_stage_x, great_bm_stage_x_n, great_bm_stage_y, great_bm_stage_y_n
        .4byte  great_bm_stage_z, great_bm_stage_z_n, great_bm_stage_at_x, great_bm_stage_at_x_n
        .4byte  great_bm_stage_at_y, great_bm_stage_at_y_n, great_bm_stage_at_z, great_bm_stage_at_z_n
        .4byte  view_ang_45, view_ang_45_n, zang_0
        .4byte  zang_0_n

# ROOM_00: the camera's way at the start of a match.
entry   room_00_stage_track
    .byte   1, 0, 0, 0
        .4byte  room_00_stage_x, room_00_stage_x_n, room_00_stage_y, room_00_stage_y_n, room_00_stage_z
        .4byte  room_00_stage_z_n, room_00_stage_at_x, room_00_stage_at_x_n, room_00_stage_at_y
        .4byte  room_00_stage_at_y_n, room_00_stage_at_z, room_00_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# FURNACE: the camera's way at the start of a match.
entry   furnace_stage_track
    .byte   1, 0, 0, 0
        .4byte  furnace_stage_x, furnace_stage_x_n, furnace_stage_y, furnace_stage_y_n, furnace_stage_z
        .4byte  furnace_stage_z_n, furnace_stage_at_x, furnace_stage_at_x_n, furnace_stage_at_y
        .4byte  furnace_stage_at_y_n, furnace_stage_at_z, furnace_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# AC_CARRIER: the camera's way at the start of a match.
entry   ac_carrier_stage_track
    .byte   1, 0, 0, 0
        .4byte  ac_carrier_stage_x, ac_carrier_stage_x_n, ac_carrier_stage_y, ac_carrier_stage_y_n
        .4byte  ac_carrier_stage_z, ac_carrier_stage_z_n, ac_carrier_stage_at_x, ac_carrier_stage_at_x_n
        .4byte  ac_carrier_stage_at_y, ac_carrier_stage_at_y_n, ac_carrier_stage_at_z
        .4byte  ac_carrier_stage_at_z_n, view_ang_45, view_ang_45_n
        .4byte  zang_0, zang_0_n

# CAPSULE: the camera's way at the start of a match.
entry   capsule_stage_track
    .byte   1, 0, 0, 0
        .4byte  capsule_stage_x, capsule_stage_x_n, capsule_stage_y, capsule_stage_y_n, capsule_stage_z
        .4byte  capsule_stage_z_n, capsule_stage_at_x, capsule_stage_at_x_n, capsule_stage_at_y
        .4byte  capsule_stage_at_y_n, capsule_stage_at_z, capsule_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# HANGAR: the camera's way at the start of a match.
entry   hangar_stage_track
    .byte   1, 0, 0, 0
        .4byte  hangar_stage_x, hangar_stage_x_n, hangar_stage_y, hangar_stage_y_n, hangar_stage_z
        .4byte  hangar_stage_z_n, hangar_stage_at_x, hangar_stage_at_x_n, hangar_stage_at_y
        .4byte  hangar_stage_at_y_n, hangar_stage_at_z, hangar_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# WESTERN: the camera's way at the start of a match.
entry   western_stage_track
    .byte   1, 0, 0, 0
        .4byte  western_stage_x, western_stage_x_n, western_stage_y, western_stage_y_n, western_stage_z
        .4byte  western_stage_z_n, western_stage_at_x, western_stage_at_x_n, western_stage_at_y
        .4byte  western_stage_at_y_n, western_stage_at_z, western_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# STORE: the camera's way at the start of a match.
entry   store_stage_track
    .byte   1, 0, 0, 0
        .4byte  store_stage_x, store_stage_x_n, store_stage_y, store_stage_y_n, store_stage_z
        .4byte  store_stage_z_n, store_stage_at_x, store_stage_at_x_n, store_stage_at_y
        .4byte  store_stage_at_y_n, store_stage_at_z, store_stage_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n

# A track of the attract mode.
# Used by building_draw.
entry   building_flight_track
    .byte   1, 0, 0, 0
        .4byte  building_flight_x, building_flight_x_n, building_flight_y, building_flight_y_n
        .4byte  building_flight_z, building_flight_z_n, building_flight_at_x, building_flight_at_x_n
        .4byte  building_flight_at_y, building_flight_at_y_n, building_flight_at_z
        .4byte  building_flight_at_z_n, view_ang_45, view_ang_45_n
        .4byte  zang_0, zang_0_n

# TOWER: the way of the helicopter. Camera mode SIC flies along it too.
# Used by tower_draw, cam_sic.
entry   tower_flight_track
    .byte   1, 0, 0, 0
        .4byte  tower_flight_x, tower_flight_x_n, tower_flight_y, tower_flight_y_n, tower_flight_z
        .4byte  tower_flight_z_n, building_flight_at_x, building_flight_at_x_n, building_flight_at_y
        .4byte  building_flight_at_y_n, building_flight_at_z, building_flight_at_z_n
        .4byte  view_ang_45, view_ang_45_n, zang_0
        .4byte  zang_0_n

# The way of a model in the attract mode's stages.
# Used by building_draw.
entry   building_harrier_track_1
    .byte   1, 0, 0, 0
        .4byte  building_harrier_1_x, building_harrier_1_x_n, building_harrier_1_y
        .4byte  building_harrier_1_y_n, building_harrier_1_z, building_harrier_1_z_n
        .4byte  building_flight_at_x, building_flight_at_x_n, building_flight_at_y
        .4byte  building_flight_at_y_n, building_flight_at_z, building_flight_at_z_n
        .4byte  view_ang_45, view_ang_45_n, zang_0
        .4byte  zang_0_n

# The way of the second model.
# Used by building_draw.
entry   building_harrier_track_2
    .byte   1, 0, 0, 0
        .4byte  building_harrier_2_x, building_harrier_2_x_n, building_harrier_2_y
        .4byte  building_harrier_2_y_n, building_harrier_2_z, building_harrier_2_z_n
        .4byte  building_flight_at_x, building_flight_at_x_n, building_flight_at_y
        .4byte  building_flight_at_y_n, building_flight_at_z, building_flight_at_z_n
        .4byte  view_ang_45, view_ang_45_n, zang_0
        .4byte  zang_0_n

# Three tracks for each fighter: 204 bytes.
# Used by cam_set.
entry   opening_camera_tracks
    .byte   1, 0, 0, 0
        .4byte  grace_opening_0_x, grace_opening_0_x_n, grace_opening_0_y, grace_opening_0_y_n
        .4byte  grace_opening_0_z, grace_opening_0_z_n, grace_opening_0_at_x, grace_opening_0_at_x_n
        .4byte  grace_opening_0_at_y, grace_opening_0_at_y_n, grace_opening_0_at_z
        .4byte  grace_opening_0_at_z_n, grace_opening_0_view_ang, grace_opening_0_view_ang_n
        .4byte  grace_opening_0_zang, grace_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  grace_opening_1_x, grace_opening_1_x_n, grace_opening_1_y, grace_opening_1_y_n
        .4byte  grace_opening_1_z, grace_opening_1_z_n, grace_opening_1_at_x, grace_opening_1_at_x_n
        .4byte  grace_opening_1_at_y, grace_opening_1_at_y_n, grace_opening_1_at_z
        .4byte  grace_opening_1_at_z_n, grace_opening_1_view_ang, grace_opening_1_view_ang_n
        .4byte  grace_opening_1_zang, grace_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  grace_opening_2_x, grace_opening_2_x_n, grace_opening_2_y, grace_opening_2_y_n
        .4byte  grace_opening_2_z, grace_opening_2_z_n, grace_opening_2_at_x, grace_opening_2_at_x_n
        .4byte  grace_opening_2_at_y, grace_opening_2_at_y_n, grace_opening_2_at_z
        .4byte  grace_opening_2_at_z_n, grace_opening_2_view_ang, grace_opening_2_view_ang_n
        .4byte  grace_opening_2_zang, grace_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  bahn_opening_0_x, bahn_opening_0_x_n, bahn_opening_0_y, bahn_opening_0_y_n
        .4byte  bahn_opening_0_z, bahn_opening_0_z_n, bahn_opening_0_at_x, bahn_opening_0_at_x_n
        .4byte  bahn_opening_0_at_y, bahn_opening_0_at_y_n, bahn_opening_0_at_z, bahn_opening_0_at_z_n
        .4byte  bahn_opening_0_view_ang, bahn_opening_0_view_ang_n, bahn_opening_0_zang
        .4byte  bahn_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  bahn_opening_1_x, bahn_opening_1_x_n, bahn_opening_1_y, bahn_opening_1_y_n
        .4byte  bahn_opening_1_z, bahn_opening_1_z_n, bahn_opening_1_at_x, bahn_opening_1_at_x_n
        .4byte  bahn_opening_1_at_y, bahn_opening_1_at_y_n, bahn_opening_1_at_z, bahn_opening_1_at_z_n
        .4byte  bahn_opening_1_view_ang, bahn_opening_1_view_ang_n, bahn_opening_1_zang
        .4byte  bahn_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  bahn_opening_2_x, bahn_opening_2_x_n, bahn_opening_2_y, bahn_opening_2_y_n
        .4byte  bahn_opening_2_z, bahn_opening_2_z_n, bahn_opening_2_at_x, bahn_opening_2_at_x_n
        .4byte  bahn_opening_2_at_y, bahn_opening_2_at_y_n, bahn_opening_2_at_z, bahn_opening_2_at_z_n
        .4byte  bahn_opening_2_view_ang, bahn_opening_2_view_ang_n, bahn_opening_2_zang
        .4byte  bahn_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  raxel_opening_0_x, raxel_opening_0_x_n, raxel_opening_0_y, raxel_opening_0_y_n
        .4byte  raxel_opening_0_z, raxel_opening_0_z_n, raxel_opening_0_at_x, raxel_opening_0_at_x_n
        .4byte  raxel_opening_0_at_y, raxel_opening_0_at_y_n, raxel_opening_0_at_z
        .4byte  raxel_opening_0_at_z_n, raxel_opening_0_view_ang, raxel_opening_0_view_ang_n
        .4byte  raxel_opening_0_zang, raxel_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  raxel_opening_1_x, raxel_opening_1_x_n, raxel_opening_1_y, raxel_opening_1_y_n
        .4byte  raxel_opening_1_z, raxel_opening_1_z_n, raxel_opening_1_at_x, raxel_opening_1_at_x_n
        .4byte  raxel_opening_1_at_y, raxel_opening_1_at_y_n, raxel_opening_1_at_z
        .4byte  raxel_opening_1_at_z_n, raxel_opening_1_view_ang, raxel_opening_1_view_ang_n
        .4byte  raxel_opening_1_zang, raxel_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  raxel_opening_2_x, raxel_opening_2_x_n, raxel_opening_2_y, raxel_opening_2_y_n
        .4byte  raxel_opening_2_z, raxel_opening_2_z_n, raxel_opening_2_at_x, raxel_opening_2_at_x_n
        .4byte  raxel_opening_2_at_y, raxel_opening_2_at_y_n, raxel_opening_2_at_z
        .4byte  raxel_opening_2_at_z_n, raxel_opening_2_view_ang, raxel_opening_2_view_ang_n
        .4byte  raxel_opening_2_zang, raxel_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_0_x, tokio_opening_0_x_n, tokio_opening_0_y, tokio_opening_0_y_n
        .4byte  tokio_opening_0_z, tokio_opening_0_z_n, tokio_opening_0_at_x, tokio_opening_0_at_x_n
        .4byte  tokio_opening_0_at_y, tokio_opening_0_at_y_n, tokio_opening_0_at_z
        .4byte  tokio_opening_0_at_z_n, tokio_opening_0_view_ang, tokio_opening_0_view_ang_n
        .4byte  tokio_opening_0_zang, tokio_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_1_x, tokio_opening_1_x_n, tokio_opening_1_y, tokio_opening_1_y_n
        .4byte  tokio_opening_1_z, tokio_opening_1_z_n, tokio_opening_1_at_x, tokio_opening_1_at_x_n
        .4byte  tokio_opening_1_at_y, tokio_opening_1_at_y_n, tokio_opening_1_at_z
        .4byte  tokio_opening_1_at_z_n, tokio_opening_1_view_ang, tokio_opening_1_view_ang_n
        .4byte  tokio_opening_1_zang, tokio_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_2_x, tokio_opening_2_x_n, tokio_opening_2_y, tokio_opening_2_y_n
        .4byte  tokio_opening_2_z, tokio_opening_2_z_n, tokio_opening_2_at_x, tokio_opening_2_at_x_n
        .4byte  tokio_opening_2_at_y, tokio_opening_2_at_y_n, tokio_opening_2_at_z
        .4byte  tokio_opening_2_at_z_n, tokio_opening_2_view_ang, tokio_opening_2_view_ang_n
        .4byte  tokio_opening_2_zang, tokio_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  sanman_opening_0_x, sanman_opening_0_x_n, sanman_opening_0_y, sanman_opening_0_y_n
        .4byte  sanman_opening_0_z, sanman_opening_0_z_n, sanman_opening_0_at_x, sanman_opening_0_at_x_n
        .4byte  sanman_opening_0_at_y, sanman_opening_0_at_y_n, sanman_opening_0_at_z
        .4byte  sanman_opening_0_at_z_n, sanman_opening_0_view_ang, sanman_opening_0_view_ang_n
        .4byte  sanman_opening_0_zang, sanman_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  sanman_opening_1_x, sanman_opening_1_x_n, sanman_opening_1_y, sanman_opening_1_y_n
        .4byte  sanman_opening_1_z, sanman_opening_1_z_n, sanman_opening_1_at_x, sanman_opening_1_at_x_n
        .4byte  sanman_opening_1_at_y, sanman_opening_1_at_y_n, sanman_opening_1_at_z
        .4byte  sanman_opening_1_at_z_n, sanman_opening_1_view_ang, sanman_opening_1_view_ang_n
        .4byte  sanman_opening_1_zang, sanman_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  sanman_opening_2_x, sanman_opening_2_x_n, sanman_opening_2_y, sanman_opening_2_y_n
        .4byte  sanman_opening_2_z, sanman_opening_2_z_n, sanman_opening_2_at_x, sanman_opening_2_at_x_n
        .4byte  sanman_opening_2_at_y, sanman_opening_2_at_y_n, sanman_opening_2_at_z
        .4byte  sanman_opening_2_at_z_n, sanman_opening_2_view_ang, sanman_opening_2_view_ang_n
        .4byte  sanman_opening_2_zang, sanman_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  jane_opening_0_x, jane_opening_0_x_n, jane_opening_0_y, jane_opening_0_y_n
        .4byte  jane_opening_0_z, jane_opening_0_z_n, jane_opening_0_at_x, jane_opening_0_at_x_n
        .4byte  jane_opening_0_at_y, jane_opening_0_at_y_n, jane_opening_0_at_z, jane_opening_0_at_z_n
        .4byte  view_ang_45, view_ang_45_n, zang_0
        .4byte  zang_0_n
    .byte   1, 0, 0, 0
        .4byte  jane_opening_1_x, jane_opening_1_x_n, jane_opening_1_y, jane_opening_1_y_n
        .4byte  jane_opening_1_z, jane_opening_1_z_n, jane_opening_1_at_x, jane_opening_1_at_x_n
        .4byte  jane_opening_1_at_y, jane_opening_1_at_y_n, jane_opening_1_at_z, jane_opening_1_at_z_n
        .4byte  jane_opening_1_view_ang, jane_opening_1_view_ang_n, jane_opening_1_zang
        .4byte  jane_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  jane_opening_2_x, jane_opening_2_x_n, jane_opening_2_y, jane_opening_2_y_n
        .4byte  jane_opening_2_z, jane_opening_2_z_n, jane_opening_2_at_x, jane_opening_2_at_x_n
        .4byte  jane_opening_2_at_y, jane_opening_2_at_y_n, jane_opening_2_at_z, jane_opening_2_at_z_n
        .4byte  jane_opening_2_view_ang, jane_opening_2_view_ang_n, jane_opening_2_zang
        .4byte  jane_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  honey_opening_0_x, honey_opening_0_x_n, honey_opening_0_y, honey_opening_0_y_n
        .4byte  honey_opening_0_z, honey_opening_0_z_n, honey_opening_0_at_x, honey_opening_0_at_x_n
        .4byte  honey_opening_0_at_y, honey_opening_0_at_y_n, honey_opening_0_at_z
        .4byte  honey_opening_0_at_z_n, honey_opening_0_view_ang, honey_opening_0_view_ang_n
        .4byte  honey_opening_0_zang, honey_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  honey_opening_1_x, honey_opening_1_x_n, honey_opening_1_y, honey_opening_1_y_n
        .4byte  honey_opening_1_z, honey_opening_1_z_n, honey_opening_1_at_x, honey_opening_1_at_x_n
        .4byte  honey_opening_1_at_y, honey_opening_1_at_y_n, honey_opening_1_at_z
        .4byte  honey_opening_1_at_z_n, honey_opening_1_view_ang, honey_opening_1_view_ang_n
        .4byte  honey_opening_1_zang, honey_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  honey_opening_2_x, honey_opening_2_x_n, honey_opening_2_y, honey_opening_2_y_n
        .4byte  honey_opening_2_z, honey_opening_2_z_n, honey_opening_2_at_x, honey_opening_2_at_x_n
        .4byte  honey_opening_2_at_y, honey_opening_2_at_y_n, honey_opening_2_at_z
        .4byte  honey_opening_2_at_z_n, view_ang_45, view_ang_45_n
        .4byte  zang_0, zang_0_n
    .byte   1, 0, 0, 0
        .4byte  picky_opening_0_x, picky_opening_0_x_n, picky_opening_0_y, picky_opening_0_y_n
        .4byte  picky_opening_0_z, picky_opening_0_z_n, picky_opening_0_at_x, picky_opening_0_at_x_n
        .4byte  picky_opening_0_at_y, picky_opening_0_at_y_n, picky_opening_0_at_z
        .4byte  picky_opening_0_at_z_n, picky_opening_0_view_ang, picky_opening_0_view_ang_n
        .4byte  picky_opening_0_zang, picky_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  picky_opening_1_x, picky_opening_1_x_n, picky_opening_1_y, picky_opening_1_y_n
        .4byte  picky_opening_1_z, picky_opening_1_z_n, picky_opening_1_at_x, picky_opening_1_at_x_n
        .4byte  picky_opening_1_at_y, picky_opening_1_at_y_n, picky_opening_1_at_z
        .4byte  picky_opening_1_at_z_n, picky_opening_1_view_ang, picky_opening_1_view_ang_n
        .4byte  picky_opening_1_zang, picky_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  picky_opening_2_x, picky_opening_2_x_n, picky_opening_2_y, picky_opening_2_y_n
        .4byte  picky_opening_2_z, picky_opening_2_z_n, picky_opening_2_at_x, picky_opening_2_at_x_n
        .4byte  picky_opening_2_at_y, picky_opening_2_at_y_n, picky_opening_2_at_z
        .4byte  picky_opening_2_at_z_n, picky_opening_2_view_ang, picky_opening_2_view_ang_n
        .4byte  picky_opening_2_zang, picky_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  mahler_opening_0_x, mahler_opening_0_x_n, mahler_opening_0_y, mahler_opening_0_y_n
        .4byte  mahler_opening_0_z, mahler_opening_0_z_n, mahler_opening_0_at_x, mahler_opening_0_at_x_n
        .4byte  mahler_opening_0_at_y, mahler_opening_0_at_y_n, mahler_opening_0_at_z
        .4byte  mahler_opening_0_at_z_n, mahler_opening_0_view_ang, mahler_opening_0_view_ang_n
        .4byte  mahler_opening_0_zang, mahler_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  mahler_opening_1_x, mahler_opening_1_x_n, mahler_opening_1_y, mahler_opening_1_y_n
        .4byte  mahler_opening_1_z, mahler_opening_1_z_n, mahler_opening_1_at_x, mahler_opening_1_at_x_n
        .4byte  mahler_opening_1_at_y, mahler_opening_1_at_y_n, mahler_opening_1_at_z
        .4byte  mahler_opening_1_at_z_n, mahler_opening_1_view_ang, mahler_opening_1_view_ang_n
        .4byte  mahler_opening_1_zang, mahler_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  mahler_opening_2_x, mahler_opening_2_x_n, mahler_opening_2_y, mahler_opening_2_y_n
        .4byte  mahler_opening_2_z, mahler_opening_2_z_n, mahler_opening_2_at_x, mahler_opening_2_at_x_n
        .4byte  mahler_opening_2_at_y, mahler_opening_2_at_y_n, mahler_opening_2_at_z
        .4byte  mahler_opening_2_at_z_n, mahler_opening_2_view_ang, mahler_opening_2_view_ang_n
        .4byte  mahler_opening_2_zang, mahler_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  bm_opening_0_x, bm_opening_0_x_n, bm_opening_0_y, bm_opening_0_y_n, bm_opening_0_z
        .4byte  bm_opening_0_z_n, bm_opening_0_at_x, bm_opening_0_at_x_n, bm_opening_0_at_y
        .4byte  bm_opening_0_at_y_n, bm_opening_0_at_z, bm_opening_0_at_z_n, bm_opening_0_view_ang
        .4byte  bm_opening_0_view_ang_n, bm_opening_0_zang, bm_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  bm_opening_0_x, bm_opening_0_x_n, bm_opening_0_y, bm_opening_0_y_n, bm_opening_0_z
        .4byte  bm_opening_0_z_n, bm_opening_0_at_x, bm_opening_0_at_x_n, bm_opening_0_at_y
        .4byte  bm_opening_0_at_y_n, bm_opening_0_at_z, bm_opening_0_at_z_n, bm_opening_0_view_ang
        .4byte  bm_opening_0_view_ang_n, bm_opening_0_zang, bm_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  bm_opening_0_x, bm_opening_0_x_n, bm_opening_0_y, bm_opening_0_y_n, bm_opening_0_z
        .4byte  bm_opening_0_z_n, bm_opening_0_at_x, bm_opening_0_at_x_n, bm_opening_0_at_y
        .4byte  bm_opening_0_at_y_n, bm_opening_0_at_z, bm_opening_0_at_z_n, bm_opening_0_view_ang
        .4byte  bm_opening_0_view_ang_n, bm_opening_0_zang, bm_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  charlie_opening_0_x, charlie_opening_0_x_n, charlie_opening_0_y, charlie_opening_0_y_n
        .4byte  charlie_opening_0_z, charlie_opening_0_z_n, charlie_opening_0_at_x
        .4byte  charlie_opening_0_at_x_n, charlie_opening_0_at_y, charlie_opening_0_at_y_n
        .4byte  charlie_opening_0_at_z, charlie_opening_0_at_z_n, charlie_opening_0_view_ang
        .4byte  charlie_opening_0_view_ang_n, charlie_opening_0_zang, charlie_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  charlie_opening_1_x, charlie_opening_1_x_n, charlie_opening_1_y, charlie_opening_1_y_n
        .4byte  charlie_opening_1_z, charlie_opening_1_z_n, charlie_opening_1_at_x
        .4byte  charlie_opening_1_at_x_n, charlie_opening_1_at_y, charlie_opening_1_at_y_n
        .4byte  charlie_opening_1_at_z, charlie_opening_1_at_z_n, charlie_opening_1_view_ang
        .4byte  charlie_opening_1_view_ang_n, charlie_opening_1_zang, charlie_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  charlie_opening_2_x, charlie_opening_2_x_n, charlie_opening_2_y, charlie_opening_2_y_n
        .4byte  charlie_opening_2_z, charlie_opening_2_z_n, charlie_opening_2_at_x
        .4byte  charlie_opening_2_at_x_n, charlie_opening_2_at_y, charlie_opening_2_at_y_n
        .4byte  charlie_opening_2_at_z, charlie_opening_2_at_z_n, charlie_opening_2_view_ang
        .4byte  charlie_opening_2_view_ang_n, charlie_opening_2_zang, charlie_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  emi_opening_0_x, emi_opening_0_x_n, emi_opening_0_y, emi_opening_0_y_n, emi_opening_0_z
        .4byte  emi_opening_0_z_n, emi_opening_0_at_x, emi_opening_0_at_x_n, emi_opening_0_at_y
        .4byte  emi_opening_0_at_y_n, emi_opening_0_at_z, emi_opening_0_at_z_n, emi_opening_0_view_ang
        .4byte  emi_opening_0_view_ang_n, emi_opening_0_zang, emi_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  emi_opening_1_x, emi_opening_1_x_n, emi_opening_1_y, emi_opening_1_y_n, emi_opening_1_z
        .4byte  emi_opening_1_z_n, emi_opening_1_at_x, emi_opening_1_at_x_n, emi_opening_1_at_y
        .4byte  emi_opening_1_at_y_n, emi_opening_1_at_z, emi_opening_1_at_z_n, emi_opening_1_view_ang
        .4byte  emi_opening_1_view_ang_n, emi_opening_1_zang, emi_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  emi_opening_2_x, emi_opening_2_x_n, emi_opening_2_y, emi_opening_2_y_n, emi_opening_2_z
        .4byte  emi_opening_2_z_n, emi_opening_2_at_x, emi_opening_2_at_x_n, emi_opening_2_at_y
        .4byte  emi_opening_2_at_y_n, emi_opening_2_at_z, emi_opening_2_at_z_n, view_ang_45
        .4byte  view_ang_45_n, zang_0, zang_0_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_opening_0_x, kuhn_opening_0_x_n, kuhn_opening_0_y, kuhn_opening_0_y_n
        .4byte  kuhn_opening_0_z, kuhn_opening_0_z_n, kuhn_opening_0_at_x, kuhn_opening_0_at_x_n
        .4byte  kuhn_opening_0_at_y, kuhn_opening_0_at_y_n, kuhn_opening_0_at_z, kuhn_opening_0_at_z_n
        .4byte  kuhn_opening_0_view_ang, kuhn_opening_0_view_ang_n, kuhn_opening_0_zang
        .4byte  kuhn_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_opening_1_x, kuhn_opening_1_x_n, kuhn_opening_1_y, kuhn_opening_1_y_n
        .4byte  kuhn_opening_1_z, kuhn_opening_1_z_n, kuhn_opening_1_at_x, kuhn_opening_1_at_x_n
        .4byte  kuhn_opening_1_at_y, kuhn_opening_1_at_y_n, kuhn_opening_1_at_z, kuhn_opening_1_at_z_n
        .4byte  kuhn_opening_1_view_ang, kuhn_opening_1_view_ang_n, kuhn_opening_1_zang
        .4byte  kuhn_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_opening_2_x, kuhn_opening_2_x_n, kuhn_opening_2_y, kuhn_opening_2_y_n
        .4byte  kuhn_opening_2_z, kuhn_opening_2_z_n, kuhn_opening_2_at_x, kuhn_opening_2_at_x_n
        .4byte  kuhn_opening_2_at_y, kuhn_opening_2_at_y_n, kuhn_opening_2_at_z, kuhn_opening_2_at_z_n
        .4byte  kuhn_opening_2_view_ang, kuhn_opening_2_view_ang_n, kuhn_opening_2_zang
        .4byte  kuhn_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_opening_0_x, kuhn_opening_0_x_n, kuhn_opening_0_y, kuhn_opening_0_y_n
        .4byte  kuhn_opening_0_z, kuhn_opening_0_z_n, kuhn_opening_0_at_x, kuhn_opening_0_at_x_n
        .4byte  kuhn_opening_0_at_y, kuhn_opening_0_at_y_n, kuhn_opening_0_at_z, kuhn_opening_0_at_z_n
        .4byte  kuhn_opening_0_view_ang, kuhn_opening_0_view_ang_n, kuhn_opening_0_zang
        .4byte  kuhn_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_opening_1_x, kuhn_opening_1_x_n, kuhn_opening_1_y, kuhn_opening_1_y_n
        .4byte  kuhn_opening_1_z, kuhn_opening_1_z_n, kuhn_opening_1_at_x, kuhn_opening_1_at_x_n
        .4byte  kuhn_opening_1_at_y, kuhn_opening_1_at_y_n, kuhn_opening_1_at_z, kuhn_opening_1_at_z_n
        .4byte  kuhn_opening_1_view_ang, kuhn_opening_1_view_ang_n, kuhn_opening_1_zang
        .4byte  kuhn_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_opening_2_x, kuhn_opening_2_x_n, kuhn_opening_2_y, kuhn_opening_2_y_n
        .4byte  kuhn_opening_2_z, kuhn_opening_2_z_n, kuhn_opening_2_at_x, kuhn_opening_2_at_x_n
        .4byte  kuhn_opening_2_at_y, kuhn_opening_2_at_y_n, kuhn_opening_2_at_z, kuhn_opening_2_at_z_n
        .4byte  kuhn_opening_2_view_ang, kuhn_opening_2_view_ang_n, kuhn_opening_2_zang
        .4byte  kuhn_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_0_x, tokio_opening_0_x_n, tokio_opening_0_y, tokio_opening_0_y_n
        .4byte  tokio_opening_0_z, tokio_opening_0_z_n, tokio_opening_0_at_x, tokio_opening_0_at_x_n
        .4byte  tokio_opening_0_at_y, tokio_opening_0_at_y_n, tokio_opening_0_at_z
        .4byte  tokio_opening_0_at_z_n, tokio_opening_0_view_ang, tokio_opening_0_view_ang_n
        .4byte  tokio_opening_0_zang, tokio_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_1_x, tokio_opening_1_x_n, tokio_opening_1_y, tokio_opening_1_y_n
        .4byte  tokio_opening_1_z, tokio_opening_1_z_n, tokio_opening_1_at_x, tokio_opening_1_at_x_n
        .4byte  tokio_opening_1_at_y, tokio_opening_1_at_y_n, tokio_opening_1_at_z
        .4byte  tokio_opening_1_at_z_n, tokio_opening_1_view_ang, tokio_opening_1_view_ang_n
        .4byte  tokio_opening_1_zang, tokio_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_2_x, tokio_opening_2_x_n, tokio_opening_2_y, tokio_opening_2_y_n
        .4byte  tokio_opening_2_z, tokio_opening_2_z_n, tokio_opening_2_at_x, tokio_opening_2_at_x_n
        .4byte  tokio_opening_2_at_y, tokio_opening_2_at_y_n, tokio_opening_2_at_z
        .4byte  tokio_opening_2_at_z_n, tokio_opening_2_view_ang, tokio_opening_2_view_ang_n
        .4byte  tokio_opening_2_zang, tokio_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_0_x, tokio_opening_0_x_n, tokio_opening_0_y, tokio_opening_0_y_n
        .4byte  tokio_opening_0_z, tokio_opening_0_z_n, tokio_opening_0_at_x, tokio_opening_0_at_x_n
        .4byte  tokio_opening_0_at_y, tokio_opening_0_at_y_n, tokio_opening_0_at_z
        .4byte  tokio_opening_0_at_z_n, tokio_opening_0_view_ang, tokio_opening_0_view_ang_n
        .4byte  tokio_opening_0_zang, tokio_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_1_x, tokio_opening_1_x_n, tokio_opening_1_y, tokio_opening_1_y_n
        .4byte  tokio_opening_1_z, tokio_opening_1_z_n, tokio_opening_1_at_x, tokio_opening_1_at_x_n
        .4byte  tokio_opening_1_at_y, tokio_opening_1_at_y_n, tokio_opening_1_at_z
        .4byte  tokio_opening_1_at_z_n, tokio_opening_1_view_ang, tokio_opening_1_view_ang_n
        .4byte  tokio_opening_1_zang, tokio_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuma_opening_2_x, kuma_opening_2_x_n, kuma_opening_2_y, kuma_opening_2_y_n
        .4byte  kuma_opening_2_z, kuma_opening_2_z_n, kuma_opening_2_at_x, kuma_opening_2_at_x_n
        .4byte  kuma_opening_2_at_y, kuma_opening_2_at_y_n, kuma_opening_2_at_z, kuma_opening_2_at_z_n
        .4byte  kuma_opening_2_view_ang, kuma_opening_2_view_ang_n, kuma_opening_2_zang
        .4byte  kuma_opening_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_0_x, tokio_opening_0_x_n, tokio_opening_0_y, tokio_opening_0_y_n
        .4byte  tokio_opening_0_z, tokio_opening_0_z_n, tokio_opening_0_at_x, tokio_opening_0_at_x_n
        .4byte  tokio_opening_0_at_y, tokio_opening_0_at_y_n, tokio_opening_0_at_z
        .4byte  tokio_opening_0_at_z_n, tokio_opening_0_view_ang, tokio_opening_0_view_ang_n
        .4byte  tokio_opening_0_zang, tokio_opening_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_1_x, tokio_opening_1_x_n, tokio_opening_1_y, tokio_opening_1_y_n
        .4byte  tokio_opening_1_z, tokio_opening_1_z_n, tokio_opening_1_at_x, tokio_opening_1_at_x_n
        .4byte  tokio_opening_1_at_y, tokio_opening_1_at_y_n, tokio_opening_1_at_z
        .4byte  tokio_opening_1_at_z_n, tokio_opening_1_view_ang, tokio_opening_1_view_ang_n
        .4byte  tokio_opening_1_zang, tokio_opening_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_opening_2_x, tokio_opening_2_x_n, tokio_opening_2_y, tokio_opening_2_y_n
        .4byte  tokio_opening_2_z, tokio_opening_2_z_n, tokio_opening_2_at_x, tokio_opening_2_at_x_n
        .4byte  tokio_opening_2_at_y, tokio_opening_2_at_y_n, tokio_opening_2_at_z
        .4byte  tokio_opening_2_at_z_n, tokio_opening_2_view_ang, tokio_opening_2_view_ang_n
        .4byte  tokio_opening_2_zang, tokio_opening_2_zang_n

# The track for all fighters when the byte 0x5DD4 is 3.
# Used by cam_set.
entry   opening_camera_track_3
    .byte   1, 0, 0, 0
        .4byte  opening_3_x, opening_3_x_n, opening_3_y, opening_3_y_n, opening_3_z, opening_3_z_n
        .4byte  opening_3_at_x, opening_3_at_x_n, opening_3_at_y, opening_3_at_y_n, opening_3_at_z
        .4byte  opening_3_at_z_n, opening_3_view_ang, opening_3_view_ang_n, opening_3_zang
        .4byte  opening_3_zang_n

# The same at the end of a match, when tetsuzan_finish is 2.
# Used by cam_victory.
entry   tetsuzan_camera_track
    .byte   1, 0, 0, 0
        .4byte  tetsuzan_x, tetsuzan_x_n, tetsuzan_y, tetsuzan_y_n, tetsuzan_z, tetsuzan_z_n
        .4byte  tetsuzan_at_x, tetsuzan_at_x_n, tetsuzan_at_y, tetsuzan_at_y_n, tetsuzan_at_z
        .4byte  tetsuzan_at_z_n, tetsuzan_view_ang, tetsuzan_view_ang_n, tetsuzan_zang, tetsuzan_zang_n

# GRACE: three camera tracks for the end of a match, by the byte 0x5DD4.
# Used by cam_victory.
entry   victory_camera_tracks
    .byte   1, 0, 0, 0
        .4byte  grace_victory_0_x, grace_victory_0_x_n, grace_victory_0_y, grace_victory_0_y_n
        .4byte  grace_victory_0_z, grace_victory_0_z_n, grace_victory_0_at_x, grace_victory_0_at_x_n
        .4byte  grace_victory_0_at_y, grace_victory_0_at_y_n, grace_victory_0_at_z
        .4byte  grace_victory_0_at_z_n, grace_victory_0_view_ang, grace_victory_0_view_ang_n
        .4byte  grace_victory_0_zang, grace_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  grace_victory_1_x, grace_victory_1_x_n, grace_victory_1_y, grace_victory_1_y_n
        .4byte  grace_victory_1_z, grace_victory_1_z_n, grace_victory_1_at_x, grace_victory_1_at_x_n
        .4byte  grace_victory_1_at_y, grace_victory_1_at_y_n, grace_victory_1_at_z
        .4byte  grace_victory_1_at_z_n, grace_victory_1_view_ang, grace_victory_1_view_ang_n
        .4byte  grace_victory_1_zang, grace_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  grace_victory_2_x, grace_victory_2_x_n, grace_victory_2_y, grace_victory_2_y_n
        .4byte  grace_victory_2_z, grace_victory_2_z_n, grace_victory_2_at_x, grace_victory_2_at_x_n
        .4byte  grace_victory_2_at_y, grace_victory_2_at_y_n, grace_victory_2_at_z
        .4byte  grace_victory_2_at_z_n, grace_victory_2_view_ang, grace_victory_2_view_ang_n
        .4byte  grace_victory_2_zang, grace_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  bahn_victory_0_x, bahn_victory_0_x_n, bahn_victory_0_y, bahn_victory_0_y_n
        .4byte  bahn_victory_0_z, bahn_victory_0_z_n, bahn_victory_0_at_x, bahn_victory_0_at_x_n
        .4byte  bahn_victory_0_at_y, bahn_victory_0_at_y_n, bahn_victory_0_at_z, bahn_victory_0_at_z_n
        .4byte  bahn_victory_0_view_ang, bahn_victory_0_view_ang_n, bahn_victory_0_zang
        .4byte  bahn_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  bahn_victory_1_x, bahn_victory_1_x_n, bahn_victory_1_y, bahn_victory_1_y_n
        .4byte  bahn_victory_1_z, bahn_victory_1_z_n, bahn_victory_1_at_x, bahn_victory_1_at_x_n
        .4byte  bahn_victory_1_at_y, bahn_victory_1_at_y_n, bahn_victory_1_at_z, bahn_victory_1_at_z_n
        .4byte  bahn_victory_1_view_ang, bahn_victory_1_view_ang_n, bahn_victory_1_zang
        .4byte  bahn_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  bahn_victory_2_x, bahn_victory_2_x_n, bahn_victory_2_y, bahn_victory_2_y_n
        .4byte  bahn_victory_2_z, bahn_victory_2_z_n, bahn_victory_2_at_x, bahn_victory_2_at_x_n
        .4byte  bahn_victory_2_at_y, bahn_victory_2_at_y_n, bahn_victory_2_at_z, bahn_victory_2_at_z_n
        .4byte  bahn_victory_2_view_ang, bahn_victory_2_view_ang_n, bahn_victory_2_zang
        .4byte  bahn_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  raxel_victory_0_x, raxel_victory_0_x_n, raxel_victory_0_y, raxel_victory_0_y_n
        .4byte  raxel_victory_0_z, raxel_victory_0_z_n, raxel_victory_0_at_x, raxel_victory_0_at_x_n
        .4byte  raxel_victory_0_at_y, raxel_victory_0_at_y_n, raxel_victory_0_at_z
        .4byte  raxel_victory_0_at_z_n, raxel_victory_0_view_ang, raxel_victory_0_view_ang_n
        .4byte  raxel_victory_0_zang, raxel_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  raxel_victory_1_x, raxel_victory_1_x_n, raxel_victory_1_y, raxel_victory_1_y_n
        .4byte  raxel_victory_1_z, raxel_victory_1_z_n, raxel_victory_1_at_x, raxel_victory_1_at_x_n
        .4byte  raxel_victory_1_at_y, raxel_victory_1_at_y_n, raxel_victory_1_at_z
        .4byte  raxel_victory_1_at_z_n, raxel_victory_1_view_ang, raxel_victory_1_view_ang_n
        .4byte  raxel_victory_1_zang, raxel_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  raxel_victory_2_x, raxel_victory_2_x_n, raxel_victory_2_y, raxel_victory_2_y_n
        .4byte  raxel_victory_2_z, raxel_victory_2_z_n, raxel_victory_2_at_x, raxel_victory_2_at_x_n
        .4byte  raxel_victory_2_at_y, raxel_victory_2_at_y_n, raxel_victory_2_at_z
        .4byte  raxel_victory_2_at_z_n, raxel_victory_2_view_ang, raxel_victory_2_view_ang_n
        .4byte  raxel_victory_2_zang, raxel_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_victory_0_x, tokio_victory_0_x_n, tokio_victory_0_y, tokio_victory_0_y_n
        .4byte  tokio_victory_0_z, tokio_victory_0_z_n, tokio_victory_0_at_x, tokio_victory_0_at_x_n
        .4byte  tokio_victory_0_at_y, tokio_victory_0_at_y_n, tokio_victory_0_at_z
        .4byte  tokio_victory_0_at_z_n, tokio_victory_0_view_ang, tokio_victory_0_view_ang_n
        .4byte  tokio_victory_0_zang, tokio_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_victory_1_x, tokio_victory_1_x_n, tokio_victory_1_y, tokio_victory_1_y_n
        .4byte  tokio_victory_1_z, tokio_victory_1_z_n, tokio_victory_1_at_x, tokio_victory_1_at_x_n
        .4byte  tokio_victory_1_at_y, tokio_victory_1_at_y_n, tokio_victory_1_at_z
        .4byte  tokio_victory_1_at_z_n, tokio_victory_1_view_ang, tokio_victory_1_view_ang_n
        .4byte  tokio_victory_1_zang, tokio_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  tokio_victory_2_x, tokio_victory_2_x_n, tokio_victory_2_y, tokio_victory_2_y_n
        .4byte  tokio_victory_2_z, tokio_victory_2_z_n, tokio_victory_2_at_x, tokio_victory_2_at_x_n
        .4byte  tokio_victory_2_at_y, tokio_victory_2_at_y_n, tokio_victory_2_at_z
        .4byte  tokio_victory_2_at_z_n, tokio_victory_2_view_ang, tokio_victory_2_view_ang_n
        .4byte  tokio_victory_2_zang, tokio_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  sanman_victory_0_x, sanman_victory_0_x_n, sanman_victory_0_y, sanman_victory_0_y_n
        .4byte  sanman_victory_0_z, sanman_victory_0_z_n, sanman_victory_0_at_x, sanman_victory_0_at_x_n
        .4byte  sanman_victory_0_at_y, sanman_victory_0_at_y_n, sanman_victory_0_at_z
        .4byte  sanman_victory_0_at_z_n, sanman_victory_0_view_ang, sanman_victory_0_view_ang_n
        .4byte  sanman_victory_0_zang, sanman_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  sanman_victory_1_x, sanman_victory_1_x_n, sanman_victory_1_y, sanman_victory_1_y_n
        .4byte  sanman_victory_1_z, sanman_victory_1_z_n, sanman_victory_1_at_x, sanman_victory_1_at_x_n
        .4byte  sanman_victory_1_at_y, sanman_victory_1_at_y_n, sanman_victory_1_at_z
        .4byte  sanman_victory_1_at_z_n, sanman_victory_1_view_ang, sanman_victory_1_view_ang_n
        .4byte  sanman_victory_1_zang, sanman_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  sanman_victory_2_x, sanman_victory_2_x_n, sanman_victory_2_y, sanman_victory_2_y_n
        .4byte  sanman_victory_2_z, sanman_victory_2_z_n, sanman_victory_2_at_x, sanman_victory_2_at_x_n
        .4byte  sanman_victory_2_at_y, sanman_victory_2_at_y_n, sanman_victory_2_at_z
        .4byte  sanman_victory_2_at_z_n, sanman_victory_2_view_ang, sanman_victory_2_view_ang_n
        .4byte  sanman_victory_2_zang, sanman_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  jane_victory_0_x, jane_victory_0_x_n, jane_victory_0_y, jane_victory_0_y_n
        .4byte  jane_victory_0_z, jane_victory_0_z_n, jane_victory_0_at_x, jane_victory_0_at_x_n
        .4byte  jane_victory_0_at_y, jane_victory_0_at_y_n, jane_victory_0_at_z, jane_victory_0_at_z_n
        .4byte  jane_victory_0_view_ang, jane_victory_0_view_ang_n, jane_victory_0_zang
        .4byte  jane_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  jane_victory_1_x, jane_victory_1_x_n, jane_victory_1_y, jane_victory_1_y_n
        .4byte  jane_victory_1_z, jane_victory_1_z_n, jane_victory_1_at_x, jane_victory_1_at_x_n
        .4byte  jane_victory_1_at_y, jane_victory_1_at_y_n, jane_victory_1_at_z, jane_victory_1_at_z_n
        .4byte  jane_victory_1_view_ang, jane_victory_1_view_ang_n, jane_victory_1_zang
        .4byte  jane_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  jane_victory_2_x, jane_victory_2_x_n, jane_victory_2_y, jane_victory_2_y_n
        .4byte  jane_victory_2_z, jane_victory_2_z_n, jane_victory_2_at_x, jane_victory_2_at_x_n
        .4byte  jane_victory_2_at_y, jane_victory_2_at_y_n, jane_victory_2_at_z, jane_victory_2_at_z_n
        .4byte  jane_victory_2_view_ang, jane_victory_2_view_ang_n, jane_victory_2_zang
        .4byte  jane_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  honey_victory_0_x, honey_victory_0_x_n, honey_victory_0_y, honey_victory_0_y_n
        .4byte  honey_victory_0_z, honey_victory_0_z_n, honey_victory_0_at_x, honey_victory_0_at_x_n
        .4byte  honey_victory_0_at_y, honey_victory_0_at_y_n, honey_victory_0_at_z
        .4byte  honey_victory_0_at_z_n, honey_victory_0_view_ang, honey_victory_0_view_ang_n
        .4byte  honey_victory_0_zang, honey_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  honey_victory_1_x, honey_victory_1_x_n, honey_victory_1_y, honey_victory_1_y_n
        .4byte  honey_victory_1_z, honey_victory_1_z_n, honey_victory_1_at_x, honey_victory_1_at_x_n
        .4byte  honey_victory_1_at_y, honey_victory_1_at_y_n, honey_victory_1_at_z
        .4byte  honey_victory_1_at_z_n, honey_victory_1_view_ang, honey_victory_1_view_ang_n
        .4byte  honey_victory_1_zang, honey_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  honey_victory_2_x, honey_victory_2_x_n, honey_victory_2_y, honey_victory_2_y_n
        .4byte  honey_victory_2_z, honey_victory_2_z_n, honey_victory_2_at_x, honey_victory_2_at_x_n
        .4byte  honey_victory_2_at_y, honey_victory_2_at_y_n, honey_victory_2_at_z
        .4byte  honey_victory_2_at_z_n, honey_victory_2_view_ang, honey_victory_2_view_ang_n
        .4byte  honey_victory_2_zang, honey_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  picky_victory_0_x, picky_victory_0_x_n, picky_victory_0_y, picky_victory_0_y_n
        .4byte  picky_victory_0_z, picky_victory_0_z_n, picky_victory_0_at_x, picky_victory_0_at_x_n
        .4byte  picky_victory_0_at_y, picky_victory_0_at_y_n, picky_victory_0_at_z
        .4byte  picky_victory_0_at_z_n, picky_victory_0_view_ang, picky_victory_0_view_ang_n
        .4byte  picky_victory_0_zang, picky_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  picky_victory_1_x, picky_victory_1_x_n, picky_victory_1_y, picky_victory_1_y_n
        .4byte  picky_victory_1_z, picky_victory_1_z_n, picky_victory_1_at_x, picky_victory_1_at_x_n
        .4byte  picky_victory_1_at_y, picky_victory_1_at_y_n, picky_victory_1_at_z
        .4byte  picky_victory_1_at_z_n, picky_victory_1_view_ang, picky_victory_1_view_ang_n
        .4byte  picky_victory_1_zang, picky_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  picky_victory_2_x, picky_victory_2_x_n, picky_victory_2_y, picky_victory_2_y_n
        .4byte  picky_victory_2_z, picky_victory_2_z_n, picky_victory_2_at_x, picky_victory_2_at_x_n
        .4byte  picky_victory_2_at_y, picky_victory_2_at_y_n, picky_victory_2_at_z
        .4byte  picky_victory_2_at_z_n, picky_victory_2_view_ang, picky_victory_2_view_ang_n
        .4byte  picky_victory_2_zang, picky_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  mahler_victory_0_x, mahler_victory_0_x_n, mahler_victory_0_y, mahler_victory_0_y_n
        .4byte  mahler_victory_0_z, mahler_victory_0_z_n, mahler_victory_0_at_x, mahler_victory_0_at_x_n
        .4byte  mahler_victory_0_at_y, mahler_victory_0_at_y_n, mahler_victory_0_at_z
        .4byte  mahler_victory_0_at_z_n, mahler_victory_0_view_ang, mahler_victory_0_view_ang_n
        .4byte  mahler_victory_0_zang, mahler_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  mahler_victory_1_x, mahler_victory_1_x_n, mahler_victory_1_y, mahler_victory_1_y_n
        .4byte  mahler_victory_1_z, mahler_victory_1_z_n, mahler_victory_1_at_x, mahler_victory_1_at_x_n
        .4byte  mahler_victory_1_at_y, mahler_victory_1_at_y_n, mahler_victory_1_at_z
        .4byte  mahler_victory_1_at_z_n, mahler_victory_1_view_ang, mahler_victory_1_view_ang_n
        .4byte  mahler_victory_1_zang, mahler_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  mahler_victory_2_x, mahler_victory_2_x_n, mahler_victory_2_y, mahler_victory_2_y_n
        .4byte  mahler_victory_2_z, mahler_victory_2_z_n, mahler_victory_2_at_x, mahler_victory_2_at_x_n
        .4byte  mahler_victory_2_at_y, mahler_victory_2_at_y_n, mahler_victory_2_at_z
        .4byte  mahler_victory_2_at_z_n, mahler_victory_2_view_ang, mahler_victory_2_view_ang_n
        .4byte  mahler_victory_2_zang, mahler_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  bm_victory_0_x, bm_victory_0_x_n, bm_victory_0_y, bm_victory_0_y_n, bm_victory_0_z
        .4byte  bm_victory_0_z_n, bm_victory_0_at_x, bm_victory_0_at_x_n, bm_victory_0_at_y
        .4byte  bm_victory_0_at_y_n, bm_victory_0_at_z, bm_victory_0_at_z_n, bm_victory_0_view_ang
        .4byte  bm_victory_0_view_ang_n, bm_victory_0_zang, bm_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  bm_victory_0_x, bm_victory_0_x_n, bm_victory_0_y, bm_victory_0_y_n, bm_victory_0_z
        .4byte  bm_victory_0_z_n, bm_victory_0_at_x, bm_victory_0_at_x_n, bm_victory_0_at_y
        .4byte  bm_victory_0_at_y_n, bm_victory_0_at_z, bm_victory_0_at_z_n, bm_victory_0_view_ang
        .4byte  bm_victory_0_view_ang_n, bm_victory_0_zang, bm_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  bm_victory_0_x, bm_victory_0_x_n, bm_victory_0_y, bm_victory_0_y_n, bm_victory_0_z
        .4byte  bm_victory_0_z_n, bm_victory_0_at_x, bm_victory_0_at_x_n, bm_victory_0_at_y
        .4byte  bm_victory_0_at_y_n, bm_victory_0_at_z, bm_victory_0_at_z_n, bm_victory_0_view_ang
        .4byte  bm_victory_0_view_ang_n, bm_victory_0_zang, bm_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  charlie_victory_0_x, charlie_victory_0_x_n, charlie_victory_0_y, charlie_victory_0_y_n
        .4byte  charlie_victory_0_z, charlie_victory_0_z_n, charlie_victory_0_at_x
        .4byte  charlie_victory_0_at_x_n, charlie_victory_0_at_y, charlie_victory_0_at_y_n
        .4byte  charlie_victory_0_at_z, charlie_victory_0_at_z_n, charlie_victory_0_view_ang
        .4byte  charlie_victory_0_view_ang_n, charlie_victory_0_zang, charlie_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  charlie_victory_1_x, charlie_victory_1_x_n, charlie_victory_1_y, charlie_victory_1_y_n
        .4byte  charlie_victory_1_z, charlie_victory_1_z_n, charlie_victory_1_at_x
        .4byte  charlie_victory_1_at_x_n, charlie_victory_1_at_y, charlie_victory_1_at_y_n
        .4byte  charlie_victory_1_at_z, charlie_victory_1_at_z_n, charlie_victory_1_view_ang
        .4byte  charlie_victory_1_view_ang_n, charlie_victory_1_zang, charlie_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  charlie_victory_2_x, charlie_victory_2_x_n, charlie_victory_2_y, charlie_victory_2_y_n
        .4byte  charlie_victory_2_z, charlie_victory_2_z_n, charlie_victory_2_at_x
        .4byte  charlie_victory_2_at_x_n, charlie_victory_2_at_y, charlie_victory_2_at_y_n
        .4byte  charlie_victory_2_at_z, charlie_victory_2_at_z_n, charlie_victory_2_view_ang
        .4byte  charlie_victory_2_view_ang_n, charlie_victory_2_zang, charlie_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  emi_victory_0_x, emi_victory_0_x_n, emi_victory_0_y, emi_victory_0_y_n, emi_victory_0_z
        .4byte  emi_victory_0_z_n, emi_victory_0_at_x, emi_victory_0_at_x_n, emi_victory_0_at_y
        .4byte  emi_victory_0_at_y_n, emi_victory_0_at_z, emi_victory_0_at_z_n, emi_victory_0_view_ang
        .4byte  emi_victory_0_view_ang_n, emi_victory_0_zang, emi_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  emi_victory_1_x, emi_victory_1_x_n, emi_victory_1_y, emi_victory_1_y_n, emi_victory_1_z
        .4byte  emi_victory_1_z_n, emi_victory_1_at_x, emi_victory_1_at_x_n, emi_victory_1_at_y
        .4byte  emi_victory_1_at_y_n, emi_victory_1_at_z, emi_victory_1_at_z_n, emi_victory_1_view_ang
        .4byte  emi_victory_1_view_ang_n, emi_victory_1_zang, emi_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  emi_victory_2_x, emi_victory_2_x_n, emi_victory_2_y, emi_victory_2_y_n, emi_victory_2_z
        .4byte  emi_victory_2_z_n, emi_victory_2_at_x, emi_victory_2_at_x_n, emi_victory_2_at_y
        .4byte  emi_victory_2_at_y_n, emi_victory_2_at_z, emi_victory_2_at_z_n, emi_victory_2_view_ang
        .4byte  emi_victory_2_view_ang_n, emi_victory_2_zang, emi_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_victory_0_x, kuhn_victory_0_x_n, kuhn_victory_0_y, kuhn_victory_0_y_n
        .4byte  kuhn_victory_0_z, kuhn_victory_0_z_n, kuhn_victory_0_at_x, kuhn_victory_0_at_x_n
        .4byte  kuhn_victory_0_at_y, kuhn_victory_0_at_y_n, kuhn_victory_0_at_z, kuhn_victory_0_at_z_n
        .4byte  kuhn_victory_0_view_ang, kuhn_victory_0_view_ang_n, kuhn_victory_0_zang
        .4byte  kuhn_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_victory_1_x, kuhn_victory_1_x_n, kuhn_victory_1_y, kuhn_victory_1_y_n
        .4byte  kuhn_victory_1_z, kuhn_victory_1_z_n, kuhn_victory_1_at_x, kuhn_victory_1_at_x_n
        .4byte  kuhn_victory_1_at_y, kuhn_victory_1_at_y_n, kuhn_victory_1_at_z, kuhn_victory_1_at_z_n
        .4byte  kuhn_victory_1_view_ang, kuhn_victory_1_view_ang_n, kuhn_victory_1_zang
        .4byte  kuhn_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_victory_2_x, kuhn_victory_2_x_n, kuhn_victory_2_y, kuhn_victory_2_y_n
        .4byte  kuhn_victory_2_z, kuhn_victory_2_z_n, kuhn_victory_2_at_x, kuhn_victory_2_at_x_n
        .4byte  kuhn_victory_2_at_y, kuhn_victory_2_at_y_n, kuhn_victory_2_at_z, kuhn_victory_2_at_z_n
        .4byte  kuhn_victory_2_view_ang, kuhn_victory_2_view_ang_n, kuhn_victory_2_zang
        .4byte  kuhn_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_victory_0_x, kuhn_victory_0_x_n, kuhn_victory_0_y, kuhn_victory_0_y_n
        .4byte  kuhn_victory_0_z, kuhn_victory_0_z_n, kuhn_victory_0_at_x, kuhn_victory_0_at_x_n
        .4byte  kuhn_victory_0_at_y, kuhn_victory_0_at_y_n, kuhn_victory_0_at_z, kuhn_victory_0_at_z_n
        .4byte  kuhn_victory_0_view_ang, kuhn_victory_0_view_ang_n, kuhn_victory_0_zang
        .4byte  kuhn_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_victory_1_x, kuhn_victory_1_x_n, kuhn_victory_1_y, kuhn_victory_1_y_n
        .4byte  kuhn_victory_1_z, kuhn_victory_1_z_n, kuhn_victory_1_at_x, kuhn_victory_1_at_x_n
        .4byte  kuhn_victory_1_at_y, kuhn_victory_1_at_y_n, kuhn_victory_1_at_z, kuhn_victory_1_at_z_n
        .4byte  kuhn_victory_1_view_ang, kuhn_victory_1_view_ang_n, kuhn_victory_1_zang
        .4byte  kuhn_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuhn_victory_2_x, kuhn_victory_2_x_n, kuhn_victory_2_y, kuhn_victory_2_y_n
        .4byte  kuhn_victory_2_z, kuhn_victory_2_z_n, kuhn_victory_2_at_x, kuhn_victory_2_at_x_n
        .4byte  kuhn_victory_2_at_y, kuhn_victory_2_at_y_n, kuhn_victory_2_at_z, kuhn_victory_2_at_z_n
        .4byte  kuhn_victory_2_view_ang, kuhn_victory_2_view_ang_n, kuhn_victory_2_zang
        .4byte  kuhn_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  delsol_victory_0_x, delsol_victory_0_x_n, delsol_victory_0_y, delsol_victory_0_y_n
        .4byte  delsol_victory_0_z, delsol_victory_0_z_n, delsol_victory_0_at_x, delsol_victory_0_at_x_n
        .4byte  delsol_victory_0_at_y, delsol_victory_0_at_y_n, delsol_victory_0_at_z
        .4byte  delsol_victory_0_at_z_n, delsol_victory_0_view_ang, delsol_victory_0_view_ang_n
        .4byte  delsol_victory_0_zang, delsol_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  delsol_victory_1_x, delsol_victory_1_x_n, delsol_victory_1_y, delsol_victory_1_y_n
        .4byte  delsol_victory_1_z, delsol_victory_1_z_n, delsol_victory_1_at_x, delsol_victory_1_at_x_n
        .4byte  delsol_victory_1_at_y, delsol_victory_1_at_y_n, delsol_victory_1_at_z
        .4byte  delsol_victory_1_at_z_n, delsol_victory_1_view_ang, delsol_victory_1_view_ang_n
        .4byte  delsol_victory_1_zang, delsol_victory_1_zang_n
    .byte   1, 0, 0, 0
        .4byte  delsol_victory_2_x, delsol_victory_2_x_n, delsol_victory_2_y, delsol_victory_2_y_n
        .4byte  delsol_victory_2_z, delsol_victory_2_z_n, delsol_victory_2_at_x, delsol_victory_2_at_x_n
        .4byte  delsol_victory_2_at_y, delsol_victory_2_at_y_n, delsol_victory_2_at_z
        .4byte  delsol_victory_2_at_z_n, delsol_victory_2_view_ang, delsol_victory_2_view_ang_n
        .4byte  delsol_victory_2_zang, delsol_victory_2_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuma_victory_0_x, kuma_victory_0_x_n, kuma_victory_0_y, kuma_victory_0_y_n
        .4byte  kuma_victory_0_z, kuma_victory_0_z_n, kuma_victory_0_at_x, kuma_victory_0_at_x_n
        .4byte  kuma_victory_0_at_y, kuma_victory_0_at_y_n, kuma_victory_0_at_z, kuma_victory_0_at_z_n
        .4byte  kuma_victory_0_view_ang, kuma_victory_0_view_ang_n, kuma_victory_0_zang
        .4byte  kuma_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuma_victory_0_x, kuma_victory_0_x_n, kuma_victory_0_y, kuma_victory_0_y_n
        .4byte  kuma_victory_0_z, kuma_victory_0_z_n, kuma_victory_0_at_x, kuma_victory_0_at_x_n
        .4byte  kuma_victory_0_at_y, kuma_victory_0_at_y_n, kuma_victory_0_at_z, kuma_victory_0_at_z_n
        .4byte  kuma_victory_0_view_ang, kuma_victory_0_view_ang_n, kuma_victory_0_zang
        .4byte  kuma_victory_0_zang_n
    .byte   1, 0, 0, 0
        .4byte  kuma_victory_0_x, kuma_victory_0_x_n, kuma_victory_0_y, kuma_victory_0_y_n
        .4byte  kuma_victory_0_z, kuma_victory_0_z_n, kuma_victory_0_at_x, kuma_victory_0_at_x_n
        .4byte  kuma_victory_0_at_y, kuma_victory_0_at_y_n, kuma_victory_0_at_z, kuma_victory_0_at_z_n
        .4byte  kuma_victory_0_view_ang, kuma_victory_0_view_ang_n, kuma_victory_0_zang
        .4byte  kuma_victory_0_zang_n
