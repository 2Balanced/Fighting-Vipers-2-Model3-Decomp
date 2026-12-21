/* FUNC 0x2718 0xA08 */
/* DATA 0x110760 */
# Sine, cosine and roots
#
# Angles have 16 bits: 65536 is a full turn. Sine, tangent, arcsine and arctangent come from
# tables in the CROM; only the routines with float in their names take radians, and compute
# polynomials. Roots start with the processor's estimate, which Newton's method makes better. At
# the end there is hash2, which turns two numbers into random-looking ones.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Cosine of the angle r3 (65536 is a full turn), in f1.
func    cos_angle
    addi    r4, r3, 0x4000
    b       sin_angle_r4

# Sine of the angle r3, in f1, from the table of a quarter turn in the ROM.
func    sin_angle
    mr      r4, r3
entry   sin_angle_r4
    andi.   r0, r4, 0x4000
    addr    r5, CROM_SINE
    rlwinm  r6, r4, 2, 0xFFFC
    beq     .L_2740
    addis   r5, r5, 0x1
    neg     r6, r6
.L_2740:
    andi.   r0, r4, 0x8000
    lfsx    f1, r6, r5
    beq     .L_2750
    fnabs   f1, f1
.L_2750:
    blr

# Sine in f1 and cosine in f2 of the angle r3.
func    sincos_angle
    rlwinm  r5, r3, 16, 0xC0000000
    mtcrf   0x80, r5
    lis     r4, CROM_SINE@ha
    crxor   4*cr0+eq, 4*cr0+lt, 4*cr0+gt
    addi    r4, r4, CROM_SINE@l
    rlwinm  r5, r3, 2, 0xFFFC
    ble     .L_2778
    neg     r5, r5
    addis   r5, r5, 0x1
.L_2778:
    neg     r6, r5
    addis   r6, r6, 0x1
    lfsx    f1, r5, r4
    lfsx    f2, r6, r4
    bge     .L_2790
    fnabs   f1, f1
.L_2790:
    bne     .L_2798
    fnabs   f2, f2
.L_2798:
    blr

# Sine in f1 and cosine in f2 of the angle f1 in radians, by the polynomial sincos_coeffs.
func    sincos_float
    enter
    addi    r1, r1, -32
    stfs    f12, 0(r1)
    stfs    f13, 4(r1)
    stfs    f14, 8(r1)
    stfs    f15, 0xC(r1)
    stfs    f16, 0x10(r1)
    stfs    f17, 0x14(r1)
    stfs    f18, 0x18(r1)
    stfs    f19, 0x1C(r1)
    bl      mtx_push
    addi    r1, r1, -16
    mfcr    r9
    addr    r10, sincos_coeffs
    lfdu    f20, 8(r10)
    lfdu    f21, 8(r10)
    lfdu    f22, 8(r10)
    lfdu    f23, 8(r10)
    lfdu    f24, 8(r10)
    lfdu    f25, 8(r10)
    lfdu    f26, 8(r10)
    lfdu    f27, 8(r10)
    lfdu    f28, 8(r10)
    lfdu    f29, 8(r10)
    lfdu    f30, 8(r10)
    lfdu    f31, 8(r10)
    lfdu    f12, 8(r10)
    lfsu    f14, 8(r10)
    fmul    f12, f12, f1
    fctiw   f1, f12
    stfiwx  f1, 0, r1
    lwzx    r8, 0, r1
    andis.  r0, r8, 0x8000
    mr      r3, r8
    lfs     f1, 4(r10)
    beq     .L_2840
    neg     r3, r3
    fneg    f1, f1
.L_2840:
    stfd    f1, 0(r1)
    stw     r3, 4(r1)
    mtcrf   1, r8
    lfd     f2, 0(r1)
    fsub    f1, f2, f1
    fsub    f12, f12, f1
    fadd    f12, f12, f12
    fmul    f13, f12, f12
    fmul    f13, f13, f14
    bns     cr7, .L_286C
    fneg    f12, f12
.L_286C:
    fmul    f15, f13, f13
    fmadd   f20, f13, f21, f20
    fmadd   f26, f13, f27, f26
    fmul    f16, f15, f13
    fmadd   f20, f15, f22, f20
    fmadd   f26, f15, f28, f26
    fmul    f17, f15, f15
    fmadd   f20, f16, f23, f20
    fmadd   f26, f16, f29, f26
    fmul    f18, f16, f15
    fmadd   f20, f17, f24, f20
    fmadd   f26, f17, f30, f26
    fmadd   f20, f18, f25, f20
    fmadd   f26, f18, f31, f26
    fmul    f20, f20, f12
    bne     cr7, .L_28B4
    fneg    f26, f26
    fneg    f20, f20
