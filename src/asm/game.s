/* FUNC 0xABC4 0x2568 */
/* DATA 0x110B20 */
# States of the game
#
# The main state of the program. main_state_step runs once a frame and jumps to the part that
# belongs to the state: the warning, the attract mode, the choice of the fighter, the fight and so
# on. The parts follow in this file, as far as they belong to the same routine; those for after a
# match are in fight_states.s.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# One frame of the main state: counts its timer down (D_58FD54), takes over the state asked for
# (D_58FD9A) with its mask (D_58FD4C) and its name for the debug displays (D_2742F0), and runs its
# part of this routine, by D_24354. Nothing while the game is stopped, except in the test mode.
func    main_state_step
    enter
    getb    r10, D_58FD98
    cmpwi   r10, 21                         # TEST_DSP
    beq     .L_ABF0
    getw    r3, D_591D14
    btst    r3, 26                          # game stopped
    bne     .L_AC64
entry   lbl_ABF0
.L_ABF0:
    addw    D_58FD54, -1
    getb    r10, D_58FD9A
    putb    r10, D_58FD98
    lis     r2, 0x8000
    srw     r9, r2, r10
    putw    r9, D_58FD4C
    addr    r4, D_24494
    slwi    r3, r10, 2
    lwzx    r4, r4, r3
    putw    r4, D_2742F0
    addr    r4, D_274374
    putw    r4, D_2742F4
    jumptab r10, D_24354
entry   lbl_AC64
.L_AC64:
    return
    # WARNING_INT: setup, set timer, advance to next state
entry   lbl_AC74                            # state 0: WARNING_INT
    bl      clear_screen
    getw    r3, D_7512C
    lis     r0, 0x8040
    stw     r0, 0x50(r3)
    setb    D_58145A, 0
    setb    D_58149C, 0
    addr    r10, D_11F024
    lbz     r4, 0x4A(r10)
    cmpwi   r4, 255
    beq     .L_ACF4
    setw    D_58FD54, 3
    getw    r3, D_591D14
    btst    r3, 22
    bne     .L_ACF4
    addr    r10, D_120520
    lbz     r4, 0x37(r10)
    cmpwi   r4, 0
    bne     .L_ACF4
    setw    D_58FD54, 320
    b       .L_AD00
.L_ACF4:
    setw    D_58FD54, 3
.L_AD00:
    addb    D_58FD9A, 1
    # WARNING_DSP: wait for timer, then advance
entry   lbl_AD14                            # state 1: WARNING_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_AC64
    bl      send_listed_models
    addb    D_58FD9A, 1
    b       lbl_AC64
    # ADV_INT: clear globals, reset players and entry objects, sounds
entry   lbl_AD40                            # state 2: ADV_INT
    addr    r4, D_11F024
    li      r3, 0
    putb    r3, D_581452
    putb    r3, D_114F50
    putb    r3, D_114F30
    putb    r3, D_5818A2
    putb    r3, D_58FDA3
    stb     r3, 0x4A(r4)
    putb    r3, D_581461
    putb    r3, D_58145F
    putb    r3, D_58FDB8
    putb    r3, D_58FDB9
    putb    r3, D_58FDBA
    putb    r3, D_58FDBB
    putb    r3, D_580CAB
    putw    r3, D_581440
    putw    r3, D_581444
    putw    r3, D_581448
    puth    r3, D_5818F6
    getb    r4, D_58145E
    cmpwi   r4, 0
    beq     .L_ADF4
    li      r3, 0
    putb    r3, D_58145E
    li      r3, 0
    bl      random_fighters_reset
.L_ADF4:
    addr    r3, D_11F024
    lbz     r4, 0x3C(r3)
    cmpwi   r4, 0
    bne     .L_AE24
    lwz     r4, 0x264(r3)
    li32    r5, 104400000
    cmplw   r4, r5
    blt     .L_AE24
    li      r4, 1
    stb     r4, 0x3C(r3)
.L_AE24:
    addr    r3, D_11F024
    lbz     r4, 0x3D(r3)
    cmpwi   r4, 0
    bne     .L_AE54
    lwz     r4, 0x264(r3)
    li32    r5, 52200000
    cmplw   r4, r5
    blt     .L_AE54
    li      r4, 1
    stb     r4, 0x3D(r3)
.L_AE54:
    li      r3, 20
    li      r4, 1
    bl      pads_set_repeat
    getw    r3, D_5813F0
    rlwinm  r3, r3, 0, ~0x20
    putw    r3, D_5813F0
    getw    r3, D_75130
    lwz     r4, 0(r3)
    rlwinm  r4, r4, 0, ~0x2
    stw     r4, 0(r3)
    li      r3, 1
    putb    r3, D_58145C
    li      r3, 1
    putb    r3, D_58FDA8
    obj_off D_75118
    obj_off D_75124
    obj_off D_7511C
    obj_off D_75120
    getw    r3, D_7512C
    lis     r0, 0x8040
    stw     r0, 0x50(r3)
    getw    r3, D_7515C
    li      r4, 0x2000
    li      r0, 1
    stw     r0, 0(r3)
    sth     r4, 0x29A(r3)
    getw    r8, D_75108
    getw    r7, D_7510C
    getw    r5, D_7511C
    getw    r6, D_75120
    li      r3, 0
    stw     r3, 0(r8)
    stw     r3, 0(r7)
    li      r3, 0
    li      r4, 3
    stb     r3, 0x56(r8)
    stb     r4, 0x56(r7)
    stb     r3, 0xB8(r5)
    stb     r4, 0xB8(r6)
    li      r3, 0
    li      r4, 5
    sth     r3, 0x58(r8)
    sth     r4, 0x58(r7)
    li      r3, 0
    putw    r3, D_58140C
    putw    r3, D_581410
    putw    r3, D_581414
    putb    r3, D_58145A
    putb    r3, D_5814A9
    putb    r3, D_581592
    putb    r3, D_58145B
    putb    r3, D_5814AA
    putb    r3, D_581593
    putw    r3, D_581438
    putw    r3, D_581434
    bl      entry_reset
    li      r3, 2
    putb    r3, D_5816D7
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play
    li      r3, 0
    bl      sound_play
    setb    D_58FD9B, 0
    addb    D_58FD9A, 1
    # ADV_DSP: attract button handling, then sub-state dispatch
entry   lbl_B00C                            # state 3: ADV_DSP
    getw    r7, D_580EA0
    getw    r6, D_580EA4
    btst    r7, 3
    beq     .L_B074
    cmpwi   r6, 0
    beq     .L_B074
    addr    r5, D_110B24
    getb    r4, D_110B21
    lwzx    r3, r4, r5
    cmplw   r3, r6
    bne     .L_B068
    addi    r4, r4, 4
    putb    r4, D_110B21
    cmpwi   r4, 64
    blt     .L_B074
    setb    D_110B20, 1
