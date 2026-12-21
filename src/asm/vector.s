/* FUNC 0x80DC 0xED4 */
/* DATA 0x110AE4 */
# Vectors and matrices for C
#
# C functions get several numbers back through a pointer, so most routines of matrix.s and math.s
# have a twin here that stores its result. There is also a set of arithmetic with vectors:
# products, lengths, distances, sums. Many come twice, with the numbers in registers and, as _at,
# with pointers to them. The game uses few of them.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Stores the sine and cosine of the angle r3 at r4.
func    sincos_angle_to
    enter
    stw     r4, 4(r1)
    bl      sincos_angle
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    blr

# Moves the current matrix by -f1, -f2, -f3 along its own axes. Nothing calls it.
func    mtx_translate_back
    enter
    fneg    f1, f1
    fneg    f2, f2
    fneg    f3, f3
    bl      mtx_translate
    return

# Moves the current matrix by f1 along its X axis. Nothing calls it.
func    mtx_move_x
    enter
    fmadds  f29, f20, f1, f29
    fmadds  f30, f21, f1, f30
    fmadds  f31, f22, f1, f31
    return

# Moves the current matrix by f1 along its Y axis.
func    mtx_move_y
    enter
    fmadds  f29, f23, f1, f29
    fmadds  f30, f24, f1, f30
    fmadds  f31, f25, f1, f31
    return

# Moves the current matrix by f1 along its Z axis.
func    mtx_move_z
    enter
    fmadds  f29, f26, f1, f29
    fmadds  f30, f27, f1, f30
    fmadds  f31, f28, f1, f31
    return

# mtx_rot_x for C.
func    mtx_turn_x
    enter
    bl      mtx_rot_x
    return

# Turns the current matrix about its X axis by -r3. Nothing calls it.
func    mtx_turn_x_back
    enter
    neg     r3, r3
    bl      mtx_rot_x
    return

# mtx_rot_y for C.
func    mtx_turn_y
    enter
    bl      mtx_rot_y
    return

# Turns the current matrix about its Y axis by -r3. Nothing calls it.
func    mtx_turn_y_back
    enter
    neg     r3, r3
    bl      mtx_rot_y
    return

# mtx_rot_z for C.
func    mtx_turn_z
    enter
    bl      mtx_rot_z
    return

# Turns the current matrix about its Z axis by -r3. Nothing calls it.
func    mtx_turn_z_back
    enter
    neg     r3, r3
    bl      mtx_rot_z
    return

# Scales the current matrix by f1 along its X axis.
func    mtx_scale_x
    enter
    fmuls   f20, f20, f1
    fmuls   f21, f21, f1
    fmuls   f22, f22, f1
    return

# Scales the current matrix by f1 along its Y axis. Nothing calls it.
func    mtx_scale_y
    enter
    fmuls   f23, f23, f1
    fmuls   f24, f24, f1
    fmuls   f25, f25, f1
    return

# Scales the current matrix by f1 along its Z axis.
func    mtx_scale_z
    enter
    fmuls   f26, f26, f1
    fmuls   f27, f27, f1
    fmuls   f28, f28, f1
    return

# Square of the sine of the angle r3. Nothing calls it.
func    sin_squared
    enter
    bl      sin_angle
    fmuls   f1, f1, f1
    return

# Square of the cosine of the angle r3. Nothing calls it.
func    cos_squared
    enter
    bl      cos_angle
    fmuls   f1, f1, f1
    return

# Stores the sine of f1 (radians) as a double at r4, the cosine after it. Nothing calls it.
func    sincos_float_to
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    bl      sincos_float
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    leave
    stfd    f1, 0(r4)
    stfd    f2, 8(r4)
    blr

# atan2_float for C. Nothing calls it.
func    atan2_float_c
    enter
    bl      atan2_float
    return

# atan2_float of the float at r3 and the third float at r4. Nothing calls it.
func    atan2_float_at
    lfs     f1, 0(r3)
    lfs     f2, 8(r4)
    enter
    bl      atan2_float
    return

# A random word: the hash of the frame counter and the play counter.
func    random_hash
    enter
    bl      next_play_count
    mr      r4, r3
    getw    r3, frame_count
    bl      hash2
    return

