/* FUNC 0x2A0B4 0x804 */
/* DATA 0x127250 */
# Effect 14, the picture FINISH01
#
# Only in the picture FINISH01, one of the six that can follow a super K.O. Everything that moves
# in this picture: something approaches with the sound BigFall, after 30 frames it strikes with
# four sounds of explosions, and the picture fades to white. sko_picture_step is the step,
# sko_picture_frame counts the frames in it.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx14_setup
    blr

# Clears the effect's state and sets the values of the picture: where the thing that comes down
# begins (meteo_x to meteo_z), how fast it is (meteo_spd) and how it shrinks (meteo_scale) from
# its size of 500, its angles (meteo_yang and meteo_zang), and the density of the white fog
# (fx14_fog_density). There is no fog yet, and the first step begins.
func    fx14_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 256
    mtctr   r4
.L_2A0DC:
    stwu    r3, 4(r29)
    bdnz    .L_2A0DC
    lfs     f1, FLT_0(0)
    getf    f4, fx14_fog_density_default    # 0.0014
    getf    f2, fx14_init_0_000026          # 2.6e-05
    getf    f3, fx14_fade_step              # 0.025
    putf    f4, fx14_fog_density
    putf    f2, fx14_written_only
    putf    f1, sko_picture_fade
    putf    f3, sko_picture_fade_step
    li      r3, 0
    putw    r3, sko_picture_step
    putw    r3, sko_picture_frame
    getf    f1, meteo_x_default             # -200.0
    getf    f2, meteo_y_default             # -100.0
    getf    f3, meteo_z_default             # 1100.0
    putf    f1, meteo_x
    putf    f2, meteo_y
    putf    f3, meteo_z
    getf    f4, meteo_size_default          # 500.0
    stfs    f4, 0x20(r12)
    getf    f1, meteo_spd_default           # 45.0
    getf    f2, meteo_scale_default         # 3.0
    putf    f1, meteo_spd
    putf    f2, meteo_scale
    li      r3, 0x3200
    li32    r4, 0xC810
    puth    r3, meteo_yang
    puth    r4, meteo_zang
    lfs     f1, FLT_0(0)
    li      r3, 0
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f1, fog_density
    putf    f1, fog_atten
    putf    f1, fog_offset
    pmg_node
    bl      restore_regs
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP) or in the test mode: calls the
# routine for the present step, sko_picture_step, from fx14_move_steps, unless the game is
# stopped. The branch at the start jumps over a set-up like that of fx14_init.
func    fx14_move
    enter
    bl      save_regs
    b       .L_2A33C
    li      r3, 0
    putw    r3, sko_picture_step
    putw    r3, sko_picture_frame
    lfs     f1, FLT_0(0)
    getf    f4, fx14_move_0_0014            # 0.0014
    getf    f2, fx14_move_0_000026          # 2.6e-05
    li      r3, 255
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f4, fx14_fog_density
    putf    f2, fx14_written_only
    putf    f1, sko_picture_fade
    putf    f1, fog_density
    putf    f1, fog_offset
    flag_on pmg_flags, 24
    pmg_node
    getf    f1, fx14_move_m200              # -200.0
    getf    f2, fx14_move_m100              # -100.0
    getf    f3, fx14_move_1100              # 1100.0
    putf    f1, meteo_x
    putf    f2, meteo_y
    putf    f3, meteo_z
    getf    f4, fx14_move_500               # 500.0
    stfs    f4, 0x20(r12)
.L_2A33C:
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_2A35C
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2A38C
.L_2A35C:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2A38C
    mr      r29, r12
    getw    r3, sko_picture_step
    addr    r4, fx14_move_steps
    lwzx    r5, r3, r4
    mtlr    r5
    blrl
.L_2A38C:
    bl      restore_regs
    return

# The first step: the thing moves by 45 along z and shrinks by 3, each frame.
func    fx14_move_step_1
    getf    f1, meteo_x
    getf    f2, meteo_y
    getf    f3, meteo_z
    getf    f4, meteo_spd
    getf    f5, meteo_scale
    fadds   f3, f3, f4
    putf    f3, meteo_z
    stfs    f1, 8(r12)
    stfs    f2, 0xC(r12)
    stfs    f3, 0x10(r12)
    lfs     f6, 0x20(r12)
    fcmpu   cr0, f6, f5
    ble     .L_2A3F0
    fsubs   f6, f6, f5
.L_2A3F0:
    stfs    f6, 0x20(r12)
    blr

# The second step: only the fog.
func    fx14_move_step_2
    enter
    bl      fx14_thin_fog
    return

