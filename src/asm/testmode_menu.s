/* FUNC 0xEF0C 0x18F8 */
/* DATA 0x110BCC */
# Test mode: menus
#
# The other screens of the test mode. test_mode_screens has the states from 6 on, two for each
# screen: one prepares it, the next runs it in every frame. The routines after it work out the
# brightness curve and the greys of a test picture.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Last step of the test of the video memory: the same as cpu_test_end.
func    video_test_end
    enter
    getw    r3, irq_buttons_pressed
    btst    r3, 2
    bne     .L_EF30
    btst    r3, 31
    beq     .L_EF48
.L_EF30:
    li      r3, 0
    putb    r3, test_step
    setb    sub_mode_request, 0
.L_EF48:
    return

# The test mode's states 6 to 51 (sub_mode_request; the jumps are in test_sub_mode_jumps). 6 and 7
# test the chips of the board and wait for the test button. The others go in pairs: one prepares a
# screen and steps on, the next runs it in every frame. 8 is the input test, 10 the output test,
# 12 the sound test, 14 the C.R.T. test, 16 the clock, 18 the game and 20 the coin assignments, 22
# the bookkeeping, 24 the VS diagram, 26 clears the backup data, 28 initializes everything. The
# menu leads no further. 30 clears the bookkeeping on the test button, 32 lets the fighters move,
# 34 plays the motion test_motion_no, 36 shows the model test_model_no, 38 chooses the stage, and
# 48 changes bits of a register in the graphics chips. 40 to 45 only place the fighters.
func    test_mode_screens
    bl      save_regs
    bl      show_board_test
    print   press_test_button_to_text_5, 15, 45  # "PRESS TEST BUTTON TO EXIT"
.L_EF8C:
    getw    r17, irq_buttons
    btst    r17, 2
    bne-    .L_EF8C
    btst    r17, 31
    bne-    .L_EF8C
.L_EFA4:
    getw    r17, irq_buttons
    btst    r17, 2
    bne     .L_EFBC
    btst    r17, 31
    beq-    .L_EFA4
.L_EFBC:
    setb    sub_mode_request, 0
    bl      restore_regs
    b       test_state_done
    # state 8: clears the screen, draws the lines of the input test
entry   test_state_8                        # test state 8
    bl      draw_input_test
    addb    sub_mode_request, 1
    b       test_state_done
    # state 9: input test, ON or OFF for every button
entry   test_state_9                        # test state 9
    bl      draw_input_states
    b       test_state_done
    # state 12: silence, sound_test_no = 0
entry   test_state_12                       # test state 12
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    seth    sound_test_no, 0
    addb    sub_mode_request, 1
    b       test_state_done
    # state 13: sound test
entry   test_state_13                       # test state 13
    getw    r3, buttons_held
    btst    r3, 3
    bne     .L_F05C
    btst    r3, 30
    bne     .L_F05C
    getw    r3, buttons_pressed
    btst    r3, 2
    bne     .L_F068
    btst    r3, 31
    bne     .L_F068
    btst    r3, 4
    bne     .L_F068
.L_F05C:
    bl      draw_sound_test
    bl      sound_test_step
    b       test_state_done
.L_F068:
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    setb    sub_mode_request, 0
    b       test_state_done
    # state 14: test_page_cursor = 0
entry   test_state_14                       # test state 14
    setb    test_page_cursor, 0
    addb    sub_mode_request, 1
    b       test_state_done
    # state 15: C.R.T. test
entry   test_state_15                       # test state 15
    bl      draw_crt_test
    b       test_state_done
    # state 18: the cursor game_menu_cursor stands on line 14
entry   test_state_18                       # test state 18
    setb    game_menu_cursor, 14
    addb    sub_mode_request, 1
    b       test_state_done
    # state 19: game assignments: moves the cursor, changes the value of a line
entry   test_state_19                       # test state 19
    getb    r16, game_menu_cursor
    bl      draw_game_assignments
    getw    r17, buttons_pressed
    btst    r17, 13
    bne     .L_F17C
    btst    r17, 21
    bne     .L_F17C
    btst    r17, 10
    bne     .L_F17C
    btst    r17, 18
    bne     .L_F17C
    btst    r17, 12
    bne     .L_F190
    btst    r17, 20
    bne     .L_F190
    btst    r17, 9
    bne     .L_F190
    btst    r17, 17
    bne     .L_F190
    btst    r17, 3
    bne     .L_F190
    btst    r17, 30
    bne     .L_F190
    btst    r17, 2
    bne     .L_F1A4
    btst    r17, 31
    bne     .L_F1A4
    btst    r17, 8
    bne     .L_F1A4
    btst    r17, 16
    bne     .L_F1A4
    btst    r17, 14
    bne     .L_F1A4
    btst    r17, 22
    bne     .L_F1A4
    btst    r17, 15
    bne     .L_F1AC
    btst    r17, 23
    bne     .L_F1AC
    b       .L_F1B4
