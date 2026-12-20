/* FUNC 0x7B84 0x558 */
# Clock of the board
#
# The board's clock chip. Its registers hold one digit each; to read or set them the clock is held
# still for a moment (clock_hold). The chip also tells whether one of the two batteries is low,
# but the routines for that do nothing.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sets up the clock chip.
func    clock_init
    enter
    mfctr   r0
    stw     r0, 4(r1)
    lis     r3, 0xFE14
    bl      clock_start
    bl      clock_hold
    btst    r5, 0
    beq     .L_7BB4
    bl      clock_stop
    bl      clock_start
.L_7BB4:
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Lets the clock run, in the 24-hour form.
func    clock_start
    enter
    li      r4, 60
    lwbrx   r5, r3, r4
    btst    r5, 8
    beql    battery_low_1
    btst    r5, 9
    beql    battery_low_2
    li      r6, 4
    rlwimi  r5, r6, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 52
    lwbrx   r5, r3, r4
    btst    r5, 8
    beql    battery_low_1
    btst    r5, 9
    beql    battery_low_2
    li      r6, 4
    rlwimi  r5, r6, 0, 0xF
    stwbrx  r5, r3, r4
    return

# Holds the clock still for reading or setting. Tries for about a millisecond, then gives up
# (clock_timeout).
func    clock_hold
    li      r4, 52
    mftb    r0
    mtspr   SPRG0, r0
.L_7C3C:
    enter
    lwbrx   r5, r3, r4
    btst    r5, 8
    beql    battery_low_1
    btst    r5, 9
    beql    battery_low_2
    ori     r5, r5, 0x1
    stwbrx  r5, r3, r4
    lwbrx   r5, r3, r4
    leave
    btst    r5, 1
    beq     .L_7CA4
    rlwinm  r5, r5, 0, 0xFFFFFFFE
    stwbrx  r5, r3, r4
    mftb    r0
    mfspr   r2, SPRG0
    subf    r0, r2, r0
    li      r2, 16
    divw    r0, r0, r2
    cmpwi   r0, 1000
    blt-    .L_7C3C
    b       clock_timeout
.L_7CA4:
    blr

# Stops the clock to set it.
func    clock_stop
    enter
    li      r4, 60
    lwbrx   r5, r3, r4
    btst    r5, 8
    beql    battery_low_1
    btst    r5, 9
    beql    battery_low_2
    li      r6, 7
    rlwimi  r5, r6, 0, 0xF
    stwbrx  r5, r3, r4
    return

# Like clock_hold, without the look at the battery. Nothing calls it.
func    clock_hold_old
    lis     r3, 0xFE14
    li      r4, 52
    mftb    r0
    mtspr   SPRG0, r0
.L_7CF8:
    lwbrx   r5, r3, r4
    ori     r5, r5, 0x1
    stwbrx  r5, r3, r4
    lwbrx   r5, r3, r4
    btst    r5, 1
    rlwinm  r5, r5, 0, 0xFFFFFFFE
    stwbrx  r5, r3, r4
    beqlr
    mftb    r0
    mfspr   r2, SPRG0
    subf    r0, r2, r0
    li      r2, 16
    divw    r0, r0, r2
    cmpwi   r0, 1000
    blt-    .L_7CF8
    b       clock_timeout

# What is left of a check of the clock: reads one of its registers and drops it.
func    clock_check_old
    enter
    mfctr   r0
    stw     r0, 4(r1)
    lis     r3, 0xFE14
    li      r4, 60
    lwbrx   r5, r3, r4
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Sets the clock to 1 September 1996, 0:00, and goes on in clock_set. Nothing calls it.
func    clock_set_default
    li      r3, 96
    li      r4, 9
    li      r5, 1
    li      r6, 0
    li      r7, 0
    li      r8, 0

