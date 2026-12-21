/* FUNC 0x21640 0x438 */
# Sound test
#
# The sound test of the debug menu: it reads the number chosen there, notes it and hands the sound
# to the sound board. Some entries have a fixed sound instead, such as turning the music off,
# pausing or fading out. The last four routines are the game's own: they play what the current
# stage has in its list of sounds, the music, the noise in the background and the setting for the
# effects processor.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Window SOUND: asks for sd_CV_OFF, the end of the voices.
func    win_snd_tmp
    enter
    li32    r3, sd_CV_OFF
    bl      sound_play_game
    return

# Window SOUND: keeps the sound chosen as snd_code1.
func    win_snd_save1
    getw    r3, snd_code
    putw    r3, snd_code1
    blr

# Window SOUND: keeps the sound chosen as snd_code2.
func    win_snd_save2
    getw    r3, snd_code
    putw    r3, snd_code2
    blr

# Window SOUND: keeps the sound chosen as snd_code3.
func    win_snd_save3
    getw    r3, snd_code
    putw    r3, snd_code3
    blr

# Window SOUND: plays snd_code1, snd_code2 and snd_code3 together.
func    win_snd_play_ex
    enter
    getw    r3, snd_code1
    bl      sound_play_game
    getw    r3, snd_code2
    bl      sound_play_game
    getw    r3, snd_code3
    bl      sound_play_game
    return

# Window SOUND: takes the name and the code of sound number sound_test_no out of the two lists,
# for the lines Name and snd_code.
func    snd_test_select_entry
    addr    r4, sound_test_no
    lhz     r3, 0(r4)
    slwi    r3, r3, 2
    addr    r4, test_sound_names
    lwzx    r5, r3, r4
    addr    r4, snd_name_adr
    stw     r5, 0(r4)
    addr    r4, test_sounds
    lwzx    r5, r3, r4
    addr    r4, snd_code
    stw     r5, 0(r4)
    blr

# Window SOUND, when it opens: clears the upper half of snd_code.
func    snd_test_zero_sound_number
    li      r3, 0
    addr    r4, snd_code
    sth     r3, 0(r4)
    blr

# Window SOUND: plays the sound chosen.
func    win_snd_test
    enter
    geth    r3, sound_test_no
    slwi    r3, r3, 2
    addr    r4, test_sounds
    lwzx    r3, r3, r4
    bl      sound_play_game
    return

# Window SOUND: resets the sound board. The sound it then asks for is whatever is left in r3.
func    win_snd_init
    enter
    bl      sound_reset
    bl      sound_play_game
    return

# Window SOUND: ends the music.
func    win_snd_bgm_off
    enter
    li32    r3, sd_BGM_OFF
    bl      sound_play_game
    return

# Window SOUND: ends the sound effects.
func    win_snd_se_off
    enter
    li32    r3, sd_SE_OFF
    bl      sound_play_game
    return

# Window SOUND: ends all sounds.
func    win_snd_all_off
    enter
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    return

# Window SOUND: asks for sd_PAUSE.
func    win_snd_pause
    enter
    li32    r3, sd_PAUSE
    bl      sound_play_game
    return

# Window SOUND: asks for sd_BGM_VOLUME.
func    win_snd_bgm_vol
    enter
    li32    r3, sd_BGM_VOLUME
    bl      sound_play_game
    return

# Window SOUND: lets the music fade out (sd_FADE_OUT with 0x7F).
func    win_snd_fade_out
    enter
    li32    r3, 0xA0037F
    bl      sound_play_game
    return

# Window SOUND: does nothing.
func    win_snd_engine
    enter
    return

# Window CV_TEST: plays the voice chosen, number cv_test_no times 16 plus cv_test_chara of
# cry_sounds, or of cry_sounds_asia when the region is ASIA.
func    win_cv_test
    enter
    getb    r4, cv_test_no
    mulli   r4, r4, 16
    getb    r5, cv_test_chara
    add     r4, r4, r5
    addr    r10, bookkeep_assignment
    lbz     r9, 0x37(r10)
    slwi    r2, r4, 2
    addis   r2, r2, cry_sounds@ha
    addi    r2, r2, cry_sounds@l
    lwz     r3, 0(r2)
    cmpwi   r9, 3
    bne     .L_218FC
    slwi    r2, r4, 2
    addis   r2, r2, cry_sounds_asia@ha
    addi    r2, r2, cry_sounds_asia@l
    lwz     r3, 0(r2)
.L_218FC:
    bl      sound_play_game
    return

# Puts the two numbers of the debug window CV_TEST (cv_test_chara and cv_test_no) back to 0.
func    win_cv_test_clear
    li      r3, 0
    putb    r3, cv_test_chara
    putb    r3, cv_test_no
    blr

# Sends the sound board the setting the stage has for its effects processor, sd_DSPCC_DEF or
# sd_DSPCC_ON: the seventh entry in the stage's list of sounds.
func    send_stage_dspcc
    enter
    getw    r4, cur_stage
    li      r5, 12
    lwzx    r4, r4, r5
    li      r5, 24
    lwzx    r3, r4, r5
    bl      sound_play_game
    return

# Starts the stage's music, the fourth entry in its list of sounds, or sd_PorkerFace on stage 3
# (ROOM_00) when one of the fighters is number 12; then sends the setting for the effects
# processor.
func    play_stage_music
    enter
    getb    r4, stage_no
    cmpwi   r4, 3                           # ROOM_00
    bne     .L_219A0
    lbz     r4, 0xB8(r14)
    lbz     r5, 0xB8(r15)
    cmpwi   r4, 12                          # KUHN
    cmpwi   cr1, r5, 12                     # KUHN
    beq     .L_21994
    bne     cr1, .L_219A0
.L_21994:
    li32    r3, sd_PorkerFace
    b       .L_219B8
.L_219A0:
    getw    r4, cur_stage
    li      r5, 12
    lwzx    r4, r4, r5
    li      r5, 12
    lwzx    r3, r4, r5
.L_219B8:
    bl      sound_play_game
    getw    r4, cur_stage
    li      r5, 12
    lwzx    r4, r4, r5
    li      r5, 24
    lwzx    r3, r4, r5
    bl      sound_play_game
    return

# Starts the sound that goes on in the background of a stage, the fifth entry in its list (the
# fire of WESTERN, the idling Harrier of AC_CARRIER). Not on stage 9 (DAM) while round_no is 1.
func    play_stage_ambience
    enter
    getb    r4, stage_no
    cmpwi   r4, 9                           # DAM
    bne     .L_21A14
    getb    r4, round_no
    cmpwi   r4, 1
    beq     .L_21A30
.L_21A14:
    getw    r4, cur_stage
    li      r5, 12
    lwzx    r4, r4, r5
    li      r5, 16
    lwzx    r3, r4, r5
    bl      sound_play_game
.L_21A30:
    return

# Ends the sound in the background: the sixth entry in the stage's list, the ..._off of the fifth.
func    stop_stage_ambience
    enter
    getw    r4, cur_stage
    li      r5, 12
    lwzx    r4, r4, r5
    li      r5, 20
    lwzx    r3, r4, r5
    bl      sound_play_game
    return