.L_F17C:
    addi    r16, r16, -1
    cmpwi   r16, 0
    bge     .L_F1B4
    li      r16, 14
    b       .L_F1B4
.L_F190:
    addi    r16, r16, 1
    cmpwi   r16, 14
    ble     .L_F1B4
    li      r16, 0
    b       .L_F1B4
.L_F1A4:
    li      r3, 1
    b       .L_F1B0
.L_F1AC:
    li      r3, 0
.L_F1B0:
    bl      game_assignment_change
.L_F1B4:
    putb    r16, game_menu_cursor
    b       test_state_done
    # state 20: prepares the coin assignments (coin_settings_load)
entry   test_state_20                       # test state 20
    setb    test_page_cursor, 0
    setb    test_state_20_written_only, 5
    addb    sub_mode_request, 1
    bl      coin_settings_load
    b       test_state_done
    # state 21: coin assignments
entry   test_state_21                       # test state 21
    bl      coin_settings_input
    b       test_state_done
    # state 22: test_page_no = 0
entry   test_state_22                       # test state 22
    setb    test_page_no, 0
    addb    sub_mode_request, 1
    b       test_state_done
    # state 23: bookkeeping
entry   test_state_23                       # test state 23
    bl      draw_bookkeeping
    b       test_state_done
    # state 24: test_page_no = 0, test_page_cursor = 13
entry   test_state_24                       # test state 24
    setb    test_page_no, 0
    setb    test_page_cursor, 13
    addb    sub_mode_request, 1
    b       test_state_done
    # state 25: VS diagram
entry   test_state_25                       # test state 25
    bl      draw_vs_diagram
    b       test_state_done
    # state 16: prepares the clock
entry   test_state_16                       # test state 16
    setb    test_screen_no, 92
    li      r3, 3
    putb    r3, clock_cursor
    putb    r3, clock_cursor_old
    setb    test_page_no, 0
    addb    sub_mode_request, 1
    b       test_state_done
    # state 17: shows and sets the clock
entry   test_state_17                       # test state 17
    getw    r3, buttons_pressed
    getb    r4, test_page_no
    cmplwi  r4, 1
    cmplwi  cr1, r4, 2
    cmplwi  cr2, r4, 3
    beq     .L_F33C
    beq     cr1, .L_F4DC
    beq     cr2, .L_F4DC
    getb    r5, clock_cursor
    li32    r2, 0x80000104
    and.    r0, r2, r3
    bne     .L_F320
    li      r4, 1
    li32    r2, 0x40001008
    and.    r0, r2, r3
    bne     .L_F304
    li      r4, -1
    btst    r3, 13
    beq     test_state_done
.L_F304:
    putb    r5, clock_cursor_old
    add     r5, r5, r4
    andi.   r5, r5, 0x3
    putb    r5, clock_cursor
    b       test_state_done
.L_F320:
    cmplwi  r5, 0
    cmplwi  cr1, r5, 1
    cmplwi  cr2, r5, 2
    beq     .L_F528
    beq     cr1, .L_F594
    beq     cr2, .L_F5B0
    b       .L_F5CC
.L_F33C:
    getb    r6, clock_cursor
    btst    r3, 4
    bne     .L_F4F0
    li      r8, 1
    li32    r2, 0x40001008
    and.    r0, r2, r3
    bne     .L_F3B4
    li      r8, -1
    btst    r3, 13
    bne     .L_F3B4
    getw    r4, buttons_held
    li32    r2, 0x40000008
    and.    r0, r2, r4
    bne     .L_F3A0
    li32    r2, 0x80004104
    and.    r0, r2, r3
    bne     .L_F464
    andi.   r0, r3, 0x8400
    bne     .L_F444
    b       test_state_done
.L_F3A0:
    li32    r2, 0x80000004
    and.    r0, r2, r3
    bne     .L_F4F0
    b       test_state_done
.L_F3B4:
    addr    r9, clock_edit
    lbzx    r3, r6, r9
    addr    r7, clock_max
    slwi    r5, r6, 2
    lwzx    r4, r5, r7
    cmplwi  r6, 2
    bne     .L_F404
    getb    r7, clock_edit+1
    lbzx    r4, r4, r7
    cmplwi  r7, 2
    bne     .L_F408
    getb    r7, clock_edit
    andi.   r7, r7, 0x3
    bne     .L_F408
    addi    r4, r4, 1
    b       .L_F408
