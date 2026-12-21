/* FUNC 0x24168 0x53C */
/* DATA 0x125294 */
# What the stage effects share
#
# Three helpers: one turns a direction into the two angles of a model, one builds the word that
# gives the next models their colour and texture, and one prepares the tables that are read from
# the graphics ROM.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Computes the texture coordinates of r5 points of a mirror. r3 = their normals, r4 = their
# places, both turned by the current matrix; f12 to f14 = the camera. The direction from the
# camera to the point is reflected at the normal; x and y of it, for a length of 1, times 512 and
# plus 512 go to r6 as two words.
func    reflection_tex_coords
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    push    r18, r19, r20, r21
    addi    r16, r3, -4
    addi    r17, r6, 0
    addi    r20, r4, -4
    mtctr   r5
    addi    r1, r1, -16
    li      r21, 4
.L_241B0:
    lfsu    f1, 4(r16)
    lfsu    f2, 4(r16)
    lfsu    f3, 4(r16)
    bl      mtx_mul_vec
    fmr     f16, f1
    fmr     f17, f2
    fmr     f18, f3
    lfsu    f1, 4(r20)
    lfsu    f2, 4(r20)
    lfsu    f3, 4(r20)
    bl      mtx_mul_point
    fsubs   f6, f1, f12
    fsubs   f7, f2, f13
    fsubs   f8, f3, f14
    fmuls   f1, f6, f16
    fmadds  f1, f7, f17, f1
    fmadds  f1, f8, f18, f1
    fadds   f1, f1, f1
    fmsubs  f16, f16, f1, f6
    fmsubs  f17, f17, f1, f7
    fmsubs  f18, f18, f1, f8
    fmuls   f1, f16, f16
    fmadds  f1, f17, f17, f1
    fmadds  f1, f18, f18, f1
    bl      inv_sqrt
    getf    f3, reflection_tex_coords_512   # 512.0
    fmuls   f2, f2, f3
    fmuls   f16, f16, f2
    fmuls   f17, f17, f2
    fadds   f16, f16, f3
    fadds   f17, f17, f3
    fctiw   f16, f16
    fctiw   f17, f17
    stfiwx  f16, 0, r17
    stfiwx  f17, r21, r17
    addi    r17, r17, 8
    bdnz    .L_241B0
    addi    r1, r1, 16
    pop     r18, r19, r20, r21
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Says where the textures of the next model lie: r3 and r4 are added to their x and y in steps of
# 32, r5 is the half of the texture memory. Kept in texture_offset, with bit 15 so that it counts.
# Nothing calls it: the other routines do the same in place.
func    set_texture_offset
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    rlwimi  r2, r5, 14, 0x4000
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    blr

# Kind 3 of the RAM objects: moves the texture over a model. From the polygons in the CROM (0x30)
# it takes the fourth word of each head, with the low 6 bits from 0x98 of the record, and the
# fourth word of each point, the texture coordinates, with 0x9C and 0x9E added, and writes them
# into the copy in RAM (0x34).
func    ramobj_put_moved_texture
    mflr    r2
    bl      save_regs
    mr      r16, r3
    lhz     r3, 0x28(r16)
    or.     r3, r3, r3
    beq     .L_24340
    li      r3, 1
    bl      crom_bank
    lhz     r23, 0x98(r16)
    lhz     r17, 0x9C(r16)
    lhz     r18, 0x9E(r16)
    lwz     r26, 0x34(r16)
    lwz     r27, 0x30(r16)
    lwz     r29, 0x44(r16)
    addi    r29, r29, -2
.L_242E0:
    lhau    r25, 2(r29)
    or.     r9, r25, r25
    blt     .L_24340
    beq-    .L_242E0
    li      r10, 12
    lwbrx   r3, r10, r27
    rlwimi  r3, r23, 0, 0x3F
    stwbrx  r3, r10, r26
    addi    r26, r26, 28
    addi    r27, r27, 28
    mtctr   r25
    li      r10, 12
.L_24310:
    lhzu    r22, 2(r29)
    lwbrx   r4, r10, r27
    rlwinm  r5, r4, 0, 0xFFFF
    srwi    r4, r4, 16
    add     r4, r4, r17
    add     r5, r5, r18
    rlwimi  r5, r4, 16, 0xFFFF0000
    stwbrx  r5, r10, r26
    addi    r26, r26, 16
    addi    r27, r27, 16
    bdnz    .L_24310
    b       .L_242E0
