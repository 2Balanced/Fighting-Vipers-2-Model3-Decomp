/* FUNC 0x3120 0xA24 */
/* DATA 0x110860 */
# Coins and credits
#
# In the interrupt of each frame coin_insert and coin_service count the coins and the service
# button and turn them into credits, by the settings of the test mode: how many coins make a
# credit, what a coin in each chute is worth, and after how many there is one more. The two chutes
# count together, or each for its own player. The game takes the credits with credit_take. All
# counts are in the book-keeping record bookkeep.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Sets the coins, credits and service credits to 0 and saves the book-keeping record. Nothing
# calls it.
func    clear_coins
    enter
    li      r16, 0
    addr    r17, bookkeep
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
    addr    r17, bookkeep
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
    putb    r16, credit_remain1
    putb    r16, credit_remain2
    pop     r16
    blr

# Sets both counts of coins towards a bonus coin to 0.
func    clear_coin_bonus
    push    r16
    li      r16, 0
    putb    r16, bonus_remain1
    putb    r16, bonus_remain2
    pop     r16
    blr

# Sets the pulses owed to the coin counters to 0.
func    clear_coin_pulses
    push    r16
    li      r16, 0
    putb    r16, meter1_pool
    putb    r16, meter2_pool
    putb    r16, meter1_wcnt
    putb    r16, meter2_wcnt
    pop     r16
    blr

# Makes the coins ready: takes over the settings (coin_settings_load) and works out what a coin is
# worth, by coin_set_rates or, with the setting 0, from the four numbers of the page for the
# manual setting: coins for a credit, the value of a coin in each chute, coins for a bonus coin
# (1: none). With chutes that count apart (chute_type is 1) both take the value of the first.
# Clears what was left of coins, bonus and pulses. max_credit, how many credits there can be,
# becomes 24 in region 1, else 9.
func    coin_init
    enter
    bl      coin_settings_load
    li      r3, 0
    putb    r3, service_count
    putb    r3, coin_came
    getb    r4, chute_type
    getb    r3, coin_setting_no
    cmpwi   r3, 0
    beq     .L_3290
    bl      coin_set_rates
    cmpwi   r4, 0
    beq     .L_328C
    getb    r3, co_rate1
    putb    r3, co_rate2
.L_328C:
    b       .L_32E4
.L_3290:
    getb    r3, coin_to_credit_man
    putb    r3, cr_rate
    getb    r3, chute1_coin_rate_man
    putb    r3, co_rate1
    cmpwi   r4, 1
    beq     .L_32C0
    getb    r3, chute2_coin_rate_man
.L_32C0:
    putb    r3, co_rate2
    getb    r3, bonus_adder_man
    cmpwi   r3, 1
    bne     .L_32DC
    li      r3, 0
.L_32DC:
    putb    r3, coin_bonus
.L_32E4:
    bl      clear_coin_rests
    bl      clear_coin_bonus
    bl      clear_coin_pulses
    bl      coin_sound_off
    addr    r3, bookkeep_assignment
    lbz     r3, 0x37(r3)
    cmpwi   r3, 1
    beq     .L_3318
    li      r3, 9
    putb    r3, max_credit
    b       .L_3324
.L_3318:
    li      r3, 24
    putb    r3, max_credit
.L_3324:
    return

# Sets what a coin is worth from table coin_rates and the coin setting: coins for a credit, the
# value of a coin in each chute, coins for a bonus coin. r4 = 1: chutes that count apart, the
# setting goes through individual_coin_settings first.
func    coin_set_rates
    push    r16, r17, r18
    addr    r16, coin_rates
    getb    r17, coin_setting_no
    cmpwi   r4, 0
    beq     .L_3368
    addr    r18, individual_coin_settings
    lbzx    r17, r17, r18
.L_3368:
    slwi    r17, r17, 2
    add     r16, r16, r17
    addi    r16, r16, -1
    lbzu    r17, 1(r16)
    putb    r17, cr_rate
    lbzu    r17, 1(r16)
    putb    r17, co_rate1
    lbzu    r17, 1(r16)
    putb    r17, co_rate2
    lbzu    r17, 1(r16)
    putb    r17, coin_bonus
    pop     r16, r17, r18
    blr