.L_F404:
    lbz     r4, 0(r4)
.L_F408:
    addr    r7, clock_min
    lwzx    r5, r5, r7
    lbz     r5, 0(r5)
    add     r3, r3, r8
    cmpw    cr1, r3, r4
    cmpw    r3, r5
    addi    r8, r5, -1
    subf    r8, r4, r8
    bgt     cr1, .L_F438
    neg     r8, r8
    bge     .L_F43C
.L_F438:
    add     r3, r3, r8
.L_F43C:
    stbx    r3, r6, r9
    b       test_state_done
.L_F444:
    putb    r6, clock_cursor_old
    cmpwi   r6, 0
    addi    r6, r6, -1
    ble     .L_F4F0
    putb    r6, clock_cursor
    b       test_state_done
.L_F464:
    putb    r6, clock_cursor_old
    cmplwi  r6, 5
    addi    r6, r6, 1
    bge     .L_F4A4
    putb    r6, clock_cursor
    addr    r3, clock_min
    slwi    r4, r6, 2
    lwzx    r3, r3, r4
    lbz     r3, 0(r3)
    addr    r4, clock_edit
    stbx    r3, r4, r6
    b       test_state_done
.L_F4A4:
    getb    r3, clock_edit
    getb    r4, clock_edit+1
    getb    r5, clock_edit+2
    getb    r6, clock_edit+3
    getb    r7, clock_edit+4
    getb    r8, clock_edit+5
    bl      clock_set
    b       .L_F4F0
.L_F4DC:
    li32    r2, 0x80000104
    and.    r0, r2, r3
    bne     .L_F4F0
    b       test_state_done
.L_F4F0:
    getb    r3, test_page_no
    addi    r3, r3, -1
    putb    r3, clock_cursor
    putb    r3, clock_cursor_old
    setb    test_page_no, 0
    setb    test_screen_no, 92
    b       test_state_done
.L_F528:
    li      r3, 90
    li      r4, 1
    li      r5, 0
    putb    r3, clock_edit
    putb    r4, clock_edit+1
    putb    r4, clock_edit+2
    putb    r5, clock_edit+3
    putb    r5, clock_edit+4
    putb    r5, clock_edit+5
    li      r3, 0
    putb    r3, clock_cursor
    putb    r3, clock_cursor_old
    setb    test_page_no, 1
    setb    test_screen_no, 94
    b       test_state_done
.L_F594:
    setb    test_page_no, 2
    setb    test_screen_no, 96
    b       test_state_done
.L_F5B0:
    setb    test_page_no, 3
    setb    test_screen_no, 98
    b       test_state_done
.L_F5CC:
    setb    sub_mode_request, 0
    b       test_state_done
    # state 10: test_page_cursor = 0
entry   test_state_10                       # test state 10
    setb    test_page_cursor, 0
    addb    sub_mode_request, 1
    b       test_state_done
    # state 11: output test
entry   test_state_11                       # test state 11
    bl      billboard_test
    b       test_state_done
    # state 26: open_bookkeeping_clear goes on to state 27
entry   test_state_26                       # test state 26
    bl      open_bookkeeping_clear
    b       test_state_done
    # state 27: asks, then clears the backup data
entry   test_state_27                       # test state 27
    bl      draw_bookkeeping_clear
    b       test_state_done
    # state 28: open_all_initialize goes on to state 29
entry   test_state_28                       # test state 28
    bl      open_all_initialize
    b       test_state_done
    # state 29: asks, then initializes everything
entry   test_state_29                       # test state 29
    bl      draw_all_initialize
    b       test_state_done
entry   test_state_30                       # test state 30
    setb    test_screen_no, 108
    addb    sub_mode_request, 1
    b       test_state_done
    # state 31: clears the bookkeeping on the test button
entry   test_state_31                       # test state 31
    getw    r3, buttons_pressed
    li32    r2, 0x80000104
    and.    r0, r2, r3
    beq     test_state_done
    bl      clear_bookkeeping
    setb    sub_mode_request, 0
    b       test_state_done
    # state 32: places the fighters, starts control and collision
entry   test_state_32                       # test state 32
    getw    r14, player0_ptr
    li      r3, 0
    getf    f1, test_32_player_1_x          # -1.0
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, player1_ptr
    li      r3, 1
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    getw    r3, entry1_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    getw    r3, entry2_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    putb    r4, who_plays
    getw    r3, camera_ptr
    li      r4, 5
    stb     r4, 0xE2(r3)
    setb    test_screen_no, 50
    obj_start control_ptr, control
    obj_start coli_ptr, coli
    bl      effects_restart
    addb    sub_mode_request, 1
