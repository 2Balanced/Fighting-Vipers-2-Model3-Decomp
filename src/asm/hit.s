/* FUNC 0x136B0 0x239C */
/* DATA 0x110C4C */
# Hits
#
# What a blow does. When the hit test has found one, the routines here work out its strength, take
# the reaction, the stun and the push from tables, by the kind of blow and by what the one who is
# hit is doing, and leave the request for the next action in both records; they choose the sounds
# and count for how many frames each of the two cannot act. The rest are routines for rigid bodies
# that fall, bounce and tumble: effects 8 and 35 use them for the pieces of the fence and of what
# is broken.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# What a blow does that has hit: r14 has dealt it, r15 is hit. KAESHI leads to start_answer_throw
# instead, and one in YOKE isn't hit. The strength comes from 0x1A70 and the table for the kind of
# blow (strength_effects). Whether it is blocked depends on the opponent's guard, the level of the
# blow (0x1A75) and its flags at 0x19E8: the opponent gets GUARD, or half of it goes through
# (guard_half), or the guard breaks (guard_hazusi, YARARE). Otherwise it hits. If the opponent was
# striking, or in a guard shift, it is a counter and half the strength of that blow is added;
# after it (s_counter) an eighth. The opponent gets YARARE, or DOWN when in the air, on the ground
# or hit too hard. The push (0xF8 to 0x100) follows from strength, weight (0xA0) and kind, and
# player_take_damage takes the energy. If nothing would be left, get_finish is set; a blow no
# stronger than spare_damage would leave one point instead, but that is always 0.
func    apply_attack_hit
    mflr    r2
    bl      save_regs
    lwz     r2, 0x5DE4(r14)
    addi    r2, r2, 1
    stw     r2, 0x5DE4(r14)
    getb    r3, board_switches
    btst    r3, 7
    beq     .L_136E0
    lbz     r3, 0x1A76(r14)
    cmpwi   r3, 12
.L_136DC:
    bgt+    .L_136DC
.L_136E0:
    lbz     r3, 0x4C(r15)
    cmpwi   r3, 20                          # KAESHI
    bne     .L_136F4
    bl      start_answer_throw
    b       .L_144A0
.L_136F4:
    lhz     r3, 0xEE8(r15)
    li      r4, 0xEC8
    add     r4, r4, r15
    add     r4, r4, r3
    lhz     r5, 0x5C(r14)
    sth     r5, 0(r4)
    addi    r3, r3, 2
    andi.   r3, r3, 0x1F
    sth     r3, 0xEE8(r15)
    lbz     r31, 0x1A75(r14)
    lwz     r30, 0x6C(r15)
    lwz     r22, 0x70(r15)
    lwz     r24, 0x19E8(r14)
    lbz     r3, 0x4C(r15)
    cmpwi   r3, 24                          # YOKE
    beq     .L_14494
    lha     r3, 0x1A6A(r14)
    lha     r4, 0xC(r14)
    add     r29, r3, r4
    lbz     r28, 0x1A70(r14)
    lbz     r21, 0x1A70(r15)
    utof    f12, r28
    getf    f1, apply_attack_hit_0_033333335  # 0.033333335
    fmuls   f12, f12, f1
    fmr     f1, f12
    bl      sqrt_fast
    fmr     f12, f1
    getf    f1, apply_attack_hit_30         # 30.0
    fmuls   f12, f12, f1
    addr    r3, blow_push_scale
    lfs     f1, 0(r3)
    fmuls   f12, f12, f1
    lbz     r26, 0x1A76(r14)
    mulli   r26, r26, 52
    addis   r26, r26, strength_effects@ha
    addi    r26, r26, strength_effects@l
    lfs     f1, 0(r26)
    fmuls   f12, f12, f1
    mr      r3, r28
    bl      adjust_for_armor
    mr      r28, r3
    lbz     r3, 0x1A76(r14)
    addis   r3, r3, strength_is_hard@ha
    addi    r3, r3, strength_is_hard@l
    lbz     r3, 0(r3)
    stw     r3, 0x605C(r15)
    lwz     r3, 0x6C(r14)
    btst    r3, 27                          # air
    beq     .L_13818
    btst    r3, 19                          # jump
    beq     .L_13818
    lha     r3, 0xB6(r14)
    subf    r3, r3, r29
    addi    r3, r3, 0x4000
    btst    r3, 15
    bne     .L_13818
    lfs     f1, FLT_HALF(0)
    lfs     f2, 0x1C(r14)
    lfs     f3, 0x24(r14)
    fmuls   f2, f2, f1
    fmuls   f3, f3, f1
    stfs    f2, 0x1C(r14)
    stfs    f3, 0x24(r14)
.L_13818:
    lwz     r3, 0x5DCC(r15)
    lwz     r4, 0x74(r15)
    btst    r3, 0
    beq     .L_13BC4
    btst    r4, 31                          # from_behind
    bne     .L_13BC4
    btst    r3, 1
    bne     .L_138C4
    cmpwi   r31, 2
    beq     .L_138B8
    cmpwi   r31, 5
    beq     .L_138B8
    cmpwi   r31, 6
    beq     .L_13A6C
    cmpwi   r31, 4
    beq     .L_13A6C
    cmpwi   r31, 9
    beq     .L_13BC4
    cmpwi   r31, 8
    beq     .L_13BC4
    lbz     r0, 0x4C(r15)
    cmpwi   r0, 43                          # GUARD_SHIFT
    bne     .L_13888
    btst    r24, 23
    bne     .L_13BC4
    lwz     r0, 0x5DF4(r15)
    btst    r0, 17
    bne     .L_13A6C
.L_13888:
    btst    r24, 28
    beq     .L_138A0
    lwz     r3, 0x70(r15)
    btst    r3, 16                          # g_atk
    bne     .L_13974
    b       .L_13A6C
.L_138A0:
    btst    r24, 19
    bne     .L_13974
    btst    r24, 24
    bne     .L_13974
    btst    r24, 23
    beq     .L_13A6C
.L_138B8:
    btst    r24, 20
    bne     .L_13958
    b       .L_13BC4
.L_138C4:
    lwz     r3, 0x19EC(r14)
    btst    r3, 30
    bne     .L_13A44
    cmpwi   r31, 9
    beq     .L_13BC4
    cmpwi   r31, 4
    beq     .L_13A6C
    cmpwi   cr2, r31, 5
    cmpwi   cr3, r31, 6
    cmpwi   cr4, r31, 2
    beq     cr2, .L_138F8
    beq     cr3, .L_138F8
    bne     cr4, .L_13914
.L_138F8:
    btst    r24, 18
    bne     .L_13974
    btst    r24, 23
    beq     .L_13A6C
    btst    r24, 20
    bne     .L_13958
    b       .L_13BC4
.L_13914:
    lwz     r3, 0x70(r15)
    btst    r3, 16                          # g_atk
    beq     .L_13934
    cmpwi   r31, 1
    beq     .L_13BC4
    cmpwi   r31, 3
    beq     .L_13BC4
    b       .L_144A0
.L_13934:
    btst    r24, 18
    bne     .L_13974
    btst    r24, 20
    bne     .L_13958
    cmpwi   r31, 1
    beq     .L_13BC4
    cmpwi   r31, 3
    beq     .L_13BC4
    b       .L_144A0
.L_13958:
    lfs     f1, FLT_HALF(0)
    fmuls   f12, f12, f1
    li      r27, 1
    lwz     r2, 0xE8(r14)
    ori     r2, r2, 0x200                   # guard_half
    stw     r2, 0xE8(r14)
    b       .L_13BF0
.L_13974:
    li32    r3, sd_hit09_22
    bl      note_sound_for_replay
    bl      sound_play_game
    li      r3, 1
    lwz     r2, 0xE8(r14)
    ori     r2, r2, 0x800                   # guard_hazusi
    stw     r2, 0xE8(r14)
    lwz     r2, 0xE8(r14)
    ori     r2, r2, 0x1                     # guard
    stw     r2, 0xE8(r14)
    li32    r2, 0x19000002
    stw     r2, 0x48(r14)
    li      r27, 0
    bl      attack_hit_table_lookup
    addis   r3, r3, 0xE00
    stw     r3, 0x50(r15)                   # YARARE
    lhz     r0, 0x1A6(r14)
    sth     r0, 0x1AA(r15)
    lfs     f1, 4(r26)
    fmul    f12, f12, f1
    li      r3, 0
    ori     r3, r3, 0x10
    ori     r3, r3, 0x4
    sth     r3, 0x5DC0(r14)
    lhz     r3, 0x2352(r14)
    btst    r3, 1
    beq     .L_139F8
    lwz     r0, 0x2340(r14)
    stw     r0, 0x233C(r14)
    lhz     r0, 0x234E(r14)
    sth     r0, 0x234C(r14)
.L_139F8:
    lhz     r3, 0x5E04(r14)
    btst    r3, 1
    beq     .L_13A0C
    lhz     r0, 0x5E08(r14)
    sth     r0, 0x5E0A(r14)
.L_13A0C:
    lbz     r3, 0x1A80(r14)
    cmpwi   r3, 0
    beq     .L_13A20
    bl      reduce_if_repeated
    b       .L_13A3C
.L_13A20:
    lhz     r3, 0x1A30(r14)
    lhz     r4, 0x5E(r14)
    subf    r3, r4, r3
    li      r4, 34
    cmpw    r3, r4
    ble     .L_13A3C
    mr      r3, r4
.L_13A3C:
    bl      calc_profit_guard
    b       .L_13B98
.L_13A44:
    lwz     r3, 0x19F4(r14)
    stw     r3, 0x50(r15)
    li      r4, 5
    bl      find_move_command
    lhz     r4, 4(r3)
    addis   r4, r4, 0xD00
    stw     r4, 0x50(r14)                   # NAGERARE
    lbz     r0, 1(r3)
    stb     r0, 0x1A70(r14)
    b       .L_144A0
.L_13A6C:
    lwz     r2, 0x5DE4(r14)
    addi    r2, r2, -1
    stw     r2, 0x5DE4(r14)
    lwz     r2, 0x5DE8(r14)
    addi    r2, r2, 1
    stw     r2, 0x5DE8(r14)
    li32    r3, sd_hit_03
    lwz     r4, 0x70(r15)
    btst    r4, 16                          # g_atk
    bne     .L_13AB4
    lbz     r3, 0x1A70(r14)
    li      r4, 0
    cmpwi   r3, 20
    blt     .L_13AAC
    addi    r4, r4, 1