# Dot product of f1-f3 and f4-f6. Nothing calls it.
func    dot3
    fmuls   f1, f1, f4
    fmadds  f1, f2, f5, f1
    fmadds  f1, f3, f6, f1
    blr

# The same for the vectors at r3 and r4. Nothing calls it.
func    dot3_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f4, 0(r4)
    lfs     f5, 4(r4)
    lfs     f6, 8(r4)
    fmuls   f1, f1, f4
    fmadds  f1, f2, f5, f1
    fmadds  f1, f3, f6, f1
    blr

# Dot product of f1, f2 and f3, f4. Nothing calls it.
func    dot2
    fmuls   f1, f1, f3
    fmadds  f1, f2, f4, f1
    blr

# The same for the vectors at r3 and r4. Nothing calls it.
func    dot2_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 0(r4)
    lfs     f4, 4(r4)
    fmuls   f1, f1, f3
    fmadds  f1, f2, f4, f1
    blr

# Stores the cross product of f1-f3 and f4-f6 at r3. Nothing calls it.
func    cross3
    push    r3
    fmuls   f7, f5, f3
    fmuls   f8, f6, f1
    fmuls   f9, f4, f2
    fmsubs  f7, f2, f6, f7
    fmsubs  f8, f3, f4, f8
    fmsubs  f9, f1, f5, f9
    pop     r3
    stfs    f7, 0(r3)
    stfs    f8, 4(r3)
    stfs    f9, 8(r3)
    blr

# Stores the cross product of the vectors at r3 and r4 at r5. Nothing calls it.
func    cross3_at
    push    r5
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f4, 0(r4)
    lfs     f5, 4(r4)
    lfs     f6, 8(r4)
    fmuls   f7, f5, f3
    fmuls   f8, f6, f1
    fmuls   f9, f4, f2
    fmsubs  f7, f2, f6, f7
    fmsubs  f8, f3, f4, f8
    fmsubs  f9, f1, f5, f9
    pop     r5
    stfs    f7, 0(r5)
    stfs    f8, 4(r5)
    stfs    f9, 8(r5)
    blr

# Stores f1-f3, brought to length 1, at r3. Nothing calls it.
func    normalize3
    fmr     f8, f1
    fmr     f9, f2
    fmr     f10, f3
    enter
    stw     r3, 4(r1)
    fmuls   f1, f8, f8
    fmadds  f1, f9, f9, f1
    fmadds  f1, f10, f10, f1
    mcrfs   cr0, cr4
    beq     .L_8518
    bl      rsqrt_fast
    fmuls   f5, f1, f8
    fmuls   f6, f1, f9
    fmuls   f7, f1, f10
    b       .L_8524
.L_8518:
    fmr     f5, f1
    fmr     f6, f1
    fmr     f7, f1
.L_8524:
    lwz     r3, 4(r1)
    leave
    stfs    f5, 0(r3)
    stfs    f6, 4(r3)
    stfs    f7, 8(r3)
    blr

# The same for the vector at r3, stored at r4. Nothing calls it.
func    normalize3_at
    lfs     f8, 0(r3)
    lfs     f9, 4(r3)
    lfs     f10, 8(r3)
    enter
    stw     r4, 4(r1)
    fmuls   f1, f8, f8
    fmadds  f1, f9, f9, f1
    fmadds  f1, f10, f10, f1
    mcrfs   cr0, cr4
    beq     .L_8588
    bl      rsqrt_fast
    fmuls   f5, f1, f8
    fmuls   f6, f1, f9
    fmuls   f7, f1, f10
    b       .L_8594
.L_8588:
    fmr     f5, f1
    fmr     f6, f1
    fmr     f7, f1
.L_8594:
    lwz     r4, 4(r1)
    leave
    stfs    f5, 0(r4)
    stfs    f6, 4(r4)
    stfs    f7, 8(r4)
    blr

# Stores f1, f2, brought to length 1, at r3. Nothing calls it.
func    normalize2
    fmr     f7, f1
    fmr     f8, f2
    enter
    stw     r3, 4(r1)
    fmuls   f1, f7, f7
    fmadds  f1, f8, f8, f1
    mcrfs   cr0, cr4
    beq     .L_85EC
    bl      rsqrt_fast
    fmuls   f5, f1, f7
    fmuls   f6, f1, f8
    b       .L_85F4
