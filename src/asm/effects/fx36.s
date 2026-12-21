/* FUNC 0x307A0 0x5A8 */
/* DATA 0x12E820 */
# Effect 36, the picture FINISH05
#
# Only in the picture FINISH05, one of the six that can follow a super K.O. Everything that moves
# in this picture: flashes of lightning with thunder at set frames, a film of 63 pictures on the
# textures from frame 90, and from frame 180 a film right in front of the camera that covers the
# end. fx36_frame counts the frames.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx36_setup
    blr

# Clears the effect's state: the frame counter fx36_frame, the angle fx24_mover_yang and the film
# in front of the camera (fx36_film_on and fx36_film_place). Nothing fades (sko_picture_fade).
func    fx36_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 4
    mtctr   r4
.L_307C8:
    stwu    r3, 4(r29)
    bdnz    .L_307C8
    li      r3, 0
    putw    r3, fx36_frame
    lfs     f1, FLT_0(0)
    putf    f1, sko_picture_fade
    li      r5, 0
    puth    r5, fx24_mover_yang
    putb    r5, fx36_film_on
    putb    r5, fx36_film_place
    bl      restore_regs
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP): starts and runs the lightning
# and the films by the frame counter fx36_frame, which rises by one a frame unless the game is
# stopped, and lets the film in front of the camera begin at frame 180. That one is drawn here at
# any time, as long as it runs.
func    fx36_move
    enter
    bl      save_regs
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_30898
    bl      fx36_start_lightning
    bl      fx36_run_texture_film
    bl      fx36_start_second_film
    getw    r3, fx36_frame
    cmpwi   r3, 160
    ble     .L_30854
.L_30854:
    getw    r4, debug_switches
    btst    r4, 26                          # game stopped
    bne     .L_30898
    getw    r3, fx36_frame
    addi    r3, r3, 1
    putw    r3, fx36_frame
    cmpwi   r3, 180
    bne     .L_30898
    li      r3, 1
    li      r4, 0
    putb    r3, fx36_film_on
    putb    r4, fx36_film_place
.L_30898:
    bl      fx36_draw_front_film
    bl      restore_regs
    return

# Draws the film in front of the camera, if it runs: the next model of fx36_front_film, 0.3 away
# and with priority 3. At the -1 of the list it ends with model 0x12D9. It stands still while the
# game is stopped.
func    fx36_draw_front_film
    enter
    getb    r3, fx36_film_on
    cmpwi   r3, 0
    beq     .L_309A4
    bl      mtx_push
    li      r3, 3
    flag_on pmg_flags, 29
    putw    r3, view_priority
    pmg_node
    addr    r3, view_mtx
    bl      mtx_load
    bl      mtx_invert
    lfs     f1, FLT_0(0)
    getf    f3, fx36_front_distance         # -0.3
    fmr     f2, f1
    bl      mtx_translate
    addr    r4, fx36_front_film
    getb    r5, fx36_film_place
    lwzx    r3, r4, r5
    cmpwi   r3, -1
    bne     .L_30978
    li      r7, 0
    putb    r7, fx36_film_place
    putb    r7, fx36_film_on
    li      r3, 0x12D9
.L_30978:
    bl      pmg_draw_model
    bl      mtx_pop
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_309A4
    getb    r5, fx36_film_place
    addi    r5, r5, 4
    putb    r5, fx36_film_place
.L_309A4:
    return

# Starts a flash of lightning at each of the frames in fx36_lightning_frames, with the sound
# Thunder1, at the second and the fifth with Thunder2.
func    fx36_start_lightning
    enter
    addr    r3, fx36_lightning_frames
    lhz     r4, 4(r12)
    cmpwi   r4, -1
    bne     .L_309D8
    li      r4, 0
.L_309D8:
    lhzx    r5, r3, r4
    getw    r6, fx36_frame
    cmpw    r5, r6
    bne     .L_30A34
    addi    r4, r4, 2
    sth     r4, 4(r12)
    li      r3, 1
    li      r4, 0
    sth     r3, 0(r12)
    sth     r4, 2(r12)
    lhz     r4, 4(r12)
    cmpwi   r4, 4
    beq     .L_30A28
    cmpwi   r4, 10
    beq     .L_30A28
    li32    r3, sd_Thunder1_22
    bl      sound_play_game
    b       .L_30A34
.L_30A28:
    li32    r3, sd_Thunder2_22
    bl      sound_play_game
.L_30A34:
    return

# Starts the second film, fx36_film_2, at each of the frames in fx36_film_2_frames.
func    fx36_start_second_film
    addr    r3, fx36_film_2_frames
    lhz     r4, 0xE(r12)
    cmpwi   r4, -1
    bne     .L_30A5C
    li      r4, 0
.L_30A5C:
    lhzx    r5, r3, r4
    getw    r6, fx36_frame
    cmpw    r5, r6
    bne     .L_30A88
    addi    r4, r4, 2
    sth     r4, 0xE(r12)
    li      r3, 1
    li      r4, 0
    sth     r3, 0xA(r12)
    sth     r4, 0xC(r12)
.L_30A88:
    blr

# From frame 90 on: runs animated texture 2 at place 159 of the texture memory, 63 pictures, two
# frames each.
func    fx36_run_texture_film
    enter
    getw    r3, fx36_frame
    cmpwi   r3, 90
    bne     .L_30AB8
    li      r3, 1
    li      r4, 0
    sth     r3, 6(r12)
    sth     r4, 8(r12)
.L_30AB8:
    lhz     r3, 6(r12)
    cmpwi   r3, 0
    beq     .L_30B1C
    lhz     r4, 8(r12)
    cmpwi   r4, 63
    blt     .L_30AE0
    li      r3, 0
    sth     r3, 6(r12)
    sth     r3, 8(r12)
    b       .L_30B1C