.L_24340:
    li      r3, 3
    bl      crom_bank
    bl      restore_regs
    mtlr    r2
    blr

table   main_mode_jumps
    # jumps of the main state machine
    .4byte  state_warning_int               # 0 WARNING_INT
    .4byte  state_warning_dsp               # 1 WARNING_DSP
    .4byte  state_adv_int                   # 2 ADV_INT
    .4byte  state_adv_dsp                   # 3 ADV_DSP
    .4byte  state_sel_int                   # 4 SEL_INT
    .4byte  state_sel_dsp                   # 5 SEL_DSP
    .4byte  state_game_int                  # 6 GAME_INT
    .4byte  state_game_dsp                  # 7 GAME_DSP
    .4byte  post_match_main_states                          # 8 CONTINUE_INT
    .4byte  state_continue_dsp              # 9 CONTINUE_DSP
    .4byte  state_intrude_int               # 10 INTRUDE_INT
    .4byte  state_intrude_dsp               # 11 INTRUDE_DSP
    .4byte  state_ending_int                # 12 ENDING_INT
    .4byte  state_ending_dsp                # 13 ENDING_DSP
    .4byte  state_name_int                  # 14 NAME_INT
    .4byte  state_name_dsp                  # 15 NAME_DSP
    .4byte  state_ranking_int               # 16 RANKING_INT
    .4byte  state_ranking_int               # 17 RANKING_DSP
    .4byte  state_over_int                  # 18 OVER_INT
    .4byte  state_over_dsp                  # 19 OVER_DSP
    .4byte  state_test_int                  # 20 TEST_INT
    .4byte  state_test_dsp                  # 21 TEST_DSP
    .4byte  state_ranking_int               # 22 RESULT_INT
    .4byte  state_result_dsp                # 23 RESULT_DSP

entry   game_sub_mode_jumps
    # jumps of a fight's states
    .4byte  state_round_mask_int            # 0 ROUND_MASK_INT
    .4byte  state_round_mask_in             # 1 ROUND_MASK_IN
    .4byte  state_round_mask_dsp            # 2 ROUND_MASK_DSP
    .4byte  state_round_mask_out            # 3 ROUND_MASK_OUT
    .4byte  state_round_int                 # 4 ROUND_INT
    .4byte  state_round_dsp                 # 5 ROUND_DSP
    .4byte  state_set_int                   # 6 SET_INT
    .4byte  state_set_int_pose              # 7 SET_INT_POSE
    .4byte  state_set_dsp                   # 8 SET_DSP
    .4byte  state_ready_int                 # 9 READY_INT
    .4byte  state_ready_dsp                 # 10 READY_DSP
    .4byte  state_fight_int                 # 11 FIGHT_INT
    .4byte  state_fight_dsp                 # 12 FIGHT_DSP
    .4byte  state_judge                     # 13 JUDGE
    .4byte  state_judge_dsp                 # 14 JUDGE_DSP
    .4byte  fight_states_after_round                          # 15 REPLAY_INT
    .4byte  state_replay_dsp                # 16 REPLAY_DSP
    .4byte  state_vic_int                   # 17 VIC_INT
    .4byte  state_vic_dsp                   # 18 VIC_DSP
    .4byte  state_next_prog_sel             # 19 NEXT_PROG_SEL

entry   sel_sub_mode_jumps
    # jumps of the character selection's states
    .4byte  state_sel_start                 # 0 SEL_START
    .4byte  state_select                    # 1 SELECT
    .4byte  state_stage_sel_int             # 2 STAGE_SEL_INT
    .4byte  state_stage_sel_int             # 3 STAGE_SEL_DSP
    .4byte  state_decide_int                # 4 DECIDE_INT
    .4byte  state_decide_dsp                # 5 DECIDE_DSP

