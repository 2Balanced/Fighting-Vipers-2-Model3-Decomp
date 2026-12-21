/* FUNC 0x26488 0x2A0 */
/* DATA 0x125A00 */
# Effect 6, moving pictures around the arena, in WESTERN
#
# Only in the arena WESTERN. Flat moving pictures that stand around the arena. fx06_pictures lists
# them: the place, width and height, the direction and which of seven films runs. Each film is a
# long list of models that starts again at its end.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Does nothing: this effect has nothing to prepare when the program starts.
func    fx06_setup
    blr

# Clears the effect's records and lets each picture begin somewhere in the first 32 models of its
# film, at random.
func    fx06_init
    enter
    bl      save_regs
    mr      r29, r12
    li      r3, 0
    addi    r29, r29, -4
    li      r4, 480
    mtctr   r4
.L_264B0:
    stwu    r3, 4(r29)
    bdnz    .L_264B0
    li      r3, 0
    putb    r3, fx_object_count
    lfs     f1, FLT_1(0)
    putf    f1, fx_x_scale
    putf    f1, fx_y_scale
    addr    r28, fx06_pictures
    mr      r29, r12
.L_264E4:
    bl      rand_next
    andi.   r3, r3, 0x1F
    mulli   r3, r3, 4
    sth     r3, 0(r29)
    lbz     r17, 0x17(r28)
    extsb   r17, r17
    addi    r29, r29, 32
    addi    r28, r28, 24
    cmpwi   r17, -1
    bne-    .L_264E4
    bl      restore_regs
    return

# Fills the records of the effect's objects, 32 bytes each, from the table fx06_pictures, 24 bytes
# each: place and size, an angle, and which list of models in fx06_films. The last one has -1 at
# 0x17. fx_object_count counts them.
func    fx06_move
    enter
    bl      save_regs
    addr    r28, fx06_pictures
    mr      r29, r12
    li      r3, 0
    putb    r3, fx_object_count
.L_26548:
    getb    r3, fx_object_count
    addi    r3, r3, 1
    putb    r3, fx_object_count
    lfs     f1, 0(r28)
    lfs     f2, 4(r28)
    lfs     f3, 8(r28)
    lfs     f4, 0xC(r28)
    lfs     f5, 0x10(r28)
    lhz     r16, 0x14(r28)
    lbz     r18, 0x16(r28)
    bl      fx06_set_picture
    lbz     r17, 0x17(r28)
    extsb   r17, r17
    addi    r29, r29, 32
    addi    r28, r28, 24
    cmpwi   r17, -1
    bne-    .L_26548
    bl      restore_regs
    return

# Fills one record: place, width and height from f1 to f5, the angle r16, and the film number r18
# of fx06_films.
func    fx06_set_picture
    addr    r4, fx06_films
    mulli   r5, r18, 4
    lwzx    r3, r4, r5
    stw     r3, 0x1C(r29)
    stfs    f1, 8(r29)
    stfs    f2, 0xC(r29)
    stfs    f3, 0x10(r29)
    stfs    f4, 0x14(r29)
    stfs    f5, 0x18(r29)
    sth     r16, 4(r29)
    blr

# Draws all the pictures, fx_object_count of them.
func    fx06_draw
    enter
    bl      save_regs
    mr      r29, r12
    getb    r30, fx_object_count
    cmpwi   r30, 0
    ble     .L_2660C
.L_265FC:
    bl      fx06_draw_picture
    addi    r29, r29, 32
    addic.  r30, r30, -1
    bne-    .L_265FC
.L_2660C:
    bl      restore_regs
    return

# Draws one picture: the next model of its film, at its place, turned about Y and made as wide and
# as high as its record says. At the -1 of the list the film begins again. It stands still while
# the game is stopped.
func    fx06_draw_picture
    enter
    lwz     r5, 0x1C(r29)
    cmpwi   r5, 0
    beq     .L_266AC
    lhz     r4, 0(r29)
    lwzx    r16, r5, r4
    cmpwi   r16, -1
    bne     .L_2665C
    li      r4, 0
    sth     r4, 0(r29)
    lwz     r16, 0x1C(r29)
    lwzx    r16, r16, r4
    b       .L_26674