.L_28B4:
    bns     cr7, .L_28C4
    fmr     f1, f26
    fmr     f2, f20
    b       .L_28CC
.L_28C4:
    fmr     f1, f20
    fmr     f2, f26
.L_28CC:
    mtcrf   0xff, r9
    addi    r1, r1, 16
    bl      mtx_pop
    lfs     f12, 0(r1)
    lfs     f13, 4(r1)
    lfs     f14, 8(r1)
    lfs     f15, 0xC(r1)
    lfs     f16, 0x10(r1)
    lfs     f17, 0x14(r1)
    lfs     f18, 0x18(r1)
    lfs     f19, 0x1C(r1)
    addi    r1, r1, 32
    return

# Tangent of the angle r3, in f1, from the table in the ROM.
func    tan_angle
    addr    r4, CROM_TANGENT
    andi.   r0, r3, 0x4000
    rlwinm  r5, r3, 2, 0xFFFC
    beq     .L_2934
    addis   r4, r4, 0x1
    neg     r5, r5
    lfsx    f1, r5, r4
    fnabs   f1, f1
    b       .L_2938
.L_2934:
    lfsx    f1, r5, r4
.L_2938:
    blr

# Arcsine of f1 as an angle in r3 (65536 is a full turn).
func    asin_angle
    addi    r1, r1, -16
    mfcr    r6
    lfs     f3, FLT_1(0)
    stw     r6, 4(r1)
    fabs    f4, f1
    fadds   f5, f3, f4
    stfs    f5, 0(r1)
    frsp    f1, f1
    lwz     r3, 0(r1)
    mcrfs   cr4, cr4
    slwi    r4, r3, 9
    nor     r4, r4, r4
    fcmpu   cr2, f4, f3
    cntlzw  r4, r4
    cmpwi   r4, 9
    addi    r5, r4, 20
    blt     .L_2988
    li      r4, 9
    li      r5, 29
.L_2988:
    rotlwi  r4, r4, 10
    rlwnm   r5, r3, r5, 0x7F8
    addr    r6, CROM_ARCSINE
    add     r5, r4, r5
    lfsux   f2, r5, r6
    lfs     f3, 4(r5)
    blt+    cr2, .L_29B4
    getf    f4, asin_angle_16384            # 16384.0
    b       .L_29B8
.L_29B4:
    fmadds  f4, f4, f2, f3
.L_29B8:
    bge     cr4, .L_29C0
    fnabs   f4, f4
.L_29C0:
    fctiw   f4, f4
    stfiwx  f4, 0, r1
    lwz     r3, 0(r1)
    lwz     r6, 4(r1)
    mtcrf   0x28, r6
    addi    r1, r1, 16
    blr

# Arctangent of f1 as an angle in r3.
func    atan_angle
    addr    r4, atan_angle_consts
    lfs     f3, FLT_1(0)
    fabs    f2, f1
    frsp    f1, f1
    addi    r1, r1, -16
    mfcr    r3
    stw     r3, 4(r1)
    mcrfs   cr6, cr3
    mcrfs   cr7, cr4
    bso     cr6, .L_2A68
    bso     cr7, .L_2A70
    beq     cr7, .L_2A68
    fcmpu   cr0, f2, f3
    beq     .L_2A84
    ble     .L_2A20
    fres    f2, f2
.L_2A20:
    fadds   f3, f2, f3
    stfs    f3, 0(r1)
    lwz     r3, 0(r1)
    rlwinm  r3, r3, 24, 0x7FF8
    addis   r3, r3, CROM_ARCTANGENT@ha
    addi    r3, r3, CROM_ARCTANGENT@l
    lfs     f4, 0(r3)
    lfs     f3, 4(r3)
    fmadds  f2, f2, f4, f3
    ble     .L_2A50
    lfs     f3, 0x20(r4)
    fsubs   f2, f3, f2
.L_2A50:
    bgt     cr7, .L_2A58
    fneg    f2, f2
