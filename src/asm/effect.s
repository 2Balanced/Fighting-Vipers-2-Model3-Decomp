/* FUNC 0x1FDA4 0x398 */
/* DATA 0x114FE0 */
# Effects of the stages
#
# What moves in a stage apart from the fighters, and much of what flies off them, is one of 44
# effects, each in a file of its own in src/asm/effects. An effect has five routines: one for the
# start of the program, one for when a stage is set up, one to start afresh, one for each frame
# and one that draws. effect_list lists them, with the size of the effect's state and a mask that
# says in which pass it is drawn. The record of a stage holds the list of its effects. The task
# "effect" goes through that list and calls the routine that is due; the states lie one after
# another in its object, from 0x114 on.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Task "effect": makes effects_move its routine for each frame, notes that there is no stage yet
# (255 at 0x44) and calls the first routine of all 44 effects.
func    effect
    enter
    bl      save_regs
    push    r12
    addr    r3, effects_move
    stw     r3, 4(r12)
    li      r6, 255
    stb     r6, 0x44(r12)
    li      r4, 44
    addr    r5, effect_list
.L_1FDDC:
    lwz     r6, 0(r5)
    mtctr   r6
    push    r5, r4
    bctrl
    pop     r5, r4
    addi    r5, r5, 28
    addic.  r4, r4, -1
    bne-    .L_1FDDC
    pop     r12
    bl      restore_regs
    return

# Called when a stage is set up: clears the pointers to the effects' states, notes the stage's
# number at 0x44 and calls the second routine of each effect the stage has.
func    effects_init
    enter
    bl      save_regs
    push    r12
    getw    r12, effect_ptr
    addi    r16, r12, 68
    li      r3, 0
    li      r4, 50
    mtctr   r4
.L_1FE58:
    stwu    r3, 4(r16)
    bdnz    .L_1FE58
    getb    r6, stage_no
    andi.   r6, r6, 0x1F
    stb     r6, 0x44(r12)
    li      r7, 4
    bl      effects_call
    getw    r3, effect_ptr
    stw     r12, 0x110(r3)
    pop     r12
    bl      restore_regs
    return

# Starts the stage's effects afresh: calls the third routine of each one.
func    effects_restart
    enter
    bl      save_regs
    push    r12
    getw    r12, effect_ptr
    lbz     r6, 0x44(r12)
    cmpwi   r6, 255
    beq     .L_1FED4
    li      r7, 8
    bl      effects_call
.L_1FED4:
    pop     r12
    bl      restore_regs
    return

# Each frame: calls the fourth routine of each effect the stage has.
func    effects_move
    enter
    bl      save_regs
    push    r12
    bl      effects_may_run
    bne     .L_1FF34
    getb    r4, sko_state
    andis.  r0, r4, 0x1600
    bne     .L_1FF34
    lbz     r6, 0x44(r12)
    cmpwi   r6, 255
    beq     .L_1FF34
    li      r7, 12
    bl      effects_call
.L_1FF34:
    pop     r12
    bl      restore_regs
    return

# Draws the stage's effects: calls the fifth routine of each one whose mask has a bit of r3. Not
# while a menu or the replay's title covers the stage.
func    effects_draw
    enter
    bl      save_regs
    push    r12
    bl      effects_may_run
    bne     .L_1FFE4
    addr    r5, bookkeep
    lwz     r4, 0x28(r5)
    btst    r4, 4                           # EFFECT OFF
    bne     .L_1FFE4
    getw    r4, main_mode_mask
    andis.  r0, r4, 0xC00                   # SEL_INT, SEL_DSP
    bne     .L_1FFE4
    getw    r4, main_mode_mask
    andis.  r0, r4, 0x3000                  # ADV_INT, ADV_DSP
    beq     .L_1FFB4
    getw    r4, sub_mode_mask
    andis.  r0, r4, 0x3C00
    bne     .L_1FFE4
.L_1FFB4:
    getb    r4, sko_state
    andis.  r0, r4, 0x1600
    bne     .L_1FFE4
    getw    r12, effect_ptr
    mr      r19, r3
    lbz     r6, 0x44(r12)
    cmpwi   r6, 255
    beq     .L_1FFE4
    li      r7, 16
    bl      effects_call
