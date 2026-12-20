/* FUNC 0x3120 0xA24 */
/* DATA 0x110860 */
# Coins and credits
#
# In the interrupt of each frame coin_insert and coin_service count the coins and the service
# button and turn them into credits, by the settings of the test mode: how many coins make a
# credit, what a coin in each chute is worth, and after how many there is one more. The two chutes
# count together, or each for its own player. The game takes the credits with credit_take. All
# counts are in the book-keeping record D_11F024.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sets the coins, credits and service credits to 0 and saves the book-keeping record. Nothing
# calls it.
func    clear_coins
    enter
    li      r16, 0
    addr    r17, D_11F024
    stw     r16, 0x170(r17)
    stw     r16, 0x174(r17)
    stw     r16, 0x178(r17)
    stw     r16, 0x17C(r17)
    bl      bookkeep_save_record
    return

# Sets the credits (0x180 and 0x181 of the book-keeping record) and the rests of coins to 0 and
# saves the record. Nothing calls it.
func    clear_credits
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    li      r16, 0
    addr    r17, D_11F024
    stb     r16, 0x180(r17)
    stb     r16, 0x181(r17)
    bl      clear_coin_rests
    bl      bookkeep_save_record
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Sets the coins left over of both chutes to 0.
func    clear_coin_rests
    push    r16
    li      r16, 0
    putb    r16, D_580F06
    putb    r16, D_580F07
    pop     r16
    blr

# Sets both counts of coins towards a bonus coin to 0.
func    clear_coin_bonus
    push    r16
    li      r16, 0
    putb    r16, D_580F08
    putb    r16, D_580F09
    pop     r16
    blr

# Sets the pulses owed to the coin counters to 0.
func    clear_coin_pulses
    push    r16
    li      r16, 0
    putb    r16, D_580F12
    putb    r16, D_580F13
    putb    r16, D_580F14
    putb    r16, D_580F15
    pop     r16
    blr

# Makes the coins ready: takes over the settings (coin_settings_load) and works out what a coin is
# worth, by coin_set_rates or, with the setting 0, from the four numbers of the page for the
# manual setting: coins for a credit, the value of a coin in each chute, coins for a bonus coin
# (1: none). With chutes that count apart (D_580D7C is 1) both take the value of the first. Clears
# what was left of coins, bonus and pulses. D_580F0F, how many credits there can be, becomes 24 in
# region 1, else 9.
func    coin_init
    enter
    bl      coin_settings_load
    li      r3, 0
    putb    r3, D_580F11
    putb    r3, D_580F05
    getb    r4, D_580D7C
    getb    r3, D_580D75
    cmpwi   r3, 0
    beq     .L_3290
    bl      coin_set_rates
    cmpwi   r4, 0
    beq     .L_328C
    getb    r3, D_580F0C
    putb    r3, D_580F0D
.L_328C:
    b       .L_32E4
.L_3290:
    getb    r3, D_580D83
    putb    r3, D_580F0B
    getb    r3, D_580D80
    putb    r3, D_580F0C
    cmpwi   r4, 1
    beq     .L_32C0
    getb    r3, D_580D7D
.L_32C0:
    putb    r3, D_580F0D
    getb    r3, D_580D76
    cmpwi   r3, 1
    bne     .L_32DC
    li      r3, 0
.L_32DC:
    putb    r3, D_580F0E
.L_32E4:
    bl      clear_coin_rests
    bl      clear_coin_bonus
    bl      clear_coin_pulses
    bl      coin_sound_off
    addr    r3, D_120520
    lbz     r3, 0x37(r3)
    cmpwi   r3, 1
    beq     .L_3318
    li      r3, 9
    putb    r3, D_580F0F
    b       .L_3324
.L_3318:
    li      r3, 24
    putb    r3, D_580F0F
.L_3324:
    return

# Sets what a coin is worth from table D_110870 and the coin setting: coins for a credit, the
# value of a coin in each chute, coins for a bonus coin. r4 = 1: chutes that count apart, the
# setting goes through D_110860 first.
func    coin_set_rates
    push    r16, r17, r18
    addr    r16, D_110870
    getb    r17, D_580D75
    cmpwi   r4, 0
    beq     .L_3368
    addr    r18, D_110860
    lbzx    r17, r17, r18
.L_3368:
    slwi    r17, r17, 2
    add     r16, r16, r17
    addi    r16, r16, -1
    lbzu    r17, 1(r16)
    putb    r17, D_580F0B
    lbzu    r17, 1(r16)
    putb    r17, D_580F0C
    lbzu    r17, 1(r16)
    putb    r17, D_580F0D
    lbzu    r17, 1(r16)
    putb    r17, D_580F0E
    pop     r16, r17, r18
    blr

