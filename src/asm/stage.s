/* FUNC 0x17FDC 0xE3C */
/* DATA 0x110F80 */
# The stage
#
# Sets up the stage and draws it. stage_records lists the records of the 27 stages: twelve arenas,
# the test stage, six pictures for the end of a match, the scenes of the attract mode and the
# place where the fighter is chosen. A record holds measures, light, fog and lists, and up to four
# routines of the stage's own: for a new match or a replay, for a round, and for what is drawn
# before and after its parts. Those routines are here, named after their stages: western_light,
# tower_draw and so on.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Draws the stage, unless bit 11 of the object's flags is set. In order: the stage's routine for
# before, the list of its parts, the squares of ground around the ring (some stages have none) and
# its further models; then, once it is known which walls are seen and from which side, its routine
# for after; last the floor of the ring, the walls that still stand and the corner posts.
func    draw_stage
    lwz     r3, 0(r12)
    btst    r3, 11
    bnelr
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    getw    r17, cur_stage
    addi    r5, r12, 328
    li      r16, 0
    lwz     r6, 8(r17)
    addi    r6, r6, -2
.L_1801C:
    lhau    r3, 2(r6)
    cmpwi   r3, -1
    beq     .L_18034
    stwu    r3, 4(r5)
    addi    r16, r16, 1
    b       .L_1801C
.L_18034:
    bl      pmg_push_state
    bl      stage_draw_before
    bl      mtx_identity
    addi    r3, r12, 332
    mr      r4, r16
    bl      pmg_draw_models_in_node
    lbz     r3, 0x6C(r17)
    cmpwi   r3, 0
    bne     .L_1805C
    bl      draw_ground
.L_1805C:
    bl      draw_stage_extras
    bl      arena_find_visible_walls
    bl      stage_draw_after
    bl      pmg_pop_state
    bl      arena_draw_floor
    bl      arena_draw_floor_2
    bl      arena_draw_walls
    bl      arena_draw_posts
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Makes stage stage_no the current one and sets up its effects. If its textures are not those of
# the stage before, it also takes over the measures of the ring (half its width, the drop to the
# ground outside, the height of the fence), the gravity and the light, has the textures loaded
# and, except during a super K.O., sets the fog. The test mode starts the stage's sounds here too.
func    load_stage_record
    enter
    mfctr   r0
    stw     r0, 4(r1)
    stw     r16, 8(r1)
    stw     r17, 0xC(r1)
    getb    r6, stage_no
    addr    r4, stage_records
    slwi    r3, r6, 2
    lwzx    r16, r4, r3
    putw    r16, cur_stage
    cmpwi   r6, 26                          # SELECT
    beq     .L_18108
    getb    r3, loaded_stage_no
    cmpwi   r3, 128
    bgt     .L_18108
    slwi    r3, r3, 2
    lwzx    r3, r4, r3
    lbz     r5, 0x66(r3)
    lbz     r3, 0x66(r16)
    cmpw    r5, r3
    beq     .L_18214
.L_18108:
    li      r3, 0
    putw    r3, tex_exec_count
    putw    r3, lzss_miss
    putw    r3, dma_miss
    putw    r3, dma_vwait
    putw    r3, lzss_max_comp
    putw    r3, tex_exec_count
    putw    r3, dma_time
    putb    r6, loaded_stage_no
    getw    r17, camera_ptr
    lwz     r3, 0xC(r16)
    putw    r3, stage_sounds
    lwz     r3, 0(r16)
    putw    r3, stage_flags
    li      r3, 0
    putw    r3, load_stage_record_written_only
    lfs     f1, 0x34(r16)
    lfs     f2, 0x30(r16)
    lfs     f3, 0x38(r16)
    lfs     f4, 0x5C(r16)
    lfs     f5, 0x3C(r16)
    lfs     f6, 0x40(r16)
    putf    f1, stage_h
    putf    f2, stage_x
    putf    f3, cage_height
    putf    f4, stage_gravity
    putf    f5, hang_height
    putf    f6, hang_width
    bl      load_stage_textures
    mr      r3, r16
    mr      r4, r17
    bl      load_stage_light
    getb    r5, sko_state
    cmpwi   r5, 0
    bne     .L_181EC
    mr      r3, r16
    mr      r4, r17
    bl      load_stage_fog
