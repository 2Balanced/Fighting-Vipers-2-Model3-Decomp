/* FUNC 0x21A78 0x26F0 */
/* DATA 0x120DA0 */
# Parts of the figures
#
# Models whose points the program computes itself, and what swings on a fighter. The first half is
# about the RAM objects: copies of models in polygon RAM, with points and normals worked out anew
# every frame. Such are the joints between two parts of the body, whose points follow both,
# surfaces that mirror, and models whose texture moves. The second half is "osage": hair, ribbons
# and other things that swing. They are chains of pieces that fall, are blown by the wind and are
# held off the body by a few simple solids, balls and cylinders. In between are helpers that turn
# a matrix into a direction.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Starts the task efc_snd: from the next frame on it runs effect_snd_step.
func    efc_snd
    enter
    lis     r0, effect_snd_step@ha
    addic   r0, r0, effect_snd_step@l
    stw     r0, 4(r12)
    return

# Calls three routines that are empty, in the test mode and in a fight, but not while a round is
# introduced (ROUND_MASK_INT, ROUND_MASK_DSP, ROUND_INT, ROUND_DSP).
func    effect_snd_step
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_21AD8
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_21AE4
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0xAC00
    bne     .L_21AE4
.L_21AD8:
    bl      part_empty
    bl      part_empty2
    bl      part_empty3
.L_21AE4:
    bl      restore_regs
    return

# Does nothing. effect_snd_step calls it.
func    part_empty
    enter
    return

# Does nothing. effect_snd_step calls it.
func    part_empty2
    enter
    return

# Does nothing. effect_snd_step calls it.
func    part_empty3
    enter
    return

# What is left of a debug display: does nothing, whether the switch for debug displays is on or
# not.
func    debug_display_noop
    getw    r3, debug_switches
    btst    r3, 22                          # debug displays
    beqlr
    enter
    stw     r11, 4(r1)
    stw     r3, 8(r1)
    stw     r4, 0xC(r1)
    lwz     r4, 0xC(r1)
    lwz     r3, 8(r1)
    lwz     r11, 4(r1)
    return
    .ifdef FVIPERS2O
    .space  24
    .else
    .space  16
    .endif

# Empties the list of RAM objects. In the graphics board's polygon RAM they go from word 0x800 on.
func    ramobj_reset
    enter
    li      r3, 0x800
    putw    r3, ramobj_polygon_next
    bl      ramobj_clear_list
    return

# Loads model r4 as a RAM object into the record at r3; r5 is free memory. The polygons are copied
# there from bank 1 of the CROM, the points behind them from bank 3, and behind these the normals
# of the points are computed. Returns the next free address. If there is no such model the record
# stays empty (halfword 0x28 is 0).
func    ramobj_load
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    push    r18, r19, r20, r21
    mr      r16, r3
    mr      r21, r5
    li      r2, 0
    sth     r2, 0x28(r16)
    li32    r17, CROM_RAMOBJ_POINTS
    slwi    r0, r4, 2
    lwzx    r17, r17, r0
    or.     r17, r17, r17
    beq     .L_21D30
    sth     r4, 0x2C(r16)
    bl      ramobj_load_header
    or.     r3, r3, r3
    beq     .L_21D30
    lhz     r2, 0(r17)
    sth     r2, 0x2E(r16)
    lhz     r2, 2(r17)
    sth     r2, 0x2A(r16)
    lwz     r2, 4(r17)
    stw     r2, 0x3C(r16)
    lwz     r0, 8(r17)
    stw     r0, 0x44(r16)
    lwz     r0, 0xC(r17)
    stw     r0, 0x48(r16)
    lhz     r2, 0x18(r17)
    sth     r2, 0x88(r16)
    lhz     r2, 0x1A(r17)
    sth     r2, 0x8A(r16)
    lwz     r2, 0x10(r17)
    stw     r2, 0x8C(r16)
    lwz     r2, 0x14(r17)
    stw     r2, 0x90(r16)
    lwz     r2, 0x1C(r17)
    stw     r2, 0x94(r16)
    stw     r17, 0x54(r16)
    lhz     r19, 0x28(r16)
    li      r2, 0x7FFF
    lwz     r6, 0x24(r16)
    rlwimi  r6, r2, 0, 0xFFFF
    stw     r6, 0x24(r16)
    mr      r18, r21
    stw     r18, 0x34(r16)
    li      r3, 1
    bl      crom_bank
    mr      r3, r18
    lwz     r4, 0x30(r16)
    mr      r5, r19
    bl      copy_word_block
    li      r3, 3
    bl      crom_bank
    slwi    r2, r19, 2
    add     r18, r18, r2
    stw     r18, 0x40(r16)
    mr      r3, r18
    lwz     r4, 0x3C(r16)
    lhz     r5, 0x2A(r16)
    or.     r5, r5, r5
    beq     .L_21D30
    mulli   r5, r5, 6
    slwi    r0, r5, 2
    add     r18, r18, r0
    bl      copy_word_block
    mr      r21, r18
    lwz     r3, 0x40(r16)
    lwz     r4, 0x44(r16)
    addr    r5, face_normals
    bl      mesh_face_normals
    addr    r3, face_normals
    lwz     r4, 0x48(r16)
    mr      r5, r21
    bl      mesh_point_normals
    stw     r21, 0x50(r16)
    lhz     r5, 0x2A(r16)
    mulli   r5, r5, 12
    add     r21, r21, r5
.L_21D30:
    mr      r3, r21
    pop     r18, r19, r20, r21
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Fills the record at r3 with the head of model r4 from the CROM: ten words to 0x00 to 0x24 with
# their bytes turned round, the number of words its polygons have to 0x28, their address to 0x30.
# Returns 0 if there is no such model, otherwise -1.
func    ramobj_load_header
    mr      r9, r3
    li32    r5, CROM_MODEL_DATA
    lis     r6, 0xFF00
    slwi    r7, r4, 3
    lwzx    r3, r5, r7
    sth     r3, 0x28(r9)
    or.     r3, r3, r3
    beq     .L_21DD8
    addi    r7, r7, 4
    lwzx    r2, r5, r7
    stw     r2, 0x30(r9)
    li32    r7, CROM_MODEL_FILES
    li32    r5, CROM_MODEL_NODES
    slwi    r2, r4, 2
    lwzx    r6, r5, r2
    add     r6, r6, r7
    li      r0, 10
    mtctr   r0
    addi    r3, r9, -4
    li      r10, 0
.L_21DC4:
    lwbrx   r2, r10, r6
    addi    r10, r10, 4
    stwu    r2, 4(r3)
    bdnz    .L_21DC4
    li      r3, -1
.L_21DD8:
    blr

