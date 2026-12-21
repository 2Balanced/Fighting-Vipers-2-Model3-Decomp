/* RODATA 0x82F88 */
# The computer player
#
# The computer plays with buttons like everyone else: it picks one of 684 sequences and presses
# what that says. Which one depends on the fighter, the distance and what the opponent does;
# cpu_pick_sequence takes one of a list at random. An entry of such a list is up to four
# sequences, played one after the other. Sequences and entries are in cpu_lists.s.

    .include "asm.inc"

    .section .rodata

# The strength of the computer player in 32 levels: three limits and eight chances.
# cpu_levels_by_match gives the level by difficulty and by the number of the match.
# Used by cpu_init, cpu_set_level.
entry   cpu_levels
    .2byte  64, 80, 24, 0; .byte   64, 0, 0, 0, 0, 0, 48, 16
    .2byte  60, 72, 23, 0; .byte   72, 0, 0, 0, 0, 0, 48, 16
    .2byte  58, 64, 22, 0; .byte   72, 0, 0, 0, 0, 0, 48, 16
    .2byte  52, 58, 21, 0; .byte   80, 20, 16, 8, 0, 0, 64, 32
    .2byte  46, 52, 20, 0; .byte   88, 20, 16, 16, 0, 0, 64, 32
    .2byte  40, 48, 19, 0; .byte   96, 20, 16, 8, 0, 0, 64, 32
    .2byte  36, 44, 18, 0; .byte   96, 24, 16, 8, 0, 0, 64, 32
    .2byte  34, 40, 17, 0; .byte   96, 24, 24, 32, 0, 0, 64, 32
    .2byte  32, 36, 16, 0; .byte   104, 32, 24, 16, 0, 0, 80, 48
    .2byte  28, 32, 15, 0; .byte   112, 48, 32, 8, 16, 16, 64, 48
    .2byte  24, 28, 14, 0; .byte   112, 16, 40, 8, 16, 16, 64, 32
    .2byte  20, 26, 13, 0; .byte   112, 48, 48, 32, 24, 32, 96, 64
    .2byte  19, 24, 12, 0; .byte   128, 48, 40, 32, 24, 32, 96, 64
    .2byte  18, 22, 11, 0; .byte   112, 64, 56, 32, 24, 32, 96, 64
    .2byte  17, 20, 10, 0; .byte   112, 48, 64, 32, 24, 32, 96, 64
    .2byte  16, 19, 9, 0; .byte   128, 32, 48, 32, 32, 48, 255, 96
    .2byte  15, 18, 9, 0; .byte   128, 48, 56, 32, 32, 48, 255, 96
    .2byte  14, 17, 8, 0; .byte   128, 32, 72, 48, 32, 64, 128, 64
    .2byte  13, 16, 8, 0; .byte   144, 16, 96, 80, 32, 64, 128, 64
    .2byte  12, 15, 7, 0; .byte   144, 48, 80, 64, 32, 64, 128, 64
    .2byte  11, 14, 7, 0; .byte   160, 64, 64, 64, 32, 64, 128, 64
    .2byte  10, 13, 6, 0; .byte   160, 64, 80, 64, 32, 64, 128, 64
    .2byte  9, 12, 5, 0; .byte   144, 96, 80, 48, 40, 80, 160, 64
    .2byte  8, 11, 5, 0; .byte   176, 64, 96, 48, 48, 96, 192, 96
    .2byte  7, 10, 4, 0; .byte   192, 80, 80, 64, 48, 112, 255, 80
    .2byte  6, 9, 4, 0; .byte   208, 64, 128, 64, 64, 128, 255, 128
    .2byte  5, 8, 4, 0; .byte   176, 112, 112, 96, 72, 144, 255, 160
    .2byte  4, 7, 3, 0; .byte   208, 80, 128, 112, 80, 160, 255, 224
    .2byte  3, 8, 3, 0; .byte   208, 128, 128, 128, 88, 176, 255, 144
    .2byte  2, 5, 3, 0; .byte   192, 160, 176, 160, 96, 192, 255, 192
    .2byte  1, 4, 2, 0; .byte   224, 96, 224, 160, 104, 208, 255, 160
    .2byte  0, 3, 2, 0; .byte   255, 16, 16, 0, 0, 0, 255, 255