.L_2A58:
    fctiw   f2, f2
    stfiwx  f2, 0, r1
    lwz     r3, 0(r1)
    b       .L_2A94
.L_2A68:
    li      r3, 0
    b       .L_2A94
.L_2A70:
    mfcr    r3
    rlwinm  r3, r3, 12, 0x8000
    ori     r3, r3, 0x4000
    extsh   r3, r3
    b       .L_2A94
.L_2A84:
    mfcr    r3
    rlwinm  r3, r3, 28, 0x80000000
    srawi   r3, r3, 17
    ori     r3, r3, 0x2000
.L_2A94:
    lwz     r4, 4(r1)
    mtcrf   3, r4
    addi    r1, r1, 16
    blr

# Angle of the direction (f1, f2) in r3: the arctangent of f2 / f1 in the right quadrant.
func    atan2_angle
    mfcr    r4
    addi    r1, r1, -16
    stw     r5, 8(r1)
    frsp    f1, f1
    stw     r4, 4(r1)
    mcrfs   cr7, cr4
    mcrfs   cr6, cr3
    frsp    f2, f2
    bso     cr7, .L_2B78
    mcrfs   cr5, cr4
    mcrfs   cr4, cr3
    bso     cr5, .L_2B80
    bne+    cr7, .L_2AE0
    bne+    cr5, .L_2AE0
    b       .L_2BC4
.L_2AE0:
    crxor   4*cr3+lt, 4*cr5+lt, 4*cr7+lt
    fabs    f3, f1
    fabs    f4, f2
    fcmpu   cr0, f3, f4
    beq     .L_2BCC
    bgt     .L_2B00
    fabs    f3, f2
    fabs    f4, f1
.L_2B00:
    crmove  4*cr3+un, 4*cr0+lt
    fdivs   f5, f4, f3
    stfs    f5, 0(r1)
    lwz     r3, 0(r1)
    rlwinm  r5, r3, 0, 0x7FFFFF
    oris    r5, r5, 0x80
    rlwinm  r4, r3, 9, 0xFF
    subfic  r4, r4, 135
    rlwinm. r0, r4, 0, 0xFFFFFFE0
    beq     .L_2B2C
    ori     r4, r4, 0x20
.L_2B2C:
    srw     r4, r5, r4
    rlwinm  r4, r4, 0, 0x7FF8
    addis   r4, r4, CROM_ARCTANGENT@ha
    addi    r4, r4, CROM_ARCTANGENT@l
    lfs     f3, 0(r4)
    lfs     f4, 4(r4)
    fmadds  f5, f5, f3, f4
    fctiw   f5, f5
    stfiwx  f5, 0, r1
    lwz     r3, 0(r1)
    bns     cr3, .L_2B5C
    subfic  r3, r3, 0x4000
.L_2B5C:
    bge     cr3, .L_2B6C
    neg     r3, r3
    addi    r3, r3, -0x8000
    addis   r3, r3, 0x1
.L_2B6C:
    bge     cr5, .L_2B74
    addi    r3, r3, -0x8000
.L_2B74:
    b       .L_2BDC
.L_2B78:
    mcrfs   cr5, cr4
    mcrfs   cr4, cr3
.L_2B80:
    crand   4*cr2+lt, 4*cr6+un, 4*cr7+un
    blt     cr2, .L_2BC4
    crand   4*cr2+gt, 4*cr4+un, 4*cr5+un
    bgt     cr2, .L_2BC4
    bns     cr7, .L_2BA0
    bns     cr5, .L_2BB4
    crxor   4*cr3+lt, 4*cr5+lt, 4*cr7+lt
    b       .L_2BCC
.L_2BA0:
    crxor   4*cr3+lt, 4*cr5+lt, 4*cr7+lt
    mfcr    r3
    rlwinm  r3, r3, 28, 0x8000
    ori     r3, r3, 0x4000
    b       .L_2BDC
.L_2BB4:
    crxor   4*cr3+lt, 4*cr5+lt, 4*cr7+lt
    mfcr    r3
    rlwinm  r3, r3, 28, 0x8000
    b       .L_2BDC
.L_2BC4:
    xor     r4, r4, r4
    b       .L_2BDC
.L_2BCC:
    crmove  4*cr5+gt, 4*cr3+lt
    mfcr    r3
    rlwinm  r3, r3, 4, 0xC000
    ori     r3, r3, 0x2000