# Coins and credits of one frame. Outside the test mode: when a coin switch is let go, counts the
# coins; when the service button, or switch 30 with it, has been held for seven frames, gives one
# credit. Then plays the sound of a coin if one is due.
func    coin_frame
    enter
    getb    r3, main_mode
    cmpwi   r3, 20                          # TEST_INT
    beq     .L_344C
    cmpwi   r3, 21                          # TEST_DSP
    beq     .L_344C
    getw    r3, irq_buttons_released
    btst    r3, 0
    bne     .L_3448
    btst    r3, 1
    bne     .L_3448
    getb    r4, service_sw_time
    getw    r3, irq_buttons
    btst    r3, 3
    bne     .L_3414
    btst    r3, 30
    beq     .L_3438
.L_3414:
    cmpwi   r4, 7
    bge     .L_344C
    addi    r4, r4, 1
    putb    r4, service_sw_time
    cmpwi   r4, 7
    bne     .L_344C
    bl      coin_service
    b       .L_344C
.L_3438:
    li      r4, 0
    putb    r4, service_sw_time
    b       .L_344C
.L_3448:
    bl      coin_insert
.L_344C:
    getb    r3, coin_sound_wanted
    cmpwi   r3, 0
    beq     .L_346C
    li      r3, 0
    putb    r3, coin_sound_wanted
    bl      play_coin_sound
.L_346C:
    return

# Gives a credit for the service button.
func    coin_service
    enter
    getb    r3, coin_setting_no
    geth    r0, chute_type, r2
    cmpwi   r0, 1
    bne     .L_34AC
    addis   r3, r3, individual_coin_settings@ha
    addi    r3, r3, individual_coin_settings@l
    lbz     r3, 0(r3)
.L_34AC:
    cmpwi   r3, 27
    beq     .L_3588
    getb    r3, service_count
    cmpwi   r3, 9
    bge     .L_3588
    getb    r3, service_count
    addi    r3, r3, 1
    putb    r3, service_count
    li      r3, 1
    putb    r3, coin_came
    li      r4, 0
    addr    r7, bookkeep
    lbz     r5, 0x180(r7)
    getb    r6, max_credit
    cmpw    r5, r6
    bge     .L_3530
    lwz     r3, 0x17C(r7)
    addi    r3, r3, 1
    stw     r3, 0x17C(r7)
    addi    r5, r5, 1
    cmpw    r5, r6
    blt     .L_3528
    li      r3, 0
    putb    r3, credit_remain1
.L_3528:
    stb     r5, 0x180(r7)
    li      r4, 1
.L_3530:
    getb    r3, chute_type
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
    putb    r3, credit_remain2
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
    putb    r9, service_count
    li      r9, 1
    putb    r9, coin_came
    li      r24, 0
    getb    r17, max_credit
    getb    r18, cr_rate
    getb    r19, chute_type
    getb    r20, coin_bonus
    getb    r23, coin_setting_no
    cmpwi   r19, 1
    bne     .L_3628
    addis   r23, r23, individual_coin_settings@ha
    addi    r23, r23, individual_coin_settings@l
    lbz     r23, 0(r23)
.L_3628:
    getw    r16, irq_buttons_released
    btst    r16, 0
    beq     .L_3714
    li      r24, 1
    getb    r9, meter1_pool
    addi    r9, r9, 1
    putb    r9, meter1_pool
    addr    r10, bookkeep
    lwz     r9, 0x170(r10)
    addi    r9, r9, 1
    stw     r9, 0x170(r10)
    cmpwi   r23, 27
    beq     .L_3714
    lbz     r9, 0x180(r10)
    mr      r21, r9
    cmpw    r9, r17
    bge     .L_3714
    getb    r3, co_rate1
    getb    r4, bonus_remain1
    getb    r5, credit_remain1
    mr      r6, r21
    mr      r7, r18
    mr      r8, r20
    bl      coin_to_credit
    cmpw    r6, r17
    blt     .L_36E4
    mr      r6, r17
    li      r9, 0
    putb    r9, bonus_remain1
    putb    r9, credit_remain1
    mr      r4, r9
    mr      r5, r9
    cmpwi   r19, 1
    beq     .L_36E4
    putb    r9, bonus_remain2
    putb    r9, credit_remain2
.L_36E4:
    addr    r10, bookkeep
    putb    r4, bonus_remain1
    putb    r5, credit_remain1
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
    addr    r10, bookkeep
    lwz     r9, 0x174(r10)
    addi    r9, r9, 1
    stw     r9, 0x174(r10)
    getb    r3, co_rate2
    getb    r22, co_rate1
    cmpw    r3, r22
    bne     .L_3764
    getb    r9, meter1_pool
    addi    r9, r9, 1
    putb    r9, meter1_pool
    b       .L_3778
.L_3764:
    getb    r9, meter2_pool
    addi    r9, r9, 1
    putb    r9, meter2_pool