.L_85EC:
    fmr     f5, f1
    fmr     f6, f1
.L_85F4:
    lwz     r3, 4(r1)
    leave
    stfs    f5, 0(r3)
    stfs    f6, 4(r3)
    blr

# The same for the vector at r3, stored at r4. Nothing calls it.
func    normalize2_at
    lfs     f7, 0(r3)
    lfs     f8, 4(r3)
    enter
    stw     r4, 4(r1)
    fmuls   f1, f7, f7
    fmadds  f1, f8, f8, f1
    mcrfs   cr0, cr4
    beq     .L_8648
    bl      rsqrt_fast
    fmuls   f5, f1, f7
    fmuls   f6, f1, f8
    b       .L_8650
.L_8648:
    fmr     f5, f1
    fmr     f6, f1
.L_8650:
    lwz     r4, 4(r1)
    leave
    stfs    f5, 0(r4)
    stfs    f6, 4(r4)
    blr

# Distance of the points f1, f2 and f3, f4.
func    dist2
    enter
    fmr     f6, f1
    fsubs   f1, f3, f6
    fsubs   f5, f4, f2
    fmuls   f1, f1, f1
    fmadds  f1, f5, f5, f1
    bl      sqrt_fast
    fmr     f5, f1
    fmr     f1, f5
    return

# The same for the points at r3 and r4. Nothing calls it.
func    dist2_at
    enter
    lfs     f6, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 0(r4)
    lfs     f4, 4(r4)
    fsubs   f1, f3, f6
    fsubs   f5, f4, f2
    fmuls   f1, f1, f1
    fmadds  f1, f5, f5, f1
    bl      sqrt_fast
    fmr     f5, f1
    fmr     f1, f5
    return

# Distance of the points f1-f3 and f4-f6. Nothing calls it.
func    dist3
    enter
    fmr     f8, f1
    fsubs   f1, f4, f8
    fsubs   f7, f5, f2
    fsubs   f0, f6, f3
    fmuls   f1, f1, f1
    fmadds  f1, f7, f7, f1
    fmadds  f1, f0, f0, f1
    bl      sqrt_fast
    fmr     f7, f1
    fmr     f1, f7
    return

# The same for the points at r3 and r4. Nothing calls it.
func    dist3_at
    enter
    lfs     f8, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f4, 0(r4)
    lfs     f5, 4(r4)
    lfs     f6, 8(r4)
    fsubs   f1, f4, f8
    fsubs   f7, f5, f2
    fsubs   f0, f6, f3
    fmuls   f1, f1, f1
    fmadds  f1, f7, f7, f1
    fmadds  f1, f0, f0, f1
    bl      sqrt_fast
    fmr     f7, f1
    fmr     f1, f7
    return

# Length of the vector f1, f2.
func    length2
    enter
    fmuls   f1, f1, f1
    fmadds  f1, f2, f2, f1
    bl      sqrt_fast
    return

# The same for the vector at r3. Nothing calls it.
func    length2_at
    enter
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    fmuls   f1, f1, f1
    fmadds  f1, f2, f2, f1
    bl      sqrt_fast
    return

# Length of the vector f1-f3. Nothing calls it.
func    length3
    enter
    fmuls   f1, f1, f1
    fmadds  f1, f2, f2, f1
    fmadds  f1, f3, f3, f1
    bl      sqrt_fast
    return

# The same for the vector at r3. Nothing calls it.
func    length3_at
    enter
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    fmuls   f1, f1, f1
    fmadds  f1, f2, f2, f1
    fmadds  f1, f3, f3, f1
    bl      sqrt_fast
    return

# Angle of the direction from the point f3, f4 to f1, f2: 0 along the second coordinate, a quarter
# turn along the first.
func    angle_between
    enter
    fmr     f6, f1
    fmr     f7, f2
    fsubs   f1, f7, f4
    fsubs   f2, f6, f3
    bl      atan2_angle
    return

