/* FUNC 0xD12C 0x5B4 */
/* DATA 0x110BC4 */
# The picture after a super K.O.
#
# After a super K.O. the fight goes on in another place: one of the six picture stages FINISH00 to
# FINISH05. These are the last states of the fight for it, in their order: wait for the replay to
# end, choose the picture and set it up, wait out the last move, change to the picture's stage,
# show it, and go back to the arena. Model 0x12D9, drawn right in front of the camera, covers the
# screen while the stages change. Two of the states do nothing. The names sko_... are the original
# ones, from the list of states for debugging.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Chooses the picture that follows the super K.O., sko_picture_no: by the number of the match
# (table sko_picture_by_match) in the survival mode, by the count of wins in a row
# (sko_picture_by_streak) when two people play, otherwise by the stage (sko_picture_by_stage).
func    sko_pick_picture
    getb    r3, survival_mode
    cmpwi   r3, 0
    beq     .L_D158
    getb    r3, match_no
    andi.   r3, r3, 0xF
    addr    r4, sko_picture_by_match
    lbzx    r5, r3, r4
    b       .L_D198
.L_D158:
    getb    r3, who_plays
    cmpwi   r3, 3
    bne     .L_D184
    getw    r3, win_streak
    andi.   r3, r3, 0xF
    addr    r4, sko_picture_by_streak
    lbzx    r5, r3, r4
    b       .L_D198
.L_D184:
    getb    r3, stage_no
    addr    r4, sko_picture_by_stage
    lbzx    r5, r3, r4
.L_D198:
    putb    r5, sko_picture_no
    blr

# State "wait for the replay": nothing to do.
func    sko_replay_wait
    blr

# Chooses the picture that follows the super K.O. and prepares for it: ends the sound in the
# background, notes the present stage for the way back, chooses the camera's track for the
# picture, slows the motions down to a quarter and starts two sounds, one of them an explosion.
# The next state waits 20 frames.
func    sko_set_image_stage
    enter
    li      r3, 0
    putb    r3, half_frame_poses
    bl      players_clear_give_way
    bl      stop_stage_ambience
    bl      sko_pick_picture
    getb    r3, sko_picture_no
    putb    r3, sko_stage_no
    getf    f1, sko_slow_motion             # 0.25
    putf    f1, coma_step
    getb    r3, stage_no
    putb    r3, sko_return_stage_no
    getb    r3, sko_stage_no
    addi    r3, r3, -13
    cmpwi   r3, 6
    ble     .L_D214
    li      r3, 7
.L_D214:
    putb    r3, sko_camera_track
    li      r4, 20
    puth    r4, sko_wait_frames
    addb    sko_state, 1
    li      r3, 1
    putb    r3, music_restart_due
    li32    r3, 0xA0037F
    bl      sound_play_game
    li32    r3, sd_explosion00_16
    bl      sound_play_game
    return

# Waits out the 20 frames of the last move. Then, behind the cover, makes the picture the current
# stage and has its tile sets loaded.
func    sko_waza_wait
    enter
    geth    r3, sko_wait_frames
    addi    r3, r3, -1
    puth    r3, sko_wait_frames
    cmpwi   r3, 0
    bgt     .L_D2D8
    bl      sko_draw_cover
    getb    r3, sko_stage_no
    putb    r3, stage_no
    bl      load_stage_record
    bl      load_super_ko_tiles
    bl      sko_draw_cover
    li      r3, 1
    putb    r3, hide_stage
    addb    sko_state, 1
.L_D2D8:
    return

# Holds the cover in front until everything is loaded. Then sets the picture's fog, starts its
# sound and the camera mode SUPER_KO_INIT, and gives the picture 240 frames. The control object
# takes up its work again, except in the ending.
func    sko_trans_wait
    enter
    bl      sko_draw_cover
    li      r3, 9
    putb    r3, hide_stage
    getw    r3, tex_send_flag
    cmpwi   r3, 0
    bne     .L_D418
    getw    r6, cur_stage
    lbz     r3, 0x69(r6)
    lbz     r4, 0x6A(r6)
    lbz     r5, 0x6B(r6)
    lfs     f1, 0x50(r6)
    lfs     f2, 0x54(r6)
    lfs     f3, 0x58(r6)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r4, fog_g
    putw    r5, fog_b
    putf    f1, fog_density
    putf    f2, fog_atten
    putf    f3, fog_offset
    pmg_node
    li      r3, 240
    putw    r3, sko_image_timer
    li      r3, 0
    putb    r3, hide_stage
    bl      play_stage_ambience
    addb    sko_state, 1
    getw    r3, camera_ptr
    li      r0, 26
    stb     r0, 0xE2(r3)                    # SUPER_KO_INIT
    getb    r3, main_mode
    cmpwi   r3, 13                          # ENDING_DSP
    beq     .L_D418
    obj_start control_ptr, control_frame
