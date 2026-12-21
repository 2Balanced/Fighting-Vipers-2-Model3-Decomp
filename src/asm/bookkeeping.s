/* FUNC 0x20CD0 0x970 */
# Book-keeping
#
# What the board keeps when it is switched off. The battery RAM holds four blocks: the settings of
# the game, the book-keeping record, the rankings and the numbers of the page VS DIAGRAM. They are
# loaded at the start of the program and saved when something in them changes; if the record
# doesn't begin as it should, everything gets the values of the first start
# (src/data/variables.s). The rest of the file has nothing to do with that: three small models for
# windows and tests, the test button, the sounds of fighters and stages, some of them noted for
# the replay, and the number in the sound test.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing. game_main, the start of the program, calls it.
func    bookkeep_empty
    blr

# Does nothing. Nothing calls it.
func    bookkeep_empty2
    blr

# Loads the book-keeping record (bookkeep) from the battery RAM, offset 0x1000.
func    bookkeep_load_record
    enter
    addr    r3, bookkeep
    addr    r4, BATTERY_RAM+0x1000
    li      r5, 0x644
    srwi    r5, r5, 1
    bl      copy_words_to_halves
    return

# Loads the rankings (time_ranking) from the battery RAM, offset 0x2000.
func    bookkeep_load_rankings
    enter
    addr    r3, time_ranking
    addr    r4, BATTERY_RAM+0x2000
    li      r5, 376
    srwi    r5, r5, 1
    bl      copy_words_to_halves
    return

# Loads the numbers of the page VS DIAGRAM, how often each fighter has met each other one and with
# what result (vs_diagram), from the battery RAM, offset 0x3000.
func    bookkeep_load_vs_diagram
    enter
    addr    r3, vs_diagram
    addr    r4, BATTERY_RAM+0x3000
    li      r5, 0xD40
    srwi    r5, r5, 1
    bl      copy_words_to_halves
    return

# Loads the settings of the game (bookkeep_assignment) from the start of the battery RAM.
func    load_bookkeep_assignment
    enter
    addr    r3, bookkeep_assignment
    lis     r4, 0xFE0C
    li      r5, 60
    srwi    r5, r5, 1
    bl      copy_words_to_halves
    return

# Saves the book-keeping record in the battery RAM.
func    bookkeep_save_record
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    stw     r5, 0xC(r1)
    addr    r3, BATTERY_RAM+0x1000
    addr    r4, bookkeep
    li      r5, 0x644
    srwi    r5, r5, 1
    bl      copy_halves_to_words
    lwz     r5, 0xC(r1)
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    return

# Saves the rankings in the battery RAM.
func    bookkeep_save_rankings
    enter
    stw     r3, 4(r1)
    stw     r4, 8(r1)
    stw     r5, 0xC(r1)
    addr    r3, BATTERY_RAM+0x2000
    addr    r4, time_ranking
    li      r5, 376
    srwi    r5, r5, 1
    bl      copy_halves_to_words
    lwz     r5, 0xC(r1)
    lwz     r4, 8(r1)
    lwz     r3, 4(r1)
    return

# Saves the numbers of the page VS DIAGRAM in the battery RAM.
func    bookkeep_save_vs_diagram
    enter
    addr    r3, BATTERY_RAM+0x3000
    addr    r4, vs_diagram
    li      r5, 0xD40
    srwi    r5, r5, 1
    bl      copy_halves_to_words
    return

# Saves the settings of the game in the battery RAM.
func    save_bookkeep_assignment
    enter
    lis     r3, 0xFE0C
    addr    r4, bookkeep_assignment
    li      r5, 60
    srwi    r5, r5, 1
    bl      copy_halves_to_words
    return

# Sets the book-keeping record and the rankings to what they hold at the first start
# (default_bookkeep, default_rankings), clears the numbers of the page VS DIAGRAM, and saves all
# three.
func    init_bookkeep
    enter
    addr    r3, bookkeep
    addr    r4, default_bookkeep
    li      r5, 0x644
    srwi    r5, r5, 2
    bl      copy_word_block
    addr    r3, time_ranking
    addr    r4, default_rankings
    li      r5, 376
    srwi    r5, r5, 2
    bl      copy_word_block
    addr    r3, vs_diagram
    li      r4, 0xD40
    srwi    r4, r4, 2
    li      r5, 0
    bl      fill_word_block_bswap
    bl      bookkeep_save_record
    bl      bookkeep_save_rankings
    bl      bookkeep_save_vs_diagram
    return

# Sets the settings of the game to what they are at the first start (default_assignment) and hands
# those for the coins to the variables that use them (coin_settings_load).
func    init_bookkeep_assignment
    enter
    addr    r3, bookkeep_assignment
    addr    r4, default_assignment          # "SEGA"
    li      r5, 60
    srwi    r5, r5, 2
    bl      copy_word_block
    bl      coin_settings_load
    return

