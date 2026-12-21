/* FUNC 0x2A8B8 0x89C */
/* DATA 0x127550 */
# Effect 16, the picture FINISH00
#
# Only in the picture FINISH00, one of the six that can follow a super K.O. Everything that moves
# in this picture: ten objects fly along straight lines to their targets, with the sounds Sonic00
# and explosion01, then a film of 96 pictures runs on the textures and the picture fades to white.
# sko_picture_step is the step, sko_picture_frame counts the frames in it.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx16_setup
    blr

# Clears the effect's state, puts the ten objects at their starts and begins with the first step.
# There is no fog yet; later the picture fades by 0.01 a frame (sko_picture_fade_step).
func    fx16_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 256
    mtctr   r4
.L_2A8E0:
    stwu    r3, 4(r29)
    bdnz    .L_2A8E0
    bl      fx16_place_objects
    lfs     f1, FLT_0(0)
    getf    f2, fx16_fade_step              # 0.01
    putf    f1, sko_picture_fade
    putf    f2, sko_picture_fade_step
    li      r3, 0
    putw    r3, sko_picture_step
    putw    r3, sko_picture_frame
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
# routine for the present step, sko_picture_step, from fx16_move_steps, unless the game is
# stopped. The branch at the start jumps over a set-up like that of fx16_init.
func    fx16_move
    enter
    bl      save_regs
    b       .L_2AA64
    li      r3, 0
    putw    r3, sko_picture_step
    putw    r3, sko_picture_frame
    bl      fx16_place_objects
    lfs     f1, FLT_0(0)
    getf    f2, fx16_move_0_01              # 0.01
    li      r3, 255
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f1, sko_picture_fade
    putf    f2, sko_picture_fade_step
    putf    f1, fog_density
    putf    f1, fog_offset
    flag_on pmg_flags, 24
    getw    r2, pmg_flags
    btst    r2, 31
    beq     .L_2AA4C
    bl      pmg_close_node
    b       .L_2AA60
.L_2AA4C:
    flag_on pmg_flags, 31
.L_2AA60:
    bl      pmg_open_node
.L_2AA64:
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_2AA84
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2AAB4
.L_2AA84:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2AAB4
    mr      r29, r12
    getw    r3, sko_picture_step
    addr    r4, fx16_move_steps
    lwzx    r5, r3, r4
    mtlr    r5
    blrl
.L_2AAB4:
    bl      restore_regs
    return

# The first step: the ten objects fly along straight lines to their targets (fx16_object_ways),
# with the sound Sonic00 in the frames 5, 15 and 25 and explosion01 in 30, 45 and 60. Where one
# falls below y = -200 a film starts, at y = -50; its record is 360 bytes further on.
func    fx16_move_step_1
    enter
    getw    r3, sko_picture_frame
    addi    r3, r3, 1
    putw    r3, sko_picture_frame
    cmpwi   r3, 5
    beq     .L_2AB1C
    cmpwi   r3, 15
    beq     .L_2AB1C
    cmpwi   r3, 25
    beq     .L_2AB1C
    cmpwi   r3, 30
    beq     .L_2AB2C
    cmpwi   r3, 45
    beq     .L_2AB2C
    cmpwi   r3, 60
    beq     .L_2AB2C
    b       .L_2AB38
.L_2AB1C:
    li32    r3, sd_Sonic00_11
    bl      sound_play_game
    b       .L_2AB38
.L_2AB2C:
    li32    r3, sd_explosion01_16
    bl      sound_play_game
.L_2AB38:
    li      r16, 10
    li      r19, 0
.L_2AB40:
    lfs     f1, 8(r29)
    lfs     f2, 0xC(r29)
    lfs     f3, 0x10(r29)
    lfs     f12, 0x14(r29)
    lfs     f13, 0x18(r29)
    lfs     f14, 0x1C(r29)
    lhz     r3, 0(r29)
    btst    r3, 1
    bne     .L_2ABF8
    ori     r3, r3, 0x1
    ori     r3, r3, 0x2
    sth     r3, 0(r29)
    addr    r4, fx16_object_ways
    mulli   r5, r19, 32
    add     r6, r5, r4
    lfs     f4, 0xC(r6)
    lfs     f5, 0x10(r6)
    lfs     f6, 0x14(r6)
    lfs     f7, 0x18(r6)
    lfs     f8, 0x1C(r6)
    addi    r19, r19, 1
    fsubs   f12, f4, f1
    fsubs   f13, f5, f2
    fsubs   f14, f6, f3
    fdivs   f12, f12, f7
    fdivs   f13, f13, f7
    fdivs   f14, f14, f7
    stfs    f12, 0x14(r29)
    stfs    f13, 0x18(r29)
    stfs    f14, 0x1C(r29)
    stfs    f8, 0x20(r29)
    pushf   f1, f2, f3
    fmr     f6, f1
    fmr     f7, f2
    fsubs   f1, f6, f4
    fsubs   f2, f7, f5
    bl      atan2_angle
    sth     r3, 4(r29)
    popf    f1, f2, f3