.L_B068:
    setb    D_110B21, 0
.L_B074:
    getw    r7, D_580EA0
    getw    r6, D_580EA4
    btst    r7, 18
    beq     .L_B0E4
    cmpwi   r6, 0
    beq     .L_B0E4
    addr    r5, D_110B6C
    getb    r4, D_110B69
    lwzx    r3, r4, r5
    cmplw   r3, r6
    bne     .L_B0D8
    addi    r4, r4, 4
    putb    r4, D_110B69
    cmpwi   r4, 64
    blt     .L_B0E4
    addr    r4, D_11F024
    li      r3, 1
    stb     r3, 0x3C(r4)
    stb     r3, 0x3D(r4)
.L_B0D8:
    setb    D_110B69, 0
.L_B0E4:
    getb    r6, D_58FD9B
    putb    r6, D_58FD99
    putb    r6, D_58149C
    lis     r2, 0x8000
    srw     r5, r2, r6
    putw    r5, D_58FD50
    addr    r4, D_2455C
    slwi    r3, r6, 2
    lwzx    r4, r4, r3
    putw    r4, D_2742F4
    jumptab r6, D_2441C
    # Every attract state ends here: after a start it goes on with SEL_INT
.L_B13C:
    getw    r10, D_5813F0
    andis.  r0, r10, 0x3000
    beq-    .L_AC64
    getw    r3, D_5813F0
    oris    r3, r3, 0x400
    putw    r3, D_5813F0
    getw    r3, D_7514C
    li      r0, 1
    stw     r0, 0(r3)
    bl      effects_restart
    getw    r14, D_7511C
    getw    r15, D_75120
    li      r3, 0
    stb     r3, 0xB8(r14)
    stb     r3, 0xB8(r15)
    setb    D_58FD9A, 4
    b       lbl_ABF0
    # DONT_RECYCLE_INT: skip to next attract sub-state
entry   lbl_B1A0                            # attract state 0: DONT_RECYCLE_INT
    addb    D_58FD9B, 1
    b       .L_B13C
    # DONT_RECYCLE_DSP: skip to next attract sub-state
entry   lbl_B1B8                            # attract state 1: DONT_RECYCLE_DSP
    setb    D_58FD9B, 2
    b       .L_B13C
    # ADV_SEGA_INT: reset display and camera values, timer 192, sounds
entry   lbl_B1C8                            # attract state 2: ADV_SEGA_INT
    lfs     f1, FLT_0(0)
    putf    f1, D_581138
    putf    f1, D_58113C
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_1(0)
    flag_on D_5810C0, 24
    putf    f1, D_581134
    putf    f2, D_581158
    obj_off D_75124
    obj_off D_75118
    obj_off D_75110
    obj_off D_75114
    obj_off D_7511C
    obj_off D_75120
    bl      foe_info_reset
    li32    r3, 0x9A00
    getf    f1, D_110BB0                    # 30.0
    puth    r3, D_5817EC
    putf    f1, D_5817F0
    li      r3, 0
    putb    r3, D_580E08
    putb    r3, D_58FDBB
    setw    D_58FD54, 192
    addb    D_58FD9B, 1
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play
    li32    r3, sd_SEGAlogo_22
    bl      sound_play
    b       .L_B13C
    # ADV_SEGA_DSP: wait for timer, then advance
entry   lbl_B2F4                            # attract state 3: ADV_SEGA_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_B13C
    setb    D_58FD9B, 4
    b       .L_B13C
    # FV2_TITLE_INT: load stage and characters, timer 192
entry   lbl_B314                            # attract state 4: FV2_TITLE_INT
    obj_off D_75124
    obj_off D_7511C
    obj_off D_75120
    li32    r3, sd_Tittle
    bl      sound_play
    li      r3, 0
    putb    r3, D_580CAB
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    getb    r3, D_292915
    cmpwi   r3, 0
    beq     .L_B3B0
    setb    D_292915, 0
    bl      adv_choose_match
    bl      load_stage_record
    li      r3, 0
    bl      player_load_textures
    li      r3, 1
    bl      player_load_textures
    b       .L_B3F0
.L_B3B0:
    setb    D_292915, 1
    setb    D_58FD9F, 21
    bl      load_stage_record
    getw    r4, D_7511C
    li      r3, 3
    stb     r3, 0xB8(r4)
    li      r3, 0
    stb     r3, 0xB9(r4)
    li      r3, 0
    bl      player_load_textures
    b       .L_B3F0
.L_B3F0:
    setw    D_58FD54, 192
    addb    D_58FD9B, 1
    # FV2_TITLE_DSP: wait, then pick next attract step
entry   lbl_B410                            # attract state 5: FV2_TITLE_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 138
    bne     .L_B42C
    li32    r3, sd_02
    bl      sound_play
.L_B42C:
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_B13C
    addr    r3, D_120520
    lbz     r4, 0x37(r3)
    cmpwi   r4, 1
    beq     .L_B4CC
    getb    r3, D_292915
    cmpwi   r3, 1
    bne     .L_B4B8
    getw    r14, D_7511C
    bl      player_reset_armor
    getw    r14, D_75120
    bl      player_reset_armor
    setb    D_58FD9B, 11
    setb    D_580E08, 0
    setb    D_58FDA8, 0
    setb    D_580CAB, 1
    li32    r3, sd_Beginning
    bl      sound_play
    b       .L_B13C
.L_B4B8:
    bl      load_texture_set_46
    setb    D_58FD9B, 8
    b       .L_B13C
.L_B4CC:
    setb    D_58FD9B, 6
    b       .L_B13C
    # ADV_RATING_INT: clear counters, timer 192
entry   lbl_B4DC                            # attract state 6: ADV_RATING_INT
    li      r3, 0
    stw     r3, 0x5DC0(r14)
    stw     r3, 0x5DC0(r15)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    setw    D_58FD54, 192
    addb    D_58FD9B, 1
    # ADV_RATING_DSP: wait, then advance attract step
entry   lbl_B510                            # attract state 7: ADV_RATING_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_B13C
    getb    r3, D_292915
    cmpwi   r3, 1
    bne     .L_B580
    getw    r14, D_7511C
    bl      player_reset_armor
    getw    r14, D_75120
    bl      player_reset_armor
    li32    r3, sd_Beginning
    bl      sound_play
    setb    D_58FD9B, 11
    setb    D_580E08, 0
    setb    D_580CAB, 1
    bl      clear_layers_0_1
    b       .L_B13C
