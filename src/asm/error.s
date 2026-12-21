/* FUNC 0x3B44 0x110 */
/* DATA 0x1108E0 */
# The error screen
#
# fatal_error writes the number of the error on the screen, and for most errors blink_error then
# blinks a code on the board's LED for ever.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Blinks the code in r3 on the board's LED, for ever.
func    blink_error
    mfmsr   r5
    ori     r5, r5, 0x30
    mtmsr   r5
    isync
    nor     r3, r3, r3
    li      r5, 255
.L_3B5C:
    mftb    r4
    andis.  r4, r4, 0x40
    bne-    .L_3B5C
    putb    r5, SYS_LED
.L_3B70:
    mftb    r4
    andis.  r4, r4, 0x40
    beq-    .L_3B70
    putb    r3, SYS_LED
    b       .L_3B5C

# Shows a fatal error: writes ERROR and its number r4 (0 from 27 on) at column 4, row 30. Its
# text, from fatal_error_texts, should follow at column 18, but by a slip the routine gives
# draw_text the number 16 and not the register r16. Returns if the first byte of the entry is 1;
# otherwise the LED blinks the code r3 for ever.
func    fatal_error
    mfmsr   r17
    ori     r17, r17, 0x30
    mtmsr   r17
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    push    r30, r31, r3
    mflr    r31
    cmpwi   r4, 27
    blt     .L_3BC8
    li      r4, 0
.L_3BC8:
    addr    r16, fatal_error_texts
    slwi    r17, r4, 2
    lwzx    r16, r16, r17
    lbz     r30, 0(r16)
    addi    r16, r16, 1
    addi    r1, r1, -16
    addr    r3, error_text                  # "ERROR : (%02x)  "
    li      r5, 4
    li      r6, 30
    bl      print_int
    addi    r1, r1, 16
    addi    r1, r1, -16
    li      r3, 16
    addr    r4, text_layer
    li      r5, 18
    li      r6, 30
    li      r7, 0
    li      r8, 0
    bl      draw_text
    addi    r1, r1, 16
    cmpwi   r30, 1
    pop     r30, r31, r3
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    leave
    beqlr
    b       blink_error

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by fatal_error.
entry   fatal_error_texts
    .4byte  unknown_error_code_text, reset_exception_text, machine_check_exception_text
    .4byte  data_access_exception_text, instruction_access_text, external_interrupt_text
    .4byte  alignment_exception_text, program_exception_text, floating_point_text
    .4byte  decrementer_interrupt_text, reserved_text, reserved_text_2, system_call_exception_text
    .4byte  trace_exception_text, reserved_text_3, reserved_text_4, instruction_translation_text
    .4byte  data_load_translation_text, data_store_translation_text, instruction_address_text
    .4byte  system_management_text, mercury_asic_has_a_text, venus_asic_has_a_text
    .4byte  earth_asic_has_a_text, mars_asic_has_a_text, jupiter_asic_has_a_text
    .4byte  video_board_abnormal_text