.L_13AAC:
    lbz     r5, 0x1A74(r14)
    bl      get_hit_sound
.L_13AB4:
    bl      note_sound_for_replay
    bl      sound_play_game
    lwz     r2, 0xE8(r14)
    ori     r2, r2, 0x1                     # guard
    stw     r2, 0xE8(r14)
    li32    r2, 0x19000002
    stw     r2, 0x48(r14)
    li      r27, 0
    lbz     r0, 0x4C(r15)
    cmpwi   r0, 43                          # GUARD_SHIFT
    bne     .L_13B20
    lwz     r2, 0x4C(r15)
    oris    r2, r2, 0x1
    stw     r2, 0x4C(r15)
    li32    r3, sd_Beam16
    bl      sound_play_game
    li      r3, 10
    stb     r3, 0x6077(r14)
    li      r3, 0
    stw     r3, 0x2338(r14)
    stw     r3, 0x233C(r14)
    li      r3, 1
    putb    r3, light_flash_asked
    b       .L_13B40
.L_13B20:
    lwz     r4, 0x70(r15)
    li      r3, 0x974
    btst    r4, 2                           # kabe_shift
    bne     .L_13B38
    li      r3, 0
    bl      attack_hit_table_lookup
.L_13B38:
    addis   r3, r3, 0xF00
    stw     r3, 0x50(r15)                   # GUARD
.L_13B40:
    lhz     r0, 0x1A6(r14)
    sth     r0, 0x1AA(r15)
    li      r3, 0
    ori     r3, r3, 0x10
    ori     r3, r3, 0x2
    sth     r3, 0x5DC0(r14)
    lhz     r3, 0x2352(r14)
    btst    r3, 1
    beq     .L_13B74
    lwz     r0, 0x2340(r14)
    stw     r0, 0x233C(r14)
    lhz     r0, 0x234E(r14)
    sth     r0, 0x234C(r14)
.L_13B74:
    lhz     r3, 0x5E04(r14)
    btst    r3, 1
    beq     .L_13B88
    lhz     r0, 0x5E08(r14)
    sth     r0, 0x5E0A(r14)
.L_13B88:
    mr      r3, r14
    mr      r4, r15
    mr      r5, r31
    bl      calc_stun_guarded
.L_13B98:
    sth     r3, 0xAE(r15)
    addi    r3, r3, 4
    li      r4, 38
    cmpw    r3, r4
    ble     .L_13BB0
    mr      r3, r4
.L_13BB0:
    stb     r3, 0x6057(r14)
    stb     r3, 0x6057(r15)
    li      r28, 0
    li      r25, 0
    b       .L_14364
.L_13BC4:
    lwz     r3, 0(r15)
    btst    r3, 23                          # pl_syagami
    beq     .L_13BEC
    cmpwi   r31, 0
    beq     .L_144A0
    cmpwi   r31, 7
    bne     .L_13BEC
    lwz     r3, 0x19E0(r15)
    btst    r3, 23                          # attack
    beq     .L_144A0
.L_13BEC:
    li      r27, 2
.L_13BF0:
    lwz     r2, 0xE8(r14)
    ori     r2, r2, 0x2                     # hit
    stw     r2, 0xE8(r14)
    cmpwi   r31, 8
    beq     .L_144A0
    cmpwi   r31, 9
    beq     .L_144A0
    lbz     r3, 0x6053(r15)
    cmpwi   r3, 1
    bne     .L_13C38
    lwz     r5, 0x5DD8(r14)
    cmpwi   r5, 0
    beq     .L_13C38
    lhz     r4, 0x1A5E(r14)
    ori     r4, r4, 0x4000
    sth     r4, 0x1A5E(r14)
    li      r4, 0
    stw     r4, 0x5DD8(r14)
.L_13C38:
    addi    r4, r3, 1
    stb     r4, 0x6053(r15)
    cmpwi   r4, 4
    blt     .L_13C60
    getw    r3, sub_mode_mask
    andis.  r3, r3, 0x18                    # FIGHT_INT, FIGHT_DSP
    beq     .L_13C60
    li      r3, 1
    stb     r3, 0x607E(r14)
.L_13C60:
    lwz     r3, 0(r14)
    btst    r3, 1                           # hadaka
    bne     .L_13C8C
    lwz     r3, 0x6C(r14)
    lis     r0, 0x80C
    addic   r0, r0, -0xE00
    and.    r0, r0, r3
    bne     .L_13C8C
    lwz     r3, 0x70(r14)
    oris    r3, r3, 0x100                   # zibaku_ok
    stw     r3, 0x70(r14)
.L_13C8C:
    lis     r0, 0x1900
    addic   r0, r0, 1
    stw     r0, 0x48(r14)
    li      r3, 0
    ori     r3, r3, 0x10
    ori     r3, r3, 0x1
    sth     r3, 0x5DC0(r14)
    lhz     r3, 0x2352(r14)
    btst    r3, 0
    beq     .L_13CC4
    lwz     r0, 0x2340(r14)
    stw     r0, 0x233C(r14)
    lhz     r0, 0x234E(r14)
    sth     r0, 0x234C(r14)
.L_13CC4:
    lhz     r3, 0x5E04(r14)
    btst    r3, 0
    beq     .L_13CD8
    lhz     r0, 0x5E08(r14)
    sth     r0, 0x5E0A(r14)
.L_13CD8:
    lwz     r10, 0xE78(r15)
    lwz     r7, 0xE8(r14)
    mr      r9, r28
    li      r8, 0
    li      r23, 1
    lwz     r30, 0x19E0(r15)
    btst    r30, 23                         # attack
    beq     .L_13D84
    li      r3, 0
    ori     r3, r3, 0x10
    ori     r3, r3, 0x8
    sth     r3, 0x5DC0(r14)
    lwz     r30, 0x6C(r15)
    btst    r30, 30                         # begin
    beq     .L_13D34
    li      r23, 2
    li      r27, 3
    ori     r7, r7, 0x4                     # counter
    srwi    r8, r21, 1
    lis     r0, 0x1900
    addic   r0, r0, 4
    stw     r0, 0x48(r14)
    b       .L_13D84
.L_13D34:
    btst    r30, 29                         # follow
    beq     .L_13D60
    lhz     r3, 0x5E(r15)
    lhz     r4, 0x1A30(r15)
    cmplw   r3, r4
    bgt     .L_13D60
    li      r23, 3
    li      r27, 34
    ori     r7, r7, 0x100                   # s_counter
    srwi    r8, r21, 3
    b       .L_13D84
.L_13D60:
    btst    r30, 23                         # attack
    beq     .L_13D84
    li      r23, 4
    li      r27, 3
    ori     r7, r7, 0x4                     # counter
    srwi    r8, r21, 1
    lis     r0, 0x1900
    addic   r0, r0, 4
    stw     r0, 0x48(r14)
.L_13D84:
    lbz     r3, 0x4C(r15)
    cmpwi   r3, 43                          # GUARD_SHIFT
    bne     .L_13DBC
    li      r23, 4
    li      r27, 3
    ori     r7, r7, 0x4                     # counter
    srwi    r8, r21, 1
    lis     r0, 0x1900
    addic   r0, r0, 4
    stw     r0, 0x48(r14)
    li      r3, 0
    ori     r3, r3, 0x10
    ori     r3, r3, 0x8
    sth     r3, 0x5DC0(r14)
.L_13DBC:
    cmpwi   r31, 8
    beq     .L_13DCC
    cmpwi   r31, 9
    bne     .L_13DD0
.L_13DCC:
    li      r8, 0
.L_13DD0:
    add     r9, r9, r8
    mr      r28, r9
    stw     r7, 0xE8(r14)
    btst    r30, 15                         # down_pose
    bne     .L_13DF4
    btst    r30, 17                         # down
    beq     .L_13DF4
    srwi    r3, r28, 2
    subf    r28, r3, r28
.L_13DF4:
    getw    r3, game_timer
    cmpwi   r3, 0
    ble     .L_13EB8
    lhz     r3, 0x66(r15)
    cmpwi   r3, 0
    ble     .L_13EB8
    cmpw    r3, r28
    bgt     .L_13EB8
    cmpwi   r3, 1
    beq     .L_13E38
    getw    r4, spare_damage
    cmpw    r4, r28
    blt     .L_13E38
    addi    r28, r3, -1
    b       .L_13EB8
.L_13E38:
    ori     r7, r7, 0x10                    # get_finish
    stw     r7, 0xE8(r14)
    lwz     r3, 0x70(r14)
    stw     r3, 0xEB0(r14)
    li      r4, 2
    btst    r3, 3                           # super_ko
    beq     .L_13E70
    addr    r5, bookkeep_assignment
    lbz     r5, 0x34(r5)
    cmpwi   r5, 1
    beq     .L_13E7C
    li      r4, 1
    b       .L_13E7C
.L_13E70:
    li      r4, 1
    btst    r3, 29                          # replay
    beq     .L_13EB8
.L_13E7C:
    getb    r5, rounds_won_1
    lbz     r3, 8(r14)
    and.    r0, r3, r3
    beq     .L_13E98
    getb    r5, rounds_won_2
.L_13E98:
    add     r5, r5, r4
    getw    r4, rounds_to_win
    cmpw    r5, r4
    blt     .L_13EB8
    lbz     r3, 0xEFA(r14)
    ori     r3, r3, 0x1
    stb     r3, 0xEFA(r14)
.L_13EB8:
    btst    r7, 2                           # counter
    beq     .L_13ED4
    lhz     r0, 0x1A5E(r14)
    btst    r0, 12
    beq     .L_13ED4
    stw     r7, 0x5DD8(r14)
    b       .L_13EDC
.L_13ED4:
    li      r0, 0
    stw     r0, 0x5DD8(r14)
.L_13EDC:
    getw    r0, debug_switches, r2
    btst    r0, 22                          # debug displays
    beq     .L_13EF8
    stw     r23, 0x60A4(r14)
    li      r23, 0
    stw     r23, 0x60A4(r15)