.L_2BDC:
    extsh   r3, r3
    lwz     r4, 4(r1)
    mtcrf   0xff, r4
    lwz     r5, 8(r1)
    addi    r1, r1, 16
    blr

# The same in radians, in f1.
func    atan2_float
    pushf   f12
    mfcr    r10
    mflr    r9
    getf    f12, quarter_pi_single          # 0.7853982
    addr    r3, atan_coeffs
    lfd     f12, -8(r3)
    frsp    f3, f1
    mcrfs   cr2, cr3
    mcrfs   cr3, cr4
    frsp    f4, f2
    mcrfs   cr4, cr3
    mcrfs   cr5, cr4
    crand   4*cr6+lt, 4*cr2+un, 4*cr3+un
    crand   4*cr6+gt, 4*cr4+un, 4*cr5+un
    bso     cr3, .L_2CC8
    bso     cr5, .L_2CC8
    bne+    cr3, .L_2C4C
    bne+    cr5, .L_2C4C
    b       .L_2D04
.L_2C4C:
    fabs    f3, f1
    fabs    f4, f2
    fcmpu   cr0, f3, f4
    beq     .L_2CB0
    bgt     .L_2C6C
    fmr     f3, f1
    fmr     f1, f2
    fmr     f2, f3
.L_2C6C:
    crmove  4*cr7+un, 4*cr0+lt
    fdiv    f1, f2, f1
    fadd    f12, f12, f12
    bl      atan_poly
    bge     cr5, .L_2C84
    fneg    f12, f12
.L_2C84:
    bns     cr7, .L_2C90
    fsub    f1, f12, f1
    b       .L_2C9C
.L_2C90:
    bge     cr3, .L_2C9C
    fadd    f2, f12, f12
    fadd    f1, f2, f1
.L_2C9C:
    mtcrf   0x3f, r10
    mtlr    r9
    popf    f12
    blr
.L_2CB0:
    bge     cr3, .L_2CBC
    fadd    f1, f12, f12
    fadd    f1, f1, f12
.L_2CBC:
    bge-    cr5, .L_2C9C
    fneg    f1, f1
    b       .L_2C9C
.L_2CC8:
    blt     cr6, .L_2D04
    bgt     cr6, .L_2D04
    bns     cr3, .L_2CF4
    bns     cr5, .L_2CDC
    b       .L_2CB0
.L_2CDC:
    fsub    f1, f12, f12
    bge     cr3, .L_2C9C
    fadd    f2, f12, f12
    fadd    f2, f2, f2
    fneg    f1, f2
    b       .L_2C9C
.L_2CF4:
    fadd    f1, f12, f12
    bge     cr5, .L_2C9C
    fneg    f1, f1
    b       .L_2C9C
.L_2D04:
    fsub    f1, f12, f12
    b       .L_2C9C

# The arctangent of f1, at most 1, for atan2_float: one polynomial divided by another.
func    atan_poly
    fmul    f9, f1, f1
    addr    r3, quarter_pi
    lfdu    f2, 8(r3)
    lfdu    f3, 8(r3)
    lfdu    f4, 8(r3)
    lfdu    f5, 8(r3)
    lfdu    f6, 8(r3)
    lfdu    f7, 8(r3)
    lfdu    f8, 8(r3)
    fmadd   f10, f9, f2, f3
    fmadd   f11, f1, f1, f6
    fmadd   f10, f9, f10, f4
    fmadd   f11, f9, f11, f7
    fmadd   f10, f9, f10, f5
    fmadd   f11, f9, f11, f8
    fdiv    f10, f10, f11
    fmul    f1, f1, f10
    blr

# The integer r3 as a double in f1, put together by hand. Nothing calls it.
func    int_to_double
    addi    r1, r1, -16
    rotlwi. r4, r3, 0
    beq     .L_2D9C
    bgt     .L_2D6C
    neg     r4, r4
.L_2D6C:
    cntlzw  r6, r4
    rlwnm   r5, r4, r6, 0xFFFFFFFF
    slwi    r4, r5, 21
    stw     r4, 4(r1)
    rlwinm  r5, r5, 21, 0xFFFFF
    subfic  r6, r6, 0x41E
    slwi    r6, r6, 20
    bgt     .L_2D90
    oris    r6, r6, 0x8000
.L_2D90:
    or      r6, r5, r6
    stw     r6, 0(r1)
    b       .L_2DA4
