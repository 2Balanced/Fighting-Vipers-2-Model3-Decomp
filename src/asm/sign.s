/* FUNC 0x12E6C 0x844 */
/* DATA 0x110C38 */
# The display board above the screen
#
# sign_build_message_queue chooses, by what goes on in the game, codes for messages or pictures,
# puts them into a queue of 16 bytes and sends them to the board one after another. The others put
# fixed codes into the queue, or empty it; nothing calls them.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Empties the queue of codes for the sign: the 16 bytes at 0x6A of the record r12 become 255, the
# places and timers at 0x7A to 0x7D 0. The flags at 0x50 become 0x80000000. Nothing calls it.
func    sign_queue_clear
    li      r3, 0
    li      r4, -1
    addi    r5, r12, 106
    stw     r4, 0(r5)
    stw     r4, 4(r5)
    stw     r4, 8(r5)
    stw     r4, 0xC(r5)
    stb     r3, 0x7A(r12)
    stb     r3, 0x7B(r12)
    stb     r3, 0x7C(r12)
    stb     r3, 0x7D(r12)
    lis     r0, 0x8000
    stw     r0, 0x50(r12)
    blr

# Decides what the board shows: turns the requests in the flags at 0x50 of the record r12 into
# codes for the queue, for instance the winner's side or the wins in a row, and sends the board
# one code a frame. In a fight it would also show the number at 0x6046 of a fighter for 36 frames,
# or 18 (the timers at 0x7C and 0x7D), but nothing sets that number any more. It rests while the
# game is stopped. Nothing calls it.
func    sign_build_message_queue
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bnelr
    enter
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lbz     r16, 0x7A(r12)
    lbz     r17, 0x7B(r12)
    lwz     r18, 0x50(r12)
    addi    r22, r12, 106
    lbz     r28, 0x7C(r12)
    cmplwi  r28, 0
    addi    r3, r28, -1
    beq     .L_12EF4
    stb     r3, 0x7C(r12)
    # Counts down player 2's timer, 0x7D.
.L_12EF4:
    lbz     r29, 0x7D(r12)
    cmplwi  r29, 0
    addi    r3, r29, -1
    beq     .L_12F08
    stb     r3, 0x7D(r12)
    # Flag 31: the codes of sign_codes_all.
.L_12F08:
    btst    r18, 31
    beq     .L_12F34
    rlwinm  r18, r18, 0, 0x7FFFFFFF
    addr    r4, sign_codes_all
.L_12F1C:
    lbz     r21, 0(r4)
    cmplwi  r21, 255
    beq     .L_12F34
    addi    r4, r4, 1
    bl      sign_queue_add
    b       .L_12F1C
    # Flag 29: the codes of sign_codes_fight.
.L_12F34:
    btst    r18, 29
    beq     .L_12F60
    rlwinm  r18, r18, 0, ~0x20000000
    addr    r4, sign_codes_fight
.L_12F48:
    lbz     r21, 0(r4)
    cmplwi  r21, 255
    beq     .L_12F60
    addi    r4, r4, 1
    bl      sign_queue_add
    b       .L_12F48
    # Flag 28: the codes of sign_codes_end.
.L_12F60:
    btst    r18, 28
    beq     .L_12F8C
    rlwinm  r18, r18, 0, ~0x10000000
    addr    r4, sign_codes_end
.L_12F74:
    lbz     r21, 0(r4)
    cmplwi  r21, 255
    beq     .L_12F8C
    addi    r4, r4, 1
    bl      sign_queue_add
    b       .L_12F74
    # Flag 22: the codes 160 and 168.
.L_12F8C:
    btst    r18, 22
    beq     .L_12FA8
    rlwinm  r18, r18, 0, ~0x400000
    li      r21, 160
    bl      sign_queue_add
    li      r21, 168
    bl      sign_queue_add
    # Flag 21: two random digits for player 1 in every fourth frame; once sign_queue_never_written_1
    # is set, the digits of sign_queue_never_written_2, and the flag goes.
.L_12FA8:
    btst    r18, 21
    beq     .L_13030
    bl      rand_next
    andi.   r6, r3, 0xFF
    getb    r26, sign_queue_never_written_1
    cmpwi   r26, 255
    bne     .L_12FDC
    getw    r3, frame_count
    andi.   r3, r3, 0x3
    beq     .L_13010
    b       .L_13030
.L_12FDC:
    rlwinm  r18, r18, 0, ~0x200000
    getb    r6, sign_queue_never_written_2
    li      r5, 17
    divw    r7, r6, r5
    mullw   r0, r7, r5
    subf.   r7, r0, r6
    bne     .L_13010
    cmpwi   r26, 16
    blt     .L_13010
    li      r21, 146
    bl      sign_queue_add
    oris    r18, r18, 0x8