.L_B580:
    bl      load_texture_set_46
    setb    D_58FD9B, 8
    b       .L_B13C
    # ADV_REPLAY_WAIT: wait for replay data, set up actions
entry   lbl_B594                            # attract state 8: ADV_REPLAY_WAIT
    getw    r3, D_2750B8
    cmpwi   r3, 0
    bne     .L_B5C0
    addb    D_58FD9B, 1
    bl      load_adv_page_tiles
    bl      request_tile_colors
.L_B5C0:
    b       .L_B13C
    # ADV_REPLAY_INT: spawn both fighters, start fight objects
entry   lbl_B5C4                            # attract state 9: ADV_REPLAY_INT
    li32    r3, sd_TheNextPhase
    bl      sound_play
    bl      stage_restart
    bl      stage_start_round
    getw    r14, D_7511C
    getw    r15, D_75120
    bl      player_reset_armor
    mr      r14, r15
    bl      player_reset_armor
    getw    r14, D_7511C
    li      r3, 0
    getf    f1, D_110BB4                    # -1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, D_75120
    li      r3, 1
    getf    f1, D_110BB8                    # 1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    obj_start D_75124, coli
    obj_start D_75118, control
    obj_start D_75110, cpu0
    obj_start D_75114, cpu1
    obj_start D_75130, osage
    setb    D_58149F, 0
    seth    D_5816D4, 0
    getw    r3, D_581420
    putw    r3, D_58FD54
    getw    r3, D_7514C
    li      r0, 1
    stw     r0, 0(r3)
    bl      effects_restart
    getb    r3, D_58FDB3
    getw    r4, D_7515C
    andi.   r3, r3, 0x1
    cmpwi   r3, 0
    beq     .L_B744
    li      r0, 12
    stb     r0, 0xE2(r4)
    b       .L_B74C
.L_B744:
    li      r0, 5
    stb     r0, 0xE2(r4)
.L_B74C:
    addb    D_58FD9B, 1
    b       .L_B13C
    # ADV_REPLAY_DSP: countdown, then restart attract loop
entry   lbl_B764                            # attract state 10: ADV_REPLAY_DSP
    getw    r14, D_7511C
    getw    r15, D_75120
    li      r3, 0x2000
    sth     r3, 0x66(r14)
    sth     r3, 0x66(r15)
    li      r3, 0
    stw     r3, 0xF38(r14)
    stw     r3, 0xF3C(r14)
    stw     r3, 0xF38(r15)
    stw     r3, 0xF3C(r15)
    getw    r3, D_58FD54
    cmpwi   r3, 127
    bne     .L_B7B0
    li32    r3, 0xA0037F
    bl      sound_play
.L_B7B0:
    cmpwi   r3, 0
    bgt-    .L_B13C
    setb    D_58FD9B, 0
    b       .L_B13C
    # ADV_DEMO_DSP: runs the demo, then back to ADV_SEGA_INT
entry   lbl_B7C8                            # attract state 11: ADV_DEMO_DSP
    setb    D_58FDBB, 1
    bl      demo_step
    getb    r3, D_580E08
    cmpwi   r3, 4
    bne     .L_B7F4
    setb    D_58FD9B, 2
.L_B7F4:
    b       .L_B13C
    # SEL_INT: reset stage, players, camera, objects and sounds
entry   lbl_B7F8                            # state 4: SEL_INT
    li      r3, 0
    putb    r3, D_58FDBB
    putb    r3, D_580E08
    bl      texture_queues_init
    getw    r5, D_75124
    li      r3, 0
    stw     r3, 0xC0(r5)
    putb    r3, D_5817FB
    getw    r5, D_7515C
    lfs     f1, FLT_0(0)
    stfs    f1, 0xA0(r5)
    stfs    f1, 0xA4(r5)
    getw    r3, D_75130
    lwz     r4, 0(r3)
    rlwinm  r4, r4, 0, ~0x2
    stw     r4, 0(r3)
    li      r3, 0
    lfs     f1, FLT_0(0)
    stb     r3, 0x5DC8(r14)
    stb     r3, 0x5DC8(r15)
    putb    r3, D_58149C
    putb    r3, D_580CAB
    getw    r4, D_7511C
    getw    r5, D_75120
    stfs    f1, 0x10(r4)
    stfs    f1, 0x18(r4)
    stfs    f1, 0x94(r4)
    stfs    f1, 0x9C(r4)
    stfs    f1, 0x10(r5)
    stfs    f1, 0x18(r5)
    stfs    f1, 0x94(r5)
    stfs    f1, 0x9C(r5)
    getw    r3, D_7512C
    lis     r0, 0xC000
    stw     r0, 0x50(r3)
    li      r3, 0
    putb    r3, D_58FDA8
    obj_off D_75118
    obj_off D_75124
    obj_off D_75110
    obj_off D_75114
    obj_off D_7511C
    obj_off D_75120
    obj_off D_75128
    obj_off D_75158
    getw    r3, D_5813F0
    rlwinm  r3, r3, 0, ~0x8000000
    rlwinm  r3, r3, 0, ~0x20
    putw    r3, D_5813F0
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    li32    r3, sd_Choose
    bl      sound_play_game
    li32    r3, sd_Select
    bl      sound_play_game
    bl      foe_info_reset
    getw    r3, D_7515C
    li      r4, 0
    lwz     r5, 0(r3)
    li      r5, 1
    stw     r5, 0(r3)
    getw    r10, D_58FD90
    lbz     r4, 0x69(r10)
    lbz     r5, 0x6A(r10)
    lbz     r6, 0x6B(r10)
    lfs     f1, 0x50(r10)
    lfs     f2, 0x54(r10)
    lfs     f3, 0x58(r10)
    putw    r4, D_581140
    putw    r5, D_581144
    putw    r6, D_581148
    putf    f1, D_58114C
    putf    f2, D_581150
    putf    f3, D_581154
    li      r3, 0
    getw    r14, D_7511C
    stw     r3, 0x5DF0(r14)
    getw    r14, D_75120
    stw     r3, 0x5DF0(r14)
    li      r3, 8
    li      r4, 0
    li      r5, 0
    li      r6, -1
    bl      texture_load
    li      r3, 46
    li      r4, 0
    li      r5, 0
    li      r6, -1
    bl      texture_load
    setw    D_58FD54, 64
    setb    D_58FD9B, 0
    addb    D_58FD9A, 1
    # SEL_DSP: selection sub-state dispatch