# The buttons of each of the 684 sequences, step by step, ended by 255.
# Used by cpu_read_step.
entry   sequence_buttons
    .4byte  D_8E000, D_8E002, D_8E004, D_8E008, D_8E00C, D_8E012
    .4byte  D_8E01A, D_8E01E, D_8E024, D_8E02C, D_8E030, D_8E036
    .4byte  D_8E03C, D_8E042, D_8E04A, D_8E050, D_8E056, D_8E05A
    .4byte  D_8E05E, D_8E064, D_8E06A, D_8E072, D_8E07A, D_8E082
    .4byte  D_8E08A, D_8E092, D_8E09A, D_8E0A0, D_8E0A6, D_8E0AC
    .4byte  D_8E0B2, D_8E0BA, D_8E0C0, D_8E0C8, D_8E0D0, D_8E0D8
    .4byte  D_8E0E2, D_8E0F2, D_8E0F8, D_8E100, D_8E108, D_8E110
    .4byte  D_8E11A, D_8E122, D_8E12A, D_8E132, D_8E13A, D_8E142
    .4byte  D_8E14A, D_8E152, D_8E15C, D_8E164, D_8E16C, D_8E174
    .4byte  D_8E17C, D_8E186, D_8E18E, D_8E198, D_8E1A4, D_8E1B0
    .4byte  D_8E1B2, D_8E1B6, D_8E1BA, D_8E1BE, D_8E1C4, D_8E1C8
    .4byte  D_8E1CD, D_8E1D1, D_8E1D8, D_8E1DE, D_8E1E4, D_8E1EC
    .4byte  D_8E1F6, D_8E1FC, D_8E202, D_8E208, D_8E20E, D_8E214
    .4byte  D_8E21C, D_8E220, D_8E226, D_8E22E, D_8E236, D_8E23A
    .4byte  D_8E23E, D_8E242, D_8E248, D_8E252, D_8E254, D_8E258
    .4byte  D_8E25C, D_8E262, D_8E264, D_8E268, D_8E270, D_8E276
    .4byte  D_8E27E, D_8E288, D_8E28C, D_8E290, D_8E292, D_8E295
    .4byte  D_8E298, D_8E29B, D_8E29E, D_8E2A0, D_8E2A8, D_8E2AA
    .4byte  D_8E2AE, D_8E2B2, D_8E2B6, D_8E2BC, D_8E2C0, D_8E2C6
    .4byte  D_8E2CA, D_8E2D0, D_8E2D8, D_8E2E2, D_8E2EE, D_8E2F8
    .4byte  D_8E2FE, D_8E304, D_8E30C, D_8E314, D_8E31E, D_8E326
    .4byte  D_8E32E, D_8E332, D_8E338, D_8E340, D_8E342, D_8E344
    .4byte  D_8E348, D_8E34C, D_8E352, D_8E358, D_8E35E, D_8E366
    .4byte  D_8E36E, D_8E376, D_8E37E, D_8E386, D_8E38E, D_8E396
    .4byte  D_8E39A, D_8E39D, D_8E3A2, D_8E3A5, D_8E3AA, D_8E3B1
    .4byte  D_8E3B4, D_8E3BA, D_8E3BD, D_8E3C0, D_8E3C3, D_8E3C8
    .4byte  D_8E3CB, D_8E3CF, D_8E3D5, D_8E3DD, D_8E3E7, D_8E3F1
    .4byte  D_8E3FB, D_8E405, D_8E411, D_8E41D, D_8E429, D_8E435
    .4byte  D_8E43B, D_8E441, D_8E447, D_8E44F, D_8E455, D_8E459
    .4byte  D_8E45F, D_8E465, D_8E469, D_8E46D, D_8E473, D_8E47B
    .4byte  D_8E483, D_8E48B, D_8E493, D_8E49D, D_8E4A7, D_8E4B3
    .4byte  D_8E4BF, D_8E4CD, D_8E4D9, D_8E4E5, D_8E4EB, D_8E4F3
    .4byte  D_8E4FB, D_8E501, D_8E507, D_8E50F, D_8E517, D_8E51B
    .4byte  D_8E51E, D_8E522, D_8E526, D_8E52A, D_8E52E, D_8E532
    .4byte  D_8E53A, D_8E542, D_8E548, D_8E54E, D_8E554, D_8E55C
    .4byte  D_8E564, D_8E56C, D_8E574, D_8E57E, D_8E582, D_8E588
    .4byte  D_8E590, D_8E594, D_8E597, D_8E59B, D_8E5A1, D_8E5A7
    .4byte  D_8E5AE, D_8E5B6, D_8E5C0, D_8E5CC, D_8E5D8, D_8E5E6
    .4byte  D_8E5F3, D_8E602, D_8E60B, D_8E615, D_8E618, D_8E61D
    .4byte  D_8E622, D_8E629, D_8E630, D_8E639, D_8E642, D_8E64D
    .4byte  D_8E658, D_8E663, D_8E669, D_8E671, D_8E678, D_8E67E
    .4byte  D_8E682, D_8E684, D_8E688, D_8E68C, D_8E692, D_8E698
    .4byte  D_8E6A0, D_8E6A8, D_8E6B0, D_8E6B8, D_8E6BE, D_8E6C6
    .4byte  D_8E6CE, D_8E6D6, D_8E6E0, D_8E6EA, D_8E6F4, D_8E6FE
    .4byte  D_8E70A, D_8E70E, D_8E712, D_8E718, D_8E71E, D_8E722
    .4byte  D_8E728, D_8E72E, D_8E732, D_8E738, D_8E73E, D_8E742
    .4byte  D_8E744, D_8E748, D_8E74C, D_8E750, D_8E752, D_8E756
    .4byte  D_8E758, D_8E75C, D_8E764, D_8E768, D_8E76E, D_8E774
    .4byte  D_8E77A, D_8E77E, D_8E782, D_8E786, D_8E78A, D_8E78E
    .4byte  D_8E790, D_8E794, D_8E797, D_8E79A, D_8E79D, D_8E7A2
    .4byte  D_8E7A9, D_8E7B2, D_8E7B5, D_8E7B7, D_8E7BB, D_8E7BF
    .4byte  D_8E7C3, D_8E7C7, D_8E7C9, D_8E7CD, D_8E7D1, D_8E7D7
    .4byte  D_8E7DD, D_8E7E1, D_8E7E8, D_8E7EC, D_8E7F2, D_8E7F8
    .4byte  D_8E7FE, D_8E804, D_8E80A, D_8E810, D_8E816, D_8E81A
    .4byte  D_8E81E, D_8E824, D_8E826, D_8E82A, D_8E82C, D_8E830
    .4byte  D_8E834, D_8E83A, D_8E83D, D_8E840, D_8E843, D_8E846
    .4byte  D_8E84A, D_8E850, D_8E858, D_8E85E, D_8E864, D_8E868
    .4byte  D_8E86C, D_8E870, D_8E874, D_8E877, D_8E87C, D_8E883
    .4byte  D_8E88A, D_8E891, D_8E895, D_8E89B, D_8E8A1, D_8E8A7
    .4byte  D_8E8AA, D_8E8AF, D_8E8B4, D_8E8B8, D_8E8BC, D_8E8C0
    .4byte  D_8E8C4, D_8E8CA, D_8E8D1, D_8E8D5, D_8E8DB, D_8E8E3
    .4byte  D_8E8E9, D_8E8F1, D_8E8F9, D_8E8FB, D_8E8FD, D_8E8FF
    .4byte  D_8E901, D_8E905, D_8E90B, D_8E913, D_8E91D, D_8E921
    .4byte  D_8E927, D_8E92D, D_8E933, D_8E937, D_8E93B, D_8E93F
    .4byte  D_8E945, D_8E94B, D_8E94F, D_8E953, D_8E959, D_8E961
    .4byte  D_8E96B, D_8E971, D_8E979, D_8E97F, D_8E981, D_8E985
    .4byte  D_8E989, D_8E98D, D_8E991, D_8E995, D_8E99B, D_8E9A1
    .4byte  D_8E9A9, D_8E9B3, D_8E9B5, D_8E9B9, D_8E9BD, D_8E9C1
    .4byte  D_8E9C5, D_8E9C7, D_8E9CB, D_8E9D1, D_8E9D5, D_8E9DD
    .4byte  D_8E9E3, D_8E9E9, D_8E9EF, D_8E9F3, D_8E9F9, D_8E9FD
    .4byte  D_8EA01, D_8EA03, D_8EA07, D_8EA0D, D_8EA13, D_8EA15
    .4byte  D_8EA17, D_8EA19, D_8EA1D, D_8EA1F, D_8EA23, D_8EA27
    .4byte  D_8EA2D, D_8EA35, D_8EA3F, D_8EA49, D_8EA4D, D_8EA51
    .4byte  D_8EA55, D_8EA59, D_8EA5F, D_8EA62, D_8EA65, D_8EA6A
    .4byte  D_8EA6F, D_8EA74, D_8EA77, D_8EA7A, D_8EA7F, D_8EA82
    .4byte  D_8EA87, D_8EA8A, D_8EA8D, D_8EA90, D_8EA93, D_8EA97
    .4byte  D_8EA9B, D_8EAA5, D_8EAAD, D_8EABB, D_8EABF, D_8EAC5
    .4byte  D_8EACB, D_8EAD3, D_8EADB, D_8EADF, D_8EAE3, D_8EAE7
    .4byte  D_8EAEB, D_8EAF1, D_8EAF7, D_8EAFD, D_8EB01, D_8EB05
    .4byte  D_8EB09, D_8EB0F, D_8EB15, D_8EB1B, D_8EB24, D_8EB2D
    .4byte  D_8EB39, D_8EB45, D_8EB4E, D_8EB57, D_8EB63, D_8EB6F
    .4byte  D_8EB75, D_8EB7E, D_8EB87, D_8EB90, D_8EB99, D_8EBA5
    .4byte  D_8EBB4, D_8EBC0, D_8EBCF, D_8EBDB, D_8EBE7, D_8EBF3
    .4byte  D_8EBFF, D_8EC0E, D_8EC1A, D_8EC20, D_8EC29, D_8EC32
    .4byte  D_8EC3B, D_8EC44, D_8EC50, D_8EC5F, D_8EC6B, D_8EC7A
    .4byte  D_8EC86, D_8EC92, D_8EC9E, D_8ECAA, D_8ECB9, D_8ECC5
    .4byte  D_8ECD0, D_8ECD4, D_8ECD7, D_8ECDA, D_8ECDE, D_8ECE1
    .4byte  D_8ECE4, D_8ECE9, D_8ECEE, D_8ECF5, D_8ECFA, D_8ED01
    .4byte  D_8ED08, D_8ED0D, D_8ED12, D_8ED19, D_8ED1E, D_8ED25
    .4byte  D_8ED2C, D_8ED33, D_8ED3A, D_8ED3D, D_8ED42, D_8ED49
    .4byte  D_8ED4E, D_8ED55, D_8ED5C, D_8ED63, D_8ED6C, D_8ED77
    .4byte  D_8ED7C, D_8ED81, D_8ED87, D_8ED8E, D_8ED97, D_8EDA0
    .4byte  D_8EDA9, D_8EDB2, D_8EDB9, D_8EDC2, D_8EDCB, D_8EDD2
    .4byte  D_8EDDB, D_8EDE4, D_8EDEF, D_8EDFC, D_8EE09, D_8EE14
    .4byte  D_8EE21, D_8EE2E, D_8EE33, D_8EE3A, D_8EE41, D_8EE4A
    .4byte  D_8EE53, D_8EE5C, D_8EE65, D_8EE70, D_8EE7B, D_8EE86
    .4byte  D_8EE91, D_8EE94, D_8EE99, D_8EEA0, D_8EEA9, D_8EEAE
    .4byte  D_8EEB3, D_8EEBA, D_8EEBF, D_8EEC4, D_8EEC9, D_8EED0
    .4byte  D_8EED9, D_8EEE2, D_8EEE9, D_8EEF5, D_8EEF8, D_8EEFD
    .4byte  D_8EF04, D_8EF09, D_8EF0E, D_8EF11, D_8EF14, D_8EF19
    .4byte  D_8EF1C, D_8EF1F, D_8EF24, D_8EF29, D_8EF33, D_8EF36
    .4byte  D_8EF3B, D_8EF48, D_8EF55, D_8EF64, D_8EF74, D_8EF79
    .4byte  D_8EF7E, D_8EF82, D_8EF88, D_8EF8E, D_8EF94, D_8EF9A
    .4byte  D_8EFA0, D_8EFA4, D_8EFA8, D_8EFAC, D_8EFB0, D_8EFB6
    .4byte  D_8EFBF, D_8EFC2, D_8EFC7, D_8EFCC, D_8EFD1, D_8EFD6
    .4byte  D_8EFDB, D_8EFE1, D_8EFE9, D_8EFEC, D_8EFF1, D_8EFF6
    .4byte  D_8EFFB, D_8F000, D_8F003, D_8F008, D_8F00D, D_8F012
    .4byte  D_8F015, D_8F018, D_8F01B, D_8F01E, D_8F021, D_8F024
    .4byte  D_8F028, D_8F02C, D_8F030, D_8F034, D_8F037, D_8F03A
    .4byte  D_8F03F, D_8F044, D_8F049, D_8F04E, D_8F050, D_8F054
    .4byte  D_8F059, D_8F05D, D_8F05F, D_8F063, D_8F067, D_8F069
    .4byte  D_8F06B, D_8F06F, D_8F076, D_8F07D, D_8F084, D_8F08B
    .4byte  D_8F091, D_8F097, D_8F099, D_8F09B, D_8F09F, D_8F0A5
    .4byte  D_8F0AB, D_8F0BB, D_8F0CB, D_8F0DB, D_8F0EB, D_8F0FB

