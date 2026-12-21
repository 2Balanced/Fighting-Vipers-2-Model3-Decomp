/* FUNC 0x577C 0xD8C */
/* DATA 0x110974 */
# Display list: nodes
#
# A node carries the state of the library. pmg_open_node brings what has changed since the last
# one into the viewport record pmg_viewport, with the routines pmg_apply_..., and copies the
# record into the list. The board reads every word with its bytes the other way round.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Puts the start values default_viewport and three addresses into the library's viewport record,
# for the Real3D board with the bytes of every word turned round.
func    pmg_init_viewport
    addr    r5, pmg_viewport
    addr    r3, default_viewport
    mr      r2, r3
    mr      r10, r5
    li      r9, 48
.L_5798:
    lwz     r0, 0(r2)
    stwbrx  r0, 0, r10
    addi    r2, r2, 4
    addi    r10, r10, 4
    addic.  r9, r9, -1
    bne     .L_5798
    li32    r3, 0x800740
    addi    r2, r5, 92
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFF
    stwbrx  r0, 0, r2
    li32    r3, 0x802A80
    addi    r2, r5, 88
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFF
    stwbrx  r0, 0, r2
    li      r3, 0
    addi    r2, r5, 84
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFF
    stwbrx  r0, 0, r2
    blr

# Brings a changed viewport choice into the display list.
func    pmg_apply_viewport
    getw    r3, view_priority
    addi    r2, r18, 0
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 3, 0x18
    stwbrx  r0, 0, r2
    addi    r2, r18, 108
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 3, 0x18
    stwbrx  r0, 0, r2
    getw    r3, view_bits_8_9
    addi    r2, r18, 0
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 8, 0x300
    stwbrx  r0, 0, r2
    addi    r2, r18, 108
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 8, 0x300
    stwbrx  r0, 0, r2
    getw    r3, view_bit_2
    addi    r2, r18, 0
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 2, 0x4
    stwbrx  r0, 0, r2
    addi    r2, r18, 108
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 2, 0x4
    stwbrx  r0, 0, r2
    getw    r3, view_bit_5
    addi    r2, r18, 0
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 5, 0x20
    stwbrx  r0, 0, r2
    addi    r2, r18, 108
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 5, 0x20
    stwbrx  r0, 0, r2
    getw    r3, view_bit_7
    addi    r2, r18, 0
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 7, 0x80
    stwbrx  r0, 0, r2
    addi    r2, r18, 108
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 7, 0x80
    stwbrx  r0, 0, r2
    blr