# Coins and credits of one frame. Outside the test mode: when a coin switch is let go, counts the
# coins; when the service button, or switch 30 with it, has been held for seven frames, gives one
# credit. Then plays the sound of a coin if one is due.
func    coin_frame
    enter
    getb    r3, D_58FD98
    cmpwi   r3, 20                          # TEST_INT
    beq     .L_344C
    cmpwi   r3, 21                          # TEST_DSP
    beq     .L_344C
    getw    r3, D_580EB8
    btst    r3, 0
    bne     .L_3448
    btst    r3, 1
    bne     .L_3448
    getb    r4, D_580F10
    getw    r3, D_580EB0
    btst    r3, 3
    bne     .L_3414
    btst    r3, 30
    beq     .L_3438
.L_3414:
    cmpwi   r4, 7
    bge     .L_344C
    addi    r4, r4, 1
    putb    r4, D_580F10
    cmpwi   r4, 7
    bne     .L_344C
    bl      coin_service
    b       .L_344C
.L_3438:
    li      r4, 0
    putb    r4, D_580F10
    b       .L_344C
.L_3448:
    bl      coin_insert
.L_344C:
    getb    r3, D_580E33
    cmpwi   r3, 0
    beq     .L_346C
    li      r3, 0
    putb    r3, D_580E33
    bl      play_coin_sound
.L_346C:
    return

# Gives a credit for the service button.
func    coin_service
    enter
    getb    r3, D_580D75
    geth    r0, D_580D7C, r2
    cmpwi   r0, 1
    bne     .L_34AC
    addis   r3, r3, D_110860@ha
    addi    r3, r3, D_110860@l
    lbz     r3, 0(r3)
.L_34AC:
    cmpwi   r3, 27
    beq     .L_3588
    getb    r3, D_580F11
    cmpwi   r3, 9
    bge     .L_3588
    getb    r3, D_580F11
    addi    r3, r3, 1
    putb    r3, D_580F11
    li      r3, 1
    putb    r3, D_580F05
    li      r4, 0
    addr    r7, D_11F024
    lbz     r5, 0x180(r7)
    getb    r6, D_580F0F
    cmpw    r5, r6
    bge     .L_3530
    lwz     r3, 0x17C(r7)
    addi    r3, r3, 1
    stw     r3, 0x17C(r7)
    addi    r5, r5, 1
    cmpw    r5, r6
    blt     .L_3528
    li      r3, 0
    putb    r3, D_580F06
.L_3528:
    stb     r5, 0x180(r7)
    li      r4, 1
.L_3530:
    getb    r3, D_580D7C
    cmpwi   r3, 1
    bne     .L_3578
    lbz     r5, 0x181(r7)
    cmpw    r5, r6
    bge     .L_3578
    lwz     r3, 0x17C(r7)
    addi    r3, r3, 1
    stw     r3, 0x17C(r7)
    addi    r5, r5, 1
    cmpw    r5, r6
    blt     .L_3570
    li      r3, 0
    putb    r3, D_580F07
.L_3570:
    stb     r5, 0x181(r7)
    li      r4, 1
.L_3578:
    bl      bookkeep_save_record
    cmpwi   r4, 1
    bne     .L_3588
    bl      coin_sound_on
.L_3588:
    return

# Counts the coins that fell into the two chutes and turns them into credits.
func    coin_insert
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    push    r19, r20, r21, r22
    push    r23, r24
    li      r9, 0
    putb    r9, D_580F11
    li      r9, 1
    putb    r9, D_580F05
    li      r24, 0
    getb    r17, D_580F0F
    getb    r18, D_580F0B
    getb    r19, D_580D7C
    getb    r20, D_580F0E
    getb    r23, D_580D75
    cmpwi   r19, 1
    bne     .L_3628
    addis   r23, r23, D_110860@ha
    addi    r23, r23, D_110860@l
    lbz     r23, 0(r23)