# How many frames each step of the sequence lasts, ended by 0.
# Used by cpu_read_step.
entry   sequence_frames
    .4byte  D_8F10B, D_8F10D, D_8F10F, D_8F113, D_8F117, D_8F11D
    .4byte  D_8F125, D_8F129, D_8F12F, D_8F137, D_8F13B, D_8F141
    .4byte  D_8F147, D_8F14D, D_8F155, D_8F15B, D_8F161, D_8F165
    .4byte  D_8F169, D_8F16F, D_8F175, D_8F17D, D_8F185, D_8F18D
    .4byte  D_8F195, D_8F19D, D_8F1A5, D_8F1AB, D_8F1B1, D_8F1B7
    .4byte  D_8F1BD, D_8F1C5, D_8F1CB, D_8F1D3, D_8F1DB, D_8F1E3
    .4byte  D_8F1ED, D_8F1FD, D_8F203, D_8F20B, D_8F213, D_8F21B
    .4byte  D_8F225, D_8F22D, D_8F235, D_8F23D, D_8F245, D_8F24D
    .4byte  D_8F255, D_8F25D, D_8F267, D_8F26F, D_8F277, D_8F27F
    .4byte  D_8F287, D_8F291, D_8F299, D_8F2A3, D_8F2AF, D_8F2BB
    .4byte  D_8F2BD, D_8F2C1, D_8F2C5, D_8F2C9, D_8F2CF, D_8F2D3
    .4byte  D_8F2D8, D_8F2DC, D_8F2E3, D_8F2E9, D_8F2EF, D_8F2F7
    .4byte  D_8F301, D_8F307, D_8F30D, D_8F313, D_8F319, D_8F31F
    .4byte  D_8F327, D_8F32B, D_8F331, D_8F339, D_8F341, D_8F345
    .4byte  D_8F349, D_8F34D, D_8F353, D_8F35D, D_8F35F, D_8F363
    .4byte  D_8F367, D_8F36D, D_8F36F, D_8F373, D_8F37B, D_8F381
    .4byte  D_8F389, D_8F393, D_8F397, D_8F39B, D_8F39D, D_8F3A0
    .4byte  D_8F3A3, D_8F3A6, D_8F3A9, D_8F3AB, D_8F3B3, D_8F3B5
    .4byte  D_8F3B9, D_8F3BD, D_8F3C1, D_8F3C7, D_8F3CB, D_8F3D1
    .4byte  D_8F3D5, D_8F3DB, D_8F3E3, D_8F3ED, D_8F3F9, D_8F403
    .4byte  D_8F409, D_8F40F, D_8F417, D_8F41F, D_8F429, D_8F431
    .4byte  D_8F439, D_8F43E, D_8F445, D_8F44E, D_8F450, D_8F452
    .4byte  D_8F456, D_8F45A, D_8F460, D_8F466, D_8F46C, D_8F474
    .4byte  D_8F47C, D_8F484, D_8F48C, D_8F494, D_8F49C, D_8F4A4
    .4byte  D_8F4A8, D_8F4AB, D_8F4B0, D_8F4B3, D_8F4B8, D_8F4BF
    .4byte  D_8F4C2, D_8F4C8, D_8F4CB, D_8F4CE, D_8F4D1, D_8F4D6
    .4byte  D_8F4D9, D_8F4DD, D_8F4E3, D_8F4EB, D_8F4F5, D_8F4FF
    .4byte  D_8F509, D_8F513, D_8F51F, D_8F52B, D_8F537, D_8F543
    .4byte  D_8F549, D_8F54F, D_8F555, D_8F55D, D_8F563, D_8F567
    .4byte  D_8F56D, D_8F573, D_8F577, D_8F57B, D_8F581, D_8F589
    .4byte  D_8F591, D_8F599, D_8F5A1, D_8F5AB, D_8F5B5, D_8F5C1
    .4byte  D_8F5CD, D_8F5DB, D_8F5E7, D_8F5F3, D_8F5F9, D_8F601
    .4byte  D_8F609, D_8F60F, D_8F615, D_8F61D, D_8F625, D_8F629
    .4byte  D_8F62C, D_8F630, D_8F634, D_8F638, D_8F63C, D_8F640
    .4byte  D_8F648, D_8F650, D_8F656, D_8F65C, D_8F662, D_8F66A
    .4byte  D_8F672, D_8F67A, D_8F682, D_8F68C, D_8F690, D_8F696
    .4byte  D_8F69E, D_8F6A2, D_8F6A5, D_8F6A9, D_8F6AF, D_8F6B5
    .4byte  D_8F6BC, D_8F6C4, D_8F6CE, D_8F6DA, D_8F6E6, D_8F6F4
    .4byte  D_8F701, D_8F710, D_8F719, D_8F723, D_8F726, D_8F72B
    .4byte  D_8F730, D_8F737, D_8F73E, D_8F747, D_8F750, D_8F75B
    .4byte  D_8F766, D_8F771, D_8F777, D_8F77F, D_8F786, D_8F78C
    .4byte  D_8F790, D_8F792, D_8F796, D_8F79A, D_8F7A0, D_8F7A6
    .4byte  D_8F7AE, D_8F7B6, D_8F7BE, D_8F7C6, D_8F7CC, D_8F7D4
    .4byte  D_8F7DC, D_8F7E4, D_8F7EE, D_8F7F8, D_8F802, D_8F80C
    .4byte  D_8F818, D_8F81C, D_8F820, D_8F826, D_8F82C, D_8F830
    .4byte  D_8F836, D_8F83C, D_8F840, D_8F846, D_8F84C, D_8F850
    .4byte  D_8F852, D_8F856, D_8F85A, D_8F85E, D_8F860, D_8F864
    .4byte  D_8F866, D_8F86A, D_8F872, D_8F876, D_8F87C, D_8F882
    .4byte  D_8F888, D_8F88C, D_8F890, D_8F894, D_8F898, D_8F89C
    .4byte  D_8F89E, D_8F8A2, D_8F8A5, D_8F8A8, D_8F8AB, D_8F8B0
    .4byte  D_8F8B7, D_8F8C0, D_8F8C3, D_8F8C5, D_8F8C9, D_8F8CD
    .4byte  D_8F8D1, D_8F8D5, D_8F8D7, D_8F8DB, D_8F8DF, D_8F8E5
    .4byte  D_8F8EB, D_8F8EF, D_8F8F6, D_8F8FA, D_8F900, D_8F906
    .4byte  D_8F90C, D_8F912, D_8F918, D_8F91E, D_8F924, D_8F928
    .4byte  D_8F92C, D_8F932, D_8F934, D_8F938, D_8F93A, D_8F93E
    .4byte  D_8F942, D_8F948, D_8F94B, D_8F94E, D_8F951, D_8F954
    .4byte  D_8F958, D_8F95E, D_8F966, D_8F96C, D_8F972, D_8F976
    .4byte  D_8F97A, D_8F97E, D_8F982, D_8F985, D_8F98A, D_8F991
    .4byte  D_8F998, D_8F99F, D_8F9A3, D_8F9A9, D_8F9AF, D_8F9B5
    .4byte  D_8F9B8, D_8F9BD, D_8F9C2, D_8F9C6, D_8F9CA, D_8F9CE
    .4byte  D_8F9D2, D_8F9D8, D_8F9DF, D_8F9E3, D_8F9E9, D_8F9F1
    .4byte  D_8F9F7, D_8F9FF, D_8FA07, D_8FA09, D_8FA0B, D_8FA0D
    .4byte  D_8FA0F, D_8FA13, D_8FA19, D_8FA21, D_8FA2B, D_8FA2F
    .4byte  D_8FA35, D_8FA3B, D_8FA41, D_8FA45, D_8FA49, D_8FA4D
    .4byte  D_8FA53, D_8FA59, D_8FA5D, D_8FA61, D_8FA67, D_8FA6F
    .4byte  D_8FA79, D_8FA7F, D_8FA87, D_8FA8D, D_8FA8F, D_8FA93
    .4byte  D_8FA97, D_8FA9B, D_8FA9F, D_8FAA3, D_8FAA9, D_8FAAF
    .4byte  D_8FAB7, D_8FAC1, D_8FAC3, D_8FAC7, D_8FACB, D_8FACF
    .4byte  D_8FAD3, D_8FAD5, D_8FAD9, D_8FADF, D_8FAE3, D_8FAEB
    .4byte  D_8FAF1, D_8FAF7, D_8FAFD, D_8FB01, D_8FB07, D_8FB0B
    .4byte  D_8FB0F, D_8FB11, D_8FB15, D_8FB1B, D_8FB21, D_8FB23
    .4byte  D_8FB25, D_8FB27, D_8FB2B, D_8FB2D, D_8FB31, D_8FB35
    .4byte  D_8FB3B, D_8FB43, D_8FB4D, D_8FB57, D_8FB5B, D_8FB5F
    .4byte  D_8FB63, D_8FB67, D_8FB6D, D_8FB70, D_8FB73, D_8FB78
    .4byte  D_8FB7D, D_8FB82, D_8FB85, D_8FB88, D_8FB8D, D_8FB90
    .4byte  D_8FB95, D_8FB98, D_8FB9B, D_8FB9E, D_8FBA1, D_8FBA5
    .4byte  D_8FBA9, D_8FBB3, D_8FBBB, D_8FBC9, D_8FBCD, D_8FBD3
    .4byte  D_8FBD9, D_8FBE1, D_8FBE9, D_8FBED, D_8FBF1, D_8FBF5
    .4byte  D_8FBF9, D_8FBFF, D_8FC05, D_8FC0B, D_8FC0F, D_8FC13
    .4byte  D_8FC17, D_8FC1D, D_8FC23, D_8FC29, D_8FC32, D_8FC3B
    .4byte  D_8FC47, D_8FC53, D_8FC5C, D_8FC65, D_8FC71, D_8FC7D
    .4byte  D_8FC83, D_8FC8C, D_8FC95, D_8FC9E, D_8FCA7, D_8FCB3
    .4byte  D_8FCC2, D_8FCCE, D_8FCDD, D_8FCE9, D_8FCF5, D_8FD01
    .4byte  D_8FD0D, D_8FD1C, D_8FD28, D_8FD2E, D_8FD37, D_8FD40
    .4byte  D_8FD49, D_8FD52, D_8FD5E, D_8FD6D, D_8FD79, D_8FD88
    .4byte  D_8FD94, D_8FDA0, D_8FDAC, D_8FDB8, D_8FDC7, D_8FDD3
    .4byte  D_8FDDE, D_8FDE2, D_8FDE5, D_8FDE8, D_8FDEC, D_8FDEF
    .4byte  D_8FDF2, D_8FDF7, D_8FDFC, D_8FE03, D_8FE08, D_8FE0F
    .4byte  D_8FE16, D_8FE1B, D_8FE20, D_8FE27, D_8FE2C, D_8FE33
    .4byte  D_8FE3A, D_8FE41, D_8FE48, D_8FE4B, D_8FE50, D_8FE57
    .4byte  D_8FE5C, D_8FE63, D_8FE6A, D_8FE71, D_8FE7A, D_8FE85
    .4byte  D_8FE8A, D_8FE8F, D_8FE95, D_8FE9C, D_8FEA5, D_8FEAE
    .4byte  D_8FEB7, D_8FEC0, D_8FEC7, D_8FED0, D_8FED9, D_8FEE0
    .4byte  D_8FEE9, D_8FEF2, D_8FEFD, D_8FF0A, D_8FF17, D_8FF22
    .4byte  D_8FF2F, D_8FF3C, D_8FF41, D_8FF48, D_8FF4F, D_8FF58
    .4byte  D_8FF61, D_8FF6A, D_8FF73, D_8FF7E, D_8FF89, D_8FF94
    .4byte  D_8FF9F, D_8FFA2, D_8FFA7, D_8FFAE, D_8FFB7, D_8FFBC
    .4byte  D_8FFC1, D_8FFC8, D_8FFCD, D_8FFD2, D_8FFD7, D_8FFDE
    .4byte  D_8FFE7, D_8FFF0, D_8FFF7, D_90003, D_90006, D_9000B
    .4byte  D_90012, D_90017, D_9001C, D_9001F, D_90022, D_90027
    .4byte  D_9002A, D_9002D, D_90032, D_90037, D_90041, D_90044
    .4byte  D_90049, D_90056, D_90063, D_90072, D_90082, D_90087
    .4byte  D_9008C, D_90090, D_90096, D_9009C, D_900A2, D_900A8
    .4byte  D_900AE, D_900B2, D_900B6, D_900BA, D_900BE, D_900C4
    .4byte  D_900CD, D_900D0, D_900D5, D_900DA, D_900DF, D_900E4
    .4byte  D_900E9, D_900EF, D_900F7, D_900FA, D_900FF, D_90104
    .4byte  D_90109, D_9010E, D_90111, D_90116, D_9011B, D_90120
    .4byte  D_90123, D_90126, D_90129, D_9012C, D_9012F, D_90132
    .4byte  D_90136, D_9013A, D_9013E, D_90142, D_90145, D_90148
    .4byte  D_9014D, D_90152, D_90157, D_9015C, D_9015E, D_90162
    .4byte  D_90167, D_9016B, D_9016D, D_90171, D_90175, D_90177
    .4byte  D_90179, D_9017D, D_90184, D_9018B, D_90192, D_90199
    .4byte  D_9019F, D_901A5, D_901A7, D_901A9, D_901AD, D_901B3
    .4byte  D_901B9, D_901C9, D_901D9, D_901E9, D_901F9, D_90209

