/* RODATA 0x74B80 */
# Tables for hits and for drawing the fighters
#
# What the routines in hit.s, move.s, fighter_draw.s and camera.s look up, and the messages for a
# display list that has grown too long.

    .include "asm.inc"

    .section .rodata

# The end of the compiled code: the linker's global offset table, empty. GNU ld puts a blrl in the
# word before the table, for code that finds it with bl, and _DYNAMIC (0 here) in its first word.
# Nothing uses it.
entry   global_offset_table
    .4byte  0x4E800021, 0x00000000, 0x00000000, 0x00000000

# Used by pmg_end_frame.
string  pmg_error_too_many_text, "PMG ERROR:TOO MANY VIEWPORT"

# Used by pmg_end_frame.
string  pmg_error_too_many_text_2, "PMG ERROR:TOO MANY CULLING NODE"

# Used by pmg_end_frame.
string  pmg_error_too_many_text_3, "PMG ERROR:TOO MANY MATRIX"

# Used by pmg_end_frame.
string  pmg_error_too_many_text_4, "PMG ERROR:TOO MANY MEMCPY_SCRIPT"

# Used by pmg_end_frame.
string  pmg_error_too_many_text_5, "PMG ERROR:TOO MANY SIBTBL_?"

# Used by pmg_end_frame.
string  pmg_error_too_many_text_6, "PMG ERROR:TOO MANY SIBTBL_15"

# The places of 28 points in a fighter's record, three numbers each: copy_player_vectors copies from
# here.
# Used by copy_player_vectors.
entry   vector_sources
    .2byte  25436, 25484, 25580, 25628, 25676, 25724, 25772, 25820, 25868, 25916, 25964, 26060
    .2byte  26156, 26204, 26252, 26396, 26444, 26492, 25532, 26012, 26108, 26300, 26348, 26540
    .2byte  26588, 26684

# And here are the places it copies them to.
# Used by copy_player_vectors.
entry   vector_targets
    .2byte  25064, 25076, 25100, 25112, 25124, 25136, 25148, 25160, 25172, 25184, 25196, 25220
    .2byte  25244, 25256, 25268, 25304, 25316, 25328, 25088, 25208, 25232, 25280, 25292, 25340
    .2byte  25352, 25376

# Used by calc_lying_direction.
entry   chest_axes_old
    .float  0.0, -1.0, 0.0, 1.0, 0.0, 0.0

# Used by calc_lying_direction.
entry   foot_axes_old
    .float  0.0, 0.0, 1.0, 0.0, 1.0, 0.0

# 32 models for the mark cam_test_marker draws, then 32 numbers that belong to them. Only the first
# is ever drawn.
# Used by cam_test_marker.
entry   cam_test_marker_models
    .2byte  4756, 4682, 4683, 4756, 4756, 4697, 4756, 4756, 4618, 4714, 4756, 4756
    .2byte  4810, 4619, 4756, 4756, 4756, 4619, 4756, 4756, 4756, 4756, 4756, 4756
    .2byte  4756, 4756, 4756, 4756, 4756, 4756, 4756, 4756
    .float  -0.08, 0.0, 0.0, 0.0, 0.0, 0.0
    .float  0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    .float  -0.01, 0.0, 0.04, 0.0, 0.0, 0.0
    .float  -0.12, 0.0, 0.0, 0.0, 0.0, 0.0
    .float  0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    .float  0.0, 0.0

# The models of the 32 balls of the hit test, drawn for debugging only.
# Used by draw_body_balls.
entry   body_ball_models
    .2byte  4682, 4618, 4683, 4697, 4714, 4619, 4810, 4683, 4697, 4714, 4619, 4810
    .2byte  4683, 4697, 4714, 4619, 4810, 4682, 4618, 4683, 4697, 4714, 4619, 4810
    .2byte  4682, 4618, 4683, 4697, 4682, 4618, 4682, 4618

# Which armour protects the place a blow of this kind hits: the upper part, the lower part
# or both.
# Used by adjust_for_armor.
entry   armor_hit_jumps
    .4byte  armor_hit_upper, armor_hit_both, armor_hit_lower, armor_hit_both, armor_hit_both, armor_hit_lower
    .4byte  armor_hit_lower, armor_hit_upper, armor_hit_upper, armor_hit_lower, 0

# How many frames the fighter who blocks a blow is free again before the one who struck, by 0x1A75 of
# the attacker; less than 0 means after.
# Used by calc_stun_guarded.
entry   guard_frame_gaps
    .2byte  -4, -1, 8, 0, 14, 8, 12, -3, 0, 0, 0

# The same when bit 13 of 0x1A5E is set.
# Used by calc_stun_guarded.
entry   guard_frame_gaps_2
    .2byte  -5, -3, 6, -2, 14, 6, 10, -4, 0, 0, 0

# What a hit does by the strength of the blow, 13 kinds: eleven factors and four angles.
# Used by apply_attack_hit.
entry   strength_effects
    .float  1.0, 1.0, 1.1, 1.5, 2.0, 2.2, 2.0, 1.0, 1.0, 1.0, 1.0; .2byte  10240, 11520, 8448, 11520
    .float  1.0, 1.0, 1.1, 4.0, 5.0, 2.0, 3.0, 1.0, 1.0, 1.1, 1.0; .2byte  15616, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 4.0, 5.0, 2.0, 3.0, 1.0, 1.0, 1.25, 1.1; .2byte  15616, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 0.05, 0.05, 0.05, 0.05, 1.0, 1.0, 1.0, 1.0; .2byte  0, 0, 0, 0
    .float  1.0, 1.0, 1.1, 4.0, 5.0, 2.0, 3.0, 1.0, 1.0, 1.25, 1.1; .2byte  15616, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 20.0, 34.0, 34.0, 38.0, 1.0, 1.0, 1.25, 2.2; .2byte  3584, 3584, 2048
        .2byte  2560
    .float  1.0, 1.0, 1.1, 8.0, 13.0, 3.0, 4.0, 1.0, 1.0, 1.5, 1.5; .2byte  13824, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 1.2, 1.4, 1.0, 1.4, 1.0, 1.0, 1.0, 1.0; .2byte  14336, 15616, 12032
        .2byte  15616
    .float  1.0, 1.0, 1.1, 8.0, 9.0, 6.0, 8.0, 1.0, 1.0, 1.5, 1.1; .2byte  15616, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 14.0, 18.0, 16.0, 16.0, -1.0, -1.0, 1.0, 1.0; .2byte  15616, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 3.0, 4.0, 16.0, 16.0, 1.0, -1.0, 1.0, 1.0; .2byte  14336, 15616, 15616
        .2byte  15616
    .float  1.0, 1.0, 1.1, 14.0, 18.0, 14.0, 18.0, 1.0, 1.0, 1.25, 3.0; .2byte  4608, 4096, 4096
        .2byte  4096
    .float  1.0, 1.0, 1.1, 10.0, 10.0, 14.0, 14.0, 1.0, 1.0, 1.0, 1.0; .2byte  16368, 16368, 16128
        .2byte  16128

entry   blow_push_scale
    .float  0.0025

# The steepest angle a blow can throw someone up at: 0x4000, straight up. The other numbers are not
# used.
# Used by apply_attack_hit.
entry   max_throw_up_angle
    .2byte  16384, 0, 0, 255, 0, -256, -256, 0, 0, 0, -256, -1
    .2byte  -256, 0, 0, 0

# 1 where the strength of the blow (the attacker's field strength) is of the hard kind.
# Used by apply_attack_hit.
entry   strength_is_hard
    .byte   0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0
