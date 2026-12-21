/* FUNC 0x1FC0 0x758 */
# The current matrix
#
# The current matrix is in the registers f20 to f31: the axes X (f20-f22), Y (f23-f25) and Z
# (f26-f28), then the position (f29-f31). The routines here load, store, push and pop it, turn,
# move and scale it along its own axes, multiply and invert it, and take points and vectors
# through it and back.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Pushes the current matrix (f20-f31) on the matrix stack, whose top is in mtx_stack_top. The
# endless loop at the end was for a full stack; nothing goes there any more.
func    mtx_push
    push    r3
    addr    r3, mtx_stack_top
    lwz     r2, 0(r3)
    addi    r2, r2, -48
    stfs    f20, 0(r2)
    stfs    f21, 4(r2)
    stfs    f22, 8(r2)
    stfs    f23, 0xC(r2)
    stfs    f24, 0x10(r2)
    stfs    f25, 0x14(r2)
    stfs    f26, 0x18(r2)
    stfs    f27, 0x1C(r2)
    stfs    f28, 0x20(r2)
    stfs    f29, 0x24(r2)
    stfs    f30, 0x28(r2)
    stfs    f31, 0x2C(r2)
    stw     r2, 0(r3)
    pop     r3
    blr
.L_2018:
    b       .L_2018

# Takes the top of the matrix stack as the current matrix. The endless loop at the end was for an
# empty stack.
func    mtx_pop
    push    r3
    addr    r3, mtx_stack_top
    lwz     r2, 0(r3)
    lfs     f20, 0(r2)
    lfs     f21, 4(r2)
    lfs     f22, 8(r2)
    lfs     f23, 0xC(r2)
    lfs     f24, 0x10(r2)
    lfs     f25, 0x14(r2)
    lfs     f26, 0x18(r2)
    lfs     f27, 0x1C(r2)
    lfs     f28, 0x20(r2)
    lfs     f29, 0x24(r2)
    lfs     f30, 0x28(r2)
    lfs     f31, 0x2C(r2)
    addi    r2, r2, 48
    stw     r2, 0(r3)
    pop     r3
    blr
.L_2074:
    b       .L_2074

# Makes the twelve floats at r3 the current matrix.
func    mtx_load
    lfs     f20, 0(r3)
    lfs     f21, 4(r3)
    lfs     f22, 8(r3)
    lfs     f23, 0xC(r3)
    lfs     f24, 0x10(r3)
    lfs     f25, 0x14(r3)
    lfs     f26, 0x18(r3)
    lfs     f27, 0x1C(r3)
    lfs     f28, 0x20(r3)
    lfs     f29, 0x24(r3)
    lfs     f30, 0x28(r3)
    lfs     f31, 0x2C(r3)
    blr

# Loads the rotation only, nine floats at r3.
func    mtx_load_rot
    lfs     f20, 0(r3)
    lfs     f21, 4(r3)
    lfs     f22, 8(r3)
    lfs     f23, 0xC(r3)
    lfs     f24, 0x10(r3)
    lfs     f25, 0x14(r3)
    lfs     f26, 0x18(r3)
    lfs     f27, 0x1C(r3)
    lfs     f28, 0x20(r3)
    blr

# Stores the current matrix at r3.
func    mtx_store
    stfs    f20, 0(r3)
    stfs    f21, 4(r3)
    stfs    f22, 8(r3)
    stfs    f23, 0xC(r3)
    stfs    f24, 0x10(r3)
    stfs    f25, 0x14(r3)
    stfs    f26, 0x18(r3)
    stfs    f27, 0x1C(r3)
    stfs    f28, 0x20(r3)
    stfs    f29, 0x24(r3)
    stfs    f30, 0x28(r3)
    stfs    f31, 0x2C(r3)
    blr

# Stores the rotation only, nine floats, at r3.
func    mtx_store_rot
    stfs    f20, 0(r3)
    stfs    f21, 4(r3)
    stfs    f22, 8(r3)
    stfs    f23, 0xC(r3)
    stfs    f24, 0x10(r3)
    stfs    f25, 0x14(r3)
    stfs    f26, 0x18(r3)
    stfs    f27, 0x1C(r3)
    stfs    f28, 0x20(r3)
    blr