entry   adv_sub_mode_jumps
    # jumps of the attract mode's states
    .4byte  state_dont_recycle_int          # 0 DONT_RECYCLE_INT
    .4byte  state_dont_recycle_dsp          # 1 DONT_RECYCLE_DSP
    .4byte  state_adv_sega_int              # 2 ADV_SEGA_INT
    .4byte  state_adv_sega_dsp              # 3 ADV_SEGA_DSP
    .4byte  state_fv2_title_int             # 4 FV2_TITLE_INT
    .4byte  state_fv2_title_dsp             # 5 FV2_TITLE_DSP
    .4byte  state_adv_rating_int            # 6 ADV_RATING_INT
    .4byte  state_adv_rating_dsp            # 7 ADV_RATING_DSP
    .4byte  state_adv_replay_wait           # 8 ADV_REPLAY_WAIT
    .4byte  state_adv_replay_int            # 9 ADV_REPLAY_INT
    .4byte  state_adv_replay_dsp            # 10 ADV_REPLAY_DSP
    .4byte  state_adv_demo_dsp              # 11 ADV_DEMO_DSP

entry   ending_steps
    # its other states, C functions: the ending and the name entry
    .4byte  ending_load_match
    .4byte  ending_wait
    .4byte  ending_start_replay
    .4byte  ending_show_replay
    .4byte  ending_next_match
    .4byte  ending_last_page
    .4byte  ending_finish
    .4byte  name_cube_init
    .4byte  name_cube_input
    .4byte  name_cube_show

entry   sko_steps
    # its last states: the picture after a super knock-out
    .4byte  sko_replay_wait
    .4byte  sko_set_image_stage
    .4byte  sko_waza_wait
    .4byte  sko_trans_wait
    .4byte  sko_image_disp
    .4byte  sko_reset_stage
    .4byte  sko_trans_wait2
    .4byte  sko_image_stage_end

entry   main_mode_names
    # names of the states
    .4byte  warning_int_text_2              # "WARNING_INT"
    .4byte  warning_dsp_text_2              # "WARNING_DSP"
    .4byte  adv_int_text_2                  # "ADV_INT"
    .4byte  adv_dsp_text_2                  # "ADV_DSP"
    .4byte  sel_int_text_2                  # "SEL_INT"
    .4byte  sel_dsp_text_2                  # "SEL_DSP"
    .4byte  game_int_text_2                 # "GAME_INT"
    .4byte  game_dsp_text_2                 # "GAME_DSP"
    .4byte  continue_int_text_2             # "CONTINUE_INT"
    .4byte  continue_dsp_text_2             # "CONTINUE_DSP"
    .4byte  intrude_int_text_2              # "INTRUDE_INT"
    .4byte  intrude_dsp_text_2              # "INTRUDE_DSP"
    .4byte  ending_int_text_2               # "ENDING_INT"
    .4byte  ending_dsp_text_2               # "ENDING_DSP"
    .4byte  name_int_text_2                 # "NAME_INT"
    .4byte  name_dsp_text_2                 # "NAME_DSP"
    .4byte  ranking_int_text_2              # "RANKING_INT"
    .4byte  ranking_dsp_text_2              # "RANKING_DSP"
    .4byte  over_int_text_2                 # "OVER_INT"
    .4byte  over_dsp_text_2                 # "OVER_DSP"
    .4byte  test_int_text_2                 # "TEST_INT"
    .4byte  test_dsp_text_2                 # "TEST_DSP"
    .4byte  result_int_text_2               # "RESULT_INT"
    .4byte  result_dsp_text_2               # "RESULT_DSP"

entry   game_sub_mode_names
    .4byte  round_mask_int_text_2           # "ROUND_MASK_INT"
    .4byte  round_mask_in_text_2            # "ROUND_MASK_IN"
    .4byte  round_mask_dsp_text_2           # "ROUND_MASK_DSP"
    .4byte  round_mask_out_text_2           # "ROUND_MASK_OUT"
    .4byte  round_int_text_2                # "ROUND_INT"
    .4byte  round_dsp_text_2                # "ROUND_DSP"
    .4byte  set_int_text_2                  # "SET_INT"
    .4byte  set_int_pose_text_2             # "SET_INT_POSE"
    .4byte  set_dsp_text_2                  # "SET_DSP"
    .4byte  ready_int_text_2                # "READY_INT"
    .4byte  ready_dsp_text_2                # "READY_DSP"
    .4byte  fight_int_text_2                # "FIGHT_INT"
    .4byte  fight_dsp_text_2                # "FIGHT_DSP"
    .4byte  judge_text_2                    # "JUDGE"
    .4byte  judge_dsp_text_2                # "JUDGE_DSP"
    .4byte  replay_int_text_2               # "REPLAY_INT"
    .4byte  replay_dsp_text_2               # "REPLAY_DSP"
    .4byte  vic_int_text_2                  # "VIC_INT"
    .4byte  vic_dsp_text_2                  # "VIC_DSP"
    .4byte  next_prog_sel_text_2            # "NEXT_PROG_SEL"

