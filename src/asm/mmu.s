/* FUNC 0x90C0 0x6BC */
# Address translation
#
# mmu_init sets up blocks for the RAM, the program's part of the CROM and the devices, and pages
# for the rest. This processor leaves it to the program to find a page that is not in its TLB, so
# there are handlers for that: they look it up in a table in the CROM, one byte for 64 KB. There
# are two sets of them, for boards with the PCI bridge MPC105 and with the MPC106.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Switches address translation off, sets up the memory map and switches it on again.
func    mmu_init
    enter
    isync
    mfmsr   r3
    rlwinm  r3, r3, 0, ~0x30
    mtmsr   r3
    isync
    bl      mmu_init_bats
    bl      mmu_init_pages
    isync
    mfmsr   r3
    ori     r3, r3, 0x30
    mtmsr   r3
    isync
    return

# Sets the block registers.
func    mmu_init_bats
    isync
    li      r3, 0
    mtspr   IBAT0U, r3
    mtspr   IBAT0L, r3
    mtspr   IBAT1U, r3
    mtspr   IBAT1L, r3
    mtspr   IBAT2U, r3
    mtspr   IBAT2L, r3
    mtspr   IBAT3U, r3
    mtspr   IBAT3L, r3
    mtspr   DBAT0U, r3
    mtspr   DBAT0L, r3
    mtspr   DBAT1U, r3
    mtspr   DBAT1L, r3
    mtspr   DBAT2U, r3
    mtspr   DBAT2L, r3
    mtspr   DBAT3U, r3
    mtspr   DBAT3L, r3
    lwz     r3, 0x84(0)
    srwi    r3, r3, 16
    cmplwi  r3, 2
    beq     .L_924C
    isync
    li32o   r3, 15
    mtspr   IBAT0U, r3
    li32o   r3, 17
    mtspr   IBAT0L, r3
    li32o   r3, 0xFF0001FF
    mtspr   IBAT1U, r3
    li32o   r3, 0xFF000011
    mtspr   IBAT1L, r3
    li32o   r3, 15
    li32o   r4, 25
    li32o   r5, 0xC00FF
    li32o   r6, 0x10001A
    li32o   r7, 0xFF8000FF
    li32o   r8, 0xFF800019
    li32o   r9, 0xF10001FF
    addro   r10, TILE_RAM+0x3A
    mfspr   r2, PVR
    srwi    r0, r2, 16
    cmpwi   r0, 6
    bne     .L_9224
    rlwinm  r0, r2, 0, 0xFFFF
    cmpwi   r0, 259
    bge     .L_9224
    andi.   r0, r4, 0x20
    bne     .L_9200
    ori     r4, r4, 0x40
.L_9200:
    andi.   r0, r6, 0x20
    bne     .L_920C
    ori     r6, r6, 0x40
.L_920C:
    andi.   r0, r8, 0x20
    bne     .L_9218
    ori     r8, r8, 0x40
.L_9218:
    andi.   r0, r10, 0x20
    bne     .L_9224
    ori     r10, r10, 0x40
.L_9224:
    mtspr   DBAT0U, r3
    mtspr   DBAT0L, r4
    mtspr   DBAT1U, r5
    mtspr   DBAT1L, r6
    mtspr   DBAT2U, r7
    mtspr   DBAT2L, r8
    mtspr   DBAT3U, r9
    mtspr   DBAT3L, r10
    isync
    b       .L_92E4
.L_924C:
    isync
    li32o   r3, 31
    mtspr   IBAT0U, r3
    li32o   r3, 17
    mtspr   IBAT0L, r3
    li32o   r3, 0xFF0001FF
    mtspr   IBAT1U, r3
    li32o   r3, 0xFF000011
    mtspr   IBAT1L, r3
    li32o   r3, 31
    li32o   r4, 25
    li32o   r5, 0xFE0001FF
    li32o   r6, 0xFE00003A
    li32o   r7, 0xFF8000FF
    li32o   r8, 0xFF800019
    li32o   r9, 0xFF0000FF
    li32o   r10, 0xFF000039
    mtspr   DBAT0U, r3
    mtspr   DBAT0L, r4
    mtspr   DBAT1U, r5
    mtspr   DBAT1L, r6
    mtspr   DBAT2U, r7
    mtspr   DBAT2L, r8
    mtspr   DBAT3U, r9
    mtspr   DBAT3L, r10
    isync
