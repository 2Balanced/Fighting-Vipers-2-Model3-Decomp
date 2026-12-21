/* FUNC 0xE858 0x6B4 */
# Test mode: states
#
# The first two states, with the menu, and the tests of the memories. Such a test goes on in
# steps: the ROMs, PRESS TEST BUTTON TO CONTINUE, the RAM, PRESS TEST BUTTON TO EXIT. The other
# states are in testmode_menu.s.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Has texture set 46 loaded, with no numbers changed and no list of objects.
func    load_texture_set_46
    enter
    li      r3, 46
    li      r4, 0
    li      r5, 0
    li      r6, -1
    bl      texture_load
    return

# The states of the test mode (sub_mode_request). The first switches off the game's tasks and sets
# up the display. The second is the menu (draw_test_menu), which names the test to run or leaves
# the test mode: then the program starts afresh. A test has two states, one that writes its title
# and one that runs its steps by test_step; here are those of the CPU's memory, with the steps
# cpu_test_steps.
func    test_mode_states
    obj_off entry1_ptr
    obj_off entry2_ptr
    obj_off cpu0_ptr
    obj_off cpu1_ptr
    obj_off control_ptr
    obj_off player0_ptr
    obj_off player1_ptr
    obj_off coli_ptr
    obj_off replay_ptr
    obj_off osage_ptr
    obj_off joint_pol0_ptr
    obj_off joint_pol1_ptr
    obj_off zanzou_ptr
    obj_off get_game_info_ptr
    obj_off effect_ptr
    obj_off efc_snd_ptr
    obj_off game_disp_ptr
    obj_off ramobj_ptr
    obj_off camera_ptr
    bl      pmg_init
    bl      load_tiles_test_mode
    addb    sub_mode_request, 1
    b       test_state_done
entry   test_state_1                        # test state 1
    bl      draw_test_menu
    cmpwi   r3, 0
    blt     .L_EA3C
    putb    r3, sub_mode_request
    b       test_state_done
.L_EA3C:
    bl      clear_text_layer
    bl      irq_off
    b       startup
entry   test_state_2                        # test state 2
    addb    sub_mode_request, 1
    li      r3, 0
    putb    r3, test_step
    bl      clear_text_layer
    print   cpu_rom_test_text, 20, 5        # "CPU ROM TEST"
    print   testing_now_text_2, 15, 45      # "TESTING NOW"
    b       test_state_done
entry   test_state_3                        # test state 3
    enter
    mfctr   r0
    stw     r0, 4(r1)
    bl      save_regs
    getb    r3, test_step
    calltab r3, cpu_test_steps
    bl      restore_regs
    lwz     r0, 4(r1)
    mtctr   r0
    leave
    b       test_state_done

# Test of the CPU's memory, first step: checks the ROMs (test_roms), writes PRESS TEST BUTTON TO
# CONTINUE and goes on to the next step.
func    cpu_rom_test_step
    enter
    bl      test_roms
    print   press_test_button_to_text, 15, 45  # "PRESS TEST BUTTON TO CONTINUE"
    addb    test_step, 1
    return

# Second step: as soon as the test button is down, clears the text layer, writes CPU RAM TEST and
# TESTING NOW and goes on.
func    cpu_ram_test_title
    enter
    getw    r3, irq_buttons
    btst    r3, 2
    bne     .L_EBA0
    btst    r3, 31
    beq     .L_EC10
.L_EBA0:
    addb    test_step, 1
    bl      clear_text_layer
    print   cpu_ram_test_text, 20, 5        # "CPU RAM TEST"
    print   testing_now_text_3, 15, 45      # "TESTING NOW"
.L_EC10:
    return

# Third step: tests the RAM (test_rams), writes PRESS TEST BUTTON TO EXIT and goes on.
func    cpu_ram_test_step
    enter
    bl      test_rams
    print   press_test_button_to_text_2, 15, 45  # "PRESS TEST BUTTON TO EXIT"
    addb    test_step, 1
    return

# Last step: when the test button is pressed, goes back to the first state, which leads to the
# menu.
func    cpu_test_end
    enter
    getw    r3, irq_buttons_pressed
    btst    r3, 2
    bne     .L_ECA4
    btst    r3, 31
    beq     .L_ECBC
.L_ECA4:
    li      r3, 0
    putb    r3, test_step
    setb    sub_mode_request, 0
.L_ECBC:
    return

# The two states for the test of the video memory: one writes VIDEO ROM TEST and TESTING NOW, the
# other runs the steps of video_test_steps by test_step.
func    test_mode_video_states
    addb    sub_mode_request, 1
    li      r3, 0
    putb    r3, test_step
    bl      clear_text_layer
    print   video_rom_test_text, 20, 5      # "VIDEO ROM TEST"
    print   testing_now_text_4, 15, 45      # "TESTING NOW"
    b       test_state_done
entry   test_state_5                        # test state 5
    enter
    mfctr   r0
    stw     r0, 4(r1)
    bl      save_regs
    getb    r3, test_step
    calltab r3, video_test_steps
    bl      restore_regs
    lwz     r0, 4(r1)
    mtctr   r0
    leave
    b       test_state_done

# Test of the video memory, first step: checks the video ROMs (test_vroms), writes PRESS TEST
# BUTTON TO CONTINUE and goes on to the next step.
func    video_rom_test_step
    enter
    bl      test_vroms
    print   press_test_button_to_text_3, 15, 45  # "PRESS TEST BUTTON TO CONTINUE"
    addb    test_step, 1
    return

# Second step: as soon as the test button is down, clears the text layer, writes VIDEO RAM TEST
# and TESTING NOW and goes on.
func    video_ram_test_title
    enter
    getw    r3, irq_buttons
    btst    r3, 2
    bne     .L_EE24
    btst    r3, 31
    beq     .L_EE94
.L_EE24:
    addb    test_step, 1
    bl      clear_text_layer
    print   video_ram_test_text, 20, 5      # "VIDEO RAM TEST"
    print   testing_now_text_5, 15, 45      # "TESTING NOW"
.L_EE94:
    return

# Third step: tests the memories of the graphics board (test_memories), sets up the tile layers
# again (tilemap_show_crom_picture, send_layer_2), writes PRESS TEST BUTTON TO EXIT and goes on.
func    video_ram_test_step
    enter
    bl      test_memories
    bl      tilemap_show_crom_picture
    bl      send_layer_2
    print   press_test_button_to_text_4, 15, 45  # "PRESS TEST BUTTON TO EXIT"
    addb    test_step, 1
    return