.L_2665C:
    getw    r3, debug_switches
    btst    r3, 26                          # game stopped
    bne     .L_26674
    addi    r4, r4, 4
    sth     r4, 0(r29)
.L_26674:
    bl      mtx_push
    bl      mtx_identity
    lfs     f29, 8(r29)
    lfs     f30, 0xC(r29)
    lfs     f31, 0x10(r29)
    lhz     r3, 4(r29)
    bl      mtx_rot_y
    lfs     f1, 0x14(r29)
    lfs     f2, 0x18(r29)
    lfs     f3, FLT_1(0)
    bl      mtx_scale
    addi    r3, r16, 0
    bl      pmg_draw_model
    bl      mtx_pop
.L_266AC:
    return

# Draws model r16 at the place fx_xpos to fx_zpos, turned about Y by fx_ang, fx_x_scale times as
# wide and fx_y_scale times as high. Nothing calls it.
func    fx06_draw_at_variables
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

# The seven films by number.
# Used by fx06_set_picture, fx37_fill_objects.
entry   fx06_films
    .4byte  fx06_film_0, fx06_film_1, fx06_film_2, fx06_film_3, fx06_film_4, fx06_film_5
    .4byte  fx06_film_6

# The films: one model a frame; at the -1 they begin again. This is number 0.
entry   fx06_film_0
    .4byte  2821, 2821, 2811, 2811, 2841, 2841, 2831, 2831
    .4byte  2861, 2861, 2851, 2851, 2881, 2881, 2871, 2871
    .4byte  2899, 2899, 2891, 2891, 2820, 2820, 2810, 2810
    .4byte  2840, 2840, 2830, 2830, 2860, 2860, 2850, 2850
    .4byte  2880, 2880, 2870, 2870, 2898, 2898, 2890, 2890
    .4byte  2819, 2819, 2809, 2809, 2839, 2839, 2829, 2829
    .4byte  2859, 2859, 2849, 2849, 2879, 2879, 2869, 2869
    .4byte  2897, 2897, 2889, 2889, 2818, 2818, 2808, 2808
    .4byte  2838, 2838, 2828, 2828, 2858, 2858, 2848, 2848
    .4byte  2878, 2878, 2868, 2868, 2896, 2896, 2888, 2888
    .4byte  2822, 2822, 2812, 2812, 2842, 2842, 2832, 2832
    .4byte  2862, 2862, 2852, 2852, 2882, 2882, 2872, 2872
    .4byte  -1

entry   fx06_film_1
    .4byte  2826, 2826, 2816, 2816, 2846, 2846, 2836, 2836
    .4byte  2866, 2866, 2856, 2856, 2886, 2886, 2876, 2876
    .4byte  2903, 2903, 2895, 2895, 2825, 2825, 2815, 2815
    .4byte  2845, 2845, 2835, 2835, 2865, 2865, 2855, 2855
    .4byte  2885, 2885, 2875, 2875, 2902, 2902, 2894, 2894
    .4byte  2824, 2824, 2814, 2814, 2844, 2844, 2834, 2834
    .4byte  2864, 2864, 2854, 2854, 2884, 2884, 2874, 2874
    .4byte  2901, 2901, 2893, 2893, 2823, 2823, 2813, 2813
    .4byte  2843, 2843, 2833, 2833, 2863, 2863, 2853, 2853
    .4byte  2883, 2883, 2873, 2873, 2900, 2900, 2892, 2892
    .4byte  2827, 2827, 2817, 2817, 2847, 2847, 2837, 2837
    .4byte  2867, 2867, 2857, 2857, 2887, 2887, 2877, 2877
    .4byte  -1