entry   test_state_33                       # test state 33
    getw    r3, game_flags
    lis     r4, 0x3000
    andc    r3, r3, r4
    putw    r3, game_flags
    b       test_state_done
    # state 34: places the fighters, stops control
entry   test_state_34                       # test state 34
    obj_off control_ptr
    getw    r14, player0_ptr
    li      r3, 0
    getf    f1, motion_test_x               # -1.0
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, player1_ptr
    li      r3, 1
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    getw    r3, entry1_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    putb    r4, who_plays
    setb    test_screen_no, 52
    addb    sub_mode_request, 1
    # state 35: chooses the motion test_motion_no and plays it
entry   test_state_35                       # test state 35
    getw    r14, player0_ptr
    getw    r16, test_motion_no
    getw    r17, buttons_pressed
    getw    r18, buttons_held
    getw    r19, CROM_MOTION_COUNT
    btst    r18, 5
    bne     .L_F914
    btst    r17, 13
    bne     .L_F860
    btst    r18, 10
    beq     .L_F874
    btst    r18, 13
    beq     .L_F874
.L_F860:
    addi    r16, r16, 1
    cmpw    r16, r19
    ble     .L_F914
    li      r16, 0
    b       .L_F914
.L_F874:
    btst    r17, 12
    bne     .L_F88C
    btst    r18, 10
    beq     .L_F8A0
    btst    r18, 12
    beq     .L_F8A0
.L_F88C:
    addi    r16, r16, -1
    cmpwi   r16, 0
    bge     .L_F914
    mr      r16, r19
    b       .L_F914
.L_F8A0:
    btst    r17, 14
    beq     .L_F8BC
    addi    r16, r16, 100
    cmpw    r16, r19
    ble     .L_F914
    li      r16, 0
    b       .L_F914
.L_F8BC:
    btst    r17, 15
    beq     .L_F8D8
    addi    r16, r16, -100
    cmpwi   r16, 0
    bge     .L_F914
    mr      r16, r19
    b       .L_F914
.L_F8D8:
    btst    r17, 8
    beq     .L_F8E8
    stw     r16, 0x48(r14)
    b       .L_F914
.L_F8E8:
    btst    r17, 9
    beq     .L_F914
    getf    f12, motion_test_x_reset        # -1.0
    lfs     f13, FLT_0(0)
    stfs    f12, 0x10(r14)
    stfs    f13, 0x14(r14)
    stfs    f13, 0x18(r14)
    geth    r19, 0xC000
    sth     r19, 0xC(r14)
.L_F914:
    putw    r16, test_motion_no
    lhz     r3, 0x5E(r14)
    lhz     r4, 0x1A28(r14)
    cmplw   r3, r4
    blt     .L_F944
    lfs     f1, 0x94(r14)
    lfs     f2, 0x9C(r14)
    stfs    f1, 0x10(r14)
    stfs    f2, 0x18(r14)
    lis     r0, 0x100
    stw     r0, 0x48(r14)
.L_F944:
    getw    r14, player0_ptr
    li      r3, 0
    li      r4, 15
    btst    r18, 10
    beq     .L_F96C
    getw    r14, player1_ptr
    li      r3, 16
    li      r4, 31
.L_F96C:
    lbz     r19, 0xB8(r14)
    btst    r17, 20
    bne     .L_F994
    btst    r17, 21
    beq     .L_F9BC
    addi    r19, r19, 1
    cmpw    r19, r4
    ble     .L_F9A4
    mr      r19, r3
    b       .L_F9A4
.L_F994:
    addi    r19, r19, -1
    cmpw    r19, r3
    bge     .L_F9A4
    mr      r19, r4
.L_F9A4:
    stb     r19, 0xB8(r14)
    addb    sub_mode_request, -1
.L_F9BC:
    b       test_state_done
entry   test_state_36                       # test state 36
    obj_off control_ptr
    obj_off coli_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    lfs     f12, FLT_0(0)
    putf    f12, test_model_x
    putf    f12, test_model_y
    lfs     f12, FLT_TENTH(0)
    putf    f12, test_step_size
    getf    f12, test_model_z_default       # 2.0
    putf    f12, test_model_z
    li      r16, 0
    puth    r16, test_model_xang
    puth    r16, test_model_yang
    puth    r16, test_model_zang
    putw    r16, test_model_no
    putb    r16, test_state_36_written_only
    putb    r16, test_guard_frames
    setb    test_screen_no, 54
    addb    sub_mode_request, 1
    # state 37: shows the model test_model_no, moved and turned by the buttons