.L_3628:
    getw    r16, D_580EB8
    btst    r16, 0
    beq     .L_3714
    li      r24, 1
    getb    r9, D_580F12
    addi    r9, r9, 1
    putb    r9, D_580F12
    addr    r10, D_11F024
    lwz     r9, 0x170(r10)
    addi    r9, r9, 1
    stw     r9, 0x170(r10)
    cmpwi   r23, 27
    beq     .L_3714
    lbz     r9, 0x180(r10)
    mr      r21, r9
    cmpw    r9, r17
    bge     .L_3714
    getb    r3, D_580F0C
    getb    r4, D_580F08
    getb    r5, D_580F06
    mr      r6, r21
    mr      r7, r18
    mr      r8, r20
    bl      coin_to_credit
    cmpw    r6, r17
    blt     .L_36E4
    mr      r6, r17
    li      r9, 0
    putb    r9, D_580F08
    putb    r9, D_580F06
    mr      r4, r9
    mr      r5, r9
    cmpwi   r19, 1
    beq     .L_36E4
    putb    r9, D_580F09
    putb    r9, D_580F07
.L_36E4:
    addr    r10, D_11F024
    putb    r4, D_580F08
    putb    r5, D_580F06
    stb     r6, 0x180(r10)
    lwz     r9, 0x178(r10)
    subf    r22, r21, r6
    add     r9, r9, r22
    stw     r9, 0x178(r10)
    bl      coin_sound_on
.L_3714:
    btst    r16, 1
    beq     .L_3860
    li      r24, 1
    addr    r10, D_11F024
    lwz     r9, 0x174(r10)
    addi    r9, r9, 1
    stw     r9, 0x174(r10)
    getb    r3, D_580F0D
    getb    r22, D_580F0C
    cmpw    r3, r22
    bne     .L_3764
    getb    r9, D_580F12
    addi    r9, r9, 1
    putb    r9, D_580F12
    b       .L_3778
.L_3764:
    getb    r9, D_580F13
    addi    r9, r9, 1
    putb    r9, D_580F13
.L_3778:
    cmpwi   r23, 27
    beq     .L_3860
    cmpwi   r19, 1
    beq     .L_37A0
    getb    r4, D_580F08
    getb    r5, D_580F06
    lbz     r9, 0x180(r10)
    b       .L_37B4
.L_37A0:
    getb    r4, D_580F09
    getb    r5, D_580F07
    lbz     r9, 0x181(r10)
.L_37B4:
    mr      r21, r9
    cmpw    r9, r17
    bge     .L_3860
    mr      r6, r21
    mr      r7, r18
    mr      r8, r20
    bl      coin_to_credit
    cmpw    r6, r17
    blt     .L_3810
    mr      r6, r17
    li      r9, 0
    mr      r4, r9
    mr      r5, r9
    cmpwi   r19, 1
    beq     .L_3800
    putb    r9, D_580F08
    putb    r9, D_580F06
.L_3800:
    putb    r9, D_580F09
    putb    r9, D_580F07
.L_3810:
    addr    r10, D_11F024
    cmpwi   r19, 1
    beq     .L_3838
    putb    r4, D_580F08
    putb    r5, D_580F06
    stb     r6, 0x180(r10)
    b       .L_384C
.L_3838:
    putb    r4, D_580F09
    putb    r5, D_580F07
    stb     r6, 0x181(r10)
.L_384C:
    lwz     r9, 0x178(r10)
    subf    r22, r21, r6
    add     r9, r9, r22
    stw     r9, 0x178(r10)
    bl      coin_sound_on
.L_3860:
    cmpwi   r24, 0
    beq     .L_386C
    bl      bookkeep_save_record
.L_386C:
    pop     r23, r24
    pop     r19, r20, r21, r22
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Turns a coin into credits. r3: its value; r4: the count towards a bonus coin; r5: coins left
# over; r6: credits; r7: coins for a credit; r8: coins for a bonus coin (0: none). Returns r4, r5
# and r6 brought up to date.
func    coin_to_credit
    push    r16, r17
    cmpwi   r8, 0
    beq     .L_38D0
    add     r16, r3, r4
    divw    r17, r16, r8
    mullw   r0, r17, r8
    subf    r4, r0, r16
    add     r3, r3, r17
.L_38D0:
    add     r3, r3, r5
    divw    r17, r3, r7
    mullw   r0, r17, r7
    subf    r5, r0, r3
    add     r6, r6, r17
    pop     r16, r17
    blr

# Makes the pulses for the two mechanical coin counters, 7 frames on and 8 off.
func    coin_counter_pulse
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    getb    r16, D_580F04
    li      r17, 0
    getb    r3, D_580F14
    cmpwi   r3, 0
    bne     .L_3948
    getb    r4, D_580F12
    cmpwi   r4, 0
    beq     .L_3970
    ori     r16, r16, 0x1
    li      r17, 1
    addi    r4, r4, -1
    putb    r4, D_580F12
.L_3948:
    addi    r3, r3, 1
    cmpwi   r3, 14
    ble     .L_3958
    li      r3, 0
