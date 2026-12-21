/* FUNC 0x3C54 0x598 */
# Interrupts and timers
#
# irq_handler takes the external interrupt: it saves the registers, serves the DMA units and goes
# by the status of the board to the routines that follow. irq_frame is the main one, once a frame.
# dec_handler takes the decrementer's, shortly before the next frame. Timer A runs from interrupt
# 0x08 to the decrementer's, timer B from interrupt 0x04 to that of the frame; end_frame can show
# both, as GP and DP.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Lets interrupts in again, with the mask irq_mask.
func    irq_on
    getb    r3, irq_mask
    addr    r5, TILE_IRQ_ACK
    stwbrx  r3, 0, r5
    putb    r3, SYS_IRQ_ENABLE
    getb    r3, SYS_IRQ_ENABLE
    isync
    mfmsr   r3
    ori     r3, r3, 0x8000
    mtmsr   r3
    crmove  4*cr0+lt, 4*cr0+lt
    blr

# Keeps interrupts out.
func    irq_off
    mfmsr   r3
    ori     r3, r3, 0x8000
    xori    r3, r3, 0x8000
    mtmsr   r3
    crmove  4*cr0+lt, 4*cr0+lt
    blr

# The external interrupt: saves the registers, serves the DMA units and goes by the board's status
# to the routines below.
func    irq_handler
    addi    r1, r1, -64
    stmw    r0, -0x80(r1)
    addi    r1, r1, -128
    mfspr   r31, SRR0
    mfspr   r30, SRR1
    mfcr    r29
    mflr    r28
    mfctr   r27
    mfxer   r26
    stmw    r26, -0x18(r1)
    addi    r1, r1, -64
    mfmsr   r5
    rlwinm  r5, r5, 0, ~0x2000
    ori     r5, r5, 0x1032
    mtmsr   r5
    isync
    bl      dma_unit_irq
    bl      scsi_irq
    getb    r3, SYS_IRQ_STATUS
    getb    r4, irq_mask
    and     r3, r3, r4
    rlwinm  r5, r3, 0, 0xFF
    mtcrf   3, r5
    bne     cr5, .L_3D24
    getb    r3, dma_flags
    btst    r3, 6
    beq     .L_3D24
    bl      scsi_irq_wait
.L_3D24:
    bsol    cr7, irq_tile_01
    beql    cr7, irq_frame
    bgtl    cr7, irq_tile_04
    bltl    cr7, irq_tile_08
    beql    cr6, irq_20
    bsol    cr6, irq_network
    bltl    cr6, irq_80
    bgtl    cr6, irq_sound
    li      r3, 5
    addi    r1, r1, 64
    lmw     r26, -0x18(r1)
    mtxer   r26
    mtctr   r27
    mtlr    r28
    mtcrf   0xff, r29
    mtspr   SRR1, r30
    mtspr   SRR0, r31
    mr      r1, r1
    lmw     r2, 8(r1)
    lwz     r0, 0(r1)
    lwz     r1, 4(r1)
    addi    r1, r1, 64
    rfi

# The decrementer interrupt, a little before the next frame: counts in irq_dec_count, for which
# end_frame waits, and stops timer A.
func    dec_handler
    addi    r1, r1, -64
    stmw    r0, -0x80(r1)
    addi    r1, r1, -128
    mfspr   r31, SRR0
    mfspr   r30, SRR1
    mfcr    r29
    mflr    r28
    mfctr   r27
    mfxer   r26
    stmw    r26, -0x18(r1)
    addi    r1, r1, -64
    mfmsr   r5
    rlwinm  r5, r5, 0, ~0x2000
    ori     r5, r5, 0x1032
    mtmsr   r5
    isync
    getb    r5, irq_dec_count
    addi    r5, r5, 1
    putb    r5, irq_dec_count
    bl      timer_a_stop
    addi    r1, r1, 64
    lmw     r26, -0x18(r1)
    mtxer   r26
    mtctr   r27
    mtlr    r28
    mtcrf   0xff, r29
    mtspr   SRR1, r30
    mtspr   SRR0, r31
    mr      r1, r1
    lmw     r2, 8(r1)
    lwz     r0, 0(r1)
    lwz     r1, 4(r1)
    addi    r1, r1, 64
    rfi

# Interrupt 0x10, of the network board: acknowledged only.
func    irq_network
    addr    r3, NET_IRQ_ACK
    li      r4, -1
    stwbrx  r4, 0, r3
.L_3E20:
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x10
    bne-    .L_3E20
    blr

# Interrupt 0x01 of the tile generator: acknowledged only.
func    irq_tile_01
    li      r4, 1
    addr    r5, TILE_IRQ_ACK
.L_3E40:
    stwbrx  r4, 0, r5
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x1
    bne-    .L_3E40
    blr

# Interrupt 0x02 of the tile generator, once a frame: sets the decrementer (dec_start), writes the
# outputs, reads the buttons and the status of the Real3D board, sees to coins, coin counters and
# book-keeping (count_frame), and sends the tile maps (irq_time_end). Then it runs the hook
# irq_frame_hook, if there is one, and counts the frame in irq_frame_count and vblank_count.
func    irq_frame
    getw    r3, dec_start
    mtspr   DEC, r3
    enter
    bl      irq_time_start
    bl      timer_b_stop
    bl      write_outputs
    bl      read_buttons_frame
    bl      read_video_status
    bl      coin_frame
    bl      coin_counter_pulse
    bl      count_frame
    bl      irq_time_end
    getw    r2, irq_frame_hook
    cmpwi   r2, 0
    mtlr    r2
    bnelrl
    leave
    getb    r3, irq_frame_count
    addi    r3, r3, 1
    putb    r3, irq_frame_count
    getw    r3, vblank_count
    addi    r3, r3, 1
    putw    r3, vblank_count
    li      r4, 2
    addr    r5, TILE_IRQ_ACK