entry   test_state_37                       # test state 37
    getw    r16, test_model_no
    getw    r17, buttons_pressed
    getw    r18, buttons_held
    getf    f12, test_model_x
    getf    f13, test_model_y
    getf    f14, test_model_z
    geth    r20, test_model_xang
    geth    r21, test_model_yang
    geth    r22, test_model_zang
    getb    r3, test_guard_frames
    cmpwi   r3, 0
    beq     .L_FB20
    cmpwi   r3, 15
    bge     .L_FB38
    btst    r17, 10
    beq     .L_FB28
    getb    r4, test_step_no
    addi    r4, r4, 1
    cmpwi   r4, 4
    blt     .L_FB14
    li      r4, 0
.L_FB14:
    putb    r4, test_step_no
    b       .L_FB38
.L_FB20:
    btst    r17, 10
    beq     .L_FB44
.L_FB28:
    addi    r3, r3, 1
    putb    r3, test_guard_frames
    b       .L_FB44
.L_FB38:
    li      r3, 0
    putb    r3, test_guard_frames
.L_FB44:
    getb    r3, test_step_no
    mulli   r3, r3, 4
    addr    r4, model_view_steps
    lfsx    f1, r4, r3
    putf    f1, test_step_size
    btst    r18, 8
    beq     .L_FB9C
    btst    r18, 9
    beq     .L_FB9C
    btst    r18, 4
    beq     .L_FB9C
    lfs     f12, FLT_0(0)
    getf    f14, test_model_z_reset         # 2.0
    li      r20, 0
    fmr     f13, f12
    mr      r21, r20
    mr      r22, r20
    b       .L_FDF0
.L_FB9C:
    btst    r18, 16
    beq     .L_FBCC
    btst    r18, 17
    beq     .L_FBCC
    btst    r17, 23
    bne     .L_FBC4
    btst    r18, 18
    beq     .L_FBCC
    btst    r18, 23
    beq     .L_FBCC
.L_FBC4:
    addi    r22, r22, 256
    b       .L_FDF0
.L_FBCC:
    btst    r18, 16
    beq     .L_FBFC
    btst    r18, 17
    beq     .L_FBFC
    btst    r17, 22
    bne     .L_FBF4
    btst    r18, 18
    beq     .L_FBFC
    btst    r18, 22
    beq     .L_FBFC
.L_FBF4:
    addi    r22, r22, -256
    b       .L_FDF0
.L_FBFC:
    btst    r17, 20
    bne     .L_FC14
    btst    r18, 18
    beq     .L_FC1C
    btst    r18, 20
    beq     .L_FC1C
.L_FC14:
    addi    r20, r20, 256
    b       .L_FDF0
.L_FC1C:
    btst    r17, 21
    bne     .L_FC34
    btst    r18, 18
    beq     .L_FC3C
    btst    r18, 21
    beq     .L_FC3C
.L_FC34:
    addi    r20, r20, -256
    b       .L_FDF0
.L_FC3C:
    btst    r17, 22
    bne     .L_FC54
    btst    r18, 18
    beq     .L_FC5C
    btst    r18, 22
    beq     .L_FC5C
.L_FC54:
    addi    r21, r21, 256
    b       .L_FDF0
.L_FC5C:
    btst    r17, 23
    bne     .L_FC74
    btst    r18, 18
    beq     .L_FC7C
    btst    r18, 23
    beq     .L_FC7C
.L_FC74:
    addi    r21, r21, -256
    b       .L_FDF0
.L_FC7C:
    btst    r18, 8
    beq     .L_FCAC
    btst    r18, 9
    beq     .L_FCAC
    btst    r17, 13
    bne     .L_FCA4
    btst    r18, 10
    beq     .L_FCAC
    btst    r18, 13
    beq     .L_FCAC
.L_FCA4:
    fadd    f14, f14, f1
    b       .L_FDF0
.L_FCAC:
    btst    r18, 8
    beq     .L_FCDC
    btst    r18, 9
    beq     .L_FCDC
    btst    r17, 12
    bne     .L_FCD4
    btst    r18, 10
    beq     .L_FCDC
    btst    r18, 12
    beq     .L_FCDC
.L_FCD4:
    fsub    f14, f14, f1
    b       .L_FDF0
.L_FCDC:
    btst    r17, 14
    bne     .L_FCF4
    btst    r18, 10
    beq     .L_FCFC
    btst    r18, 14
    beq     .L_FCFC
.L_FCF4:
    fadd    f12, f12, f1
    b       .L_FDF0
.L_FCFC:
    btst    r17, 15
    bne     .L_FD14
    btst    r18, 10
    beq     .L_FD1C
    btst    r18, 15
    beq     .L_FD1C
.L_FD14:
    fsub    f12, f12, f1
    b       .L_FDF0