.L_30AE0:
    li      r3, 2
    lhz     r4, 8(r12)
    li      r5, 159
    bl      texture_send_vrom
    getw    r3, fx36_frame
    btst    r3, 0
    beq     .L_30B1C
    getw    r4, debug_switches
    btst    r4, 26                          # game stopped
    bne     .L_30B1C
    lhz     r4, 8(r12)
    addi    r4, r4, 1
    sth     r4, 8(r12)
.L_30B1C:
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP): draws its four groups of
# models.
func    fx36_draw
    enter
    bl      save_regs
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_30B5C
    bl      fx36_draw_lightning
    bl      fx36_draw_texture_film
    bl      fx36_draw_still_part
    bl      fx36_draw_second_film
.L_30B5C:
    bl      restore_regs
    return

# Draws model 0x77E, the part of the picture that always stays the same.
func    fx36_draw_still_part
    enter
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x77E
    bl      pmg_draw_model
    bl      mtx_pop
    return

# Draws the second film, if it runs: the next model of fx36_film_2. It ends at the -1 of the list
# and stands still while the game is stopped.
func    fx36_draw_second_film
    enter
    bl      mtx_push
    bl      mtx_identity
    lhz     r3, 0xA(r12)
    cmpwi   r3, 0
    beq     .L_30C20
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    lhz     r4, 0xC(r12)
    addr    r5, fx36_film_2
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_30C00
    li      r4, 0
    sth     r4, 0xA(r12)
    sth     r4, 0xC(r12)
    b       .L_30C20
.L_30C00:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_30C18
    addi    r4, r4, 4
    sth     r4, 0xC(r12)
.L_30C18:
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_30C20:
    bl      mtx_pop
    return

# Draws the lightning, if there is any: the next model of fx36_lightning_film, twice as large. It
# ends at the -1 of the list and stands still while the game is stopped.
func    fx36_draw_lightning
    enter
    bl      mtx_push
    lhz     r3, 0(r12)
    cmpwi   r3, 0
    beq     .L_30CB8
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    lhz     r4, 2(r12)
    addr    r5, fx36_lightning_film
    lwzx    r16, r4, r5
    cmpwi   r16, -1
    bne     .L_30C84
    li      r4, 0
    sth     r4, 0(r12)
    sth     r4, 2(r12)
    b       .L_30CB8
.L_30C84:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_30C9C
    addi    r4, r4, 4
    sth     r4, 2(r12)
.L_30C9C:
    getf    f1, fx36_draw_lightning_scale   # 2.0
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
.L_30CB8:
    bl      mtx_pop
    return

# Draws the film on the textures, if it runs: the models 0x1200 and 0x1201 by turns, turning about
# Y by -156 a frame unless the game is stopped.
func    fx36_draw_texture_film
    enter
    lhz     r3, 6(r12)
    cmpwi   r3, 0
    beq     .L_30D38
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    geth    r3, fx24_mover_yang
    getw    r4, debug_switches
    btst    r4, 26                          # game stopped
    bne     .L_30D18
    addi    r3, r3, -156
    puth    r3, fx24_mover_yang
.L_30D18:
    bl      mtx_rot_y
    li      r3, 0x1201
    lhz     r4, 8(r12)
    btst    r4, 0
    beq     .L_30D30
    li      r3, 0x1200
.L_30D30:
    bl      pmg_draw_model
    bl      mtx_pop
.L_30D38:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx36_front_distance
    .float  -0.3

entry   fx36_draw_lightning_scale
    .float  2.0

# The frames in which lightning strikes.
# Used by fx36_start_lightning.
entry   fx36_lightning_frames
    .2byte  53, 90, 100, 145, 170, 200, -1

# The frames in which the second film starts.
# Used by fx36_start_second_film.
entry   fx36_film_2_frames
    .2byte  2, 26, 120, 180, -1

# The lightning: one model a frame, ended by -1.
# Used by fx36_draw_lightning.
entry   fx36_lightning_film
    .4byte  4604, 4604, 4603, 4603, 4605, 4605, 4602, 4602
    .4byte  4602, 4601, 4601, 4601, 4602, 4602, 4602, 4601
    .4byte  4601, 4601, 4602, 4602, 4602, 4605, 4605, 4603
    .4byte  4603, 4604, 4604, -1

# The second film: one model a frame, ended by -1.
# Used by fx36_draw_second_film.
entry   fx36_film_2
    .4byte  1918, 1922, 1921, 1912, 1910, 1916, 1914, 1909
    .4byte  1908, 1913, 1911, 1917, 1915, 1920, 1919, 1923
    .4byte  1923, 1919, 1920, 1915, 1917, 1911, 1913, 1908
    .4byte  1909, 1914, 1916, 1910, 1912, 1921, 1922, 1918
    .4byte  -1

# The film in front of the camera: one model a frame, ended by -1.
# Used by fx36_draw_front_film.
entry   fx36_front_film
    .4byte  4107, 4107, 4107, 4107, 4105, 4105, 4105, 4105
    .4byte  4111, 4111, 4111, 4111, 4109, 4109, 4109, 4109
    .4byte  4101, 4101, 4101, 4101, 4099, 4099, 4099, 4099
    .4byte  4103, 4103, 4103, 4103, 4102, 4102, 4102, 4102
    .4byte  4113, 4113, 4113, 4113, 4112, 4112, 4112, 4112
    .4byte  4106, 4106, 4106, 4106, 4104, 4104, 4104, 4104
    .4byte  4110, 4110, 4110, 4110, 4108, 4108, 4108, 4108
    .4byte  4100, 4100, 4100, 4100, 4098, 4098, 4098, 4098
    .4byte  4825, 4825, 4825, 4825, -1, 0, 0