.L_3EE8:
    stwbrx  r4, 0, r5
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x2
    bne-    .L_3EE8
    blr

# Interrupt 0x08 of the tile generator: starts timer A, runs the hook irq_tile_08_hook and counts
# in irq_tile_08_count.
func    irq_tile_08
    enter
    bl      timer_a_start
    getw    r2, irq_tile_08_hook
    cmpwi   r2, 0
    mtlr    r2
    bnelrl
    leave
    getb    r3, irq_tile_08_count
    addi    r3, r3, 1
    putb    r3, irq_tile_08_count
    li      r4, 8
    addr    r5, TILE_IRQ_ACK
.L_3F50:
    stwbrx  r4, 0, r5
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x8
    bne-    .L_3F50
    blr

# Interrupt 0x04 of the tile generator: starts timer B, runs the hook irq_tile_04_hook and counts
# in irq_tile_04_count.
func    irq_tile_04
    enter
    bl      timer_b_start
    getw    r2, irq_tile_04_hook
    cmpwi   r2, 0
    mtlr    r2
    bnelrl
    leave
    getb    r3, irq_tile_04_count
    addi    r3, r3, 1
    putb    r3, irq_tile_04_count
    li      r4, 4
    addr    r5, TILE_IRQ_ACK
.L_3FB8:
    stwbrx  r4, 0, r5
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x4
    bne-    .L_3FB8
    blr

# Interrupt 0x40, of the sound board: sends the next byte of the sound queue.
func    irq_sound
    mflr    r16
    bl      sound_send_byte
    mtlr    r16
.L_3FDC:
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x40
    bne-    .L_3FDC
    blr

# Interrupt 0x80: acknowledged only.
func    irq_80
.L_3FF0:
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x80
    bne-    .L_3FF0
    blr

# Interrupt 0x20: acknowledged only.
func    irq_20
.L_4004:
    getb    r3, SYS_IRQ_STATUS
    andi.   r3, r3, 0x20
    bne-    .L_4004
    blr

# Reads nine status words of the Real3D board to video_status and takes five flags out of the
# first.
func    read_video_status
    push    r31, r30, r29
    enter
    li      r30, 0
    addr    r29, video_status-4
    li      r31, 9
.L_4044:
    addi    r3, r30, 0
    bl      read_video_word
    stwu    r3, 4(r29)
    addi    r30, r30, 4
    addic.  r31, r31, -1
    bne-    .L_4044
    getw    r3, video_status
    rlwinm  r4, r3, 5, 0x1
    putb    r4, video_status_bits
    rlwinm  r4, r3, 6, 0x1
    putb    r4, video_status_bits+1
    rlwinm  r4, r3, 7, 0x1
    putb    r4, video_status_bits+2
    rlwinm  r4, r3, 8, 0x1
    putb    r4, video_status_bits+3
    rlwinm  r4, r3, 9, 0x1
    putb    r4, video_status_bits+4
    leave
    pop     r31, r30, r29
    blr

# Measures how long a frame is and how long before its end the Real3D board changes the flag
# video_status_bits+2. The difference goes to dec_start, the start value of the decrementer, whose
# interrupt then comes at that point.
func    measure_frame
    enter
    push    r16, r17
    bl      wait_vblank
    mftb    r16
    bl      wait_vblank
    mftb    r17
    subf    r18, r16, r17
    li      r3, 2
    ccall   real3d_flush
    bl      read_video_status
    getb    r16, video_status_bits+2
.L_4108:
    bl      read_video_status
    getb    r17, video_status_bits+2
    cmpw    r16, r17
    beq-    .L_4108
    mftb    r16
    bl      wait_vblank
    bl      read_video_status
    mftb    r17
    subf    r3, r16, r17
    cmpwi   r3, 32
    bge     .L_413C
    li      r3, 32
.L_413C:
    subf    r3, r3, r18
    putw    r3, dec_start
    pop     r16, r17
    return

# Stops timer A: the time since timer_a_start goes to timer_a_ticks.
func    timer_a_stop
    mftb    r3
    getw    r4, timer_a_from
    li      r5, 0
    cmpwi   r4, 0
    beq     .L_4180
    subf    r5, r4, r3
.L_4180:
    putw    r5, timer_a_ticks
    li      r4, 0
    putw    r4, timer_a_from
    blr

# Stops timer B: the time since timer_b_start goes to timer_b_ticks.
func    timer_b_stop
    mftb    r3
    getw    r4, timer_b_from
    li      r5, 0
    cmpwi   r4, 0
    beq     .L_41B4
    subf    r5, r4, r3
.L_41B4:
    putw    r5, timer_b_ticks
    li      r4, 0
    putw    r4, timer_b_from
    blr

# Starts timer A.
func    timer_a_start
    mftb    r3
    putw    r3, timer_a_from
    blr

# Starts timer B.
func    timer_b_start
    mftb    r3
    putw    r3, timer_b_from
    blr