# The third step: the fog, and film 3, which runs at place 143 of the texture memory for 32
# pictures of eight frames each. From frame 60 on the picture fades to white.
func    fx14_move_step_3
    enter
    bl      fx14_thin_fog
    getw    r3, sko_picture_frame
    cmpwi   r3, 60
    blt     .L_2A43C
    bl      fx14_fade_to_white
.L_2A43C:
    getw    r4, sko_picture_frame
    cmpwi   r4, 252
    bgt     .L_2A460
    li      r6, 8
    divw    r4, r4, r6
    li      r3, 3
    li      r5, 143
    bl      texture_send_vrom
.L_2A460:
    return

# The last step: the picture goes on fading to white.
func    fx14_move_step_4
    enter
    bl      fx14_fade_to_white
    return

# Does nothing. The last of the four routines that draw the steps of the picture
# (fx14_draw_steps).
func    fx14_empty
    blr

# White fog that gets thinner: its density, fx14_fog_density, loses 0.00003 a frame, down to 0.
func    fx14_thin_fog
    enter
    getf    f1, sko_picture_fade
    getf    f3, fx14_fog_density
    getf    f2, fx14_fog_thin_step          # 3e-05
    lfs     f4, FLT_0(0)
    fsubs   f3, f3, f2
    fcmpu   cr0, f3, f4
    bgt     .L_2A4CC
    fmr     f3, f4
.L_2A4CC:
    putf    f3, fx14_fog_density
    li      r3, 255
    lfs     f4, FLT_0(0)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f3, fog_density
    putf    f4, fog_atten
    putf    f1, fog_offset
    pmg_node
    return

# Lets the picture fade to white: sko_picture_fade rises by 0.02 a frame, up to 1.
func    fx14_fade_to_white
    enter
    getf    f1, sko_picture_fade
    getf    f4, fx14_white_step             # 0.02
    lfs     f5, FLT_1(0)
    fadds   f1, f1, f4
    fcmpu   cr0, f1, f5
    blt     .L_2A590
    fmr     f1, f5
.L_2A590:
    putf    f1, sko_picture_fade
    getf    f2, fx14_fog_density
    li      r3, 255
    lfs     f3, FLT_0(0)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f2, fog_density
    putf    f3, fog_atten
    putf    f1, fog_offset
    pmg_node
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP) or in the test mode: calls the
# drawing routine for the present step, sko_picture_step, from fx14_draw_steps.
func    fx14_draw
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_2A65C
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2A67C
.L_2A65C:
    mr      r29, r12
    getw    r3, sko_picture_step
    addr    r4, fx14_draw_steps
    lwzx    r5, r3, r4
    mtlr    r5
    blrl
.L_2A67C:
    bl      restore_regs
    return

# The first step, 60 frames: draws the thing that comes down, the next model of a list that runs
# over and over (fx14_meteo_film), and plays the sound BigFall at the beginning.
func    fx14_draw_step_1
    enter
    getw    r3, sko_picture_frame
    cmpwi   r3, 1
    bne     .L_2A6B8
    li32    r3, sd_BigFall_16
    bl      sound_play_game
.L_2A6B8:
    bl      mtx_push
    lfs     f29, 8(r12)
    lfs     f30, 0xC(r12)
    lfs     f31, 0x10(r12)
    addr    r3, fx14_meteo_film
    lhz     r4, 2(r12)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2A6EC
    li      r4, 0
    sth     r4, 2(r12)
    lwzx    r16, r3, r4
.L_2A6EC:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2A704
    addi    r4, r4, 4
    sth     r4, 2(r12)
.L_2A704:
    geth    r3, meteo_yang
    neg     r3, r3
    bl      mtx_rot_y
    geth    r3, meteo_zang
    bl      mtx_rot_z
    lfs     f1, 0x20(r12)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    getw    r3, sko_picture_frame
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2A760
    addi    r3, r3, 1
    putw    r3, sko_picture_frame
.L_2A760:
    cmpwi   r3, 60
    blt     .L_2A790
    li      r3, 0
    putw    r3, sko_picture_frame
    li      r4, 4
    putw    r4, sko_picture_step
    getf    f4, fx14_step_1_density         # 0.0014
    putf    f4, fog_density
.L_2A790:
    return

# The second step, 30 frames: draws nothing. At its end it strikes, with four sounds of
# explosions.
func    fx14_draw_step_2
    enter
    getw    r4, sko_picture_frame
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2A7D0
    addi    r4, r4, 1
    putw    r4, sko_picture_frame