.L_2D9C:
    stw     r3, 4(r1)
    stw     r3, 0(r1)
.L_2DA4:
    lfd     f1, 0(r1)
    addi    r1, r1, 16
    blr

# Square root of f1. f5 to f11 keep their values, f2 to f4 don't.
func    sqrt_fast
    enter
    pushf   f5, f6, f7, f8
    pushf   f9, f10, f11
    bl      sqrt_fast_raw
    popf    f9, f10, f11
    popf    f5, f6, f7, f8
    return

# The same without keeping any of them.
func    sqrt_fast_raw
    frsp    f1, f1
    mcrfs   cr1, cr4
    mcrfs   cr0, cr3
    lfs     f2, FLT_HALF(0)
    fadds   f3, f2, f2
    mflr    r3
    fmr     f6, f1
    fadds   f3, f3, f2
    bso     cr1, .L_2E58
    bso     float_special_zero
    ble     cr1, float_special_zero
    bl      rsqrt_step3
    mtlr    r3
    fmul    f1, f1, f6
    frsp    f1, f1
    blr
.L_2E58:
    bc      13, 5, float_special_inf
    bc      13, 4, float_special_zero
    b       float_special

# 1 over the square root of f1. f5 to f11 keep their values, f2 to f4 don't.
func    rsqrt_fast
    enter
    pushf   f5, f6, f7, f8
    pushf   f9, f10, f11
    bl      rsqrt_fast_raw
    popf    f9, f10, f11
    popf    f5, f6, f7, f8
    return

# The same without keeping any of them.
func    rsqrt_fast_raw
    frsp    f1, f1
    mcrfs   cr1, cr4
    mcrfs   cr0, cr3
    lfs     f2, FLT_HALF(0)
    fadds   f3, f2, f2
    mflr    r3
    fadds   f3, f3, f2
    bso     .L_2F04
    ble     cr1, float_special_inf
    bso     cr1, float_special_zero
    bl      rsqrt_step3
    mtlr    r3
    frsp    f1, f1
    blr
.L_2F04:
    bc      5, 7, float_special_inf
    b       float_special
    .space  20

# 1 over the square root of f1: the processor's estimate and two steps of Newton's method.
func    rsqrt_step2
    fmuls   f4, f2, f1
    frsqrte f1, f1
    fmuls   f5, f1, f1
    fnmsubs f5, f5, f4, f3
    fmuls   f1, f1, f5
    fmuls   f5, f1, f1
    fnmsubs f5, f5, f4, f3
    fmuls   f1, f1, f5
    blr
    .space  28

# The same with three steps.
func    rsqrt_step3
    fmul    f4, f2, f1
    frsqrte f1, f1
    fmul    f5, f1, f1
    fnmsub  f5, f5, f4, f3
    fmul    f1, f1, f5
    fmul    f5, f1, f1
    fnmsub  f5, f5, f4, f3
    fmul    f1, f1, f5
    fmul    f5, f1, f1
    fnmsub  f5, f5, f4, f3
    fmul    f1, f1, f5
    blr

# Brings the vector f6-f8 to length 1 and returns its old length in f1. f2 and f3 must be 0.5 and
# 1.5.
func    normalize_f6
    mflr    r10
    fmul    f9, f6, f6
    fsubs   f11, f2, f2
    fmadd   f9, f7, f7, f9
    fmadd   f9, f8, f8, f9
    frsp    f1, f9
    bl      rsqrt_step3
    fmul    f9, f9, f1
    frsp    f9, f9
    fmul    f6, f6, f1
    fmul    f7, f7, f1
    fmul    f8, f8, f1
    mtlr    r10
    frsp    f6, f6
    frsp    f7, f7
    frsp    f8, f8
    fabs    f3, f6
    fabs    f4, f7
    fabs    f5, f8
    fsel    f6, f3, f6, f11
    fsel    f7, f4, f7, f11
    fsel    f8, f5, f8, f11
    fsel    f1, f9, f9, f11
    blr

# Turns the point f1, f2 by the angle r3.
func    rotate_2d
    fmr     f3, f1
    mflr    r7
    fmr     f4, f2
    bl      sincos_angle
    mtlr    r7
    fmuls   f5, f3, f2
    fmuls   f2, f4, f2
    fmadds  f2, f3, f1, f2
    fnmsubs f1, f4, f1, f5
    blr