.L_1FFE4:
    pop     r12
    bl      restore_regs
    return

# Says in cr0 whether the effects run. They do (equal, bne is not taken) in the main states ADV,
# GAME, CONTINUE, INTRUDE, ENDING, NAME and OVER, and in TEST while its sub-state (sub_mode) is
# above 32. In the others they rest.
func    effects_may_run
    getw    r16, main_mode_mask
    getb    r17, sub_mode
    andi.   r18, r16, 0xC00                 # TEST_INT, TEST_DSP
    cmpwi   cr1, r17, 32
    crandc  4*cr1+eq, 4*cr1+gt, 4*cr0+eq
    li32    r2, 0x33FF3000
    and.    r17, r2, r16
    crorc   4*cr0+eq, 4*cr1+eq, 4*cr0+eq
    blr

# Steps over the first r6 lists of effects from western_effects on and leaves the address of the
# next one in r9. Nothing calls it: each stage's record has a pointer to its list.
func    find_effect_list
    addr    r9, western_effects
    mr      r4, r6
entry   lbl_2003C
    cmpwi   r4, 0
    beq     .L_20064
    lbz     r3, 0(r9)
.L_20048:
    cmpwi   r3, 0
    beq     .L_20058
    lbzu    r3, 1(r9)
    b       .L_20048
.L_20058:
    addi    r9, r9, 1
    addi    r4, r4, -1
    b       lbl_2003C
entry   lbl_20064
.L_20064:
    blr

# Goes through the stage's list of effects (bytes at 0x20 of its record: number of the effect + 1,
# 0 at the end), keeps a pointer to each one's state in the list at 0x48 and calls the routine at
# r7 of the effect's row in effect_list, with r12 at its state. For drawing (r7 = 16) only those
# whose mask has a bit of r19.
func    effects_call
    enter
    addi    r8, r12, 72
    addi    r12, r12, 276
    getw    r9, cur_stage
    lwz     r9, 0x20(r9)
    lbz     r4, 0(r9)
.L_2008C:
    cmpwi   r4, 0
    beq     .L_2012C
    addi    r4, r4, -1
    slwi    r3, r4, 2
    stwx    r12, r3, r8
    addr    r5, effect_list
    li      r3, 28
    mullw   r17, r4, r3
    add     r5, r5, r17
    push    r5, r9, r8, r7
    push    r19
    lwz     r10, 0x18(r5)
    cmpwi   cr1, r7, 16
    and.    r10, r10, r19
    crnand  4*cr0+eq, 4*cr0+eq, 4*cr1+eq
    bne     .L_20100
    lwzx    r18, r7, r5
    pushm   16
    mtlr    r18
    blrl
    popm    16
.L_20100:
    pop     r19
    pop     r5, r9, r8, r7
    lwz     r17, 0x14(r5)
    add     r12, r12, r17
    lbzu    r4, 1(r9)
    b       .L_2008C