# Makes the current matrix a scaling by f1. Nothing calls it.
func    mtx_set_scale
    fmr     f20, f1
    fsubs   f21, f20, f20
    b       mtx_identity_scaled

# Makes the current matrix the identity.
func    mtx_identity
    lfs     f20, FLT_1(0)
    fsubs   f21, f20, f20
entry   mtx_identity_scaled
    fsubs   f29, f20, f20
    fsubs   f30, f20, f20
    fsubs   f31, f20, f20
    b       mtx_identity_rot_scaled

# Makes the rotation a scaling by f1 and leaves the translation. Nothing calls it.
func    mtx_set_rot_scale
    fmr     f20, f1
    fsubs   f21, f20, f20
    b       mtx_identity_rot_scaled

# Makes the rotation the identity and leaves the translation.
func    mtx_identity_rot
    lfs     f20, FLT_1(0)
    fsubs   f21, f20, f20
entry   mtx_identity_rot_scaled
    fmr     f24, f20
    fmr     f28, f20
    fsubs   f22, f20, f20
    fmr     f23, f21
    fmr     f25, f21
    fmr     f26, f21
    fmr     f27, f21
    blr

# Multiplies the rotation by the nine floats at r3: loads f0-f8 and goes on in mtx_mul_rot.
# Nothing calls it.
func    mtx_mul_rot_at
    lfs     f0, 0(r3)
    lfs     f1, 4(r3)
    lfs     f2, 8(r3)
    lfs     f3, 0xC(r3)
    lfs     f4, 0x10(r3)
    lfs     f5, 0x14(r3)
    lfs     f6, 0x18(r3)
    lfs     f7, 0x1C(r3)
    lfs     f8, 0x20(r3)

# Multiplies the rotation by the one in f0-f8.
func    mtx_mul_rot
    fmr     f9, f20
    fmr     f10, f23
    fmr     f11, f26
    fmuls   f20, f20, f0
    b       mtx_mul_rot_part

# Multiplies the current matrix by the one at r3.
func    mtx_mul
    lfs     f9, 0x24(r3)
    lfs     f10, 0x28(r3)
    lfs     f11, 0x2C(r3)
    lfs     f0, 0(r3)
    lfs     f1, 4(r3)
    lfs     f2, 8(r3)
    lfs     f3, 0xC(r3)
    lfs     f4, 0x10(r3)
    lfs     f5, 0x14(r3)
    lfs     f6, 0x18(r3)
    lfs     f7, 0x1C(r3)
    lfs     f8, 0x20(r3)
    fmadds  f29, f20, f9, f29
    fmadds  f30, f21, f9, f30
    fmadds  f31, f22, f9, f31
    fmr     f9, f20
    fmadds  f29, f23, f10, f29
    fmadds  f30, f24, f10, f30
    fmadds  f31, f25, f10, f31
    fmr     f10, f23
    fmadds  f29, f26, f11, f29
    fmadds  f30, f27, f11, f30
    fmadds  f31, f28, f11, f31
    fmr     f11, f26
    fmuls   f20, f9, f0
entry   mtx_mul_rot_part
    fmuls   f23, f9, f3
    fmuls   f26, f9, f6
    fmr     f9, f21
    fmadds  f20, f10, f1, f20
    fmadds  f23, f10, f4, f23
    fmadds  f26, f10, f7, f26
    fmr     f10, f24
    fmadds  f20, f11, f2, f20
    fmadds  f23, f11, f5, f23
    fmadds  f26, f11, f8, f26
    fmr     f11, f27
    fmuls   f21, f9, f0
    fmuls   f24, f9, f3
    fmuls   f27, f9, f6
    fmr     f9, f22
    fmadds  f21, f10, f1, f21
    fmadds  f24, f10, f4, f24
    fmadds  f27, f10, f7, f27
    fmr     f10, f25
    fmadds  f21, f11, f2, f21
    fmadds  f24, f11, f5, f24
    fmadds  f27, f11, f8, f27
    fmr     f11, f28
    fmuls   f22, f9, f0
    fmuls   f25, f9, f3
    fmuls   f28, f9, f6
    fmadds  f22, f10, f1, f22
    fmadds  f25, f10, f4, f25
    fmadds  f28, f10, f7, f28
    fmadds  f22, f11, f2, f22
    fmadds  f25, f11, f5, f25
    fmadds  f28, f11, f8, f28
    blr