# Returns a counter of the book-keeping record and adds one to it.
func    next_play_count
    addr    r5, bookkeep
    lwz     r3, 0x38(r5)
    addi    r4, r3, 1
    stw     r4, 0x38(r5)
    blr

# Mixes r3 and r4 into a random-looking pair: the routine psdes of "Numerical Recipes", four
# rounds.
func    hash2
    b       hash2_rounds

# The same as a float from 0 up to 1. Nothing calls it.
func    hash2_float
    lfs     f2, FLT_1(0)
    mflr    r10
    bl      hash2_rounds
    mtlr    r10
    lis     r4, 0x3F80
    rlwimi  r3, r4, 0, 0xFF800000
    stwu    r3, -0x10(r1)
    popf    f1
    fsubs   f1, f1, f2
    blr

# The four rounds of hash2.
func    hash2_rounds
    mflr    r9
    li32    r5, 0xBAA96887
    li32    r6, 0x4B0F3B58
    bl      hash2_round
    li32    r5, 0x1E17D32C
    li32    r6, 0xE874F0C3
    bl      hash2_round
    li32    r5, 0x3BCDC3C
    li32    r6, 0x6955C5A6
    bl      hash2_round
    li32    r5, 0xF33D1B2
    li32    r6, 0x55A7CA46
    mtlr    r9

# One round of hash2, with two constants from the tables.
func    hash2_round
    addi    r0, r3, 0
    xor     r7, r3, r5
    rlwinm  r3, r7, 0, 0xFFFF
    srwi    r7, r7, 16
    mullw   r8, r7, r3
    mullw   r7, r7, r7
    mullw   r3, r3, r3
    nor     r7, r7, r7
    add     r3, r3, r7
    rotlwi  r3, r3, 16
    xor     r3, r3, r6
    add     r3, r3, r8
    xor     r3, r4, r3
    mr      r4, r0
    blr

# Results for arguments the functions above cannot take: not a number, 0, plus and minus infinity.
func    float_special
    lis     r0, 0x7FFF
    b       .L_3110
entry   float_special_zero
    li      r0, 0
    b       .L_3110
entry   float_special_inf
    lis     r0, 0x7F80
    b       .L_3110
    lis     r0, 0xFF80
    b       .L_3110
.L_3110:
    stwu    r0, -0x10(r1)
    popf    f1
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by atan_angle.
entry   atan_angle_consts
    .float  1.0; .byte   0, 0, 0, 0
    .float  1.9267766; .byte   102, 127, 59, 205
    .float  2.142699; .byte   84, 68, 45, 24
    .float  1.9463495; .byte   84, 68, 45, 24
    .float  16384.0; .byte   71, 128, 0, 64
    .float  6.1366196; .byte   109, 201, 200, 131
    .float  1.9303368; .byte   101, 43, 130, 254

# Used by sincos_float.
entry   sincos_coeffs
    .2byte  32640, 0, 0, 0; .float  1.8213495; .2byte  21572, 11343; .float  1.5364909
        .2byte  -6619, 4639
    .2byte  16260, 26300, 26313, -31443; .float  0.699908; .2byte  15031, 8252; .float  0.41606927
        .2byte  6791, -20444
    .2byte  15981, -12870, 6740, -325; .float  1.8749999; .2byte  -1, -901; .float  1.7792125
        .2byte  -13891, 11501
    .2byte  16304, 15391, 1870, 495; .float  0.89595383; .2byte  -23793, -28901
        .float  0.55515265; .2byte  -12118, -8980
    .2byte  16042, 3810, 4397, 25765; .float  1.7841549; .2byte  28105, -14205; .float  -0.5
        .2byte  22912, 0

entry   asin_angle_16384
    .float  16384.0

# Used by atan2_float.
entry   quarter_pi_single
    .float  0.7853982, 0.0, 0.0

# Used by atan_poly.
entry   quarter_pi
    .2byte  16361, 8699, 21572, 11544

# Used by atan2_float.
entry   atan_coeffs
    .float  1.5494153; .2byte  13034, -30769
    .float  2.3581889; .2byte  2567, 29439
    .float  2.858433; .2byte  6999, 2419
    .float  2.8204832; .2byte  18562, 6385
    .float  2.611078; .2byte  -32101, -10357
    .float  2.9652605; .2byte  -16026, 9220
    .float  2.8204832; .2byte  19124, 8893