# Sets everything that is kept in the battery RAM to what it holds at the first start.
func    bookkeep_init_all
    enter
    bl      init_bookkeep
    bl      init_bookkeep_assignment
    return

# Loads everything from the battery RAM. If the book-keeping record doesn't begin with "SEGA",
# 0x8221 and 786, everything is set to what it holds at the first start and saved.
func    bookkeep_load_all
    enter
    bl      bookkeep_load_record
    bl      bookkeep_load_rankings
    bl      bookkeep_load_vs_diagram
    bl      load_bookkeep_assignment
    addr    r3, bookkeep
    lwz     r4, 0(r3)
    li32    r7, 0x53454741
    cmpw    r4, r7
    bne     .L_20FF0
    lhz     r5, 4(r3)
    li32    r8, 0x8221
    cmpw    r5, r8
    bne     .L_20FF0
    lhz     r6, 6(r3)
    cmpwi   r6, 786
    beq     .L_20FF8
.L_20FF0:
    bl      bookkeep_init_all
    bl      bookkeep_save_all
.L_20FF8:
    return

# Saves everything in the battery RAM: the book-keeping record, the rankings, the numbers of the
# page VS DIAGRAM and the settings.
func    bookkeep_save_all
    enter
    bl      bookkeep_save_record
    bl      bookkeep_save_rankings
    bl      bookkeep_save_vs_diagram
    bl      save_bookkeep_assignment
    return

# Windows TEXTURE_TEST and VROM_TEXTURE_TEST: draws a flat sheet, model 0x1204, at the place set there
# (xpos, ypos, zpos), seen without the camera.
func    draw_texture_sheet
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    bl      mtx_push
    bl      pmg_push_state
    bl      mtx_identity
    flag_on pmg_flags, 27
    flag_on pmg_flags, 25
    addr    r3, view_mtx
    bl      mtx_store
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    bl      mtx_identity
    bl      mtx_push
    getf    f12, test_model_x
    getf    f13, test_model_y
    getf    f14, test_model_z
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    li      r3, 0x1204
    bl      pmg_draw_model
    bl      mtx_pop
    bl      pmg_pop_state
    bl      mtx_pop
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Draws an arrow, model 0x1288, which shows which way the light shines, at (0, 1, 0), turned by the two
# angles vol1 and vol0. The test of the lights calls it.
func    draw_light_arrow
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    bl      pmg_push_state
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    bl      mtx_push
    bl      mtx_identity
    lfs     f1, FLT_0(0)
    lfs     f2, FLT_1(0)
    lfs     f3, FLT_0(0)
    bl      mtx_translate
    getw    r17, vol1
    rotlwi  r17, r17, 8
    addi    r3, r17, 0
    bl      mtx_rot_y
    getw    r17, vol0
    rotlwi  r17, r17, 8
    addi    r3, r17, 0
    bl      mtx_rot_x
    li      r3, 0x1288
    bl      pmg_draw_model
    bl      mtx_pop
    bl      pmg_pop_state
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Draws the three axes, model 0x12D4, at the middle of the body of the fighter demo_fighter,
# turned by the angles of the light in the film (demo_light_yang and demo_light_xang, LIGHTANG),
# and once more with the matrix demo_light_mtx.
func    draw_light_axes
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    bl      pmg_push_state
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    bl      mtx_push
    bl      mtx_identity
    getw    r3, demo_fighter
    lfs     f1, 0x94(r3)
    lfs     f2, 0x98(r3)
    lfs     f3, 0x9C(r3)
    bl      mtx_translate
    geth    r17, demo_light_yang
    addi    r3, r17, 0
    bl      mtx_rot_y
    geth    r17, demo_light_xang
    addi    r3, r17, 0
    bl      mtx_rot_x
    li      r3, 0x12D4
    bl      pmg_draw_model
    getw    r3, demo_light_mtx
    bl      mtx_load
    li      r3, 0x12D4
    bl      pmg_draw_model
    bl      mtx_pop
    bl      pmg_pop_state
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# Notes in bit 1 of game_flags that the test button was pressed; read_inputs acts on it. Debug
# switch 29 turns this off, and so does byte 0x4A of the book-keeping record outside the test
# mode.
func    check_test_button
    enter
    getw    r3, debug_switches
    btst    r3, 29
    bne     .L_21378
    getw    r5, game_flags
    getw    r6, buttons_pressed
    btst    r6, 31
    bne     .L_2133C
    btst    r6, 2
    beq     .L_21378
.L_2133C:
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_21360
    addr    r4, bookkeep
    lbz     r3, 0x4A(r4)
    cmplwi  r3, 0
    bne     .L_21378
.L_21360:
    ori     r5, r5, 0x2
    putw    r5, game_flags
    getw    r3, main_mode_mask
    andi.   r3, r3, 0xC00                   # TEST_INT, TEST_DSP
.L_21378:
    return