# The ways to get up: six sequences, two of them listed twice. One is picked at random.
# Used by cpu_mode_rise.
entry   cpu_rise_sequences
    .2byte  678, 679, 680, 681, 682, 683, 678, 683

# The computer player's attacks, by fighter: a list and how many are in it. cpu_mode_attack takes one
# of these if none of the cases below applies.
# Used by cpu_step, cpu_mode_attack.
entry   cpu_attacks
    .4byte  D_84DB0, 110                                    # 0 GRACE
    .4byte  D_85078, 55                                     # 1 BAHN
    .4byte  D_851BC, 56                                     # 2 RAXEL
    .4byte  D_85308, 76                                     # 3 TOKIO
    .4byte  D_85544, 39                                     # 4 SANMAN
    .4byte  D_8574C, 39                                     # 5 JANE
    .4byte  D_858AC, 61                                     # 6 HONEY
    .4byte  D_85A5C, 63                                     # 7 PICKY
    .4byte  D_85C04, 43                                     # 8 MAHLER
    .4byte  D_85D74, 22                                     # 9 BM
    .4byte  D_85E84, 39                                     # 10 CHARLIE
    .4byte  D_85FB4, 29                                     # 11 EMI
    .4byte  D_860E8, 67                                     # 12 KUHN
    .4byte  D_860E8, 67                                     # 13 KUHN
    .4byte  D_85C04, 43                                     # 14 DELSOL
    .4byte  D_85C04, 43                                     # 15 KUMA

# The same while the opponent attacks (bit emy_attack of cpu_flag).
# Used by cpu_mode_attack.
entry   cpu_attacks_foe_attacks
    .4byte  D_84F68; .2byte  0, 28                          # 0 GRACE
    .4byte  D_85154; .2byte  0, 7                           # 1 BAHN
    .4byte  D_8529C; .2byte  0, 7                           # 2 RAXEL
    .4byte  D_85438; .2byte  0, 9                           # 3 TOKIO
    .4byte  D_855E0; .2byte  0, 11                          # 4 SANMAN
    .4byte  D_857E8; .2byte  0, 14                          # 5 JANE
    .4byte  D_859A0; .2byte  0, 12                          # 6 HONEY
    .4byte  D_85B58; .2byte  0, 16                          # 7 PICKY
    .4byte  D_85CB0; .2byte  0, 19                          # 8 MAHLER
    .4byte  D_85DCC; .2byte  0, 19                          # 9 BM
    .4byte  D_85F20; .2byte  0, 3                           # 10 CHARLIE
    .4byte  D_86028; .2byte  0, 11                          # 11 EMI
    .4byte  D_861F4; .2byte  0, 23                          # 12 KUHN
    .4byte  D_861F4; .2byte  0, 23                          # 13 KUHN
    .4byte  D_85CB0; .2byte  0, 19                          # 14 DELSOL
    .4byte  D_85CB0; .2byte  0, 19                          # 15 KUMA

# The same while the opponent attacks and the fighter itself crouches.
# Used by cpu_mode_attack.
entry   cpu_attacks_crouching
    .4byte  D_84FD8; .2byte  0, 23                          # 0 GRACE
    .4byte  D_85170; .2byte  0, 4                           # 1 BAHN
    .4byte  D_852B8; .2byte  0, 3                           # 2 RAXEL
    .4byte  D_8545C; .2byte  0, 23                          # 3 TOKIO
    .4byte  D_8560C; .2byte  0, 5                           # 4 SANMAN
    .4byte  D_85820; .2byte  0, 14                          # 5 JANE
    .4byte  D_859D0; .2byte  0, 12                          # 6 HONEY
    .4byte  D_85B98; .2byte  0, 9                           # 7 PICKY
    .4byte  D_85CFC; .2byte  0, 7                           # 8 MAHLER
    .4byte  D_85E18; .2byte  0, 12                          # 9 BM
    .4byte  D_85F2C; .2byte  0, 2                           # 10 CHARLIE
    .4byte  D_86054; .2byte  0, 3                           # 11 EMI
    .4byte  D_86250; .2byte  0, 7                           # 12 KUHN
    .4byte  D_86250; .2byte  0, 7                           # 13 KUHN
    .4byte  D_85CFC; .2byte  0, 7                           # 14 DELSOL
    .4byte  D_85CFC; .2byte  0, 7                           # 15 KUMA

# Its attacks while it is in the air: one list for all.
# Used by cpu_mode_attack.
entry   cpu_attacks_air
    .4byte  D_84D98; .2byte  0, 6                           # 0 GRACE
    .4byte  D_84D98; .2byte  0, 6                           # 1 BAHN
    .4byte  D_84D98; .2byte  0, 6                           # 2 RAXEL
    .4byte  D_84D98; .2byte  0, 6                           # 3 TOKIO
    .4byte  D_84D98; .2byte  0, 6                           # 4 SANMAN
    .4byte  D_84D98; .2byte  0, 6                           # 5 JANE
    .4byte  D_84D98; .2byte  0, 6                           # 6 HONEY
    .4byte  D_84D98; .2byte  0, 6                           # 7 PICKY
    .4byte  D_84D98; .2byte  0, 6                           # 8 MAHLER
    .4byte  D_84D98; .2byte  0, 6                           # 9 BM
    .4byte  D_84D98; .2byte  0, 6                           # 10 CHARLIE
    .4byte  D_84D98; .2byte  0, 6                           # 11 EMI
    .4byte  D_84D98; .2byte  0, 6                           # 12 KUHN
    .4byte  D_84D98; .2byte  0, 6                           # 13 KUHN
    .4byte  D_84D98; .2byte  0, 6                           # 14 DELSOL
    .4byte  D_84D98; .2byte  0, 6                           # 15 KUMA

# Its attacks at an opponent who lies on the ground (bit down_attack_ok of cpu_flag).
# Used by cpu_mode_attack.
entry   cpu_attacks_foe_down
    .4byte  D_8505C; .2byte  0, 1                           # 0 GRACE
    .4byte  D_85180; .2byte  0, 2                           # 1 BAHN
    .4byte  D_852C4; .2byte  0, 1                           # 2 RAXEL
    .4byte  D_854B8; .2byte  0, 1                           # 3 TOKIO
    .4byte  D_85620; .2byte  0, 1                           # 4 SANMAN
    .4byte  D_85858; .2byte  0, 2                           # 5 JANE
    .4byte  D_85A00; .2byte  0, 6                           # 6 HONEY
    .4byte  D_85BBC; .2byte  0, 4                           # 7 PICKY
    .4byte  D_85D18; .2byte  0, 1                           # 8 MAHLER
    .4byte  D_85E48; .2byte  0, 1                           # 9 BM
    .4byte  D_85F34; .2byte  0, 3                           # 10 CHARLIE
    .4byte  D_86060; .2byte  0, 2                           # 11 EMI
    .4byte  D_86280; .2byte  0, 2                           # 12 KUHN
    .4byte  D_86280; .2byte  0, 2                           # 13 KUHN
    .4byte  D_85D18; .2byte  0, 1                           # 14 DELSOL
    .4byte  D_85D18; .2byte  0, 1                           # 15 KUMA

