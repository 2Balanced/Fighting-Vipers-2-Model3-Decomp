/* FUNC 0x7680 0x504 */
# Start of the program
#
# The boot ROM copies the program to address 0 and goes to the vector at 0x100 (boot/vectors.s),
# which goes on to startup: it makes the processor and the board ready, with the routines that
# follow, and ends in game_main, the C part. Some of them are used later, too, above all
# crom_bank, which selects the part of the CROM that can be read.

    .include "asm.inc"
    .include "model3.inc"

    .text

# The start of the program: the stack, address translation, the PCI bus, the registers of the
# board, the serial port, the caches. Clears the RAM, except for the two words that are to outlive
# it. Notes the version of the tile generator, looks for the SCSI chip and the DMA unit, selects
# no bank of the CROM and goes on in game_main, the C part.
func    startup
    addr    r1, stack_top
    bl      mmu_init
    bl      init_pci
    bl      init_sysregs
    bl      clear_fpscr
    bl      io_init
    bl      get_kept_words
    bl      icache_on
    bl      dcache_on
    bl      clear_ram
    bl      put_kept_words
    bl      get_tile_version
    bl      scsi_find
    bl      dma_find
    bl      crom_bank_off
    li      r3, 0
    putw    r3, video_mode_bits
    putw    r3, chip_revisions
    b       game_main

# Empties the instruction cache and switches it on.
func    icache_on
    mfspr   r3, HID0
    ori     r3, r3, 0x800
    mtspr   HID0, r3
    xori    r3, r3, 0x800
    mtspr   HID0, r3
    ori     r3, r3, 0x8000
    isync
    mtspr   HID0, r3
    isync
    blr

# Empties the data cache and switches it on.
func    dcache_on
    mfspr   r3, HID0
    ori     r3, r3, 0x400
    mtspr   HID0, r3
    xori    r3, r3, 0x400
    mtspr   HID0, r3
    ori     r3, r3, 0x4000
    sync
    mtspr   HID0, r3
    sync
    blr

# Writes the cache lines from r3 to r4 back to memory.
func    dcache_flush
    rlwinm  r3, r3, 0, 0xFFFFFFE0
    rlwinm  r4, r4, 0, 0xFFFFFFE0
    subf    r5, r3, r4
    srwi    r5, r5, 5
    addi    r5, r5, 1
    mfctr   r4
    mtctr   r5
.L_7744:
    dcbf    0, r3
    addi    r3, r3, 32
    bdnz    .L_7744
    mtctr   r4
    blr

# Fetches the two words that outlive clear_ram.
func    get_kept_words
    addr    r3, kept_words
    lwz     r16, 0(r3)
    lwz     r17, 4(r3)
    blr

# Puts them back.
func    put_kept_words
    addr    r3, kept_words
    stw     r16, 0(r3)
    stw     r17, 4(r3)
    blr

# Clears the RAM above the program, 0x300000 to 0x798000.
func    clear_ram
    addr    r3, jtag_mask_none-4
    addr    r4, dma_buffer-4
    li      r5, 0
.L_7794:
    cmpw    r3, r4
    bge     .L_77A4
    stwu    r5, 4(r3)
    b       .L_7794
.L_77A4:
    blr

# Clears the floating-point status.
func    clear_fpscr
    li      r3, 0
    stw     r3, 0(r1)
    lfs     f1, 0(r1)
    mtfsf   0xff, f1
    blr

# Sets the system registers of the board.
func    init_sysregs
    li      r3, 255
    putb    r3, SYS_LED
    li      r3, 255
    putb    r3, SYS_TAP_OUT
    li      r3, 0
    putb    r3, SYS_04
    putb    r3, SYS_00
    li      r3, 255
    putb    r3, SYS_CROM_BANK
    li      r3, 175
    putb    r3, SYS_3C
    blr

# Switches on device 11 of the PCI bus: 3 into its command register, 1 into register 0x50.
func    init_pci
    enter
    li      r3, 4
    li      r4, 11
    li      r5, 0
    li      r6, 0
    li      r7, 3
    li      r8, 2
    bl      pci_write
    li      r3, 80
    li      r4, 11
    li      r5, 0
    li      r6, 0
    li      r7, 1
    li      r8, 4
    bl      pci_write
    return

# Finds the board's PCI bridge (vendor 0x1057, Motorola): tries the access of the MPC106, then of
# the MPC105. Word 0x84 gets its device number and revision. Word 0x80 keeps the processor this
# was done for, so that it happens once only.
func    get_bridge_version
    lwz     r3, 0x80(0)
    mfspr   r4, PVR
    cmplw   r3, r4
    beqlr
    mflr    r31
    addr    r3, .L_78A4
    bl      hook_vectors
    lis     r3, 0x2
    stw     r3, 0x84(0)
    li      r3, 0
    li      r4, 0
    li      r5, 0
    li      r6, 0
    li      r8, 2
    bl      pci_read
    addi    r3, r7, 0
    cmplwi  r3, 0x1057
    beq     .L_78D8
.L_78A4:
    bl      unhook_vectors
    lis     r3, 0x1
    stw     r3, 0x84(0)
    li      r3, 0
    li      r4, 0
    li      r5, 0
    li      r6, 0
    li      r8, 2
    bl      pci_read
    addi    r3, r7, 0
    cmplwi  r3, 0x1057
    bne     .L_7934
    b       .L_78DC
.L_78D8:
    bl      unhook_vectors