.L_13010:
    li      r3, 16
    divw    r7, r6, r3
    addi    r21, r7, 32
    bl      sign_queue_add
    divw    r7, r6, r3
    mullw   r0, r7, r3
    subf    r21, r0, r6
    bl      sign_queue_add
    # Flag 20: the same for player 2.
.L_13030:
    btst    r18, 20
    beq     .L_130BC
    bl      rand_next
    andi.   r6, r3, 0xFF
    getb    r26, sign_queue_never_written_1
    cmpwi   r26, 255
    bne     .L_13064
    getw    r3, frame_count
    andi.   r3, r3, 0x3
    beq     .L_13098
    b       .L_130BC
.L_13064:
    rlwinm  r18, r18, 0, ~0x100000
    getb    r6, sign_queue_never_written_2
    li      r5, 17
    divw    r7, r6, r5
    mullw   r0, r7, r5
    subf.   r7, r0, r6
    bne     .L_13098
    cmpwi   r26, 16
    blt     .L_13098
    li      r21, 154
    bl      sign_queue_add
    oris    r18, r18, 0x4
.L_13098:
    li      r3, 16
    divw    r7, r6, r3
    addi    r21, r7, 96
    bl      sign_queue_add
    divw    r7, r6, r3
    mullw   r0, r7, r3
    subf    r21, r0, r6
    addi    r21, r21, 64
    bl      sign_queue_add
    # Flag 17: sets flag 21 for player 1, flag 20 for player 2, if the entry object runs.
.L_130BC:
    btst    r18, 17
    beq     .L_13104
    getw    r23, entry1_ptr
    getw    r24, entry2_ptr
    lwz     r23, 0(r23)
    lwz     r24, 0(r24)
    or      r25, r23, r24
    btst    r25, 0
    beq     .L_13104
    rlwinm  r18, r18, 0, ~0x20000
    btst    r23, 0
    beq     .L_130F8
    oris    r18, r18, 0x20
.L_130F8:
    btst    r24, 0
    beq     .L_13104
    oris    r18, r18, 0x10
    # Flag 30: the code 166 for player 1, 174 for player 2; after a win (win_streak) another
    # one.
.L_13104:
    btst    r18, 30
    beq     .L_13184
    getw    r23, entry1_ptr
    getw    r24, entry2_ptr
    lwz     r23, 0(r23)
    lwz     r24, 0(r24)
    or      r25, r23, r24
    btst    r25, 0
    beq     .L_13184
    rlwinm  r18, r18, 0, ~0x40000000
    btst    r23, 0
    beq     .L_1315C
    li      r21, 166
    bl      sign_queue_add
    getw    r3, win_streak
    cmpwi   r3, 0
    beq     .L_1315C
    li      r21, 154
    bl      sign_queue_add
.L_1315C:
    btst    r24, 0
    beq     .L_13184
    li      r21, 174
    bl      sign_queue_add
    getw    r3, win_streak
    cmpwi   r3, 0
    beq     .L_13184
    li      r21, 146
    bl      sign_queue_add
    # Flag 26: the code 146 or 154, by round_winner and who plays.
.L_13184:
    btst    r18, 26
    beq     .L_131D4
    getb    r9, round_winner
    getb    r10, who_plays
    rlwinm  r18, r18, 0, ~0x4000000
    li      r21, 146
    cmplwi  r9, 0
    bne     .L_131B8
    cmplwi  r10, 2
    bne     .L_131D0
    b       .L_131D4
.L_131B8:
    cmplwi  r9, 1
    bne     .L_131D4
    li      r21, 154
    cmplwi  r10, 1
    bne     .L_131D0
    b       .L_131D4
.L_131D0:
    bl      sign_queue_add
    # Flag 27: the code 155 or 147, by a bit of player 1's entry object.
.L_131D4:
    btst    r18, 27
    beq     .L_13200
    getw    r23, entry1_ptr
    rlwinm  r18, r18, 0, ~0x8000000
    lwz     r23, 0(r23)
    li      r21, 147
    btst    r23, 1
    beq     .L_131FC
    li      r21, 155
.L_131FC:
    bl      sign_queue_add
    # Flag 25: empties both numbers, then the wins in a row (win_streak) for the one who plays.
.L_13200:
    btst    r18, 25
    beq     .L_132DC
    getw    r8, win_streak
    getb    r9, who_plays
    getb    r10, champion
    li      r21, 31
    bl      sign_queue_add
    li      r21, 63
    bl      sign_queue_add
    li      r21, 95
    bl      sign_queue_add
    li      r21, 127
    bl      sign_queue_add
    cmplwi  r9, 2
    beq     .L_13288
    cmplwi  r8, 0
    beq     .L_13288
    cmplwi  r9, 1
    beq     .L_13260
    cmplwi  r10, 1
    bne     .L_13288
