# Macros of the hand-written assembly.
#
# The original was plainly assembled from macros too: these fixed sequences make up most of
# it. The names are ours. Conventions of the assembly half:
#   r1        stack, always in steps of 16 bytes; the return address is kept at 0(r1), and
#             there is no back chain (C wants one: see ccall)
#   r2        scratch of the put and getf macros, so never live across one of them
#   r12-r15   the current object and, in much of the game code, the two players
#   f20-f31   the current matrix (src/asm/matrix.s)
# A routine keeps the registers it needs with push and pop; nothing is preserved by rule.

        .ifndef ASM_INC
        .set    ASM_INC, 1

# ---- routines ---------------------------------------------------------------------------

# Start of a routine.
        .macro  func name
        .global \name
        .type   \name, @function
\name:
        .endm

# A table between the routines.
        .macro  table name
        .global \name
        .type   \name, @object
\name:
        .endm

# A place inside a routine or table that other code refers to.
        .macro  entry name
        .global \name
\name:
        .endm

# One row of a table whose rows are pointed to one by one: its name, then its numbers.
        .macro  row name, numbers:vararg
        .global \name
\name:  .2byte  \numbers
        .endm

# A text other code refers to.
        .macro  string name, text
        .global \name
\name:  .asciz  "\text"
        .endm

# A message of the error screen: 1, the game goes on after it, or 0, it stops for good; then the text.
        .macro  message name, goes_on, text
        .global \name
\name:  .byte   \goes_on
        .asciz  "\text"
        .balign 4
        .endm

# Keep the return address.
        .macro  enter
        addi    r1, r1, -16
        mflr    r0
        stw     r0, 0(r1)
        .endm

# Put it back, and return.
        .macro  leave
        lwz     r0, 0(r1)
        mtlr    r0
        addi    r1, r1, 16
        .endm

        .macro  return
        leave
        blr
        .endm

# Call a C function: it stores the return address in its caller's frame and may spill there.
        .macro  ccall name
        addi    r1, r1, -0x100
        bl      \name
        addi    r1, r1, 0x100
        .endm

# Jump or call through entry \idx of a table of addresses (destroys r0, r2, ctr; calltab_lr
# goes through lr instead of ctr).
        .macro  tabentry idx, table
        slwi    r2, \idx, 2
        addis   r2, r2, (\table)@ha
        addi    r2, r2, (\table)@l
        lwz     r0, 0(r2)
        .endm
        .macro  jumptab idx, table
        tabentry \idx, \table
        mtctr   r0
        bctr
        .endm
        .macro  calltab idx, table
        tabentry \idx, \table
        mtctr   r0
        bctrl
        .endm
        .macro  calltab_lr idx, table
        tabentry \idx, \table
        mtlr    r0
        blrl
        .endm

# ---- stack ------------------------------------------------------------------------------

# Up to four registers in 16 bytes of stack; pop takes the same list and loads it backwards.
        .macro  push a, b, c, d
        addi    r1, r1, -16
        stw     \a, 0(r1)
        .ifnb   \b
        stw     \b, 4(r1)
        .endif
        .ifnb   \c
        stw     \c, 8(r1)
        .endif
        .ifnb   \d
        stw     \d, 12(r1)
        .endif
        .endm

        .macro  pop a, b, c, d
        .ifnb   \d
        lwz     \d, 12(r1)
        .endif
        .ifnb   \c
        lwz     \c, 8(r1)
        .endif
        .ifnb   \b
        lwz     \b, 4(r1)
        .endif
        lwz     \a, 0(r1)
        addi    r1, r1, 16
        .endm

        .macro  pushf a, b, c, d
        addi    r1, r1, -16
        stfs    \a, 0(r1)
        .ifnb   \b
        stfs    \b, 4(r1)
        .endif
        .ifnb   \c
        stfs    \c, 8(r1)
        .endif
        .ifnb   \d
        stfs    \d, 12(r1)
        .endif
        .endm

        .macro  popf a, b, c, d
        .ifnb   \d
        lfs     \d, 12(r1)
        .endif
        .ifnb   \c
        lfs     \c, 8(r1)
        .endif
        .ifnb   \b
        lfs     \b, 4(r1)
        .endif
        lfs     \a, 0(r1)
        addi    r1, r1, 16
        .endm

# \first up to r31 at once; \first is a register number: pushm 16.
        .macro  pushm first
        addi    r1, r1, -4 * (32 - \first)
        stmw    \first, 0(r1)
        .endm
        .macro  popm first
        lmw     \first, 0(r1)
        addi    r1, r1, 4 * (32 - \first)
        .endm

