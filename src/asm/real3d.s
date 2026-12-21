/* FUNC 0x977C 0x508 */
# The Real3D board
#
# The Real3D board and Sega's DMA unit. dma_find notes whether the board has the unit (the top bit
# of dma_unit_flags). If so, the unit copies memory and lists of copies, and the Real3D board is
# reached through it; if not, the SCSI chip copies (scsi.s) and the Real3D board is read directly.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Looks for Sega's DMA unit on the PCI bus (device 13, vendor 0x11DB) and notes whether the board
# has one.
func    dma_find
    getb    r3, dma_unit_flags
    rlwinm  r3, r3, 0, ~0x80
    putb    r3, dma_unit_flags
    push    r31, r30, r29, r28
    mflr    r31
    lis     r30, 0xC200
    li      r4, 13
    li      r5, 0
    li      r6, 0
    li      r3, 0
    li      r8, 2
    bl      pci_read
    cmplwi  r7, 0x11DB
    li      r29, 0
    bne     .L_9844
    li      r3, 2
    li      r8, 2
    bl      pci_read
    cmplwi  r7, 0x1786
    li      r29, 0
    bne     .L_9844
    li      r3, 12
    li32    r7, 0xFF00
    li      r8, 4
    bl      pci_write
    li      r3, 4
    li      r7, 334
    li      r8, 2
    bl      pci_write
    li      r3, 16
    addi    r7, r30, 0
    li      r8, 4
    bl      pci_write
    li      r3, 1
    stb     r3, 0xE(r30)
    li      r3, 255
    stb     r3, 0xD(r30)
    li      r29, 1
    getb    r3, dma_unit_flags
    ori     r3, r3, 0x80
    putb    r3, dma_unit_flags
.L_9844:
    li      r3, 0
    li      r4, 0
    putb    r3, dma_flags
    putb    r4, dma_running
    addi    r3, r29, 0
    mtlr    r31
    pop     r31, r30, r29, r28
    blr

# Reads a configuration register of the Real3D board, through the DMA unit if there is one. r3:
# the register; r4: its size in bytes. Nothing calls it.
func    real3d_config_read
    getb    r10, dma_unit_flags
    btst    r10, 7
    bne     .L_98C0
    push    r31
    mflr    r31
    addi    r8, r4, 0
    li      r4, 13
    li      r5, 0
    li      r6, 0
    bl      pci_read
    addi    r3, r7, 0
    mtlr    r31
    pop     r31
    blr
.L_98C0:
    lis     r10, DMA+0x10@ha
    lis     r9, 0x2000
    rlwimi  r9, r3, 0, 0xFC
    addi    r8, r10, DMA+0x10@l
    stwbrx  r9, 0, r8
.L_98D4:
    lbz     r9, 0xC(r10)
    btst    r9, 7
    bne     .L_98D4
    addi    r8, r10, 20
    mflr    r0
    mulli   r2, r4, 12
    addr    r9, .L_98F8
    add     r9, r9, r2
.L_98F8:
    mtlr    r9
    rlwinm  r9, r3, 0, 0x3
    blr
    mtlr    r0
    lbzx    r3, r9, r8
    blr
    mtlr    r0
    lhbrx   r3, r9, r8
    blr
    nop
    nop
    nop
    mtlr    r0
    lwbrx   r3, 0, r8
    blr

# Writes r5 to a configuration register of the Real3D board, through the DMA unit if there is one.
# r3: the register; r4: its size in bytes.
func    real3d_config_write
    getb    r10, dma_unit_flags
    btst    r10, 7
    bne     .L_9978
    push    r31
    mflr    r31
    addi    r7, r5, 0
    addi    r8, r4, 0
    li      r4, 13
    li      r5, 0
    li      r6, 0
    bl      pci_write
    mtlr    r31
    pop     r31
    blr
.L_9978:
    lis     r10, DMA+0x10@ha
    lis     r9, 0x2000
    rlwimi  r9, r3, 0, 0xFC
    addi    r8, r10, DMA+0x10@l
    stwbrx  r9, 0, r8
.L_998C:
    lbz     r9, 0xC(r10)
    btst    r9, 7
    bne     .L_998C
    addi    r8, r10, 20
    mflr    r0
    mulli   r2, r4, 12
    addr    r9, .L_99B0
    add     r9, r9, r2