.L_2ABF8:
    getf    f4, fx16_impact_y               # -200.0
    fcmpu   cr0, f2, f4
    bge     .L_2AC44
    addi    r28, r29, 360
    li      r4, 0
    lhz     r3, 0(r28)
    btst    r3, 2
    bne     .L_2AC44
    btst    r3, 3
    bne     .L_2AC44
    ori     r3, r3, 0x4
    sth     r3, 0(r28)
    getf    f4, fx16_impact_film_y          # -50.0
    stfs    f1, 8(r28)
    stfs    f4, 0xC(r28)
    stfs    f3, 0x10(r28)
    sth     r4, 2(r28)
.L_2AC44:
    fadds   f1, f1, f12
    fadds   f2, f2, f13
    fadds   f3, f3, f14
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
    addi    r29, r29, 36
    addic.  r16, r16, -1
    bne-    .L_2AB40
    return

# The second step: film 1 runs at place 159 of the texture memory, a picture a frame up to number
# 96, without number 80. From frame 10 on the picture fades to white.
func    fx16_move_step_2
    enter
    getw    r3, sko_picture_frame
    cmpwi   r3, 96
    bgt     .L_2ACA8
    li      r3, 1
    getw    r4, sko_picture_frame
    li      r5, 159
    bl      texture_send_vrom
.L_2ACA8:
    getw    r4, sko_picture_frame
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2ACD8
    addi    r4, r4, 1
    cmpwi   r4, 80
    bne     .L_2ACD0
    addi    r4, r4, 1
.L_2ACD0:
    putw    r4, sko_picture_frame
.L_2ACD8:
    cmpwi   r4, 10
    blt     .L_2ACE4
    bl      fx16_fade_to_white
.L_2ACE4:
    return

# Does nothing. Stands in the lists of the effect's steps (fx16_move_steps, fx16_draw_steps) where
# there is nothing to do.
func    fx16_empty
    blr

# Lets the picture fade to white: sko_picture_fade rises by sko_picture_fade_step a frame, up to
# 1.
func    fx16_fade_to_white
    enter
    getf    f1, sko_picture_fade
    getf    f2, sko_picture_fade_step
    fadds   f1, f1, f2
    lfs     f3, FLT_1(0)
    fcmpu   cr0, f1, f3
    blt     .L_2AD28
    fmr     f1, f3
.L_2AD28:
    putf    f1, sko_picture_fade
    li      r3, 255
    lfs     f4, FLT_0(0)
    flag_on pmg_flags, 24
    putw    r3, fog_r
    putw    r3, fog_g
    putw    r3, fog_b
    putf    f4, fog_density
    putf    f4, fog_atten
    putf    f1, fog_offset
    pmg_node
    return

# Puts the ten objects at their starts. fx16_object_ways has for each of them start and target,
# the number of frames between them, and the size; speed and angle follow from that. Clears the
# ten records of the films behind them.
func    fx16_place_objects
    enter
    mr      r29, r12
    li      r16, 10
    li      r6, 0
    li      r7, 0
.L_2ADD8:
    addr    r4, fx16_object_ways
    mulli   r5, r7, 32
    add     r5, r5, r4
    lfs     f1, 0(r5)
    lfs     f2, 4(r5)
    lfs     f3, 8(r5)
    lfs     f4, 0xC(r5)
    lfs     f5, 0x10(r5)
    lfs     f6, 0x14(r5)
    lfs     f7, 0x18(r5)
    lfs     f8, 0x1C(r5)
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
    fsubs   f12, f4, f1
    fsubs   f13, f5, f2
    fsubs   f14, f6, f3
    fdivs   f12, f12, f7
    fdivs   f13, f13, f7
    fdivs   f14, f14, f7
    stfs    f12, 0x14(r29)
    stfs    f13, 0x18(r29)
    stfs    f14, 0x1C(r29)
    stfs    f8, 0x20(r29)
    sth     r6, 0(r29)
    sth     r6, 2(r29)
    push    r6, r7
    fmr     f6, f1
    fmr     f7, f2
    fsubs   f1, f6, f4
    fsubs   f2, f7, f5
    bl      atan2_angle
    sth     r3, 4(r29)
    pop     r6, r7
    addi    r7, r7, 1
    addi    r29, r29, 36
    addic.  r16, r16, -1
    bne-    .L_2ADD8
    li      r4, 10
    li      r3, 0
