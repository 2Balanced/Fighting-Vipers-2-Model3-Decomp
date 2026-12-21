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
    addr    r3, D_87E28                     # "ERROR : (%02x)  "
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
    .4byte  D_87E39, D_87E50, D_87E64, D_87E80, D_87E98, D_87EB8
    .4byte  D_87ECC, D_87EE4, D_87EF8, D_87F20, D_87F38, D_87F44
    .4byte  D_87F50, D_87F68, D_87F7C, D_87F88, D_87F94, D_87FBC
    .4byte  D_87FE4, D_8800C, D_88038, D_88058, D_88080, D_880A4
    .4byte  D_880C8, D_880EC, D_88114