# Its attacks at an opponent close behind it (nearer than 2.0), by fighter.
# Used by cpu_mode_turn.
entry   cpu_attacks_foe_behind
    .4byte  D_85034; .byte   0, 0; .2byte  10               # 0 GRACE
    .4byte  D_85188; .byte   0, 0; .2byte  5                # 1 BAHN
    .4byte  D_852C8; .byte   0, 0; .2byte  6                # 2 RAXEL
    .4byte  D_854BC; .byte   0, 0; .2byte  24               # 3 TOKIO
    .4byte  D_85624; .byte   0, 0; .2byte  5                # 4 SANMAN
    .4byte  D_85860; .byte   0, 0; .2byte  6                # 5 JANE
    .4byte  D_85A18; .byte   0, 0; .2byte  7                # 6 HONEY
    .4byte  D_85BCC; .byte   0, 0; .2byte  6                # 7 PICKY
    .4byte  D_85D1C; .byte   0, 0; .2byte  6                # 8 MAHLER
    .4byte  D_85E4C; .byte   0, 0; .2byte  7                # 9 BM
    .4byte  D_85F40; .byte   0, 0; .2byte  8                # 10 CHARLIE
    .4byte  D_86068; .byte   0, 0; .2byte  6                # 11 EMI
    .4byte  D_8626C; .byte   0, 0; .2byte  5                # 12 KUHN
    .4byte  D_8626C; .byte   0, 0; .2byte  5                # 13 KUHN
    .4byte  D_85D1C; .byte   0, 0; .2byte  6                # 14 DELSOL
    .4byte  D_85D1C; .byte   0, 0; .2byte  6                # 15 KUMA

# Its throws, by fighter.
# Used by cpu_mode_throw.
entry   cpu_throws
    .4byte  D_85060; .2byte  0, 3                           # 0 GRACE
    .4byte  D_8519C; .2byte  0, 5                           # 1 BAHN
    .4byte  D_852E0; .2byte  0, 7                           # 2 RAXEL
    .4byte  D_8551C; .2byte  0, 7                           # 3 TOKIO
    .4byte  D_85638; .2byte  0, 66                          # 4 SANMAN
    .4byte  D_85878; .2byte  0, 9                           # 5 JANE
    .4byte  D_85A34; .2byte  0, 6                           # 6 HONEY
    .4byte  D_85BE4; .2byte  0, 5                           # 7 PICKY
    .4byte  D_85D34; .2byte  0, 12                          # 8 MAHLER
    .4byte  D_85E68; .2byte  0, 4                           # 9 BM
    .4byte  D_85F60; .2byte  0, 7                           # 10 CHARLIE
    .4byte  D_86080; .2byte  0, 7                           # 11 EMI
    .4byte  D_86288; .2byte  0, 4                           # 12 KUHN
    .4byte  D_86288; .2byte  0, 4                           # 13 KUHN
    .4byte  D_85D34; .2byte  0, 12                          # 14 DELSOL
    .4byte  D_85D34; .2byte  0, 12                          # 15 KUMA

# Its throws at an opponent who crouches.
# Used by cpu_mode_throw.
entry   cpu_throws_foe_crouches
    .4byte  D_8506C; .2byte  0, 1                           # 0 GRACE
    .4byte  D_851B0; .2byte  0, 1                           # 1 BAHN
    .4byte  D_852FC; .2byte  0, 1                           # 2 RAXEL
    .4byte  D_85538; .2byte  0, 1                           # 3 TOKIO
    .4byte  D_85740; .2byte  0, 1                           # 4 SANMAN
    .4byte  D_8589C; .2byte  0, 1                           # 5 JANE
    .4byte  D_85A4C; .2byte  0, 1                           # 6 HONEY
    .4byte  D_85BF8; .2byte  0, 1                           # 7 PICKY
    .4byte  D_85D64; .2byte  0, 1                           # 8 MAHLER
    .4byte  D_85E78; .2byte  0, 1                           # 9 BM
    .4byte  D_85F7C; .2byte  0, 1                           # 10 CHARLIE
    .4byte  D_8609C; .2byte  0, 1                           # 11 EMI
    .4byte  D_86298; .2byte  0, 1                           # 12 KUHN
    .4byte  D_86298; .2byte  0, 1                           # 13 KUHN
    .4byte  D_85D64; .2byte  0, 1                           # 14 DELSOL
    .4byte  D_85D64; .2byte  0, 1                           # 15 KUMA

# Its throws from behind the opponent (bit from_behind of the opponent's en_flag).
# Used by cpu_mode_throw.
entry   cpu_back_throws
    .4byte  D_85070; .2byte  0, 1                           # 0 GRACE
    .4byte  D_851B4; .2byte  0, 1                           # 1 BAHN
    .4byte  D_85300; .2byte  0, 1                           # 2 RAXEL
    .4byte  D_8553C; .2byte  0, 1                           # 3 TOKIO
    .4byte  D_85744; .2byte  0, 1                           # 4 SANMAN
    .4byte  D_858A0; .2byte  0, 2                           # 5 JANE
    .4byte  D_85A50; .2byte  0, 2                           # 6 HONEY
    .4byte  D_85BFC; .2byte  0, 1                           # 7 PICKY
    .4byte  D_85D68; .2byte  0, 2                           # 8 MAHLER
    .4byte  D_85E7C; .2byte  0, 1                           # 9 BM
    .4byte  D_85F80; .2byte  0, 1                           # 10 CHARLIE
    .4byte  D_860A0; .2byte  0, 1                           # 11 EMI
    .4byte  D_8629C; .2byte  0, 1                           # 12 KUHN
    .4byte  D_8629C; .2byte  0, 1                           # 13 KUHN
    .4byte  D_85D68; .2byte  0, 2                           # 14 DELSOL
    .4byte  D_85D68; .2byte  0, 2                           # 15 KUMA

# The same at one who crouches.
# Used by cpu_mode_throw.
entry   cpu_back_throws_crouches
    .4byte  D_85074; .2byte  0, 1                           # 0 GRACE
    .4byte  D_851B8; .2byte  0, 1                           # 1 BAHN
    .4byte  D_85304; .2byte  0, 1                           # 2 RAXEL
    .4byte  D_85540; .2byte  0, 1                           # 3 TOKIO
    .4byte  D_85748; .2byte  0, 1                           # 4 SANMAN
    .4byte  D_858A8; .2byte  0, 1                           # 5 JANE
    .4byte  D_85A58; .2byte  0, 1                           # 6 HONEY
    .4byte  D_85C00; .2byte  0, 1                           # 7 PICKY
    .4byte  D_85D70; .2byte  0, 1                           # 8 MAHLER
    .4byte  D_85E80; .2byte  0, 1                           # 9 BM
    .4byte  D_85F84; .2byte  0, 1                           # 10 CHARLIE
    .4byte  D_860A4; .2byte  0, 1                           # 11 EMI
    .4byte  D_862A0; .2byte  0, 1                           # 12 KUHN
    .4byte  D_862A0; .2byte  0, 1                           # 13 KUHN
    .4byte  D_85D70; .2byte  0, 1                           # 14 DELSOL
    .4byte  D_85D70; .2byte  0, 1                           # 15 KUMA

# Its attacks in a special stance (bit sp_kamae of mot_kind): CHARLIE on the bike, EMI in the stance
# of the motion NE_POSE.
# Used by cpu_mode_attack.
entry   cpu_attacks_stance
    .4byte  0; .2byte  0, 0                                 # 0 GRACE
    .4byte  0; .2byte  0, 0                                 # 1 BAHN
    .4byte  0; .2byte  0, 0                                 # 2 RAXEL
    .4byte  0; .2byte  0, 0                                 # 3 TOKIO
    .4byte  0; .2byte  0, 0                                 # 4 SANMAN
    .4byte  0; .2byte  0, 0                                 # 5 JANE
    .4byte  0; .2byte  0, 0                                 # 6 HONEY
    .4byte  0; .2byte  0, 0                                 # 7 PICKY
    .4byte  0; .2byte  0, 0                                 # 8 MAHLER
    .4byte  0; .2byte  0, 0                                 # 9 BM
    .4byte  D_85F88; .2byte  0, 9                           # 10 CHARLIE
    .4byte  D_860A8; .2byte  0, 10                          # 11 EMI
    .4byte  0; .2byte  0, 0                                 # 12 KUHN
    .4byte  0; .2byte  0, 0                                 # 13 KUHN
    .4byte  0; .2byte  0, 0                                 # 14 DELSOL
    .4byte  0; .2byte  0, 0                                 # 15 KUMA

# The same when the opponent is behind it.
# Used by cpu_mode_attack.
entry   cpu_stance_foe_behind
    .4byte  0; .2byte  0, 0                                 # 0 GRACE
    .4byte  0; .2byte  0, 0                                 # 1 BAHN
    .4byte  0; .2byte  0, 0                                 # 2 RAXEL
    .4byte  0; .2byte  0, 0                                 # 3 TOKIO
    .4byte  0; .2byte  0, 0                                 # 4 SANMAN
    .4byte  0; .2byte  0, 0                                 # 5 JANE
    .4byte  0; .2byte  0, 0                                 # 6 HONEY
    .4byte  0; .2byte  0, 0                                 # 7 PICKY
    .4byte  0; .2byte  0, 0                                 # 8 MAHLER
    .4byte  0; .2byte  0, 0                                 # 9 BM
    .4byte  D_85FAC; .2byte  0, 2                           # 10 CHARLIE
    .4byte  D_860D0; .2byte  0, 6                           # 11 EMI
    .4byte  0; .2byte  0, 0                                 # 12 KUHN
    .4byte  0; .2byte  0, 0                                 # 13 KUHN
    .4byte  0; .2byte  0, 0                                 # 14 DELSOL
    .4byte  0; .2byte  0, 0                                 # 15 KUMA