.L_13EF8:
    li32    r3, sd_CV_OFF
    lbz     r4, 8(r15)
    cmpwi   r4, 0
    beq     .L_13F14
    li32    r3, sd_CV_OFF_2P
.L_13F14:
    bl      sound_play_game
    cmpwi   r28, 0
    beq     .L_13FAC
    lbz     r3, 0x1A71(r14)
    cmpwi   r3, 0
    beq     .L_13F70
    cmpwi   r3, 25
    bne     .L_13F44
    lbz     r4, 0xB8(r14)
    cmpwi   r4, 6                           # HONEY
    beq     .L_13F44
    li      r3, 29
.L_13F44:
    addi    r3, r3, -1
    addr    r4, hit_sound_lists
    lwzx    r4, r4, r3
    addi    r4, r4, -4
.L_13F58:
    lwzu    r3, 4(r4)
    cmpwi   r3, 0
    beq     .L_13F90
    bl      note_sound_for_replay
    bl      sound_play_game
    b       .L_13F58
.L_13F70:
    li      r4, 2
    cmpwi   r28, 20
    blt     .L_13F80
    addi    r4, r4, 1
.L_13F80:
    lbz     r5, 0x1A74(r14)
    bl      get_hit_sound
    bl      note_sound_for_replay
    bl      sound_play_game
.L_13F90:
    lwz     r4, 0xE8(r14)
    mtcrf   0xff, r4
    ble     cr7, .L_13FAC
    li32    r3, sd_hit07
    bl      note_sound_for_replay
    bl      sound_play_game
.L_13FAC:
    lhz     r4, 0x66(r15)
    cmpw    r4, r28
    bgt     .L_13FDC
    lbz     r4, 0x1A76(r14)
    cmpwi   r4, 5
    beq     .L_13FCC
    cmpwi   r4, 11
    bne     .L_13FDC
.L_13FCC:
    li32    r3, sd_Sonic00_11
    bl      note_sound_for_replay
    bl      sound_play_game
.L_13FDC:
    lwz     r30, 0x6C(r15)
    lwz     r22, 0x70(r15)
    lwz     r24, 0x19E8(r14)
    btst    r30, 17                         # down
    bne     .L_1410C
    btst    r30, 27                         # air
    bne     .L_14128
    btst    r30, 6                          # sakadachi
    bne     .L_14128
    btst    r30, 2                          # sp_kamae
    bne     .L_14128
    lwz     r3, 0x19E4(r15)
    btst    r3, 12
    bne     .L_14128
    btst    r24, 17
    bne     .L_14128
    btst    r7, 4
    bne     .L_14128
    btst    r24, 22
    bne     .L_14074
    li      r3, 50
    cmplw   r28, r3
    bge     .L_14128
    btst    r24, 25
    beq     .L_14048
    btst    r30, 28                         # syagami
    beq     .L_14128
.L_14048:
    btst    r24, 27
    beq     .L_1405C
    lwz     r7, 0xE8(r14)
    mtcrf   0xff, r7
    bgt     cr7, .L_14128
.L_1405C:
    btst    r30, 7                          # gacha
    bne     .L_14128
    cmpwi   r31, 1
    bne     .L_14074
    btst    r30, 12                         # nagerare
    bne     .L_14074
.L_14074:
    lhz     r3, 0x66(r15)
    cmpw    r3, r28
    ble     .L_14128
    b       .L_14084
.L_14084:
    andi.   r3, r27, 0x1F
    bl      attack_hit_table_lookup
    addis   r3, r3, 0xE00
    stw     r3, 0x50(r15)                   # YARARE
    lwz     r3, 0x70(r14)
    btst    r3, 26                          # cut_follow2
    beq     .L_140CC
    slwi    r3, r28, 2
    li      r2, 5
    divw    r3, r3, r2
    addi    r3, r3, 6
    lhz     r4, 0x1A2E(r14)
    add     r3, r3, r4
    lhz     r4, 0x1A30(r14)
    cmpw    r3, r4
    ble     .L_140C8
    mr      r3, r4
.L_140C8:
    sth     r3, 0x1A30(r14)
.L_140CC:
    mr      r3, r14
    mr      r4, r15
    mr      r5, r27
    mr      r6, r28
    bl      calc_profit_hit
    sth     r3, 0xAE(r15)
    addi    r4, r3, 4
    addi    r4, r4, 1
    li      r5, 38
    cmpw    r4, r5
    ble     .L_140FC
    mr      r4, r5
.L_140FC:
    stb     r4, 0x6057(r14)
    stb     r4, 0x6057(r15)
    li      r25, 0
    b       .L_14364
.L_1410C:
    lbz     r4, 0x6054(r15)
    addi    r4, r4, 1
    stb     r4, 0x6054(r15)
    getw    r0, debug_switches, r2
    btst    r0, 22                          # debug displays
    beq     .L_14128
.L_14128:
    lwz     r0, 0xE8(r14)
    ori     r0, r0, 0x8                     # get_down
    stw     r0, 0xE8(r14)
    li      r3, 8
    lwz     r3, 0x6C(r15)
    lwz     r4, 0x6C(r14)
    btst    r3, 15                          # down_pose
    beq     .L_141A4
    btst    r3, 27                          # air
    bne     .L_141A4
    btst    r4, 9                           # ride_on
    beq     .L_141A4
    lwz     r3, 0(r15)
    btst    r3, 29                          # fix_hara
    bne     .L_141A4
    li      r3, 8
    bl      attack_hit_table_lookup
    addis   r3, r3, 0xA01
    stw     r3, 0x50(r15)                   # DOWN
    addic.  r3, r28, -14
    bge     .L_14180
    li      r3, 0