# ---- variables and constants -----------------------------------------------------------

# rd = address of sym. li32: the same two instructions with a plain number. The forms ending
# in o build the value with ori instead of addi.
        .macro  addr rd, sym
        lis     \rd, (\sym)@ha
        addi    \rd, \rd, (\sym)@l
        .endm
        .macro  li32 rd, value
        lis     \rd, (\value)@ha
        addi    \rd, \rd, (\value)@l
        .endm
        .macro  addro rd, sym
        lis     \rd, (\sym)@h
        ori     \rd, \rd, (\sym)@l
        .endm
        .macro  li32o rd, value
        lis     \rd, (\value)@h
        ori     \rd, \rd, (\value)@l
        .endm

# Load a variable: word, byte, halfword, signed halfword, float, double. A float load needs a
# register for the address, r2 unless another is named.
        .macro  getw rd, sym, base
        .ifb    \base
        lis     \rd, (\sym)@ha
        lwz     \rd, (\sym)@l(\rd)
        .else
        lis     \base, (\sym)@ha
        lwz     \rd, (\sym)@l(\base)
        .endif
        .endm
        .macro  getb rd, sym, base
        .ifb    \base
        lis     \rd, (\sym)@ha
        lbz     \rd, (\sym)@l(\rd)
        .else
        lis     \base, (\sym)@ha
        lbz     \rd, (\sym)@l(\base)
        .endif
        .endm
        .macro  geth rd, sym, base
        .ifb    \base
        lis     \rd, (\sym)@ha
        lhz     \rd, (\sym)@l(\rd)
        .else
        lis     \base, (\sym)@ha
        lhz     \rd, (\sym)@l(\base)
        .endif
        .endm
        .macro  getha rd, sym, base
        .ifb    \base
        lis     \rd, (\sym)@ha
        lha     \rd, (\sym)@l(\rd)
        .else
        lis     \base, (\sym)@ha
        lha     \rd, (\sym)@l(\base)
        .endif
        .endm
        .macro  getf fd, sym, base=r2
        lis     \base, (\sym)@ha
        lfs     \fd, (\sym)@l(\base)
        .endm
        .macro  getd fd, sym, base=r2
        lis     \base, (\sym)@ha
        lfd     \fd, (\sym)@l(\base)
        .endm

# Store into a variable, through r2 unless another register is named.
        .macro  putw rs, sym, base=r2
        lis     \base, (\sym)@ha
        stw     \rs, (\sym)@l(\base)
        .endm
        .macro  putb rs, sym, base=r2
        lis     \base, (\sym)@ha
        stb     \rs, (\sym)@l(\base)
        .endm
        .macro  puth rs, sym, base=r2
        lis     \base, (\sym)@ha
        sth     \rs, (\sym)@l(\base)
        .endm
        .macro  putf fs, sym, base=r2
        lis     \base, (\sym)@ha
        stfs    \fs, (\sym)@l(\base)
        .endm
        .macro  putd fs, sym, base=r2
        lis     \base, (\sym)@ha
        stfd    \fs, (\sym)@l(\base)
        .endm

# Set a variable to a small number; add a small number to it.
        .macro  setw sym, value
        li      r0, \value
        putw    r0, \sym
        .endm
        .macro  setb sym, value
        li      r0, \value
        putb    r0, \sym
        .endm
        .macro  seth sym, value
        li      r0, \value
        puth    r0, \sym
        .endm
        .macro  addw sym, value
        getw    r2, \sym
        addi    r0, r2, \value
        putw    r0, \sym
        .endm
        .macro  addb sym, value
        getb    r2, \sym
        addi    r0, r2, \value
        putb    r0, \sym
        .endm
        .macro  addh sym, value
        geth    r2, \sym
        addi    r0, r2, \value
        puth    r0, \sym
        .endm

# Integer to float: utof for an unsigned number, itof for a signed one. The doubles are
# 2^52 + n; that the sign is handled apart shows in itof.
        .macro  utof fd, rs
        addi    r1, r1, -16
        lfs     f0, FLT_2_52(0)
        stfd    f0, 0(r1)
        stw     \rs, 4(r1)
        lfd     \fd, 0(r1)
        fsub    \fd, \fd, f0
        frsp    \fd, \fd
        addi    r1, r1, 16
        .endm
        .macro  itof fd, rs
        addi    r1, r1, -16
        andis.  r2, \rs, 0x8000
        lfs     f0, FLT_2_52(0)
        mr      r2, \rs
        beq     .+12
        fneg    f0, f0
        neg     r2, r2
        stfd    f0, 0(r1)
        stw     r2, 4(r1)
        lfd     \fd, 0(r1)
        fsub    \fd, \fd, f0
        frsp    \fd, \fd
        addi    r1, r1, 16
        .endm