.L_2012C:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The 44 effects, one a line: the routines for the start of the program, for a new stage, for starting
# afresh, for each frame and for drawing; the bytes its state takes; and the pass it is drawn in: 1
# before the fighters, 4 and then 2 after them.
# Used by effect, effects_call.
entry   effect_list
    .4byte  fx00_setup, fx00_init, fx00_init, fx00_move, fx00_draw, 40, 1
    .4byte  fx01_setup, fx01_init, fx01_init, fx01_move, fx01_draw, 5888, 1
    .4byte  fx02_setup, fx02_init, fx02_init, fx02_move, fx02_draw, 48, 1
    .4byte  fx03_setup, fx03_init, fx03_init, fx03_move, fx03_draw, 400, 2
    .4byte  fx04_setup, fx04_init, fx04_init, fx04_move, fx04_draw, 1280, 2
    .4byte  fx05_setup, fx05_init, fx05_init, fx05_move, fx05_draw, 16, 1
    .4byte  fx06_setup, fx06_init, fx06_init, fx06_move, fx06_draw, 1920, 2
    .4byte  fx07_setup, fx07_init, fx07_init, fx07_move, fx07_draw, 24576, 1
    .4byte  fx08_setup, fx08_init, fx08_init, fx08_move, fx08_draw, 4224, 2
    .4byte  fx09_setup, fx09_init, fx09_init, fx09_move, fx09_draw, 256, 2
    .4byte  fx10_setup, fx10_init, fx10_init, fx10_move, fx10_draw, 256, 1
    .4byte  fx11_setup, fx11_init, fx11_init, fx11_move, fx11_draw, 64, 2
    .4byte  fx12_setup, fx12_init, fx12_init, fx12_move, fx12_draw, 80, 1
    .4byte  fx13_setup, fx13_init, fx13_init, fx13_move, fx13_draw, 1024, 1
    .4byte  fx14_setup, fx14_init, fx14_init, fx14_move, fx14_draw, 1024, 2
    .4byte  fx15_setup, fx15_init, fx15_init, fx15_move, fx15_draw, 1024, 2
    .4byte  fx16_setup, fx16_init, fx16_init, fx16_move, fx16_draw, 1024, 2
    .4byte  fx17_setup, fx17_init, fx17_init, fx17_move, fx17_draw, 1600, 1
    .4byte  fx18_setup, fx18_init, fx18_init, fx18_move, fx18_draw, 48, 1
    .4byte  fx19_setup, fx19_init, fx19_init, fx19_move, fx19_draw, 48, 1
    .4byte  fx20_setup, fx20_init, fx20_init, fx20_move, fx20_draw, 48, 2
    .4byte  fx21_setup, fx21_init, fx21_init, fx21_move, fx21_draw, 4, 2
    .4byte  fx22_setup, fx22_init, fx22_init, fx22_move, fx22_draw, 48, 4
    .4byte  fx23_setup, fx23_init, fx23_init, fx23_move, fx23_draw, 16, 2
    .4byte  fx24_setup, fx24_init, fx24_init, fx24_move, fx24_draw, 16, 2
    .4byte  fx25_setup, fx25_init, fx25_init, fx25_move, fx25_draw, 48, 2
    .4byte  fx26_setup, fx26_init, fx26_restart, fx26_move, fx26_draw, 1720, 2
    .4byte  fx27_setup, fx27_init, fx27_init, fx27_move, fx27_draw, 16, 1
    .4byte  fx28_setup, fx28_init, fx28_init, fx28_move, fx28_draw, 104, 2
    .4byte  fx29_setup, fx29_init, fx29_init, fx29_move, fx29_draw, 24, 4
    .4byte  fx30_setup, fx30_init, fx30_init, fx30_move, fx30_draw, 16, 2
    .4byte  fx31_setup, fx31_init, fx31_init, fx31_move, fx31_draw, 32, 4
    .4byte  fx32_setup, fx32_init, fx32_init, fx32_move, fx32_draw, 16, 2
    .4byte  fx33_setup, fx33_init, fx33_init, fx33_move, fx33_draw, 32, 2
    .4byte  fx34_setup, fx34_init, fx34_init, fx34_move, fx34_draw, 8448, 2
    .4byte  fx35_setup, fx35_init, fx35_restart, fx35_move, fx35_draw, 960, 2
    .4byte  fx36_setup, fx36_init, fx36_init, fx36_move, fx36_draw, 16, 2
    .4byte  fx37_setup, fx37_init, fx37_init, fx37_move, fx37_draw, 720, 2
    .4byte  fx38_setup, fx38_init, fx38_init, fx38_move, fx38_draw, 16, 2
    .4byte  fx39_setup, fx39_init, fx39_init, fx39_move, fx39_draw, 16, 2
    .4byte  fx40_setup, fx40_init, fx40_init, fx40_move, fx40_draw, 8, 2
    .4byte  fx41_setup, fx41_init, fx41_init, fx41_move, fx41_draw, 1600, 2
    .4byte  fx42_setup, fx42_init, fx42_init, fx42_move, fx42_draw, 16, 1
    .4byte  fx43_setup, fx43_init, fx43_init, fx43_move, fx43_draw, 8, 2