# The guard attack against low blows (attk_point 2, 5 and 6), by fighter.
# Used by cpu_mode_guard_attack.
entry   cpu_low_guard_attacks
    .2byte  327, 130, 327, 327, 130, 130, 130, 327, 327, 327, 327, 327
    .2byte  327, 327, 327, 327

# Four guard attacks against all other blows, by fighter; one is picked at random.
# Used by cpu_mode_guard_attack.
entry   cpu_guard_attacks
    .2byte  279, 87, 279, 87                                # 0 GRACE
    .2byte  87, 87, 87, 87                                  # 1 BAHN
    .2byte  279, 87, 279, 87                                # 2 RAXEL
    .2byte  279, 87, 279, 279                               # 3 TOKIO
    .2byte  279, 279, 279, 279                              # 4 SANMAN
    .2byte  87, 87, 87, 87                                  # 5 JANE
    .2byte  87, 279, 591, 279                               # 6 HONEY
    .2byte  279, 87, 279, 87                                # 7 PICKY
    .2byte  279, 279, 279, 279                              # 8 MAHLER
    .2byte  279, 87, 279, 591                               # 9 BM
    .2byte  279, 279, 279, 279                              # 10 CHARLIE
    .2byte  279, 87, 279, 87                                # 11 EMI
    .2byte  279, 87, 279, 87                                # 12 KUHN
    .2byte  279, 87, 279, 87                                # 13 KUHN
    .2byte  279, 87, 279, 87                                # 14 DELSOL
    .2byte  279, 87, 279, 87                                # 15 KUMA

entry   D_84D98
    .4byte  D_9021C, D_90224, D_9022C, D_90234, D_9023C, D_90244

entry   D_84DB0
    .4byte  D_9024C, D_90254, D_9025C, D_90264, D_9026C, D_90274
    .4byte  D_9027C, D_90284, D_9028C, D_90294, D_9029C, D_902A4
    .4byte  D_902AC, D_902B4, D_902BC, D_902C4, D_902CC, D_902D4
    .4byte  D_902DC, D_902E4, D_902EC, D_902F4, D_902FC, D_90304
    .4byte  D_9030C, D_90314, D_9031C, D_90324, D_9032C, D_90334
    .4byte  D_9033C, D_90344, D_9034C, D_90354, D_9035C, D_90364
    .4byte  D_9036C, D_90374, D_9037C, D_90384, D_9038C, D_90394
    .4byte  D_9039C, D_903A4, D_903AC, D_903B4, D_903BC, D_903C4
    .4byte  D_903CC, D_903D4, D_903DC, D_903E4, D_903EC, D_903F4
    .4byte  D_903FC, D_90404, D_9040C, D_90414, D_9041C, D_90424
    .4byte  D_9042C, D_90434, D_9043C, D_90444, D_9044C, D_90454
    .4byte  D_9045C, D_90464, D_9046C, D_90474, D_9047C, D_90484
    .4byte  D_9048C, D_90494, D_9049C, D_904A4, D_904AC, D_904B4
    .4byte  D_904BC, D_904C4, D_904CC, D_904D4, D_904DC, D_904E4
    .4byte  D_904EC, D_904F4, D_904FC, D_90504, D_9050C, D_90514
    .4byte  D_9051C, D_90524, D_9052C, D_90534, D_9053C, D_90544
    .4byte  D_9054C, D_90554, D_9055C, D_90564, D_9056C, D_90574
    .4byte  D_9057C, D_90584, D_9058C, D_90594, D_9059C, D_905A4
    .4byte  D_905AC, D_905B4

entry   D_84F68
    .4byte  D_905BC, D_905C4, D_905CC, D_905D4, D_905DC, D_905E4
    .4byte  D_905EC, D_905F4, D_905FC, D_90604, D_9060C, D_90614
    .4byte  D_9061C, D_90624, D_9062C, D_90634, D_9063C, D_90644
    .4byte  D_9064C, D_90654, D_9065C, D_90664, D_9066C, D_90674
    .4byte  D_9067C, D_90684, D_9068C, D_90694

entry   D_84FD8
    .4byte  D_9069C, D_906A4, D_906AC, D_906B4, D_906BC, D_906C4
    .4byte  D_906CC, D_906D4, D_906DC, D_906E4, D_906EC, D_906F4
    .4byte  D_906FC, D_90704, D_9070C, D_90714, D_9071C, D_90724
    .4byte  D_9072C, D_90734, D_9073C, D_90744, D_9074C

entry   D_85034
    .4byte  D_90754, D_9075C, D_90764, D_9076C, D_90774, D_9077C
    .4byte  D_90784, D_9078C, D_90794, D_9079C

entry   D_8505C
    .4byte  D_907A4

entry   D_85060
    .4byte  D_907AC, D_907B4, D_907BC

entry   D_8506C
    .4byte  D_907C4

entry   D_85070
    .4byte  D_907CC

entry   D_85074
    .4byte  D_907D4

entry   D_85078
    .4byte  D_907DC, D_907E4, D_907EC, D_907F4, D_907FC, D_90804
    .4byte  D_9080C, D_90814, D_9081C, D_90824, D_9082C, D_90834
    .4byte  D_9083C, D_90844, D_9084C, D_90854, D_9085C, D_90864
    .4byte  D_9086C, D_90874, D_9087C, D_90884, D_9088C, D_90894
    .4byte  D_9089C, D_908A4, D_908AC, D_908B4, D_908BC, D_908C4
    .4byte  D_908CC, D_908D4, D_908DC, D_908E4, D_908EC, D_908F4
    .4byte  D_908FC, D_90904, D_9090C, D_90914, D_9091C, D_90924
    .4byte  D_9092C, D_90934, D_9093C, D_90944, D_9094C, D_90954
    .4byte  D_9095C, D_90964, D_9096C, D_90974, D_9097C, D_90984
    .4byte  D_9098C

entry   D_85154
    .4byte  D_90994, D_9099C, D_909A4, D_909AC, D_909B4, D_909BC
    .4byte  D_909C4

entry   D_85170
    .4byte  D_909CC, D_909D4, D_909DC, D_909E4

entry   D_85180
    .4byte  D_909EC, D_909F4

entry   D_85188
    .4byte  D_909FC, D_90A04, D_90A0C, D_90A14, D_90A1C

entry   D_8519C
    .4byte  D_90A24, D_90A2C, D_90A34, D_90A3C, D_90A44

entry   D_851B0
    .4byte  D_90A4C

entry   D_851B4
    .4byte  D_90A54

entry   D_851B8
    .4byte  D_90A5C

entry   D_851BC
    .4byte  D_90A64, D_90A6C, D_90A74, D_90A7C, D_90A84, D_90A8C
    .4byte  D_90A94, D_90A9C, D_90AA4, D_90AAC, D_90AB4, D_90ABC
    .4byte  D_90AC4, D_90ACC, D_90AD4, D_90ADC, D_90AE4, D_90AEC
    .4byte  D_90AF4, D_90AFC, D_90B04, D_90B0C, D_90B14, D_90B1C
    .4byte  D_90B24, D_90B2C, D_90B34, D_90B3C, D_90B44, D_90B4C
    .4byte  D_90B54, D_90B5C, D_90B64, D_90B6C, D_90B74, D_90B7C
    .4byte  D_90B84, D_90B8C, D_90B94, D_90B9C, D_90BA4, D_90BAC
    .4byte  D_90BB4, D_90BBC, D_90BC4, D_90BCC, D_90BD4, D_90BDC
    .4byte  D_90BE4, D_90BEC, D_90BF4, D_90BFC, D_90C04, D_90C0C
    .4byte  D_90C14, D_90C1C

entry   D_8529C
    .4byte  D_90C24, D_90C2C, D_90C34, D_90C3C, D_90C44, D_90C4C
    .4byte  D_90C54

entry   D_852B8
    .4byte  D_90C5C, D_90C64, D_90C6C

entry   D_852C4
    .4byte  D_90C74

entry   D_852C8
    .4byte  D_90C7C, D_90C84, D_90C8C, D_90C94, D_90C9C, D_90CA4

entry   D_852E0
    .4byte  D_90CAC, D_90CB4, D_90CBC, D_90CC4, D_90CCC, D_90CD4
    .4byte  D_90CDC

entry   D_852FC
    .4byte  D_90CE4

entry   D_85300
    .4byte  D_90CEC

entry   D_85304
    .4byte  D_90CF4

entry   D_85308
    .4byte  D_90CFC, D_90D04, D_90D0C, D_90D14, D_90D1C, D_90D24
    .4byte  D_90D2C, D_90D34, D_90D3C, D_90D44, D_90D4C, D_90D54
    .4byte  D_90D5C, D_90D64, D_90D6C, D_90D74, D_90D7C, D_90D84
    .4byte  D_90D8C, D_90D94, D_90D9C, D_90DA4, D_90DAC, D_90DB4
    .4byte  D_90DBC, D_90DC4, D_90DCC, D_90DD4, D_90DDC, D_90DE4
    .4byte  D_90DEC, D_90DF4, D_90DFC, D_90E04, D_90E0C, D_90E14
    .4byte  D_90E1C, D_90E24, D_90E2C, D_90E34, D_90E3C, D_90E44
    .4byte  D_90E4C, D_90E54, D_90E5C, D_90E64, D_90E6C, D_90E74
    .4byte  D_90E7C, D_90E84, D_90E8C, D_90E94, D_90E9C, D_90EA4
    .4byte  D_90EAC, D_90EB4, D_90EBC, D_90EC4, D_90ECC, D_90ED4
    .4byte  D_90EDC, D_90EE4, D_90EEC, D_90EF4, D_90EFC, D_90F04
    .4byte  D_90F0C, D_90F14, D_90F1C, D_90F24, D_90F2C, D_90F34
    .4byte  D_90F3C, D_90F44, D_90F4C, D_90F54