.L_FD1C:
    btst    r18, 8
    beq     .L_FD68
    btst    r17, 13
    bne     .L_FD3C
    btst    r18, 10
    beq     .L_FD68
    btst    r18, 13
    beq     .L_FD68
.L_FD3C:
    addi    r16, r16, 1
    cmpwi   r16, 9
    bne     .L_FD4C
    addi    r16, r16, 1
.L_FD4C:
    li32    r19, CROM_MODEL_COUNT
    lwz     r19, 0(r19)
    cmpw    r16, r19
    ble     .L_FDF0
    li      r16, 0
    b       .L_FDF0
.L_FD68:
    btst    r18, 8
    beq     .L_FDB4
    btst    r17, 12
    bne     .L_FD88
    btst    r18, 10
    beq     .L_FDB4
    btst    r18, 12
    beq     .L_FDB4
.L_FD88:
    addi    r16, r16, -1
    cmpwi   r16, 9
    bne     .L_FD98
    addi    r16, r16, -1
.L_FD98:
    li      r19, 0
    cmpw    r16, r19
    bge     .L_FDF0
    li32    r16, CROM_MODEL_COUNT
    lwz     r16, 0(r16)
    b       .L_FDF0
.L_FDB4:
    btst    r17, 13
    bne     .L_FDCC
    btst    r18, 10
    beq     .L_FDD4
    btst    r18, 13
    beq     .L_FDD4
.L_FDCC:
    fadd    f13, f13, f1
    b       .L_FDF0
.L_FDD4:
    btst    r17, 12
    bne     .L_FDEC
    btst    r18, 10
    beq     .L_FDF0
    btst    r18, 12
    beq     .L_FDF0
.L_FDEC:
    fsub    f13, f13, f1
.L_FDF0:
    putw    r16, test_model_no
    putf    f12, test_model_x
    putf    f13, test_model_y
    putf    f14, test_model_z
    puth    r20, test_model_xang
    puth    r21, test_model_yang
    puth    r22, test_model_zang
    bl      mtx_push
    bl      pmg_push_state
    bl      mtx_identity
    flag_on pmg_flags, 27
    flag_on pmg_flags, 25
    addr    r3, view_mtx
    bl      mtx_store
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    bl      mtx_identity
    bl      mtx_push
    getf    f12, test_model_x
    getf    f13, test_model_y
    getf    f14, test_model_z
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    geth    r17, test_model_yang
    addi    r3, r17, 0
    bl      mtx_rot_y
    geth    r17, test_model_xang
    addi    r3, r17, 0
    bl      mtx_rot_x
    geth    r17, test_model_zang
    addi    r3, r17, 0
    bl      mtx_rot_z
    getw    r16, test_model_no
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    bl      pmg_pop_state
    bl      mtx_pop
    getf    f1, test_step_size
    bl      save_regs
    addi    r1, r1, -16
    addr    r3, spd_text                    # "SPD: %8f"
    li      r4, 2
    li      r5, 5
    bl      print_float
    addi    r1, r1, 16
    print   speed_change_1p_g_double_text, 2, 4  # "speed change(1p:G double click)"
    bl      restore_regs
    addi    r1, r1, -16
    addr    r3, object_no_text              # "OBJECT NO.: %4d"
    addi    r4, r16, 0
    li      r5, 2
    li      r6, 2
    bl      print_int
    addi    r1, r1, 16
    print   obj_change_1p_p_u_p_d_text, 35, 2  # "obj change  (1p: P+U, P+D)"
    print   xpos_1p_l_r_text, 35, 3         # "xpos        (1p: L  , R  )"
    print   ypos_1p_u_d_text, 35, 4         # "ypos        (1p: U  , D  )"
    print   zpos_1p_pk_u_pk_d_text, 35, 5   # "zpos        (1p:PK+U,PK+D)"
    print   xang_2p_u_d_text, 35, 6         # "xang        (2p: U  , D  )"
    print   yang_2p_l_r_text, 35, 7         # "yang        (2p: L  , R  )"
    print   zang_2p_pk_l_pk_r_text, 35, 8   # "zang        (2p:PK+L,PK+R)"
    print   speed_up_pos_1p_g_text, 35, 9   # "speed up pos(1p: G       )"
    print   speed_up_ang_2p_g_text, 35, 10  # "speed up ang(2p: G       )"
    print   pos_ang_clr_1p_pk_s_text, 35, 11  # "pos ang clr (1p: PK+S    )"
    b       test_state_done
entry   test_state_38                       # test state 38
    obj_off control_ptr
    obj_off coli_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    getb    r3, stage_no
    putb    r3, test_stage_no
    setb    test_screen_no, 56
    addb    sub_mode_request, 1
    # state 39: chooses the stage