.L_13260:
    li      r3, 10
    divw.   r25, r8, r3
    beq     .L_13278
    li      r21, 32
    add     r21, r21, r25
    bl      sign_queue_add
.L_13278:
    divw    r5, r8, r3
    mullw   r0, r5, r3
    subf    r21, r0, r8
    bl      sign_queue_add
.L_13288:
    cmplwi  r9, 1
    beq     .L_132D8
    cmplwi  r8, 0
    beq     .L_132D8
    cmplwi  r9, 2
    beq     .L_132A8
    cmplwi  r10, 2
    bne     .L_132D8
.L_132A8:
    li      r3, 10
    divw.   r25, r8, r3
    beq     .L_132C0
    li      r21, 96
    add     r21, r21, r25
    bl      sign_queue_add
.L_132C0:
    divw    r5, r8, r3
    mullw   r0, r5, r3
    subf    r21, r0, r8
    li      r3, 64
    add     r21, r21, r3
    bl      sign_queue_add
.L_132D8:
    rlwinm  r18, r18, 0, ~0x2000000
    # Only in a fight that isn't in ADV: player 1's number at 0x6046, for 36 frames, or 18.
.L_132DC:
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x3000                  # ADV_INT, ADV_DSP
    bne     .L_13584
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x18                    # FIGHT_INT, FIGHT_DSP
    beq     .L_13584
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    lhz     r23, 0x6046(r14)
    li      r3, 0
    getb    r8, who_plays
    sth     r3, 0x6046(r14)
    cmplwi  r23, 0
    beq     .L_133BC
    cmplwi  r8, 2
    beq     .L_133BC
    li      r21, 151
    bl      sign_queue_add
    li      r21, 144
    bl      sign_queue_add
    oris    r18, r18, 0x100
    li      r21, 31
    bl      sign_queue_add
    li      r21, 63
    bl      sign_queue_add
    li      r3, 10
    li      r21, 32
    divw    r7, r23, r3
    add     r21, r21, r7
    cmplwi  r7, 0
    beq     .L_13370
    bl      sign_queue_add
.L_13370:
    divw    r5, r23, r3
    mullw   r0, r5, r3
    subf    r21, r0, r23
    bl      sign_queue_add
    rlwinm  r18, r18, 0, ~0x2000000
    li      r28, 36
    cmplwi  r23, 30
    bge     .L_133B8
    lwz     r26, 0x6C(r14)
    lwz     r27, 0x6C(r15)
    lwz     r25, 0x19E8(r14)
    btst    r26, 13                         # nage
    bne     .L_133B8
    btst    r27, 17                         # down
    bne     .L_133B8
    btst    r25, 17
    bne     .L_133B8
    srwi    r28, r28, 1
.L_133B8:
    stb     r28, 0x7C(r12)
    # The same for player 2.
.L_133BC:
    lhz     r23, 0x6046(r15)
    li      r3, 0
    getb    r8, who_plays
    sth     r3, 0x6046(r15)
    cmplwi  r23, 0
    beq     .L_13474
    cmplwi  r8, 1
    beq     .L_13474
    li      r21, 159
    bl      sign_queue_add
    li      r21, 152
    bl      sign_queue_add
    oris    r18, r18, 0x80
    li      r21, 95
    bl      sign_queue_add
    li      r21, 127
    bl      sign_queue_add
    li      r3, 10
    li      r21, 96
    divw    r7, r23, r3
    add     r21, r21, r7
    cmplwi  r7, 0
    beq     .L_13420
    bl      sign_queue_add
.L_13420:
    divw    r5, r23, r3
    mullw   r0, r5, r3
    subf    r21, r0, r23
    li      r3, 64
    add     r21, r21, r3
    bl      sign_queue_add
    rlwinm  r18, r18, 0, ~0x2000000
    li      r29, 36
    cmplwi  r23, 30
    bge     .L_13470
    lwz     r26, 0x6C(r15)
    lwz     r27, 0x6C(r14)
    lwz     r25, 0x19E8(r15)
    btst    r26, 13                         # nage
    bne     .L_13470
    btst    r27, 17                         # down
    bne     .L_13470
    btst    r25, 17
    bne     .L_13470
    srwi    r29, r29, 1
.L_13470:
    stb     r29, 0x7D(r12)
    # Player 1's timer has run out, flag 24: empties the number, then the wins in a row.