entry   D_85438
    .4byte  D_90F5C, D_90F64, D_90F6C, D_90F74, D_90F7C, D_90F84
    .4byte  D_90F8C, D_90F94, D_90F9C

entry   D_8545C
    .4byte  D_90FA4, D_90FAC, D_90FB4, D_90FBC, D_90FC4, D_90FCC
    .4byte  D_90FD4, D_90FDC, D_90FE4, D_90FEC, D_90FF4, D_90FFC
    .4byte  D_91004, D_9100C, D_91014, D_9101C, D_91024, D_9102C
    .4byte  D_91034, D_9103C, D_91044, D_9104C, D_91054

entry   D_854B8
    .4byte  D_9105C

entry   D_854BC
    .4byte  D_91064, D_9106C, D_91074, D_9107C, D_91084, D_9108C
    .4byte  D_91094, D_9109C, D_910A4, D_910AC, D_910B4, D_910BC
    .4byte  D_910C4, D_910CC, D_910D4, D_910DC, D_910E4, D_910EC
    .4byte  D_910F4, D_910FC, D_91104, D_9110C, D_91114, D_9111C

entry   D_8551C
    .4byte  D_91124, D_9112C, D_91134, D_9113C, D_91144, D_9114C
    .4byte  D_91154

entry   D_85538
    .4byte  D_9115C

entry   D_8553C
    .4byte  D_91164

entry   D_85540
    .4byte  D_9116C

entry   D_85544
    .4byte  D_91174, D_9117C, D_91184, D_9118C, D_91194, D_9119C
    .4byte  D_911A4, D_911AC, D_911B4, D_911BC, D_911C4, D_911CC
    .4byte  D_911D4, D_911DC, D_911E4, D_911EC, D_911F4, D_911FC
    .4byte  D_91204, D_9120C, D_91214, D_9121C, D_91224, D_9122C
    .4byte  D_91234, D_9123C, D_91244, D_9124C, D_91254, D_9125C
    .4byte  D_91264, D_9126C, D_91274, D_9127C, D_91284, D_9128C
    .4byte  D_91294, D_9129C, D_912A4

entry   D_855E0
    .4byte  D_912AC, D_912B4, D_912BC, D_912C4, D_912CC, D_912D4
    .4byte  D_912DC, D_912E4, D_912EC, D_912F4, D_912FC

entry   D_8560C
    .4byte  D_91304, D_9130C, D_91314, D_9131C, D_91324

entry   D_85620
    .4byte  D_9132C

entry   D_85624
    .4byte  D_91334, D_9133C, D_91344, D_9134C, D_91354

entry   D_85638
    .4byte  D_9135C, D_91364, D_9136C, D_91374, D_9137C, D_91384
    .4byte  D_9138C, D_91394, D_9139C, D_913A4, D_913AC, D_913B4
    .4byte  D_913BC, D_913C4, D_913CC, D_913D4, D_913DC, D_913E4
    .4byte  D_913EC, D_913F4, D_913FC
    .4byte  D_91404, D_9140C, D_91414, D_9141C, D_91424, D_9142C
    .4byte  D_91434, D_9143C, D_91444, D_9144C, D_91454, D_9145C
    .4byte  D_91464, D_9146C, D_91474, D_9147C, D_91484, D_9148C
    .4byte  D_91494, D_9149C, D_914A4, D_914AC, D_914B4, D_914BC
    .4byte  D_914C4, D_914CC, D_914D4, D_914DC, D_914E4, D_914EC
    .4byte  D_914F4, D_914FC, D_91504, D_9150C, D_91514, D_9151C
    .4byte  D_91524, D_9152C, D_91534, D_9153C, D_91544, D_9154C
    .4byte  D_91554, D_9155C, D_91564

entry   D_85740
    .4byte  D_9156C

entry   D_85744
    .4byte  D_91574

entry   D_85748
    .4byte  D_9157C

entry   D_8574C
    .4byte  D_91584, D_9158C, D_91594, D_9159C, D_915A4, D_915AC
    .4byte  D_915B4, D_915BC, D_915C4, D_915CC, D_915D4, D_915DC
    .4byte  D_915E4, D_915EC, D_915F4, D_915FC, D_91604, D_9160C
    .4byte  D_91614, D_9161C, D_91624, D_9162C, D_91634, D_9163C
    .4byte  D_91644, D_9164C, D_91654, D_9165C, D_91664, D_9166C
    .4byte  D_91674, D_9167C, D_91684, D_9168C, D_91694, D_9169C
    .4byte  D_916A4, D_916AC, D_916B4

entry   D_857E8
    .4byte  D_916BC, D_916C4, D_916CC, D_916D4, D_916DC, D_916E4
    .4byte  D_916EC, D_916F4, D_916FC, D_91704, D_9170C, D_91714
    .4byte  D_9171C, D_91724

entry   D_85820
    .4byte  D_9172C, D_91734, D_9173C, D_91744, D_9174C, D_91754
    .4byte  D_9175C, D_91764, D_9176C, D_91774, D_9177C, D_91784
    .4byte  D_9178C, D_91794

entry   D_85858
    .4byte  D_9179C, D_917A4

entry   D_85860
    .4byte  D_917AC, D_917B4, D_917BC, D_917C4, D_917CC, D_917D4

entry   D_85878
    .4byte  D_917DC, D_917E4, D_917EC, D_917F4, D_917FC, D_91804
    .4byte  D_9180C, D_91814, D_9181C

entry   D_8589C
    .4byte  D_91824

entry   D_858A0
    .4byte  D_9182C, D_91834

entry   D_858A8
    .4byte  D_9183C

entry   D_858AC
    .4byte  D_91844, D_9184C, D_91854, D_9185C, D_91864, D_9186C
    .4byte  D_91874, D_9187C, D_91884, D_9188C, D_91894, D_9189C
    .4byte  D_918A4, D_918AC, D_918B4, D_918BC, D_918C4, D_918CC
    .4byte  D_918D4, D_918DC, D_918E4, D_918EC, D_918F4, D_918FC
    .4byte  D_91904, D_9190C, D_91914, D_9191C, D_91924, D_9192C
    .4byte  D_91934, D_9193C, D_91944, D_9194C, D_91954, D_9195C
    .4byte  D_91964, D_9196C, D_91974, D_9197C, D_91984, D_9198C
    .4byte  D_91994, D_9199C, D_919A4, D_919AC, D_919B4, D_919BC
    .4byte  D_919C4, D_919CC, D_919D4, D_919DC, D_919E4, D_919EC
    .4byte  D_919F4, D_919FC, D_91A04, D_91A0C, D_91A14, D_91A1C
    .4byte  D_91A24

entry   D_859A0
    .4byte  D_91A2C, D_91A34, D_91A3C, D_91A44, D_91A4C, D_91A54
    .4byte  D_91A5C, D_91A64, D_91A6C, D_91A74, D_91A7C, D_91A84

entry   D_859D0
    .4byte  D_91A8C, D_91A94, D_91A9C, D_91AA4, D_91AAC, D_91AB4
    .4byte  D_91ABC, D_91AC4, D_91ACC, D_91AD4, D_91ADC, D_91AE4

entry   D_85A00
    .4byte  D_91AEC, D_91AF4, D_91AFC, D_91B04, D_91B0C, D_91B14

entry   D_85A18
    .4byte  D_91B1C, D_91B24, D_91B2C, D_91B34, D_91B3C, D_91B44
    .4byte  D_91B4C

entry   D_85A34
    .4byte  D_91B54, D_91B5C, D_91B64, D_91B6C, D_91B74, D_91B7C

entry   D_85A4C
    .4byte  D_91B84

entry   D_85A50
    .4byte  D_91B8C, D_91B94

entry   D_85A58
    .4byte  D_91B9C

entry   D_85A5C
    .4byte  D_91BA4, D_91BAC, D_91BB4, D_91BBC, D_91BC4, D_91BCC
    .4byte  D_91BD4, D_91BDC, D_91BE4, D_91BEC, D_91BF4, D_91BFC
    .4byte  D_91C04, D_91C0C, D_91C14, D_91C1C, D_91C24, D_91C2C
    .4byte  D_91C34, D_91C3C, D_91C44, D_91C4C, D_91C54, D_91C5C
    .4byte  D_91C64, D_91C6C, D_91C74, D_91C7C, D_91C84, D_91C8C
    .4byte  D_91C94, D_91C9C, D_91CA4, D_91CAC, D_91CB4, D_91CBC
    .4byte  D_91CC4, D_91CCC, D_91CD4, D_91CDC, D_91CE4, D_91CEC
    .4byte  D_91CF4, D_91CFC, D_91D04, D_91D0C, D_91D14, D_91D1C
    .4byte  D_91D24, D_91D2C, D_91D34, D_91D3C, D_91D44, D_91D4C
    .4byte  D_91D54, D_91D5C, D_91D64, D_91D6C, D_91D74, D_91D7C
    .4byte  D_91D84, D_91D8C, D_91D94

entry   D_85B58
    .4byte  D_91D9C, D_91DA4, D_91DAC, D_91DB4, D_91DBC, D_91DC4
    .4byte  D_91DCC, D_91DD4, D_91DDC, D_91DE4, D_91DEC, D_91DF4
    .4byte  D_91DFC, D_91E04, D_91E0C, D_91E14