# Inverts the current matrix, given that it only turns and moves. Nothing calls it.
func    mtx_invert_rigid
    fmuls   f1, f29, f20
    fmuls   f2, f29, f21
    fmuls   f3, f29, f22
    fmadds  f1, f30, f23, f1
    fmadds  f2, f30, f24, f2
    fmadds  f3, f30, f25, f3
    fnmadds f1, f31, f26, f1
    fnmadds f2, f31, f27, f2
    fnmadds f3, f31, f28, f3
    fmr     f29, f21
    fmr     f30, f22
    fmr     f31, f25
    fmr     f21, f23
    fmr     f22, f26
    fmr     f25, f27
    fmr     f23, f29
    fmr     f26, f30
    fmr     f27, f31
    fmr     f29, f1
    fmr     f30, f2
    fmr     f31, f3
    blr

# Inverts the current matrix, whatever it does.
func    mtx_invert
    fmuls   f0, f25, f27
    fmuls   f3, f23, f28
    fmuls   f6, f24, f26
    fmuls   f1, f28, f21
    fmuls   f4, f26, f22
    fmuls   f7, f27, f20
    fmuls   f2, f22, f24
    fmuls   f5, f20, f25
    fmuls   f8, f21, f23
    fmsubs  f0, f24, f28, f0
    fmsubs  f3, f25, f26, f3
    fmsubs  f6, f23, f27, f6
    fmsubs  f1, f27, f22, f1
    fmsubs  f4, f28, f20, f4
    fmsubs  f7, f26, f21, f7
    fmsubs  f2, f21, f25, f2
    fmsubs  f5, f22, f23, f5
    fmsubs  f8, f20, f24, f8
    fmuls   f25, f20, f0
    fmuls   f9, f29, f0
    fmuls   f10, f29, f1
    fmadds  f25, f21, f3, f25
    fmuls   f11, f29, f2
    fmadds  f9, f30, f3, f9
    fmadds  f25, f22, f6, f25
    fmadds  f10, f30, f4, f10
    fmadds  f11, f30, f5, f11
    fres    f25, f25
    fnmadds f9, f31, f6, f9
    fnmadds f10, f31, f7, f10
    fnmadds f11, f31, f8, f11
    fmuls   f20, f0, f25
    fmuls   f21, f1, f25
    fmuls   f22, f2, f25
    fmuls   f26, f6, f25
    fmuls   f27, f7, f25
    fmuls   f28, f8, f25
    fmuls   f29, f9, f25
    fmuls   f30, f10, f25
    fmuls   f31, f11, f25
    fmuls   f23, f3, f25
    fmuls   f24, f4, f25
    fmuls   f25, f5, f25
    blr

# Turns the current matrix about its X axis by -r3 (65536 is a full turn).
func    mtx_rot_x_back
    mflr    r7
    bl      sincos_angle
    mtlr    r7
    fmuls   f3, f26, f1
    fmuls   f4, f27, f1
    fmuls   f5, f28, f1
    fmuls   f6, f23, f1
    fmuls   f7, f24, f1
    fmuls   f8, f25, f1
    fmsubs  f23, f23, f2, f3
    fmsubs  f24, f24, f2, f4
    fmsubs  f25, f25, f2, f5
    fmadds  f26, f26, f2, f6
    fmadds  f27, f27, f2, f7
    fmadds  f28, f28, f2, f8
    blr