entry   lbl_BA74                            # state 5: SEL_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 62
    bgt     .L_BA88
    bl      entry_start_tasks
.L_BA88:
    getb    r6, D_58FD9B
    putb    r6, D_58FD99
    lis     r2, 0x8000
    srw     r5, r2, r6
    putw    r5, D_58FD50
    addr    r4, D_24544
    slwi    r3, r6, 2
    lwzx    r4, r4, r3
    putw    r4, D_2742F4
    jumptab r6, D_24404
    # Every selection state ends here
.L_BAD8:
    b       lbl_AC64
    # SEL_START: wait until the timer has run out
entry   lbl_BADC                            # selection state 0: SEL_START
    getw    r3, D_58FD54
    cmpwi   r3, 50
    bne     .L_BAF0
    b       .L_BAD8
.L_BAF0:
    cmpwi   r3, 0
    bgt-    .L_BAD8
    addb    D_58FD9B, 1
    b       .L_BAD8
    # SELECT: wait for both players to confirm
entry   lbl_BB10                            # selection state 1: SELECT
    getw    r9, D_75108
    getw    r8, D_7510C
    lwz     r7, 0(r9)
    lwz     r6, 0(r8)
    btst    r7, 1
    bne     .L_BB58
    btst    r7, 3
    beq     .L_BB58
    ori     r7, r7, 0x2
    rlwinm  r7, r7, 0, ~0x4
    stw     r7, 0(r9)
    btst    r6, 2
    bne     .L_BB58
    setw    D_581408, 63
.L_BB58:
    btst    r6, 1
    bne     .L_BB88
    btst    r6, 3
    beq     .L_BB88
    ori     r6, r6, 0x2
    rlwinm  r6, r6, 0, ~0x4
    stw     r6, 0(r8)
    btst    r7, 2
    bne     .L_BB88
    setw    D_581408, 63
.L_BB88:
    getw    r3, D_581408
    addi    r3, r3, -1
    cmpwi   r3, 0
    putw    r3, D_581408
    bgt-    .L_AC64
    setb    D_58FD9B, 4
    b       .L_BAD8
    # STAGE_SEL_INT and STAGE_SEL_DSP: do nothing
entry   lbl_BBB4                            # selection state 2: STAGE_SEL_INT, selection state 3: STAGE_SEL_DSP
    b       .L_BAD8
    # DECIDE_INT: stop the entry objects, silence, prepare the match (entry_end)
entry   lbl_BBB8                            # selection state 4: DECIDE_INT
    obj_off D_75108
    obj_off D_7510C
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    getw    r3, D_5813F0
    btst    r3, 26
    beq     .L_BC08
    rlwinm  r3, r3, 0, ~0x4000000
    putw    r3, D_5813F0
.L_BC08:
    setb    D_58FD9B, 5
    bl      entry_end
    b       .L_BAD8
    # DECIDE_DSP: go to game state when ready
entry   lbl_BC1C                            # selection state 5: DECIDE_DSP
    getb    r3, D_581892
    cmpwi   r3, 0
    bne-    .L_BAD8
    setb    D_58FD9A, 6
    b       .L_BAD8
    # GAME_INT: note who plays (D_58145A), count the match in the book-keeping
entry   lbl_BC3C                            # state 6: GAME_INT
    li      r3, 0
    putb    r3, D_581697
    bl      note_who_plays
    bl      count_game
    setb    D_58FD9B, 0
    addb    D_58FD9A, 1
    # GAME_DSP: fight sub-state dispatch
entry   lbl_BC70                            # state 7: GAME_DSP
    li      r3, 0
    putb    r3, D_58FDAB
    getb    r10, D_58FD9B
    putb    r10, D_58FD99
    lis     r2, 0x8000
    srw     r9, r2, r10
    putw    r9, D_58FD50
    addr    r4, D_244F4
    slwi    r3, r10, 2
    lwzx    r4, r4, r3
    putw    r4, D_2742F4
    jumptab r10, D_243B4
entry   lbl_BCCC
.L_BCCC:
    getb    r3, D_58145C
    cmplwi  r3, 8
    beq-    .L_AC64
    getw    r3, D_5813F0
    andis.  r0, r3, 0x3000
    beq-    .L_AC64
    getb    r4, D_58145A
    cmplwi  cr1, r4, 3
    btst    r3, 30
    beq     .L_BD1C
    beq     cr1, .L_BD1C
    bl      add_match_time
    addb    D_58145C, 1
.L_BD1C:
    setb    D_58FD9A, 10
    b       lbl_ABF0
    # ROUND_MASK_INT: sounds, timer, pick stage and characters
entry   lbl_BD2C                            # fight state 0: ROUND_MASK_INT
    getw    r5, D_75124
    li      r3, 0
    stw     r3, 0xC0(r5)
    putb    r3, D_5817FB
    putb    r3, D_58FDA3
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    li      r3, 0
    putb    r3, D_58FDA8
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_BDC8
    obj_off D_7511C
    obj_off D_75120
    obj_off D_7515C
.L_BDC8:
    getw    r3, D_5813F0
    rlwinm  r3, r3, 0, ~0x40000000
    putw    r3, D_5813F0
    setw    D_58FD54, 1
    getb    r7, D_58145F
    getb    r6, D_58145A
    addr    r5, D_120520
    lhz     r3, 0x22(r5)
    cmplwi  r6, 3
    beq     .L_BE10
    lhz     r3, 0x20(r5)
.L_BE10:
    getw    r4, D_7511C
    getw    r5, D_75120
    cmpwi   r7, 0
    bne     .L_BE34
    sth     r3, 0x68(r4)
    sth     r3, 0x68(r5)
    b       .L_BE5C
.L_BE34:
    slwi    r0, r3, 2
    srwi    r2, r3, 2
    subf    r3, r2, r3
    cmpwi   r6, 1
    bne     .L_BE54
    sth     r3, 0x68(r5)
    sth     r0, 0x68(r4)
    b       .L_BE5C
.L_BE54:
    sth     r3, 0x68(r4)
    sth     r0, 0x68(r5)
.L_BE5C:
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_BE78
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
.L_BE78:
    li      r3, 0
    bl      sound_play_game
    bl      course_choose_match
    setw    D_58FD54, 64
    addb    D_58FD9B, 1
    bl      load_stage_record
    b       lbl_BCCC
    # ROUND_MASK_IN: draw the round mask model
entry   lbl_BEAC                            # fight state 1: ROUND_MASK_IN
    getb    r3, D_58145C
    cmpwi   r3, 1
    beq     .L_BEDC
    getb    r3, D_58FDA3
    cmpwi   r3, 0
    bne     .L_BEE4
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_BEE8
.L_BEDC:
    bl      clear_round_mask
    bl      draw_round_mask