entry   D_85B98
    .4byte  D_91E1C, D_91E24, D_91E2C, D_91E34, D_91E3C, D_91E44
    .4byte  D_91E4C, D_91E54, D_91E5C

entry   D_85BBC
    .4byte  D_91E64, D_91E6C, D_91E74, D_91E7C

entry   D_85BCC
    .4byte  D_91E84, D_91E8C, D_91E94, D_91E9C, D_91EA4, D_91EAC

entry   D_85BE4
    .4byte  D_91EB4, D_91EBC, D_91EC4, D_91ECC, D_91ED4

entry   D_85BF8
    .4byte  D_91EDC

entry   D_85BFC
    .4byte  D_91EE4

entry   D_85C00
    .4byte  D_91EEC

entry   D_85C04
    .4byte  D_91EF4, D_91EFC, D_91F04, D_91F0C, D_91F14, D_91F1C
    .4byte  D_91F24, D_91F2C, D_91F34, D_91F3C, D_91F44, D_91F4C
    .4byte  D_91F54, D_91F5C, D_91F64, D_91F6C, D_91F74, D_91F7C
    .4byte  D_91F84, D_91F8C, D_91F94, D_91F9C, D_91FA4, D_91FAC
    .4byte  D_91FB4, D_91FBC, D_91FC4, D_91FCC, D_91FD4, D_91FDC
    .4byte  D_91FE4, D_91FEC, D_91FF4, D_91FFC, D_92004, D_9200C
    .4byte  D_92014, D_9201C, D_92024, D_9202C, D_92034, D_9203C
    .4byte  D_92044

entry   D_85CB0
    .4byte  D_9204C, D_92054, D_9205C, D_92064, D_9206C, D_92074
    .4byte  D_9207C, D_92084, D_9208C, D_92094, D_9209C, D_920A4
    .4byte  D_920AC, D_920B4, D_920BC, D_920C4, D_920CC, D_920D4
    .4byte  D_920DC

entry   D_85CFC
    .4byte  D_920E4, D_920EC, D_920F4, D_920FC, D_92104, D_9210C
    .4byte  D_92114

entry   D_85D18
    .4byte  D_9211C

entry   D_85D1C
    .4byte  D_92124, D_9212C, D_92134, D_9213C, D_92144, D_9214C

entry   D_85D34
    .4byte  D_92154, D_9215C, D_92164, D_9216C, D_92174, D_9217C
    .4byte  D_92184, D_9218C, D_92194, D_9219C, D_921A4, D_921AC

entry   D_85D64
    .4byte  D_921B4

entry   D_85D68
    .4byte  D_921BC, D_921C4

entry   D_85D70
    .4byte  D_921CC

entry   D_85D74
    .4byte  D_921D4, D_921DC, D_921E4, D_921EC, D_921F4, D_921FC
    .4byte  D_92204, D_9220C, D_92214, D_9221C, D_92224, D_9222C
    .4byte  D_92234, D_9223C, D_92244, D_9224C, D_92254, D_9225C
    .4byte  D_92264, D_9226C, D_92274, D_9227C

entry   D_85DCC
    .4byte  D_92284, D_9228C, D_92294, D_9229C, D_922A4, D_922AC
    .4byte  D_922B4, D_922BC, D_922C4, D_922CC, D_922D4, D_922DC
    .4byte  D_922E4, D_922EC, D_922F4, D_922FC, D_92304, D_9230C
    .4byte  D_92314

entry   D_85E18
    .4byte  D_9231C, D_92324, D_9232C, D_92334, D_9233C, D_92344
    .4byte  D_9234C, D_92354, D_9235C, D_92364, D_9236C, D_92374

entry   D_85E48
    .4byte  D_9237C

entry   D_85E4C
    .4byte  D_92384, D_9238C, D_92394, D_9239C, D_923A4, D_923AC
    .4byte  D_923B4

entry   D_85E68
    .4byte  D_923BC, D_923C4, D_923CC, D_923D4

entry   D_85E78
    .4byte  D_923DC

entry   D_85E7C
    .4byte  D_923E4

entry   D_85E80
    .4byte  D_923EC

entry   D_85E84
    .4byte  D_923F4, D_923FC, D_92404, D_9240C, D_92414, D_9241C
    .4byte  D_92424, D_9242C, D_92434, D_9243C, D_92444, D_9244C
    .4byte  D_92454, D_9245C, D_92464, D_9246C, D_92474, D_9247C
    .4byte  D_92484, D_9248C, D_92494, D_9249C, D_924A4, D_924AC
    .4byte  D_924B4, D_924BC, D_924C4, D_924CC, D_924D4, D_924DC
    .4byte  D_924E4, D_924EC, D_924F4, D_924FC, D_92504, D_9250C
    .4byte  D_92514, D_9251C, D_92524

entry   D_85F20
    .4byte  D_9252C, D_92534, D_9253C

entry   D_85F2C
    .4byte  D_92544, D_9254C

entry   D_85F34
    .4byte  D_92554, D_9255C, D_92564

entry   D_85F40
    .4byte  D_9256C, D_92574, D_9257C, D_92584, D_9258C, D_92594
    .4byte  D_9259C, D_925A4

entry   D_85F60
    .4byte  D_925AC, D_925B4, D_925BC, D_925C4, D_925CC, D_925D4
    .4byte  D_925DC

entry   D_85F7C
    .4byte  D_925E4

entry   D_85F80
    .4byte  D_925EC

entry   D_85F84
    .4byte  D_925F4

entry   D_85F88
    .4byte  D_925FC, D_92604, D_9260C, D_92614, D_9261C, D_92624
    .4byte  D_9262C, D_92634, D_9263C

entry   D_85FAC
    .4byte  D_92644, D_9264C

entry   D_85FB4
    .4byte  D_92654, D_9265C, D_92664, D_9266C, D_92674, D_9267C
    .4byte  D_92684, D_9268C, D_92694, D_9269C, D_926A4, D_926AC
    .4byte  D_926B4, D_926BC, D_926C4, D_926CC, D_926D4, D_926DC
    .4byte  D_926E4, D_926EC, D_926F4, D_926FC, D_92704, D_9270C
    .4byte  D_92714, D_9271C, D_92724, D_9272C, D_92734

entry   D_86028
    .4byte  D_9273C, D_92744, D_9274C, D_92754, D_9275C, D_92764
    .4byte  D_9276C, D_92774, D_9277C, D_92784, D_9278C

entry   D_86054
    .4byte  D_92794, D_9279C, D_927A4

entry   D_86060
    .4byte  D_927AC, D_927B4

entry   D_86068
    .4byte  D_927BC, D_927C4, D_927CC, D_927D4, D_927DC, D_927E4

entry   D_86080
    .4byte  D_927EC, D_927F4, D_927FC, D_92804, D_9280C, D_92814
    .4byte  D_9281C

entry   D_8609C
    .4byte  D_92824

entry   D_860A0
    .4byte  D_9282C

entry   D_860A4
    .4byte  D_92834

entry   D_860A8
    .4byte  D_9283C, D_92844, D_9284C, D_92854, D_9285C, D_92864
    .4byte  D_9286C, D_92874, D_9287C, D_92884

entry   D_860D0
    .4byte  D_9288C, D_92894, D_9289C, D_928A4, D_928AC, D_928B4

entry   D_860E8
    .4byte  D_928BC, D_928C4, D_928CC, D_928D4, D_928DC, D_928E4
    .4byte  D_928EC, D_928F4, D_928FC, D_92904, D_9290C, D_92914
    .4byte  D_9291C, D_92924, D_9292C, D_92934, D_9293C, D_92944
    .4byte  D_9294C, D_92954, D_9295C, D_92964, D_9296C, D_92974
    .4byte  D_9297C, D_92984, D_9298C, D_92994, D_9299C, D_929A4
    .4byte  D_929AC, D_929B4, D_929BC, D_929C4, D_929CC, D_929D4
    .4byte  D_929DC, D_929E4, D_929EC, D_929F4, D_929FC, D_92A04
    .4byte  D_92A0C, D_92A14, D_92A1C, D_92A24, D_92A2C, D_92A34
    .4byte  D_92A3C, D_92A44, D_92A4C, D_92A54, D_92A5C, D_92A64
    .4byte  D_92A6C, D_92A74, D_92A7C, D_92A84, D_92A8C, D_92A94
    .4byte  D_92A9C, D_92AA4, D_92AAC, D_92AB4, D_92ABC, D_92AC4
    .4byte  D_92ACC

entry   D_861F4
    .4byte  D_92AD4, D_92ADC, D_92AE4, D_92AEC, D_92AF4, D_92AFC
    .4byte  D_92B04, D_92B0C, D_92B14, D_92B1C, D_92B24, D_92B2C
    .4byte  D_92B34, D_92B3C, D_92B44, D_92B4C, D_92B54, D_92B5C
    .4byte  D_92B64, D_92B6C, D_92B74, D_92B7C, D_92B84

entry   D_86250
    .4byte  D_92B8C, D_92B94, D_92B9C, D_92BA4, D_92BAC, D_92BB4
    .4byte  D_92BBC

entry   D_8626C
    .4byte  D_92BC4, D_92BCC, D_92BD4, D_92BDC, D_92BE4

entry   D_86280
    .4byte  D_92BEC, D_92BF4

entry   D_86288
    .4byte  D_92BFC, D_92C04, D_92C0C, D_92C14

entry   D_86298
    .4byte  D_92C1C

entry   D_8629C
    .4byte  D_92C24

entry   D_862A0
    .4byte  D_92C2C