# The same for the points at r3 and r4. Nothing calls it.
func    angle_between_at
    enter
    lfs     f6, 0(r3)
    lfs     f7, 4(r3)
    lfs     f3, 0(r4)
    lfs     f4, 4(r4)
    fsubs   f1, f7, f4
    fsubs   f2, f6, f3
    bl      atan2_angle
    return

# Turns f1, f2 by the angle r3 and stores the result at r4.
func    rotate_2d_to
    enter
    stw     r4, 4(r1)
    bl      rotate_2d
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    blr

# Turns the point at r3 by the angle r4 and stores the result at r5. Nothing calls it.
func    rotate_2d_at
    enter
    stw     r5, 4(r1)
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    addi    r3, r4, 0
    bl      rotate_2d
    lwz     r5, 4(r1)
    leave
    stfs    f1, 0(r5)
    stfs    f2, 4(r5)
    blr

# Stores the sum of f1-f3 and f4-f6 at r3. Nothing calls it.
func    add3
    push    r3
    fadds   f7, f1, f4
    fadds   f8, f2, f5
    fadds   f9, f3, f6
    pop     r3
    stfs    f7, 0(r3)
    stfs    f8, 4(r3)
    stfs    f9, 8(r3)
    blr

# Stores the sum of the vectors at r3 and r4 at r5. Nothing calls it.
func    add3_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f4, 0(r4)
    lfs     f5, 4(r4)
    lfs     f6, 8(r4)
    push    r5
    fadds   f7, f1, f4
    fadds   f8, f2, f5
    fadds   f9, f3, f6
    pop     r5
    stfs    f7, 0(r5)
    stfs    f8, 4(r5)
    stfs    f9, 8(r5)
    blr

# Stores f1-f3 minus f4-f6 at r3. Nothing calls it.
func    sub3
    push    r3
    fsubs   f7, f1, f4
    fsubs   f8, f2, f5
    fsubs   f9, f3, f6
    pop     r3
    stfs    f7, 0(r3)
    stfs    f8, 4(r3)
    stfs    f9, 8(r3)
    blr

# Stores the vector at r3 minus the one at r4 at r5. Nothing calls it.
func    sub3_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    lfs     f4, 0(r4)
    lfs     f5, 4(r4)
    lfs     f6, 8(r4)
    push    r5
    fsubs   f7, f1, f4
    fsubs   f8, f2, f5
    fsubs   f9, f3, f6
    pop     r5
    stfs    f7, 0(r5)
    stfs    f8, 4(r5)
    stfs    f9, 8(r5)
    blr

# Stores f2-f4 times f1 at r3. Nothing calls it.
func    scale3
    push    r3
    fmuls   f5, f1, f2
    fmuls   f6, f1, f3
    fmuls   f7, f1, f4
    pop     r3
    stfs    f5, 0(r3)
    stfs    f6, 4(r3)
    stfs    f7, 8(r3)
    blr

# Stores the vector at r3 times f1 at r4. Nothing calls it.
func    scale3_at
    lfs     f2, 0(r3)
    lfs     f3, 4(r3)
    lfs     f4, 8(r3)
    push    r4
    fmuls   f5, f1, f2
    fmuls   f6, f1, f3
    fmuls   f7, f1, f4
    pop     r4
    stfs    f5, 0(r4)
    stfs    f6, 4(r4)
    stfs    f7, 8(r4)
    blr

# Stores f2-f4 divided by f1 at r3, with the processor's estimate of 1 / f1. Nothing calls it.
func    div3
    push    r3
    fres    f0, f1
    fmuls   f5, f0, f2
    fmuls   f6, f0, f3
    fmuls   f7, f0, f4
    pop     r3
    stfs    f5, 0(r3)
    stfs    f6, 4(r3)
    stfs    f7, 8(r3)
    blr

# The same for the vector at r3, stored at r4. Nothing calls it.
func    div3_at
    lfs     f2, 0(r3)
    lfs     f3, 4(r3)
    lfs     f4, 8(r3)
    push    r4
    fres    f0, f1
    fmuls   f5, f0, f2
    fmuls   f6, f0, f3
    fmuls   f7, f0, f4
    pop     r4
    stfs    f5, 0(r4)
    stfs    f6, 4(r4)
    stfs    f7, 8(r4)
    blr