# Turns the current matrix about its X axis by r3 (65536 is a full turn).
func    mtx_rot_x
    mflr    r7
    bl      sincos_angle
    mtlr    r7
    fmuls   f3, f26, f1
    fmuls   f4, f27, f1
    fmuls   f5, f28, f1
    fmuls   f6, f23, f1
    fmuls   f7, f24, f1
    fmuls   f8, f25, f1
    fmadds  f23, f23, f2, f3
    fmadds  f24, f24, f2, f4
    fmadds  f25, f25, f2, f5
    fmsubs  f26, f26, f2, f6
    fmsubs  f27, f27, f2, f7
    fmsubs  f28, f28, f2, f8
    blr

# Turns the current matrix about its Y axis by -r3.
func    mtx_rot_y_back
    mflr    r7
    bl      sincos_angle
    mtlr    r7
    fmuls   f3, f20, f1
    fmuls   f4, f21, f1
    fmuls   f5, f22, f1
    fmuls   f6, f26, f1
    fmuls   f7, f27, f1
    fmuls   f8, f28, f1
    fmsubs  f26, f26, f2, f3
    fmsubs  f27, f27, f2, f4
    fmsubs  f28, f28, f2, f5
    fmadds  f20, f20, f2, f6
    fmadds  f21, f21, f2, f7
    fmadds  f22, f22, f2, f8
    blr

# Turns the current matrix about its Y axis by r3.
func    mtx_rot_y
    mflr    r7
    bl      sincos_angle
    mtlr    r7
    fmuls   f3, f20, f1
    fmuls   f4, f21, f1
    fmuls   f5, f22, f1
    fmuls   f6, f26, f1
    fmuls   f7, f27, f1
    fmuls   f8, f28, f1
    fmadds  f26, f26, f2, f3
    fmadds  f27, f27, f2, f4
    fmadds  f28, f28, f2, f5
    fmsubs  f20, f20, f2, f6
    fmsubs  f21, f21, f2, f7
    fmsubs  f22, f22, f2, f8
    blr

# Turns the current matrix about its Z axis by -r3.
func    mtx_rot_z_back
    mflr    r7
    bl      sincos_angle
    mtlr    r7
    fmuls   f3, f23, f1
    fmuls   f4, f24, f1
    fmuls   f5, f25, f1
    fmuls   f6, f20, f1
    fmuls   f7, f21, f1
    fmuls   f8, f22, f1
    fmsubs  f20, f20, f2, f3
    fmsubs  f21, f21, f2, f4
    fmsubs  f22, f22, f2, f5
    fmadds  f23, f23, f2, f6
    fmadds  f24, f24, f2, f7
    fmadds  f25, f25, f2, f8
    blr

# Turns the current matrix about its Z axis by r3.
func    mtx_rot_z
    mflr    r7
    bl      sincos_angle
    mtlr    r7
    fmuls   f3, f23, f1
    fmuls   f4, f24, f1
    fmuls   f5, f25, f1
    fmuls   f6, f20, f1
    fmuls   f7, f21, f1
    fmuls   f8, f22, f1
    fmadds  f20, f20, f2, f3
    fmadds  f21, f21, f2, f4
    fmadds  f22, f22, f2, f5
    fmsubs  f23, f23, f2, f6
    fmsubs  f24, f24, f2, f7
    fmsubs  f25, f25, f2, f8
    blr

# Turns the current matrix by r3 about the axis f9-f11, of any length. Nothing calls it.
func    mtx_rot_axis_any
    pushf   f29, f30, f31
    mflr    r7
    fmuls   f29, f9, f9
    fmuls   f30, f10, f10
    fmuls   f31, f11, f11
    b       mtx_rot_axis_turn

# Turns the current matrix by r3 about the axis f1-f3, of length 1.
func    mtx_rot_axis
    pushf   f29, f30, f31
    mflr    r7
    fmr     f9, f1
    fmr     f10, f2
    fmr     f11, f3
    fmuls   f29, f1, f1
    fmuls   f30, f2, f2
    fmuls   f31, f3, f3
    bl      sincos_angle