.L_2A7D0:
    cmpwi   r4, 30
    blt     .L_2A820
    li      r4, 0
    putw    r4, sko_picture_frame
    li      r4, 8
    putw    r4, sko_picture_step
    li32    r3, sd_explosion00_16
    bl      sound_play_game
    li32    r3, sd_explosion01_16
    bl      sound_play_game
    li32    r3, sd_explosion_03
    bl      sound_play_game
    li32    r3, sd_MountainExplo22
    bl      sound_play_game
.L_2A820:
    return

# The third step: draws one model of the list fx14_step_3_film a frame. At the -1 of the list the
# last step begins.
func    fx14_draw_step_3
    enter
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    addr    r4, fx14_step_3_film
    getw    r5, sko_picture_frame
    mulli   r6, r5, 4
    lwzx    r3, r4, r6
    cmpwi   r3, -1
    bne     .L_2A87C
    li      r4, 12
    putw    r4, sko_picture_step
    b       .L_2A880
.L_2A87C:
    bl      pmg_draw_model
.L_2A880:
    bl      mtx_pop
    getw    r4, sko_picture_frame
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_2A8A8
    addi    r4, r4, 1
    putw    r4, sko_picture_frame
.L_2A8A8:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx14_fog_density_default
    .float  0.0014

entry   fx14_init_0_000026
    .float  0.000026

entry   fx14_fade_step
    .float  0.025

entry   meteo_x_default
    .float  -200.0

entry   meteo_y_default
    .float  -100.0

entry   meteo_z_default
    .float  1100.0

entry   meteo_size_default
    .float  500.0

entry   meteo_spd_default
    .float  45.0

entry   meteo_scale_default
    .float  3.0

entry   fx14_move_0_0014
    .float  0.0014

entry   fx14_move_0_000026
    .float  0.000026

entry   fx14_move_m200
    .float  -200.0

entry   fx14_move_m100
    .float  -100.0

entry   fx14_move_1100
    .float  1100.0

entry   fx14_move_500
    .float  500.0

entry   fx14_fog_thin_step
    .float  0.00003

entry   fx14_white_step
    .float  0.02

# The density of the haze in the first step.
# Used by fx14_draw_step_1.
entry   fx14_step_1_density
    .float  0.0014, 0.0, 0.0

# What is done in each of the four steps.
# Used by fx14_move.
entry   fx14_move_steps
    .4byte  fx14_move_step_1, fx14_move_step_2, fx14_move_step_3, fx14_move_step_4

# What is drawn in each of them.
# Used by fx14_draw.
entry   fx14_draw_steps
    .4byte  fx14_draw_step_1, fx14_draw_step_2, fx14_draw_step_3, fx14_empty

# The thing that comes down: one model a frame, over and over.
# Used by fx14_draw_step_1.
entry   fx14_meteo_film
    .4byte  4442, 4421, 4401, 4386, 4510, 4496, 4481, 4462
    .4byte  4311, 4289, 4441, 4420, 4400, 4385, 4509, 4495
    .4byte  4480, 4461, 4310, 4288, 4444, 4423, 4402, 4387
    .4byte  4511, 4497, 4482, 4463, 4312, 4290, 4443, 4422
    .4byte  -1

# The third step: one model a frame; with the -1 the last step begins.
# Used by fx14_draw_step_3.
entry   fx14_step_3_film
    .4byte  4417, 4417, 4438, 4438, 4381, 4381, 4396, 4396
    .4byte  4492, 4492, 4506, 4506, 4452, 4452, 4471, 4471
    .4byte  4279, 4279, 4301, 4301, 4416, 4416, 4437, 4437
    .4byte  4380, 4380, 4395, 4395, 4491, 4491, 4505, 4505
    .4byte  4451, 4451, 4470, 4470, 4278, 4278, 4300, 4300
    .4byte  4419, 4419, 4440, 4440, 4383, 4383, 4398, 4398
    .4byte  4494, 4494, 4508, 4508, 4454, 4454, 4473, 4473
    .4byte  4281, 4281, 4303, 4303, 4418, 4418, 4439, 4439
    .4byte  4382, 4382, 4397, 4397, 4493, 4493, 4507, 4507
    .4byte  4453, 4453, 4472, 4472, 4280, 4280, 4302, 4302
    .4byte  4414, 4414, 4435, 4435, 4378, 4378, 4393, 4393
    .4byte  4490, 4490, 4504, 4504, 4450, 4450, 4469, 4469
    .4byte  4277, 4277, 4299, 4299, 4413, 4413, 4434, 4434
    .4byte  4377, 4377, 4392, 4392, 4489, 4489, 4503, 4503
    .4byte  4449, 4449, 4468, 4468, 4276, 4276, 4298, 4298
    .4byte  4415, 4415, 4436, 4436, 4379, 4379, 4394, 4394
    .4byte  -1, 0, 0