.L_2AE8C:
    sth     r3, 0(r29)
    sth     r3, 2(r29)
    addi    r29, r29, 36
    addic.  r4, r4, -1
    bne-    .L_2AE8C
    return

# While the picture is on the screen (sko_state is 4, IMAGE_DISP) or in the test mode: calls the
# drawing routine for the present step, sko_picture_step, from fx16_draw_steps.
func    fx16_draw
    enter
    bl      save_regs
    getw    r3, main_mode_mask
    andi.   r0, r3, 0xC00                   # TEST_INT, TEST_DSP
    bne     .L_2AEE0
    getb    r3, sko_state
    cmpwi   r3, 4
    bne     .L_2AF00
.L_2AEE0:
    mr      r29, r12
    getw    r3, sko_picture_step
    addr    r4, fx16_draw_steps
    lwzx    r5, r3, r4
    mtlr    r5
    blrl
.L_2AF00:
    bl      restore_regs
    return

# The first step: draws the ten objects, each with the next model of a list that runs over and
# over (fx16_object_film) and turned along its flight, the films where one came down
# (fx16_impact_film), and model 0xD5D at the origin. After 75 frames the second step begins, with
# the sounds explosion01 and MountainExplo.
func    fx16_draw_step_1
    enter
    li      r18, 10
.L_2AF24:
    addr    r4, fx16_object_film
    lhz     r3, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2AF4C
    li      r3, 0
    sth     r3, 2(r29)
    lwzx    r16, r3, r4
    b       .L_2AFAC
.L_2AF4C:
    getw    r5, debug_switches
    btst    r5, 26                          # game stopped
    bne     .L_2AF64
    addi    r3, r3, 4
    sth     r3, 2(r29)
.L_2AF64:
    bl      mtx_push
    bl      mtx_identity
    lfs     f1, 8(r29)
    lfs     f2, 0xC(r29)
    lfs     f3, 0x10(r29)
    bl      mtx_translate
    lhz     r3, 4(r29)
    li32    r4, 0xC000
    add     r3, r3, r4
    bl      mtx_rot_z
    lfs     f1, 0x20(r29)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2AFAC:
    addi    r29, r29, 36
    addic.  r18, r18, -1
    bne-    .L_2AF24
    mr      r28, r29
    li      r18, 10
.L_2AFC0:
    lhz     r5, 0(r28)
    btst    r5, 2
    beq     .L_2B038
    btst    r5, 3
    bne     .L_2B038
    addr    r3, fx16_impact_film
    lhz     r4, 2(r28)
    lwzx    r16, r3, r4
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2AFFC
    addi    r4, r4, 4
    sth     r4, 2(r28)
.L_2AFFC:
    cmpwi   r16, -1
    bne     .L_2B014
    ori     r5, r5, 0x8
    rlwinm  r5, r5, 0, ~0x4
    sth     r5, 0(r28)
    b       .L_2B038
.L_2B014:
    bl      mtx_push
    bl      mtx_identity
    lfs     f1, 8(r28)
    lfs     f2, 0xC(r28)
    lfs     f3, 0x10(r28)
    bl      mtx_translate
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2B038:
    addi    r28, r28, 36
    addic.  r18, r18, -1
    bne-    .L_2AFC0
    bl      mtx_push
    lfs     f29, FLT_0(0)
    fmr     f30, f29
    fmr     f31, f29
    li      r3, 0xD5D
    bl      pmg_draw_model
    bl      mtx_pop
    getw    r3, sko_picture_frame
    cmpwi   r3, 75
    ble     .L_2B0A0
    li      r3, 4
    putw    r3, sko_picture_step
    li      r3, 0
    putw    r3, sko_picture_frame
    li32    r3, sd_explosion01_16
    bl      sound_play_game
    li32    r3, sd_MountainExplo22
    bl      sound_play_game
.L_2B0A0:
    return