.L_181EC:
    getw    r10, main_mode_mask
    andi.   r0, r10, 0xC00                  # TEST_INT, TEST_DSP
    beq     .L_18214
    li32    r3, sd_ALL_SOUND_OFF
    bl      sound_play_game
    bl      play_stage_music
    bl      play_stage_ambience
    bl      send_stage_dspcc
.L_18214:
    bl      effects_init
    getb    r3, stage_no
    bl      set_wind
    lwz     r17, 0xC(r1)
    lwz     r16, 8(r1)
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Puts the texture sets the stage needs on the lists of what is to be loaded: up to three, named
# in its record at 0x66 to 0x68, where 255 stands for none.
func    load_stage_textures
    enter
    getw    r5, cur_stage
    li      r4, 0
    lbz     r3, 0x66(r5)
    cmpwi   r3, 255
    beq     .L_18274
    li      r5, 0
    li      r6, 2
    bl      texture_load
.L_18274:
    getw    r5, cur_stage
    li      r4, 0
    lbz     r3, 0x67(r5)
    cmpwi   r3, 255
    beq     .L_18298
    li      r5, 0
    li      r6, -1
    bl      texture_load
.L_18298:
    getw    r5, cur_stage
    li      r4, 0
    lbz     r3, 0x68(r5)
    cmpwi   r3, 255
    beq     .L_182BC
    li      r5, 0
    li      r6, -1
    bl      texture_load
.L_182BC:
    return

# Calls the stage's routine for a new match or a replay (at 0x10 of its record), if it has one.
func    stage_restart
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getw    r4, cur_stage
    lwz     r3, 0x10(r4)
    cmpwi   r3, 0
    beq     .L_182FC
    mtctr   r3
    bctrl
.L_182FC:
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Switches on the two routines that draw for the stage and calls the one for the start of a round
# (at 0x14 of its record), if it has one.
func    stage_start_round
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getw    r3, stage_draw_flags
    li      r4, 3
    or      r3, r3, r4
    putw    r3, stage_draw_flags
    getw    r4, cur_stage
    lwz     r3, 0x14(r4)
    cmpwi   r3, 0
    beq     .L_1835C
    mtctr   r3
    bctrl
.L_1835C:
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Calls the stage's routine for what is drawn before its parts (at 0x1C of its record), if it has
# one and bit 1 of stage_draw_flags allows it.
func    stage_draw_before
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getw    r3, stage_draw_flags
    btst    r3, 1
    beq     .L_183B4
    getw    r4, cur_stage
    lwz     r3, 0x1C(r4)
    cmpwi   r3, 0
    beq     .L_183B4
    mtctr   r3
    bctrl
.L_183B4:
    lwz     r0, 4(r1)
    mtctr   r0
    return

# Calls the stage's routine for what is drawn after its parts (at 0x18 of its record), if it has
# one and bit 0 of stage_draw_flags allows it.
func    stage_draw_after
    enter
    mfctr   r0
    stw     r0, 4(r1)
    getw    r3, stage_draw_flags
    btst    r3, 0
    beq     .L_1840C
    getw    r4, cur_stage
    lwz     r3, 0x18(r4)
    cmpwi   r3, 0
    beq     .L_1840C
    mtctr   r3
    bctrl
.L_1840C:
    lwz     r0, 4(r1)
    mtctr   r0
    return

# WESTERN, before the stage is drawn: lets the light swell and fade like that of a fire, between
# 0.2 and 0.5.
func    western_light
    enter
    bl      light_pulse
    return

# WESTERN: notes which pieces around the ring have been knocked down and draws them, standing or
# lying, and a big figure that sways.
func    western_draw
    enter
    bl      note_knocked_pieces
    bl      western_draw_pieces
    return

# AC_CARRIER: starts what moves around the ship, with one list of objects for the second round and
# another for all others.
func    ac_carrier_start
    enter
    addr    r5, ac_carrier_groups
    getb    r3, round_no
    cmpwi   r3, 2
    li      r4, 0
    beq     .L_18494
    li      r4, 4
.L_18494:
    lwzx    r3, r4, r5
    bl      stage_start_objects
    return

# AC_CARRIER: draws the shadows of the walls and corners that still stand, the four jets around the
# ring, until they are knocked down, and the moving objects.
func    ac_carrier_draw
    enter
    bl      ac_carrier_draw_shadows
    bl      note_knocked_pieces
    bl      ac_carrier_draw_pieces
    bl      stage_draw_objects
    return

