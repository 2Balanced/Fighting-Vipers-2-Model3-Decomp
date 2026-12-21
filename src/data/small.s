/* RODATA 0x8CE90 */
# Small tables
#
# Tables of the sound ROM check, of the picture after a super knock-out and of the test mode.

    .include "asm.inc"

    .section .rodata

# What crom_bank writes into the board's bank register for each of the eight banks.
# Used by crom_bank.
entry   crom_bank_values
    .byte   255, 253, 251, 249, 254, 252, 250, 248

# The picture that follows a super K.O. (13 to 18: FINISH00 to FINISH05), by the stage.
# Used by sko_pick_picture.
entry   sko_picture_by_stage
    .byte   13, 13, 14, 16, 18, 17, 15, 14, 16, 13, 14, 14, 17, 0, 0, 0

# The same by the number of wins in a row (win_streak), for two players.
# Used by sko_pick_picture.
entry   sko_picture_by_streak
    .byte   13, 13, 13, 13, 14, 14, 14, 15, 15, 15, 17, 17, 17, 16, 16, 16

# The same by the number of the match, for the survival mode.
# Used by sko_pick_picture.
entry   sko_picture_by_match
    .byte   13, 14, 15, 16, 17, 13, 14, 15, 16, 17, 13, 14, 15, 16, 18, 17
    .byte   16, 0, 0, 0

# Test mode, the viewer of the models: how far one step goes.
# Used by test_mode_screens.
entry   model_view_steps
    .float  0.1, 1.0, 5.0, 0.01

# The corners of the curve in brightness_curve, 17 of them. Between two corners the curve is
# filled in evenly. Used by build_brightness_curve.
entry   brightness_corners
    .byte   0, 16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240
    .byte   255, 0, 0, 0