.L_92E4:
    blr

# Sets the segments from a table in the CROM and SDR1, empties the TLB, and puts the handlers of
# its misses in place at 0x1000, 0x1100 and 0x1200: the first set on a board with the MPC105
# bridge, the second with the MPC106.
func    mmu_init_pages
    lwz     r3, 0x84(0)
    srwi    r3, r3, 16
    cmplwi  r3, 2
    beq     .L_93A4
    isync
    li32    r3, 0xFF94DFFC
    addi    r8, r3, 4
    li      r4, 0
    li      r5, 16
.L_9310:
    lwzu    r6, 4(r3)
    lwzu    r7, 4(r3)
    add     r7, r7, r8
    rlwinm  r6, r6, 0, 0xFF000000
    rlwimi  r6, r7, 24, 0xFFFFFF
    mtsrin  r6, r4
    addis   r4, r4, 0x1000
    addic.  r5, r5, -1
    bne-    .L_9310
    addr    r3, CROM_PAGE_TABLE
    andis.  r3, r3, 0xFFFF
    sync
    mtspr   SDR1, r3
    isync
    xor     r3, r3, r3
    li      r4, 32
.L_9354:
    tlbie   r3
    tlbsync
    addi    r3, r3, 0x1000
    addic.  r4, r4, -1
    bne-    .L_9354
    li32    r4, 0x48000002
    addr    r3, itlb_miss
    rlwimi  r3, r4, 0, ~0x3FFFFFC
    stw     r3, 0x1000(0)
    addr    r3, dtlb_load_miss
    rlwimi  r3, r4, 0, ~0x3FFFFFC
    stw     r3, 0x1100(0)
    addr    r3, dtlb_store_miss
    rlwimi  r3, r4, 0, ~0x3FFFFFC
    stw     r3, 0x1200(0)
    b       .L_944C
.L_93A4:
    isync
    li32    r3, 0xFF94E07C
    addi    r8, r3, 4
    li      r4, 0
    li      r5, 16
.L_93BC:
    lwzu    r6, 4(r3)
    lwzu    r7, 4(r3)
    add     r7, r7, r8
    rlwinm  r6, r6, 0, 0xFF000000
    rlwimi  r6, r7, 24, 0xFFFFFF
    mtsrin  r6, r4
    addis   r4, r4, 0x1000
    addic.  r5, r5, -1
    bne-    .L_93BC
    addr    r3, CROM_PAGE_TABLE
    andis.  r3, r3, 0xFFFF
    sync
    mtspr   SDR1, r3
    isync
    xor     r3, r3, r3
    li      r4, 32
.L_9400:
    tlbie   r3
    tlbsync
    addi    r3, r3, 0x1000
    addic.  r4, r4, -1
    bne-    .L_9400
    li32    r4, 0x48000002
    addr    r3, itlb_miss_2
    rlwimi  r3, r4, 0, ~0x3FFFFFC
    stw     r3, 0x1000(0)
    addr    r3, dtlb_load_miss_2
    rlwimi  r3, r4, 0, ~0x3FFFFFC
    stw     r3, 0x1100(0)
    addr    r3, dtlb_store_miss_2
    rlwimi  r3, r4, 0, ~0x3FFFFFC
    stw     r3, 0x1200(0)
.L_944C:
    isync
    blr

# TLB miss of an instruction (exception 0x1000). No program lies in paged memory, so this goes on
# to the exception for a missing page, 0x400.
func    itlb_miss
    mfspr   r2, SRR1
    rlwinm  r2, r2, 0, 0xFFFF
    oris    r2, r2, 0x4000
    mtspr   SRR1, r2
    mfmsr   r2
    rlwinm  r2, r2, 0, ~0x20000
    mtmsr   r2
    ba      0x400

