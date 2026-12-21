/* FUNC 0x703C 0x3F8 */
# The SCSI chip that copies data
#
# No disk hangs on the chip, but it can run little programs of its own, lists of moves with an
# interrupt at the end. It does what Sega's DMA unit (real3d.s) does on other boards.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Looks for the SCSI chip on the PCI bus (device 14, vendor 0x1000) and notes its address.
func    scsi_find
    enter
    stw     r31, 4(r1)
    stw     r30, 8(r1)
    lis     r31, 0xC100
    li      r4, 14
    li      r5, 0
    li      r6, 0
    li      r3, 0
    li      r8, 2
    bl      pci_read
    cmplwi  r7, 0x1000
    addi    r30, r7, 0
    bne     .L_70DC
    li      r3, 2
    li      r8, 2
    bl      pci_read
    cmplwi  r7, 1
    rlwimi  r30, r7, 16, 0xFFFF0000
    addi    r30, r7, 0
    bne     .L_70DC
    li      r3, 20
    addi    r7, r31, 0
    li      r8, 4
    bl      pci_write
    li      r3, 12
    li32    r7, 0xFF00
    li      r8, 4
    bl      pci_write
    li      r3, 4
    li      r7, 6
    li      r8, 4
    bl      pci_write
    li      r3, 193
    stb     r3, 0x38(r31)
    lbz     r3, 0x39(r31)
    ori     r3, r3, 0x8
    stb     r3, 0x39(r31)
.L_70DC:
    li      r3, 0
    li      r4, 0
    putb    r3, dma_flags
    putb    r4, dma_running
    addi    r3, r30, 0
    lwz     r30, 8(r1)
    lwz     r31, 4(r1)
    return

# Copies memory with the SCSI chip, which is this board's DMA unit. r3: to; r4: from; r5: words.
func    scsi_copy
    push    r31, r30, r29, r28
    push    r27
    addi    r27, r5, 0
    lis     r31, 0xC100
    addi    r28, r4, 0
    mflr    r30
    addi    r29, r3, 0
    getb    r3, dma_flags
    btst    r3, 7
    beq     .L_7154
    bl      dma_wait
.L_7154:
    getb    r4, dma_flags
    ori     r4, r4, 0x80
    putb    r4, dma_flags
    bl      scsi_clear_irq
    addr    r3, dma_copy_list-4
    li      r4, 4
    lis     r5, 0xC000
    rlwimi  r5, r27, 2, 0xFFFFFC
    stwbrx  r5, r3, r4
    add     r3, r3, r4
    stwbrx  r28, r3, r4
    add     r3, r3, r4
    stwbrx  r29, r3, r4
    add     r3, r3, r4
    lis     r5, 0x9808
    stwbrx  r5, r3, r4
    add     r3, r3, r4
    li      r5, 1
    stwbrx  r5, r3, r4
    add     r3, r3, r4
    addr    r3, dma_copy_list
    putw    r3, dma_next
    li      r4, 44
    stwbrx  r3, r4, r31
    getb    r3, dma_flags
    ori     r3, r3, 0x40
    putb    r3, dma_flags
    li      r4, -1
    putb    r4, dma_running
    lbz     r3, 0x3B(r31)
    ori     r3, r3, 0x14
    stb     r3, 0x3B(r31)
    bl      wait_33_ticks
    getb    r3, dma_flags
    rlwinm  r3, r3, 0, ~0x40
    putb    r3, dma_flags
    addi    r5, r27, 0
    mtlr    r30
    addi    r3, r29, 0
    addi    r4, r28, 0
    pop     r27
    pop     r31, r30, r29, r28
    blr

# Runs a list of copies with the SCSI chip.
func    scsi_run
    push    r31, r30, r29
    mflr    r30
    addi    r29, r3, 0
    lis     r31, 0xC100
    getb    r3, dma_flags
    btst    r3, 7
    beq     .L_726C
    bl      dma_wait
.L_726C:
    getb    r3, dma_flags
    ori     r3, r3, 0x80
    putb    r3, dma_flags
    bl      scsi_clear_irq
    putw    r29, dma_next
    li      r3, 44
    stwbrx  r29, r3, r31
    getb    r3, dma_flags
    ori     r3, r3, 0x40
    putb    r3, dma_flags
    li      r3, -1
    putb    r3, dma_running
    lbz     r3, 0x3B(r31)
    ori     r3, r3, 0x14
    stb     r3, 0x3B(r31)
    bl      wait_33_ticks
    getb    r3, dma_flags
    rlwinm  r3, r3, 0, ~0x40
    putb    r3, dma_flags
    mtlr    r30
    addi    r3, r29, 0
    pop     r31, r30, r29
    blr

# Waits until the chip is free and takes it. Nothing calls it.
func    scsi_lock
    push    r2, r0, r3
.L_7304:
    getb    r3, dma_flags
    btst    r3, 7
    bne-    .L_7304
    ori     r3, r3, 0x80
    putb    r3, dma_flags
    pop     r2, r0, r3
    blr

# The SCSI chip's part of the interrupt handler: the next copy of the list, or the end of it.
func    scsi_irq
    li      r3, 0x400
    mtcrf   4, r3
    getb    r2, dma_unit_flags
    btst    r2, 7
    bnelr
    getb    r9, SCSI+0x14, r10
    btst    r9, 2
    beq     .L_7364
    rlwinm  r9, r9, 0, ~0x4
    stb     r9, SCSI+0x14@l(r10)
.L_7364:
    btst    r9, 0
    beq     scsi_irq_end_512
    lbz     r9, 0xC(r10)
    btst    r9, 3
    beq     scsi_irq_end_512
    li      r8, 44
    lwbrx   r9, r8, r10
    getw    r7, dma_next
    addi    r7, r7, 12
    putw    r7, dma_next
    cmpw    r7, r9
    beq     .L_73B4
    getb    r9, scsi_out_of_step
    addi    r9, r9, 1
    putb    r9, scsi_out_of_step
    addi    r9, r7, 0
.L_73B4:
    lwbrx   r9, 0, r9
    lis     r8, 0x9808
    cmplw   r9, r8
    beq     scsi_irq_dma_done
    lbz     r9, 0x3B(r10)
    ori     r9, r9, 0x14
    stb     r9, 0x3B(r10)

# Ends of scsi_irq: waits 33 ticks and returns in cr5 whether the interrupt was the chip's.
func    scsi_irq_wait
    mftb    r0
.L_73D4:
    mftb    r2
    subf    r2, r0, r2
    cmpwi   r2, 33
    ble-    .L_73D4
    b       .L_73F4
entry   scsi_irq_dma_done
    li      r9, 0
    putb    r9, dma_running
.L_73F4:
    li      r9, 0x400
    b       .L_7400
entry   scsi_irq_end_512
    li      r9, 512
.L_7400:
    mtcrf   4, r9
    blr

# Waits 33 ticks.
func    wait_33_ticks
    li      r3, 33
    b       wait_ticks

# Clears the SCSI chip's interrupt status.
func    scsi_clear_irq
    lbz     r2, 0x14(r31)
    btst    r2, 2
    beq     .L_7424
    rlwinm  r2, r2, 0, ~0x4
    stb     r2, 0x14(r31)
.L_7424:
    btst    r2, 0
    beqlr
    lbz     r0, 0xC(r31)
    blr