entry   fx06_film_4
    .4byte  3043, 3043, 3033, 3033, 3023, 3023, 3013, 3013
    .4byte  3083, 3083, 3073, 3073, 3063, 3063, 3053, 3053
    .4byte  3005, 3005, 2997, 2997, 3044, 3044, 3034, 3034
    .4byte  3024, 3024, 3014, 3014, 3084, 3084, 3074, 3074
    .4byte  3064, 3064, 3054, 3054, 3006, 3006, 2998, 2998
    .4byte  3045, 3045, 3035, 3035, 3025, 3025, 3015, 3015
    .4byte  3085, 3085, 3075, 3075, 3065, 3065, 3055, 3055
    .4byte  3007, 3007, 2999, 2999, 3046, 3046, 3036, 3036
    .4byte  3026, 3026, 3016, 3016, 3086, 3086, 3076, 3076
    .4byte  3066, 3066, 3056, 3056, 3008, 3008, 3000, 3000
    .4byte  3047, 3047, 3037, 3037, 3027, 3027, 3017, 3017
    .4byte  3087, 3087, 3077, 3077, 3067, 3067, 3057, 3057
    .4byte  -1

entry   fx06_film_5
    .4byte  3048, 3048, 3038, 3038, 3028, 3028, 3018, 3018
    .4byte  3088, 3088, 3078, 3078, 3068, 3068, 3058, 3058
    .4byte  3009, 3009, 3001, 3001, 3049, 3049, 3039, 3039
    .4byte  3029, 3029, 3019, 3019, 3089, 3089, 3079, 3079
    .4byte  3069, 3069, 3059, 3059, 3010, 3010, 3002, 3002
    .4byte  3050, 3050, 3040, 3040, 3030, 3030, 3020, 3020
    .4byte  3090, 3090, 3080, 3080, 3070, 3070, 3060, 3060
    .4byte  3011, 3011, 3003, 3003, 3051, 3051, 3041, 3041
    .4byte  3031, 3031, 3021, 3021, 3091, 3091, 3081, 3081
    .4byte  3071, 3071, 3061, 3061, 3012, 3012, 3004, 3004
    .4byte  3052, 3052, 3042, 3042, 3032, 3032, 3022, 3022
    .4byte  3092, 3092, 3082, 3082, 3072, 3072, 3062, 3062
    .4byte  -1

entry   fx06_film_2
    .4byte  3159, 3159, 3169, 3169, 3179, 3179, 3189, 3189
    .4byte  3119, 3119, 3129, 3129, 3139, 3139, 3149, 3149
    .4byte  3101, 3101, 3109, 3109, 3158, 3158, 3168, 3168
    .4byte  3178, 3178, 3188, 3188, 3118, 3118, 3128, 3128
    .4byte  3138, 3138, 3148, 3148, 3100, 3100, 3108, 3108
    .4byte  3157, 3157, 3167, 3167, 3177, 3177, 3187, 3187
    .4byte  3117, 3117, 3127, 3127, 3137, 3137, 3147, 3147
    .4byte  3099, 3099, 3107, 3107, 3156, 3156, 3166, 3166
    .4byte  3176, 3176, 3186, 3186, 3116, 3116, 3126, 3126
    .4byte  3136, 3136, 3146, 3146, 3098, 3098, 3106, 3106
    .4byte  3155, 3155, 3165, 3165, 3175, 3175, 3185, 3185
    .4byte  3115, 3115, 3125, 3125, 3135, 3135, 3145, 3145
    .4byte  -1