# Meant to store the direction the angles r3, r4, r5 (about X, Y, Z) point in at r6. It cannot
# work: mtx_rot_z changes r4, and r3 is gone by then. Nothing calls it.
func    angles_to_dir
    enter
    stw     r6, 4(r1)
    bl      mtx_push
    bl      mtx_identity_rot
    addi    r3, r5, 0
    bl      mtx_rot_z
    addi    r3, r4, 0
    bl      mtx_rot_y
    bl      mtx_rot_x
    lfs     f0, FLT_1(0)
    fmuls   f1, f26, f0
    fmuls   f2, f27, f0
    fmuls   f3, f28, f0
    bl      mtx_pop
    lwz     r6, 4(r1)
    leave
    stfs    f1, 0(r6)
    stfs    f2, 4(r6)
    stfs    f3, 8(r6)
    blr

# Meant to do the same for the three halfwords at r3 and to store it at r4. mtx_rot_z changes r5
# and r6 here, too. Nothing calls it.
func    angles_to_dir_at
    lhz     r5, 0(r3)
    lhz     r6, 2(r3)
    lhz     r7, 4(r3)
    enter
    stw     r4, 4(r1)
    bl      mtx_push
    bl      mtx_identity_rot
    addi    r3, r7, 0
    bl      mtx_rot_z
    addi    r3, r6, 0
    bl      mtx_rot_y
    addi    r3, r5, 0
    bl      mtx_rot_x
    lfs     f0, FLT_1(0)
    fmuls   f1, f26, f0
    fmuls   f2, f27, f0
    fmuls   f3, f28, f0
    bl      mtx_pop
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    blr

# mtx_rot_axis for C. Nothing calls it.
func    mtx_turn_axis
    enter
    bl      mtx_rot_axis
    return

# Turns the current matrix by r4 about the axis at r3. Nothing calls it.
func    mtx_turn_axis_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    enter
    addi    r3, r4, 0
    bl      mtx_rot_axis
    return

# Takes the point f1-f3 through the current matrix and stores it at r3.
func    mtx_point_to
    enter
    stw     r3, 4(r1)
    bl      mtx_mul_point
    lwz     r3, 4(r1)
    leave
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    stfs    f3, 8(r3)
    blr

# The same for the point at r3, stored at r4. Nothing calls it.
func    mtx_point_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    enter
    stw     r4, 4(r1)
    bl      mtx_mul_point
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    blr

# Stores the point f1 along the matrix's X axis at r3. Nothing calls it.
func    mtx_point_x
    push    r3
    fmadds  f2, f20, f1, f29
    fmadds  f3, f21, f1, f30
    fmadds  f4, f22, f1, f31
    pop     r3
    stfs    f2, 0(r3)
    stfs    f3, 4(r3)
    stfs    f4, 8(r3)
    blr

# Stores the point f1 along the matrix's Y axis at r3. Nothing calls it.
func    mtx_point_y
    push    r3
    fmadds  f2, f23, f1, f29
    fmadds  f3, f24, f1, f30
    fmadds  f4, f25, f1, f31
    pop     r3
    stfs    f2, 0(r3)
    stfs    f3, 4(r3)
    stfs    f4, 8(r3)
    blr

# Stores the point f1 along the matrix's Z axis at r3. Nothing calls it.
func    mtx_point_z
    push    r3
    fmadds  f2, f26, f1, f29
    fmadds  f3, f27, f1, f30
    fmadds  f4, f28, f1, f31
    pop     r3
    stfs    f2, 0(r3)
    stfs    f3, 4(r3)
    stfs    f4, 8(r3)
    blr

# Takes the point f1-f3 back through the current matrix and stores it at r3.
func    mtx_unpoint_to
    enter
    stw     r3, 4(r1)
    bl      mtx_unmul_point
    lwz     r3, 4(r1)
    leave
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    stfs    f3, 8(r3)
    blr

# The same for the point at r3, stored at r4. Nothing calls it.
func    mtx_unpoint_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    enter
    stw     r4, 4(r1)
    bl      mtx_unmul_point
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    blr

# Sets the translation of the current matrix to 0. Nothing calls it.
func    mtx_clear_pos
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    blr

# Sets the translation of the current matrix to f1, f2, f3. Nothing calls it.
func    mtx_set_pos
    fmr     f29, f1
    fmr     f30, f2
    fmr     f31, f3
    blr