.L_14180:
    sth     r3, 0xAE(r15)
    lhz     r4, 0x1A2C(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEEE(r14)
    neg     r4, r4
    sth     r4, 0xEEE(r15)
    b       apply_attack_hit_end
.L_141A4:
    li      r3, 6
    lhz     r4, 0x66(r15)
    cmpw    r4, r28
    bgt     .L_141D0
    or.     r0, r4, r4
    beq     .L_141D0
    lwz     r4, 0x6C(r15)
    btst    r4, 27                          # air
    beq     .L_141FC
    li      r3, 7
    b       .L_141FC
.L_141D0:
    li      r3, 760
    lhz     r4, 0x5C(r14)
    cmpw    r3, r4
    beq     .L_141F8
    li      r3, 5
    lwz     r4, 0x6C(r15)
    btst    r4, 27                          # air
    bne     .L_141FC
    btst    r4, 17                          # down
    bne     .L_141FC
.L_141F8:
    li      r3, 4
.L_141FC:
    bl      attack_hit_table_lookup
    bl      reaction_by_height
    addis   r3, r3, 0xA00
    stw     r3, 0x50(r15)                   # DOWN
    addic.  r4, r28, -22
    bge     .L_14218
    li      r4, 0
.L_14218:
    sth     r4, 0xAE(r15)
    mr      r3, r4
    lhz     r4, 0x1A2C(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEEE(r14)
    neg     r4, r4
    sth     r4, 0xEEE(r15)
    lhz     r3, 0x52(r15)
    li      r4, 17
    bl      find_move_command
    cmplwi  r3, 0
    beq     .L_14270
    lhz     r25, 2(r3)
    lwz     r4, 4(r3)
    push    r4
    popf    f13
    fmuls   f12, f12, f13
    b       .L_14364
.L_14270:
    li      r3, 760
    lhz     r4, 0x5C(r14)
    cmpw    r3, r4
    beq     .L_1429C
    lwz     r3, 0x6C(r15)
    btst    r3, 27                          # air
    bne     .L_142BC
    btst    r3, 17                          # down
    bne     .L_142BC
    cmpwi   r27, 3
    beq     .L_142AC
.L_1429C:
    lhz     r25, 0x2C(r26)
    lfs     f1, 0xC(r26)
    fmuls   f12, f12, f1
    b       .L_142D8
.L_142AC:
    lhz     r25, 0x2E(r26)
    lfs     f1, 0x10(r26)
    fmuls   f12, f12, f1
    b       .L_142D8
.L_142BC:
    lhz     r25, 0x30(r26)
    lfs     f1, 0x14(r26)
    fmuls   f12, f12, f1
    b       .L_142D8
    lhz     r25, 0x32(r26)
    lfs     f1, 0x18(r26)
    fmuls   f12, f12, f1
.L_142D8:
    lwz     r3, 0x6C(r15)
    btst    r3, 17                          # down
    beq     .L_142FC
    btst    r3, 27                          # air
    bne     .L_142FC
    btst    r3, 12                          # nagerare
    bne     .L_142FC
    lfs     f1, FLT_HALF(0)
    fmuls   f12, f12, f1
.L_142FC:
    li      r3, 1
    lbz     r4, 0x6054(r15)
    cmpw    r4, r3
    ble     .L_14350
    subf    r4, r3, r4
    push    r5, r6
    mulli   r4, r4, 0x600
    pop     r5, r6
    mr      r5, r25
    subf    r25, r4, r25
    li      r3, 0x1200
    cmpw    r3, r5
    ble     .L_14344
    li      r3, 0
.L_14344:
    cmpw    r25, r3
    bge     .L_14350
    mr      r25, r3
.L_14350:
    geth    r3, max_throw_up_angle
    cmpw    r25, r3
    ble     .L_14364
    mr      r25, r3
.L_14364:
    lfs     f14, 0xA0(r15)
    getf    f1, blow_push_weight            # 0.2
    getf    f2, blow_push_weight_base       # 17.5
    fmadds  f14, f14, f1, f2
    fdivs   f13, f12, f14
    fmr     f1, f13
    bl      sqrt_fast
    fmr     f13, f1
    addi    r3, r25, 0
    bl      sin_angle
    fmuls   f5, f1, f13
    lwz     r3, 0x1A20(r15)
    cmplwi  r3, 0
    beq     .L_143AC
    lfs     f1, 0x1A20(r15)
    fmuls   f5, f5, f1
.L_143AC:
    lfs     f1, 0x1C(r26)
    lwz     r3, 0x6C(r15)
    btst    r3, 17                          # down
    bne     .L_143C4
    btst    r3, 27                          # air
    beq     .L_143C8
.L_143C4:
    lfs     f1, 0x20(r26)
.L_143C8:
    fmuls   f5, f5, f1
    lhz     r3, 0x66(r15)
    cmpw    r3, r28
    bgt     .L_143E0
    lfs     f1, 0x24(r26)
    fmuls   f5, f5, f1
.L_143E0:
    stfs    f5, 0xFC(r15)
    addi    r3, r25, 0
    bl      cos_angle
    fmuls   f5, f1, f13
    addi    r3, r29, 0
    bl      sin_angle
    fmuls   f6, f1, f5
    addi    r3, r29, 0
    bl      cos_angle
    fmuls   f7, f1, f5
    fneg    f7, f7
    lhz     r3, 0x66(r15)
    cmpw    r3, r28
    bgt     .L_14424
    lfs     f1, 0x28(r26)
    fmuls   f6, f6, f1
    fmuls   f7, f7, f1
.L_14424:
    lbz     r3, 0x1A75(r14)
    cmpwi   r3, 2
    cmpwi   cr1, r3, 6
    cmpwi   cr2, r3, 5
    beq     .L_14444
    beq     cr1, .L_14444
    beq     cr2, .L_14444
    b       .L_14450
.L_14444:
    lfs     f1, FLT_HALF(0)
    fmuls   f6, f6, f1
    fmuls   f7, f7, f1
.L_14450:
    stfs    f6, 0xF8(r15)
    stfs    f7, 0x100(r15)
    stfs    f12, 0x606C(r15)
    stfs    f13, 0x6068(r15)
    sth     r25, 0x6070(r15)
entry   apply_attack_hit_end
    lwz     r3, 0xE8(r14)
    btst    r3, 1                           # hit
    beq     .L_14490
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
    mr      r3, r28
    bl      player_take_damage
    mr      r0, r14
    mr      r14, r15
    mr      r15, r0
.L_14490:
    b       .L_144A0
.L_14494:
    lwz     r2, 0x5DE4(r14)
    addi    r2, r2, -1
    stw     r2, 0x5DE4(r14)
.L_144A0:
    bl      restore_regs
    mtlr    r2
    blr

# Works out for how many frames a fighter who blocks a blow can't act: the attack's own number at
# 0x1A80 if it has one. If not, 26 at most: the frames the attack still lasts, less the number in
# guard_frame_gaps or guard_frame_gaps_2 for r5, its 0x1A75; or with bit 15 of 0x1A5E two thirds of
# r6, its damage, and 4. Fewer if the same motion has hit often, but at least 8 (reduce_if_repeated).
# 0xEEE of both records gets the difference: how many frames sooner than the other the fighter is
# free, less than 0 for later. apply_attack_hit doesn't hand over the damage: r6 holds the 0 that
# attack_hit_table_lookup has left there, so with bit 15 it is always 8 (4 in the test mode). When
# the one who blocks is in GUARD_SHIFT or kabe_shift, that lookup is skipped and r6 still holds a
# quarter of the damage, from adjust_for_armor.
func    calc_stun_guarded
    push    r14, r15, r31, r28
    enter
    mr      r14, r3
    mr      r15, r4
    mr      r31, r5
    mr      r28, r6
    lbz     r3, 0x1A80(r14)
    cmpwi   r3, 0
    beq     .L_144F0
    bl      reduce_if_repeated
    b       .L_14568
.L_144F0:
    lhz     r4, 0x1A5E(r14)
    btst    r4, 15
    bne     .L_14530
    addr    r5, guard_frame_gaps_2
    btst    r4, 13
    bne     .L_14514
    addr    r5, guard_frame_gaps
.L_14514:
    lhz     r3, 0x1A30(r14)
    lhz     r4, 0x5E(r14)
    subf    r3, r4, r3
    slwi    r6, r31, 1
    lhax    r4, r5, r6
    subf    r3, r4, r3
    b       .L_14540
.L_14530:
    li      r3, 3
    divw    r3, r28, r3
    slwi    r3, r3, 1
    addi    r3, r3, 4
.L_14540:
    li      r4, 26
    cmpw    r3, r4
    ble     .L_14550
    mr      r3, r4
.L_14550:
    lhz     r4, 0x1A2C(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEF0(r14)
    bl      reduce_if_repeated
.L_14568:
    lhz     r4, 0x5E(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEEE(r14)
    neg     r4, r4
    sth     r4, 0xEEE(r15)
    leave
    pop     r14, r15, r31, r28
    blr

# After a blow that breaks the guard: works out which of the two can move first, the numbers "profit
# GUARD" (0xEF0) and "profit" (0xEEE) of the debug windows. r3 = how long the opponent is busy
# with it. What is left of the motion, up to 0x1A30, is taken off it: from 0x1A2C on for the first
# number, from the present frame for the second, there with r3 made smaller if the same blow comes
# again and again. The opponent gets the second number with the other sign.
func    calc_profit_guard
    enter
    lhz     r4, 0x1A2C(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEF0(r14)
    bl      reduce_if_repeated
    lhz     r4, 0x5E(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEEE(r14)
    neg     r4, r4
    sth     r4, 0xEEE(r15)
    leave

# Makes the number of frames r3 smaller when the same motion hits again and again. 0xEC8 of the
# opponent's record has the motions of the last 16 blows; if the present one is there three times
# or more, as many frames are taken off, six at most, but 8 stay. Not in the test mode.
func    reduce_if_repeated
    getw    r0, main_mode_mask, r2
    andi.   r0, r0, 0xC00                   # TEST_INT, TEST_DSP
    beq     .L_14608
    blr
.L_14608:
    li      r4, 0xEC8
    add     r4, r4, r15
    li      r5, 16
    li      r6, 0
    lhz     r7, 0x5C(r14)
.L_1461C:
    lhz     r8, 0(r4)
    cmpw    r8, r7
    bne     .L_1462C
    addi    r6, r6, 1
.L_1462C:
    addi    r4, r4, 2
    addic.  r5, r5, -1
    bne     .L_1461C
    cmpwi   r6, 3
    blt     .L_14650
    cmpwi   r6, 6
    blt     .L_1464C
    li      r6, 6
.L_1464C:
    subf    r3, r6, r3
.L_14650:
    li      r4, 8
    cmpw    r3, r4
    bge     .L_14660
    mr      r3, r4
.L_14660:
    blr

# After a blow that hits: works out how long the defender r4 is busy with it and which of the two
# can move first, the numbers "profit HIT" (0xEF2) and "profit" (0xEEE) of the debug windows. The
# time is the attacker's byte 0x1A81 (0x1A82 if r5 is 3), and 3 more if bit 1 of the defender's
# flags is set; if that byte is 0 it comes from r6, four fifths of it and 6, within limits given
# by the attacker's motion.
func    calc_profit_hit
    push    r14, r15, r27, r28
    mr      r14, r3
    mr      r15, r4
    mr      r27, r5
    mr      r28, r6
    lbz     r3, 0x1A81(r14)
    cmpwi   r27, 3
    bne     .L_14698
    lbz     r3, 0x1A82(r14)
.L_14698:
    cmpwi   r3, 0
    beq     .L_146B4
    lwz     r4, 0(r15)
    btst    r4, 1
    beq     .L_146B0
    addi    r3, r3, 3
.L_146B0:
    b       .L_14724
.L_146B4:
    slwi    r3, r28, 2
    li      r2, 5
    divw    r3, r3, r2
    addi    r3, r3, 6
    lhz     r4, 0x1A5E(r14)
    btst    r4, 14
    beq     .L_146E8
    lhz     r4, 0x1A30(r14)
    lhz     r5, 0x1A2C(r14)
    subf    r4, r5, r4
    cmpw    r3, r4
    bge     .L_146E8
    mr      r3, r4
.L_146E8:
    lhz     r4, 0x1A30(r14)
    lhz     r5, 0x5E(r14)
    subf    r4, r5, r4
    addi    r5, r4, 6
    cmpw    r3, r5
    ble     .L_14704
    mr      r3, r5
.L_14704:
    lhz     r5, 0x1A5E(r14)
    btst    r5, 15
    bne     .L_14724
    subf    r5, r3, r4
    cmpwi   r5, 2
    ble     .L_14724
    addi    r5, r5, -2
    add     r3, r3, r5
.L_14724:
    lhz     r4, 0x1A2C(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEF2(r14)
    lhz     r4, 0x5E(r14)
    lhz     r5, 0x1A30(r14)
    subf    r4, r4, r5
    subf    r4, r4, r3
    sth     r4, 0xEEE(r14)
    neg     r4, r4
    sth     r4, 0xEEE(r15)
    pop     r14, r15, r27, r28
    blr

# Left over from the code for a blow: goes on near the end of apply_attack_hit (apply_attack_hit_end) only if
# 0x6053 of the opponent is 0 or 1, the kind of the blow (0x1A74) 3 to 6, and the damage r28 below
# 20 and below the energy left; otherwise it returns.
func    attack_hit_rest
    lbz     r3, 0x6053(r15)
    cmplwi  r3, 1
    bgtlr
    lbz     r3, 0x1A74(r14)
    li      r4, 3
    li      r5, 4
    cmpwi   r3, 5
    cmpwi   cr1, r3, 6
    cmpw    cr2, r3, r4
    cmpw    cr3, r3, r5
    cror    4*cr0+eq, 4*cr0+eq, 4*cr1+eq
    cror    4*cr2+eq, 4*cr2+eq, 4*cr3+eq
    cror    4*cr0+eq, 4*cr0+eq, 4*cr2+eq
    bnelr
    cmpwi   r28, 20
    bgelr
    lhz     r4, 0x66(r15)
    subf.   r0, r28, r4
    blelr
    b       apply_attack_hit_end

# Returns the strength r3 of a blow changed by a quarter: more if the armour over the place it
# hits is gone (0xF44 of the opponent: bit 2 for the upper, bit 3 for the lower part), less if it
# is still there. The kind of the blow says which of them counts, or both.
func    adjust_for_armor
    enter
    mr      r6, r3
    lwz     r4, 0xF44(r15)
    srwi    r6, r6, 2
    jumptab r31, armor_hit_jumps
entry   armor_hit_upper
    btst    r4, 2
    bne     .L_1481C
    b       .L_14814
entry   armor_hit_lower
    btst    r4, 3
    bne     .L_1481C
    b       .L_14814
entry   armor_hit_both
    li      r5, 12
    and     r0, r4, r5
    cmpw    r0, r5
    beq     .L_1481C
.L_14814:
    subf    r3, r6, r3
    b       .L_14820
.L_1481C:
    add     r3, r3, r6
.L_14820:
    return

# Looks up a word in a table selected by the low byte of the attacker's 0x19E8 field. The index
# combines the attack kind with the opponent's motion state and a parity bit from both fighters'
# states. Kinds 5 to 7 use fixed base offsets; kind 8 adds 8 when the opponent's back is turned
# and skips further adjustments. Other kinds add 4 when the opponent is crouching, or for kind 0
# when a specific opponent flag is set. A further +2 is added when the opponent lies still face
# down, or doesn't lie still and has the attacker behind it. Returns the word at that index.
func    attack_hit_table_lookup
    mr      r6, r3
    lwz     r7, 0x6C(r15)
    lwz     r9, 0x19E8(r14)
    andi.   r3, r9, 0xFF
    slwi    r3, r3, 2
    addis   r3, r3, attack_hit_tables@ha
    addi    r3, r3, attack_hit_tables@l
    lwz     r10, 0(r3)
    cmpwi   r6, 8
    bne     .L_1486C
    li      r8, 208
    btst    r7, 8                           # back
    beq     .L_1492C
    addi    r8, r8, 8
    b       .L_1492C
.L_1486C:
    cmpwi   r6, 6
    bne     .L_14880
    slwi    r6, r6, 3
    li      r8, -4
    b       .L_148D4
.L_14880:
    cmpwi   r6, 7
    bne     .L_14894
    slwi    r6, r6, 3
    li      r8, -8
    b       .L_148D4
.L_14894:
    cmpwi   r6, 5
    bne     .L_148A8
    slwi    r6, r6, 3
    li      r8, 0
    b       .L_148D4
.L_148A8:
    li      r8, 0
    slwi    r6, r6, 3
    cmpwi   r6, 0
    bne     .L_148C8
    lwz     r3, 0x5DCC(r15)
    btst    r3, 1
    beq     .L_148D4
    b       .L_148D0
.L_148C8:
    btst    r7, 28                          # syagami
    beq     .L_148D4
.L_148D0:
    addi    r8, r8, 4
.L_148D4:
    srwi    r5, r9, 16
    lwz     r3, 0(r14)
    lwz     r4, 0(r15)
    xor     r3, r3, r4
    srwi    r3, r3, 25
    xor     r5, r5, r3
    srwi    r3, r7, 10
    xor     r5, r5, r3
    andi.   r5, r5, 0x1
    add     r8, r8, r5
    btst    r7, 15                          # down_pose
    beq     .L_14914
    btst    r7, 8                           # back
    beq     .L_14924
    addi    r8, r8, 2
    b       .L_14924
.L_14914:
    lwz     r3, 0x74(r15)
    btst    r3, 31                          # from_behind
    beq     .L_14924
    addi    r8, r8, 2
.L_14924:
    add     r8, r8, r6
    slwi    r8, r8, 2
.L_1492C:
    lwzx    r3, r10, r8
    blr

# Chooses between the reactions 876 to 880 by how high the middle of the opponent's body is. 876
# becomes 879 at 0.4 or lower; with the back turned it becomes 878, and 878 becomes 880 at 0.6 or
# lower. Others stay as they are.
func    reaction_by_height
    cmpwi   r3, 876
    cmpwi   cr1, r3, 878
    beq     .L_14948
    beq     cr1, .L_14974
    blr
.L_14948:
    lwz     r0, 0x6C(r15)
    btst    r0, 8                           # back
    bne     .L_14970
    lfs     f1, 0x98(r15)
    getf    f2, reaction_low_y              # 0.4
    fcmpu   cr0, f1, f2
    bgtlr
    li      r3, 879
    blr
.L_14970:
    li      r3, 878
.L_14974:
    lfs     f1, 0x98(r15)
    getf    f2, reaction_low_y_back         # 0.6
    fcmpu   cr0, f1, f2
    bgtlr
    li      r3, 880
    blr

# Works out where 32 places of the fighter r14's body are. The list at 0xDD4 of its record gives
# for each a point and a part of the body, the offset of its matrix from r3; three floats each go
# to r4.
func    transform_32_points
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    push    r18
    mr      r16, r3
    mr      r17, r4
    lwz     r18, 0xDD4(r14)
    bl      mtx_push
    li      r3, 32
    mtctr   r3
.L_149CC:
    lhz     r3, 0x10(r18)
    add     r3, r3, r16
    bl      mtx_load
    lfs     f1, 0(r18)
    lfs     f2, 4(r18)
    lfs     f3, 8(r18)
    fmadds  f29, f20, f1, f29
    fmadds  f29, f23, f2, f29
    fmadds  f29, f26, f3, f29
    fmadds  f30, f21, f1, f30
    fmadds  f30, f24, f2, f30
    fmadds  f30, f27, f3, f30
    fmadds  f31, f22, f1, f31
    fmadds  f31, f25, f2, f31
    fmadds  f31, f28, f3, f31
    stfs    f29, 0(r17)
    stfs    f30, 4(r17)
    stfs    f31, 8(r17)
    addi    r18, r18, 20
    addi    r17, r17, 12
    bdnz    .L_149CC
    bl      mtx_pop
    pop     r18
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Returns the sound of a blow, out of four for each material (blow_sounds): r4 is 0 or 1 for a
# blocked blow, 2 or 3 for another, weak or strong. The material comes from the type of the blow
# r5 (blow_materials; the types 13, 5 and 6 can become 43, by bits 0 and 1 of 0x5FAC); for the
# fighters' own weapons it is 5, 7 for CHARLIE, 6 for PICKY and 3 for all but RAXEL, and against
# KUHN always 8.
func    get_hit_sound
    enter
    stw     r4, 4(r1)
    stw     r5, 8(r1)
    stw     r6, 0xC(r1)
    lwz     r3, 0x5FAC(r14)
    btst    r3, 0
    beq     .L_14A98
    cmpwi   r5, 13
    beq     .L_14A94
    btst    r3, 1
    bne     .L_14A8C
    cmpwi   r5, 6
    beq     .L_14A94
    b       .L_14A98
.L_14A8C:
    cmpwi   r5, 5
    bne     .L_14A98
.L_14A94:
    li      r5, 43
.L_14A98:
    addis   r2, r5, blow_materials@ha
    addi    r2, r2, blow_materials@l
    lbz     r3, 0(r2)
    cmpwi   r3, 5
    bne     .L_14ADC
    lbz     r6, 0xB8(r14)
    cmpwi   r6, 2                           # RAXEL
    cmpwi   cr1, r6, 7                      # PICKY
    cmpwi   cr2, r6, 10                     # CHARLIE
    beq     .L_14ADC
    beq     cr1, .L_14AD8
    beq     cr2, .L_14AD0
    li      r3, 3
    b       .L_14ADC
.L_14AD0:
    li      r3, 7
    b       .L_14ADC
.L_14AD8:
    li      r3, 6
.L_14ADC:
    lbz     r6, 0xB8(r15)
    cmpwi   r6, 12                          # KUHN
    cmpwi   cr1, r6, 13                     # KUHN
    beq     .L_14AF0
    bne     cr1, .L_14AF4
.L_14AF0:
    li      r3, 8
.L_14AF4:
    slwi    r3, r3, 2
    add     r4, r4, r3
    slwi    r2, r4, 2
    addis   r2, r2, blow_sounds@ha
    addi    r2, r2, blow_sounds@l
    lwz     r3, 0(r2)
    lwz     r6, 0xC(r1)
    lwz     r5, 8(r1)
    lwz     r4, 4(r1)
    return

# Moves a rigid body r4 by a frame, such as a piece of the broken fence. r3 = the pushes it gets
# (body_add_pushes). They and the constant parts at 0x6C and 0x78 change its speed (0x4C) and its
# turning (0x40); the speed is then added to its place (0x34), and its matrix (0x10) is turned
# about the axis of the turning, by its length.
func    body_move
    enter
    stw     r30, 4(r1)
    stw     r31, 8(r1)
    pushf   f12
    push    r3, r4
    bl      mtx_push
    pop     r3, r4
    addi    r31, r4, 0
    bl      body_add_pushes
    lfs     f26, 0x6C(r31)
    lfs     f27, 0x70(r31)
    lfs     f28, 0x74(r31)
    lfs     f29, 0x78(r31)
    lfs     f30, 0x7C(r31)
    lfs     f31, 0x80(r31)
    fadds   f4, f4, f29
    fadds   f5, f5, f30
    fadds   f6, f6, f31
    fadds   f1, f1, f26
    fadds   f2, f2, f27
    fadds   f3, f3, f28
    lfs     f29, 0x34(r31)
    lfs     f30, 0x38(r31)
    lfs     f31, 0x3C(r31)
    lfs     f20, 0x40(r31)
    lfs     f21, 0x44(r31)
    lfs     f22, 0x48(r31)
    lfs     f23, 0x4C(r31)
    lfs     f24, 0x50(r31)
    lfs     f25, 0x54(r31)
    fadds   f23, f23, f1
    fadds   f24, f24, f2
    fadds   f25, f25, f3
    fadds   f29, f29, f23
    fadds   f30, f30, f24
    fadds   f31, f31, f25
    fadds   f20, f20, f4
    fadds   f21, f21, f5
    fadds   f22, f22, f6
    stfs    f23, 0x4C(r31)
    stfs    f24, 0x50(r31)
    stfs    f25, 0x54(r31)
    stfs    f20, 0x40(r31)
    stfs    f21, 0x44(r31)
    stfs    f22, 0x48(r31)
    stfs    f29, 0x34(r31)
    stfs    f30, 0x38(r31)
    stfs    f31, 0x3C(r31)
    lfs     f1, FLT_0(0)
    fmuls   f12, f20, f20
    fmadds  f12, f21, f21, f12
    fmadds  f12, f22, f22, f12
    fcmpu   cr0, f12, f1
    ble     .L_14C4C
    fmr     f1, f12
    bl      rsqrt_fast
    fmr     f4, f1
    fmuls   f1, f4, f20
    fmuls   f2, f4, f21
    fmuls   f3, f4, f22
    fmuls   f4, f4, f12
    addi    r3, r31, 16
    bl      mtx_load_rot
    bl      body_turn_matrix
    addi    r3, r31, 16
    bl      mtx_store_rot
.L_14C4C:
    push    r3, r4
    bl      mtx_pop
    pop     r3, r4
    popf    f12
    lwz     r31, 8(r1)
    lwz     r30, 4(r1)
    return

# Adds up the pushes on the rigid body r4. The list at r3 has their number and for each the push
# and the point where it acts, in the body's own directions. Returns the change of the speed in f1
# to f3 (sum times 1 / mass, 0x0, turned into the world, and the fall at 0x58) and of the turning
# in f4 to f6 (by the moments of inertia, 0x4 to 0xC).
func    body_add_pushes
    push    r30, r31
    mflr    r0
    stw     r0, 8(r1)
    pushf   f12, f13, f14
    addi    r30, r3, 0
    addi    r31, r4, 0
    lfs     f1, FLT_0(0)
    lwz     r10, 0(r30)
    fmr     f12, f1
    fmr     f13, f1
    fmr     f14, f1
    fmr     f29, f1
    fmr     f30, f1
    fmr     f31, f1
    cmpwi   r10, 0
    beq     .L_14D88
    addi    r30, r30, 0
.L_14CE0:
    lfsu    f1, 4(r30)
    lfsu    f2, 4(r30)
    lfsu    f3, 4(r30)
    lfsu    f4, 4(r30)
    lfsu    f5, 4(r30)
    lfsu    f6, 4(r30)
    addic.  r10, r10, -1
    fadds   f12, f12, f1
    fadds   f13, f13, f2
    fadds   f14, f14, f3
    fmuls   f7, f2, f6
    fmuls   f8, f3, f4
    fmuls   f9, f1, f5
    fmsubs  f7, f5, f3, f7
    fmsubs  f8, f6, f1, f8
    fmsubs  f9, f4, f2, f9
    fadds   f29, f29, f7
    fadds   f30, f30, f8
    fadds   f31, f31, f9
    bgt-    .L_14CE0
    lfs     f1, 0(r31)
    lfs     f2, 4(r31)
    lfs     f3, 8(r31)
    lfs     f4, 0xC(r31)
    fmuls   f2, f1, f2
    fmuls   f3, f1, f3
    fmuls   f4, f1, f4
    fmuls   f12, f1, f12
    fmuls   f13, f1, f13
    fmuls   f14, f1, f14
    fmuls   f29, f29, f2
    fmuls   f30, f30, f3
    fmuls   f31, f31, f4
    addi    r3, r31, 16
    bl      mtx_load_rot
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_mul_vec
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
.L_14D88:
    lfs     f1, 0x58(r31)
    lfs     f2, 0x5C(r31)
    lfs     f3, 0x60(r31)
    fadds   f1, f1, f12
    fadds   f2, f2, f13
    fadds   f3, f3, f14
    fmr     f4, f29
    fmr     f5, f30
    fmr     f6, f31
    popf    f12, f13, f14
    lwz     r0, 8(r1)
    mtlr    r0
    pop     r30, r31
    blr

# Works out the push that the rigid body r3 gets when its point r4 strikes something whose surface
# has the direction r5. Away from the surface it is 1 + the bounce (0x64) times what stops the
# point; along the surface it is what stops it sliding, but at most the friction (0x68) times the
# other part. Returns it in f1 to f3, in the body's own directions; 0 if the point is already on
# its way out.
func    body_bounce
    pushm   16
    addi    r1, r1, -32
    stfs    f12, 0(r1)
    stfs    f13, 4(r1)
    stfs    f14, 8(r1)
    stfs    f15, 0xC(r1)
    stfs    f16, 0x10(r1)
    stfs    f17, 0x14(r1)
    stfs    f18, 0x18(r1)
    stfs    f19, 0x1C(r1)
    enter
    push    r3, r4
    bl      mtx_push
    pop     r3, r4
    mr      r0, r1
    addi    r30, r1, -108
    rlwinm  r30, r30, 0, 0xFFFFFFF0
    addi    r1, r30, -16
    stw     r0, 0(r1)
    lfs     f18, FLT_1(0)
    addi    r31, r3, 0
    addi    r28, r4, 0
    addi    r29, r5, 0
    fsubs   f19, f18, f18
    li      r10, 0
    stw     r10, 0(r30)
    stw     r10, 4(r30)
    stw     r10, 8(r30)
    lwz     r6, 0(r4)
    lwz     r7, 4(r4)
    lwz     r8, 8(r4)
    stw     r6, 0xC(r30)
    stw     r7, 0x10(r30)
    stw     r8, 0x14(r30)
    lwz     r6, 0(r5)
    lwz     r7, 4(r5)
    lwz     r8, 8(r5)
    stw     r6, 0x30(r30)
    stw     r7, 0x34(r30)
    stw     r8, 0x38(r30)
    lfs     f1, 0xC(r30)
    lfs     f2, 0x10(r30)
    lfs     f3, 0x14(r30)
    addi    r3, r31, 0
    bl      body_point_speed
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    addi    r3, r31, 16
    bl      mtx_load_rot
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_unmul_vec
    fmr     f12, f1
    fmr     f13, f2
    fmr     f14, f3
    addi    r3, r31, 0
    addi    r4, r30, 0
    bl      body_push_matrix
    fmr     f1, f19
    fmr     f2, f19
    fmr     f3, f19
    fmr     f4, f12
    fmr     f5, f13
    fmr     f6, f14
    addi    r3, r30, 0
    bl      solve_3x3
    fmr     f15, f1
    fmr     f16, f2
    fmr     f17, f3
    lfs     f20, 0x30(r30)
    lfs     f21, 0x34(r30)
    lfs     f22, 0x38(r30)
    fmuls   f23, f20, f15
    fmadds  f23, f21, f16, f23
    fmadds  f23, f22, f17, f23
    fcmpu   cr0, f23, f19
    ble     .L_14FE8
    fmuls   f1, f15, f15
    fmadds  f1, f16, f16, f1
    fmadds  f1, f17, f17, f1
    fcmpu   cr0, f1, f19
    ble     .L_14FE8
    fmuls   f29, f23, f20
    fmuls   f30, f23, f21
    fmuls   f31, f23, f22
    fsubs   f29, f15, f29
    fsubs   f30, f16, f30
    fsubs   f31, f17, f31
    fmuls   f25, f29, f29
    fmadds  f25, f30, f30, f25
    fmadds  f25, f31, f31, f25
    fmr     f1, f25
    bl      sqrt_fast
    fmr     f25, f1
    fdivs   f26, f25, f23
    lfs     f28, 0x64(r31)
    fadds   f28, f28, f18
    fdivs   f26, f26, f28
    lfs     f27, 0x68(r31)
    fcmpu   cr0, f27, f26
    bge     .L_14F90
    fmr     f26, f27
.L_14F90:
    fcmpu   cr0, f25, f19
    bgt     .L_14FA0
    fmr     f26, f19
    b       .L_14FA4
.L_14FA0:
    fdivs   f26, f26, f25
.L_14FA4:
    fmadds  f29, f26, f29, f20
    fmadds  f30, f26, f30, f21
    fmadds  f31, f26, f31, f22
    fmuls   f1, f29, f20
    fmadds  f1, f30, f21, f1
    fmadds  f1, f31, f22, f1
    fmuls   f2, f15, f20
    fmadds  f2, f16, f21, f2
    fmadds  f2, f17, f22, f2
    fdivs   f3, f2, f1
    fabs    f3, f3
    lfs     f28, 0x64(r31)
    fmadds  f3, f28, f3, f3
    fmuls   f1, f3, f29
    fmuls   f2, f3, f30
    fmuls   f3, f3, f31
    b       .L_14FF4
.L_14FE8:
    fmr     f1, f19
    fmr     f2, f19
    fmr     f3, f19
.L_14FF4:
    lwz     r1, 0(r1)
    push    r3, r4
    bl      mtx_pop
    pop     r3, r4
    leave
    lfs     f12, 0(r1)
    lfs     f13, 4(r1)
    lfs     f14, 8(r1)
    lfs     f15, 0xC(r1)
    lfs     f16, 0x10(r1)
    lfs     f17, 0x14(r1)
    lfs     f18, 0x18(r1)
    lfs     f19, 0x1C(r1)
    addi    r1, r1, 32
    popm    16
    blr

# Returns in f1 to f3 how fast the point f1 to f3 of the rigid body r3 moves in the world: its
# turning (0x40) about the body's middle, by the matrix, and its speed (0x4C).
func    body_point_speed
    enter
    push    r3, r4
    bl      mtx_push
    pop     r3, r4
    lfs     f7, 0x40(r3)
    lfs     f8, 0x44(r3)
    lfs     f9, 0x48(r3)
    lfs     f29, 0x4C(r3)
    lfs     f30, 0x50(r3)
    lfs     f31, 0x54(r3)
    addi    r3, r3, 16
    bl      mtx_load_rot
    fmuls   f4, f2, f9
    fmuls   f5, f3, f7
    fmuls   f6, f1, f8
    fmsubs  f4, f8, f3, f4
    fmsubs  f5, f9, f1, f5
    fmsubs  f6, f7, f2, f6
    fmr     f1, f4
    fmr     f2, f5
    fmr     f3, f6
    bl      mtx_mul_point
    push    r3, r4
    bl      mtx_pop
    pop     r3, r4
    return

# Returns in f1 to f3 how fast the point r3 of the rigid body r4 moves because the body turns
# (0x40), in the body's own directions. Nothing calls it.
func    body_point_turn_speed
    lfs     f4, 0x40(r4)
    lfs     f5, 0x44(r4)
    lfs     f6, 0x48(r4)
    lfs     f7, 0(r3)
    lfs     f8, 4(r3)
    lfs     f9, 8(r3)
    fmuls   f1, f8, f6
    fmuls   f2, f9, f4
    fmuls   f3, f7, f5
    fmsubs  f1, f5, f9, f1
    fmsubs  f2, f6, f7, f2
    fmsubs  f3, f4, f8, f3
    blr

# Works out how a push at a point of the rigid body r3 changes the speed of that point: a 3x3
# matrix, made from 1 / mass and the moments of inertia (0x0 to 0xC of the body) and the point
# (0xC of r4). It goes to 0x48 of r4.
func    body_push_matrix
    addi    r1, r1, -32
    stfs    f12, 0(r1)
    stfs    f13, 4(r1)
    stfs    f14, 8(r1)
    stfs    f15, 0xC(r1)
    stfs    f16, 0x10(r1)
    stfs    f17, 0x14(r1)
    stfs    f18, 0x18(r1)
    stfs    f19, 0x1C(r1)
    lfs     f19, FLT_0(0)
    lfs     f12, 0(r3)
    lfs     f13, 4(r3)
    lfs     f14, 8(r3)
    lfs     f15, 0xC(r3)
    lfs     f16, 0xC(r4)
    lfs     f17, 0x10(r4)
    lfs     f18, 0x14(r4)
    fmuls   f13, f12, f13
    fmuls   f14, f12, f14
    fmuls   f15, f12, f15
    fmuls   f2, f18, f14
    fnmsubs f3, f17, f15, f19
    fmuls   f7, f17, f3
    fmuls   f5, f18, f19
    fmuls   f6, f16, f2
    fmsubs  f7, f2, f18, f7
    fmsubs  f5, f3, f16, f5
    fmsubs  f6, f19, f17, f6
    stfs    f5, 0x4C(r4)
    stfs    f6, 0x50(r4)
    fnmsubs f1, f18, f13, f19
    fmuls   f3, f16, f15
    fmuls   f4, f17, f3
    fmuls   f8, f18, f1
    fmuls   f6, f16, f19
    fmsubs  f4, f19, f18, f4
    fmsubs  f8, f3, f16, f8
    fmsubs  f6, f1, f17, f6
    stfs    f4, 0x54(r4)
    stfs    f6, 0x5C(r4)
    fmuls   f1, f17, f13
    fnmsubs f2, f16, f14, f19
    fmuls   f4, f17, f19
    fmuls   f5, f18, f1
    fmuls   f9, f16, f2
    fmsubs  f4, f2, f18, f4
    fmsubs  f5, f19, f16, f5
    fmsubs  f9, f1, f17, f9
    stfs    f4, 0x60(r4)
    stfs    f5, 0x64(r4)
    fadds   f7, f7, f12
    fadds   f8, f8, f12
    fadds   f9, f9, f12
    stfs    f7, 0x48(r4)
    stfs    f8, 0x58(r4)
    stfs    f9, 0x68(r4)
    lfs     f12, 0(r1)
    lfs     f13, 4(r1)
    lfs     f14, 8(r1)
    lfs     f15, 0xC(r1)
    lfs     f16, 0x10(r1)
    lfs     f17, 0x14(r1)
    lfs     f18, 0x18(r1)
    lfs     f19, 0x1C(r1)
    addi    r1, r1, 32
    blr

# Meant to solve three equations: which vector does the 3x3 matrix at 0x48 of r3 turn into f1 to
# f3 less f4 to f6? It does so with determinants (Cramer's rule), but by a slip one product in
# each takes a wrong number, so that the answer f1 to f3 is only right for simple matrices.
# body_bounce gets the push from it that a point needs to stop.
func    solve_3x3
    pushf   f12, f13, f14, f15
    lfs     f20, 0x48(r3)
    lfs     f21, 0x4C(r3)
    lfs     f22, 0x50(r3)
    lfs     f23, 0x54(r3)
    lfs     f24, 0x58(r3)
    lfs     f25, 0x5C(r3)
    lfs     f26, 0x60(r3)
    lfs     f27, 0x64(r3)
    lfs     f28, 0x68(r3)
    fsubs   f12, f1, f4
    fsubs   f13, f2, f5
    fsubs   f14, f3, f6
    fmuls   f15, f25, f27
    fmuls   f4, f21, f28
    fmuls   f5, f21, f24
    fmsubs  f15, f24, f28, f15
    fmsubs  f4, f27, f22, f4
    fmsubs  f5, f21, f25, f5
    fmuls   f15, f20, f15
    fmadds  f15, f23, f4, f15
    fmadds  f15, f26, f5, f15
    fres    f15, f15
    fmuls   f1, f25, f27
    fmuls   f4, f21, f28
    fmuls   f5, f21, f24
    fmsubs  f1, f24, f28, f1
    fmsubs  f4, f27, f22, f4
    fmsubs  f5, f21, f25, f5
    fmuls   f1, f12, f1
    fmadds  f1, f13, f4, f1
    fmadds  f1, f14, f5, f1
    fmuls   f2, f25, f14
    fmuls   f4, f12, f28
    fmuls   f5, f12, f13
    fmsubs  f2, f13, f28, f2
    fmsubs  f4, f14, f22, f4
    fmsubs  f5, f12, f25, f5
    fmuls   f2, f20, f2
    fmadds  f2, f23, f4, f2
    fmadds  f2, f26, f5, f2
    fmuls   f3, f13, f27
    fmuls   f4, f21, f14
    fmuls   f5, f21, f24
    fmsubs  f3, f24, f14, f3
    fmsubs  f4, f27, f12, f4
    fmsubs  f5, f21, f13, f5
    fmuls   f3, f20, f3
    fmadds  f3, f23, f4, f3
    fmadds  f3, f26, f5, f3
    fmuls   f1, f15, f1
    fmuls   f2, f15, f2
    fmuls   f3, f15, f3
    popf    f12, f13, f14, f15
    blr

# Tests the corners r5 of the rigid body r3 against a surface r4: its direction, a point on it,
# and a second point that says how far corners may sink in. Returns a bit in r3 for each corner
# behind the surface, from bit 31 on, and moves the body out as far as its deepest corner is
# behind the second point.
func    body_hits_surface
    pushm   16
    pushf   f18, f19
    enter
    push    r3, r4
    bl      mtx_push
    pop     r3, r4
    addi    r31, r3, 0
    addi    r30, r4, 0
    addi    r29, r5, 0
    lwz     r27, 0(r29)
    andi.   r27, r27, 0xFF
    mulli   r3, r27, 12
    addi    r3, r3, 4
    mr      r0, r1
    subf    r28, r3, r1
    rlwinm  r28, r28, 0, 0xFFFFFFF0
    addi    r1, r28, -16
    stw     r0, 0(r1)
    addi    r3, r31, 0
    addi    r4, r29, 0
    addi    r5, r28, 0
    bl      body_corners_to_world
    lfs     f19, FLT_0(0)
    addi    r27, r27, -1
    fmr     f18, f19
    li      r24, 0
    li      r25, 0
    lis     r23, 0x8000
    lfs     f20, 0(r30)
    lfs     f21, 4(r30)
    lfs     f22, 8(r30)
    lfs     f23, 0xC(r30)
    lfs     f24, 0x10(r30)
    lfs     f25, 0x14(r30)
    lfs     f26, 0x18(r30)
    lfs     f27, 0x1C(r30)
    lfs     f28, 0x20(r30)
    addi    r26, r28, 0
.L_153E0:
    lfsu    f1, 4(r26)
    lfsu    f2, 4(r26)
    lfsu    f3, 4(r26)
    fsubs   f4, f1, f23
    fsubs   f5, f2, f24
    fsubs   f6, f3, f25
    fsubs   f7, f1, f26
    fsubs   f8, f2, f27
    fsubs   f9, f3, f28
    fmuls   f11, f4, f20
    fmadds  f11, f5, f21, f11
    fmadds  f11, f6, f22, f11
    fmuls   f10, f7, f20
    fmadds  f10, f8, f21, f10
    fmadds  f10, f9, f22, f10
    fcmpu   cr0, f11, f19
    fcmpu   cr1, f10, f18
    mfcr    r3
    rlwinm  r3, r3, 0, 0x80000000
    srw     r3, r3, r24
    or      r25, r25, r3
    bge     cr1, .L_1543C
    fmr     f18, f10
.L_1543C:
    cmpw    r27, r24
    addi    r24, r24, 1
    bgt-    .L_153E0
    fabs    f18, f18
    lfs     f1, 0x34(r31)
    lfs     f2, 0x38(r31)
    lfs     f3, 0x3C(r31)
    fmadds  f1, f20, f18, f1
    fmadds  f2, f21, f18, f2
    fmadds  f3, f22, f18, f3
    stfs    f1, 0x34(r31)
    stfs    f2, 0x38(r31)
    stfs    f3, 0x3C(r31)
    addi    r3, r25, 0
    lwz     r1, 0(r1)
    push    r3, r4
    bl      mtx_pop
    pop     r3, r4
    leave
    popf    f18, f19
    popm    16
    blr

# Works out the point in which the rigid body r3 touches a surface with the direction r4: the mean
# of the corners r5 which have their bit in r6 (from body_hits_surface) and lie on that side of
# the body's middle, with the more weight the further they stick out. Returns it in f1 to f3, in
# the body's own directions, and 1 in r3, or 0 if there is none.
func    body_contact_point
    enter
    pushf   f19
    pushm   16
    push    r3, r4
    bl      mtx_push
    pop     r3, r4
    lfs     f19, FLT_0(0)
    addi    r31, r3, 0
    addi    r30, r4, 0
    addi    r29, r5, 0
    addi    r28, r6, 0
    lwz     r22, 0(r29)
    andi.   r22, r22, 0xFF
    mulli   r3, r22, 8
    addi    r3, r3, 12
    mr      r0, r1
    subf    r27, r3, r1
    rlwinm  r27, r27, 0, 0xFFFFFFF0
    addi    r1, r27, -16
    stw     r0, 0(r1)
    addi    r3, r31, 16
    bl      mtx_load_rot
    lfs     f1, 0(r30)
    lfs     f2, 4(r30)
    lfs     f3, 8(r30)
    bl      mtx_unmul_vec
    addi    r26, r29, 0
    addi    r25, r27, 8
    fmr     f8, f19
    li      r23, 0
    li      r24, 0
.L_15554:
    rlwnm.  r0, r28, r23, 0x80000000
    lfsu    f4, 4(r26)
    lfsu    f5, 4(r26)
    lfsu    f6, 4(r26)
    beq     .L_1558C
    fmuls   f7, f1, f4
    fmadds  f7, f2, f5, f7
    fmadds  f7, f3, f6, f7
    fcmpu   cr0, f7, f19
    bge     .L_1558C
    fadds   f8, f8, f7
    stwu    r23, 4(r25)
    stfsu   f7, 4(r25)
    addi    r24, r24, 1
.L_1558C:
    addi    r23, r23, 1
    addic.  r22, r22, -1
    bne-    .L_15554
    cmpwi   r24, 0
    beq     .L_155F8
    fres    f8, f8
    fmr     f5, f19
    fmr     f6, f19
    fmr     f7, f19
    addi    r25, r27, 8
.L_155B4:
    lwzu    r3, 4(r25)
    lfsu    f1, 4(r25)
    mulli   r3, r3, 12
    addi    r3, r3, 4
    lfsux   f2, r3, r29
    lfs     f3, 4(r3)
    lfs     f4, 8(r3)
    fmadds  f5, f1, f2, f5
    fmadds  f6, f1, f3, f6
    fmadds  f7, f1, f4, f7
    addic.  r24, r24, -1
    bne-    .L_155B4
    fmuls   f1, f8, f5
    fmuls   f2, f8, f6
    fmuls   f3, f8, f7
    li      r3, 1
    b       .L_155FC
.L_155F8:
    li      r3, 0
.L_155FC:
    lwz     r1, 0(r1)
    push    r3, r4
    bl      mtx_pop
    pop     r3, r4
    popm    16
    popf    f19
    return

# Works out where the corners r4 of the rigid body r3 are in the world: their number is in the low
# byte of the first word, then come three floats for each. The result goes to r5 in the same form.
func    body_corners_to_world
    push    r29, r30
    mflr    r0
    stw     r0, 8(r1)
    addi    r29, r4, 0
    addi    r30, r5, 0
    addi    r3, r3, 16
    bl      mtx_load
    lwz     r10, 0(r29)
    andi.   r10, r10, 0xFF
    stw     r10, 0(r30)
    addi    r29, r29, 0
    addi    r30, r30, 0
.L_15674:
    lfsu    f1, 4(r29)
    lfsu    f2, 4(r29)
    lfsu    f3, 4(r29)
    bl      mtx_mul_point
    addic.  r10, r10, -1
    stfsu   f1, 4(r30)
    stfsu   f2, 4(r30)
    stfsu   f3, 4(r30)
    bgt-    .L_15674
    lwz     r0, 8(r1)
    mtlr    r0
    pop     r29, r30
    blr

# Draws model r4 as the rigid body r3: with its matrix (0x10), moved by f1 to f3. Nothing calls
# it.
func    body_draw
    pushf   f12, f13, f14
    enter
    stw     r31, 4(r1)
    stw     r30, 8(r1)
    fmr     f12, f1
    addi    r31, r3, 0
    fmr     f13, f2
    addi    r30, r4, 0
    fmr     f14, f3
    addi    r3, r31, 16
    bl      mtx_load
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    addi    r3, r30, 0
    bl      pmg_draw_model
    lwz     r30, 8(r1)
    lwz     r31, 4(r1)
    leave
    popf    f12, f13, f14
    blr

# Sets the moments of inertia (0x4 to 0xC, as 1 / x) of the rigid body r3 to those of a box with
# the edges f1, f2 and f3, for the mass 1: 12 / the sum of the squares of the other two. Nothing
# calls it.
func    body_set_box
    getf    f7, body_set_box_12             # 12.0
    fmuls   f4, f1, f1
    fmuls   f5, f2, f2
    fmuls   f6, f3, f3
    fadds   f1, f5, f6
    fadds   f2, f6, f4
    fadds   f3, f4, f5
    fdivs   f1, f7, f1
    fdivs   f2, f7, f2
    fdivs   f3, f7, f3
    stfs    f1, 4(r3)
    stfs    f2, 8(r3)
    stfs    f3, 0xC(r3)
    blr

# Turns the current matrix by the angle f4 about the axis f1 to f3, which has the length 1. Its
# place stays the same.
func    body_turn_matrix
    pushf   f29, f30, f31
    mflr    r7
    fmr     f29, f1
    fmr     f30, f2
    fmr     f31, f3
    fmr     f1, f4
    bl      sincos_float
    mtlr    r7
    frsp    f1, f1
    frsp    f2, f2
    fmr     f4, f29
    fmr     f5, f30
    fmr     f6, f31
    fmuls   f29, f29, f29
    fmuls   f30, f30, f30
    fmuls   f31, f31, f31
    fnmsubs f3, f2, f29, f2
    fnmsubs f7, f2, f30, f2
    fnmsubs f8, f2, f31, f2
    fadds   f3, f3, f29
    fadds   f7, f7, f30
    fadds   f8, f8, f31
    fmuls   f29, f4, f5
    fmuls   f30, f5, f6
    fmuls   f31, f6, f4
    fnmsubs f29, f2, f29, f29
    fnmsubs f30, f2, f30, f30
    fnmsubs f31, f2, f31, f31
    fmadds  f2, f6, f1, f29
    fnmsubs f6, f6, f1, f29
    fmadds  f29, f5, f1, f31
    fnmsubs f5, f5, f1, f31
    fmadds  f31, f4, f1, f30
    fnmsubs f4, f4, f1, f30
    fmr     f9, f20
    fmr     f10, f23
    fmr     f11, f26
    fmuls   f20, f9, f3
    fmuls   f23, f9, f6
    fmuls   f26, f9, f29
    fmr     f9, f21
    fmadds  f20, f10, f2, f20
    fmadds  f23, f10, f7, f23
    fmadds  f26, f10, f4, f26
    fmr     f10, f24
    fmadds  f20, f11, f5, f20
    fmadds  f23, f11, f31, f23
    fmadds  f26, f11, f8, f26
    fmr     f11, f27
    fmuls   f21, f9, f3
    fmuls   f24, f9, f6
    fmuls   f27, f9, f29
    fmr     f9, f22
    fmadds  f21, f10, f2, f21
    fmadds  f24, f10, f7, f24
    fmadds  f27, f10, f4, f27
    fmr     f10, f25
    fmadds  f21, f11, f5, f21
    fmadds  f24, f11, f31, f24
    fmadds  f27, f11, f8, f27
    fmr     f11, f28
    fmuls   f22, f9, f3
    fmuls   f25, f9, f6
    fmuls   f28, f9, f29
    fmadds  f22, f10, f2, f22
    fmadds  f25, f10, f7, f25
    fmadds  f28, f10, f4, f28
    fmadds  f22, f11, f5, f22
    fmadds  f25, f11, f31, f25
    fmadds  f28, f11, f8, f28
    popf    f29, f30, f31
    blr

# Does nothing but save some registers and bring them back.
func    hit_empty
    enter
    stw     r31, 4(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    mr      r31, r3
    mr      r3, r31
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r31, 4(r1)
    return

# Leaves the matrix, the place and the speeds of the rigid body r3 (0x10 to 0x57) on the stack,
# which is 0x50 bytes lower afterwards. Nothing calls it.
func    body_save_on_stack
    lwz     r4, 0x10(r3)
    lwz     r5, 0x14(r3)
    lwz     r6, 0x18(r3)
    lwz     r7, 0x1C(r3)
    lwz     r8, 0x20(r3)
    lwz     r9, 0x24(r3)
    lwz     r10, 0x28(r3)
    stwu    r4, -0x50(r1)
    stw     r5, 4(r1)
    stw     r6, 8(r1)
    stw     r7, 0xC(r1)
    stw     r8, 0x10(r1)
    stw     r9, 0x14(r1)
    stw     r10, 0x18(r1)
    lwz     r4, 0x2C(r3)
    lwz     r5, 0x30(r3)
    lwz     r6, 0x34(r3)
    lwz     r7, 0x38(r3)
    lwz     r8, 0x3C(r3)
    lwz     r9, 0x40(r3)
    lwz     r10, 0x44(r3)
    stw     r4, 0x1C(r1)
    stw     r5, 0x20(r1)
    stw     r6, 0x24(r1)
    stw     r7, 0x28(r1)
    stw     r8, 0x2C(r1)
    stw     r9, 0x30(r1)
    stw     r10, 0x34(r1)
    lwz     r4, 0x48(r3)
    lwz     r5, 0x4C(r3)
    lwz     r6, 0x50(r3)
    lwz     r7, 0x54(r3)
    stw     r4, 0x38(r1)
    stw     r5, 0x3C(r1)
    stw     r6, 0x40(r1)
    stw     r7, 0x44(r1)
    blr

# Takes the matrix, the place and the speeds of the rigid body r3 from the stack again
# (body_save_on_stack). Nothing calls it.
func    body_load_from_stack
    lwz     r4, 0(r1)
    lwz     r5, 4(r1)
    lwz     r6, 8(r1)
    lwz     r7, 0xC(r1)
    lwz     r8, 0x10(r1)
    lwz     r9, 0x14(r1)
    lwz     r10, 0x18(r1)
    stw     r4, 0x10(r3)
    stw     r5, 0x14(r3)
    stw     r6, 0x18(r3)
    stw     r7, 0x1C(r3)
    stw     r8, 0x20(r3)
    stw     r9, 0x24(r3)
    stw     r10, 0x28(r3)
    lwz     r4, 0x1C(r1)
    lwz     r5, 0x20(r1)
    lwz     r6, 0x24(r1)
    lwz     r7, 0x28(r1)
    lwz     r8, 0x2C(r1)
    lwz     r9, 0x30(r1)
    lwz     r10, 0x34(r1)
    stw     r4, 0x2C(r3)
    stw     r5, 0x30(r3)
    stw     r6, 0x34(r3)
    stw     r7, 0x38(r3)
    stw     r8, 0x3C(r3)
    stw     r9, 0x40(r3)
    stw     r10, 0x44(r3)
    lwz     r4, 0x38(r1)
    lwz     r5, 0x3C(r1)
    lwz     r6, 0x40(r1)
    lwz     r7, 0x44(r1)
    stw     r4, 0x48(r3)
    stw     r5, 0x4C(r3)
    stw     r6, 0x50(r3)
    stw     r7, 0x54(r3)
    addi    r1, r1, 80
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   apply_attack_hit_0_033333335
    .float  0.033333335

entry   apply_attack_hit_30
    .float  30.0

entry   blow_push_weight
    .float  0.2

entry   blow_push_weight_base
    .float  17.5

entry   reaction_low_y
    .float  0.4

entry   reaction_low_y_back
    .float  0.6

entry   body_set_box_12
    .float  12.0