# Plays the sound r3 of char_sounds and notes it for the replay. KUHN has sounds of another kind
# there.
func    play_char_sound_noted
    enter
    slwi    r3, r3, 3
    addis   r3, r3, char_sounds@ha
    addi    r3, r3, char_sounds@l
    lbz     r5, 0xB8(r14)
    cmpwi   r5, 12                          # KUHN
    beq     .L_213B4
    cmpwi   r5, 13                          # KUHN
    bne     .L_213B8
.L_213B4:
    addi    r3, r3, 4
.L_213B8:
    lwz     r3, 0(r3)
    bl      note_sound_for_replay
    bl      sound_play_game
    return

# Plays the sound r3 of char_sounds: a fall, a kick or a punch that hits. KUHN has other ones than
# the rest.
func    play_char_sound
    enter
    slwi    r3, r3, 3
    addis   r3, r3, char_sounds@ha
    addi    r3, r3, char_sounds@l
    lbz     r5, 0xB8(r14)
    cmpwi   r5, 12                          # KUHN
    beq     .L_21400
    cmpwi   r5, 13                          # KUHN
    bne     .L_21404
.L_21400:
    addi    r3, r3, 4
.L_21404:
    lwz     r3, 0(r3)
    bl      sound_play_game
    return

# Plays the sound of a fighter hitting the fence of the stage: the first one in the stage's list
# of sounds (at 0xC of its record).
func    play_stage_hit_sound
    enter
    getw    r4, cur_stage
    li      r5, 12
    lwzx    r4, r4, r5
    li      r5, 0
    lwzx    r3, r4, r5
    bl      sound_play_game
    return

# Notes the sound r3 for the replay: up to four in one frame, none of them twice (replay_sounds;
# replay_sound_count is their number). record_write_entry takes the first two into the record of
# the fight.
func    note_sound_for_replay
    enter
    mflr    r2
    bl      save_regs
    getb    r19, replay_sound_count
    li      r17, 4
    cmpw    r17, r19
    ble     .L_214D0
    mr      r20, r3
    addi    r19, r19, 1
    addr    r18, replay_sounds-4
.L_2148C:
    slwi    r21, r19, 2
    lwzx    r22, r18, r21
    cmpw    r20, r22
    beq     .L_214D0
    addic.  r19, r19, -1
    bne-    .L_2148C
    getb    r19, replay_sound_count
    slwi    r19, r19, 2
    addr    r18, replay_sounds
    stwx    r20, r19, r18
    getb    r19, replay_sound_count
    addi    r19, r19, 1
    putb    r19, replay_sound_count
.L_214D0:
    bl      restore_regs
    mtlr    r2
    return

# Sound test of the test mode: steps the number of the sound (sound_test_no) by 1 or 10 with the
# buttons, from 0 to 630, or to 426 when the region is ASIA. Other buttons play it or end the
# music, the effects or everything.
func    sound_test_step
    enter
    geth    r3, sound_test_no
    getw    r7, buttons_pressed
    btst    r7, 13
    beq     .L_21510
    addi    r3, r3, -1
.L_21510:
    btst    r7, 3
    bne     .L_21528
    btst    r7, 30
    bne     .L_21528
    btst    r7, 12
    beq     .L_2152C
.L_21528:
    addi    r3, r3, 1
.L_2152C:
    btst    r7, 15
    beq     .L_21538
    addi    r3, r3, -10
.L_21538:
    btst    r7, 14
    beq     .L_21544
    addi    r3, r3, 10
.L_21544:
    addr    r10, bookkeep_assignment
    lbz     r9, 0x37(r10)
    cmpwi   r9, 3
    bne     .L_21578
    cmpwi   cr1, r3, 426
    cmpwi   r3, 0
    li      r5, -427
    bgt     cr1, .L_21570
    neg     r5, r5
    bge     .L_21574
.L_21570:
    add     r3, r3, r5
.L_21574:
    b       .L_21594
.L_21578:
    cmpwi   cr1, r3, 630
    cmpwi   r3, 0
    li      r5, -631
    bgt     cr1, .L_21590
    neg     r5, r5
    bge     .L_21594
.L_21590:
    add     r3, r3, r5
.L_21594:
    puth    r3, sound_test_no
    slwi    r3, r3, 2
    addr    r4, test_sounds
    lwzx    r3, r3, r4
    b       .L_215B0
.L_215B0:
    btst    r7, 8
    bne     .L_215F8
    btst    r7, 2
    bne     .L_215F8
    btst    r7, 31
    bne     .L_215F8
    li32    r3, sd_BGM_OFF
    btst    r7, 9
    bne     .L_215F8
    li32    r3, sd_SE_OFF
    btst    r7, 10
    bne     .L_2160C
    li32    r3, sd_ALL_SOUND_OFF
    btst    r7, 17
    beq     .L_215FC
.L_215F8:
    bl      sound_play_game
.L_215FC:
    return
.L_2160C:
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    li32    r3, sd_CV_OFF_2P
    bl      sound_play_game
    return