.L_BEE4:
    bl      sko_draw_cover
.L_BEE8:
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # ROUND_MASK_DSP: start the camera object
entry   lbl_BF00                            # fight state 2: ROUND_MASK_DSP
    getw    r3, D_2750B8
    cmpwi   r3, 0
    bne-    .L_BCCC
    obj_start D_7515C, camera
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # ROUND_MASK_OUT: draw mask, reset camera state
entry   lbl_BF48                            # fight state 3: ROUND_MASK_OUT
    bl      sko_draw_cover
    bl      picture_fade_end
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # ROUND_INT: clear round counters, reset players, sounds
entry   lbl_BF68                            # fight state 4: ROUND_INT
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_BF84
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
.L_BF84:
    bl      stage_restart
    setb    D_581456, 1
    li      r3, 0
    putb    r3, D_581454
    putb    r3, D_581455
    putb    r3, D_581462
    putb    r3, D_581463
    putw    r3, D_581414
    bl      clear_round_results
    getw    r14, D_7511C
    getw    r15, D_75120
    li      r3, 0
    putw    r3, D_581444
    stb     r3, 0x607E(r14)
    stb     r3, 0x607E(r15)
    putb    r3, D_581450
    li      r3, 1
    putb    r3, D_581451
    bl      player_reset_armor
    mr      r14, r15
    bl      player_reset_armor
    getw    r14, D_7511C
    bl      count_stage
    bl      send_stage_dspcc
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # ROUND_DSP: advance to set-up step
entry   lbl_C030                            # fight state 5: ROUND_DSP
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # SET_INT: start collision and recording, stop control, place the players
entry   lbl_C048                            # fight state 6: SET_INT
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    li      r3, 0
    putb    r3, D_58FDA3
    putb    r3, D_581452
    putb    r3, D_114F50
    putb    r3, D_5818A2
    putb    r3, D_58FDA6
    putw    r3, D_27492C
    li      r3, 1
    putb    r3, D_58FDA8
    lfs     f1, FLT_1(0)
    putf    f1, D_5817F4
    obj_start D_75124, coli
    obj_start D_75158, record
    obj_off D_75118
    obj_start D_75130, osage
    getw    r3, D_7512C
    lis     r0, 0x1200
    stw     r0, 0x50(r3)
    push    r16
    li      r16, 0
    getb    r3, D_58FD9F
    cmpwi   r3, 9
    beq     .L_C180
    getb    r3, D_581456
    addi    r3, r3, -1
    slwi    r4, r3, 14
    getw    r5, D_58FD90
    lhz     r6, 0x64(r5)
    add     r16, r6, r4
    puth    r16, D_5818D2
.L_C180:
    bl      mtx_push
    bl      mtx_identity
    addi    r3, r16, 0
    bl      mtx_rot_y
    neg     r16, r16
    getf    f1, D_110BBC                    # -1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    bl      mtx_mul_point
    getw    r14, D_7511C
    li      r3, 0
    addi    r4, r16, 0x4000
    bl      player_place
    li      r3, 0
    stw     r3, 0x6064(r14)
    getf    f1, D_110BC0                    # 1.3
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    bl      mtx_mul_point
    getw    r14, D_75120
    li      r3, 1
    addi    r4, r16, -0x4000
    bl      player_place
    li      r3, 0
    stw     r3, 0x6064(r14)
    bl      mtx_pop
    pop     r16
    li      r3, 10
    putb    r3, D_58FDAF
    bl      stage_start_round
    getb    r3, D_581456
    getw    r4, D_7515C
    cmpwi   r3, 1
    bne     .L_C274
    li      r0, 2
    stb     r0, 0xE2(r4)
    li      r5, 0
    getb    r4, D_58145A
    getw    r3, D_580EA0
    srwi    r3, r3, 8
    cmpwi   r4, 1
    cmpwi   cr1, r4, 2
    beq     .L_C25C
    bne     cr1, .L_C268
    srwi    r3, r3, 8
.L_C25C:
    btst    r3, 5
    beq     .L_C268
    li      r5, 1
.L_C268:
    putb    r5, D_5814FB
    b       .L_C27C
.L_C274:
    li      r0, 5
    stb     r0, 0xE2(r4)
.L_C27C:
    li      r3, 0
    putb    r3, D_5814FC
    bl      play_stage_ambience
    li      r3, 0
    li      r4, 640
    getw    r10, D_5813F0
    btst    r10, 27
    bne     .L_C2AC
    li32    r3, sd_Round
.L_C2AC:
    getb    r5, D_58145F
    cmpwi   r5, 0
    bne     .L_C2C0
    bl      sound_play_game
.L_C2C0:
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_C2EC
    getb    r3, D_58145C
    cmpwi   r3, 1
    bne     .L_C314
    getw    r3, D_581424
    b       .L_C30C
.L_C2EC:
    getw    r3, D_58141C
    getb    r4, D_58145A
    cmpwi   r4, 3
    beq     .L_C30C
    getw    r3, D_581418
.L_C30C:
    putw    r3, D_581404
.L_C314:
    li      r4, 64
    putw    r4, D_58FD54
    li      r4, 0
    puth    r4, D_581500
    rlwinm  r10, r10, 0, 0x7FFFFFFF
    rlwinm  r10, r10, 0, ~0x10
    putw    r10, D_5813F0
    bl      effects_restart
    bl      slide_lines_reset
    li      r4, 1
    putb    r4, D_5814FA
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # SET_INT_POSE: start the opening poses in the first round
entry   lbl_C368                            # fight state 7: SET_INT_POSE
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_C398
    getb    r3, D_58145C
    cmpwi   r3, 1
    beq     .L_C398
    li      r3, 9
    putb    r3, D_58FD9B
    b       lbl_BCCC
.L_C398:
    li      r3, 10
    putb    r3, D_58FDAF
    getb    r3, D_581456
    cmpwi   r3, 1
    bne     .L_C3C4
    bl      start_opening_poses
    li      r4, 0
    putb    r4, D_5814FA
.L_C3C4:
    addh    D_581500, 1
    addb    D_58FD9B, 1
    # SET_DSP: wait for the timer; the round is called after 32 frames
entry   lbl_C3EC                            # fight state 8: SET_DSP
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_C464
    getb    r3, D_5814FA
    cmpwi   r3, 0
    bne     .L_C410
    bl      skip_opening_poses