.L_3958:
    putb    r3, D_580F14
    cmpwi   r3, 7
    bne     .L_3970
    rlwinm  r16, r16, 0, 0xFFFFFFFE
    li      r17, 1
.L_3970:
    getb    r3, D_580F15
    cmpwi   r3, 0
    bne     .L_39A4
    getb    r4, D_580F13
    cmpwi   r4, 0
    beq     .L_39CC
    ori     r16, r16, 0x2
    li      r17, 1
    addi    r4, r4, -1
    putb    r4, D_580F13
.L_39A4:
    addi    r3, r3, 1
    cmpwi   r3, 14
    ble     .L_39B4
    li      r3, 0
.L_39B4:
    putb    r3, D_580F15
    cmpwi   r3, 7
    bne     .L_39CC
    rlwinm  r16, r16, 0, ~0x2
    li      r17, 1
.L_39CC:
    putb    r16, D_580F04
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Takes the credits for a start (r5 is 0) or for going on from the player r3, 1 or 2, if there are
# enough: then it returns 1, else 0. Always 1 with free play (coin setting 27).
func    credit_take
    enter
    addr    r9, D_11F024
    getb    r6, D_580D75
    getb    r7, D_580D7C
    cmpwi   r7, 1
    bne     .L_3A24
    addis   r6, r6, D_110860@ha
    addi    r6, r6, D_110860@l
    lbz     r6, 0(r6)
.L_3A24:
    cmpwi   r6, 27
    bne     .L_3A34
    li      r3, 1
    b       .L_3A84
.L_3A34:
    cmpwi   r7, 1
    bne     .L_3A4C
    cmpwi   r3, 1
    beq     .L_3A4C
    lbz     r7, 0x181(r9)
    b       .L_3A50
.L_3A4C:
    lbz     r7, 0x180(r9)
.L_3A50:
    getb    r8, D_580D7A
    cmpwi   r5, 0
    beq     .L_3A68
    getb    r8, D_580D78
.L_3A68:
    cmpw    r7, r8
    blt     .L_3A80
    bl      credit_sub
    bl      bookkeep_save_record
    li      r3, 1
    b       .L_3A84
.L_3A80:
    li      r3, 0
.L_3A84:
    return

# Takes away the credits for a start (r5 is 0) or for going on: with chutes that count apart from
# those of the player r3, else from the common ones.
func    credit_sub
    enter
    addr    r9, D_11F024
    getb    r8, D_580D7A
    cmpwi   r5, 0
    beq     .L_3AC0
    getb    r8, D_580D78
.L_3AC0:
    getb    r6, D_580D7C
    cmpwi   r6, 1
    bne     .L_3AE8
    cmpwi   r3, 1
    beq     .L_3AE8
    lbz     r7, 0x181(r9)
    subf    r7, r8, r7
    stb     r7, 0x181(r9)
    b       .L_3AF4
.L_3AE8:
    lbz     r7, 0x180(r9)
    subf    r7, r8, r7
    stb     r7, 0x180(r9)
.L_3AF4:
    return

# Asks for the sound of a coin.
func    coin_sound_on
    push    r16
    li      r16, 1
    putb    r16, D_580E33
    pop     r16
    blr

# Takes that back.
func    coin_sound_off
    push    r16
    li      r16, 0
    putb    r16, D_580E33
    pop     r16
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by coin_set_rates, coin_service, coin_insert, credit_take.
entry   D_110860
    .byte   1, 1, 2, 3, 4, 5, 11, 12, 15, 17, 18, 19, 21, 23, 25, 27

# Used by coin_set_rates.
entry   D_110870
    .byte   0, 0, 0, 0, 1, 1, 1, 0, 1, 2, 1, 0, 1, 3, 1, 0
    .byte   1, 4, 1, 0, 1, 5, 1, 0, 1, 2, 2, 0, 1, 5, 2, 0
    .byte   1, 3, 3, 0, 1, 4, 4, 0, 1, 5, 5, 0, 1, 6, 6, 0
    .byte   2, 1, 1, 0, 2, 2, 1, 0, 2, 4, 1, 0, 1, 1, 1, 2
    .byte   1, 2, 1, 2, 3, 1, 1, 0, 4, 1, 1, 0, 1, 1, 1, 4
    .byte   1, 4, 1, 4, 5, 1, 1, 0, 3, 5, 1, 5, 2, 1, 1, 5
    .byte   2, 5, 1, 5, 1, 1, 1, 5, 1, 5, 1, 5, 1, 1, 1, 1
