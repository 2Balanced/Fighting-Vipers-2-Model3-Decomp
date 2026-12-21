/* FUNC 0x28610 0x29C */
/* DATA 0x126BB0 */
# Effect 9, moving pictures around the arena, in FURNACE
#
# Only in the arena FURNACE. Flat moving pictures that stand around the arena, like those of
# effect 6: fx09_pictures lists the place, direction and size of each and which of two films runs.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx09_setup
    blr

# Clears the effect's records and lets each of the three pictures begin somewhere in the first 32
# models of its film, at random.
func    fx09_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 64
    mtctr   r4
.L_28638:
    stwu    r3, 4(r29)
    bdnz    .L_28638
    li      r3, 0
    putb    r3, fx09_count
    mr      r29, r12
    li      r16, 3
.L_28654:
    bl      rand_next
    andi.   r3, r3, 0x1F
    mulli   r3, r3, 4
    sth     r3, 0(r29)
    addi    r29, r29, 24
    addic.  r16, r16, -1
    bne-    .L_28654
    bl      restore_regs
    return

# Fills the records of the pictures, 24 bytes each, from the table fx09_pictures, 20 bytes each:
# place, size, angle, and which of the two films runs. The last one has -1 at 0x12. fx09_count
# counts them.
func    fx09_move
    enter
    bl      save_regs
    li      r3, 0
    putb    r3, fx09_count
    addr    r28, fx09_pictures
    mr      r29, r12
.L_286AC:
    getb    r3, fx09_count
    addi    r3, r3, 1
    putb    r3, fx09_count
    lfs     f1, 0(r28)
    lfs     f2, 4(r28)
    lfs     f3, 8(r28)
    lfs     f4, 0xC(r28)
    lhz     r16, 0x10(r28)
    lbz     r17, 0x13(r28)
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
    stfs    f4, 0x14(r29)
    sth     r16, 2(r29)
    stb     r17, 4(r29)
    lbz     r18, 0x12(r28)
    extsb   r18, r18
    addi    r29, r29, 24
    addi    r28, r28, 20
    cmpwi   r18, -1
    bne-    .L_286AC
    bl      restore_regs
    return

# Draws all the pictures, fx09_count of them.
func    fx09_draw
    enter
    bl      save_regs
    mr      r29, r12
    getb    r30, fx09_count
.L_28738:
    bl      fx09_draw_picture
    addi    r29, r29, 24
    addic.  r30, r30, -1
    bne-    .L_28738
    bl      restore_regs
    return

# Draws one picture: the next model of its film (fx09_film_1, or fx09_film_2 if the byte at 4
# isn't 0), at its place, turned about Y and as large as its record says. At the -1 of the list
# the film begins again. It stands still while the game is stopped.
func    fx09_draw_picture
    enter
    addr    r3, fx09_film_1
    lhz     r4, 0(r29)
    lbz     r5, 4(r29)
    cmpwi   r5, 0
    beq     .L_287C4
    addr    r3, fx09_film_2
    lhz     r4, 6(r29)
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_287A8
    li      r4, 0
    sth     r4, 6(r29)
    lwzx    r16, r3, r4
    b       .L_287F8
.L_287A8:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_287F8
    addi    r4, r4, 4
    sth     r4, 6(r29)
    b       .L_287F8
.L_287C4:
    lwzx    r16, r3, r4
    cmpwi   r16, -1
    bne     .L_287E0
    li      r4, 0
    sth     r4, 0(r29)
    lwzx    r16, r3, r4
    b       .L_287F8
.L_287E0:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_287F8
    addi    r4, r4, 4
    sth     r4, 0(r29)