# FURNACE: draws the frames outside two of its walls, a hook at the third, and a big fan far away,
# which turns.
func    furnace_draw
    enter
    bl      furnace_draw_surroundings
    return

# ROOM_00: draws the chains on each wall, which can swing, and the columns outside the ring, then the
# shadows of the walls that still stand and two fields of six by six squares of ground. These two
# are left out while a round that ended in a super K.O. is judged.
func    room_00_draw
    enter
    bl      room_00_draw_chains
    bl      room_00_draw_surroundings
    getb    r3, main_mode
    cmpwi   r3, 7                           # GAME_DSP
    bne     .L_1853C
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x6                     # JUDGE, JUDGE_DSP
    beq     .L_1853C
    getb    r4, round_end
    cmpwi   r4, 3
    beq     .L_18558
.L_1853C:
    bl      room_00_draw_shadows
    getw    r3, ground_layer_1+36
    bl      ground_draw_all
    getw    r3, ground_layer_2+36
    bl      ground_draw_all
.L_18558:
    return

# GREAT_BM: starts one of two lists of moving objects, by the lowest bit of the frame counter, so
# in effect by chance.
func    great_bm_start
    enter
    addr    r5, great_bm_groups
    getw    r4, frame_count
    andi.   r4, r4, 0x1
    slwi    r4, r4, 2
    lwzx    r3, r4, r5
    bl      stage_start_objects
    return

# GREAT_BM: draws model 0x5F2 at twice its size and the shadows of the walls, except during the
# name entry; then the helicopter that flies around, from which the light comes.
func    great_bm_draw
    enter
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x3                     # NAME_INT, NAME_DSP
    bne     .L_185F0
    bl      mtx_push
    getf    f1, great_bm_draw_scale_x       # 2.0
    getf    f2, great_bm_draw_scale_y       # 2.0
    getf    f3, great_bm_draw_scale_z       # 2.0
    bl      mtx_scale
    li      r3, 0x5F2
    bl      pmg_draw_model
    bl      mtx_pop
    bl      arena_draw_wall_shadows
.L_185F0:
    bl      stage_draw_objects
    bl      light_from_heli
    return

# FINISH05: draws the shadows of the walls that still stand.
func    finish05_draw
    enter
    bl      arena_draw_wall_shadows
    return

# STORE: draws three pieces around the ring and the four corners.
func    store_draw
    enter
    stw     r16, 4(r1)
    bl      note_knocked_pieces
    bl      store_draw_pieces
    bl      store_draw_corners
    lwz     r16, 4(r1)
    return

# Notes which pieces around the ring have been knocked down, a bit for each in knocked_pieces.
# 0x5DFC of a fighter's record tells which one was hit just now (-1: none); it counts only once a
# wall is broken. A replay starts with none.
func    note_knocked_pieces
    enter
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x1                     # REPLAY_INT
    beq     .L_1868C
    li      r3, 0
    li      r4, -1
    putw    r4, knocked_piece
    putw    r3, knocked_pieces
.L_1868C:
    getw    r3, coli_ptr
    lwz     r4, 0xC0(r3)
    cmpwi   r4, 0
    beq     .L_186D0
    mr      r6, r14
    lwz     r3, 0x5DFC(r6)
    cmpwi   r3, -1
    beq     .L_186B8
    putw    r3, knocked_piece
.L_186B8:
    mr      r6, r15
    lwz     r3, 0x5DFC(r6)
    cmpwi   r3, -1
    beq     .L_186D0
    putw    r3, knocked_piece
.L_186D0:
    getw    r5, knocked_piece
    cmpwi   r5, -1
    beq     .L_18704
    li      r3, 31
    getw    r4, knocked_pieces
    subf    r5, r5, r3
    lis     r2, 0x8000
    srw     r2, r2, r5
    or      r5, r4, r2
    putw    r5, knocked_pieces
.L_18704:
    return

# CAPSULE: draws its four sides and the four sides of what lies around it.
func    capsule_draw
    enter
    bl      capsule_draw_sides
    bl      capsule_draw_surroundings
    return

# TOWER: puts the flight of the ring back to its first frame.
func    tower_start
    getw    r3, camera_ptr
    li      r4, 0
    sth     r4, 0x424(r3)
    sth     r4, 0x428(r3)
    sth     r4, 0x42A(r3)
    blr

