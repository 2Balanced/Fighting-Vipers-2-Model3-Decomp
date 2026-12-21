/* FUNC 0x4454 0x538 */
# The settings chip
#
# The chip is a serial EEPROM of 64 halfwords. It hangs on single bits of IO_CONTROL, over which
# these routines send it commands and data, the top bit first. Nothing calls the two that read and
# write all of it.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Reads the whole settings EEPROM to eeprom_copy, bit by bit. Nothing calls it.
func    eeprom_read
    enter
    bl      irq_off
    li      r3, 1
    putb    r3, IO_CONTROL
    sync
    li      r7, 0
    addr    r6, eeprom_copy
.L_4480:
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x10
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xDF
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0x7F
    putb    r5, IO_CONTROL
    mftb    r2
.L_44C0:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_44C0
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x40
    putb    r5, IO_CONTROL
    mftb    r2
.L_44E8:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_44E8
    lis     r3, 0x6000
    li      r4, 4
    bl      eeprom_send
    slwi    r3, r7, 26
    li      r4, 6
    bl      eeprom_send
    bl      eeprom_receive
    sth     r3, 0(r6)
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xBF
    putb    r5, IO_CONTROL
    mftb    r2
.L_4530:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_4530
    addi    r7, r7, 1
    addi    r6, r6, 2
    cmpwi   r7, 64
    bne-    .L_4480
    bl      irq_on
    return

# Writes eeprom_copy to the settings EEPROM, bit by bit. Nothing calls it.
func    eeprom_write
    enter
    bl      irq_off
    li      r3, 1
    putb    r3, IO_CONTROL
    sync
    li      r7, 0
    addr    r6, eeprom_copy
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x10
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xDF
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0x7F
    putb    r5, IO_CONTROL
    mftb    r2
.L_45D0:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_45D0
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x40
    putb    r5, IO_CONTROL
    mftb    r2
.L_45F8:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_45F8
    lis     r3, 0x4C00
    li      r4, 10
    bl      eeprom_send
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xBF
    putb    r5, IO_CONTROL
    mftb    r2
.L_462C:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_462C
.L_463C:
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x10
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xDF
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0x7F
    putb    r5, IO_CONTROL
    mftb    r2
.L_467C:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_467C
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x40
    putb    r5, IO_CONTROL
    mftb    r2
.L_46A4:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_46A4
    lis     r3, 0x5000
    li      r4, 4
    bl      eeprom_send
    slwi    r3, r7, 26
    li      r4, 6
    bl      eeprom_send
    lhz     r3, 0(r6)
    slwi    r3, r3, 16
    li      r4, 16
    bl      eeprom_send
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xBF
    putb    r5, IO_CONTROL
    mftb    r2
.L_46F4:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_46F4
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x40
    putb    r5, IO_CONTROL
    mftb    r2
.L_471C:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_471C
    getb    r2, IO_SYSTEM
    andi.   r2, r2, 0x20
    beq     .L_471C
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xBF
    putb    r5, IO_CONTROL
    mftb    r2
.L_4754:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_4754
    addi    r7, r7, 1
    addi    r6, r6, 2
    cmpwi   r7, 64
    bne-    .L_463C
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x10
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xDF
    putb    r5, IO_CONTROL
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0x7F
    putb    r5, IO_CONTROL
    mftb    r2
.L_47B4:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_47B4
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x40
    putb    r5, IO_CONTROL
    mftb    r2
.L_47DC:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_47DC
    lis     r3, 0x4000
    li      r4, 10
    bl      eeprom_send
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xBF
    putb    r5, IO_CONTROL
    mftb    r2
.L_4810:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_4810
    mftb    r2
.L_4824:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 1000
    blt     .L_4824
    bl      irq_on
    return

# Sends r4 bits to the EEPROM, the top bit of r3 first.
func    eeprom_send
.L_4848:
    andis.  r5, r3, 0x8000
    beq     .L_4868
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x20
    putb    r5, IO_CONTROL
    b       .L_487C
.L_4868:
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0xDF
    putb    r5, IO_CONTROL
.L_487C:
    mftb    r2
.L_4880:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_4880
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x80
    putb    r5, IO_CONTROL
    mftb    r2
.L_48A8:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_48A8
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0x7F
    putb    r5, IO_CONTROL
    slwi    r3, r3, 1
    addic.  r4, r4, -1
    bne-    .L_4848
    blr

# Reads 16 bits from the EEPROM into r3.
func    eeprom_receive
    li      r3, 0
    li      r4, 16
.L_48E4:
    mftb    r2
.L_48E8:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_48E8
    getb    r5, IO_CONTROL
    ori     r5, r5, 0x80
    putb    r5, IO_CONTROL
    mftb    r2
.L_4910:
    mftb    r0
    subf    r0, r2, r0
    cmplwi  r0, 6
    blt     .L_4910
    slwi    r3, r3, 1
    getb    r2, IO_SYSTEM
    andi.   r2, r2, 0x20
    beq     .L_4938
    ori     r3, r3, 0x1
.L_4938:
    getb    r5, IO_CONTROL
    andi.   r5, r5, 0x7F
    putb    r5, IO_CONTROL
    addic.  r4, r4, -1
    bne-    .L_48E4
    blr

# Saves the current matrix, gets it back and does nothing in between. Nothing calls it.
func    mtx_push_pop
    pushm   16
    enter
    bl      mtx_push
    bl      mtx_pop
    leave
    popm    16
    blr