.L_99B0:
    mtlr    r9
    rlwinm  r9, r3, 0, 0x3
    blr
    mtlr    r0
    stbx    r5, r9, r8
    blr
    mtlr    r0
    sthbrx  r5, r9, r8
    blr
    nop
    nop
    nop
    mtlr    r0
    stwbrx  r5, 0, r8
    blr

# Reads the status word at r3 of the Real3D board, the way the board's version needs.
func    read_video_word
    getb    r10, dma_unit_flags
    btst    r10, 7
    bne     .L_9A0C
    lis     r10, 0x8400
    rlwimi  r10, r3, 0, 0x3C
    lwbrx   r3, 0, r10
    blr
.L_9A0C:
    lis     r10, 0xC200
.L_9A10:
    lbz     r9, 0xC(r10)
    btst    r9, 7
    bne     .L_9A10
    lis     r9, 0x8000
    rlwimi  r9, r3, 0, 0xFC
    addi    r8, r10, 16
    stwbrx  r9, 0, r8
    addi    r8, r10, 20
    lwbrx   r3, 0, r8
    blr

# Copies memory with Sega's DMA unit.
func    dma_unit_copy
    push    r31, r30, r29, r28
    push    r27
    lis     r31, 0xC200
    addi    r27, r5, 0
    addi    r28, r4, 0
    mflr    r30
    addi    r29, r3, 0
    getb    r3, dma_flags
    btst    r3, 7
    beq     .L_9A7C
    bl      dma_wait
.L_9A7C:
    getb    r4, dma_flags
    ori     r4, r4, 0x80
    putb    r4, dma_flags
    li      r3, 0
    stwbrx  r28, r3, r31
    li      r3, 4
    stwbrx  r29, r3, r31
    addr    r3, dma_copy_list-4
    li      r4, 4
    lis     r5, 0xC000
    rlwimi  r5, r27, 2, 0x3FFFC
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
    li      r4, -1
    putb    r4, dma_running
    li      r3, 8
    stwbrx  r27, r3, r31
    addi    r5, r27, 0
    mtlr    r30
    addi    r3, r29, 0
    addi    r4, r28, 0
    pop     r27
    pop     r31, r30, r29, r28
    blr

# Runs a list of copies with Sega's DMA unit.
func    dma_unit_run
    push    r31, r30, r29
    mflr    r30
    addi    r29, r3, 0
    lis     r31, 0xC200
    getb    r3, dma_flags
    btst    r3, 7
    beq     .L_9B68
    bl      dma_wait
.L_9B68:
    lwbrx   r3, 0, r29
    lis     r4, 0x9808
    cmplw   r3, r4
    beq     .L_9BD0
    getb    r3, dma_flags
    ori     r3, r3, 0x80
    putb    r3, dma_flags
    li      r4, 4
    lwbrx   r4, r4, r29
    li      r3, 0
    stwbrx  r4, r3, r31
    li      r4, 8
    lwbrx   r4, r4, r29
    li      r3, 4
    stwbrx  r4, r3, r31
    putw    r29, dma_next
    li      r3, -1
    putb    r3, dma_running
    lwbrx   r4, 0, r29
    rlwinm  r4, r4, 30, 0xFFFF
    li      r3, 8
    stwbrx  r4, r3, r31
.L_9BD0:
    mtlr    r30
    addi    r3, r29, 0
    pop     r31, r30, r29
    blr

# The DMA unit's part of the interrupt handler: the next copy of the list, or the end of it.
func    dma_unit_irq
    push    r31
    getb    r3, dma_unit_flags
    btst    r3, 7
    beq     .L_9C78
    getb    r3, DMA+0xC, r31
    li      r4, 1
    and.    r0, r3, r4
    beq     .L_9C78
.L_9C18:
    stb     r4, 0xD(r31)
    lbz     r3, 0xC(r31)
    and.    r0, r3, r4
    bne-    .L_9C18
    getw    r5, dma_next
    addi    r5, r5, 12
    putw    r5, dma_next
    lwbrx   r3, 0, r5
    lis     r4, 0x9808
    cmplw   r3, r4
    beq     .L_9C6C
    lwz     r4, 4(r5)
    stw     r4, 0(r31)
    lwz     r4, 8(r5)
    stw     r4, 4(r31)
    rlwinm  r3, r3, 30, 0xFFFF
    li      r4, 8
    stwbrx  r3, r4, r31
    b       .L_9C78
.L_9C6C:
    li      r3, 0
    putb    r3, dma_running
.L_9C78:
    pop     r31
    blr