# TOWER: the ring hangs from a helicopter that flies over a city. Draws the swinging lights at the
# corners and, except in the scene before the fight, the helicopter 22.5 above the ring. The ring
# itself stays in place: it is the city that is moved and turned against the flight, along track
# tower_flight_track.
func    tower_draw
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      tower_draw_searchlights
    getw    r3, camera_ptr
    lbz     r4, 0xE2(r3)
    cmpwi   r4, 3                           # SET
    beq     .L_187CC
    lfs     f1, FLT_0(0)
    getf    f2, tower_helicopter_y          # 22.5
    lfs     f3, FLT_0(0)
    li      r3, 0
    li      r4, 0
    li      r5, 0
    bl      draw_helicopter
.L_187CC:
    bl      mtx_push
    bl      mtx_identity
    getw    r5, camera_ptr
    lhz     r4, 0x424(r5)
    addr    r3, tower_flight_track
    bl      camera_track_sample
    push    r4, r5
    pushf   f12, f13, f14
    getw    r5, camera_ptr
    lhz     r4, 0x424(r5)
    addi    r4, r4, 180
    addr    r3, tower_flight_track
    bl      camera_track_sample
    fmr     f16, f12
    fmr     f17, f13
    fmr     f18, f14
    popf    f12, f13, f14
    pop     r4, r5
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_18864
    addi    r4, r4, 1
    sth     r4, 0x424(r5)
.L_18864:
    fmr     f0, f12
    fmr     f12, f16
    fmr     f16, f0
    fmr     f0, f13
    fmr     f13, f17
    fmr     f17, f0
    fmr     f0, f14
    fmr     f14, f18
    fmr     f18, f0
    bl      vec_to_yaw_pitch
    mr      r16, r9
    mr      r17, r10
    addis   r17, r17, 0x1
    addi    r17, r17, -0x4000
    srwi    r16, r16, 3
    neg     r3, r17
    bl      mtx_rot_y
    fneg    f1, f16
    fneg    f2, f17
    fneg    f3, f18
    bl      mtx_translate
    bl      mtx_push
    getf    f1, tower_draw_scale_x          # 2.1
    getf    f2, tower_draw_scale_y          # 2.1
    getf    f3, tower_draw_scale_z          # 2.1
    bl      mtx_scale
    li      r3, 0x648
    bl      pmg_draw_model
    bl      mtx_pop
    li      r3, 0x930
    bl      pmg_draw_model
    li      r3, 0x92E
    bl      pmg_draw_model
    li      r3, 0x92F
    bl      pmg_draw_model
    bl      tower_draw_parts
    li      r3, 0x658
    bl      pmg_draw_model
    li      r3, 0x655
    bl      pmg_draw_model
    li      r3, 0x64D
    bl      pmg_draw_model
    li      r3, 0x650
    bl      pmg_draw_model
    li      r3, 0x64C
    bl      pmg_draw_model
    bl      tower_draw_far_lights
    bl      mtx_pop
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# BUILDING: puts the flight of the ring back to its first frame.
func    building_start
    getw    r3, camera_ptr
    li      r4, 0
    sth     r4, 0x424(r3)
    blr

# BUILDING: draws the same as tower_draw, with other lights and the track building_flight_track.
# Two more models 0x69E fly along tracks of their own, once in 600 frames.
func    building_draw
    enter
    stw     r16, 4(r1)
    stw     r17, 8(r1)
    stw     r18, 0xC(r1)
    pushf   f12, f13, f14, f15
    pushf   f16, f17, f18, f19
    bl      building_draw_searchlights
    bl      mtx_push
    getw    r3, camera_ptr
    lbz     r4, 0xE2(r3)
    cmpwi   r4, 3                           # SET
    beq     .L_18AAC
    lfs     f1, FLT_0(0)
    getf    f2, building_helicopter_y       # 22.5
    lfs     f3, FLT_0(0)
    li      r3, 0
    li      r4, 0
    li      r5, 0
    bl      draw_helicopter
    bl      mtx_identity
    getw    r5, camera_ptr
    lhz     r4, 0x424(r5)
    li      r6, 600
    cmpw    r4, r6
    ble     .L_18A2C
    divw    r7, r4, r6
    mullw   r7, r7, r6
    subf    r4, r7, r4
.L_18A2C:
    addr    r3, building_harrier_track_1
    bl      camera_track_sample
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    addi    r3, r18, 0
    bl      mtx_rot_x
    li      r3, 0x69E
    bl      pmg_draw_model
    bl      mtx_identity
    getw    r5, camera_ptr
    lhz     r4, 0x424(r5)
    li      r6, 600
    cmpw    r4, r6
    ble     .L_18A80
    divw    r7, r4, r6
    mullw   r7, r7, r6
    subf    r4, r7, r4