entry   sel_sub_mode_names
    .4byte  sel_start_text_2                # "SEL_START"
    .4byte  select_text_3                   # "SELECT"
    .4byte  stage_sel_int_text_2            # "STAGE_SEL_INT"
    .4byte  stage_sel_dsp_text_2            # "STAGE_SEL_DSP"
    .4byte  decide_int_text_2               # "DECIDE_INT"
    .4byte  decide_dsp_text_2               # "DECIDE_DSP"

entry   adv_sub_mode_names
    .4byte  dont_recycle_int_text_2         # "DONT_RECYCLE_INT"
    .4byte  dont_recycle_dsp_text_2         # "DONT_RECYCLE_DSP"
    .4byte  adv_sega_int_text_2             # "ADV_SEGA_INT"
    .4byte  adv_sega_dsp_text_2             # "ADV_SEGA_DSP"
    .4byte  fv2_title_int_text_2            # "FV2_TITLE_INT"
    .4byte  fv2_title_dsp_text_2            # "FV2_TITLE_DSP"
    .4byte  adv_rating_int_text             # "ADV_RATING_INT"
    .4byte  adv_rating_dsp_text             # "ADV_RATING_DSP"
    .4byte  adv_replay_wait_text_2          # "ADV_REPLAY_WAIT"
    .4byte  adv_replay_int_text_2           # "ADV_REPLAY_INT"
    .4byte  adv_replay_dsp_text_2           # "ADV_REPLAY_DSP"
    .4byte  adv_demo_dsp_text               # "ADV_DEMO_DSP"
    .4byte  ending_trans_init_text          # "ending_trans_init"
    .4byte  ending_trans_wait_text          # "ending_trans_wait"
    .4byte  ending_replay_init_text         # "ending_replay_init"
    .4byte  ending_replay_ctrl_text         # "ending_replay_ctrl"
    .4byte  ending_replay_next_text         # "ending_replay_next"
    .4byte  ending_final_mask1_text         # "ending_final_mask1"
    .4byte  ending_final_mask2_text         # "ending_final_mask2"
    .4byte  name_entry_init_text_3          # "NAME_ENTRY_INIT"
    .4byte  name_entry_ctrl_text_2          # "NAME_ENTRY_CTRL"
    .4byte  name_entry_disp_text_2          # "NAME_ENTRY_DISP"
    .4byte  sko_replay_wait_text            # "SKO_REPLAY_WAIT"
    .4byte  sko_set_image_stage_text        # "SKO_SET_IMAGE_STAGE"
    .4byte  sko_waza_wait_text              # "SKO_WAZA_WAIT"
    .4byte  sko_trans_wait_text             # "SKO_TRANS_WAIT"
    .4byte  sko_image_disp_text             # "SKO_IMAGE_DISP"
    .4byte  sko_reset_stage_text            # "SKO_RESET_STAGE"
    .4byte  sko_trans_wait2_text            # "SKO_TRANS_WAIT2"
    .4byte  sko_image_stage_end_text        # "SKO_IMAGE_STAGE_END"