entry   mtx_rot_axis_turn
    fnmsubs f0, f2, f29, f2
    fnmsubs f4, f2, f30, f2
    fnmsubs f8, f2, f31, f2
    fadds   f0, f0, f29
    fadds   f4, f4, f30
    fadds   f8, f8, f31
    fmuls   f29, f9, f10
    fmuls   f30, f10, f11
    fmuls   f31, f11, f9
    fnmsubs f29, f2, f29, f29
    fnmsubs f30, f2, f30, f30
    fnmsubs f31, f2, f31, f31
    fnmsubs f3, f11, f1, f29
    fmadds  f6, f10, f1, f31
    fnmsubs f2, f10, f1, f31
    fmadds  f5, f9, f1, f30
    fnmsubs f7, f9, f1, f30
    fmadds  f1, f11, f1, f29
    bl      mtx_mul_rot
    mtlr    r7
    popf    f29, f30, f31
    blr

# Scales the current matrix by f1, f2, f3.
func    mtx_scale
    fmuls   f20, f1, f20
    fmuls   f21, f1, f21
    fmuls   f22, f1, f22
    fmuls   f23, f2, f23
    fmuls   f24, f2, f24
    fmuls   f25, f2, f25
    fmuls   f26, f3, f26
    fmuls   f27, f3, f27
    fmuls   f28, f3, f28
    blr

# Moves the current matrix by f1, f2, f3 along its own axes.
func    mtx_translate
    fmadds  f29, f20, f1, f29
    fmadds  f30, f21, f1, f30
    fmadds  f31, f22, f1, f31
    fmadds  f29, f23, f2, f29
    fmadds  f30, f24, f2, f30
    fmadds  f31, f25, f2, f31
    fmadds  f29, f26, f3, f29
    fmadds  f30, f27, f3, f30
    fmadds  f31, f28, f3, f31
    blr

# Makes the current matrix a move by f1, f2, f3, without any turning.
func    mtx_set_translate
    lfs     f20, FLT_1(0)
    fmr     f29, f1
    fmr     f30, f2
    fmr     f31, f3
    fsubs   f21, f3, f3
    fsubs   f22, f3, f3
    fsubs   f23, f3, f3
    fsubs   f25, f3, f3
    fsubs   f26, f3, f3
    fsubs   f27, f3, f3
    fmr     f24, f20
    fmr     f28, f20
    blr

# Takes the point f1-f3 through the current matrix.
func    mtx_mul_point
    fmr     f4, f1
    fmr     f5, f2
    fmr     f6, f3
    fmadds  f1, f20, f4, f29
    fmadds  f2, f21, f4, f30
    fmadds  f3, f22, f4, f31
    fmadds  f1, f23, f5, f1
    fmadds  f2, f24, f5, f2
    fmadds  f3, f25, f5, f3
    fmadds  f1, f26, f6, f1
    fmadds  f2, f27, f6, f2
    fmadds  f3, f28, f6, f3
    blr

# Takes the vector f1-f3 through the rotation only.
func    mtx_mul_vec
    fmr     f4, f1
    fmr     f5, f2
    fmr     f6, f3
    fmuls   f1, f20, f4
    fmuls   f2, f21, f4
    fmuls   f3, f22, f4
    fmadds  f1, f23, f5, f1
    fmadds  f2, f24, f5, f2
    fmadds  f3, f25, f5, f3
    fmadds  f1, f26, f6, f1
    fmadds  f2, f27, f6, f2
    fmadds  f3, f28, f6, f3
    blr

# Takes the point f1-f3 back through the current matrix.
func    mtx_unmul_point
    fsubs   f4, f1, f29
    fsubs   f5, f2, f30
    fsubs   f6, f3, f31
    b       mtx_unmul_vec_rot

# Takes the vector f1-f3 back through the rotation only.
func    mtx_unmul_vec
    fmr     f4, f1
    fmr     f5, f2
    fmr     f6, f3
entry   mtx_unmul_vec_rot
    fmuls   f1, f20, f4
    fmuls   f2, f23, f4
    fmuls   f3, f26, f4
    fmadds  f1, f21, f5, f1
    fmadds  f2, f24, f5, f2
    fmadds  f3, f27, f5, f3
    fmadds  f1, f22, f6, f1
    fmadds  f2, f25, f6, f2
    fmadds  f3, f28, f6, f3
    blr