.L_D418:
    return

# Shows the picture for 240 frames, with the messages of the super K.O. by the time left. At the
# end the cover comes in front and the camera goes back to mode GAME.
func    sko_image_disp
    enter
    getw    r3, sko_image_timer
    addi    r3, r3, -1
    putw    r3, sko_image_timer
    bl      draw_super_ko_judgement
    getw    r3, sko_image_timer
    cmpwi   r3, 0
    bne     .L_D4A8
    enter
    bl      sko_draw_cover
    leave
    li      r3, 2
    putb    r3, hide_stage
    addb    sko_state, 1
    getw    r3, camera_ptr
    li      r0, 6
    stb     r0, 0xE2(r3)                    # GAME
.L_D4A8:
    return

# Behind the cover, goes back to the stage of the fight and has its tile sets loaded. Ends the
# picture's sound, stops the recording of the fight and clears the fighters' flags except
# super_ko_ok and hadaka. Except in the ending it also copies 13 words of the recording's record
# for the replay.
func    sko_reset_stage
    enter
    bl      sko_draw_cover
    li      r5, 0x802
    getw    r4, player0_ptr
    lwz     r3, 0(r4)
    and     r3, r3, r5                      # super_ko_ok, hadaka
    stw     r3, 0(r4)
    getw    r4, player1_ptr
    lwz     r3, 0(r4)
    and     r3, r3, r5                      # super_ko_ok, hadaka
    stw     r3, 0(r4)
    bl      stop_stage_ambience
    obj_off record_ptr
    getb    r3, main_mode
    cmpwi   r3, 13                          # ENDING_DSP
    beq     .L_D548
    getw    r3, replay_ptr
    getw    r4, record_ptr
    li      r0, 68
    li      r5, 52
    add     r3, r3, r0
    add     r4, r4, r0
    srwi    r5, r5, 2
    bl      copy_word_block
    bl      ending_keep_match
.L_D548:
    getb    r3, sko_return_stage_no
    putb    r3, stage_no
    bl      load_stage_record
    bl      sko_draw_cover
    bl      load_after_super_ko_tiles
    bl      request_tile_colors
    li      r3, 4
    putb    r3, sko_cover_frames
    addb    sko_state, 1
    return

# Holds the cover in front until everything is loaded. Then puts the motions back to full speed,
# clears the texts and makes both fighters active again.
func    sko_trans_wait2
    enter
    bl      sko_draw_cover
    getw    r3, tex_send_flag
    cmpwi   r3, 0
    bne     .L_D624
    lfs     f1, FLT_1(0)
    putf    f1, coma_step
    li      r3, 0
    putw    r3, mode_timer
    putb    r3, sko_image_on
    putb    r3, hide_stage
    bl      clear_layers_0_2
    bl      sko_draw_cover
    addb    sko_state, 1
    getw    r4, player0_ptr
    lwz     r3, 0(r4)
    ori     r3, r3, 0x1                     # event
    stw     r3, 0(r4)
    getw    r4, player1_ptr
    lwz     r3, 0(r4)
    ori     r3, r3, 0x1                     # event
    stw     r3, 0(r4)
.L_D624:
    return

# Last state: nothing to do.
func    sko_image_stage_end
    blr

# Draws model 0x12D9 0.1 in front of the camera, in a node of its own with priority 3: it covers
# the screen while the stage changes.
func    sko_draw_cover
    enter
    bl      save_regs
    bl      mtx_push
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_invert
    lfs     f1, FLT_0(0)
    getf    f3, sko_cover_distance          # -0.1
    fmr     f2, f1
    bl      mtx_translate
    li      r3, 0x12D9
    bl      pmg_draw_model
    bl      mtx_pop
    bl      restore_regs
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   sko_slow_motion
    .float  0.25

entry   sko_cover_distance
    .float  -0.1