.L_78DC:
    li      r30, 0
    li      r3, 2
    li      r4, 0
    li      r5, 0
    li      r6, 0
    li      r8, 2
    bl      pci_read
    addi    r3, r7, 0
    rlwimi  r30, r3, 16, 0xFFFF0000
    li      r3, 8
    li      r4, 0
    li      r5, 0
    li      r6, 0
    li      r8, 1
    bl      pci_read
    addi    r3, r7, 0
    rlwimi  r30, r3, 8, 0xFF00
    stw     r30, 0x84(0)
    mfspr   r3, PVR
    stw     r3, 0x80(0)
    mtlr    r31
    blr
.L_7934:
    b       .L_7934

# Puts a branch to r3 at every exception vector, keeps the old words from address 4 on and lets
# the processor use the vectors in RAM.
func    hook_vectors
    li      r6, 0
    li      r4, 256
    li32o   r5, 0x48000002
    rlwimi  r5, r3, 0, 0x3FFFFFC
    stw     r5, 0(r6)
.L_7950:
    lwz     r7, 0(r4)
    stw     r5, 0(r4)
    cmplwi  r4, 0x1300
    addi    r4, r4, 256
    stwu    r7, 4(r6)
    blt     .L_7950
    sync
    mfmsr   r4
    isync
    stw     r4, 0x7C(0)
    sync
    rlwinm  r4, r4, 0, ~0x40
    mtmsr   r4
    crmove  4*cr0+lt, 4*cr0+lt
    blr

# Puts the old words back and the machine state as it was.
func    unhook_vectors
    li      r6, 0
    li      r4, 256
.L_7994:
    lwzu    r7, 4(r6)
    stw     r7, 0(r4)
    cmplwi  r4, 0x1300
    addi    r4, r4, 256
    blt     .L_7994
    lwz     r5, 0x7C(0)
    sync
    isync
    mtmsr   r5
    isync
    sync
    crmove  4*cr0+lt, 4*cr0+lt
    blr

# Reads from the configuration space of a PCI device into r7. r3: register; r4: device; r5: bus;
# r6: function; r8: size.
func    pci_read
    lwz     r10, 0x84(0)
    srwi    r10, r10, 16
    cmplwi  cr1, r10, 2
    lis     r9, 0xFEC0
    beq     cr1, .L_79E0
    lis     r9, 0xF080
.L_79E0:
    ori     r9, r9, 0xCF8
    lis     r10, 0x8000
    rlwimi  r10, r3, 0, 0xFC
    rlwimi  r10, r4, 11, 0xF800
    rlwimi  r10, r5, 16, 0xFF0000
    rlwimi  r10, r6, 8, 0x700
    stwbrx  r10, 0, r9
    lis     r9, 0xFEE0
    beq     cr1, .L_7A08
    lis     r9, 0xF0C0
.L_7A08:
    ori     r9, r9, 0xCFC
    mflr    r0
    mulli   r2, r8, 12
    addr    r10, .L_7A20
    add     r10, r10, r2
.L_7A20:
    mtlr    r10
    rlwinm  r10, r3, 0, 0x3
    blr
    mtlr    r0
    lbzx    r7, r10, r9
    blr
    mtlr    r0
    lhbrx   r7, r10, r9
    blr
    nop
    nop
    nop
    mtlr    r0
    lwbrx   r7, 0, r9
    blr

# The same with the result in r3.
func    pci_read_r3
    enter
    bl      pci_read
    leave
    addi    r3, r7, 0
    blr

# Writes r7 to the configuration space of a PCI device.
func    pci_write
    lwz     r10, 0x84(0)
    srwi    r10, r10, 16
    cmplwi  cr1, r10, 2
    lis     r9, 0xFEC0
    beq     cr1, .L_7A98
    lis     r9, 0xF080
.L_7A98:
    ori     r9, r9, 0xCF8
    lis     r10, 0x8000
    rlwimi  r10, r3, 0, 0xFC
    rlwimi  r10, r4, 11, 0xF800
    rlwimi  r10, r5, 16, 0xFF0000
    rlwimi  r10, r6, 8, 0x700
    stwbrx  r10, 0, r9
    lis     r9, 0xFEE0
    beq     cr1, .L_7AC0
    lis     r9, 0xF0C0
.L_7AC0:
    ori     r9, r9, 0xCFC
    mflr    r0
    mulli   r2, r8, 12
    addr    r10, .L_7AD8
    add     r10, r10, r2
.L_7AD8:
    mtlr    r10
    rlwinm  r10, r3, 0, 0x3
    blr
    mtlr    r0
    stbx    r7, r10, r9
    blr
    mtlr    r0
    sthbrx  r7, r10, r9
    blr
    nop
    nop
    nop
    mtlr    r0
    stwbrx  r7, 0, r9
    blr

# Notes the version of the tile generator in tile_version.
func    get_tile_version
    addr    r3, TILE_REGS
    lwbrx   r3, 0, r3
    rlwinm  r3, r3, 0, 0xFFFF
    putw    r3, tile_version
    blr

# Selects no bank of the CROM.
func    crom_bank_off
    li      r3, 0
    putb    r3, crom_bank_no
    li      r3, 255
    putb    r3, SYS_CROM_BANK
    blr

# Selects bank r3 of the CROM and waits until it is there: every bank has its number at its end.
func    crom_bank
    addr    r4, crom_bank_values
    lbzx    r5, r4, r3
    putb    r5, SYS_CROM_BANK
    putb    r3, crom_bank_no
    sync
    li32    r5, 0xFF7FFFF8
.L_7B74:
    lwz     r0, 0(r5)
    cmpw    r3, r0
    bne-    .L_7B74
    blr