# Sets the clock. r3: year, r4: month, r5: day, r6: hour, r7: minute, r8: second.
func    clock_set
    enter
    push    r16, r17, r18, r19
    push    r20, r21, r22, r23
    push    r24, r25, r26, r27
    li      r9, 10
    divw    r16, r3, r9
    divw    r18, r4, r9
    divw    r20, r5, r9
    divw    r22, r6, r9
    divw    r24, r7, r9
    divw    r26, r8, r9
    mulli   r17, r16, 10
    mulli   r19, r18, 10
    mulli   r21, r20, 10
    mulli   r23, r22, 10
    mulli   r25, r24, 10
    mulli   r27, r26, 10
    subf    r17, r17, r3
    subf    r19, r19, r4
    subf    r21, r21, r5
    subf    r23, r23, r6
    subf    r25, r25, r7
    subf    r27, r27, r8
    lis     r3, 0xFE14
    bl      clock_hold
    btst    r5, 0
    beq     .L_7EFC
    li      r4, 44
    lwbrx   r5, r3, r4
    rlwimi  r5, r16, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 40
    lwbrx   r5, r3, r4
    rlwimi  r5, r17, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 36
    lwbrx   r5, r3, r4
    rlwimi  r5, r18, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 32
    lwbrx   r5, r3, r4
    rlwimi  r5, r19, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 28
    lwbrx   r5, r3, r4
    rlwimi  r5, r20, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 24
    lwbrx   r5, r3, r4
    rlwimi  r5, r21, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 20
    lwbrx   r5, r3, r4
    rlwimi  r5, r22, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 16
    lwbrx   r5, r3, r4
    rlwimi  r5, r23, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 12
    lwbrx   r5, r3, r4
    rlwimi  r5, r24, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 8
    lwbrx   r5, r3, r4
    rlwimi  r5, r25, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 4
    lwbrx   r5, r3, r4
    rlwimi  r5, r26, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 0
    lwbrx   r5, r3, r4
    rlwimi  r5, r27, 0, 0xF
    stwbrx  r5, r3, r4
    li      r4, 52
    lwbrx   r5, r3, r4
    rlwinm  r5, r5, 0, 0xFFFFFFFE
    stwbrx  r5, r3, r4
.L_7EFC:
    pop     r24, r25, r26, r27
    pop     r20, r21, r22, r23
    pop     r16, r17, r18, r19
    return

# Reads date and time, but gives nothing back: all registers get their old values again. Nothing
# calls it.
func    clock_read
    push    r0, r2
    mflr    r0
    stw     r0, 8(r1)
    mfctr   r0
    stw     r0, 0xC(r1)
    push    r3, r4, r5, r6
    push    r7, r8, r9, r10
    pushf   f1, f2, f3, f4
    pushm   16
    lis     r3, 0xFE14
    bl      clock_hold
    li      r4, 44
    lwbrx   r16, r3, r4
    li      r4, 40
    lwbrx   r17, r3, r4
    li      r4, 36
    lwbrx   r18, r3, r4
    li      r4, 32
    lwbrx   r19, r3, r4
    li      r4, 28
    lwbrx   r20, r3, r4
    li      r4, 24
    lwbrx   r21, r3, r4
    li      r4, 20
    lwbrx   r22, r3, r4
    li      r4, 16
    lwbrx   r23, r3, r4
    li      r4, 12
    lwbrx   r24, r3, r4
    li      r4, 8
    lwbrx   r25, r3, r4
    li      r4, 4
    lwbrx   r26, r3, r4
    li      r4, 0
    lwbrx   r27, r3, r4
    li      r4, 52
    lwbrx   r5, r3, r4
    rlwinm  r5, r5, 0, 0xFFFFFFFE
    stwbrx  r5, r3, r4
    rlwimi  r17, r16, 4, 0xF0
    rlwimi  r19, r18, 4, 0xF0
    rlwimi  r21, r20, 4, 0xF0
    rlwimi  r23, r22, 4, 0xF0
    rlwimi  r25, r24, 4, 0xF0
    rlwimi  r27, r26, 4, 0xF0
    andi.   r17, r17, 0xFF
    andi.   r19, r19, 0xFF
    andi.   r21, r21, 0xFF
    andi.   r23, r23, 0xFF
    andi.   r25, r25, 0xFF
    andi.   r27, r27, 0xFF
    push    r11
    pop     r11
    andi.   r16, r16, 0xF
    cmpwi   r16, 9
    bge     .L_806C
.L_806C:
    popm    16
    popf    f1, f2, f3, f4
    pop     r7, r8, r9, r10
    pop     r3, r4, r5, r6
    lwz     r0, 0xC(r1)
    mtctr   r0
    lwz     r0, 8(r1)
    mtlr    r0
    pop     r0, r2
    blr

# Called when the clock does not answer. Does nothing.
func    clock_timeout
    blr

# Called when the first battery is low. Does nothing.
func    battery_low_1
    blr

# Called when the second battery is low. Does nothing.
func    battery_low_2
    blr