# Brings a changed window and field of view into the display list.
func    pmg_apply_window
    enter
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getf    f12, pmg_apply_window_16        # 16.0
    getf    f14, view_window_top
    fmuls   f13, f12, f14
    ftoi    r3, f13
    addi    r2, r18, 104
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0x3FFF0000
    stwbrx  r0, 0, r2
    getf    f15, view_window_left
    fmuls   f13, f12, f15
    ftoi    r3, f13
    addi    r2, r18, 104
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0x3FFF
    stwbrx  r0, 0, r2
    getf    f12, view_window_bottom
    fsubs   f14, f12, f14
    getf    f12, view_window_right
    fsubs   f15, f12, f15
    getf    f12, pmg_apply_window_4         # 4.0
    fmuls   f13, f12, f14
    ftoi    r3, f13
    addi    r2, r18, 80
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0xFFF0000
    stwbrx  r0, 0, r2
    fmuls   f13, f12, f15
    ftoi    r3, f13
    addi    r3, r3, -1
    addi    r2, r18, 80
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFF
    stwbrx  r0, 0, r2
    btst    r16, 30
    beq     .L_5BD4
    getw    r3, view_angle_right
    bl      tan_angle
    fmr     f16, f1
    getw    r3, view_angle_left
    bl      tan_angle
    fmr     f17, f1
    getw    r3, view_angle_bottom
    bl      tan_angle
    fmr     f18, f1
    getw    r3, view_angle_top
    bl      tan_angle
    fmr     f19, f1
    fsubs   f12, f16, f17
    fsubs   f13, f18, f19
    fres    f12, f12
    fres    f13, f13
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x20(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x24(r18)
    fmuls   f1, f17, f12
    fmuls   f2, f19, f13
    fneg    f1, f1
    fneg    f2, f2
    stfs    f1, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x2C(r18)
    stfs    f2, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x28(r18)
    lfs     f1, FLT_0(0)
    fcmpu   cr0, f17, f1
    bge     .L_5A8C
    fcmpu   cr0, f16, f1
    ble     .L_5A8C
    fmuls   f12, f12, f15
    fres    f12, f12
    b       .L_5AAC
.L_5A8C:
    getw    r3, view_angle_right
    getw    r4, view_angle_left
    subf    r3, r4, r3
    bl      tan_angle
    fmr     f12, f1
    fdivs   f12, f12, f15
.L_5AAC:
    lfs     f1, FLT_0(0)
    fcmpu   cr0, f19, f1
    bge     .L_5ACC
    fcmpu   cr0, f18, f1
    ble     .L_5ACC
    fmuls   f13, f13, f14
    fres    f13, f13
    b       .L_5AEC
.L_5ACC:
    getw    r3, view_angle_bottom
    getw    r4, view_angle_top
    subf    r3, r4, r3
    bl      tan_angle
    fmr     f13, f1
    fdivs   f13, f13, f14
.L_5AEC:
    fmuls   f12, f12, f12
    fmuls   f13, f13, f13
    fadds   f12, f12, f13
    fmr     f1, f12
    bl      rsqrt_fast_raw
    fmr     f12, f1
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0xC(r18)
    getw    r3, view_angle_left
    bl      sincos_angle
    fmr     f12, f1
    fmr     f13, f2
    fneg    f12, f12
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x30(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x34(r18)
    getw    r3, view_angle_top
    bl      sincos_angle
    fmr     f12, f1
    fmr     f13, f2
    fneg    f12, f12
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x38(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x3C(r18)
    getw    r3, view_angle_right
    bl      sincos_angle
    fmr     f12, f1
    fmr     f13, f2
    fneg    f13, f13
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x40(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x44(r18)
    getw    r3, view_angle_bottom
    bl      sincos_angle
    fmr     f12, f1
    fmr     f13, f2
    fneg    f13, f13
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x48(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x4C(r18)
    b       .L_5CF8
.L_5BD4:
    getw    r3, view_angle
    srwi    r3, r3, 1
    bl      tan_angle
    fmr     f16, f1
    fdivs   f12, f14, f15
    fmuls   f18, f16, f12
    lfs     f13, FLT_HALF(0)
    fdivs   f12, f13, f16
    fdivs   f13, f13, f18
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x20(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x24(r18)
    lfs     f1, FLT_HALF(0)
    stfs    f1, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x2C(r18)
    stfs    f1, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x28(r18)
    fmuls   f12, f12, f15
    fmuls   f13, f13, f14
    fres    f12, f12
    fres    f13, f13
    fmuls   f12, f12, f12
    fmuls   f13, f13, f13
    fadds   f12, f12, f13
    fmr     f1, f12
    bl      rsqrt_fast_raw
    fmr     f12, f1
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0xC(r18)
    getw    r3, view_angle
    srwi    r3, r3, 1
    bl      sincos_angle
    fmr     f12, f1
    fmr     f13, f2
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x40(r18)
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x30(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x34(r18)
    fneg    f13, f13
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x44(r18)
    fmr     f1, f18
    bl      atan_angle
    bl      sincos_angle
    fmr     f12, f1
    fmr     f13, f2
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x48(r18)
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x38(r18)
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x3C(r18)
    fneg    f13, f13
    stfs    f13, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x4C(r18)
.L_5CF8:
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    return

# Brings changed fog and light into the display list.
func    pmg_apply_light
    enter
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    getf    f13, pmg_apply_light_16         # 16.0
    getf    f12, view_word_70_high
    fmuls   f12, f12, f13
    ftoi    r3, f12
    addi    r2, r18, 112
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0x3FFF0000
    stwbrx  r0, 0, r2
    getf    f12, view_word_70_low
    fmuls   f12, f12, f13
    ftoi    r3, f12
    addi    r2, r18, 112
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0x3FFF
    stwbrx  r0, 0, r2
    getf    f13, pmg_apply_light_8          # 8.0
    getf    f12, spot_y
    fmuls   f12, f12, f13
    ftoi    r3, f12
    addi    r2, r18, 116
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFF
    stwbrx  r0, 0, r2
    getf    f12, spot_x
    fmuls   f12, f12, f13
    ftoi    r3, f12
    addi    r2, r18, 120
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFF
    stwbrx  r0, 0, r2
    getw    r3, spot_ysize
    addi    r2, r18, 116
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0xFF0000
    stwbrx  r0, 0, r2
    getw    r3, spot_xsize
    addi    r2, r18, 120
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0xFF0000
    stwbrx  r0, 0, r2
    getf    f12, spot_extent
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x7C(r18)
    getw    r3, spot_color
    addi    r2, r18, 128
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 11, 0x3800
    stwbrx  r0, 0, r2
    getw    r3, spot_fog_color
    addi    r2, r18, 128
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 8, 0x700
    stwbrx  r0, 0, r2
    getf    f13, pmg_apply_light_256        # 256.0
    getf    f12, fog_scroll_density
    fmuls   f12, f12, f13
    ftoi    r3, f12
    cmpwi   r3, 255
    ble     .L_5EDC
    li      r3, 255
.L_5EDC:
    addi    r2, r18, 128
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFF
    stwbrx  r0, 0, r2
    getf    f13, spot_start_least           # 1e-09
    getf    f12, spot_start
    fsubs   f0, f12, f13
    fsel    f12, f0, f12, f13
    lfs     f13, FLT_1(0)
    fdivs   f12, f13, f12
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x84(r18)
    getw    r3, fog_r
    addi    r2, r18, 136
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0xFF0000
    stwbrx  r0, 0, r2
    getw    r3, fog_g
    addi    r2, r18, 136
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 8, 0xFF00
    stwbrx  r0, 0, r2
    getw    r3, fog_b
    addi    r2, r18, 136
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFF
    stwbrx  r0, 0, r2
    getf    f12, fog_density
    stfs    f12, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x8C(r18)
    getf    f13, pmg_apply_light_256_2      # 256.0
    getf    f12, fog_atten
    fmuls   f12, f12, f13
    ftoi    r3, f12
    cmpwi   r3, 255
    ble     .L_5FA8
    li      r3, 255
.L_5FA8:
    addi    r2, r18, 144
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0xFF0000
    stwbrx  r0, 0, r2
    getf    f12, light_ambient
    fmuls   f12, f12, f13
    ftoi    r3, f12
    cmpwi   r3, 255
    ble     .L_5FE4
    li      r3, 255
.L_5FE4:
    addi    r2, r18, 144
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 8, 0xFF00
    stwbrx  r0, 0, r2
    getf    f12, fog_scroll_atten
    fmuls   f12, f12, f13
    ftoi    r3, f12
    cmpwi   r3, 255
    ble     .L_6020
    li      r3, 255
.L_6020:
    addi    r2, r18, 144
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFF
    stwbrx  r0, 0, r2
    getf    f12, fog_ambient
    fmuls   f12, f12, f13
    ftoi    r3, f12
    cmpwi   r3, 255
    ble     .L_605C
    li      r3, 255
.L_605C:
    addi    r2, r18, 148
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 16, 0xFF0000
    stwbrx  r0, 0, r2
    getf    f13, pmg_apply_light_256_3      # 256.0
    getf    f12, fog_offset
    fmuls   f12, f12, f13
    ftoi    r3, f12
    cmpwi   r3, 0x7FFF
    ble     .L_60A0
    li      r3, 0x7FFF
.L_60A0:
    cmpwi   r3, -0x7FFF
    bge     .L_60AC
    li      r3, -0x7FFF
.L_60AC:
    addi    r2, r18, 148
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFF
    stwbrx  r0, 0, r2
    .ifndef FVIPERS2O
    getw    r4, view_lod
    slwi    r4, r4, 3
    li32    r3, 0x800740
    add     r3, r3, r4
    addi    r2, r18, 92
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFF
    stwbrx  r0, 0, r2
    .endif
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    return

# Brings a changed view matrix into the display list.
func    pmg_apply_view
    enter
    bl      mtx_push
    addr    r3, view_mtx
    bl      mtx_load
    getw    r3, pmg_next_view
    bl      pmg_store_matrix
    getw    r3, pmg_next_view
    putw    r3, view_mtx_no
    addi    r3, r3, 1
    putw    r3, pmg_next_view
    bl      mtx_invert
    addr    r3, view_mtx_inverse
    bl      mtx_store
    bl      mtx_pop
    return

# Brings a changed strength of the light into the display list.
func    pmg_apply_light_power
    getf    f1, light_direct
    stfs    f1, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x1C(r18)
    blr

# Brings a changed light direction into the display list.
func    pmg_apply_light_dir
    enter
    bl      mtx_push
    addr    r3, view_mtx
    bl      mtx_load
    getf    f5, light_dir_x
    getf    f6, light_dir_y
    getf    f7, light_dir_z
    fmr     f1, f5
    fmr     f2, f6
    fmr     f3, f7
    bl      mtx_mul_vec
    fmr     f5, f1
    fmr     f6, f2
    fmr     f7, f3
    fmuls   f1, f5, f5
    fmadds  f1, f6, f6, f1
    fmadds  f1, f7, f7, f1
    mcrfs   cr0, cr4
    beq     .L_6214
    bl      rsqrt_fast
    fmuls   f5, f1, f5
    fmuls   f6, f1, f6
    fmuls   f7, f1, f7
    b       .L_6220
.L_6214:
    fmr     f5, f1
    fmr     f6, f1
    fmr     f7, f1
.L_6220:
    fmr     f1, f7
    fneg    f2, f5
    fmr     f3, f6
    stfs    f1, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x10(r18)
    stfs    f2, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x14(r18)
    stfs    f3, 0(r19)
    lwbrx   r0, 0, r19
    stw     r0, 0x18(r18)
    bl      mtx_pop
    return

# Opens a node of the display list with the state set so far.
func    pmg_open_node
    enter
    push    r16, r17, r18, r19
    getw    r16, pmg_flags
    addr    r18, pmg_viewport
    addr    r19, pmg_float_tmp
    btst    r16, 29
    rlwinm  r16, r16, 0, ~0x20000000
    bnel    pmg_apply_viewport
    btst    r16, 28
    rlwinm  r16, r16, 0, ~0x10000000
    bnel    pmg_apply_window
    btst    r16, 27
    rlwinm  r16, r16, 0, ~0x8000000
    bnel    pmg_apply_view
    btst    r16, 26
    rlwinm  r16, r16, 0, ~0x4000000
    bnel    pmg_apply_light_power
    btst    r16, 25
    rlwinm  r16, r16, 0, ~0x2000000
    bnel    pmg_apply_light_dir
    btst    r16, 24
    rlwinm  r16, r16, 0, ~0x1000000
    bnel    pmg_apply_light
    putw    r16, pmg_flags
    pop     r16, r17, r18, r19
    addr    r5, pmg_viewport
    getw    r6, pmg_next_viewport
    addi    r3, r6, 58
    addi    r2, r5, 4
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFF
    stwbrx  r0, 0, r2
    addi    r3, r6, 48
    addi    r2, r5, 8
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFF
    stwbrx  r0, 0, r2
    getw    r0, pmg_ram, r2
    rlwinm  r2, r6, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r5
    li      r9, 48
.L_6350:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_6350
    addi    r6, r6, 48
    getw    r4, pmg_scale_stack
    getw    r3, pmg_node_scale
    btst    r3, 0
    beq     .L_638C
    getw    r4, pmg_scale
.L_638C:
    addr    r3, pmg_scale_stack
    stwu    r4, 4(r3)
    putw    r3, pmg_scale_sp
    getw    r3, pmg_flags
    btst    r3, 19
    bne     .L_64BC
    addi    r1, r1, -48
    mr      r5, r1
    addr    r3, default_node
    mr      r2, r3
    mr      r10, r5
    li      r9, 10
.L_63CC:
    lwz     r0, 0(r2)
    stwbrx  r0, 0, r10
    addi    r2, r2, 4
    addi    r10, r10, 4
    addic.  r9, r9, -1
    bne     .L_63CC
    li      r3, 5
    addi    r2, r5, 0
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0x7
    stwbrx  r0, 0, r2
    li      r0, 0
    getw    r3, pmg_node_scale
    putw    r0, pmg_node_scale
    addi    r2, r5, 4
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFFFF
    stwbrx  r0, 0, r2
    getw    r3, texture_offset
    rlwinm  r0, r3, 0, ~0x8000
    putw    r0, texture_offset
    addi    r2, r5, 8
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFF
    stwbrx  r0, 0, r2
    getw    r0, pmg_color_table, r2
    getw    r3, view_mtx_no
    or      r3, r3, r0
    addi    r2, r5, 12
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFFFF
    stwbrx  r0, 0, r2
    getw    r3, pmg_next_list
    addi    r2, r5, 28
    lwbrx   r0, 0, r2
    rlwimi  r0, r3, 0, 0xFFFFFF
    stwbrx  r0, 0, r2
    li      r3, 0
    putw    r3, pmg_list_last
    getw    r0, pmg_ram, r2
    rlwinm  r2, r6, 2, 0xFDFFFFFF
    add     r2, r2, r0
    mr      r10, r5
    li      r9, 10
.L_64A0:
    lwz     r0, 0(r10)
    stw     r0, 0(r2)
    addi    r10, r10, 4
    addi    r2, r2, 4
    addic.  r9, r9, -1
    bne     .L_64A0
    addi    r1, r1, 48
.L_64BC:
    addi    r6, r6, 10
    putw    r6, pmg_next_viewport
    return

# Closes the open node.
func    pmg_close_node
    enter
    getw    r3, pmg_flags
    btst    r3, 19
    bne     .L_64F8
    bl      pmg_end_list
.L_64F8:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   pmg_apply_window_16
    .float  16.0

entry   pmg_apply_window_4
    .float  4.0

entry   pmg_apply_light_16
    .float  16.0

entry   pmg_apply_light_8
    .float  8.0

entry   pmg_apply_light_256
    .float  256.0

entry   spot_start_least
    .byte   48, 137, 112, 95

entry   pmg_apply_light_256_2
    .float  256.0

entry   pmg_apply_light_256_3
    .float  256.0

# Used by pmg_init_viewport.
entry   default_viewport
    .float  0.0, 0.0, 0.0, 174.56111, -1.0, 0.0
    .float  0.0, 1.0, 0.5, 0.63997084, 0.5, 0.5
    .float  0.70710677, 0.70710677, 0.6156615, 0.7880108, 0.70710677, -0.70710677
    .float  0.6156615, -0.7880108
    .2byte  1536, 1984, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .2byte  0, 0, 0, 3, 0, 0, 32, 1536, 32, 1984, 0, 0
    .2byte  0, 0, 20078, 27432, 0, 0, 14119, -14932, 0, 19456, 255, -85
    .2byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .2byte  0, 0, 0, 0, 0, 0, 0, 0

# Used by pmg_open_node.
entry   default_node
    .4byte  5, 0, 32768, 0, 0, 0, 0
    .2byte  1024, 0, 256, 0, 32767, 32767