.L_13474:
    getw    r7, win_streak
    getb    r8, who_plays
    getb    r9, champion
    cmplwi  r28, 0
    bgt     .L_13504
    btst    r18, 24
    beq     .L_13504
    rlwinm  r18, r18, 0, ~0x1000000
    li      r21, 151
    bl      sign_queue_add
    li      r21, 31
    bl      sign_queue_add
    li      r21, 63
    bl      sign_queue_add
    cmplwi  r8, 2
    beq     .L_13504
    cmplwi  r7, 0
    beq     .L_13504
    cmplwi  r8, 1
    beq     .L_134D8
    cmplwi  r9, 1
    bne     .L_13504
.L_134D8:
    li      r3, 10
    divw    r5, r7, r3
    cmplwi  r5, 0
    beq     .L_134F4
    li      r21, 32
    add     r21, r21, r5
    bl      sign_queue_add
.L_134F4:
    divw    r6, r7, r3
    mullw   r0, r6, r3
    subf    r21, r0, r7
    bl      sign_queue_add
    # The same for player 2, flag 23.
.L_13504:
    cmplwi  r29, 0
    bgt     .L_13584
    btst    r18, 23
    beq     .L_13584
    rlwinm  r18, r18, 0, ~0x800000
    li      r21, 159
    bl      sign_queue_add
    li      r21, 95
    bl      sign_queue_add
    li      r21, 127
    bl      sign_queue_add
    cmplwi  r8, 1
    beq     .L_13584
    cmplwi  r7, 0
    beq     .L_13584
    cmplwi  r8, 2
    beq     .L_13550
    cmplwi  r9, 2
    bne     .L_13584
.L_13550:
    li      r3, 10
    divw    r5, r7, r3
    cmplwi  r5, 0
    beq     .L_1356C
    li      r21, 96
    add     r21, r21, r5
    bl      sign_queue_add
.L_1356C:
    divw    r6, r7, r3
    mullw   r0, r6, r3
    subf    r21, r0, r7
    li      r3, 64
    add     r21, r21, r3
    bl      sign_queue_add
    # Sends the next code of the queue to the sign.
.L_13584:
    cmpw    r16, r17
    li      r21, 0
    beq     .L_135A4
    lbzx    r21, r22, r17
    addi    r17, r17, 1
    andi.   r17, r17, 0xF
    putb    r21, IO_SIGN
    # Stores the places in the queue and the flags.
.L_135A4:
    stb     r16, 0x7A(r12)
    stb     r17, 0x7B(r12)
    stw     r18, 0x50(r12)
    return

# Puts the codes 240 and 147 into the sign's queue. Nothing calls it.
func    sign_queue_240_147
    enter
    stw     r12, 4(r1)
    getw    r12, game_disp_ptr
    lbz     r16, 0x7A(r12)
    li      r21, 240
    bl      sign_queue_add
    li      r21, 147
    bl      sign_queue_add
    stb     r16, 0x7A(r12)
    lwz     r12, 4(r1)
    return

# Puts the codes 249 and 155 into the sign's queue. Nothing calls it.
func    sign_queue_249_155
    enter
    stw     r12, 4(r1)
    getw    r12, game_disp_ptr
    lbz     r16, 0x7A(r12)
    li      r21, 249
    bl      sign_queue_add
    li      r21, 155
    bl      sign_queue_add
    stb     r16, 0x7A(r12)
    lwz     r12, 4(r1)
    return

# Puts the codes of the list sign_codes_all into the sign's queue, up to its end mark 255. Nothing
# calls it.
func    sign_queue_list
    enter
    stw     r12, 4(r1)
    getw    r12, game_disp_ptr
    lbz     r16, 0x7A(r12)
    addr    r3, sign_codes_all
.L_1366C:
    lbz     r21, 0(r3)
    cmplwi  r21, 255
    beq     .L_13684
    addi    r3, r3, 1
    bl      sign_queue_add
    b       .L_1366C
.L_13684:
    stb     r16, 0x7A(r12)
    lwz     r12, 4(r1)
    return

# Puts the code r21 into the sign's queue, 16 bytes at 0x6A of the record r12, at the place r16,
# which moves on and goes round.
func    sign_queue_add
    addi    r22, r12, 106
    stbx    r21, r22, r16
    addi    r16, r16, 1
    andi.   r16, r16, 0xF
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by sign_build_message_queue, sign_queue_list.
entry   sign_codes_all
    .byte   31, 63, 95, 127, 151, 159, 143, 255

entry   sign_codes_end
    .byte   151, 159, 143, 255

# Used by sign_build_message_queue.
entry   sign_codes_fight
    .byte   31, 63, 95, 127, 255, 0, 0, 0
