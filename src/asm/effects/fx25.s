/* FUNC 0x2C064 0x2B8 */
/* DATA 0x127D20 */
# Effect 25, the fall into the water, in DAM
#
# Only in the arena DAM. The splash when a fighter falls into the water below the ring, with the
# sound Water00, and from the second round on the moving surface of the water.

    .include "asm.inc"
    .include "model3.inc"
    .include "sound.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx25_setup
    blr

# Clears the twelve words of the effect's state.
func    fx25_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 12
    mtctr   r4
.L_2C08C:
    stwu    r3, 4(r29)
    bdnz    .L_2C08C
    bl      restore_regs
    return

# Each frame: looks for each fighter whether a splash has to start. REPLAY_INT of a fight starts
# it all afresh.
func    fx25_move
    enter
    bl      save_regs
    push    r14, r15
    getw    r3, main_mode_mask
    andis.  r0, r3, 0x300                   # GAME_INT, GAME_DSP
    beq     .L_2C0E8
    getw    r3, sub_mode_mask
    andis.  r0, r3, 0x1                     # REPLAY_INT
    beq     .L_2C0E8
    bl      fx25_init
.L_2C0E8:
    mr      r29, r12
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      fx25_start_splash
    addi    r29, r12, 16
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    bl      fx25_start_splash
    pop     r14, r15
    bl      restore_regs
    return

# Starts the splash at the middle of the body, with the sound Water00, when the fighter r14 is at
# y = -31 or lower. There is only one in a round.
func    fx25_start_splash
    enter
    lfs     f1, 0x98(r14)
    getf    f2, fx25_splash_y               # -31.0
    fcmpu   cr0, f1, f2
    bgt     .L_2C19C
    lhz     r4, 0(r29)
    btst    r4, 0
    bne     .L_2C19C
    li      r3, 0
    sth     r3, 2(r29)
    ori     r3, r3, 0x1
    ori     r3, r3, 0x2
    sth     r3, 0(r29)
    lfs     f1, 0x94(r14)
    lfs     f2, 0x98(r14)
    lfs     f3, 0x9C(r14)
    stfs    f1, 4(r29)
    stfs    f2, 8(r29)
    stfs    f3, 0xC(r29)
    li32    r3, sd_Water00_16
    bl      sound_play_game
.L_2C19C:
    return

# Draws the splashes of both fighters and, from the second round on (round_no), the moving surface
# of the water.
func    fx25_draw
    enter
    bl      save_regs
    mr      r29, r12
    getw    r14, player0_ptr
    getw    r15, player1_ptr
    bl      fx25_draw_splash
    addi    r29, r12, 16
    getw    r14, player1_ptr
    getw    r15, player0_ptr
    bl      fx25_draw_splash
    getb    r3, round_no
    cmpwi   r3, 1
    beq     .L_2C200
    bl      fx25_draw_surface
.L_2C200:
    bl      restore_regs
    return

# Draws the surface of the water: the next model of fx25_surface_film_models, over and over. It
# stands still while the game is stopped.
func    fx25_draw_surface
    enter
    addr    r3, fx25_surface_film_models
    geth    r4, fx25_surface_film
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2C24C
    li      r4, 0
    puth    r4, fx25_surface_film
    lwzx    r16, r3, r4
.L_2C24C:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2C268
    addi    r4, r4, 4
    puth    r4, fx25_surface_film
.L_2C268:
    lfs     f29, FLT_0(0)
    lfs     f30, FLT_0(0)
    lfs     f31, FLT_0(0)
    addi    r3, r16, 0
    bl      pmg_draw_model
    return

# Draws a splash, if there is one: the next model of fx25_splash_film at the place where the
# fighter went in. It ends at the -1 of the list and stands still while the game is stopped.
func    fx25_draw_splash
    enter
    lhz     r3, 0(r29)
    btst    r3, 0
    beq     .L_2C30C
    btst    r3, 1
    beq     .L_2C30C
    addr    r3, fx25_splash_film
    lhz     r4, 2(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_2C2D4
    lhz     r5, 0(r29)
    rlwinm  r5, r5, 0, ~0x2
    sth     r5, 0(r29)
    b       .L_2C30C
.L_2C2D4:
    getw    r6, debug_switches
    btst    r6, 26                          # game stopped
    bne     .L_2C2F0
    lhz     r7, 2(r29)
    addi    r7, r7, 4
    sth     r7, 2(r29)
.L_2C2F0:
    bl      mtx_push
    lfs     f29, 4(r29)
    lfs     f30, 8(r29)
    lfs     f31, 0xC(r29)
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_2C30C:
    return

# ---- constants and tables --------------------------------------------------------------

    .data

entry   fx25_splash_y
    .float  -31.0

# A splash: one model a frame, ended by -1.
# Used by fx25_draw_splash.
entry   fx25_splash_film
    .4byte  3860, 3856, 3866, 3863, 3872, 3869, 3878, 3875
    .4byte  3884, 3881, 3861, 3857, 3867, 3864, 3873, 3870
    .4byte  3879, 3876, 3885, 3882, 3858, 3854, 3865, 3862
    .4byte  3871, 3868, 3877, 3874, 3883, 3880, 3859, 3855
    .4byte  -1

# The surface of the water: one model a frame, over and over.
# Used by fx25_draw_surface.
entry   fx25_surface_film_models
    .4byte  3838, 3838, 3842, 3842, 3846, 3846, 3823, 3823
    .4byte  3826, 3826, 3829, 3829, 3832, 3832, 3849, 3849
    .4byte  3852, 3852, 3834, 3834, 3837, 3837, 3841, 3841
    .4byte  3845, 3845, 3822, 3822, 3825, 3825, 3828, 3828
    .4byte  3831, 3831, 3848, 3848, 3851, 3851, 3836, 3836
    .4byte  3840, 3840, 3844, 3844, 3847, 3847, 3824, 3824
    .4byte  3827, 3827, 3830, 3830, 3833, 3833, 3850, 3850
    .4byte  3853, 3853, 3835, 3835, 3839, 3839, 3843, 3843
    .4byte  -1