.L_18A80:
    addr    r3, building_harrier_track_2
    bl      camera_track_sample
    fmr     f1, f12
    fmr     f2, f13
    fmr     f3, f14
    bl      mtx_translate
    addi    r3, r18, 0
    bl      mtx_rot_x
    li      r3, 0x69E
    bl      pmg_draw_model
.L_18AAC:
    bl      mtx_identity
    getw    r5, camera_ptr
    lhz     r4, 0x424(r5)
    addr    r3, building_flight_track
    bl      camera_track_sample
    push    r4, r5
    pushf   f12, f13, f14
    getw    r5, camera_ptr
    lhz     r4, 0x424(r5)
    addi    r4, r4, 180
    addr    r3, building_flight_track
    bl      camera_track_sample
    fmr     f16, f12
    fmr     f17, f13
    fmr     f18, f14
    popf    f12, f13, f14
    pop     r4, r5
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_18B40
    addi    r4, r4, 1
    sth     r4, 0x424(r5)
.L_18B40:
    fmr     f0, f12
    fmr     f12, f16
    fmr     f16, f0
    fmr     f0, f13
    fmr     f13, f17
    fmr     f17, f0
    fmr     f0, f14
    fmr     f14, f18
    fmr     f18, f0
    bl      vec_to_yaw_pitch
    mr      r16, r9
    mr      r17, r10
    addis   r17, r17, 0x1
    addi    r17, r17, -0x4000
    srwi    r16, r16, 3
    addi    r3, r16, 0
    bl      mtx_rot_z
    neg     r3, r17
    bl      mtx_rot_y
    fneg    f1, f12
    fneg    f2, f13
    fneg    f3, f14
    bl      mtx_translate
    li      r3, 0x933
    bl      pmg_draw_model
    li      r3, 0x931
    bl      pmg_draw_model
    li      r3, 0x932
    bl      pmg_draw_model
    bl      mtx_push
    getf    f1, building_draw_scale_x       # 2.7
    getf    f2, building_draw_scale_y       # 2.7
    getf    f3, building_draw_scale_z       # 2.7
    bl      mtx_scale
    li      r3, 0x69A
    bl      pmg_draw_model
    bl      mtx_pop
    li      r3, 0x69D
    bl      pmg_draw_model
    li      r3, 0x695
    bl      pmg_draw_model
    li      r3, 0x693
    bl      pmg_draw_model
    li      r3, 0x692
    bl      pmg_draw_model
    li      r3, 0x691
    bl      pmg_draw_model
    li      r3, 0x68F
    bl      pmg_draw_model
    bl      building_draw_far_lights
    bl      mtx_pop
    popf    f16, f17, f18, f19
    popf    f12, f13, f14, f15
    lwz     r18, 0xC(r1)
    lwz     r17, 8(r1)
    lwz     r16, 4(r1)
    return

# HANGAR: draws the shadows of the walls and corners that still stand, and the six helicopters
# around the ring, whole or broken, with their light.
func    hangar_draw
    enter
    bl      note_knocked_pieces
    bl      hangar_draw_shadows
    bl      hangar_draw_pieces
    return

# DAM: draws model 0x8CC, then 0x6C9 in the first round of a match and 0x6D0 in the others.
func    dam_draw
    enter
    li      r3, 0x8CC
    bl      pmg_draw_model
    li      r3, 0x6C9
    getb    r4, round_no
    cmpwi   r4, 1
    beq     .L_18CB0
    li      r3, 0x6D0
.L_18CB0:
    bl      pmg_draw_model
    return

# MUSEUM: draws the four exhibits, which turn on their stands, each with a light that comes up
# slowly.
func    museum_draw
    enter
    bl      note_knocked_pieces
    bl      museum_draw_exhibits
    return

# ADV_TOWER, a scene of the attract mode: draws model 0x71B at twice its size, then the same as
# adv_draw.
func    adv_tower_draw
    enter
    bl      mtx_push
    li32    r3, 0xE6C0
    bl      mtx_rot_y
    getf    f1, adv_tower_draw_scale_x      # 2.0
    getf    f2, adv_tower_draw_scale_y      # 2.0
    getf    f3, adv_tower_draw_scale_z      # 2.0
    bl      mtx_scale
    li      r3, 0x71B
    bl      pmg_draw_model
    bl      mtx_pop
    bl      demo_draw_objects
    bl      demo_draw_things
    return

