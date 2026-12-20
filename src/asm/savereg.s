/* FUNC 0xA614 0x1B0 */
# Saving registers
#
# save_regs puts r16 to r31, f12 to f19, r2, ctr and cr on the stack, and restore_regs brings them
# back, for routines that are called from places where nothing may change. The other pair leaves
# out the floats; nothing calls it.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Saves the registers the caller's C may change: r16-r31, f12-f19, r2, ctr and cr.
func    save_regs
    addi    r1, r1, -112
    stw     r16, 0(r1)
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    stw     r20, 0x10(r1)
    stw     r21, 0x14(r1)
    stw     r22, 0x18(r1)
    stw     r23, 0x1C(r1)
    stw     r24, 0x20(r1)
    stw     r25, 0x24(r1)
    stw     r26, 0x28(r1)
    stw     r27, 0x2C(r1)
    stw     r28, 0x30(r1)
    stw     r29, 0x34(r1)
    stw     r30, 0x38(r1)
    stw     r31, 0x3C(r1)
    stfs    f12, 0x40(r1)
    stfs    f13, 0x44(r1)
    stfs    f14, 0x48(r1)
    stfs    f15, 0x4C(r1)
    stfs    f16, 0x50(r1)
    stfs    f17, 0x54(r1)
    stfs    f18, 0x58(r1)
    stfs    f19, 0x5C(r1)
    stw     r2, 0x60(r1)
    mfctr   r2
    stw     r2, 0x64(r1)
    mfcr    r2
    stw     r2, 0x68(r1)
    blr

# Brings them back.
func    restore_regs
    lwz     r16, 0(r1)
    lwz     r17, 4(r1)
    lwz     r18, 8(r1)
    lwz     r19, 0xC(r1)
    lwz     r20, 0x10(r1)
    lwz     r21, 0x14(r1)
    lwz     r22, 0x18(r1)
    lwz     r23, 0x1C(r1)
    lwz     r24, 0x20(r1)
    lwz     r25, 0x24(r1)
    lwz     r26, 0x28(r1)
    lwz     r27, 0x2C(r1)
    lwz     r28, 0x30(r1)
    lwz     r29, 0x34(r1)
    lwz     r30, 0x38(r1)
    lwz     r31, 0x3C(r1)
    lfs     f12, 0x40(r1)
    lfs     f13, 0x44(r1)
    lfs     f14, 0x48(r1)
    lfs     f15, 0x4C(r1)
    lfs     f16, 0x50(r1)
    lfs     f17, 0x54(r1)
    lfs     f18, 0x58(r1)
    lfs     f19, 0x5C(r1)
    lwz     r2, 0x64(r1)
    mtctr   r2
    lwz     r2, 0x68(r1)
    mtcrf   0x3f, r2
    lwz     r2, 0x60(r1)
    addi    r1, r1, 112
    blr

# The same without the floats. Nothing calls it.
func    save_regs_int
    addi    r1, r1, -80
    stw     r16, 0(r1)
    stw     r17, 4(r1)
    stw     r18, 8(r1)
    stw     r19, 0xC(r1)
    stw     r20, 0x10(r1)
    stw     r21, 0x14(r1)
    stw     r22, 0x18(r1)
    stw     r23, 0x1C(r1)
    stw     r24, 0x20(r1)
    stw     r25, 0x24(r1)
    stw     r26, 0x28(r1)
    stw     r27, 0x2C(r1)
    stw     r28, 0x30(r1)
    stw     r29, 0x34(r1)
    stw     r30, 0x38(r1)
    stw     r31, 0x3C(r1)
    stw     r2, 0x40(r1)
    mfctr   r2
    stw     r2, 0x44(r1)
    mfcr    r2
    stw     r2, 0x48(r1)
    blr

# Brings those back. Nothing calls it.
func    restore_regs_int
    lwz     r16, 0(r1)
    lwz     r17, 4(r1)
    lwz     r18, 8(r1)
    lwz     r19, 0xC(r1)
    lwz     r20, 0x10(r1)
    lwz     r21, 0x14(r1)
    lwz     r22, 0x18(r1)
    lwz     r23, 0x1C(r1)
    lwz     r24, 0x20(r1)
    lwz     r25, 0x24(r1)
    lwz     r26, 0x28(r1)
    lwz     r27, 0x2C(r1)
    lwz     r28, 0x30(r1)
    lwz     r29, 0x34(r1)
    lwz     r30, 0x38(r1)
    lwz     r31, 0x3C(r1)
    lwz     r2, 0x44(r1)
    mtctr   r2
    lwz     r2, 0x48(r1)
    mtcrf   0x3f, r2
    lwz     r2, 0x40(r1)
    addi    r1, r1, 80
    blr