# Float to integer: ftoi cuts off, ftoi_near rounds.
        .macro  ftoi rd, fs
        fctiwz  f0, \fs
        addi    r1, r1, -16
        stfiwx  f0, 0, r1
        pop     \rd
        .endm
        .macro  ftoi_near rd, fs
        fctiw   f0, \fs
        addi    r1, r1, -16
        stfiwx  f0, 0, r1
        pop     \rd
        .endm

# ---- bits ---------------------------------------------------------------------------------

# Test bit \bit of \rs (0 = lowest): beq when it is clear, bne when it is set, and since it
# lands in the sign bit also bge / blt. Destroys r0.
        .macro  btst rs, bit
        rlwinm. r0, \rs, (31 - (\bit)) & 31, 0, 0
        .endm

# Set or clear bit \bit of a word in memory.
        .macro  flag_on sym, bit
        getw    r2, \sym
        .if     \bit > 15
        oris    r0, r2, 1 << (\bit - 16)
        .else
        ori     r0, r2, 1 << \bit
        .endif
        putw    r0, \sym
        .endm
        .macro  flag_off sym, bit
        getw    r2, \sym
        rlwinm  r0, r2, 0, ~(1 << \bit)
        putw    r0, \sym
        .endm

# ---- the program's own steps ---------------------------------------------------------------

# Object \obj (a pointer variable) off; on, with \routine as what it runs each frame.
        .macro  obj_off obj
        getw    r2, \obj
        lwz     r0, 0(r2)
        rlwinm  r0, r0, 0, ~1
        stw     r0, 0(r2)
        .endm
        .macro  obj_start obj, routine, reg=r3
        getw    r2, \obj
        lwz     r0, 0(r2)
        ori     r0, r0, 1
        stw     r0, 0(r2)
        addr    \reg, \routine
        stw     \reg, 4(r2)
        .endm

# The word \rs into battery RAM, at the place that mirrors the address in r2: its upper
# half, then its lower one, each in a word of its own.
        .macro  bkput rs
        rlwinm  r2, r2, 1, 0x1FFFC
        oris    r2, r2, BATTERY_RAM@h
        rotlwi  \rs, \rs, 16
        stwbrx  \rs, 0, r2
        addi    r2, r2, 4
        rotlwi  \rs, \rs, 16
        stwbrx  \rs, 0, r2
        .endm

# Write a text at a column and row of the text layer.
        .macro  print text, column, row
        addi    r1, r1, -16
        addr    r3, \text
        addr    r4, text_layer
        li      r5, \column
        li      r6, \row
        li      r7, 0
        li      r8, 0
        bl      draw_text
        addi    r1, r1, 16
        .endm

# Begin a new node of the display list with the state set so far: closes the open one.
        .macro  pmg_node
        getw    r2, pmg_flags
        btst    r2, 31
        beq     .+12
        bl      pmg_close_node
        b       .+24
        flag_on pmg_flags, 31
        bl      pmg_open_node
        .endm

# ---- special registers the assembler has no names for --------------------------------------

        .set    DEC, 22
        .set    SDR1, 25
        .set    SRR0, 26
        .set    SRR1, 27
        .set    SPRG0, 272
        .set    SPRG1, 273
        .set    SPRG2, 274
        .set    SPRG3, 275
        .set    PVR, 287
        .irp    n, 0, 1, 2, 3
        .set    IBAT\n\()U, 528 + 2 * \n
        .set    IBAT\n\()L, 529 + 2 * \n
        .set    DBAT\n\()U, 536 + 2 * \n
        .set    DBAT\n\()L, 537 + 2 * \n
        .endr
        .set    DMISS, 976
        .set    DCMP, 977
        .set    HASH1, 978
        .set    HASH2, 979
        .set    IMISS, 980
        .set    ICMP, 981
        .set    RPA, 982
        .set    HID0, 1008
        .set    IABR, 1010

# ---- the constants at 0x1500, within reach of a load without a base register -----------------

        .set    FLT_0, 0x1500
        .set    FLT_1, 0x1504
        .set    FLT_HALF, 0x1508
        .set    FLT_10, 0x150C
        .set    FLT_TENTH, 0x1510
        .set    FLT_2048, 0x1514
        .set    FLT_2_52, 0x1520                # 2^52: what utof and itof work with

        .endif