# The second step: draws model 0x10AC, and in the first 17 frames the models of fx16_step_2_film.
# After 110 frames the last step begins.
func    fx16_draw_step_2
    enter
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    li      r3, 0x10AC
    bl      pmg_draw_model
    bl      mtx_pop
    addr    r3, fx16_step_2_film
    getw    r4, sko_picture_frame
    cmpwi   r4, 16
    bgt     .L_2B11C
    mulli   r5, r4, 4
    lwzx    r16, r3, r5
    cmpwi   r16, -1
    beq     .L_2B11C
    bl      mtx_push
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2B11C:
    getw    r4, sko_picture_frame
    cmpwi   r4, 110
    blt     .L_2B144
    li      r4, 0
    putw    r4, sko_picture_frame
    li      r3, 8
    putw    r3, sko_picture_step
.L_2B144:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx16_fade_step
    .float  0.01

entry   fx16_move_0_01
    .float  0.01

entry   fx16_impact_y
    .float  -200.0

entry   fx16_impact_film_y
    .float  -50.0

# What is done in each of the four steps.
# Used by fx16_move.
entry   fx16_move_steps
    .4byte  fx16_move_step_1, fx16_move_step_2, fx16_empty, fx16_empty

# What is drawn in each of them.
# Used by fx16_draw.
entry   fx16_draw_steps
    .4byte  fx16_draw_step_1, fx16_draw_step_2, fx16_empty, fx16_empty

# The ten objects: one model a frame, over and over.
# Used by fx16_draw_step_1.
entry   fx16_object_film
    .4byte  4485, 4500, 4446, 4465, 4404, 4425, 4374, 4389
    .4byte  4340, 4357, 4486, 4501, 4447, 4466, 4405, 4426
    .4byte  4375, 4390, 4341, 4358, 4483, 4498, 4445, 4464
    .4byte  4403, 4424, 4373, 4388, 4339, 4356, 4484, 4499
    .4byte  -1

# The film where one of them came down, ended by -1.
# Used by fx16_draw_step_1.
entry   fx16_impact_film
    .4byte  4335, 4352, 4369, 4251, 4264, 4284, 4306, 4457
    .4byte  4476, 4323, 4336, 4353, 4370, 4252, 4265, 4285
    .4byte  4307, 4458, 4477, 4324, 4337, 4354, 4371, 4253
    .4byte  4266, 4286, 4308, 4459, 4478, 4325, 4338, 4355
    .4byte  4372, 4254, 4267, 4287, 4309, 4460, 4479, 4319
    .4byte  4332, 4349, 4366, 4248, 4262, 4282, 4304, 4455
    .4byte  4474, 4320, 4333, 4350, 4367, 4249, 4263, 4283
    .4byte  4305, 4456, 4475, 4321, 4334, 4351, 4368, 4250
    .4byte  -1

# The second step: 16 models, one a frame.
# Used by fx16_draw_step_2.
entry   fx16_step_2_film
    .4byte  3421, 3421, 4487, 4487, 4467, 4467, 4448, 4448
    .4byte  4433, 4433, 4412, 4412, 4391, 4391, 4376, 4376
    .4byte  -1

# The ten objects, 32 bytes each: start, target, the number of frames between them, and the size.
# Used by fx16_move_step_1, fx16_place_objects.
entry   fx16_object_ways
    .float  1000.0, 2000.0, -2700.0, 0.0, 0.0, -2100.0
    .float  50.0, 1.5, 0.0, 1200.0, -2000.0, -1000.0
    .float  0.0, -2100.0, 20.0, 1.5, 400.0, 1600.0
    .float  -2500.0, -800.0, 0.0, -1100.0, 60.0, 0.1
    .float  400.0, 1000.0, -2100.0, -250.0, 0.0, -1800.0
    .float  50.0, 0.2, 400.0, 800.0, -2500.0, -200.0
    .float  0.0, -2500.0, 60.0, 0.4, 0.0, 150.0
    .float  -2300.0, -150.0, 0.0, -1600.0, 55.0, 0.1
    .float  600.0, 1200.0, -2500.0, 150.0, 0.0, -1400.0
    .float  70.0, 0.1, 1250.0, 1500.0, -2500.0, 250.0
    .float  0.0, -2700.0, 35.0, 0.5, 700.0, 1400.0
    .float  -2500.0, 400.0, 0.0, -2500.0, 60.0, 0.1
    .float  750.0, 1500.0, -2700.0, 500.0, 0.0, -2300.0
    .float  55.0, 0.08, 900.0, 1800.0, -500.0, 800.0
    .float  0.0, -2100.0, 60.0, 0.3, 0.0