.L_287F8:
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 8(r29)
    lfs     f30, 0xC(r29)
    lfs     f31, 0x10(r29)
    lhz     r3, 2(r29)
    bl      mtx_rot_y
    lfs     f1, 0x14(r29)
    fmr     f2, f1
    fmr     f3, f1
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# The same as fx06_draw_at_variables. Nothing calls it.
func    fx09_draw_at_variables
    enter
    bl      mtx_push
    getf    f29, fx_xpos
    getf    f30, fx_ypos
    getf    f31, fx_zpos
    geth    r17, fx_ang
    addi    r3, r17, 0
    bl      mtx_rot_y
    getf    f1, fx_x_scale
    getf    f2, fx_y_scale
    lfs     f3, FLT_1(0)
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
    return

# ---- constants and tables --------------------------------------------------------------

    .data

# The first of the two films: one model a frame; at the -1 it begins again.
# Used by fx09_draw_picture.
entry   fx09_film_1
    .4byte  2981, 2981, 2976, 2976, 2971, 2971, 2966, 2966
    .4byte  2961, 2961, 2956, 2956, 2951, 2951, 2946, 2946
    .4byte  2942, 2942, 2985, 2985, 2980, 2980, 2975, 2975
    .4byte  2970, 2970, 2965, 2965, 2960, 2960, 2955, 2955
    .4byte  2950, 2950, 2945, 2945, 2941, 2941, 2987, 2987
    .4byte  2983, 2983, 2978, 2978, 2973, 2973, 2968, 2968
    .4byte  2963, 2963, 2958, 2958, 2953, 2953, 2948, 2948
    .4byte  2944, 2944, 2986, 2986, 2982, 2982, 2977, 2977
    .4byte  2972, 2972, 2967, 2967, 2962, 2962, 2957, 2957
    .4byte  2952, 2952, 2947, 2947, 2943, 2943, 2988, 2988
    .4byte  2984, 2984, 2979, 2979, 2974, 2974, 2969, 2969
    .4byte  2964, 2964, 2959, 2959, 2954, 2954, 2949, 2949
    .4byte  -1

# The second one.
# Used by fx09_draw_picture.
entry   fx09_film_2
    .4byte  3202, 3202, 3195, 3195, 3216, 3216, 3209, 3209
    .4byte  3228, 3228, 3222, 3222, 3240, 3240, 3234, 3234
    .4byte  3252, 3252, 3246, 3246, 3203, 3203, 3196, 3196
    .4byte  3217, 3217, 3210, 3210, 3229, 3229, 3223, 3223
    .4byte  3241, 3241, 3235, 3235, 3253, 3253, 3247, 3247
    .4byte  3200, 3200, 3193, 3193, 3214, 3214, 3207, 3207
    .4byte  3226, 3226, 3220, 3220, 3238, 3238, 3232, 3232
    .4byte  3250, 3250, 3244, 3244, 3201, 3201, 3194, 3194
    .4byte  3215, 3215, 3208, 3208, 3227, 3227, 3221, 3221
    .4byte  3239, 3239, 3233, 3233, 3251, 3251, 3245, 3245
    .4byte  3198, 3198, 3191, 3191, 3212, 3212, 3205, 3205
    .4byte  3224, 3224, 3218, 3218, 3236, 3236, 3230, 3230
    .4byte  3248, 3248, 3242, 3242, 3199, 3199, 3192, 3192
    .4byte  3213, 3213, 3206, 3206, 3225, 3225, 3219, 3219
    .4byte  3237, 3237, 3231, 3231, 3249, 3249, 3243, 3243
    .4byte  3197, 3197, 3190, 3190, 3211, 3211, 3204, 3204
    .4byte  -1

# The pictures, 20 bytes each: place, size, direction, -1 in the last one, number of the film.
# Used by fx09_move.
entry   fx09_pictures
    .float  12.8, 1.8, 14.8, 1.0; .2byte  -32768; .byte   0, 0
    .float  9.0, 1.8, 16.9, 1.0; .2byte  -32768; .byte   0, 0
    .float  5.2, 1.7, 19.4, 1.0; .2byte  -32768; .byte   0, 0
    .float  0.0, 0.0, 0.0, 1.0; .2byte  -32768; .byte   -1, 1
    .space  8
