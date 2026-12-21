/* FUNC 0x17E2C 0x1B0 */
/* DATA 0x110EE4 */
# Input as text
#
# What is left of a debug display of a player's commands. Nothing calls either routine.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Switched off: a branch at the start jumps over all of it. It would write the 32 latest commands
# of the player, eight letters each from history_chars, into input_history_text. Nothing calls it.
func    input_history_to_text
    enter
    b       .L_17ED0
    addr    r16, input_history
    lbz     r3, 8(r14)
    mulli   r3, r3, 96
    add     r16, r16, r3
    addi    r17, r16, 32
    lhz     r18, 0x604C(r14)
    addi    r18, r18, -31
    lbz     r22, 8(r14)
    mulli   r22, r22, 30
    addi    r22, r22, 3
    li      r23, 10
    addr    r24, history_chars
.L_17E74:
    andi.   r18, r18, 0x1F
    slwi    r19, r18, 1
    lbzx    r20, r16, r18
    lhzx    r21, r17, r19
    addr    r10, input_history_text
    addi    r4, r10, -1
    li      r0, 8
    mtctr   r0
.L_17E98:
    cntlzw  r3, r20
    lis     r2, 0x8000
    srw     r2, r2, r3
    andc.   r20, r20, r2
    subfic  r3, r3, 32
    lbzx    r3, r3, r24
    stbu    r3, 1(r4)
    bdnzf   eq, .L_17E98
    li      r0, 0
    stb     r0, 1(r4)
    cmplwi  r23, 41
    addi    r23, r23, 1
    addi    r18, r18, 1
    blt-    .L_17E74
.L_17ED0:
    return

# What is left of a display of the input history: takes the newest value, its count and the
# characters that belong to it from their tables, but shows nothing. Nothing calls it.
func    input_history_rest
    enter
    stw     r14, 4(r1)
    stw     r15, 8(r1)
    getb    r3, last_player
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    cmplwi  r3, 1
    beq     .L_17F28
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
    li      r22, 44
    b       .L_17F2C
.L_17F28:
    li      r22, 2
.L_17F2C:
    addr    r16, input_history
    li      r25, 200
    lbz     r22, 8(r14)
    mulli   r3, r22, 96
    add     r16, r16, r3
    addi    r17, r16, 32
    lhz     r18, 0x604C(r14)
    li      r23, 44
    mulli   r22, r22, 42
    addi    r22, r22, 2
    lhz     r3, 0x6042(r14)
    cmplw   r18, r3
    beq     .L_17F70
    cmplwi  r22, 44
    beq     .L_17F70
    b       .L_17F70
.L_17F70:
    andi.   r18, r18, 0x1F
    slwi    r19, r18, 1
    lbzx    r20, r16, r18
    lhzx    r21, r17, r19
    rlwinm  r3, r20, 28, 0xF
    addis   r3, r3, history_stick_chars@ha
    addi    r3, r3, history_stick_chars@l
    lbz     r24, 0(r3)
    slwi.   r24, r24, 24
    addi    r24, r24, 514
    beq     .L_17F9C
.L_17F9C:
    rlwinm  r4, r20, 3, 0x78
    addis   r26, r4, history_button_chars-2@ha
    addi    r26, r26, history_button_chars-2@l
    li      r0, 4
    mtctr   r0
.L_17FB0:
    lhzu    r24, 2(r26)
    slwi.   r24, r24, 16
    addi    r24, r24, 514
    beq     .L_17FC0
.L_17FC0:
    bdnz    .L_17FB0
    lwz     r15, 8(r1)
    lwz     r14, 4(r1)
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by input_history_to_text.
entry   history_chars
    .byte   0, 80, 75, 71, 69, 31, 30, 28
    .byte   29

# Used by input_history_rest.
entry   history_stick_chars
    .byte   0, 13, 15, 0, 11, 23, 19, 0, 9, 21, 17, 0, 0, 0, 0, 0

entry   history_button_chars
    .byte   0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0
    .byte   5, 0, 0, 0, 0, 0, 0, 0, 3, 0, 5, 0, 0, 0, 0, 0
    .byte   3, 2, 0, 0, 0, 0, 0, 0, 3, 0, 3, 2, 0, 0, 0, 0
    .byte   5, 0, 3, 2, 0, 0, 0, 0, 3, 0, 5, 0, 3, 2, 0, 0
    .byte   7, 0, 0, 0, 0, 0, 0, 0, 3, 0, 7, 0, 0, 0, 0, 0
    .byte   5, 0, 7, 0, 0, 0, 0, 0, 3, 0, 5, 0, 7, 0, 0, 0
    .byte   3, 2, 7, 0, 0, 0, 0, 0, 3, 0, 3, 2, 7, 0, 0, 0
    .byte   5, 0, 3, 2, 7, 0, 0, 0, 3, 0, 5, 0, 3, 2, 7, 0
    .balign 4