entry   fx06_film_3
    .4byte  3154, 3154, 3164, 3164, 3174, 3174, 3184, 3184
    .4byte  3114, 3114, 3124, 3124, 3134, 3134, 3144, 3144
    .4byte  3097, 3097, 3105, 3105, 3153, 3153, 3163, 3163
    .4byte  3173, 3173, 3183, 3183, 3113, 3113, 3123, 3123
    .4byte  3133, 3133, 3143, 3143, 3096, 3096, 3104, 3104
    .4byte  3152, 3152, 3162, 3162, 3172, 3172, 3182, 3182
    .4byte  3112, 3112, 3122, 3122, 3132, 3132, 3142, 3142
    .4byte  3095, 3095, 3103, 3103, 3151, 3151, 3161, 3161
    .4byte  3171, 3171, 3181, 3181, 3111, 3111, 3121, 3121
    .4byte  3131, 3131, 3141, 3141, 3094, 3094, 3102, 3102
    .4byte  3150, 3150, 3160, 3160, 3170, 3170, 3180, 3180
    .4byte  3110, 3110, 3120, 3120, 3130, 3130, 3140, 3140
    .4byte  -1

entry   fx06_film_6
    .4byte  3290, 3290, 3285, 3285, 3300, 3300, 3295, 3295
    .4byte  3270, 3270, 3265, 3265, 3280, 3280, 3275, 3275
    .4byte  3260, 3260, 3256, 3256, 3291, 3291, 3286, 3286
    .4byte  3301, 3301, 3296, 3296, 3271, 3271, 3266, 3266
    .4byte  3281, 3281, 3276, 3276, 3261, 3261, 3257, 3257
    .4byte  3288, 3288, 3283, 3283, 3298, 3298, 3293, 3293
    .4byte  3268, 3268, 3263, 3263, 3278, 3278, 3273, 3273
    .4byte  3258, 3258, 3254, 3254, 3289, 3289, 3284, 3284
    .4byte  3299, 3299, 3294, 3294, 3269, 3269, 3264, 3264
    .4byte  3279, 3279, 3274, 3274, 3259, 3259, 3255, 3255
    .4byte  3287, 3287, 3282, 3282, 3297, 3297, 3292, 3292
    .4byte  3267, 3267, 3262, 3262, 3277, 3277, 3272, 3272
    .4byte  -1