.L_3778:
    cmpwi   r23, 27
    beq     .L_3860
    cmpwi   r19, 1
    beq     .L_37A0
    getb    r4, bonus_remain1
    getb    r5, credit_remain1
    lbz     r9, 0x180(r10)
    b       .L_37B4
.L_37A0:
    getb    r4, bonus_remain2
    getb    r5, credit_remain2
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
    putb    r9, bonus_remain1
    putb    r9, credit_remain1
.L_3800:
    putb    r9, bonus_remain2
    putb    r9, credit_remain2
.L_3810:
    addr    r10, bookkeep
    cmpwi   r19, 1
    beq     .L_3838
    putb    r4, bonus_remain1
    putb    r5, credit_remain1
    stb     r6, 0x180(r10)
    b       .L_384C
.L_3838:
    putb    r4, bonus_remain2
    putb    r5, credit_remain2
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
    getb    r16, board_outputs
    li      r17, 0
    getb    r3, meter1_wcnt
    cmpwi   r3, 0
    bne     .L_3948
    getb    r4, meter1_pool
    cmpwi   r4, 0
    beq     .L_3970
    ori     r16, r16, 0x1
    li      r17, 1
    addi    r4, r4, -1
    putb    r4, meter1_pool
.L_3948:
    addi    r3, r3, 1
    cmpwi   r3, 14
    ble     .L_3958
    li      r3, 0
.L_3958:
    putb    r3, meter1_wcnt
    cmpwi   r3, 7
    bne     .L_3970
    rlwinm  r16, r16, 0, 0xFFFFFFFE
    li      r17, 1
.L_3970:
    getb    r3, meter2_wcnt
    cmpwi   r3, 0
    bne     .L_39A4
    getb    r4, meter2_pool
    cmpwi   r4, 0
    beq     .L_39CC
    ori     r16, r16, 0x2
    li      r17, 1
    addi    r4, r4, -1
    putb    r4, meter2_pool
.L_39A4:
    addi    r3, r3, 1
    cmpwi   r3, 14
    ble     .L_39B4
    li      r3, 0
.L_39B4:
    putb    r3, meter2_wcnt
    cmpwi   r3, 7
    bne     .L_39CC
    rlwinm  r16, r16, 0, ~0x2
    li      r17, 1
.L_39CC:
    putb    r16, board_outputs
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Takes the credits for a start (r5 is 0) or for going on from the player r3, 1 or 2, if there are
# enough: then it returns 1, else 0. Always 1 with free play (coin setting 27).
func    credit_take
    enter
    addr    r9, bookkeep
    getb    r6, coin_setting_no
    getb    r7, chute_type
    cmpwi   r7, 1
    bne     .L_3A24
    addis   r6, r6, individual_coin_settings@ha
    addi    r6, r6, individual_coin_settings@l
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
    getb    r8, credit_to_start
    cmpwi   r5, 0
    beq     .L_3A68
    getb    r8, credit_to_continue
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
    addr    r9, bookkeep
    getb    r8, credit_to_start
    cmpwi   r5, 0
    beq     .L_3AC0
    getb    r8, credit_to_continue
.L_3AC0:
    getb    r6, chute_type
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
    putb    r16, coin_sound_wanted
    pop     r16
    blr

# Takes that back.
func    coin_sound_off
    push    r16
    li      r16, 0
    putb    r16, coin_sound_wanted
    pop     r16
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

# Used by coin_set_rates, coin_service, coin_insert, credit_take.
entry   individual_coin_settings
    .byte   1, 1, 2, 3, 4, 5, 11, 12, 15, 17, 18, 19, 21, 23, 25, 27

# Used by coin_set_rates.
entry   coin_rates
    .byte   0, 0, 0, 0, 1, 1, 1, 0, 1, 2, 1, 0, 1, 3, 1, 0
    .byte   1, 4, 1, 0, 1, 5, 1, 0, 1, 2, 2, 0, 1, 5, 2, 0
    .byte   1, 3, 3, 0, 1, 4, 4, 0, 1, 5, 5, 0, 1, 6, 6, 0
    .byte   2, 1, 1, 0, 2, 2, 1, 0, 2, 4, 1, 0, 1, 1, 1, 2
    .byte   1, 2, 1, 2, 3, 1, 1, 0, 4, 1, 1, 0, 1, 1, 1, 4
    .byte   1, 4, 1, 4, 5, 1, 1, 0, 3, 5, 1, 5, 2, 1, 1, 5
    .byte   2, 5, 1, 5, 1, 1, 1, 5, 1, 5, 1, 5, 1, 1, 1, 1