# Where the handlers below go when an address has no page: sets DSISR and DAR and goes on to
# exception 0x300. Entered at the top for a store into a page that must not be written, at the
# second label for a page that is not there.
func    dtlb_fault
    mfspr   r3, SRR1
    mfdsisr r2
    rlwimi  r2, r3, 9, 0x2000000
    oris    r2, r2, 0x800
    rlwinm  r1, r3, 0, 0xFFFF
    mtspr   SRR1, r1
    mtdsisr r2
    b       .L_94B0
entry   dtlb_fault_no_page
    mfspr   r3, SRR1
    mfdsisr r2
    rlwimi  r2, r3, 9, 0x2000000
    oris    r2, r2, 0x4000
    rlwinm  r1, r3, 0, 0xFFFF
    mtspr   SRR1, r1
    mtdsisr r2
.L_94B0:
    mfspr   r2, DMISS
    mfspr   r1, SRR1
    rlwinm. r0, r1, 0, 0x1
    beq     .L_94C4
    xori    r2, r2, 0x7
.L_94C4:
    mtdar   r2
    mtcrf   0x80, r3
    mfmsr   r1
    rlwinm  r1, r1, 0, ~0x20000
    mtmsr   r1
    ba      0x300

# TLB miss of a load (exception 0x1100): looks the page up in the table and puts it into the TLB.
func    dtlb_load_miss
    mfspr   r3, DMISS
    mfsrin  r2, r3
    rlwinm  r3, r3, 16, 0xFFF
    slwi    r1, r2, 8
    add     r3, r3, r1
    lbz     r3, 0(r3)
    rlwinm. r0, r3, 0, 0x4
    bc      13, 2, dtlb_fault_no_page
    rlwinm. r0, r3, 0, 0x3
    bne     .L_9514
    mfspr   r1, SRR1
    rlwinm  r1, r1, 18, 0x1
    rlwnm.  r0, r2, r1, 0x40000000
    bc      5, 2, dtlb_fault_no_page
.L_9514:
    mfspr   r1, DMISS
    srwi    r2, r1, 23
    cmplwi  r2, 508
    bne     .L_9528
    rlwinm  r1, r1, 0, ~0xF000000
.L_9528:
    rlwimi  r3, r1, 0, 0xFFFFF000
    xori    r3, r3, 0x104
    mfspr   r2, PVR
    srwi    r0, r2, 16
    cmpwi   r0, 6
    bne     .L_9550
    rlwinm  r0, r2, 0, 0xFFFF
    cmpwi   r0, 259
    bge     .L_9550
    ori     r3, r3, 0x40
.L_9550:
    ori     r3, r3, 0x8
    mtspr   RPA, r3
    mfspr   r3, SRR1
    mtcrf   0x80, r3
    mfspr   r1, DMISS
    tlbld   r1
    rfi

# TLB miss of a store (exception 0x1200): the same, and looks whether the page may be written.
func    dtlb_store_miss
    mfspr   r3, DMISS
    mfsrin  r2, r3
    rlwinm  r3, r3, 16, 0xFFF
    slwi    r1, r2, 8
    add     r3, r3, r1
    lbz     r3, 0(r3)
    andi.   r1, r3, 0x84
    cmpwi   r1, 132
    beq+    .L_95C0
    cmpwi   r1, 4
    bc      5, 2, dtlb_fault_no_page
    mfspr   r1, SRR1
    rlwinm  r1, r1, 18, 0x1
    rlwnm.  r0, r2, r1, 0x40000000
    andi.   r1, r3, 0x3
    bne     .L_95B8
    cmpwi   r1, 3
    bne     .L_95C0
    b       dtlb_fault
.L_95B8:
    cmpwi   r1, 2
    bc      5, 2, dtlb_fault
.L_95C0:
    mfspr   r1, DMISS
    srwi    r2, r1, 23
    cmplwi  r2, 508
    bne     .L_95D4
    rlwinm  r1, r1, 0, ~0xF000000
.L_95D4:
    rlwimi  r3, r1, 0, 0xFFFFF000
    xori    r3, r3, 0x104
    mfspr   r2, PVR
    srwi    r0, r2, 16
    cmpwi   r0, 6
    bne     .L_95FC
    rlwinm  r0, r2, 0, 0xFFFF
    cmpwi   r0, 259
    bge     .L_95FC
    ori     r3, r3, 0x40