# Sets the translation of the current matrix to the vector at r3. Nothing calls it.
func    mtx_set_pos_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    fmr     f29, f1
    fmr     f30, f2
    fmr     f31, f3
    blr

# Stores the translation of the current matrix at r3.
func    mtx_get_pos
    stfs    f29, 0(r3)
    stfs    f30, 4(r3)
    stfs    f31, 8(r3)
    blr

# Takes the vector f1-f3 through the rotation and stores it at r3.
func    mtx_vec_to
    enter
    stw     r3, 4(r1)
    bl      mtx_mul_vec
    lwz     r3, 4(r1)
    leave
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    stfs    f3, 8(r3)
    blr

# The same for the vector at r3, stored at r4. Nothing calls it.
func    mtx_vec_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    enter
    stw     r4, 4(r1)
    bl      mtx_mul_vec
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    blr

# Stores the matrix's X axis times f1 at r3. Nothing calls it.
func    mtx_vec_x
    push    r3
    fmuls   f2, f20, f1
    fmuls   f3, f21, f1
    fmuls   f4, f22, f1
    pop     r3
    stfs    f2, 0(r3)
    stfs    f3, 4(r3)
    stfs    f4, 8(r3)
    blr

# Stores the matrix's Y axis times f1 at r3. Nothing calls it.
func    mtx_vec_y
    push    r3
    fmuls   f2, f23, f1
    fmuls   f3, f24, f1
    fmuls   f4, f25, f1
    pop     r3
    stfs    f2, 0(r3)
    stfs    f3, 4(r3)
    stfs    f4, 8(r3)
    blr

# Stores the matrix's Z axis times f1 at r3. Nothing calls it.
func    mtx_vec_z
    push    r3
    fmuls   f2, f26, f1
    fmuls   f3, f27, f1
    fmuls   f4, f28, f1
    pop     r3
    stfs    f2, 0(r3)
    stfs    f3, 4(r3)
    stfs    f4, 8(r3)
    blr

# Takes the vector f1-f3 back through the rotation and stores it at r3. Nothing calls it.
func    mtx_unvec_to
    enter
    stw     r3, 4(r1)
    bl      mtx_unmul_vec
    lwz     r3, 4(r1)
    leave
    stfs    f1, 0(r3)
    stfs    f2, 4(r3)
    stfs    f3, 8(r3)
    blr

# The same for the vector at r3, stored at r4. Nothing calls it.
func    mtx_unvec_at
    lfs     f1, 0(r3)
    lfs     f2, 4(r3)
    lfs     f3, 8(r3)
    enter
    stw     r4, 4(r1)
    bl      mtx_unmul_vec
    lwz     r4, 4(r1)
    leave
    stfs    f1, 0(r4)
    stfs    f2, 4(r4)
    stfs    f3, 8(r4)
    blr

# Stores f1-f3, brought to length 1, at r3 and the old length after it. Nothing calls it.
func    normalize3_len
    fmr     f6, f1
    fmr     f7, f2
    fmr     f8, f3
    lfs     f2, FLT_HALF(0)
    getf    f3, normalize3_len_1_5          # 1.5
    enter
    stw     r3, 4(r1)
    bl      normalize_f6
    lwz     r3, 4(r1)
    leave
    stfs    f6, 0(r3)
    stfs    f7, 4(r3)
    stfs    f8, 8(r3)
    stfs    f1, 0xC(r3)
    blr

# The same for the vector at r3, stored at r4. Nothing calls it.
func    normalize3_len_at
    lfs     f6, 0(r3)
    lfs     f7, 4(r3)
    lfs     f8, 8(r3)
    lfs     f2, FLT_HALF(0)
    getf    f3, normalize3_len_at_1_5       # 1.5
    enter
    stw     r4, 4(r1)
    bl      normalize_f6
    lwz     r4, 4(r1)
    leave
    stfs    f6, 0(r4)
    stfs    f7, 4(r4)
    stfs    f8, 8(r4)
    stfs    f1, 0xC(r4)
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   normalize3_len_1_5
    .float  1.5

entry   normalize3_len_at_1_5
    .float  1.5