.L_C410:
    geth    r3, D_581500
    addi    r3, r3, 1
    puth    r3, D_581500
    getw    r4, D_5813F0
    btst    r4, 27
    bne     .L_C464
    li      r5, 32
    cmpw    r3, r5
    bne     .L_C464
    getb    r4, D_581456
    addi    r4, r4, -1
    slwi    r2, r4, 2
    addis   r2, r2, D_EDFD4@ha
    addi    r2, r2, D_EDFD4@l
    lwz     r3, 0(r2)
    bl      sound_play_game
    b       .L_C464
.L_C464:
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_BCCC
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # READY_INT: start control object, play ready sound
entry   lbl_C48C                            # fight state 9: READY_INT
    obj_start D_75118, control
    setw    D_58FD54, 96
    li32    r3, sd_actionbigine
    bl      sound_play_game
    getw    r3, D_7515C
    li      r0, 5
    stb     r0, 0xE2(r3)
    addb    D_58FD9B, 1
    # READY_DSP: wait for timer, then advance
entry   lbl_C4E8                            # fight state 10: READY_DSP
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_BCCC
    addb    D_58FD9B, 1
    b       lbl_BCCC
    # FIGHT_INT: start computer players, play fight sound
entry   lbl_C510                            # fight state 11: FIGHT_INT
    obj_start D_75110, cpu0
    obj_start D_75114, cpu1
    getb    r3, D_5818F1
    cmpwi   r3, 0
    bne     .L_C590
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_C580
    getb    r3, D_58145C
    cmpwi   r3, 1
    bne     .L_C594
.L_C580:
    getb    r3, D_581456
    cmpwi   r3, 1
    bne     .L_C594
.L_C590:
    bl      play_stage_music
.L_C594:
    li      r3, 0
    putb    r3, D_5818F1
    li32    r3, sd_Go
    bl      sound_play_game
    bl      clear_input_history
    addb    D_58FD9B, 1
    # FIGHT_DSP: count down the round's time until it is over or a fighter has lost
entry   lbl_C5C4                            # fight state 12: FIGHT_DSP
    getb    r3, D_58145A
    cmplwi  r3, 3
    beq     .L_C5FC
    getw    r4, D_75128
    lbz     r3, 0x6D(r4)
    cmpwi   r3, 1
    bgt     .L_C5FC
    addw    D_581414, 1
.L_C5FC:
    bl      record_input_history
    getw    r3, D_7511C
    lwz     r3, 0(r3)
    btst    r3, 26
    bne     .L_C67C
    getw    r4, D_75120
    lwz     r4, 0(r4)
    btst    r4, 26
    bne     .L_C67C
    getw    r3, D_11F04C
    btst    r3, 0
    bne-    .L_BCCC
    getw    r4, D_75128
    lbz     r3, 0x6D(r4)
    cmpwi   r3, 1
    bgt-    .L_BCCC
    getw    r3, D_581404
    addi    r3, r3, -1
    cmpwi   r3, 0
    putw    r3, D_581404
    bgt-    .L_BCCC
    getw    r3, D_5813F0
    oris    r3, r3, 0x8000
    putw    r3, D_5813F0
.L_C67C:
    addb    D_58FD9B, 1
    b       lbl_ABF0
    # JUDGE: decide the round, count the wins, update the records
entry   lbl_C694                            # fight state 13: JUDGE
    obj_off D_75110
    obj_off D_75114
    getw    r14, D_7511C
    getw    r15, D_75120
    lha     r24, 0x66(r14)
    lha     r23, 0x66(r15)
    getw    r29, D_58142C
    getb    r19, D_58145A
    getb    r18, D_58145B
    li      r3, 0
    putb    r3, D_5814AB
    setb    D_58FDB7, 3
    getb    r21, D_581454
    getb    r20, D_581455
    putb    r21, D_581890
    putb    r20, D_581891
    getw    r22, D_5813F0
    btst    r22, 31
    beq     .L_C768
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_C754
    setb    D_58FD9A, 22
    b       lbl_AC64
.L_C754:
    li      r31, 2
    cmpw    r24, r23
    bgt     .L_C870
    blt     .L_CA48
    b       .L_C7B4
.L_C768:
    li      r31, 0
    lwz     r3, 0(r14)
    btst    r3, 26
    bne     .L_C780
    lbz     r3, 0x5DD3(r14)
    b       .L_C784
.L_C780:
    lbz     r3, 0x5DD3(r15)
.L_C784:
    btst    r3, 0
    beq     .L_C79C
    li      r31, 3
    li      r3, 1
    putb    r3, D_58FDA6
.L_C79C:
    lwz     r3, 0(r14)
    btst    r3, 26
    beq     .L_C870
    lwz     r3, 0(r15)
    btst    r3, 26
    beq     .L_CA48
.L_C7B4:
    li      r30, 2
    getb    r21, D_581454
    getb    r20, D_581455
    addi    r21, r21, 1
    addi    r20, r20, 1
    cmpw    r21, r29
    cmpw    cr1, r20, r29
    putb    r21, D_581454
    putb    r20, D_581455
    blt     .L_C868
    blt     cr1, .L_C900
    btst    r22, 27
    bne     .L_C818
    oris    r22, r22, 0x800
    addi    r21, r21, -1
    putb    r21, D_581454
    putb    r21, D_581455
    bl      note_sudden_death
    b       .L_CC3C
.L_C818:
    rlwinm  r22, r22, 0, ~0x8000000
    addi    r21, r21, -1
    cmplwi  r19, 1
    cmplwi  cr1, r19, 2
    cmplwi  cr2, r18, 1
    cmplwi  cr3, r18, 2
    beq     .L_C850
    beq     cr1, .L_C85C
    beq     cr2, .L_C850
    beq     cr3, .L_C85C
    getw    r3, D_580E28
    btst    r3, 0
    beq     .L_C85C
.L_C850:
    putb    r21, D_581455
    b       .L_C900
.L_C85C:
    putb    r21, D_581454
    b       .L_CAD8
.L_C868:
    bge     cr1, .L_CAD8
    b       .L_CC3C
.L_C870:
    li      r30, 0
    getb    r21, D_581454
    cmplwi  r19, 1
    cmplwi  cr1, r19, 2
    beq     .L_C890
    beq     cr1, .L_C8A8
    b       .L_C8BC
.L_C890:
    addb    D_58FDB9, 1
    b       .L_C8BC
.L_C8A8:
    addb    D_58FDBA, 1
.L_C8BC:
    li      r4, 1
    addr    r5, D_120520
    lbz     r3, 0x34(r5)
    cmpwi   r3, 0
    beq     .L_C8E0
    cmpwi   r31, 3
    bne     .L_C8E0
    li      r4, 2