.L_95FC:
    ori     r3, r3, 0x8
    mtspr   RPA, r3
    mfspr   r3, SRR1
    mtcrf   0x80, r3
    mfspr   r1, DMISS
    tlbld   r1
    rfi

# Second set: TLB miss of an instruction.
func    itlb_miss_2
    mfspr   r2, SRR1
    rlwinm  r2, r2, 0, 0xFFFF
    oris    r2, r2, 0x4000
    mtspr   SRR1, r2
    mfmsr   r2
    rlwinm  r2, r2, 0, ~0x20000
    mtmsr   r2
    ba      0x400

# Second set: no page for the address of a load or store.
func    dtlb_fault_2
    mfspr   r3, SRR1
    mfdsisr r2
    rlwimi  r2, r3, 9, 0x2000000
    oris    r2, r2, 0x800
    rlwinm  r1, r3, 0, 0xFFFF
    mtspr   SRR1, r1
    mtdsisr r2
    b       .L_9674
entry   dtlb_fault_no_page_2
    mfspr   r3, SRR1
    mfdsisr r2
    rlwimi  r2, r3, 9, 0x2000000
    oris    r2, r2, 0x4000
    rlwinm  r1, r3, 0, 0xFFFF
    mtspr   SRR1, r1
    mtdsisr r2
.L_9674:
    mfspr   r2, DMISS
    mfspr   r1, SRR1
    rlwinm. r0, r1, 0, 0x1
    beq     .L_9688
    xori    r2, r2, 0x7
.L_9688:
    mtdar   r2
    mtcrf   0x80, r3
    mfmsr   r1
    rlwinm  r1, r1, 0, ~0x20000
    mtmsr   r1
    ba      0x300

# Second set: TLB miss of a load.
func    dtlb_load_miss_2
    mfspr   r3, DMISS
    mfsrin  r2, r3
    rlwinm  r3, r3, 16, 0xFFF
    slwi    r1, r2, 8
    add     r3, r3, r1
    lbz     r3, 0(r3)
    rlwinm. r0, r3, 0, 0x4
    bc      13, 2, dtlb_fault_no_page_2
    rlwinm. r0, r3, 0, 0x3
    bne     .L_96D8
    mfspr   r1, SRR1
    rlwinm  r1, r1, 18, 0x1
    rlwnm.  r0, r2, r1, 0x40000000
    bc      5, 2, dtlb_fault_no_page_2
.L_96D8:
    mfspr   r1, DMISS
    rlwimi  r3, r1, 0, 0xFFFFF000
    xori    r3, r3, 0x104
    ori     r3, r3, 0x8
    mtspr   RPA, r3
    mfspr   r3, SRR1
    mtcrf   0x80, r3
    mfspr   r1, DMISS
    tlbld   r1
    rfi

# Second set: TLB miss of a store.
func    dtlb_store_miss_2
    mfspr   r3, DMISS
    mfsrin  r2, r3
    rlwinm  r3, r3, 16, 0xFFF
    slwi    r1, r2, 8
    add     r3, r3, r1
    lbz     r3, 0(r3)
    andi.   r1, r3, 0x84
    cmpwi   r1, 132
    beq+    .L_9754
    cmpwi   r1, 4
    bc      5, 2, dtlb_fault_no_page_2
    mfspr   r1, SRR1
    rlwinm  r1, r1, 18, 0x1
    rlwnm.  r0, r2, r1, 0x40000000
    andi.   r1, r3, 0x3
    bne     .L_974C
    cmpwi   r1, 3
    bne     .L_9754
    b       dtlb_fault_2
.L_974C:
    cmpwi   r1, 2
    bc      5, 2, dtlb_fault_2
.L_9754:
    mfspr   r1, DMISS
    rlwimi  r3, r1, 0, 0xFFFFF000
    xori    r3, r3, 0x104
    ori     r3, r3, 0x8
    mtspr   RPA, r3
    mfspr   r3, SRR1
    mtcrf   0x80, r3
    mfspr   r1, DMISS
    tlbld   r1
    rfi
