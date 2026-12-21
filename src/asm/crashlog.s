/* FUNC 0xA7C4 0x400 */
# The crash log
#
# Two routines for the battery RAM: crash_log keeps the processor's special registers there,
# behind the book-keeping record, and clear_bookkeeping clears that record.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Writes the special registers to the battery RAM, to look at after a crash. Nothing calls it.
func    crash_log
    mflr    r17
    addr    r16, bookkeep
    mfmsr   r3
    addi    r2, r16, 484
    bkput   r3
    mfspr   r3, IBAT0U
    mfspr   r4, IBAT0L
    mfspr   r5, IBAT1U
    mfspr   r6, IBAT1L
    mfspr   r7, IBAT2U
    mfspr   r8, IBAT2L
    mfspr   r9, IBAT3U
    mfspr   r10, IBAT3L
    addi    r2, r16, 488
    bkput   r3
    addi    r2, r16, 492
    bkput   r4
    addi    r2, r16, 496
    bkput   r5
    addi    r2, r16, 500
    bkput   r6
    addi    r2, r16, 504
    bkput   r7
    addi    r2, r16, 508
    bkput   r8
    addi    r2, r16, 512
    bkput   r9
    addi    r2, r16, 516
    bkput   r10
    mfspr   r3, DBAT0U
    mfspr   r4, DBAT0L
    mfspr   r5, DBAT1U
    mfspr   r6, DBAT1L
    mfspr   r7, DBAT2U
    mfspr   r8, DBAT2L
    mfspr   r9, DBAT3U
    mfspr   r10, DBAT3L
    addi    r2, r16, 520
    bkput   r3
    addi    r2, r16, 524
    bkput   r4
    addi    r2, r16, 528
    bkput   r5
    addi    r2, r16, 532
    bkput   r6
    addi    r2, r16, 536
    bkput   r7
    addi    r2, r16, 540
    bkput   r8
    addi    r2, r16, 544
    bkput   r9
    addi    r2, r16, 548
    bkput   r10
    mfdar   r3
    addi    r2, r16, 552
    bkput   r3
    mfspr   r3, SPRG0
    mfspr   r4, SPRG1
    mfspr   r5, SPRG2
    mfspr   r6, SPRG3
    addi    r2, r16, 556
    bkput   r3
    addi    r2, r16, 560
    bkput   r4
    addi    r2, r16, 564
    bkput   r5
    addi    r2, r16, 568
    bkput   r6
    mfdsisr r3
    addi    r2, r16, 572
    bkput   r3
    mfspr   r3, SRR0
    mfspr   r4, SRR1
    addi    r2, r16, 576
    bkput   r3
    addi    r2, r16, 580
    bkput   r4
    lis     r3, 0xFE0C
    addr    r4, BATTERY_RAM+0x100
    bl      bookkeep_save_record
    bl      dcache_flush
    mtlr    r17
    blr

# Clears the book-keeping record bookkeep and saves it to the battery RAM like that.
func    clear_bookkeeping
    mflr    r2
    bl      save_regs
    li      r3, 256
    addr    r4, bookkeep
    mtctr   r3
    li      r3, 0
.L_AB8C:
    addi    r2, r4, 0
    bkput   r3
    addi    r4, r4, 4
    bdnz    .L_AB8C
    bl      bookkeep_save_record
    bl      restore_regs
    mtlr    r2
    blr