entry   test_sub_mode_jumps
    # jumps of the test mode's screens
    .4byte  test_mode_states                          # 0
    .4byte  test_state_1                    # 1
    .4byte  test_state_2                    # 2
    .4byte  test_state_3                    # 3
    .4byte  test_mode_video_states                          # 4
    .4byte  test_state_5                    # 5
    .4byte  test_mode_screens                          # 6
    .4byte  test_mode_screens                          # 7
    .4byte  test_state_8                    # 8
    .4byte  test_state_9                    # 9
    .4byte  test_state_10                   # 10
    .4byte  test_state_11                   # 11
    .4byte  test_state_12                   # 12
    .4byte  test_state_13                   # 13
    .4byte  test_state_14                   # 14
    .4byte  test_state_15                   # 15
    .4byte  test_state_16                   # 16
    .4byte  test_state_17                   # 17
    .4byte  test_state_18                   # 18
    .4byte  test_state_19                   # 19
    .4byte  test_state_20                   # 20
    .4byte  test_state_21                   # 21
    .4byte  test_state_22                   # 22
    .4byte  test_state_23                   # 23
    .4byte  test_state_24                   # 24
    .4byte  test_state_25                   # 25
    .4byte  test_state_26                   # 26
    .4byte  test_state_27                   # 27
    .4byte  test_state_28                   # 28
    .4byte  test_state_29                   # 29
    .4byte  test_state_30                   # 30
    .4byte  test_state_31                   # 31
    .4byte  test_state_32                   # 32
    .4byte  test_state_33                   # 33
    .4byte  test_state_34                   # 34
    .4byte  test_state_35                   # 35
    .4byte  test_state_36                   # 36
    .4byte  test_state_37                   # 37
    .4byte  test_state_38                   # 38
    .4byte  test_state_39                   # 39
    .4byte  test_state_40                   # 40
    .4byte  test_state_41                   # 41
    .4byte  test_state_42                   # 42
    .4byte  test_state_43                   # 43
    .4byte  test_state_44                   # 44
    .4byte  test_state_45                   # 45
    .4byte  test_state_46                   # 46
    .4byte  test_state_46                   # 47
    .4byte  test_state_48                   # 48
    .4byte  test_state_49                   # 49
    .4byte  test_state_50                   # 50
    .4byte  test_state_51                   # 51

# ---- constants and tables --------------------------------------------------------------

    .data

entry   reflection_tex_coords_512
    .float  512.0

# KUMA: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   kuma_places
    .float  0.125, 0.0, 0.085, 0.14; .2byte  48, 0
    .float  0.125, 0.0, -0.085, 0.14; .2byte  48, 0
    .float  0.0, 0.0, 0.09, 0.115; .2byte  144, 0
    .float  0.0, 0.0, 0.0, 0.11; .2byte  240, 0
    .float  0.14, 0.0, 0.0, 0.075; .2byte  240, 0
    .float  0.03, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.18, 0.0, 0.0, 0.06; .2byte  288, 0
    .float  0.06, 0.0, 0.0, 0.07; .2byte  336, 0
    .float  0.0, 0.0, 0.0, 0.11; .2byte  432, 0
    .float  0.14, 0.0, 0.0, 0.075; .2byte  432, 0
    .float  0.03, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.18, 0.0, 0.0, 0.06; .2byte  480, 0
    .float  0.06, 0.0, 0.0, 0.07; .2byte  528, 0
    .float  0.01, 0.0, 0.0, 0.11; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.115; .2byte  672, 0
    .float  0.185, 0.0, 0.0, 0.1; .2byte  720, 0
    .float  0.37, 0.0, 0.0, 0.09; .2byte  720, 0
    .float  0.155, 0.0, 0.0, 0.085; .2byte  768, 0
    .float  0.32, 0.0, 0.0, 0.08; .2byte  768, 0
    .float  0.0, -0.06, 0.0, 0.085; .2byte  816, 0
    .float  0.0, 0.0, 0.04, 0.06; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.115; .2byte  912, 0
    .float  0.185, 0.0, 0.0, 0.1; .2byte  960, 0
    .float  0.37, 0.0, 0.0, 0.09; .2byte  960, 0
    .float  0.155, 0.0, 0.0, 0.085; .2byte  1008, 0
    .float  0.32, 0.0, 0.0, 0.08; .2byte  1008, 0
    .float  0.0, -0.06, 0.0, 0.085; .2byte  1056, 0
    .float  0.0, 0.0, 0.04, 0.06; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.001; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.001; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.001; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.001; .2byte  1248, 0
    .4byte  0, 1496

entry   pmg_push_size
    .4byte  452

# The state of the polygon library: how many words it has (113); behind it 0x2C270 and the same size
# in bytes.
# Used by pmg_pop_state.
entry   pmg_state_size
    .4byte  113, 0x2C270, 452
