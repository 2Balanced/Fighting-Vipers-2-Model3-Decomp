/* FUNC 0x9FC0 0x530 */
/* DATA 0x110AEC */
# Frame timing
#
# Waiting for the interrupt of the next frame, and measuring how long things take. Times are in
# ticks of the time base, about 16 to the microsecond; only the four stopwatches and frame_time_us
# give microseconds.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Notes the time of the frame interrupt and how long after the last one it came
# (irq_interval_ticks).
func    irq_time_start
    addr    r3, irq_last_start
    addr    r4, irq_start
    lwz     r5, 0(r4)
    mftb    r6
    stw     r5, 0(r3)
    stw     r6, 0(r4)
    subf    r6, r5, r6
    putw    r6, irq_interval_ticks
    blr

# Ends the timing of the frame interrupt, after sending the tile maps, their registers and the
# colours that have changed (tilemap_send). irq_length_ticks gets the time it took.
func    irq_time_end
    enter
    bl      tilemap_send
    mftb    r3
    putw    r3, irq_end
    getw    r4, irq_start
    subf    r3, r4, r3
    putw    r3, irq_length_ticks
    return

# Waits for the next frame interrupt.
func    wait_vblank
    getb    r3, irq_frame_count
.L_A038:
    getb    r4, irq_frame_count
    cmpw    r4, r3
    beq-    .L_A038
    li      r4, 0
    putb    r4, irq_frame_count
    addr    r4, TILE_REGS+0xC
    li      r3, 3
    stwbrx  r3, 0, r4
    blr

# Waits, once a frame, until 0xCE4 ticks (0.2 ms) after the frame interrupt. The time spent goes
# to frame_part_wait_ticks.
func    wait_frame_part
    getb    r3, frame_part_waited
    cmpwi   r3, 0
    bnelr
    mftb    r5
    li      r4, 0xCE4
    getw    r6, dec_start
    subf    r6, r4, r6
    mfspr   r4, DEC
    cmpwi   r4, 0
    bgt     .L_A0B0
    getb    r3, irq_frame_count
.L_A0A0:
    getb    r4, irq_frame_count
    cmpw    r4, r3
    beq-    .L_A0A0
.L_A0B0:
    mfspr   r4, DEC
    cmpw    r4, r6
    bgt-    .L_A0B0
    mftb    r6
    subf    r6, r5, r6
    putw    r6, frame_part_wait_ticks
    li      r4, 0
    putb    r4, irq_frame_count
    li      r3, 1
    putb    r3, frame_part_waited
    blr

# Ends a frame: finishes the display (windows_draw), saves the book-keeping record, and
# with the switch for debug displays writes how long everything took (POWER, FALSE, POLY, GP, DP).
# Then it waits for the next interrupt of the decrementer (irq_dec_count). If there have been two
# since the last time, the frame was too long; false_frames counts those.
func    end_frame
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r30, 8(r1)
    stw     r31, 0xC(r1)
    pushf   f12
    bl      windows_draw
    bl      end_frame_empty
    bl      bookkeep_save_record
    mftb    r30
    getf    f12, tick_us_end_frame          # 0.059999
    putw    r30, frame_end
    getw    r4, frame_start
    subf    r5, r4, r30
    putw    r5, frame_length_ticks
    getw    r3, irq_start
    subf    r3, r3, r4
    putw    r3, frame_delay_ticks
    getw    r3, debug_switches
    btst    r3, 22                          # debug displays
    beq     .L_A2E0
    utof    f1, r5
    fmuls   f1, f1, f12
    ftoi    r31, f1
    li      r3, 0x43E8
    subf    r31, r31, r3
    addi    r1, r1, -16
    addr    r3, power_text                  # "POWER:%8d"
    addi    r4, r31, 0
    li      r5, 45
    li      r6, 42
    bl      print_int
    addi    r1, r1, 16
    getb    r31, false_frames
    addi    r1, r1, -16
    addr    r3, false_text                  # "FALSE:%8d"
    addi    r4, r31, 0
    li      r5, 45
    li      r6, 43
    bl      print_int
    addi    r1, r1, 16
    getw    r31, poly_count
    addi    r1, r1, -16
    addr    r3, poly_text                   # " POLY:%8d"
    addi    r4, r31, 0
    li      r5, 45
    li      r6, 44
    bl      print_int
    addi    r1, r1, 16
    li      r3, 0
    putw    r3, poly_count
    getw    r31, timer_a_ticks
    utof    f1, r31
    fmuls   f1, f1, f12
    ftoi    r31, f1
    addi    r1, r1, -16
    addr    r3, gp_text                     # "   GP:%8d"
    addi    r4, r31, 0
    li      r5, 45
    li      r6, 45
    bl      print_int
    addi    r1, r1, 16
    getw    r31, timer_b_ticks
    utof    f1, r31
    fmuls   f1, f1, f12
    ftoi    r31, f1
    addi    r1, r1, -16
    addr    r3, dp_text                     # "   DP:%8d"
    addi    r4, r31, 0
    li      r5, 45
    li      r6, 46
    bl      print_int
    addi    r1, r1, 16