# The pictures, 24 bytes each: place, width, height, direction, number of the film, -1 in the last
# one.
# Used by fx06_init, fx06_move.
entry   fx06_pictures
    .float  -17.0, 0.0, -6.8, 1.5, 1.5; .2byte  16384, 0
    .float  -15.8, 3.0, -11.5, 2.4, 2.4; .2byte  16384, 512
    .float  -18.0, 0.0, -10.0, 3.6, 1.8; .2byte  16384, 256
    .float  -15.4, 4.5, -9.2, 3.6, 1.8; .2byte  16384, 1280
    .float  -16.7, 0.0, -1.0, 1.6, 1.44; .2byte  16384, 0
    .float  -15.9, 4.4, -3.2, 1.8, 1.44; .2byte  16384, 256
    .float  -17.0, 0.0, -1.8, 2.5, 2.0; .2byte  16384, 768
    .float  -15.8, 3.8, -1.4, 3.0, 2.4; .2byte  16384, 512
    .float  -17.8, 0.0, 5.6, 1.8, 1.2; .2byte  16384, 512
    .float  -15.4, 2.8, 5.0, 1.8, 1.2; .2byte  16384, 0
    .float  -16.7, 0.0, 10.6, 2.4, 1.8; .2byte  16384, 0
    .float  -15.1, 4.2, 9.3, 2.4, 1.8; .2byte  16384, 1024
    .float  -17.4, 0.2, 9.4, 2.8, 2.4; .2byte  16384, 768
    .float  21.2, 1.6, 7.1, 3.0, 3.0; .2byte  -16384, 1280
    .float  14.5, 2.7, 8.7, 3.0, 3.0; .2byte  -16384, 1280
    .float  15.0, 4.9, 11.5, 3.0, 3.0; .2byte  -16384, 1024
    .float  14.7, 2.6, 12.6, 2.3, 1.2; .2byte  -16384, 512
    .float  14.5, 0.0, 13.8, 1.5, 1.5; .2byte  -16384, 512
    .float  15.0, 1.0, 9.4, 1.5, 1.5; .2byte  -16384, 0
    .float  14.3, 2.7, 6.7, 1.4, 1.0; .2byte  -16384, 0
    .float  14.6, 0.0, 5.8, 1.0, 0.8; .2byte  -16384, 0
    .float  14.2, 0.1, 6.9, 1.2, 1.2; .2byte  -16384, 256
    .float  14.2, 0.0, 12.0, 1.4, 1.2; .2byte  -16384, 768
    .float  14.3, 0.0, 10.4, 1.0, 0.8; .2byte  -16384, 0
    .float  14.2, 0.0, 15.2, 1.0, 0.8; .2byte  -16384, 256
    .float  17.4, 1.5, -8.9, 3.0, 3.0; .2byte  -16384, 1024
    .float  13.9, 1.5, -8.8, 2.5, 2.5; .2byte  -16384, 1280
    .float  17.5, -0.2, -5.2, 1.0, 0.8; .2byte  -16384, 0
    .float  15.7, 0.0, -6.4, 1.4, 1.2; .2byte  -12744, 0
    .float  14.8, 0.0, -8.2, 1.2, 0.8; .2byte  -12744, 256
    .float  14.8, 0.0, -9.6, 1.2, 1.0; .2byte  -12744, 0
    .float  13.2, -0.2, -12.1, 1.0, 0.7; .2byte  -12744, 512
    .float  13.2, 0.0, -9.6, 1.2, 1.0; .2byte  -12744, 768
    .float  16.7, -0.2, -20.6, 1.4, 1.2; .2byte  -9104, 0
    .float  15.0, -0.2, -22.4, 2.0, 1.7; .2byte  -6374, 256
    .float  18.4, -0.2, -19.0, 2.0, 1.5; .2byte  -10014, 256
    .float  21.2, 1.6, -20.1, 3.5, 2.5; .2byte  -16384, 0
    .float  13.5, -0.2, -22.8, 1.0, 1.0; .2byte  -4008, 0
    .float  18.7, -0.2, -3.1, 1.0, 0.8; .2byte  -16384, 0
    .float  18.3, -0.2, 0.0, 2.5, 2.0; .2byte  -16384, 1280
    .float  13.7, -0.2, 18.8, 2.0, 2.5; .2byte  -22754, 512
    .float  13.4, -0.2, 17.3, 1.0, 0.8; .2byte  -20024, 768
    .float  11.9, -0.2, 19.6, 1.2, 0.9; .2byte  -24574, 768
    .float  17.3, 1.9, 21.0, 3.0, 3.0; .2byte  -32768, 1280
    .float  4.5, 2.1, -19.1, 1.4, 1.2; .2byte  0, 768
    .float  3.5, 3.0, -19.4, 5.0, 4.1; .2byte  0, 1024
    .float  2.2, 0.0, -18.0, 1.4, 1.2; .2byte  0, 0
    .float  0.0, 0.0, -19.0, 2.0, 1.2; .2byte  0, 768
    .float  -2.2, 0.0, -18.0, 1.2, 1.5; .2byte  0, 256
    .float  6.3, 0.0, -19.2, 1.5, 1.0; .2byte  0, 1024
    .float  7.9, 0.0, -20.4, 1.0, 1.0; .2byte  0, 768
    .float  -7.4, 2.0, -20.8, 2.5, 3.3; .2byte  0, 1024
    .float  -2.8, 3.7, -19.3, 3.4, 2.4; .2byte  0, 1280
    .float  9.4, 3.6, -22.5, 2.0, 2.5; .2byte  0, 1280
    .float  -4.6, 0.0, -18.7, 0.9, 0.6; .2byte  0, 768
    .float  -5.8, 0.0, -18.8, 0.9, 0.7; .2byte  0, 0
    .float  -7.0, 0.0, -18.8, 1.0, 1.0; .2byte  0, 256
    .float  -8.5, 0.0, -19.0, 1.2, 0.9; .2byte  -3280, 0
    .float  -9.9, 0.0, -19.5, 1.0, 0.7; .2byte  -4096, 511