entry   test_state_39                       # test state 39
    enter
    stw     r31, 4(r1)
    stw     r30, 8(r1)
    stw     r29, 0xC(r1)
    getb    r31, test_stage_no
    getw    r30, buttons_pressed
    li      r29, 28
    btst    r30, 14
    bne     .L_10224
    btst    r30, 13
    beq     .L_10228
.L_10224:
    addi    r31, r31, 1
.L_10228:
    btst    r30, 15
    bne     .L_10238
    btst    r30, 12
    beq     .L_1023C
.L_10238:
    addi    r31, r31, -1
.L_1023C:
    cmpwi   r31, 0
    cmpwi   cr1, r31, 27
    blt     .L_10250
    neg     r29, r29
    ble     cr1, .L_10254
.L_10250:
    add     r31, r31, r29
.L_10254:
    putb    r31, test_stage_no
    andi.   r0, r30, 0x300
    beq     .L_10270
    putb    r31, stage_no
    bl      load_stage_record
.L_10270:
    lwz     r29, 0xC(r1)
    lwz     r30, 8(r1)
    lwz     r31, 4(r1)
    leave
    b       test_state_done
entry   test_state_40                       # test state 40
    obj_off control_ptr
    obj_off coli_ptr
    getw    r14, player0_ptr
    li      r3, 0
    getf    f1, test_40_player_1_x          # -1.0
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, player1_ptr
    li      r3, 1
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    getw    r3, entry1_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    getw    r3, entry2_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    putb    r4, who_plays
    setb    test_screen_no, 58
    addb    sub_mode_request, 1
entry   test_state_41                       # test state 41
    b       test_state_done
entry   test_state_42                       # test state 42
    obj_off control_ptr
    obj_off coli_ptr
    getw    r14, player0_ptr
    li      r3, 0
    getf    f1, test_42_player_1_x          # -1.0
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, player1_ptr
    li      r3, 1
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    getw    r3, entry1_ptr
    getw    r4, entry1_ptr
    li      r5, 0
    stw     r5, 0(r3)
    stw     r5, 0(r4)
    stb     r5, 0x56(r3)
    stb     r5, 0x56(r4)
    putb    r5, who_plays
    setb    test_screen_no, 60
    addb    sub_mode_request, 1
entry   test_state_43                       # test state 43
    b       test_state_done
entry   test_state_44                       # test state 44
    obj_off control_ptr
    obj_off coli_ptr
    getw    r14, player0_ptr
    li      r3, 0
    getf    f1, test_44_player_1_x          # -1.0
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li      r4, 0x4000
    bl      player_place
    getw    r14, player1_ptr
    li      r3, 1
    lfs     f1, FLT_1(0)
    lfs     f2, FLT_0(0)
    lfs     f3, FLT_0(0)
    li32    r4, 0xC000
    bl      player_place
    getw    r3, entry1_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    getw    r3, entry2_ptr
    li      r4, 0
    stw     r4, 0(r3)
    stb     r4, 0x56(r3)
    putb    r4, who_plays
    setb    test_screen_no, 64
    addb    sub_mode_request, 1
entry   test_state_45                       # test state 45
    b       test_state_done
entry   test_state_46                       # test state 46, test state 47
    blr
entry   test_state_48                       # test state 48
    setb    test_screen_no, 68
    addb    sub_mode_request, 1
    # state 49: changes bits of video_mode_bits and sends them to the graphics chips
    # (real3d_set_video_mode)
entry   test_state_49                       # test state 49
    enter
    stw     r31, 4(r1)
    stw     r30, 8(r1)
    stw     r29, 0xC(r1)
    push    r28
    getw    r31, buttons_pressed
    getw    r28, buttons_held
    getw    r29, video_mode_bits
    li      r30, 0
    btst    r31, 16
    beq     .L_10544
    xori    r29, r29, 0x10
    li      r30, 1
.L_10544:
    btst    r31, 17
    beq     .L_10554
    xori    r29, r29, 0x20
    li      r30, 1
.L_10554:
    btst    r31, 18
    beq     .L_10564
    xori    r29, r29, 0x40
    li      r30, 1
.L_10564:
    btst    r31, 21
    beq     .L_10574
    xori    r29, r29, 0x80
    li      r30, 1
.L_10574:
    btst    r31, 20
    beq     .L_10584
    xori    r29, r29, 0x100
    li      r30, 1
.L_10584:
    btst    r31, 22
    beq     .L_10594
    xori    r29, r29, 0x200
    li      r30, 1
.L_10594:
    btst    r31, 23
    beq     .L_105A4
    xori    r29, r29, 0x400
    li      r30, 1