# Starts the task ramobj: nothing is on the lists yet, and from the next frame on it runs
# ramobj_step.
func    ramobj
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    bl      ramobj_clear_list
    addr    r3, ramobj_dma_list
    addr    r4, ramobj_dma_end
    stw     r3, 0(r4)
    addr    r3, ramobj_step
    stw     r3, 4(r12)
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Each frame: writes every RAM object on the list anew, with the routine for its kind (halfword
# 0x2E, ramobj_put_routines), and puts it on the list for the DMA. Then empties the list of
# objects and starts the DMA.
func    ramobj_step
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    li      r3, 0x800
    putw    r3, ramobj_polygon_next
    addr    r18, ramobj_list-4
    li      r0, 256
    mtctr   r0
.L_21E74:
    lwzu    r16, 4(r18)
    or.     r16, r16, r16
    blt     .L_21EAC
    mr      r3, r16
    lhz     r2, 0x2E(r16)
    slwi    r2, r2, 2
    addr    r10, ramobj_put_routines
    lwzx    r10, r10, r2
    mtctr   r10
    bctrl
    mr      r3, r16
    bl      ramobj_add_dma
    bdnz    .L_21E74
.L_21EAC:
    bl      ramobj_clear_list
    bl      ramobj_start_dma
    addr    r3, ramobj_dma_list
    addr    r4, ramobj_dma_end
    stw     r3, 0(r4)
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Sends the RAM objects to the graphics board: waits (wait_frame_part), ends the list for the DMA
# with the words 0x98080000 and 1 and starts it. Not when the list is empty, nor while bit 1 of
# the task's flags is set (ramobj_disable in the debug window RAMOBJ_TEST).
func    ramobj_start_dma
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    lwz     r3, 0(r12)
    btst    r3, 1
    bne     .L_21F5C
    bl      wait_frame_part
    addr    r17, ramobj_dma_end
    lwz     r16, 0(r17)
    addr    r2, ramobj_dma_list
    cmpw    r16, r2
    beq     .L_21F5C
    mr      r3, r16
    mr      r4, r17
    lis     r5, 0x9808
    li      r6, 1
    li      r10, 0
    stwbrx  r5, r10, r3
    li      r10, 4
    stwbrx  r6, r10, r3
    addr    r3, ramobj_dma_list
    bl      dma_run
.L_21F5C:
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return
    .space  4

# Puts a RAM object on the list for the DMA. Three words, their bytes turned round: 4 times its
# number of words (0x28) with 0xC0000000 added, its address in RAM (0x34), and the target
# 0x98000000 + 4 times ramobj_polygon_next, the next free word of the polygon RAM, which moves on.
# The object keeps the target at 0x4C and in the low 24 bits of 0x1C.
func    ramobj_add_dma
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    mr      r16, r3
    addr    r4, ramobj_dma_end
    lwz     r3, 0(r4)
    lhz     r5, 0x28(r16)
    lwz     r6, 0x34(r16)
    getw    r7, ramobj_polygon_next
    stw     r7, 0x4C(r16)
    add     r10, r7, r5
    putw    r10, ramobj_polygon_next
    lwz     r2, 0x1C(r16)
    rlwimi  r2, r7, 0, 0xFFFFFF
    stw     r2, 0x1C(r16)
    lis     r2, 0xC000
    slwi    r5, r5, 2
    add     r5, r5, r2
    lis     r2, 0x9800
    slwi    r7, r7, 2
    add     r7, r7, r2
    li      r10, 0
    stwbrx  r5, r10, r3
    li      r10, 4
    stwbrx  r6, r10, r3
    li      r10, 8
    stwbrx  r7, r10, r3
    addi    r3, r3, 12
    stw     r3, 0(r4)
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Empties the list of RAM objects: its end mark -1 goes to the start, and ramobj_list_end points
# there.
func    ramobj_clear_list
    li      r5, -1
    addr    r3, ramobj_list
    stw     r5, 0(r3)
    addr    r4, ramobj_list_end
    stw     r3, 0(r4)
    blr
    .space  16

# Kind 0 of the RAM objects: points that move freely. Computes the normals of the polygons and
# points (mesh_face_normals, mesh_point_normals) and writes both in the form the graphics board
# reads: 28 bytes for the head of a polygon with its normal, then 16 for each point with x, y and
# z in the upper 24 bits of three words and its normal in the lower 8.
func    ramobj_put_points_normals
    mflr    r2
    bl      save_regs
    mr      r16, r3
    lhz     r3, 0x28(r16)
    or.     r3, r3, r3
    beq     .L_221EC
    lwz     r3, 0x40(r16)
    lwz     r4, 0x44(r16)
    addr    r5, face_normals
    bl      mesh_face_normals
    addr    r3, face_normals
    lwz     r4, 0x48(r16)
    lwz     r5, 0x50(r16)
    bl      mesh_point_normals
    getf    f13, ramobj_put_points_normals_524288  # 524288.0
    getf    f14, ramobj_put_points_normals_256  # 256.0
    getf    f15, ramobj_put_points_normals_127  # 127.0
    getf    f16, ramobj_put_points_normals_2p30  # 1.0737418e+09
    lfs     f17, FLT_0(0)
    lwz     r7, 0x34(r16)
    addr    r8, face_normals-4
    lwz     r18, 0x40(r16)
    lwz     r19, 0x44(r16)
    addi    r19, r19, -2
    lwz     r17, 0x50(r16)
    li      r26, 0
    li      r27, 4
    li      r28, 8
    li      r29, 12
.L_220F0:
    lhau    r9, 2(r19)
    or.     r9, r9, r9
    blt     .L_221EC
    beq-    .L_220F0
    mtctr   r9
    lfsu    f7, 4(r8)
    lfsu    f8, 4(r8)
    lfsu    f9, 4(r8)
    fmadds  f7, f7, f16, f17
    fmadds  f8, f8, f16, f17
    fmadds  f9, f9, f16, f17
    addi    r1, r1, -48
    fctiwz  f7, f7
    stfd    f7, 0(r1)
    fctiwz  f8, f8
    fctiwz  f9, f9
    stfd    f8, 8(r1)
    stfd    f9, 0x10(r1)
    lwz     r20, 4(r1)
    lwz     r21, 0xC(r1)
    lwz     r22, 0x14(r1)
    addi    r1, r1, 48
    lwbrx   r3, r27, r7
    lwbrx   r4, r28, r7
    lwbrx   r5, r29, r7
    rlwimi  r20, r3, 0, 0xFF
    rlwimi  r21, r4, 0, 0xFF
    rlwimi  r22, r5, 0, 0xFF
    stwbrx  r20, r27, r7
    stwbrx  r21, r28, r7
    stwbrx  r22, r29, r7
    addi    r7, r7, 28
.L_22170:
    lhzu    r9, 2(r19)
    mulli   r9, r9, 12
    add     r10, r9, r18
    lfs     f1, 0(r10)
    lfs     f2, 4(r10)
    lfs     f3, 8(r10)
    add     r10, r9, r17
    lwz     r20, 0(r10)
    lwz     r21, 4(r10)
    lwz     r22, 8(r10)
    fmadds  f1, f1, f13, f14
    fmadds  f2, f2, f13, f14
    fmadds  f3, f3, f13, f14
    fctiwz  f1, f1
    fctiwz  f2, f2
    fctiwz  f3, f3
    stfiwx  f1, r26, r7
    stfiwx  f2, r27, r7
    stfiwx  f3, r28, r7
    lwzx    r3, r26, r7
    lwzx    r4, r27, r7
    lwzx    r5, r28, r7
    rlwimi  r3, r20, 0, 0xFF
    rlwimi  r4, r21, 0, 0xFF
    rlwimi  r5, r22, 0, 0xFF
    stwbrx  r3, r26, r7
    stwbrx  r4, r27, r7
    stwbrx  r5, r28, r7
    addi    r7, r7, 16
    bdnz    .L_22170
    b       .L_220F0
.L_221EC:
    bl      restore_regs
    mtlr    r2
    blr
    .space  8

# Computes the normals of a model's polygons, with length 1, from the first three points of each.
# r3 = the points, r4 = for each polygon the number of its points and which ones they are (a
# negative number ends the list), r5 = where the normals go, three floats each.
func    mesh_face_normals
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    mr      r17, r4
    mr      r18, r3
    addi    r5, r5, -4
.L_22224:
    lha     r9, 0(r17)
    or.     r9, r9, r9
    blt     .L_222E4
    beq-    .L_22224
    lhz     r10, 6(r17)
    mulli   r10, r10, 12
    add     r10, r10, r18
    lfs     f1, 0(r10)
    lfs     f2, 4(r10)
    lfs     f3, 8(r10)
    lhz     r10, 4(r17)
    mulli   r10, r10, 12
    add     r10, r10, r18
    lfs     f4, 0(r10)
    lfs     f5, 4(r10)
    lfs     f6, 8(r10)
    lhz     r10, 2(r17)
    mulli   r10, r10, 12
    add     r10, r10, r18
    lfs     f7, 0(r10)
    lfs     f8, 4(r10)
    lfs     f9, 8(r10)
    fsubs   f4, f4, f1
    fsubs   f5, f5, f2
    fsubs   f6, f6, f3
    fsubs   f1, f7, f1
    fsubs   f2, f8, f2
    fsubs   f3, f9, f3
    fmuls   f7, f6, f2
    fmsubs  f7, f5, f3, f7
    fmuls   f8, f4, f3
    fmsubs  f8, f6, f1, f8
    fmuls   f9, f5, f1
    fmsubs  f9, f4, f2, f9
    fmuls   f1, f7, f7
    fmadds  f1, f8, f8, f1
    fmadds  f1, f9, f9, f1
    bl      inv_sqrt
    fmuls   f7, f7, f2
    fmuls   f8, f8, f2
    fmuls   f9, f9, f2
    stfsu   f7, 4(r5)
    stfsu   f8, 4(r5)
    stfsu   f9, 4(r5)
    slwi    r9, r9, 1
    addi    r9, r9, 2
    add     r17, r17, r9
    b       .L_22224
.L_222E4:
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Computes the normals of a model's points: the list at r4 has for each point the number of
# polygons it belongs to and which ones they are, and their normals, from r3, are added up and
# brought to length 127. Three whole numbers for each point go to r5. A negative number ends the
# list.
func    mesh_point_normals
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    pushf   f12, f13, f14, f15
    getf    f15, mesh_point_normals_127     # 127.0
    addi    r5, r5, -4
    addi    r4, r4, -2
.L_22340:
    lhau    r10, 2(r4)
    or.     r10, r10, r10
    blt     .L_223D4
    beq     .L_223A8
    lfs     f12, FLT_0(0)
    fmr     f13, f12
    fmr     f14, f12
    mtctr   r10
.L_22360:
    lhzu    r10, 2(r4)
    mulli   r10, r10, 12
    add     r10, r10, r3
    lfs     f1, 0(r10)
    lfs     f2, 4(r10)
    lfs     f3, 8(r10)
    fadds   f12, f12, f1
    fadds   f13, f13, f2
    fadds   f14, f14, f3
    bdnz    .L_22360
    fmuls   f1, f12, f12
    fmadds  f1, f13, f13, f1
    fmadds  f1, f14, f14, f1
    bl      inv_sqrt
    fmuls   f2, f2, f15
    fmuls   f12, f12, f2
    fmuls   f13, f13, f2
    fmuls   f14, f14, f2
.L_223A8:
    fctiwz  f12, f12
    fctiwz  f13, f13
    fctiwz  f14, f14
    li      r2, 4
    stfiwx  f12, r2, r5
    li      r2, 8
    stfiwx  f13, r2, r5
    li      r2, 12
    stfiwx  f14, r2, r5
    addi    r5, r5, 12
    b       .L_22340
.L_223D4:
    popf    f12, f13, f14, f15
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return
    .space  24

# 1 / the square root of f1, in f2, but 0 if f1 is 0. Runs into inv_sqrt for the rest. Nothing
# calls it.
func    inv_sqrt_safe
    lfs     f2, FLT_0(0)
    fcmpu   cr0, f1, f2
    bne     inv_sqrt
    blr
    .space  16

# 1 / the square root of f1, in f2: the processor's estimate, made better in two steps.
func    inv_sqrt
    lfs     f3, FLT_HALF(0)
    getf    f4, inv_sqrt_3                  # 3.0
    frsqrte f2, f1
    fmuls   f0, f2, f2
    fmuls   f2, f2, f3
    fnmsubs f0, f1, f0, f4
    fmuls   f2, f2, f0
    fmuls   f0, f2, f2
    fmuls   f2, f2, f3
    fnmsubs f0, f1, f0, f4
    fmuls   f2, f2, f0
    blr

# Brings the point f1 to f3 through the current matrix and stores it at r3.
func    transform_point_store
    enter
    stw     r16, 4(r1)
    mr      r16, r3
    bl      mtx_mul_point
    stfs    f1, 0(r16)
    stfs    f2, 4(r16)
    stfs    f3, 8(r16)
    lwz     r16, 4(r1)
    return
    .space  20

# Puts the RAM object r3 on the list for this frame, unless it has no polygons (halfword 0x28 is
# 0), and sets the end mark -1 behind it.
func    ramobj_add
    lhz     r10, 0x28(r3)
    or.     r10, r10, r10
    beq     .L_224E8
    addr    r5, ramobj_list_end
    lwz     r4, 0(r5)
    stw     r3, 0(r4)
    li      r6, -1
    stwu    r6, 4(r4)
    stw     r4, 0(r5)
.L_224E8:
    blr

# Loads the polygons' colour table in the board's memory (0x98001000): places 0 to 3 get the two
# colours of each fighter's costume, place 16 the colour of the shadows in this stage. While the
# game is stopped the table is sent as it is, so that the debug window SHADOW_COLOR can change it.
func    load_colors
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_22570
    addr    r18, polygon_colors
    getw    r3, player0_ptr
    bl      get_costume_colors
    lwz     r4, 0(r3)
    lwz     r5, 4(r3)
    stw     r4, 0(r18)
    stw     r5, 4(r18)
    getw    r3, player1_ptr
    bl      get_costume_colors
    lwz     r4, 0(r3)
    lwz     r5, 4(r3)
    stw     r4, 8(r18)
    stw     r5, 0xC(r18)
    getb    r3, stage_no
    slwi    r3, r3, 2
    addr    r4, shadow_colors
    lwzx    r3, r3, r4
    stw     r3, 0x40(r18)
.L_22570:
    li32    r3, 0x98001000
    addr    r4, polygon_colors
    li      r5, 32
    ccall   dma_copy_and_wait
    lis     r3, 0x2000
    putw    r3, pmg_color_table
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Returns the address of the two colours of a fighter's costume: r3 is the fighter's record, 0xB8
# the fighter, 0xB9 the costume.
func    get_costume_colors
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    mr      r18, r3
    addr    r3, chara_records
    lbz     r4, 0xB8(r18)
    slwi    r4, r4, 2
    lwzx    r3, r3, r4
    lwz     r3, 0x74(r3)
    lbz     r4, 0xB9(r18)
    slwi    r4, r4, 3
    add     r3, r3, r4
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return
    .space  12

# Starts the joints of player 1, the models between two parts of the body: loads them (memory from
# joint_memory_1 on) and runs joint_step_p1 each frame.
func    joint_pol0
    addr    r3, joint_step_p1
    stw     r3, 4(r12)
    getw    r14, player0_ptr
    addr    r3, joint_memory_1
    b       joint_load

# The same for player 2: memory from joint_memory_2 on, joint_step_p2.
func    joint_pol1
    addr    r3, joint_step_p2
    stw     r3, 4(r12)
    getw    r14, player1_ptr
    addr    r3, joint_memory_2
    b       joint_load

# Loads the joints of the fighter r14 into the memory from r3 on: 11 for the upper and 10 for the
# lower body, first those with the armour, then those without. The numbers of the models are in
# the fighter's two lists of models (chara_records), with armour and without: from 0x60 on for the
# upper body, from 0x8C on for the lower.
func    joint_load
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    push    r19, r20, r21, r22
    push    r23
    mr      r23, r3
    lbz     r3, 0xB8(r14)
    slwi    r3, r3, 2
    addr    r2, chara_records
    lwzx    r17, r3, r2
    lwz     r18, 0(r17)
    addi    r18, r18, 96
    lbz     r4, 8(r14)
    slwi    r4, r4, 5
    addr    r16, joint_lists
    add     r16, r16, r4
    lwz     r19, 0(r16)
    lwz     r20, 4(r16)
    lwz     r21, 0x18(r16)
    lwz     r22, 0x1C(r16)
    mr      r3, r19
    bl      joint_clear_list
    mr      r3, r20
    bl      joint_clear_list
    mr      r3, r21
    bl      joint_clear_list
    mr      r3, r22
    bl      joint_clear_list
    mr      r3, r19
    li      r4, 11
    addi    r5, r18, -4
    mr      r6, r23
    bl      joint_load_list
    mr      r23, r3
    mr      r3, r20
    li      r4, 10
    addi    r5, r18, 40
    mr      r6, r23
    bl      joint_load_list
    mr      r23, r3
    lwz     r18, 0xC(r17)
    addi    r18, r18, 96
    mr      r3, r21
    li      r4, 11
    addi    r5, r18, -4
    mr      r6, r23
    bl      joint_load_list
    mr      r23, r3
    mr      r3, r22
    li      r4, 10
    addi    r5, r18, 40
    mr      r6, r23
    bl      joint_load_list
    mr      r23, r3
    pop     r23
    pop     r19, r20, r21, r22
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Empties a list of 16 joints at r3: none of them has polygons (halfword 0x28 is 0).
func    joint_clear_list
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    li      r4, 0
    li      r0, 16
    mtctr   r0
.L_227C0:
    sth     r4, 0x28(r3)
    addi    r3, r3, 160
    bdnz    .L_227C0
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Loads r4 joints into the records from r3 on. r5 = the numbers of their models, where a negative
# one leaves the record as it is, r6 = free memory. Returns the next free address.
func    joint_load_list
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r18, 0xC(r1)
    push    r17
    mr      r17, r6
    mr      r16, r3
    mr      r18, r5
    mtctr   r4
.L_22820:
    lwzu    r4, 4(r18)
    or.     r4, r4, r4
    blt     .L_2283C
    mr      r3, r16
    mr      r5, r17
    bl      ramobj_load
    mr      r17, r3
.L_2283C:
    addi    r16, r16, 160
    bdnz    .L_22820
    mr      r3, r17
    pop     r17
    lwz     r18, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return
    .space  16

# Each frame: computes the joints of player 1, if the fighter or the replay is there (bit 0 of
# their flags).
func    joint_step_p1
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    getw    r14, player0_ptr
    getw    r4, replay_ptr
    lwz     r3, 0(r14)
    lwz     r4, 0(r4)
    or      r3, r3, r4
    btst    r3, 0
    beq     .L_228D8
    bl      joint_get_lists
    mr      r3, r16
    li      r4, 11
    bl      joint_move_list
    mr      r3, r17
    li      r4, 10
    bl      joint_move_list
.L_228D8:
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Each frame: computes the joints of player 2, if the fighter or the replay is there (bit 0 of
# their flags).
func    joint_step_p2
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    getw    r14, player1_ptr
    getw    r4, replay_ptr
    lwz     r3, 0(r14)
    lwz     r4, 0(r4)
    or      r3, r3, r4
    btst    r3, 0
    beq     .L_2294C
    bl      joint_get_lists
    mr      r3, r16
    li      r4, 11
    bl      joint_move_list
    mr      r3, r17
    li      r4, 10
    bl      joint_move_list
.L_2294C:
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return
    .space  24

# Computes r4 joints of the fighter r14 from the records at r3 on, except those without polygons.
func    joint_move_list
    mflr    r2
    bl      save_regs
    mr      r16, r14
    mr      r17, r3
    mr      r19, r4
    bl      mtx_push
    mtctr   r19
.L_2299C:
    lhz     r3, 0x28(r17)
    or.     r3, r3, r3
    beq     .L_229C4
    lhz     r5, 0x88(r17)
    lhz     r6, 0x8A(r17)
    lwz     r7, 0x8C(r17)
    lwz     r8, 0x90(r17)
    mr      r3, r16
    mr      r4, r17
    bl      joint_move
.L_229C4:
    addi    r17, r17, 160
    bdnz    .L_2299C
    bl      mtx_pop
    bl      restore_regs
    mtlr    r2
    blr
    .space  4

# Computes one joint, the record r4, between two parts of the body of the fighter r3. The points
# in the list r7 stay with the first part, those in the list r8 go with the second: they are
# brought from its matrix (0x6338 + r6) into the first one's (0x6338 + r5), and their normals as
# well. The object then goes on the list of RAM objects.
func    joint_move
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    mr      r25, r3
    mr      r16, r4
    addi    r28, r5, 0x6338
    addi    r29, r6, 0x6338
    mr      r21, r7
    mr      r22, r8
    lhz     r3, 0x28(r16)
    or.     r3, r3, r3
    beq     .L_22B2C
    lwz     r17, 0x3C(r16)
    lwz     r18, 0x40(r16)
    lwz     r19, 0x94(r16)
    lwz     r20, 0x50(r16)
    mr      r26, r21
    lhz     r3, 0(r21)
    or.     r3, r3, r3
    beq     .L_22A90
    mtctr   r3
.L_22A44:
    lhzu    r30, 2(r21)
    mulli   r30, r30, 12
    add     r4, r17, r30
    lfs     f1, 0(r4)
    lfs     f2, 4(r4)
    lfs     f3, 8(r4)
    add     r4, r19, r30
    lfs     f12, 0(r4)
    lfs     f13, 4(r4)
    lfs     f14, 8(r4)
    add     r5, r18, r30
    stfs    f1, 0(r5)
    stfs    f2, 4(r5)
    stfs    f3, 8(r5)
    add     r5, r20, r30
    stfs    f12, 0(r5)
    stfs    f13, 4(r5)
    stfs    f14, 8(r5)
    bdnz    .L_22A44
.L_22A90:
    add     r3, r25, r28
    bl      mtx_load
    bl      mtx_invert
    add     r3, r25, r29
    bl      mtx_mul
    mr      r26, r22
    lhz     r3, 0(r22)
    or.     r3, r3, r3
    beq     .L_22B2C
    mtctr   r3
.L_22AB8:
    lhzu    r30, 2(r22)
    mulli   r30, r30, 12
    add     r4, r17, r30
    lfs     f1, 0(r4)
    lfs     f2, 4(r4)
    lfs     f3, 8(r4)
    add     r4, r19, r30
    lfs     f12, 0(r4)
    lfs     f13, 4(r4)
    lfs     f14, 8(r4)
    bl      mtx_mul_point
    fmr     f15, f1
    fmr     f16, f2
    fmr     f17, f3
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_vec
    add     r5, r18, r30
    stfs    f15, 0(r5)
    stfs    f16, 4(r5)
    stfs    f17, 8(r5)
    add     r5, r20, r30
    stfs    f1, 0(r5)
    stfs    f2, 4(r5)
    stfs    f3, 8(r5)
    bdnz    .L_22AB8
    mr      r3, r16
    bl      ramobj_add
.L_22B2C:
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Draws the joints of the fighter r14: the 11 of the upper and the 10 of the lower body.
func    joint_draw
    mflr    r2
    bl      save_regs
    bl      joint_get_lists
    mr      r3, r16
    li      r4, 11
    bl      joint_draw_list
    mr      r3, r17
    li      r4, 10
    bl      joint_draw_list
    bl      restore_regs
    mtlr    r2
    blr

# Draws r4 joints from the records at r3 on, as far as they have polygons, each with the matrix of
# its first part (offset at 0x88) and with the player's own textures: for player 2 they lie 8
# times 32 lines further down. Not while bit 1 of the task ramobj's flags is set (ramobj_disable).
func    joint_draw_list
    mflr    r2
    bl      save_regs
    mr      r16, r3
    mr      r17, r4
    getw    r3, ramobj_ptr
    lwz     r3, 0(r3)
    btst    r3, 1
    bne     .L_22C38
    bl      mtx_push
    lbz     r19, 8(r14)
    slwi    r19, r19, 3
    mtctr   r17
.L_22BB0:
    lhz     r3, 0x88(r16)
    add     r3, r3, r14
    addi    r3, r3, 0x6338
    bl      mtx_load
    lhz     r3, 0x28(r16)
    or.     r3, r3, r3
    beq     .L_22C2C
    li      r3, 0
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r19, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r3, 8(r1)
    stw     r4, 0xC(r1)
    addi    r3, r16, 0
    bl      pmg_draw_node_matrix
    lwz     r4, 0xC(r1)
    lwz     r3, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    leave
.L_22C2C:
    addi    r16, r16, 160
    bdnz    .L_22BB0
    bl      mtx_pop
.L_22C38:
    bl      restore_regs
    mtlr    r2
    blr

# Returns the two lists of joints of the fighter r14, r16 for the upper and r17 for the lower
# body: those with or without armour, by bits 2 and 3 of 0xF44.
func    joint_get_lists
    lbz     r17, 8(r14)
    slwi    r17, r17, 5
    lwz     r16, 0xF44(r14)
    rlwinm  r16, r16, 1, 0x18
    addr    r2, joint_lists
    add     r2, r2, r16
    add     r2, r2, r17
    lwz     r16, 0(r2)
    lwz     r17, 4(r2)
    blr
    .space  16

# Kind 1 of the RAM objects: like kind 0, but the normals of the points are there already (0x50 of
# the record). Those of the polygons come from the first three points of each.
func    ramobj_put_points
    mflr    r2
    bl      save_regs
    mr      r16, r3
    lhz     r3, 0x28(r16)
    or.     r3, r3, r3
    beq     .L_22E30
    getf    f13, ramobj_put_points_524287   # 524287.0
    getf    f14, ramobj_put_points_256      # 256.0
    getf    f15, ramobj_put_points_127      # 127.0
    getf    f16, ramobj_put_points_2p30     # 1.0737418e+09
    lfs     f17, FLT_0(0)
    lwz     r26, 0x34(r16)
    mr      r7, r26
    addr    r8, face_normals-4
    lwz     r18, 0x40(r16)
    lwz     r19, 0x44(r16)
    addi    r19, r19, -2
    lwz     r17, 0x50(r16)
    li      r29, 0
    li      r30, 4
    li      r31, 8
    addi    r1, r1, -48
.L_22CEC:
    lhau    r9, 2(r19)
    or.     r9, r9, r9
    blt     .L_22E2C
    beq-    .L_22CEC
    mtctr   r9
    addi    r7, r26, 28
    addr    r25, point_buffer-4
    addi    r1, r1, -48
    addi    r8, r1, 12
.L_22D14:
    lhzu    r9, 2(r19)
    mulli   r9, r9, 12
    add     r10, r9, r18
    lfs     f1, 0(r10)
    lfs     f2, 4(r10)
    lfs     f3, 8(r10)
    add     r10, r9, r17
    lfs     f4, 0(r10)
    lfs     f5, 4(r10)
    lfs     f6, 8(r10)
    stfsu   f1, 4(r25)
    stfsu   f2, 4(r25)
    stfsu   f3, 4(r25)
    bl      ramobj_put_point
    bdnz    .L_22D14
    addr    r10, point_buffer-4
    lfsu    f7, 4(r10)
    lfsu    f8, 4(r10)
    lfsu    f9, 4(r10)
    lfsu    f4, 4(r10)
    lfsu    f5, 4(r10)
    lfsu    f6, 4(r10)
    lfsu    f1, 4(r10)
    lfsu    f2, 4(r10)
    lfsu    f3, 4(r10)
    fsubs   f4, f4, f1
    fsubs   f5, f5, f2
    fsubs   f6, f6, f3
    fsubs   f1, f7, f1
    fsubs   f2, f8, f2
    fsubs   f3, f9, f3
    fmuls   f7, f6, f2
    fmsubs  f7, f5, f3, f7
    fmuls   f8, f4, f3
    fmsubs  f8, f6, f1, f8
    fmuls   f9, f5, f1
    fmsubs  f9, f4, f2, f9
    fmuls   f1, f7, f7
    fmadds  f1, f8, f8, f1
    fmadds  f1, f9, f9, f1
    bl      inv_sqrt
    fmuls   f7, f7, f2
    fmuls   f8, f8, f2
    fmuls   f9, f9, f2
    fmadds  f7, f7, f16, f17
    fmadds  f8, f8, f16, f17
    fmadds  f9, f9, f16, f17
    fctiwz  f7, f7
    stfd    f7, 0(r1)
    fctiwz  f8, f8
    fctiwz  f9, f9
    stfd    f8, 8(r1)
    stfd    f9, 0x10(r1)
    lwz     r20, 4(r1)
    lwz     r21, 0xC(r1)
    lwz     r22, 0x14(r1)
    addi    r1, r1, 48
    addi    r26, r26, 4
    lwbrx   r3, r29, r26
    lwbrx   r4, r30, r26
    lwbrx   r5, r31, r26
    rlwimi  r20, r3, 0, 0xFF
    rlwimi  r21, r4, 0, 0xFF
    rlwimi  r22, r5, 0, 0xFF
    stwbrx  r20, r29, r26
    stwbrx  r21, r30, r26
    stwbrx  r22, r31, r26
    mr      r26, r7
    b       .L_22CEC
.L_22E2C:
    addi    r1, r1, 48
.L_22E30:
    bl      restore_regs
    mtlr    r2
    blr
    .space  4

# Writes one point of a RAM object at r7, which moves on by 16: f1 to f3 = x, y and z, in the
# upper 24 bits of three words, f4 to f6 = its normal, times 127 in the lower 8. The bytes of the
# words are turned round.
func    ramobj_put_point
    fmadds  f1, f1, f13, f14
    fmadds  f2, f2, f13, f14
    fmadds  f3, f3, f13, f14
    fmadds  f4, f4, f15, f17
    fmadds  f5, f5, f15, f17
    fmadds  f6, f6, f15, f17
    fctiwz  f1, f1
    fctiwz  f2, f2
    fctiwz  f3, f3
    fctiwz  f4, f4
    fctiwz  f5, f5
    fctiwz  f6, f6
    stfiwx  f1, r29, r1
    stfiwx  f2, r30, r1
    stfiwx  f3, r31, r1
    stfiwx  f4, r29, r8
    stfiwx  f5, r30, r8
    stfiwx  f6, r31, r8
    lwzx    r20, r29, r1
    lwzx    r21, r30, r1
    lwzx    r22, r31, r1
    lwzx    r6, r29, r8
    lwzx    r9, r30, r8
    lwzx    r10, r31, r8
    rlwimi  r20, r6, 0, 0xFF
    rlwimi  r21, r9, 0, 0xFF
    rlwimi  r22, r10, 0, 0xFF
    stwbrx  r20, r29, r7
    stwbrx  r21, r30, r7
    stwbrx  r22, r31, r7
    addi    r7, r7, 16
    blr

# Starts the task osage (braids), the hair and whatever else swings on the fighters: chains of
# pieces that fall by 0.03 a frame. There is no wind yet. Starts the chains of both fighters; from
# the next frame on it runs osage_step. Bit 31 of the task's flags: they rest while the game is
# stopped.
func    osage
    mflr    r2
    bl      save_regs
    getf    f1, osage_gravity_default       # 0.03
    stfs    f1, 0x78(r12)
    lfs     f1, FLT_1(0)
    stfs    f1, 0x74(r12)
    lfs     f1, FLT_0(0)
    stfs    f1, 0x44(r12)
    stfs    f1, 0x48(r12)
    stfs    f1, 0x4C(r12)
    stfs    f1, 0x50(r12)
    getw    r14, player0_ptr
    addr    r4, osage_pieces_1
    bl      osage_init_fighter
    getw    r14, player1_ptr
    addr    r4, osage_pieces_2
    bl      osage_init_fighter
    lwz     r3, 0(r12)
    oris    r3, r3, 0x8000
    stw     r3, 0(r12)
    addr    r3, osage_step
    stw     r3, 4(r12)
    bl      next_play_count
    stw     r3, 0x80(r12)
    li      r3, 0
    stw     r3, 0x7C(r12)
    bl      restore_regs
    mtlr    r2
    blr

# Starts the chains of the fighter r14: goes through its list (osage_get_list) and calls for each
# entry the routine for its kind, 1 to 3, in osage_init_routines; 0 ends the list. r4 = the state
# of the pieces, 84 bytes each.
func    osage_init_fighter
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    mr      r29, r4
    addr    r26, osage_init_routines
    bl      osage_get_list
    or.     r28, r3, r3
    beq     .L_22FA8
.L_22F80:
    lwz     r3, 0(r28)
    or.     r3, r3, r3
    beq     .L_22FA8
    addi    r3, r3, -1
    slwi    r3, r3, 2
    lwzx    r3, r26, r3
    mtctr   r3
    mr      r4, r17
    bctrl
    b       .L_22F80
.L_22FA8:
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 1 of the list, when a fighter's chains start: the point where a chain hangs, 0xC of the
# entry, goes through the matrix of the body part (offset at 4) into f12 to f14. If the halfword
# at 6 is 0, this entry (r27) also says in which way the pieces turn (0xA), and the solids behind
# it are the ones for the chain.
func    osage_init_anchor
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    lhz     r3, 4(r28)
    addi    r3, r3, 0x6338
    add     r16, r3, r14
    mr      r3, r16
    bl      mtx_load
    lfs     f12, 0xC(r28)
    lfs     f13, 0x10(r28)
    lfs     f14, 0x14(r28)
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    lhz     r2, 6(r28)
    or.     r2, r2, r2
    bne     .L_23030
    mr      r27, r28
.L_23030:
    addi    r28, r28, 24
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 2, when a fighter's chains start: one piece, without speed. Its end goes where fall, wind
# and the pull towards its own direction (angles at 0x14 and 0x16, strength at 0x10) take it from
# the point where it hangs, but not below the floor nor into a solid. The matrix turned that way
# is kept at 0x24 of its state, and its end, at the length at 4 of the entry, is where the next
# piece hangs.
func    osage_init_piece
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    lfs     f4, FLT_0(0)
    stfs    f4, 0xC(r29)
    stfs    f4, 0x10(r29)
    stfs    f4, 0x14(r29)
    lfs     f4, 0x44(r12)
    lfs     f5, 0x48(r12)
    lfs     f6, 0x4C(r12)
    lfs     f7, 0x78(r12)
    fsubs   f5, f5, f7
    fadds   f15, f4, f12
    fadds   f16, f5, f13
    fadds   f17, f6, f14
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    lhz     r24, 0x14(r28)
    lhz     r25, 0x16(r28)
    lfs     f18, 0x10(r28)
    addi    r3, r24, 0
    bl      sincos_angle
    fmr     f8, f1
    fmr     f19, f2
    addi    r3, r25, 0
    bl      sincos_angle
    fmr     f7, f1
    fmr     f9, f2
    fmuls   f8, f8, f18
    fmuls   f19, f19, f18
    fmuls   f7, f7, f19
    fmuls   f9, f9, f19
    fmr     f1, f7
    fmr     f2, f8
    fmr     f3, f9
    bl      mtx_mul_point
    fmr     f7, f1
    fmr     f8, f2
    fmr     f9, f3
    fadds   f1, f15, f7
    fadds   f2, f16, f8
    fadds   f3, f17, f9
    lfs     f9, 0xA4(r14)
    fcmpu   cr0, f2, f9
    bgt     .L_23124
    fmr     f2, f9
    li      r16, 1
.L_23124:
    bl      osage_keep_out
    fmr     f15, f1
    fmr     f16, f2
    fmr     f17, f3
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_unmul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    fmr     f1, f15
    fmr     f2, f16
    fmr     f3, f17
    bl      mtx_unmul_point
    fmr     f15, f1
    fmr     f16, f2
    fmr     f17, f3
    bl      mtx_push
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    fsubs   f12, f15, f12
    fsubs   f13, f16, f13
    fsubs   f14, f17, f14
    addr    r3, osage_turn_routines
    lhz     r4, 0xA(r27)
    slwi    r4, r4, 2
    lwzx    r3, r3, r4
    mtctr   r3
    bctrl
    addi    r3, r29, 36
    bl      mtx_store
    lfs     f1, FLT_0(0)
    lfs     f2, 4(r28)
    fmr     f3, f1
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      mtx_pop
    stfs    f12, 0(r29)
    stfs    f13, 4(r29)
    stfs    f14, 8(r29)
    addi    r28, r28, 28
    addi    r29, r29, 84
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 3, when a fighter's chains start: a solid, nothing to do.
func    osage_init_solid
    addi    r28, r28, 24
    blr

# Each frame: computes the wind, then moves the chains of both fighters. A fighter's chains start
# afresh when its bit in the task's flags is set (3 for player 1, 2 for player 2; it is cleared)
# and in the frame in which its flag init_end comes on. If bit 31 of the task's flags is set,
# nothing moves while the game is stopped.
func    osage_step
    mflr    r2
    bl      save_regs
    lwz     r3, 0(r12)
    btst    r3, 31
    beq     .L_23230
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_232DC
.L_23230:
    bl      osage_wind
    getw    r14, player0_ptr
    lwz     r3, 0(r12)
    btst    r3, 3
    bne     .L_23260
    lwz     r3, 0(r14)
    lwz     r5, 0x1A90(r14)
    nand    r5, r5, r5
    and     r3, r3, r5
    btst    r3, 24                          # init_end
    beq     .L_23278
.L_23260:
    addr    r4, osage_pieces_1
    bl      osage_init_fighter
    lwz     r3, 0(r12)
    rlwinm  r3, r3, 0, ~0x8
    stw     r3, 0(r12)
.L_23278:
    li      r3, 0
    addr    r4, osage_pieces_1
    bl      osage_move_fighter
    getw    r14, player1_ptr
    lwz     r3, 0(r12)
    btst    r3, 2
    bne     .L_232B4
    lwz     r3, 0(r14)
    lwz     r5, 0x1A90(r14)
    nand    r5, r5, r5
    and     r3, r3, r5
    btst    r3, 24                          # init_end
    beq     .L_232CC
.L_232B4:
    addr    r4, osage_pieces_2
    bl      osage_init_fighter
    lwz     r3, 0(r12)
    rlwinm  r3, r3, 0, ~0x4
    stw     r3, 0(r12)
.L_232CC:
    li      r3, 0
    addr    r4, osage_pieces_2
    bl      osage_move_fighter
.L_232DC:
    bl      restore_regs
    mtlr    r2
    blr

# Moves the chains of the fighter r14: calls for each entry of its list the routine for its kind
# in osage_move_routines. r4 = the state of the pieces; r3 not 0 takes their speed away.
func    osage_move_fighter
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    mr      r29, r4
    mr      r31, r3
    addr    r26, osage_move_routines
    bl      mtx_push
    bl      osage_get_list
    or.     r28, r3, r3
    beq     .L_23350
    mr      r27, r28
.L_23328:
    lwz     r3, 0(r28)
    or.     r3, r3, r3
    beq     .L_23350
    addi    r3, r3, -1
    slwi    r3, r3, 2
    lwzx    r3, r26, r3
    mtctr   r3
    mr      r4, r17
    bctrl
    b       .L_23328
.L_23350:
    bl      mtx_pop
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 3, when the chains move: a solid, nothing to do.
func    osage_move_solid
    addi    r28, r28, 24
    blr

# Kind 1, when the chains move: like osage_init_anchor; f1 to f3 get the speed of the first piece.
func    osage_move_anchor
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    lhz     r3, 4(r28)
    addi    r3, r3, 0x6338
    add     r16, r3, r14
    mr      r3, r16
    bl      mtx_load
    lfs     f12, 0xC(r28)
    lfs     f13, 0x10(r28)
    lfs     f14, 0x14(r28)
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    lfs     f1, 0xC(r29)
    lfs     f2, 0x10(r29)
    lfs     f3, 0x14(r29)
    lhz     r2, 6(r28)
    or.     r2, r2, r2
    bne     .L_233F0
    mr      r27, r28
.L_233F0:
    addi    r28, r28, 24
    addr    r30, unused_osage_pieces
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 2, when the chains move: one piece. To its place are added its speed (x and z times 0x8 of
# the entry, less the speed of the piece before it), the wind, the fall and the pull towards its
# own direction, but the place stays above the floor (0xA4 of the fighter) and outside the solids.
# The piece is turned towards it, and the matrix kept at 0x24 of the state; its end, at the length
# at 4 of the entry, is where the next piece hangs. The new speed is half the old one and half the
# way moved.
func    osage_move_piece
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    lfs     f15, 0(r29)
    lfs     f16, 4(r29)
    lfs     f17, 8(r29)
    lfs     f4, 0xC(r29)
    lfs     f5, 0x10(r29)
    lfs     f6, 0x14(r29)
    lfs     f10, 8(r28)
    fmuls   f4, f4, f10
    fmuls   f6, f6, f10
    fsubs   f4, f4, f1
    fsubs   f5, f5, f2
    fsubs   f6, f6, f3
    cmpwi   r31, 0
    beq     .L_2347C
    lfs     f4, FLT_0(0)
    fmr     f5, f4
    fmr     f6, f4
.L_2347C:
    lfs     f7, 0x44(r12)
    lfs     f8, 0x48(r12)
    lfs     f9, 0x4C(r12)
    fadds   f4, f4, f7
    fadds   f5, f5, f8
    fadds   f6, f6, f9
    lfs     f7, 0x78(r12)
    fsubs   f5, f5, f7
    lfs     f8, 0x74(r12)
    fmadds  f15, f4, f8, f15
    fmadds  f16, f5, f8, f16
    fmadds  f17, f6, f8, f17
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    lhz     r24, 0x14(r28)
    lhz     r25, 0x16(r28)
    lfs     f18, 0x10(r28)
    addi    r3, r24, 0
    bl      sincos_angle
    fmr     f8, f1
    fmr     f19, f2
    addi    r3, r25, 0
    bl      sincos_angle
    fmr     f7, f1
    fmr     f9, f2
    fmuls   f8, f8, f18
    fmuls   f19, f19, f18
    fmuls   f7, f7, f19
    fmuls   f9, f9, f19
    fmr     f1, f7
    fmr     f2, f8
    fmr     f3, f9
    bl      mtx_mul_point
    fmr     f7, f1
    fmr     f8, f2
    fmr     f9, f3
    fadds   f1, f15, f7
    fadds   f2, f16, f8
    fadds   f3, f17, f9
    lfs     f9, 0xA4(r14)
    fcmpu   cr0, f2, f9
    bgt     .L_23530
    fmr     f2, f9
    li      r16, 1
.L_23530:
    bl      osage_keep_out
    fmr     f15, f1
    fmr     f16, f2
    fmr     f17, f3
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_unmul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    fmr     f1, f15
    fmr     f2, f16
    fmr     f3, f17
    bl      mtx_unmul_point
    fmr     f15, f1
    fmr     f16, f2
    fmr     f17, f3
    bl      mtx_push
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    fsubs   f12, f15, f12
    fsubs   f13, f16, f13
    fsubs   f14, f17, f14
    addr    r3, osage_turn_routines
    lhz     r4, 0xA(r27)
    slwi    r4, r4, 2
    lwzx    r3, r3, r4
    mtctr   r3
    bctrl
    addi    r3, r29, 36
    bl      mtx_store
    lfs     f1, FLT_0(0)
    lfs     f2, 4(r28)
    fmr     f3, f1
    bl      mtx_mul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      mtx_pop
    lfs     f15, 0(r29)
    lfs     f16, 4(r29)
    lfs     f17, 8(r29)
    stfs    f12, 0(r29)
    stfs    f13, 4(r29)
    stfs    f14, 8(r29)
    fsubs   f1, f12, f15
    fsubs   f2, f13, f16
    fsubs   f3, f14, f17
    lfs     f4, 0xC(r29)
    lfs     f5, 0x10(r29)
    lfs     f6, 0x14(r29)
    fadds   f4, f4, f1
    fadds   f5, f5, f2
    fadds   f6, f6, f3
    lfs     f0, FLT_HALF(0)
    fmuls   f1, f4, f0
    fmuls   f2, f5, f0
    fmuls   f3, f6, f0
    stfs    f1, 0xC(r29)
    stfs    f2, 0x10(r29)
    stfs    f3, 0x14(r29)
    addi    r28, r28, 28
    addi    r29, r29, 84
    addi    r30, r30, 12
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Way 0 of turning a piece towards the direction f12 to f14 (osage_turn_routines): about Y by
# minus the angle of x to z, then about Z by minus the angle of y to the length of both.
func    osage_turn_yz
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    addi    r19, r3, 0
    fmuls   f7, f12, f12
    fmadds  f1, f14, f14, f7
    bl      sqrt_fast
    fmr     f7, f1
    fmr     f1, f13
    fmr     f2, f7
    bl      atan2_angle
    addi    r18, r3, 0
    neg     r3, r19
    bl      mtx_rot_y
    neg     r3, r18
    bl      mtx_rot_z
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 1 of turning a piece towards the direction f12 to f14 (osage_turn_routines): about X by the
# angle of y to z, then about Z by minus the angle of the length of both to x.
func    osage_turn_xz
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f13
    fmr     f2, f14
    bl      atan2_angle
    addi    r19, r3, 0
    fmuls   f7, f13, f13
    fmadds  f1, f14, f14, f7
    bl      sqrt_fast
    fmr     f7, f1
    fmr     f1, f7
    fmr     f2, f12
    bl      atan2_angle
    addi    r18, r3, 0
    addi    r3, r19, 0
    bl      mtx_rot_x
    neg     r3, r18
    bl      mtx_rot_z
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 2 of turning a piece towards the direction f12 to f14 (osage_turn_routines): about Z by
# minus the angle of y to x, then about X by the angle of the length of both to z.
func    osage_turn_zx
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f13
    fmr     f2, f12
    bl      atan2_angle
    addi    r19, r3, 0
    fmuls   f7, f12, f12
    fmadds  f1, f13, f13, f7
    bl      sqrt_fast
    fmr     f7, f1
    fmr     f1, f7
    fmr     f2, f14
    bl      atan2_angle
    addi    r18, r3, 0
    neg     r3, r19
    bl      mtx_rot_z
    addi    r3, r18, 0
    bl      mtx_rot_x
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 3 of turning a piece towards the direction f12 to f14 (osage_turn_routines): about Y by a
# quarter turn less the angle of x to z, then about X by the angle of y to the length of both.
func    osage_turn_yx
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    addi    r19, r3, 0
    addi    r19, r19, -0x4000
    fmuls   f7, f12, f12
    fmadds  f1, f14, f14, f7
    bl      sqrt_fast
    fmr     f7, f1
    fmr     f1, f13
    fmr     f2, f7
    bl      atan2_angle
    addi    r18, r3, 0
    neg     r3, r19
    bl      mtx_rot_y
    addi    r3, r18, 0
    bl      mtx_rot_x
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 4 of turning a piece towards the direction f12 to f14 (osage_turn_routines): only about X,
# by the angle of y to z.
func    osage_turn_x
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f13
    fmr     f2, f14
    bl      atan2_angle
    addi    r19, r3, 0
    addi    r3, r19, 0
    bl      mtx_rot_x
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 5 of turning a piece towards the direction f12 to f14 (osage_turn_routines): about Y by
# minus the angle of x to z, then about Z by a quarter turn back.
func    osage_turn_y_z90
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    addi    r19, r3, 0
    neg     r3, r19
    bl      mtx_rot_y
    li      r3, 0x4000
    neg     r3, r3
    bl      mtx_rot_z
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 6 of turning a piece towards the direction f12 to f14 (osage_turn_routines): about Y by a
# quarter turn less the angle of x to z, then about X by a quarter turn.
func    osage_turn_y_x90
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f12
    fmr     f2, f14
    bl      atan2_angle
    addi    r19, r3, 0
    addi    r19, r19, -0x4000
    neg     r3, r19
    bl      mtx_rot_y
    li      r3, 0x4000
    bl      mtx_rot_x
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Way 7 of turning a piece towards the direction f12 to f14 (osage_turn_routines): only about Z,
# by minus the angle of y to x.
func    osage_turn_z
    enter
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    fmr     f1, f13
    fmr     f2, f12
    bl      atan2_angle
    addi    r19, r3, 0
    neg     r3, r19
    bl      mtx_rot_z
    lwz     r19, 0xC(r1)
    lwz     r18, 8(r1)
    lwz     r17, 4(r1)
    return

# Keeps the point f1 to f3 out of the solids of a chain, the entries of kind 3 behind the one at
# r27. For each it goes into the coordinates of the body part (offset at 6) and of the solid's
# middle (0x8 to 0x10), calls the routine for the shape (halfword 4, osage_keep_out_routines) with
# the radius in f15, and comes back.
func    osage_keep_out
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    push    r18, r19, r20, r21
    pushf   f12, f13, f14, f15
    bl      mtx_push
    addr    r21, unused_osage_solids
    addi    r17, r27, 24
    addr    r16, osage_keep_out_routines
.L_239D8:
    lwz     r4, 0(r17)
    cmpwi   r4, 3
    bne     .L_23A5C
    lhz     r3, 6(r17)
    addi    r3, r3, 0x6338
    add     r3, r3, r14
    bl      mtx_load
    bl      mtx_unmul_point
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    lfs     f16, 8(r17)
    lfs     f17, 0xC(r17)
    lfs     f18, 0x10(r17)
    lfs     f15, 0x14(r17)
    fsubs   f12, f12, f16
    fsubs   f13, f13, f17
    fsubs   f14, f14, f18
    lhz     r4, 4(r17)
    slwi    r4, r4, 2
    lwzx    r3, r16, r4
    mtctr   r3
    bctrl
    fadds   f12, f16, f12
    fadds   f13, f17, f13
    fadds   f14, f18, f14
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_point
    addi    r17, r17, 24
    addi    r21, r21, 16
    b       .L_239D8
.L_23A5C:
    bl      mtx_pop
    popf    f12, f13, f14, f15
    pop     r18, r19, r20, r21
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Shape 0 of the solids, a ball: if the point f12 to f14 is nearer to the middle than f15, it is
# moved straight out to that distance.
func    osage_keep_out_ball
    enter
    fmuls   f1, f12, f12
    fmadds  f1, f13, f13, f1
    fmadds  f1, f14, f14, f1
    fmuls   f10, f15, f15
    fcmpu   cr0, f1, f10
    bgt     .L_23AE0
    bl      inv_sqrt
    fmuls   f10, f15, f2
    fmuls   f12, f12, f10
    fmuls   f13, f13, f10
    fmuls   f14, f14, f10
.L_23AE0:
    return

# Shape 1 of the solids, a cylinder along z: the same with x and y only.
func    osage_keep_out_cyl_z
    enter
    fmuls   f1, f12, f12
    fmadds  f1, f13, f13, f1
    fmuls   f10, f15, f15
    fcmpu   cr0, f1, f10
    bgt     .L_23B20
    bl      inv_sqrt
    fmuls   f10, f15, f2
    fmuls   f12, f12, f10
    fmuls   f13, f13, f10
.L_23B20:
    return

# Shape 2 of the solids, a cylinder along x: the same with y and z only.
func    osage_keep_out_cyl_x
    enter
    fmuls   f1, f13, f13
    fmadds  f1, f14, f14, f1
    fmuls   f10, f15, f15
    fcmpu   cr0, f1, f10
    bgt     .L_23B60
    bl      inv_sqrt
    fmuls   f10, f15, f2
    fmuls   f13, f13, f10
    fmuls   f14, f14, f10
.L_23B60:
    return

# Shape 3 of the solids, a cylinder along y: the same with x and z only.
func    osage_keep_out_cyl_y
    enter
    fmuls   f1, f12, f12
    fmadds  f1, f14, f14, f1
    fmuls   f10, f15, f15
    fcmpu   cr0, f1, f10
    bgt     .L_23BA0
    bl      inv_sqrt
    fmuls   f10, f15, f2
    fmuls   f12, f12, f10
    fmuls   f14, f14, f10
.L_23BA0:
    return

# Draws the chains of the fighter r14: calls for each entry of its list the routine for its kind
# in osage_draw_routines.
func    osage_draw_fighter
    mflr    r2
    bl      save_regs
    bl      mtx_push
    lbz     r3, 8(r14)
    or.     r3, r3, r3
    beq     .L_23BD4
    addr    r29, osage_pieces_2
    b       .L_23BDC
.L_23BD4:
    addr    r29, osage_pieces_1
.L_23BDC:
    addr    r26, osage_draw_routines
    bl      osage_get_list
    or.     r28, r3, r3
    beq     .L_23C18
    addi    r27, r28, 24
.L_23BF4:
    lwz     r3, 0(r28)
    or.     r3, r3, r3
    beq     .L_23C18
    addi    r3, r3, -1
    slwi    r3, r3, 2
    lwzx    r3, r26, r3
    mtctr   r3
    bctrl
    b       .L_23BF4
.L_23C18:
    bl      mtx_pop
    bl      restore_regs
    mtlr    r2
    blr

# Kind 1, when the chains are drawn: keeps the turn of the chain's models, the halfword at 8, in
# r25.
func    osage_draw_anchor
    lhz     r25, 8(r28)
    addi    r28, r28, 24
    mr      r27, r28
    blr

# Kind 2, when the chains are drawn: draws the model at 0xC of the entry with the matrix kept for
# the piece (0x24 of its state), turned about its Y axis by r25, and with the player's own
# textures.
func    osage_draw_piece
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    addi    r3, r29, 36
    bl      mtx_load
    addi    r3, r25, 0
    bl      mtx_rot_y
    li      r3, 0
    lbz     r4, 8(r14)
    slwi    r4, r4, 3
    getw    r2, texture_offset
    rlwimi  r2, r3, 7, 0x3F80
    rlwimi  r2, r4, 0, 0x7F
    ori     r0, r2, 0x8000
    putw    r0, texture_offset
    lhz     r3, 0xC(r28)
    bl      pmg_draw_model
    addi    r28, r28, 28
    addi    r29, r29, 84
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 3, when the chains are drawn: goes past the solids. The routines that would show them are
# in osage_draw_solid_routines, whose address is loaded but not used.
func    osage_draw_solids
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    push    r18, r19, r20, r21
    addr    r21, unused_osage_solids
    addr    r16, osage_draw_solid_routines
.L_23CFC:
    lwz     r4, 0(r28)
    cmpwi   r4, 3
    bne     .L_23D14
    addi    r28, r28, 24
    addi    r21, r21, 16
    b       .L_23CFC
.L_23D14:
    pop     r18, r19, r20, r21
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Would show a solid of shape 0: model 0x12D5, a ball, moved by f1 to f3 and f4 times as large.
func    osage_draw_ball
    enter
    bl      mtx_translate
    fmr     f1, f4
    fmr     f2, f4
    fmr     f3, f4
    bl      mtx_scale
    li      r3, 0x12D5
    bl      pmg_draw_model
    return

# Would show a solid of shape 1: model 0x12D6, a cylinder along y, turned to lie along z, moved by
# f1 to f3 and f4 times as thick.
func    osage_draw_cyl_z
    enter
    fmr     f15, f4
    bl      mtx_translate
    li      r3, 0x4000
    bl      mtx_rot_x
    lfs     f2, FLT_1(0)
    fmr     f1, f15
    fmr     f3, f15
    bl      mtx_scale
    li      r3, 0x12D6
    bl      pmg_draw_model
    return

# Would show a solid of shape 2: the same cylinder turned to lie along x.
func    osage_draw_cyl_x
    enter
    fmr     f15, f4
    bl      mtx_translate
    li      r3, 0x4000
    bl      mtx_rot_z
    lfs     f2, FLT_1(0)
    fmr     f1, f15
    fmr     f3, f15
    bl      mtx_scale
    li      r3, 0x12D6
    bl      pmg_draw_model
    return

# Would show a solid of shape 3: the same cylinder as it is, along y.
func    osage_draw_cyl_y
    enter
    fmr     f15, f4
    bl      mtx_translate
    lfs     f2, FLT_1(0)
    fmr     f1, f15
    fmr     f3, f15
    bl      mtx_scale
    li      r3, 0x12D6
    bl      pmg_draw_model
    return

# Returns the list of what swings on the fighter r14, 0 if there is nothing: osage_lists has four
# for each fighter, by what is left of the armour (bits 2 and 3 of 0xF44). EMI has none while bit
# 1 of the task's flags is set.
func    osage_get_list
    getw    r4, osage_ptr
    lbz     r3, 0xB8(r14)
    cmpwi   r3, 11                          # EMI
    bne     .L_23E70
    lwz     r3, 0(r4)
    btst    r3, 1
    beq     .L_23E70
    addr    r3, osage_no_list
    b       .L_23E84
.L_23E70:
    addr    r3, osage_lists
    lbz     r2, 0xB8(r14)
    slwi    r2, r2, 4
    add     r3, r2, r3
.L_23E84:
    lwz     r2, 0xF44(r14)
    rlwinm  r2, r2, 30, 0x3
    slwi    r2, r2, 2
    lwzx    r3, r3, r2
    blr

# Computes the wind for what swings, 0x44 to 0x4C of the task. Its strength is the product of two
# sine waves, each with its speed, middle and height (0x54 to 0x5C and 0x64 to 0x6C), its
# direction comes from the angles at 0x72 (about Y) and 0x70 (about X).
func    osage_wind
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    lfs     f12, 0x50(r12)
    lfs     f13, 0x54(r12)
    getf    f10, osage_wind_0_15915494      # 0.15915494
    fmuls   f1, f10, f13
    fadds   f12, f12, f1
    stfs    f12, 0x50(r12)
    addr    r2, osage_wind_10430_378
    lfs     f1, 0(r2)
    fmuls   f1, f1, f12
    ftoi_near r3, f1
    extsh   r16, r3
    addi    r3, r16, 0
    bl      sin_angle
    fmr     f3, f1
    lfs     f1, 0x5C(r12)
    lfs     f2, 0x58(r12)
    fmadds  f14, f3, f1, f2
    lfs     f12, 0x60(r12)
    lfs     f13, 0x64(r12)
    fmuls   f1, f10, f13
    fadds   f12, f12, f1
    stfs    f12, 0x60(r12)
    addr    r2, osage_wind_10430_378_2
    lfs     f1, 0(r2)
    fmuls   f1, f1, f12
    ftoi_near r3, f1
    extsh   r16, r3
    addi    r3, r16, 0
    bl      sin_angle
    fmr     f3, f1
    lfs     f1, 0x6C(r12)
    lfs     f2, 0x68(r12)
    fmadds  f3, f3, f1, f2
    fmuls   f14, f14, f3
    lfs     f12, FLT_0(0)
    lfs     f13, FLT_0(0)
    bl      mtx_push
    lhz     r3, 0x72(r12)
    bl      mtx_rot_y
    lhz     r3, 0x70(r12)
    bl      mtx_rot_x
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_vec
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    bl      mtx_pop
    bl      osage_wind_picky
    stfs    f12, 0x44(r12)
    stfs    f13, 0x48(r12)
    stfs    f14, 0x4C(r12)
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# After ten wins in a row (win_streak), PICKY's motions PKY_BOAD_HADOU and PKY_BOAD_HADOU2 blow
# everything upwards: in their frames 24 to 39 a value of osage_picky_gust is added to the wind's
# y in f13.
func    osage_wind_picky
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    getw    r3, win_streak
    cmpwi   r3, 10
    blt     .L_24078
    getw    r3, player0_ptr
    lbz     r4, 0xB8(r3)
    cmpwi   r4, 7                           # PICKY
    beq     .L_24028
    getw    r3, player1_ptr
    lbz     r4, 0xB8(r3)
    cmpwi   r4, 7                           # PICKY
    bne     .L_24078
.L_24028:
    lhz     r4, 0x5C(r3)
    cmpwi   r4, 632                         # PKY_BOAD_HADOU
    beq     .L_2403C
    cmpwi   r4, 0x892                       # PKY_BOAD_HADOU2
    bne     .L_24078
.L_2403C:
    lhz     r4, 0x5E(r3)
    cmpwi   r4, 24
    blt     .L_24078
    cmpwi   r4, 40
    bge     .L_24078
    addi    r4, r4, -24
    slwi    r4, r4, 2
    addr    r5, osage_picky_gust
    lfsx    f2, r4, r5
    lfs     f1, FLT_0(0)
    lfs     f3, FLT_0(0)
    fadds   f12, f12, f1
    fadds   f13, f13, f2
    fadds   f14, f14, f3
.L_24078:
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Kind 2 of the RAM objects: a surface that mirrors. Computes for each point with the object's
# matrix (0x58) and the place of the camera where in the picture the light comes from, and writes
# these texture coordinates into the fourth word of the point.
func    ramobj_put_reflection
    mflr    r2
    bl      save_regs
    mr      r16, r3
    lhz     r3, 0x28(r16)
    or.     r3, r3, r3
    beq     .L_2415C
    lwz     r3, 0x38(r16)
    addi    r3, r16, 88
    bl      mtx_load
    getw    r10, camera_ptr
    lfs     f12, 0x10(r10)
    lfs     f13, 0x14(r10)
    lfs     f14, 0x18(r10)
    lwz     r3, 0x94(r16)
    lwz     r4, 0x40(r16)
    lhz     r5, 0x2A(r16)
    addr    r6, reflection_coords
    bl      reflection_tex_coords
    getw    r10, camera_ptr
    lfs     f12, 0x10(r10)
    lfs     f13, 0x14(r10)
    lfs     f14, 0x18(r10)
    addr    r27, reflection_coords
    lwz     r26, 0x34(r16)
    lwz     r18, 0x40(r16)
    lwz     r19, 0x44(r16)
    addi    r19, r19, -2
    lwz     r17, 0x50(r16)
.L_24118:
    lhau    r25, 2(r19)
    or.     r9, r25, r25
    blt     .L_2415C
    beq-    .L_24118
    addi    r26, r26, 28
    mtctr   r25
    li      r10, 12
.L_24134:
    lhzu    r22, 2(r19)
    slwi    r9, r22, 3
    add     r9, r9, r27
    lwz     r3, 0(r9)
    lwz     r4, 4(r9)
    rlwimi  r4, r3, 16, 0xFFFF0000
    stwbrx  r4, r10, r26
    addi    r26, r26, 16
    bdnz    .L_24134
    b       .L_24118
.L_2415C:
    bl      restore_regs
    mtlr    r2
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# What is written anew for the four kinds of RAM objects: points with their normals, points alone, a
# reflection, a texture that moves.
# Used by ramobj_step.
entry   ramobj_put_routines
    .4byte  ramobj_put_points_normals, ramobj_put_points, ramobj_put_reflection, ramobj_put_moved_texture

entry   ramobj_put_points_normals_524288
    .float  524288.0

entry   ramobj_put_points_normals_256
    .float  256.0

entry   ramobj_put_points_normals_127
    .float  127.0

entry   ramobj_put_points_normals_2p30
    .byte   78, 128, 0, 0

entry   mesh_point_normals_127
    .float  127.0

entry   inv_sqrt_3
    .float  3.0

entry   ramobj_put_points_524287
    .float  524287.0

entry   ramobj_put_points_256
    .float  256.0

entry   ramobj_put_points_127
    .float  127.0

entry   ramobj_put_points_2p30
    .byte   78, 128, 0, 0

entry   osage_gravity_default
    .float  0.03

# What happens with the three kinds of entries in a fighter's list when the chains start: a point
# where a chain hangs, a piece, a solid.
# Used by osage_init_fighter.
entry   osage_init_routines
    .4byte  osage_init_anchor, osage_init_piece, osage_init_solid

# The same when the chains move.
# Used by osage_move_fighter.
entry   osage_move_routines
    .4byte  osage_move_anchor, osage_move_piece, osage_move_solid

# Eight ways of turning a piece towards the direction in which it hangs (halfword 0xA of the first
# entry of a chain).
# Used by osage_init_piece, osage_move_piece.
entry   osage_turn_routines
    .4byte  osage_turn_yz, osage_turn_xz, osage_turn_zx, osage_turn_yx, osage_turn_x, osage_turn_y_z90
    .4byte  osage_turn_y_x90, osage_turn_z

# Keeping a point out of the four shapes of solids: a ball and cylinders along z, x and y.
# Used by osage_keep_out.
entry   osage_keep_out_routines
    .4byte  osage_keep_out_ball, osage_keep_out_cyl_z, osage_keep_out_cyl_x, osage_keep_out_cyl_y

# The same three kinds when the chains are drawn.
# Used by osage_draw_fighter.
entry   osage_draw_routines
    .4byte  osage_draw_anchor, osage_draw_piece, osage_draw_solids

# Would show the four shapes of solids. Never called.
# Used by osage_draw_solids.
entry   osage_draw_solid_routines
    .4byte  osage_draw_ball, osage_draw_cyl_z, osage_draw_cyl_x, osage_draw_cyl_y

entry   osage_wind_0_15915494
    .float  0.15915494

entry   osage_wind_10430_378
    .float  10430.378

entry   osage_wind_10430_378_2
    .float  10430.378

# The gust of PICKY's motions after ten wins in a row, frame by frame from 24 to 39.
# Used by osage_wind_picky.
entry   osage_picky_gust
    .float  0.04, 0.06, 0.08, 0.1, 0.12, 0.14
    .float  0.14, 0.14, 0.14, 0.14, 0.14, 0.12
    .float  0.1, 0.08, 0.06, 0.04, 0.02

# The lists of what swings, four for each fighter, by what is left of the armour (bits 2 and 3 of
# 0xF44). The entries of a list: 1 = the point where a chain hangs (the body part's matrix by its
# offset; 0 if the solids behind it are its own; a turn; the way of turning; the point), 2 = a piece
# (length, how much of the speed it keeps, two models, of which only the first is drawn, how strongly
# it is pulled, its own direction as two angles), 3 = a solid (shape, body part, middle, radius), 0 =
# the end.
# Used by osage_get_list.
entry   osage_lists
    .4byte  grace_osage, grace_osage_upper_off, grace_osage_lower_off, grace_osage_all_off
    .4byte  no_osage, no_osage, no_osage, no_osage
    .4byte  no_osage, no_osage, no_osage, no_osage
    .4byte  no_osage, no_osage, no_osage, no_osage
    .4byte  no_osage, no_osage, no_osage, no_osage
    .4byte  jane_osage, jane_osage_upper_off, jane_osage, jane_osage_upper_off
    .4byte  honey_osage, honey_osage_upper_off, honey_osage, honey_osage_upper_off
    .4byte  picky_osage, picky_osage_upper_off, picky_osage, picky_osage_upper_off
    .4byte  mahler_osage, mahler_osage, mahler_osage, mahler_osage
    .4byte  bm_osage, 0, bm_osage, 0
    .4byte  no_osage, no_osage, no_osage, no_osage
    .4byte  emi_osage, emi_osage_upper_off, emi_osage_lower_off, emi_osage_all_off
    .space  64

# No list: for EMI while bit 1 of the task's flags is set.
# Used by osage_get_list.
entry   osage_no_list
    .space  16

entry   honey_osage
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.087, 0.102, 0.151
    .4byte  3; .2byte  0, 144; .float  0.0, 0.0, 0.105, 0.13
    .4byte  3; .2byte  0, 144; .float  0.0, 0.0, -0.025, 0.085
    .4byte  3; .2byte  1, 48; .float  0.125, 0.01, 0.0, 0.12
    .4byte  2; .float  0.072, 1.0; .2byte  780, 780; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.069, 1.0; .2byte  778, 778; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.065, 1.0; .2byte  784, 784; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  782, 782; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.057, 1.0; .2byte  1354, 1354; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  1352, 1352; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.08, 1.0; .2byte  1358, 1358; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.087, -0.102, 0.151
    .4byte  2; .float  0.072, 1.0; .2byte  781, 781; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.069, 1.0; .2byte  779, 779; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.065, 1.0; .2byte  785, 785; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  783, 783; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.057, 1.0; .2byte  1355, 1355; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  1353, 1353; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.08, 1.0; .2byte  1359, 1359; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  480, 0, -24576, 0; .float  0.195, -0.05, -0.045
    .4byte  2; .float  0.1, 2.6; .2byte  868, 868; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  288, 0, -8192, 0; .float  0.195, -0.05, 0.045
    .4byte  2; .float  0.1, 2.6; .2byte  866, 868; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  1008, 0, -16384, 0; .float  0.375, -0.02, -0.05
    .4byte  2; .float  0.1, 2.6; .2byte  869, 869; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  768, 0, -16384, 0; .float  0.375, -0.02, 0.05
    .4byte  2; .float  0.1, 2.6; .2byte  867, 867; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.12, 0.075, -0.045
    .4byte  2; .float  0.5, 1.0; .2byte  894, 894; .float  0.1; .2byte  20480, 0; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.12, 0.075, 0.045
    .4byte  2; .float  0.5, 1.0; .2byte  891, 891; .float  0.1; .2byte  12288, 0; .4byte  0
    .4byte  1; .2byte  48, 0, 16384, 0; .float  -0.105, 0.05, 0.0
    .4byte  3; .2byte  0, 624; .float  0.285, 0.0, 0.0, 0.28
    .4byte  2; .float  0.04, 1.0; .2byte  888, 888; .float  0.03; .2byte  13312, 0; .4byte  0
    .4byte  2; .float  0.05, 1.0; .2byte  886, 886; .float  0.02; .2byte  13312, 0; .4byte  0
    .4byte  2; .float  0.059, 1.0; .2byte  893, 893; .float  0.02; .2byte  13312, 0; .4byte  0
    .4byte  2; .float  0.066, 1.0; .2byte  890, 890; .float  0.01; .2byte  13312, 0; .4byte  0
    .4byte  2; .float  0.07, 1.0; .2byte  1347, 1347; .float  0.01; .2byte  13312, 0; .4byte  0
    .4byte  1; .2byte  48, 1, 16384, 0; .float  -0.105, 0.05, 0.0
    .4byte  2; .float  0.04, 1.0; .2byte  887, 887; .float  0.03; .2byte  19456, 0; .4byte  0
    .4byte  2; .float  0.05, 1.0; .2byte  885, 885; .float  0.02; .2byte  19456, 0; .4byte  0
    .4byte  2; .float  0.059, 1.0; .2byte  892, 892; .float  0.02; .2byte  19456, 0; .4byte  0
    .4byte  2; .float  0.066, 1.0; .2byte  889, 889; .float  0.01; .2byte  19456, 0; .4byte  0
    .4byte  2; .float  0.07, 1.0; .2byte  1346, 1346; .float  0.01; .2byte  19456, 0; .4byte  0
    .space  4

entry   honey_osage_upper_off
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.087, 0.102, 0.151
    .4byte  3; .2byte  0, 144; .float  0.0, 0.0, 0.105, 0.13
    .4byte  3; .2byte  0, 144; .float  0.0, 0.0, -0.025, 0.085
    .4byte  3; .2byte  1, 48; .float  0.125, 0.01, 0.0, 0.12
    .4byte  2; .float  0.072, 1.0; .2byte  780, 780; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.069, 1.0; .2byte  778, 778; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.065, 1.0; .2byte  784, 784; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  782, 782; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.057, 1.0; .2byte  1354, 1354; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  1352, 1352; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.08, 1.0; .2byte  1358, 1358; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.087, -0.102, 0.151
    .4byte  2; .float  0.072, 1.0; .2byte  781, 781; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.069, 1.0; .2byte  779, 779; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.065, 1.0; .2byte  785, 785; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  783, 783; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.057, 1.0; .2byte  1355, 1355; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.062, 1.0; .2byte  1353, 1353; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  2; .float  0.08, 1.0; .2byte  1359, 1359; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  480, 0, -24576, 0; .float  0.195, -0.05, -0.045
    .4byte  2; .float  0.1, 2.6; .2byte  868, 868; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  288, 0, -8192, 0; .float  0.195, -0.05, 0.045
    .4byte  2; .float  0.1, 2.6; .2byte  866, 868; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  1008, 0, -16384, 0; .float  0.375, -0.02, -0.05
    .4byte  2; .float  0.1, 2.6; .2byte  869, 869; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  768, 0, -16384, 0; .float  0.375, -0.02, 0.05
    .4byte  2; .float  0.1, 2.6; .2byte  867, 867; .float  0.0; .2byte  0, 0; .4byte  0
    .space  4

entry   grace_osage
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.07, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1364, 1364; .float  0.12; .2byte  -2560, -14848
        .4byte  0
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.07, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1365, 1365; .float  0.12; .2byte  -1024, -14848
        .4byte  0
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.065, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1366, 1366; .float  0.12; .2byte  1024, -14848; .4byte  0
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.065, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1367, 1367; .float  0.12; .2byte  2560, -14848; .4byte  0
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1160; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1159; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1163; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1162; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  624, 0, -8192, 0; .float  0.101, 0.052, -0.105
    .4byte  3; .2byte  1, 960; .float  0.1, -1.415, 0.0, 1.5
    .4byte  2; .float  0.0, 1.0; .2byte  1161, 1161; .float  0.1; .2byte  0, 16384; .4byte  0
    .4byte  1; .2byte  624, 0, -24576, 0; .float  0.101, 0.052, 0.105
    .4byte  3; .2byte  1, 720; .float  0.1, -1.415, 0.0, 1.5
    .4byte  2; .float  0.0, 1.0; .2byte  1164, 1164; .float  0.1; .2byte  0, 16384; .4byte  0
    .space  4

entry   grace_osage_upper_off
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1160; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1159; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1163; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1162; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  624, 0, -8192, 0; .float  0.101, 0.052, -0.105
    .4byte  3; .2byte  1, 960; .float  0.1, -1.415, 0.0, 1.5
    .4byte  2; .float  0.0, 1.0; .2byte  1161, 1161; .float  0.1; .2byte  0, 16384; .4byte  0
    .4byte  1; .2byte  624, 0, -24576, 0; .float  0.101, 0.052, 0.105
    .4byte  3; .2byte  1, 720; .float  0.1, -1.415, 0.0, 1.5
    .4byte  2; .float  0.0, 1.0; .2byte  1164, 1164; .float  0.1; .2byte  0, 16384; .4byte  0
    .space  4

entry   grace_osage_lower_off
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.07, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1364, 1364; .float  0.12; .2byte  -2560, -14848
        .4byte  0
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.07, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1365, 1365; .float  0.12; .2byte  -1024, -14848
        .4byte  0
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.065, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1366, 1366; .float  0.12; .2byte  1024, -14848; .4byte  0
    .4byte  1; .2byte  144, 0, -32768, 2; .float  -0.065, 0.0, 0.16
    .4byte  2; .float  0.1, 2.6; .2byte  1367, 1367; .float  0.12; .2byte  2560, -14848; .4byte  0
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1160; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1159; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1163; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1162; .float  0.0; .2byte  0, 0; .4byte  0
    .space  4

entry   grace_osage_all_off
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1160; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.006, 0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1159, 1159; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1163; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  144, 1, 0, 0; .float  -0.006, -0.058, 0.026
    .4byte  2; .float  0.1, 2.6; .2byte  1162, 1162; .float  0.0; .2byte  0, 0; .4byte  0
    .space  4

entry   jane_osage
    .4byte  1; .2byte  144, 0, 0, 0; .float  0.015, 0.07, 0.06
    .4byte  2; .float  0.1, 2.6; .2byte  1256, 1256; .float  0.0; .2byte  0, 0; .4byte  0
    .4byte  1; .2byte  48, 0, 16384, 0; .float  0.132, -0.204, 0.0
    .4byte  2; .float  0.1, 2.6; .2byte  1281, 1281; .float  0.0; .2byte  0, 0; .4byte  0
    .space  4

entry   jane_osage_upper_off
    .4byte  1; .2byte  144, 0, 0, 0; .float  0.015, 0.07, 0.06
    .4byte  2; .float  0.1, 2.6; .2byte  1256, 1256; .float  0.0; .2byte  0, 0; .4byte  0
    .space  4

entry   picky_osage
    .space  4

entry   picky_osage_upper_off
    .space  4

entry   no_osage
    .space  4

entry   emi_osage
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, 0.16
    .4byte  2; .float  0.1, 1.0; .2byte  862, 862; .float  0.06; .2byte  9728, -6144; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, -0.16
    .4byte  2; .float  0.1, 1.0; .2byte  865, 865; .float  0.06; .2byte  9728, -26624; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, 0.12
    .4byte  2; .float  0.1, 1.0; .2byte  864, 864; .float  0.06; .2byte  16384, 21504; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, -0.12
    .4byte  2; .float  0.1, 1.0; .2byte  863, 863; .float  0.06; .2byte  16384, 21504; .4byte  0
    .4byte  1; .2byte  48, 0, 16384, 6; .float  0.21, 0.0, -0.1
    .4byte  3; .2byte  0, 144; .float  0.0, 0.0, 0.065, 0.155
    .4byte  2; .float  0.1, 2.6; .2byte  1285, 1285; .float  0.04; .2byte  0, 31744; .4byte  0
    .4byte  1; .2byte  48, 0, 16384, 6; .float  0.21, 0.0, 0.1
    .4byte  2; .float  0.1, 2.6; .2byte  1292, 1292; .float  0.04; .2byte  0, 1024; .4byte  0
    .space  4

entry   emi_osage_upper_off
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, 0.16
    .4byte  2; .float  0.1, 1.0; .2byte  897, 897; .float  0.06; .2byte  9728, -6144; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, -0.16
    .4byte  2; .float  0.1, 1.0; .2byte  896, 896; .float  0.06; .2byte  9728, -26624; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, 0.12
    .4byte  2; .float  0.1, 1.0; .2byte  864, 864; .float  0.06; .2byte  16384, 21504; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, -0.12
    .4byte  2; .float  0.1, 1.0; .2byte  863, 863; .float  0.06; .2byte  16384, 21504; .4byte  0
    .space  4

entry   emi_osage_lower_off
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, 0.16
    .4byte  2; .float  0.1, 1.0; .2byte  862, 862; .float  0.06; .2byte  9728, -6144; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, -0.16
    .4byte  2; .float  0.1, 1.0; .2byte  865, 865; .float  0.06; .2byte  9728, -26624; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, 0.12
    .4byte  2; .float  0.1, 1.0; .2byte  895, 895; .float  0.06; .2byte  16384, 21504; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, -0.12
    .4byte  2; .float  0.1, 1.0; .2byte  898, 898; .float  0.06; .2byte  16384, 21504; .4byte  0
    .4byte  1; .2byte  48, 0, 16384, 6; .float  0.21, 0.0, -0.1
    .4byte  2; .float  0.1, 2.6; .2byte  1285, 1285; .float  0.04; .2byte  0, 31744; .4byte  0
    .4byte  1; .2byte  48, 0, 16384, 6; .float  0.21, 0.0, 0.1
    .4byte  2; .float  0.1, 2.6; .2byte  1292, 1292; .float  0.04; .2byte  0, 1024; .4byte  0
    .space  4

entry   emi_osage_all_off
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, 0.16
    .4byte  2; .float  0.1, 1.0; .2byte  897, 897; .float  0.06; .2byte  9728, -6144; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  0.14, 0.18, -0.16
    .4byte  2; .float  0.1, 1.0; .2byte  896, 896; .float  0.06; .2byte  9728, -26624; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, 0.12
    .4byte  2; .float  0.1, 1.0; .2byte  895, 895; .float  0.06; .2byte  16384, 21504; .4byte  0
    .4byte  1; .2byte  48, 0, 0, 1; .float  -0.12, 0.2, -0.12
    .4byte  2; .float  0.1, 1.0; .2byte  898, 898; .float  0.06; .2byte  16384, 21504; .4byte  0
    .space  4
    .2byte  0, 1, 48, 0; .float  2.0000014; .2byte  15959, 2621, 0, 0; .float  -0.1; .2byte  0, 3, 0
        .2byte  144; .4byte  0, 0; .float  0.065
    .2byte  15902, -18350, 0, 2; .float  0.1; .2byte  16422, 26214, 1285, 1285; .float  0.04
        .2byte  0, 31744, 0, 0; .4byte  1; .2byte  48, 0; .float  2.0000014
    .2byte  15959, 2621, 0, 0; .float  0.1; .2byte  0, 2, 15820, -13107; .float  2.6; .2byte  1292
        .2byte  1292, 15651, -10486; .4byte  1024, 0; .float  0.0

entry   mahler_osage
    .4byte  1; .2byte  144, 0, 0, 0; .float  -0.24, 0.0, 0.07
    .4byte  3; .2byte  0, 144; .float  0.0, 0.0, 0.065, 0.155
    .4byte  3; .2byte  1, 48; .float  0.16, 0.01, 0.0, 0.21
    .4byte  2; .float  0.1197, 1.0; .2byte  795, 795; .float  0.1; .2byte  0, -20480; .4byte  0
    .4byte  2; .float  0.1016, 1.0; .2byte  794, 794; .float  0.08; .2byte  0, -20480; .4byte  0
    .4byte  2; .float  0.0865, 1.0; .2byte  797, 797; .float  0.06; .2byte  0, -20480; .4byte  0
    .4byte  2; .float  0.0735, 1.0; .2byte  796, 796; .float  0.04; .2byte  0, -20480; .4byte  0
    .4byte  2; .float  0.0624, 1.0; .2byte  799, 799; .float  0.03; .2byte  0, -20480; .4byte  0
    .4byte  2; .float  0.053, 1.0; .2byte  798, 798; .float  0.02; .2byte  0, -20480; .4byte  0
    .space  4

entry   bm_osage
    .4byte  1; .2byte  144, 0, -32768, 0; .float  -0.188, 0.0, -0.006736
    .4byte  3; .2byte  0, 144; .float  -0.05, 0.0, 0.045, 0.21
    .4byte  3; .2byte  1, 48; .float  0.185, 0.0, 0.0, 0.255
    .4byte  3; .2byte  2, 576; .float  0.0, -0.2, 0.0, 0.35
    .4byte  2; .float  0.1798, 1.0; .2byte  856, 856; .float  0.08; .2byte  0, -20480; .4byte  0
    .4byte  2; .float  0.1797, 1.0; .2byte  857, 857; .float  0.07; .2byte  0, -24576; .4byte  0
    .4byte  2; .float  0.2235, 1.0; .2byte  854, 854; .float  0.06; .2byte  0, -28672; .4byte  0
    .4byte  2; .float  0.2596, 1.0; .2byte  855, 855; .float  0.05; .2byte  0, -32768; .4byte  0
    .4byte  2; .float  0.261, 1.0; .2byte  852, 852; .float  0.04; .2byte  0, 28672; .4byte  0
    .space  4

# The state of the pieces of player 1, 64 of them, 84 bytes each: place, speed (0xC) and matrix
# (0x24).
# Used by osage, osage_step, osage_draw_fighter, fx30_draw.
entry   osage_pieces_1
    .space  5376

# The same for player 2.
# Used by osage, osage_step, osage_draw_fighter, fx30_draw.
entry   osage_pieces_2
    .space  5404

# Used by osage_keep_out, osage_draw_solids.
entry   unused_osage_solids
    .space  572

# Used by osage_move_anchor.
entry   unused_osage_pieces
    .space  444