.L_A2E0:
    mfspr   r3, DEC
    cmpwi   r3, 0
    blt-    .L_A2E0
    addr    r4, TILE_REGS+0xC
    li      r3, 3
    stwbrx  r3, 0, r4
    getb    r4, irq_dec_count
.L_A304:
    getb    r3, irq_dec_count
    cmpw    r3, r4
    beq-    .L_A304
    cmpwi   r3, 2
    blt     .L_A330
    getb    r3, false_frames
    addi    r3, r3, 1
    putb    r3, false_frames
.L_A330:
    li      r3, 0
    putb    r3, irq_dec_count
    li      r3, 0
    putb    r3, frame_part_waited
    popf    f12
    lwz     r31, 0xC(r1)
    lwz     r30, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Waits for the next interrupt 0x08. Nothing calls it.
func    wait_irq_08
    push    r2, r3, r4
    getb    r3, irq_tile_08_count
.L_A388:
    getb    r4, irq_tile_08_count
    cmpw    r4, r3
    beq-    .L_A388
    li      r4, 0
    putb    r4, irq_tile_08_count
    pop     r2, r3, r4
    blr

# Waits for the next interrupt 0x04. Nothing calls it.
func    wait_irq_04
    push    r2, r3, r4
    getb    r3, irq_tile_04_count
.L_A3D0:
    getb    r4, irq_tile_04_count
    cmpw    r4, r3
    beq-    .L_A3D0
    li      r4, 0
    putb    r4, irq_tile_04_count
    pop     r2, r3, r4
    blr

# Starts stopwatch 0 (SPRG0).
func    stopwatch0_start
    mftb    r0
    mtspr   SPRG0, r0
    blr

# Starts stopwatch 1 (SPRG1).
func    stopwatch1_start
    mftb    r0
    mtspr   SPRG1, r0
    blr

# Starts stopwatch 2 (SPRG2). Nothing calls it.
func    stopwatch2_start
    mftb    r0
    mtspr   SPRG2, r0
    blr

# Starts stopwatch 3 (SPRG3).
func    stopwatch3_start
    mftb    r0
    mtspr   SPRG3, r0
    blr

# Stores the time of stopwatch 0 at r3, in microseconds.
func    stopwatch0_read
    mfspr   r2, SPRG0
    b       stopwatch_read

# Stores the time of stopwatch 1 at r3, in microseconds.
func    stopwatch1_read
    mfspr   r2, SPRG1
    b       stopwatch_read

# Stores the time of stopwatch 2 at r3, in microseconds. Nothing calls it.
func    stopwatch2_read
    mfspr   r2, SPRG2
    b       stopwatch_read

# Stores the time of stopwatch 3 at r3, in microseconds.
func    stopwatch3_read
    mfspr   r2, SPRG3
entry   stopwatch_read
    mftb    r4
    subf    r4, r2, r4
    getf    f2, tick_us_stopwatch           # 0.059999
    utof    f1, r4
    fmuls   f1, f1, f2
    ftoi    r4, f1
    stw     r4, 0(r3)
    blr

# Returns the microseconds since the frame began.
func    frame_time_us
    getw    r3, frame_start
    mftb    r0
    subf    r3, r3, r0
    utof    f1, r3
    getf    f0, tick_us_frame_time          # 0.059999
    fmuls   f1, f1, f0
    ftoi    r3, f1
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   tick_us_end_frame
    .float  0.059999

entry   tick_us_stopwatch
    .float  0.059999

entry   tick_us_frame_time
    .float  0.059999
