/* FUNC 0x8FB0 0x110 */
# Copying by DMA
#
# A board has either Sega's DMA unit (real3d.s) or a SCSI chip that can do the same (scsi.s);
# dma_copy and dma_run go to the one that is there, dma_wait waits until it is done. The two loops
# that copy and fill by hand are not used.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Copies memory with whichever DMA unit the board has. r3: to; r4: from; r5: words.
func    dma_copy
    getb    r2, dma_unit_flags
    btst    r2, 7
    beq     .L_8FC4
    b       dma_unit_copy
.L_8FC4:
    b       scsi_copy

# Runs a list of copies with whichever DMA unit the board has.
func    dma_run
    getb    r2, dma_unit_flags
    btst    r2, 7
    beq     .L_8FDC
    b       dma_unit_run
.L_8FDC:
    b       scsi_run

# Waits for the end of the copies and adds the time lost to dma_wait_ticks.
func    dma_wait
    push    r2, r0, r30, r31
    mftb    r30
.L_8FF8:
    getb    r31, dma_running
    cmpwi   r31, 0
    bne     .L_8FF8
    getb    r31, dma_flags
    rlwinm  r31, r31, 0, ~0x80
    putb    r31, dma_flags
    mftb    r31
    subf    r31, r30, r31
    getw    r30, dma_wait_ticks
    add     r31, r31, r30
    putw    r31, dma_wait_ticks
    pop     r2, r0, r30, r31
    blr

# Copies r5 words from r4 to r3 and adds them up in r6. Nothing calls it.
func    copy_words_sum
    addi    r4, r4, -4
    addi    r3, r3, -4
    li      r6, 0
.L_905C:
    addic.  r5, r5, -1
    lwzu    r0, 4(r4)
    stwu    r0, 4(r3)
    add     r6, r6, r0
    bgt     .L_905C
    blr

# Fills r5 words at r3 with r4. Nothing calls it.
func    fill_words
    addi    r3, r3, -4
.L_9078:
    addic.  r5, r5, -1
    stwu    r4, 4(r3)
    bgt     .L_9078
    blr

# Waits r3 ticks of the time base.
func    wait_ticks
.L_9088:
    mftbu   r0
    mftb    r5
    mftbu   r4
    cmplw   cr1, r4, r0
    bne-    cr1, .L_9088
    addc    r5, r5, r3
    addze   r4, r4
.L_90A4:
    mftbu   r0
    cmplw   r4, r0
.L_90AC:
    mftb    r6
    cmplw   cr1, r5, r6
    bgt-    .L_90A4
    bgt-    cr1, .L_90AC
    blr