.L_C8E0:
    add     r21, r21, r4
    cmpw    r21, r29
    putb    r21, D_581454
    blt     .L_CA34
    mr      r21, r29
    putb    r21, D_581454
.L_C900:
    cmpwi   r31, 3
    beq     .L_C95C
    cmpwi   r31, 2
    beq     .L_C95C
    getw    r3, D_7511C
    lbz     r4, 0x1A76(r3)
    cmpwi   r4, 5
    beq     .L_C92C
    cmpwi   r4, 11
    bne     .L_C95C
.L_C92C:
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_C95C
    getw    r3, D_7511C
    lwz     r3, 0xE8(r3)
    btst    r3, 1
    beq     .L_C95C
    li      r3, 1
    putb    r3, D_114F50
.L_C95C:
    oris    r22, r22, 0x4000
    rlwinm  r22, r22, 0, ~0x8000000
    setb    D_581457, 0
    getb    r3, D_58145C
    cmplwi  r3, 8
    beq     .L_C994
    getw    r26, D_7510C
    li      r0, 0
    stw     r0, 0(r26)
    b       .L_C9B8
.L_C994:
    cmplwi  r19, 1
    bne     .L_C9B8
    setb    D_581461, 1
    addr    r3, D_11F024
    li      r4, 1
    stb     r4, 0x4B(r3)
.L_C9B8:
    getb    r3, D_5814A9
    putb    r3, D_581592
    cmplwi  r19, 3
    cmplwi  cr1, r3, 1
    cmplwi  cr2, r18, 1
    bne     .L_CA34
    beq     cr1, .L_C9EC
    oris    r22, r22, 0x40
    setw    D_581448, 0
.L_C9EC:
    beq     cr2, .L_CA18
    setb    D_5814A9, 1
    setb    D_58145B, 1
    setw    D_581438, 1
    b       .L_CA34
.L_CA18:
    getw    r3, D_581438
    addi    r3, r3, 1
    putw    r3, D_581438
    putw    r3, D_581684
.L_CA34:
    getw    r28, D_7511C
    getw    r27, D_75120
    b       .L_CC2C
.L_CA48:
    li      r30, 1
    getb    r20, D_581455
    cmplwi  r19, 2
    cmplwi  cr1, r19, 1
    beq     .L_CA68
    beq     cr1, .L_CA80
    b       .L_CA94
.L_CA68:
    addb    D_58FDB9, 1
    b       .L_CA94
.L_CA80:
    addb    D_58FDBA, 1
.L_CA94:
    li      r4, 1
    addr    r5, D_120520
    lbz     r3, 0x34(r5)
    cmpwi   r3, 0
    beq     .L_CAB8
    cmpwi   r31, 3
    bne     .L_CAB8
    li      r4, 2
.L_CAB8:
    add     r20, r20, r4
    cmpw    r20, r29
    putb    r20, D_581455
    blt     .L_CC1C
    mr      r20, r29
    putb    r20, D_581455
.L_CAD8:
    cmpwi   r31, 3
    beq     .L_CB34
    cmpwi   r31, 2
    beq     .L_CB34
    getw    r3, D_75120
    lbz     r4, 0x1A76(r3)
    cmpwi   r4, 5
    beq     .L_CB04
    cmpwi   r4, 11
    bne     .L_CB34
.L_CB04:
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_CB34
    getw    r3, D_75120
    lwz     r3, 0xE8(r3)
    btst    r3, 1
    beq     .L_CB34
    li      r3, 1
    putb    r3, D_114F50
.L_CB34:
    oris    r22, r22, 0x4000
    rlwinm  r22, r22, 0, ~0x8000000
    setb    D_581457, 1
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_CB68
    getb    r3, D_58145C
    cmplwi  r3, 8
    beq     .L_CB7C
.L_CB68:
    getw    r26, D_75108
    li      r0, 0
    stw     r0, 0(r26)
    b       .L_CBA0
.L_CB7C:
    cmplwi  r19, 2
    bne     .L_CBA0
    setb    D_581461, 2
    addr    r3, D_11F024
    li      r4, 1
    stb     r4, 0x4B(r3)
.L_CBA0:
    getb    r3, D_5814A9
    putb    r3, D_581592
    cmplwi  r19, 3
    cmplwi  cr1, r3, 2
    cmplwi  cr2, r18, 2
    bne     .L_CC1C
    beq     cr1, .L_CBD4
    oris    r22, r22, 0x40
    setw    D_581448, 0
.L_CBD4:
    beq     cr2, .L_CC00
    setb    D_5814A9, 2
    setb    D_58145B, 2
    setw    D_581438, 1
    b       .L_CC1C
.L_CC00:
    getw    r3, D_581438
    addi    r3, r3, 1
    putw    r3, D_581438
    putw    r3, D_581684
.L_CC1C:
    getw    r28, D_75120
    getw    r27, D_7511C
.L_CC2C:
    putw    r28, D_581508
    putw    r27, D_58150C
.L_CC3C:
    addr    r4, D_120520
    lbz     r4, 0x37(r4)
    li32    r3, sd_Draw2
    cmplwi  r30, 2
    cmplwi  cr1, r31, 0
    cmplwi  cr2, r31, 3
    cmplwi  cr3, r4, 0
    beq     .L_CCAC
    li32    r3, sd_Great
    beq     cr2, .L_CCAC
    li32    r3, sd_KO
    beq     cr1, .L_CC94
    li32    r3, sd_TimeIsUp
    beq     cr3, .L_CCAC
    li32    r3, sd_TimeIsUp
    b       .L_CCAC
.L_CC94:
    lhz     r4, 0x66(r28)
    lhz     r5, 0x68(r28)
    cmplw   r4, r5
    bne     .L_CCAC
    li32    r3, sd_Perfect
.L_CCAC:
    bl      sound_play_game
    getb    r3, D_58145A
    cmpwi   r3, 3
    beq     .L_CCF8
    addi    r3, r3, -1
    cmpw    r3, r30
    beq     .L_CCDC
    li      r3, 0
    putb    r3, D_581451
    b       .L_CCF8
.L_CCDC:
    lhz     r3, 0x66(r28)
    lhz     r4, 0x68(r28)
    cmpw    r3, r4
    bne     .L_CCF8
    li      r3, 1
    putb    r3, D_581450
.L_CCF8:
    getw    r3, D_7512C
    lis     r4, 0x1400
    stw     r4, 0x50(r3)
    btst    r22, 30
    beq     .L_CD74
    oris    r4, r4, 0x200
    stw     r4, 0x50(r3)
    getb    r3, D_58145F
    cmpwi   r3, 0
    bne     .L_CD74
    cmplwi  r19, 3
    beq     .L_CD3C
    li      r3, 1
    putb    r3, D_5814AB