# The other scenes of the attract mode: draws what moves in the scene and its models.
func    adv_draw
    enter
    bl      demo_draw_objects
    bl      demo_draw_things
    return

# Draws the further models of the stage: its list in stage_extra_models, which ends with 0.
func    draw_stage_extras
    enter
    stw     r16, 4(r1)
    addr    r3, stage_extra_models
    getb    r4, stage_no
    slwi    r4, r4, 2
    lwzx    r16, r3, r4
.L_18D90:
    lhz     r3, 0(r16)
    cmpwi   r3, 0
    beq     .L_18DA8
    bl      pmg_draw_model
    addi    r16, r16, 2
    b       .L_18D90
.L_18DA8:
    lwz     r16, 4(r1)
    return

# Returns in f1 how high the fighter is above the ground at that place: the height itself over the
# ring, stage_h more beside it.
func    height_above_ground
    getf    f1, stage_x
    lfs     f2, FLT_0(0)
    fsubs   f2, f2, f1
    lfs     f3, 0x94(r14)
    fcmpu   cr0, f3, f2
    blt     .L_18DFC
    fcmpu   cr0, f3, f1
    bgt     .L_18DFC
    lfs     f3, 0x9C(r14)
    fcmpu   cr0, f3, f2
    blt     .L_18DFC
    fcmpu   cr0, f3, f1
    bgt     .L_18DFC
    lfs     f1, 0x14(r14)
    b       .L_18E0C
.L_18DFC:
    lfs     f1, 0x14(r14)
    getf    f2, stage_h
    fadds   f1, f1, f2
.L_18E0C:
    blr

# Returns 0.
func    return_zero_cb
    li      r3, 0
    blr

# ---- constants and tables --------------------------------------------------------------

    .data

entry   great_bm_draw_scale_x
    .float  2.0

entry   great_bm_draw_scale_y
    .float  2.0

entry   great_bm_draw_scale_z
    .float  2.0

entry   tower_helicopter_y
    .float  22.5

entry   tower_draw_scale_x
    .float  2.1

entry   tower_draw_scale_y
    .float  2.1

entry   tower_draw_scale_z
    .float  2.1

entry   building_helicopter_y
    .float  22.5

entry   building_draw_scale_x
    .float  2.7

entry   building_draw_scale_y
    .float  2.7

entry   building_draw_scale_z
    .float  2.7

entry   adv_tower_draw_scale_x
    .float  2.0

entry   adv_tower_draw_scale_y
    .float  2.0

entry   adv_tower_draw_scale_z
    .float  2.0

# Used by set_wind.
entry   wind_settings
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 2.0, 0.015, 0.005, 0.08, 0.8, 0.4; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 1.0, 0.5; .2byte  53248, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 1.2, 0.6; .2byte  53248, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 2.0, 0.015, 0.005, 0.08, 0.8, 0.4; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 6.0, 0.6, 0.4; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 6.0, 0.6, 0.4; .2byte  53248, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 4.4, 0.05, 0.03, 0.0, 1.0, 0.0; .2byte  48128, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 0.4, 0.2; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 0.4, 0.2; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 1.0, 0.5; .2byte  53248, 0
    .float  0.7, 1.0, 0.04, 0.01, 0.0, 1.0, 0.0; .2byte  56832, 49152
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 1.2, 0.6; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 1.2, 0.6; .2byte  53248, 0
    .float  1.0, 2.0, 0.02, 0.005, 4.0, 1.2, 0.6; .2byte  53248, 0
    .float  1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0; .2byte  0, 0

# The colour of the shadows by stage: blue, green, red. It goes to place 16 of the polygons' colour
# table; the debug window SHADOW_COLOR shows it.
# Used by load_colors.
entry   shadow_colors
    .byte   0, 0, 0, 0, 16, 32, 48, 0, 75, 68, 59, 0, 26, 10, 10, 0
    .byte   41, 21, 31, 0, 11, 23, 55, 0, 20, 27, 27, 0, 73, 64, 53, 0
    .byte   104, 75, 33, 0, 38, 26, 5, 0, 27, 6, 0, 0, 19, 11, 0, 0
    .byte   17, 23, 32, 0
    .space  68
