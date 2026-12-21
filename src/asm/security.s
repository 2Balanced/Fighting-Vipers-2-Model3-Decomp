/* FUNC 0x9C84 0x33C */
# The protection chip
#
# The chip decodes what it is sent, with a key. The game asks it once, at the start, to decode a
# block that must give the copyright text. If that is wrong, bit 0 of game_flags is set, and
# nothing happens at first; but then the main loop (tasks_run), during half of the time, pushes a
# matrix in every frame that it never takes back, until the matrix stack runs into other data.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sends the r8 bytes at r7 to the security board and compares the r6 bytes it makes of them with
# the text at r5. r3: the key; r4: a buffer. Returns -1 if they agree, else 0.
func    security_check
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    push    r19, r20, r21
    mr      r16, r3
    mr      r17, r4
    mr      r18, r5
    mr      r19, r6
    mr      r20, r7
    mr      r21, r8
    mr      r3, r17
    mr      r4, r20
    mr      r5, r21
.L_9CD0:
    lbz     r2, 0(r4)
    stb     r2, 0(r3)
    addi    r4, r4, 1
    addi    r3, r3, 1
    addic.  r5, r5, -1
    bne     .L_9CD0
    mr      r3, r16
    mr      r4, r17
    mr      r5, r21
    mr      r6, r19
    bl      security_exchange
    cmpwi   r3, 0
    beq     .L_9D3C
    mr      r3, r18
    mr      r4, r17
    mr      r5, r19
.L_9D10:
    lbz     r2, 0(r3)
    lbz     r6, 0(r4)
    cmpw    r2, r6
    bne     .L_9D30
    addi    r3, r3, 1
    addi    r4, r4, 1
    addic.  r5, r5, -1
    bne     .L_9D10
.L_9D30:
    bne     .L_9D3C
    li      r3, -1
    b       .L_9D40
.L_9D3C:
    li      r3, 0
.L_9D40:
    pop     r19, r20, r21
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Sends the r5 bytes at r4 to the security board and gets r6 bytes back in their place. r3: the
# key. Returns 0 if the board does not answer in time, else -1.
func    security_exchange
    push    r16, r17, r18, r19
    mr      r16, r3
    mr      r17, r4
    mr      r18, r5
    mr      r19, r6
    li      r3, 0
    addr    r4, SECURITY_14
    stwbrx  r3, 0, r4
    lis     r4, 0xFE18
    addi    r5, r17, -2
    add     r6, r5, r18
.L_9DAC:
    lhzu    r3, 2(r5)
    stwbrx  r3, 0, r4
    addi    r4, r4, 4
    cmpw    r5, r6
    blt-    .L_9DAC
    li      r3, 0
    addr    r4, SECURITY_10
    stwbrx  r3, 0, r4
    addr    r4, SECURITY_KEY
    stwbrx  r16, 0, r4
    addr    r4, SECURITY_DATA
    lis     r5, 0xFE1A
    addi    r6, r17, -2
    add     r7, r6, r19
    lwbrx   r3, 0, r4
.L_9DF4:
    li32    r8, 0x411A8
.L_9DFC:
    addic.  r8, r8, -1
    blt     .L_9E28
    lwbrx   r3, 0, r5
    btst    r3, 0
    bne-    .L_9DFC
    lwbrx   r3, 0, r4
    sthu    r3, 2(r6)
    cmpw    r6, r7
    blt-    .L_9DF4
    li      r3, -1
    b       .L_9E2C
.L_9E28:
    li      r3, 0
.L_9E2C:
    pop     r16, r17, r18, r19
    blr

# Has the security board decode the 130 bytes security_data, which must give the copyright text
# security_text. If not, sets bit 0 of the game flags.
func    security_start_check
    enter
    addi    r1, r1, -256
    li      r3, 544
    mr      r4, r1
    addr    r5, security_text               # "************* [[ Fighting Vipers 2 ]] in <<MODEL-3>> Copy..."
    getw    r6, security_text_size
    addr    r7, security_data
    getw    r8, security_data_size
    bl      security_check
    cmpwi   r3, -1
    beq     .L_9E9C
    getw    r3, game_flags
    ori     r3, r3, 0x1
    putw    r3, game_flags
.L_9E9C:
    addi    r1, r1, 256
    return

table   security_text_size
    # bytes of the right answer, security_text
    .4byte  128

entry   security_text
    .asciz  "************* [[ Fighting Vipers 2 ]] in <<MODEL-3>> Copyright (C)1998 SEGA Enterprises,LTD.   All right reserved. *************"
    .space  3

entry   security_data_size
    # bytes that go to the board, security_data
    .4byte  130

entry   security_data
    .byte   0x6E, 0x67, 0xE4, 0xE1, 0x7C, 0x9C, 0xC0, 0x64, 0x92, 0xE6, 0x68, 0x60, 0x9A, 0x2B, 0x6E, 0xF5
    .byte   0x94, 0x40, 0xFE, 0x32, 0x8E, 0x32, 0x2E, 0x0B, 0x48, 0xD8, 0x28, 0x44, 0xC5, 0x70, 0xE4, 0x1F
    .byte   0x50, 0xD6, 0x6F, 0xDF, 0x95, 0xAF, 0x45, 0x86, 0x0D, 0x88, 0xFD, 0xAD, 0x5F, 0x44, 0x3D, 0x4F
    .byte   0x45, 0x8D, 0xFE, 0x42, 0x18, 0x9D, 0x40, 0x16, 0xDE, 0xD6, 0x44, 0xCD, 0x9B, 0x80, 0x9C, 0xED
    .byte   0x2E, 0x4E, 0x7C, 0x50, 0x53, 0xA8, 0x06, 0x4F, 0x3F, 0x27, 0x35, 0xE2, 0xAC, 0x74, 0x5C, 0xBF
    .byte   0xE3, 0x6E, 0x87, 0xDF, 0x65, 0xC5, 0xA1, 0x98, 0x1D, 0xA9, 0x00, 0xA5, 0x48, 0xA2, 0x72, 0xD3
    .byte   0x06, 0x47, 0x2F, 0x2B, 0x48, 0x82, 0x50, 0x51, 0x2E, 0x15, 0x90, 0xB1, 0x88, 0x0B, 0xEB, 0x6D
    .byte   0x98, 0x1A, 0xA8, 0xA9, 0x79, 0xAA, 0x03, 0xF5, 0xA4, 0x47, 0xA2, 0x56, 0xEC, 0x3F, 0xB6, 0xFC
    .byte   0xBF, 0x82
    .space  2