.L_CD3C:
    cmplwi  r19, 3
    getb    r4, D_58145C
    cmplwi  cr1, r4, 9
    getb    r3, D_58145A
    addi    r3, r3, -1
    getb    r4, D_581457
    cmplw   cr2, r3, r4
    beq     .L_CD74
    blt     cr1, .L_CD74
    bne     cr2, .L_CD74
    ori     r22, r22, 0x8
.L_CD74:
    putw    r22, D_5813F0
    cmpwi   r31, 3
    bne     .L_CDB4
    li      r3, 1
    putb    r3, D_58FDA6
    getb    r3, D_58145F
    cmpwi   r3, 0
    beq     .L_CDB4
    addb    D_58145C, 1
.L_CDB4:
    putb    r31, D_581452
    putb    r30, D_581453
    bl      note_round_result
    setw    D_58FD54, 96
    cmplwi  r31, 0
    bne     .L_CDE8
    setw    D_58FD54, 192
.L_CDE8:
    addb    D_58FD9B, 1
    li      r3, 0
    putb    r3, D_58FDA3
    bl      count_round
    getb    r3, D_58145A
    cmpwi   r3, 3
    beq     .L_CED4
    getw    r10, D_7511C
    cmpwi   r3, 1
    beq     .L_CE34
    getw    r10, D_75120
.L_CE34:
    addi    r3, r3, -1
    getb    r4, D_581453
    cmpw    r3, r4
    bne     .L_CED4
    lwz     r9, 0x6064(r10)
    getw    r8, D_581444
    add     r8, r8, r9
    putw    r8, D_581444
    getb    r4, D_581452
    cmpwi   r4, 2
    beq     .L_CED4
    lhz     r9, 0x66(r10)
    cmpwi   r4, 3
    bne     .L_CE84
    slwi    r9, r9, 1
    b       .L_CE9C
.L_CE84:
    getb    r3, D_114F50
    cmpwi   r3, 1
    bne     .L_CE9C
    srwi    r3, r9, 1
    add     r9, r9, r4
.L_CE9C:
    getw    r8, D_581444
    add     r8, r8, r9
    putw    r8, D_581444
    getw    r3, D_5813F0
    btst    r3, 30
    beq     .L_CED4
    getw    r7, D_581440
    add     r7, r7, r8
    putw    r7, D_581440
.L_CED4:
    getb    r3, D_58145A
    cmpwi   r3, 3
    beq     .L_CF8C
    addi    r3, r3, -1
    getb    r4, D_581453
    cmpw    r3, r4
    bne     .L_CF8C
    getw    r3, D_5813F0
    btst    r3, 30
    beq     .L_CF8C
    getw    r10, D_7511C
    cmpwi   r3, 1
    beq     .L_CF20
    getw    r10, D_75120
.L_CF20:
    lbz     r6, 0x607E(r10)
    li      r5, 0
    getb    r4, D_581452
    cmpwi   r4, 2
    beq     .L_CF5C
    li      r5, 3
    cmpwi   r4, 3
    beq     .L_CF5C
    li      r5, 2
    getb    r3, D_114F50
    cmpwi   r3, 1
    beq     .L_CF5C
    li      r5, 1
.L_CF5C:
    getb    r3, D_581450
    getb    r4, D_581451
    add     r6, r6, r3
    add     r6, r6, r4
    add     r6, r6, r5
    getw    r3, D_581448
    add     r3, r3, r6
    putw    r3, D_581448
    # JUDGE_DSP: wait for the timer, or for the picture after a super K.O.
entry   lbl_CF8C                            # fight state 14: JUDGE_DSP
.L_CF8C:
    getb    r3, D_58FDA6
    cmpwi   r3, 0
    beq     .L_D074
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getb    r3, D_58FDA3
    calltab r3, D_24474
    lwz     r0, 4(r1)
    mtctr   r0
    leave
    li      r3, 60
    putw    r3, D_58FD54
    getb    r3, D_58FDA3
    cmpwi   r3, 7
    bne-    .L_BCCC
    bl      survival_next_match
    cmpwi   r3, 0
    beq     .L_D028
    getw    r14, D_581508
    lwz     r2, 0(r14)
    rlwinm  r2, r2, 0, ~0x800
    stw     r2, 0(r14)
    bl      player_reset_armor
    b       lbl_BCCC
.L_D028:
    li      r3, 17
    putb    r3, D_58FD9B
    getw    r14, D_581508
    lwz     r3, 0(r14)
    rlwinm  r3, r3, 0, ~0x800
    stw     r3, 0(r14)
    getw    r3, D_7515C
    li      r4, 14
    stb     r4, 0xE2(r3)
    li      r3, 1
    putb    r3, D_58188E
    lfs     f1, FLT_1(0)
    putf    f1, D_58186C
    b       lbl_BC70
.L_D074:
    getw    r3, D_58FD54
    cmpwi   r3, 0
    bgt-    .L_BCCC
    getw    r4, D_7511C
    getb    r3, D_58145A
    cmplwi  r3, 1
    beq     .L_D0A4
    getw    r4, D_75120
.L_D0A4:
    lbz     r5, 0xB8(r4)
    addr    r3, D_581704
    stb     r5, 0(r3)
    cmpwi   r5, 16
    blt     .L_D0C0
    addi    r5, r5, -16
.L_D0C0:
    stb     r5, 1(r3)
    lhz     r3, 0x66(r14)
    puth    r3, D_581714
    lhz     r3, 0x66(r15)
    puth    r3, D_581716
    obj_off D_75158
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    addb    D_58FD9B, 1
    b       lbl_BCCC

# ---- constants and tables --------------------------------------------------------------

    .data

entry   D_110B20
    .space  1

entry   D_110B21
    .space  3

# Used by main_state_step.
entry   D_110B24
    .4byte  32768, 16384, 256, 512, 32768, 16384, 256, 512
    .4byte  1024, 8192, 4096, 512, 32768, 16384, 256, 1024
    .4byte  1024
    .space  1

entry   D_110B69
    .space  3

# Used by main_state_step.
entry   D_110B6C
    .4byte  8192, 4096, 8192, 4096, 1024, 1024, 1024, 1024
    .4byte  8192, 4096, 8192, 4096, 512, 256, 1024, 1024
    .4byte  1024

entry   D_110BB0
    .float  30.0

entry   D_110BB4
    .float  -1.3

entry   D_110BB8
    .float  1.3

entry   D_110BBC
    .float  -1.3

entry   D_110BC0
    .float  1.3