.L_105A4:
    btst    r31, 8
    beq     .L_105B8
    addi    r3, r29, 0x2000
    rlwimi  r29, r3, 0, 0x7E000
    li      r30, 1
.L_105B8:
    btst    r31, 9
    beq     .L_105CC
    addi    r3, r29, -0x2000
    rlwimi  r29, r3, 0, 0x7E000
    li      r30, 1
.L_105CC:
    cmpwi   r30, 0
    beq     .L_105E4
    mr      r3, r29
    ccall   real3d_set_video_mode
.L_105E4:
    putw    r29, video_mode_bits
    pop     r28
    lwz     r29, 0xC(r1)
    lwz     r30, 8(r1)
    lwz     r31, 4(r1)
    leave
    b       test_state_done
entry   test_state_50                       # test state 50
    li      r3, 0
    putb    r3, test_state_50_written_only
    setb    test_screen_no, 70
    addb    sub_mode_request, 1
entry   test_state_51                       # test state 51
    pushm   16
    enter
    leave
    popm    16
    b       test_state_done

# Copies 256 levels from r3 into the brightness curve brightness_curve, beginning with entry 1 on
# both sides, and sets the level that build_grey_palette adds (grey_lift) to 0. Nothing calls it.
func    copy_brightness_curve
    addr    r4, brightness_curve
    li      r6, 256
.L_10674:
    lbzu    r5, 1(r3)
    stbu    r5, 1(r4)
    addic.  r6, r6, -1
    bne-    .L_10674
    li      r3, 0
    putb    r3, grey_lift
    blr

# Fills in the curve brightness_curve, 256 bytes, between its 17 corners (brightness_corners) and
# builds the colours of the test screen from it. Nothing calls it.
func    build_brightness_curve
    pushm   16
    enter
    addr    r31, brightness_corners
    li      r30, 0
    li      r29, 16
.L_106B8:
    lbzx    r3, r30, r31
    addi    r30, r30, 1
    lbzx    r4, r30, r31
    bl      fill_curve_between
    addic.  r29, r29, -1
    bne-    .L_106B8
    bl      build_grey_palette
    leave
    popm    16
    blr

# Builds 256 greys from the brightness curve brightness_curve and hands them to gamma_load.
# grey_lift lifts the dark ones: a level becomes level * (256 - grey_lift) / 256 + grey_lift, at
# most 255.
func    build_grey_palette
    pushm   16
    enter
    addi    r1, r1, -0x400
    mr      r28, r1
    addi    r31, r1, -4
    li      r30, 256
    addr    r29, brightness_curve-1
    getb    r27, grey_lift
    subfic  r26, r27, 256
.L_10724:
    lbzu    r3, 1(r29)
    mullw   r3, r3, r26
    rlwinm  r3, r3, 24, 0xFF
    add     r3, r3, r27
    cmpwi   r3, 0
    bge     .L_10744
    li      r3, 0
    b       .L_10750
.L_10744:
    cmpwi   r3, 255
    ble     .L_10750
    li      r3, 255
.L_10750:
    rlwimi  r3, r3, 8, 0xFF00
    rlwimi  r3, r3, 8, 0xFF0000
    stwu    r3, 4(r31)
    addic.  r30, r30, -1
    bne-    .L_10724
    mr      r3, r28
    ccall   gamma_load
    addi    r1, r1, 0x400
    leave
    popm    16
    blr

# Fills in the brightness curve brightness_curve evenly between the entries r3 and r4, which stay
# as they are. The levels stay within 0 to 255.
func    fill_curve_between
    pushm   16
    mr      r30, r3
    mr      r29, r4
    addr    r31, brightness_curve
    lbzx    r24, r30, r31
    lbzx    r23, r29, r31
    subf    r27, r24, r23
    subf    r26, r30, r29
    addi    r28, r30, 1
.L_107BC:
    subf    r25, r30, r28
    mullw   r25, r25, r27
    divw    r25, r25, r26
    add     r25, r25, r24
    cmpwi   r25, 0
    bge     .L_107DC
    li      r25, 0
    b       .L_107E8
.L_107DC:
    cmpwi   r25, 255
    ble     .L_107E8
    li      r25, 255
.L_107E8:
    stbx    r25, r28, r31
    addi    r28, r28, 1
    cmpw    r28, r29
    blt-    .L_107BC
    popm    16
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   test_32_player_1_x
    .float  -1.0

entry   motion_test_x
    .float  -1.0

entry   motion_test_x_reset
    .float  -1.0

entry   test_model_z_default
    .float  2.0

entry   test_model_z_reset
    .float  2.0

entry   test_40_player_1_x
    .float  -1.0

entry   test_42_player_1_x
    .float  -1.0

entry   test_44_player_1_x
    .float  -1.0
