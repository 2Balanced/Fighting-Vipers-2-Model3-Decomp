/* RODATA 0x7AAD4 */
# The fighters
#
# The 16 fighters: their models with and without armour, hands, heads, the places of the body a blow
# can hit, and in the middle of the file their records. 12 and 13 are both KUHN; 15 is KUMA, who
# fights with BAHN's moves.

    .include "asm.inc"

    .section .rodata

# The lists of joints of the two fighters, eight addresses each: for the four states of the armour
# (armor_flag: 4 the upper half is off, 8 the lower) the list for the upper and for the lower body.
# Used by joint_load, joint_get_lists.
entry   joint_lists
    .4byte  joints_1_upper, joints_1_lower, joints_1_upper_bare, joints_1_lower, joints_1_upper, joints_1_lower_bare
    .4byte  joints_1_upper_bare, joints_1_lower_bare, joints_2_upper, joints_2_lower, joints_2_upper_bare, joints_2_lower
    .4byte  joints_2_upper, joints_2_lower_bare, joints_2_upper_bare, joints_2_lower_bare

# With what an attack strikes, by its unit (attk_unit): the balls of the fighter's own body, one bit
# for each.
# Used by draw_hit_balls, coli_step.
entry   attk_unit_balls
    .4byte  0, 0x18000000, 0xC00000, 0x7000000, 0x380000, 0x700000C, 0x380003, 57344
    .4byte  448, 63488, 496, 6144, 48, 0x108000F, 0x3F800, 2032
    .4byte  0xC0000000, 0x20000000, 0x40000, 0xE0000000, 0xC0040000, 6192, 0x1F000000, 0xF80000
    .4byte  0xDF000000, 0xC0F80000, 0x1F00000C, 0xF80003, 63984, 57792, 0x100F80C, 0x801F3
    .4byte  0xC0C00000, 0xD8000000, 0x78700, 0x38C00000, 6592, 57392, 63984, 0x738000F
    .4byte  0x1FF8000F, 0xDFFFFFFF, 0xD8C40000, 12, 3, 0x7000000, 0x380000, 0x7380000

# The unit for the same attack with the other side of the body, for a mirrored fighter.
# Used by move_attack.
entry   attk_unit_mirrored
    .byte   0, 2, 1, 4, 3, 6, 5, 8, 7, 10, 9, 12, 11, 13, 15, 14
    .byte   16, 17, 18, 19, 20, 21, 23, 22, 25, 24, 27, 26, 28, 29, 31, 30
    .byte   33, 32, 34, 35, 37, 36, 38, 39, 40, 41, 42, 44, 43, 46, 45, 47

# By the unit of an attack, the limbs that strike: 1 and 2 the arms, 4 and 8 the legs. start_move notes
# them in the fighter's record (attk_limbs), where nothing reads them.
# Used by start_move.
entry   attk_unit_limbs
    .byte   0, 0, 0, 0, 0, 1, 2, 0, 0, 4, 8, 4, 8, 3, 4, 8
    .byte   0, 0, 0, 0, 0, 12, 1, 2, 0, 0, 1, 2, 12, 0, 0, 0
    .byte   0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0
    .byte   0, 0, 0, 0

# The number at 0x1A78 of the fighter for the other side of the body. Nothing sets that number.
# Used by start_move.
entry   b1A78_when_mirrored
    .byte   0, 1, 3, 8, 9, 10, 11, 4, 5, 6, 7, 13, 20, 21, 22, 15
    .byte   16, 17
    .space  106

# By attk_point, the least and the most of a factor start_move works out for an attack: all 0, and
# nothing uses the factor.
# Used by start_move. The move scripts have points up to 9: 8 and 9 read on into undrawn_hit_words.
entry   attk_factor_limits
    .space  64

# Words no code draws, like those of the debug windows. Only start_move reads the first four, as
# attk_factor_limits[8] and [9].
entry   undrawn_hit_words
    .4byte  hit_text_4, ex_dam_text, land_text_3, nage_text_4, hit_text_5, b_counter_text_2
    .4byte  s_counter_text_3, counter_text_3, nage_text_5, cnt_nage_text, nagenuke_text, cmb_nage_text
    .4byte  samu_text, total_dam_text, spaces_14_text, air_text_4, syagami_text_5, down_text_5
    .4byte  yoke_text_4, behind_text, tender_text_2, point_text_4

# GRACE: the 24 models of the body, then 21 for its joints: with all armour.
entry   grace_models
    .4byte  -1, 700, -1, 757, 770, 769, 663, -1
    .4byte  650, 649, 696, -1, 664, 687, 681, 760
    .4byte  758, 668, -1, 713, 645, 643, 699, -1
    .4byte  901, 918, 913, 925, 904, 926, 905, 911
    .4byte  920, -1, -1, 924, 903, 907, 928, 912
    .4byte  921, 1009, 1010, -1, -1

# GRACE: the 24 models of the shadow: with all armour.
entry   grace_shadows
    .4byte  -1, 5272, -1, 5234, -1, 5270, 5277, 5275
    .4byte  -1, 5253, 5243, 5241, -1, 5262, -1, 5269
    .4byte  5283, 5279, -1, -1, 5252, 5249, 5245, -1

# GRACE: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   grace_models_lower_off
    .4byte  -1, 700, -1, 757, 770, 769, 663, -1
    .4byte  650, 649, 696, -1, 664, 396, 409, 413
    .4byte  416, 418, -1, 411, 415, 417, 421, -1
    .4byte  901, 918, 913, 925, 904, 926, 905, 911
    .4byte  920, -1, -1, 917, 910, 906, 927, 900
    .4byte  923, 1139, 1140, -1, -1

# GRACE: the 24 models of the shadow: without the lower armour.
entry   grace_shadows_lower_off
    .4byte  -1, 5272, -1, 5234, -1, 5270, 5277, 5275
    .4byte  -1, 5253, 5243, 5241, -1, 5262, -1, 5269
    .4byte  5282, 5279, -1, -1, 5252, 5248, 5245, -1

# GRACE: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   grace_models_upper_off
    .4byte  -1, 55, -1, 54, 397, 401, 405, -1
    .4byte  399, 402, 406, -1, 395, 687, 681, 760
    .4byte  758, 668, -1, 713, 645, 643, 699, -1
    .4byte  902, 919, 914, 915, 908, 916, 909, 899
    .4byte  922, -1, -1, 924, 903, 907, 928, 912
    .4byte  921, 1009, 1010, -1, -1

# GRACE: the 24 models of the shadow: without the upper armour.
entry   grace_shadows_upper_off
    .4byte  -1, 5272, -1, 5237, -1, 5270, 5277, 5275
    .4byte  -1, 5253, 5243, 5241, -1, 5262, -1, 5269
    .4byte  5283, 5279, -1, -1, 5252, 5249, 5245, -1

# GRACE: the 24 models of the body, then 21 for its joints: without armour.
entry   grace_models_all_off
    .4byte  -1, 55, -1, 54, 397, 401, 405, -1
    .4byte  399, 402, 406, -1, 395, 396, 409, 413
    .4byte  416, 418, -1, 411, 415, 417, 421, -1
    .4byte  902, 919, 914, 915, 908, 916, 909, 899
    .4byte  922, -1, -1, 917, 910, 906, 927, 900
    .4byte  923, 1139, 1140, -1, -1

# GRACE: the 24 models of the shadow: without armour.
entry   grace_shadows_all_off
    .4byte  -1, 5272, -1, 5237, -1, 5270, 5277, 5275
    .4byte  -1, 5253, 5243, 5241, -1, 5262, -1, 5269
    .4byte  5282, 5279, -1, -1, 5252, 5248, 5245, -1

# BAHN: the 24 models of the body, then 21 for its joints: with all armour.
entry   bahn_models
    .4byte  -1, 91, -1, 38, -1, 94, 97, -1
    .4byte  -1, 96, 98, -1, 92, 93, 100, 102
    .4byte  105, 108, 110, 101, 104, 106, 109, 113
    .4byte  146, 128, 114, -1, -1, 123, 118, 141
    .4byte  135, -1, -1, 158, 151, 166, 162, 177
    .4byte  170, 185, 181, 196, 189

# BAHN: the 24 models of the shadow: with all armour.
entry   bahn_shadows
    .4byte  -1, 4959, -1, 4930, -1, 4869, 4905, 4951
    .4byte  -1, 4983, 4944, 4912, -1, 4862, -1, 4940
    .4byte  4879, 4961, -1, -1, 4902, 4994, 4890, -1

# BAHN: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   bahn_models_lower_off
    .4byte  -1, 91, -1, 38, -1, 94, 97, -1
    .4byte  -1, 96, 98, -1, 92, 117, 130, 132
    .4byte  134, 138, 142, 131, 133, 137, 139, 143
    .4byte  146, 128, 114, -1, -1, 123, 118, 141
    .4byte  135, -1, -1, 203, 199, 211, 207, 221
    .4byte  217, 229, 225, 240, 236

# BAHN: the 24 models of the shadow: without the lower armour.
entry   bahn_shadows_lower_off
    .4byte  -1, 4959, -1, 4930, -1, 4869, 4905, 4951
    .4byte  -1, 4983, 4944, 4912, -1, 4862, -1, 4940
    .4byte  4878, 4961, -1, -1, 4902, 4993, 4890, -1

# BAHN: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   bahn_models_upper_off
    .4byte  -1, 115, -1, 39, 119, 122, 126, -1
    .4byte  120, 124, 127, -1, 116, 93, 100, 102
    .4byte  105, 108, 110, 101, 104, 106, 109, 113
    .4byte  192, 176, 145, 159, 152, 169, 164, 187
    .4byte  182, -1, -1, 158, 151, 166, 162, 177
    .4byte  170, 185, 181, 196, 189

# BAHN: the 24 models of the shadow: without the upper armour.
entry   bahn_shadows_upper_off
    .4byte  -1, 4959, -1, 4930, -1, 4868, 4904, 4951
    .4byte  -1, 4982, 4943, 4912, -1, 4862, -1, 4940
    .4byte  4879, 4961, -1, -1, 4902, 4994, 4890, -1

# BAHN: the 24 models of the body, then 21 for its joints: without armour.
entry   bahn_models_all_off
    .4byte  -1, 115, -1, 39, 119, 122, 126, -1
    .4byte  120, 124, 127, -1, 116, 117, 130, 132
    .4byte  134, 138, 142, 131, 133, 137, 139, 143
    .4byte  192, 176, 145, 159, 152, 169, 164, 187
    .4byte  182, -1, -1, 203, 199, 211, 207, 221
    .4byte  217, 229, 225, 240, 236

# BAHN: the 24 models of the shadow: without armour.
entry   bahn_shadows_all_off
    .4byte  -1, 4959, -1, 4930, -1, 4868, 4904, 4951
    .4byte  -1, 4982, 4943, 4912, -1, 4862, -1, 4940
    .4byte  4878, 4961, -1, -1, 4902, 4993, 4890, -1

# RAXEL: the 24 models of the body, then 21 for its joints: with all armour.
entry   raxel_models
    .4byte  -1, 648, -1, 759, 1078, 1047, 736, 686
    .4byte  1081, 1049, 661, 693, 665, 732, 718, 658
    .4byte  651, 719, 735, 652, 724, 717, 653, 660
    .4byte  1031, 1026, 1033, 1079, 1076, 1080, 1077, 1024
    .4byte  1035, -1, -1, 1045, 1019, 1018, 1044, 1025
    .4byte  1036, 1016, 1042, 1014, 1040

# RAXEL: the 24 models of the shadow: with all armour.
entry   raxel_shadows
    .4byte  -1, 4925, 4953, 4931, -1, 4860, 4907, 4861
    .4byte  -1, 4978, 4946, 4979, -1, 4952, -1, 4950
    .4byte  4874, 4964, -1, -1, 4911, 4990, 4893, -1

# RAXEL: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   raxel_models_lower_off
    .4byte  -1, 648, -1, 759, 1078, 1047, 736, 686
    .4byte  1081, 1049, 661, 693, 665, 434, 444, 446
    .4byte  449, 451, 1046, 445, 447, 450, 453, 1020
    .4byte  1031, 1026, 1033, 1079, 1076, 1080, 1077, 1024
    .4byte  1035, -1, -1, 1028, 1021, 1017, 1043, 1013
    .4byte  1039, 1015, 1041, 1011, 1037

# RAXEL: the 24 models of the shadow: without the lower armour.
entry   raxel_shadows_lower_off
    .4byte  -1, 4925, 4953, 4931, -1, 4860, 4907, 4861
    .4byte  -1, 4978, 4946, 4979, -1, 4952, -1, 4950
    .4byte  4873, 4964, -1, -1, 4911, 4989, 4893, -1

# RAXEL: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   raxel_models_upper_off
    .4byte  -1, 57, -1, 56, 436, 1048, 438, 442
    .4byte  437, 1050, 440, 443, 433, 732, 718, 658
    .4byte  651, 719, 735, 652, 724, 717, 653, 660
    .4byte  1032, 1027, 1034, 1029, 1022, 1030, 1023, 1012
    .4byte  1038, -1, -1, 1045, 1019, 1018, 1044, 1025
    .4byte  1036, 1016, 1042, 1014, 1040

# RAXEL: the 24 models of the shadow: without the upper armour.
entry   raxel_shadows_upper_off
    .4byte  -1, 4925, 4953, 4931, -1, 4859, 4906, 4861
    .4byte  -1, 4977, 4945, 4979, -1, 4952, -1, 4950
    .4byte  4874, 4964, -1, -1, 4911, 4990, 4893, -1

# RAXEL: the 24 models of the body, then 21 for its joints: without armour.
entry   raxel_models_all_off
    .4byte  -1, 57, -1, 56, 436, 1048, 438, 442
    .4byte  437, 1050, 440, 443, 433, 434, 444, 446
    .4byte  449, 451, 1046, 445, 447, 450, 453, 1020
    .4byte  1032, 1027, 1034, 1029, 1022, 1030, 1023, 1012
    .4byte  1038, -1, -1, 1028, 1021, 1017, 1043, 1013
    .4byte  1039, 1015, 1041, 1011, 1037

# RAXEL: the 24 models of the shadow: without armour.
entry   raxel_shadows_all_off
    .4byte  -1, 4925, 4953, 4931, -1, 4859, 4906, 4861
    .4byte  -1, 4977, 4945, 4979, -1, 4952, -1, 4950
    .4byte  4873, 4964, -1, -1, 4911, 4989, 4893, -1

# TOKIO: the 24 models of the body, then 21 for its joints: with all armour.
entry   tokio_models
    .4byte  -1, 1393, -1, 1449, -1, 1419, 1422, -1
    .4byte  -1, 1406, 1409, -1, 1399, 1442, 1424, 1417
    .4byte  1426, 1428, -1, 1411, 1403, 1413, 1415, -1
    .4byte  1443, 1435, 1389, -1, -1, -1, -1, 1401
    .4byte  1433, -1, -1, 1441, 1396, 1395, 1440, 1402
    .4byte  1434, -1, -1, -1, -1

# TOKIO: the 24 models of the shadow: with all armour.
entry   tokio_shadows
    .4byte  -1, 5163, -1, 5167, -1, 5153, 5164, 5161
    .4byte  -1, 5148, 5136, 5144, -1, 5131, -1, 5160
    .4byte  5155, 5166, -1, -1, 5142, 5150, 5138, -1

# TOKIO: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   tokio_models_lower_off
    .4byte  -1, 1393, -1, 1449, -1, 1419, 1422, -1
    .4byte  -1, 1406, 1409, -1, 1399, 1405, 1425, 1418
    .4byte  1427, 1429, -1, 1412, 1404, 1414, 1416, -1
    .4byte  1443, 1435, 1389, -1, -1, -1, -1, 1401
    .4byte  1433, -1, -1, 1430, 1398, 1394, 1439, 1392
    .4byte  1438, -1, -1, -1, -1

# TOKIO: the 24 models of the shadow: without the lower armour.
entry   tokio_shadows_lower_off
    .4byte  -1, 5163, -1, 5167, -1, 5153, 5164, 5161
    .4byte  -1, 5148, 5136, 5144, -1, 5131, -1, 5160
    .4byte  5154, 5166, -1, -1, 5142, 5149, 5138, -1

# TOKIO: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   tokio_models_upper_off
    .4byte  -1, 1432, -1, 1448, 1421, 1420, 1423, -1
    .4byte  1408, 1407, 1410, -1, 1397, 1442, 1424, 1417
    .4byte  1426, 1428, -1, 1411, 1403, 1413, 1415, -1
    .4byte  1444, 1436, 1390, -1, -1, 1431, 1400, 1391
    .4byte  1437, -1, -1, 1441, 1396, 1395, 1440, 1402
    .4byte  1434, -1, -1, -1, -1

# TOKIO: the 24 models of the shadow: without the upper armour.
entry   tokio_shadows_upper_off
    .4byte  -1, 5163, -1, 5167, -1, 5152, 5171, 5161
    .4byte  -1, 5147, 5135, 5144, -1, 5131, -1, 5160
    .4byte  5155, 5166, -1, -1, 5142, 5150, 5138, -1

# TOKIO: the 24 models of the body, then 21 for its joints: without armour.
entry   tokio_models_all_off
    .4byte  -1, 1432, -1, 1448, 1421, 1420, 1423, -1
    .4byte  1408, 1407, 1410, -1, 1397, 1405, 1425, 1418
    .4byte  1427, 1429, -1, 1412, 1404, 1414, 1416, -1
    .4byte  1444, 1436, 1390, -1, -1, 1431, 1400, 1391
    .4byte  1437, -1, -1, 1430, 1398, 1394, 1439, 1392
    .4byte  1438, -1, -1, -1, -1

# TOKIO: the 24 models of the shadow: without armour.
entry   tokio_shadows_all_off
    .4byte  -1, 5163, -1, 5167, -1, 5152, 5171, 5161
    .4byte  -1, 5147, 5135, 5144, -1, 5131, -1, 5160
    .4byte  5154, 5166, -1, -1, 5142, 5149, 5138, -1

# SANMAN: the 24 models of the body, then 21 for its joints: with all armour.
entry   sanman_models
    .4byte  -1, 48, -1, 47, 1302, 294, 297, 301
    .4byte  1301, 295, 299, 302, 1300, 290, 305, 307
    .4byte  310, 1451, -1, 306, 309, 312, 1450, -1
    .4byte  1051, 1303, 315, 1304, 1299, -1, -1, 338
    .4byte  334, -1, -1, 350, 345, 358, 355, 369
    .4byte  365, -1, -1, -1, -1

# SANMAN: the 24 models of the shadow: with all armour.
entry   sanman_shadows
    .4byte  -1, 5084, -1, 5065, -1, 5070, 5067, 5080
    .4byte  -1, 5086, 5083, 5076, -1, 5073, -1, 5079
    .4byte  5072, 5081, -1, -1, 5075, 5088, 5074, -1

# SANMAN: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   sanman_models_lower_off
    .4byte  -1, 48, -1, 47, 1302, 294, 297, 301
    .4byte  1301, 295, 299, 302, 1300, 1312, 1315, 1314
    .4byte  335, 339, -1, 1310, 1313, 337, 340, -1
    .4byte  1051, 1303, 315, 1304, 1299, -1, -1, 338
    .4byte  334, -1, -1, 964, 962, 1311, 1316, 961
    .4byte  968, -1, -1, -1, -1

# SANMAN: the 24 models of the shadow: without the lower armour.
entry   sanman_shadows_lower_off
    .4byte  -1, 5084, -1, 5065, -1, 5070, 5067, 5080
    .4byte  -1, 5086, 5083, 5076, -1, 5078, -1, 5079
    .4byte  5071, 5081, -1, -1, 5075, 5087, 5074, -1

# SANMAN: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   sanman_models_upper_off
    .4byte  -1, 50, -1, 49, 320, 324, 326, 330
    .4byte  321, 325, 327, 331, 317, 290, 305, 307
    .4byte  310, 1451, -1, 306, 309, 312, 1450, -1
    .4byte  966, 969, 959, 965, 963, -1, -1, 960
    .4byte  967, -1, -1, 350, 345, 358, 355, 369
    .4byte  365, -1, -1, -1, -1

# SANMAN: the 24 models of the shadow: without the upper armour.
entry   sanman_shadows_upper_off
    .4byte  -1, 5077, -1, 5068, -1, 5069, 5066, 5080
    .4byte  -1, 5085, 5082, 5076, -1, 5073, -1, 5079
    .4byte  5072, 5081, -1, -1, 5075, 5088, 5074, -1

# SANMAN: the 24 models of the body, then 21 for its joints: without armour.
entry   sanman_models_all_off
    .4byte  -1, 50, -1, 49, 320, 324, 326, 330
    .4byte  321, 325, 327, 331, 317, 1312, 1315, 1314
    .4byte  335, 339, -1, 1310, 1313, 337, 340, -1
    .4byte  966, 969, 959, 965, 963, -1, -1, 960
    .4byte  967, -1, -1, 964, 962, 1311, 1316, 961
    .4byte  968, -1, -1, -1, -1

# SANMAN: the 24 models of the shadow: without armour.
entry   sanman_shadows_all_off
    .4byte  -1, 5077, -1, 5068, -1, 5069, 5066, 5080
    .4byte  -1, 5085, 5082, 5076, -1, 5078, -1, 5079
    .4byte  5071, 5081, -1, -1, 5075, 5087, 5074, -1

# JANE: the 24 models of the body, then 21 for its joints: with all armour.
entry   jane_models
    .4byte  -1, 41, -1, 40, 150, 154, 157, 161
    .4byte  153, 156, 160, 163, 147, 149, 165, 168
    .4byte  172, 174, -1, 167, 171, 173, 175, -1
    .4byte  227, 209, 178, 191, 184, 204, 198, 222
    .4byte  216, -1, -1, 239, 232, 248, 244, 259
    .4byte  255, 1279, 1280, -1, -1

# JANE: the 24 models of the shadow: with all armour.
entry   jane_shadows
    .4byte  -1, 5168, -1, 5151, -1, 5172, 5141, 5162
    .4byte  -1, 5143, 5159, 5145, -1, 5134, -1, 5157
    .4byte  5133, 5165, -1, -1, 5139, 5170, 5137, -1

# JANE: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   jane_models_lower_off
    .4byte  -1, 41, -1, 40, 150, 154, 157, 161
    .4byte  153, 156, 160, 163, 147, 180, 200, 202
    .4byte  206, 210, -1, 201, 205, 208, 212, -1
    .4byte  227, 209, 178, 191, 184, 204, 198, 222
    .4byte  216, -1, -1, 268, 264, 276, 271, 284
    .4byte  280, 293, 288, -1, -1

# JANE: the 24 models of the shadow: without the lower armour.
entry   jane_shadows_lower_off
    .4byte  -1, 5168, -1, 5151, -1, 5172, 5141, 5162
    .4byte  -1, 5143, 5159, 5145, -1, 5156, -1, 5157
    .4byte  5132, 5165, -1, -1, 5139, 5169, 5137, -1

# JANE: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   jane_models_upper_off
    .4byte  -1, 43, -1, 42, 183, 188, 193, 195
    .4byte  186, 190, 194, 197, 179, 149, 165, 168
    .4byte  172, 174, -1, 167, 171, 173, 175, -1
    .4byte  260, 242, 213, 226, 219, 235, 662, 252
    .4byte  247, -1, -1, 239, 232, 248, 244, 259
    .4byte  255, 1279, 1280, -1, -1

# JANE: the 24 models of the shadow: without the upper armour.
entry   jane_shadows_upper_off
    .4byte  -1, 5146, -1, 5151, -1, 5172, 5140, 5162
    .4byte  -1, 5143, 5158, 5145, -1, 5134, -1, 5157
    .4byte  5133, 5165, -1, -1, 5139, 5170, 5137, -1

# JANE: the 24 models of the body, then 21 for its joints: without armour.
entry   jane_models_all_off
    .4byte  -1, 43, -1, 42, 183, 188, 193, 195
    .4byte  186, 190, 194, 197, 179, 180, 200, 202
    .4byte  206, 210, -1, 201, 205, 208, 212, -1
    .4byte  260, 242, 213, 226, 219, 235, 662, 252
    .4byte  247, -1, -1, 268, 264, 276, 271, 284
    .4byte  280, 293, 288, -1, -1

# JANE: the 24 models of the shadow: without armour.
entry   jane_shadows_all_off
    .4byte  -1, 5146, -1, 5151, -1, 5172, 5140, 5162
    .4byte  -1, 5143, 5158, 5145, -1, 5156, -1, 5157
    .4byte  5132, 5165, -1, -1, 5139, 5169, 5137, -1

# HONEY: the 24 models of the body, then 21 for its joints: with all armour.
entry   honey_models
    .4byte  -1, 69, -1, 68, 72, 74, 76, 78
    .4byte  73, 75, 77, 79, 70, 71, 80, 82
    .4byte  84, 86, 88, 81, 83, 85, 87, 89
    .4byte  112, 103, 90, 99, 95, -1, -1, 111
    .4byte  107, -1, -1, 125, 121, 136, 129, 144
    .4byte  140, -1, -1, 155, 148

# HONEY: the 24 models of the shadow: with all armour.
entry   honey_shadows
    .4byte  -1, 5284, -1, 5286, -1, 5265, 5276, 5273
    .4byte  -1, 5260, 5242, 5255, -1, 5235, -1, 5268
    .4byte  5274, 5280, -1, -1, 5251, 5256, 5246, -1

# HONEY: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   honey_models_lower_off
    .4byte  -1, 69, -1, 68, 72, 74, 76, 78
    .4byte  73, 75, 77, 79, 70, 4, 12, 14
    .4byte  16, 18, 20, 13, 15, 17, 19, 21
    .4byte  112, 103, 90, 99, 95, -1, -1, 111
    .4byte  107, -1, -1, 31, 30, 33, 32, 35
    .4byte  34, -1, -1, 37, 36

# HONEY: the 24 models of the shadow: without the lower armour.
entry   honey_shadows_lower_off
    .4byte  -1, 5284, -1, 5286, -1, 5265, 5276, 5273
    .4byte  -1, 5260, 5242, 5255, -1, 5235, -1, 5268
    .4byte  5274, 5280, -1, -1, 5251, 5256, 5246, -1

# HONEY: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   honey_models_upper_off
    .4byte  -1, 2, -1, 1, 689, 6, 8, 10
    .4byte  5, 7, 9, 11, 3, 71, 80, 82
    .4byte  84, 86, 88, 81, 83, 85, 87, 89
    .4byte  29, 26, 642, 23, 22, 25, 24, 28
    .4byte  27, -1, -1, 125, 121, 136, 129, 144
    .4byte  140, -1, -1, 155, 148

# HONEY: the 24 models of the shadow: without the upper armour.
entry   honey_shadows_upper_off
    .4byte  -1, 5257, -1, 5286, -1, 5264, 5276, 5273
    .4byte  -1, 5259, 5242, 5255, -1, 5235, -1, 5268
    .4byte  5274, 5280, -1, -1, 5251, 5256, 5246, -1

# HONEY: the 24 models of the body, then 21 for its joints: without armour.
entry   honey_models_all_off
    .4byte  -1, 2, -1, 1, 689, 6, 8, 10
    .4byte  5, 7, 9, 11, 3, 4, 12, 14
    .4byte  16, 18, 20, 13, 15, 17, 19, 21
    .4byte  29, 26, 642, 23, 22, 25, 24, 28
    .4byte  27, -1, -1, 31, 30, 33, 32, 35
    .4byte  34, -1, -1, 37, 36

# HONEY: the 24 models of the shadow: without armour.
entry   honey_shadows_all_off
    .4byte  -1, 5257, -1, 5286, -1, 5264, 5276, 5273
    .4byte  -1, 5259, 5242, 5255, -1, 5235, -1, 5268
    .4byte  5274, 5280, -1, -1, 5251, 5256, 5246, -1

# PICKY: the 24 models of the body, then 21 for its joints: with all armour.
entry   picky_models
    .4byte  -1, 254, -1, 46, 261, 263, 267, -1
    .4byte  262, 266, 269, -1, 256, 257, 272, 274
    .4byte  278, 282, 285, 273, 277, 279, 283, 287
    .4byte  318, 303, 289, 298, 292, -1, -1, 314
    .4byte  311, -1, -1, 329, 323, 333, 332, 343
    .4byte  336, -1, -1, 351, 347

# PICKY: the 24 models of the shadow: with all armour.
entry   picky_shadows
    .4byte  -1, 5197, -1, 5207, -1, 5200, 5205, 5189
    .4byte  -1, 5194, 5190, 5208, 5198, 5203, -1, 5202
    .4byte  5204, 5206, -1, -1, 5196, 5192, 5191, -1

# PICKY: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   picky_models_lower_off
    .4byte  -1, 254, -1, 46, 261, 263, 267, -1
    .4byte  262, 266, 269, -1, 256, 215, 234, 238
    .4byte  243, 246, 250, 237, 241, 245, 249, 251
    .4byte  318, 303, 289, 298, 292, -1, -1, 314
    .4byte  311, -1, -1, 304, 300, 313, 308, 319
    .4byte  316, -1, -1, 328, 322

# PICKY: the 24 models of the shadow: without the lower armour.
entry   picky_shadows_lower_off
    .4byte  -1, 5197, -1, 5207, -1, 5200, 5205, 5189
    .4byte  -1, 5194, 5190, 5208, 5198, 5203, -1, 5201
    .4byte  5204, 5206, -1, -1, 5195, 5192, 5191, -1

# PICKY: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   picky_models_upper_off
    .4byte  -1, 214, -1, 44, 218, 223, 228, 231
    .4byte  220, 224, 230, 233, 45, 257, 272, 274
    .4byte  278, 282, 285, 273, 277, 279, 283, 287
    .4byte  296, 281, 253, 265, 258, 275, 270, 291
    .4byte  286, -1, -1, 329, 323, 333, 332, 343
    .4byte  336, -1, -1, 351, 347

# PICKY: the 24 models of the shadow: without the upper armour.
entry   picky_shadows_upper_off
    .4byte  -1, 5197, -1, 5207, -1, 5199, 5205, 5189
    .4byte  -1, 5193, 5190, 5208, 5198, 5203, -1, 5202
    .4byte  5204, 5206, -1, -1, 5196, 5192, 5191, -1

# PICKY: the 24 models of the body, then 21 for its joints: without armour.
entry   picky_models_all_off
    .4byte  -1, 214, -1, 44, 218, 223, 228, 231
    .4byte  220, 224, 230, 233, 45, 215, 234, 238
    .4byte  243, 246, 250, 237, 241, 245, 249, 251
    .4byte  296, 281, 253, 265, 258, 275, 270, 291
    .4byte  286, -1, -1, 304, 300, 313, 308, 319
    .4byte  316, -1, -1, 328, 322

# PICKY: the 24 models of the shadow: without armour.
entry   picky_shadows_all_off
    .4byte  -1, 5197, -1, 5207, -1, 5199, 5205, 5189
    .4byte  -1, 5193, 5190, 5208, 5198, 5203, -1, 5201
    .4byte  5204, 5206, -1, -1, 5195, 5192, 5191, -1

# MAHLER: the 24 models of the body, then 21 for its joints: with all armour.
entry   mahler_models
    .4byte  -1, 474, -1, 60, 478, 480, 483, -1
    .4byte  479, 481, 484, -1, 475, 476, 485, 488
    .4byte  491, 493, 496, 487, 489, 492, 495, 497
    .4byte  545, 526, 498, 508, 503, 521, 514, 539
    .4byte  532, -1, -1, 554, 550, 564, 560, 572
    .4byte  568, 583, 579, 591, 587

# MAHLER: the 24 models of the shadow: with all armour.
entry   mahler_shadows
    .4byte  -1, 4971, 4886, 4863, -1, 4870, 4927, 4929
    .4byte  -1, 4984, 4922, 4924, -1, 4896, -1, 4938
    .4byte  4955, 4963, -1, -1, 4900, 4913, 4892, -1

# MAHLER: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   mahler_models_lower_off
    .4byte  -1, 474, -1, 60, 478, 480, 483, -1
    .4byte  479, 481, 484, -1, 475, 455, 463, 465
    .4byte  467, 469, 471, 464, 466, 468, 470, 472
    .4byte  545, 526, 498, 508, 503, 521, 514, 539
    .4byte  532, -1, -1, 513, 509, 523, 520, 530
    .4byte  527, 540, 534, 547, 544

# MAHLER: the 24 models of the shadow: without the lower armour.
entry   mahler_shadows_lower_off
    .4byte  -1, 4971, 4886, 4863, -1, 4870, 4927, 4929
    .4byte  -1, 4984, 4922, 4924, -1, 4896, -1, 4938
    .4byte  4880, 4963, -1, -1, 4900, 4995, 4892, -1

# MAHLER: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   mahler_models_upper_off
    .4byte  -1, 59, -1, 58, 456, 459, 457, 646
    .4byte  458, 461, 462, -1, 454, 476, 485, 488
    .4byte  491, 493, 496, 487, 489, 492, 495, 497
    .4byte  697, 494, 473, 482, 477, 490, 486, 505
    .4byte  501, -1, -1, 554, 550, 564, 560, 572
    .4byte  568, 583, 579, 591, 587

# MAHLER: the 24 models of the shadow: without the upper armour.
entry   mahler_shadows_upper_off
    .4byte  -1, 4917, 4937, 4863, -1, 4870, 4926, 4929
    .4byte  -1, 4984, 4921, 4924, -1, 4896, -1, 4938
    .4byte  4955, 4963, -1, -1, 4900, 4913, 4892, -1

# MAHLER: the 24 models of the body, then 21 for its joints: without armour.
entry   mahler_models_all_off
    .4byte  -1, 59, -1, 58, 456, 459, 457, 646
    .4byte  458, 461, 462, -1, 454, 455, 463, 465
    .4byte  467, 469, 471, 464, 466, 468, 470, 472
    .4byte  697, 494, 473, 482, 477, 490, 486, 505
    .4byte  501, -1, -1, 513, 509, 523, 520, 530
    .4byte  527, 540, 534, 547, 544

# MAHLER: the 24 models of the shadow: without armour.
entry   mahler_shadows_all_off
    .4byte  -1, 4917, 4937, 4863, -1, 4870, 4926, 4929
    .4byte  -1, 4984, 4921, 4924, -1, 4896, -1, 4938
    .4byte  4880, 4963, -1, -1, 4900, 4995, 4892, -1

# BM: the 24 models of the body, then 21 for its joints: with all armour.
entry   bm_models
    .4byte  -1, 368, -1, 53, 373, 375, 378, -1
    .4byte  374, 377, 379, -1, 370, 371, 380, 383
    .4byte  386, 388, 391, 382, 384, 387, 390, 392
    .4byte  425, 419, 394, 403, 398, 412, 408, 423
    .4byte  853, -1, -1, 429, 427, 432, 431, 441
    .4byte  439, 448, 435, 460, 452

# BM: the 24 models of the shadow: with all armour.
entry   bm_shadows
    .4byte  -1, 4974, 4887, 4858, -1, 4885, 4899, 4897
    .4byte  -1, 4958, 4936, 4932, -1, 4987, -1, 4939
    .4byte  4895, 4962, -1, -1, 4901, 4966, 4891, -1

# BM: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   bm_models_lower_off
    .4byte  -1, 368, -1, 53, 373, 375, 378, -1
    .4byte  374, 377, 379, -1, 370, 342, 354, 357
    .4byte  360, 362, 364, 356, 359, 361, 363, 366
    .4byte  425, 419, 394, 403, 398, 412, 408, 423
    .4byte  853, -1, -1, 407, 404, 414, 410, 422
    .4byte  420, 426, 424, 430, 428

# BM: the 24 models of the shadow: without the lower armour.
entry   bm_shadows_lower_off
    .4byte  -1, 4974, 4887, 4858, -1, 4885, 4899, 4897
    .4byte  -1, 4958, 4936, 4932, -1, 4987, -1, 4939
    .4byte  4894, 4962, -1, -1, 4901, 4965, 4891, -1

# BM: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   bm_models_upper_off
    .4byte  -1, 341, -1, 51, 344, 348, 352, -1
    .4byte  346, 349, 353, -1, 52, 371, 380, 383
    .4byte  386, 388, 391, 382, 384, 387, 390, 392
    .4byte  400, 389, 367, 376, 372, 385, 381, 851
    .4byte  393, -1, -1, 429, 427, 432, 431, 441
    .4byte  439, 448, 435, 460, 452

# BM: the 24 models of the shadow: without the upper armour.
entry   bm_shadows_upper_off
    .4byte  -1, 4918, 4988, 4865, -1, 4885, 4898, 4897
    .4byte  -1, 4958, 4935, 4932, -1, 4987, -1, 4939
    .4byte  4895, 4962, -1, -1, 4901, 4966, 4891, -1

# BM: the 24 models of the body, then 21 for its joints: without armour.
entry   bm_models_all_off
    .4byte  -1, 341, -1, 51, 344, 348, 352, -1
    .4byte  346, 349, 353, -1, 52, 342, 354, 357
    .4byte  360, 362, 364, 356, 359, 361, 363, 366
    .4byte  400, 389, 367, 376, 372, 385, 381, 851
    .4byte  393, -1, -1, 407, 404, 414, 410, 422
    .4byte  420, 426, 424, 430, 428

# BM: the 24 models of the shadow: without armour.
entry   bm_shadows_all_off
    .4byte  -1, 4918, 4988, 4865, -1, 4885, 4898, 4897
    .4byte  -1, 4958, 4935, 4932, -1, 4987, -1, 4939
    .4byte  4894, 4962, -1, -1, 4901, 4965, 4891, -1

# CHARLIE: the 24 models of the body, then 21 for its joints: with all armour.
entry   charlie_models
    .4byte  -1, 62, -1, 61, 502, 506, 510, -1
    .4byte  504, 507, 511, -1, 499, 500, 512, 516
    .4byte  518, 522, 525, 515, 517, 519, 524, 528
    .4byte  574, 556, 844, 536, 529, 551, 543, 569
    .4byte  563, -1, -1, 586, 581, 596, 592, 606
    .4byte  602, 613, 610, 617, 615

# CHARLIE: the 24 models of the shadow: with all armour.
entry   charlie_shadows
    .4byte  -1, 4975, 4875, 4857, -1, 4910, 4856, 4947
    .4byte  -1, 4949, 4973, 4908, -1, 4888, -1, 4941
    .4byte  4915, 4960, -1, -1, 4903, 4957, 4889, -1

# CHARLIE: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   charlie_models_lower_off
    .4byte  -1, 62, -1, 61, 502, 506, 510, -1
    .4byte  504, 507, 511, -1, 499, 533, 548, 552
    .4byte  555, 558, 561, 549, 553, 557, 559, 562
    .4byte  574, 556, 844, 536, 529, 551, 543, 569
    .4byte  563, -1, -1, 616, 614, 619, 618, 622
    .4byte  621, 623, 620, 625, 624

# CHARLIE: the 24 models of the shadow: without the lower armour.
entry   charlie_shadows_lower_off
    .4byte  -1, 4975, 4875, 4857, -1, 4910, 4856, 4947
    .4byte  -1, 4949, 4973, 4908, -1, 4942, -1, 4941
    .4byte  4914, 4960, -1, -1, 4903, 4956, 4889, -1

# CHARLIE: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   charlie_models_upper_off
    .4byte  -1, 64, -1, 63, 535, 538, 542, -1
    .4byte  537, 541, 546, -1, 531, 500, 512, 516
    .4byte  518, 522, 525, 515, 517, 519, 524, 528
    .4byte  611, 577, 777, 571, 565, 588, 580, 605
    .4byte  600, -1, -1, 586, 581, 596, 592, 606
    .4byte  602, 613, 610, 617, 615

# CHARLIE: the 24 models of the shadow: without the upper armour.
entry   charlie_shadows_upper_off
    .4byte  -1, 4919, 4875, 4864, -1, 4909, 4855, 4947
    .4byte  -1, 4948, 4972, 4908, -1, 4888, -1, 4941
    .4byte  4915, 4960, -1, -1, 4903, 4957, 4889, -1

# CHARLIE: the 24 models of the body, then 21 for its joints: without armour.
entry   charlie_models_all_off
    .4byte  -1, 64, -1, 63, 535, 538, 542, -1
    .4byte  537, 541, 546, -1, 531, 533, 548, 552
    .4byte  555, 558, 561, 549, 553, 557, 559, 562
    .4byte  611, 577, 777, 571, 565, 588, 580, 605
    .4byte  600, -1, -1, 616, 614, 619, 618, 622
    .4byte  621, 623, 620, 625, 624

# CHARLIE: the 24 models of the shadow: without armour.
entry   charlie_shadows_all_off
    .4byte  -1, 4919, 4875, 4864, -1, 4909, 4855, 4947
    .4byte  -1, 4948, 4972, 4908, -1, 4942, -1, 4941
    .4byte  4914, 4960, -1, -1, 4903, 4956, 4889, -1

# EMI: the 24 models of the body, then 21 for its joints: with all armour.
entry   emi_models
    .4byte  -1, 593, -1, 67, 836, 597, 599, -1
    .4byte  802, 598, 601, -1, 594, 595, 834, 603
    .4byte  607, 609, 838, 800, 604, 608, 612, 804
    .4byte  819, 821, 817, 831, 810, 832, 811, 815
    .4byte  825, -1, -1, -1, -1, 841, 843, 816
    .4byte  826, 812, 833, 807, 828

# EMI: the 24 models of the shadow: with all armour.
entry   emi_shadows
    .4byte  -1, 5285, -1, 5233, -1, 5267, 5278, 5266
    .4byte  -1, 5250, 5244, 5263, -1, 5258, -1, 5271
    .4byte  5240, 5281, -1, -1, 5254, 5289, 5247, -1

# EMI: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   emi_models_lower_off
    .4byte  -1, 593, -1, 67, 836, 597, 599, -1
    .4byte  802, 598, 601, -1, 594, 567, 835, 578
    .4byte  584, 589, 839, 801, 582, 585, 590, 805
    .4byte  819, 821, 817, 831, 810, 832, 811, 815
    .4byte  825, -1, -1, -1, -1, 840, 842, 809
    .4byte  830, -1, -1, 806, 827

# EMI: the 24 models of the shadow: without the lower armour.
entry   emi_shadows_lower_off
    .4byte  -1, 5285, -1, 5233, -1, 5267, 5278, 5266
    .4byte  -1, 5250, 5244, 5263, -1, 5258, -1, 5271
    .4byte  5239, 5281, -1, -1, 5254, 5288, 5247, -1

# EMI: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   emi_models_upper_off
    .4byte  -1, 566, -1, 65, 837, 570, 575, -1
    .4byte  803, 573, 576, -1, 66, 595, 834, 603
    .4byte  607, 609, 838, 800, 604, 608, 612, 804
    .4byte  820, 822, 818, 823, 813, 824, 814, 808
    .4byte  829, 1294, 1295, -1, -1, 841, 843, 816
    .4byte  826, 812, 833, 807, 828

# EMI: the 24 models of the shadow: without the upper armour.
entry   emi_shadows_upper_off
    .4byte  -1, 5261, -1, 5236, -1, 5267, 5278, 5238
    .4byte  -1, 5250, 5244, 5287, -1, 5258, -1, 5271
    .4byte  5240, 5281, -1, -1, 5254, 5289, 5247, -1

# EMI: the 24 models of the body, then 21 for its joints: without armour.
entry   emi_models_all_off
    .4byte  -1, 566, -1, 65, 837, 570, 575, -1
    .4byte  803, 573, 576, -1, 66, 567, 835, 578
    .4byte  584, 589, 839, 801, 582, 585, 590, 805
    .4byte  820, 822, 818, 823, 813, 824, 814, 808
    .4byte  829, 1294, 1295, -1, -1, 840, 842, 809
    .4byte  830, -1, -1, 806, 827

# EMI: the 24 models of the shadow: without armour.
entry   emi_shadows_all_off
    .4byte  -1, 5261, -1, 5236, -1, 5267, 5278, 5238
    .4byte  -1, 5250, 5244, 5287, -1, 5258, -1, 5271
    .4byte  5239, 5281, -1, -1, 5254, 5288, 5247, -1

# KUHN: the 24 models of the body, then 21 for its joints: with all armour.
entry   kuhn12_models
    .4byte  -1, 1002, -1, 1007, 998, 997, 988, -1
    .4byte  984, 983, 992, -1, 980, 971, 986, 999
    .4byte  994, 987, 989, 990, 985, 979, 991, 993
    .4byte  970, 1008, 975, 1004, 976, 1005, 977, 981
    .4byte  995, -1, -1, 1001, 973, 978, 1006, 982
    .4byte  996, 974, 1003, 972, 1000

# KUHN: the 24 models of the shadow: with all armour.
entry   kuhn12_shadows
    .4byte  -1, 4970, 4884, -1, -1, 4872, 4867, 4928
    .4byte  -1, 4986, 4981, 4923, -1, 4883, -1, 4854
    .4byte  4882, 4877, -1, -1, 4969, 4997, 4992, -1

# KUHN: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   kuhn12_models_lower_off
    .4byte  -1, 1002, -1, 1007, 998, 997, 988, -1
    .4byte  984, 983, 992, -1, 980, 1105, 1099, 1114
    .4byte  1108, 1100, 1102, 1103, 1098, 1090, 1104, 1107
    .4byte  970, 1008, 975, 1004, 976, 1005, 977, 981
    .4byte  995, -1, -1, 1111, 1094, 1089, 1119, 1086
    .4byte  1117, 1087, 1118, 1084, 1115

# KUHN: the 24 models of the shadow: without the lower armour.
entry   kuhn12_shadows_lower_off
    .4byte  -1, 4970, 4884, -1, -1, 4872, 4867, 4928
    .4byte  -1, 4986, 4981, 4923, -1, 4933, -1, 4853
    .4byte  4881, 4876, -1, -1, 4968, 4996, 4991, -1

# KUHN: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   kuhn12_models_upper_off
    .4byte  -1, 1095, -1, 1120, 1113, 1112, 1101, -1
    .4byte  1097, 1096, 1106, -1, 1093, 971, 986, 999
    .4byte  994, 987, 989, 990, 985, 979, 991, 993
    .4byte  1083, 1121, 1088, 1109, 1091, 1110, 1092, 1085
    .4byte  1116, -1, -1, 1001, 973, 978, 1006, 982
    .4byte  996, 974, 1003, 972, 1000

# KUHN: the 24 models of the shadow: without the upper armour.
entry   kuhn12_shadows_upper_off
    .4byte  -1, 4916, 4934, -1, -1, 4871, 4866, 4928
    .4byte  -1, 4985, 4980, 4923, -1, 4883, -1, 4854
    .4byte  4882, 4877, -1, -1, 4969, 4997, 4992, -1

# KUHN: the 24 models of the body, then 21 for its joints: without armour.
entry   kuhn12_models_all_off
    .4byte  -1, 1095, -1, 1120, 1113, 1112, 1101, -1
    .4byte  1097, 1096, 1106, -1, 1093, 1105, 1099, 1114
    .4byte  1108, 1100, 1102, 1103, 1098, 1090, 1104, 1107
    .4byte  1083, 1121, 1088, 1109, 1091, 1110, 1092, 1085
    .4byte  1116, -1, -1, 1111, 1094, 1089, 1119, 1086
    .4byte  1117, 1087, 1118, 1084, 1115

# KUHN: the 24 models of the shadow: without armour.
entry   kuhn12_shadows_all_off
    .4byte  -1, 4916, 4934, -1, -1, 4871, 4866, 4928
    .4byte  -1, 4985, 4980, 4923, -1, 4933, -1, 4853
    .4byte  4881, 4876, -1, -1, 4968, 4996, 4991, -1

# KUHN: the 24 models of the body, then 21 for its joints: with all armour.
entry   kuhn13_models
    .4byte  -1, 1002, -1, 1007, 998, 997, 988, -1
    .4byte  984, 983, 992, -1, 980, 971, 986, 999
    .4byte  994, 987, 989, 990, 985, 979, 991, 993
    .4byte  970, 1008, 975, 1004, 976, 1005, 977, 981
    .4byte  995, -1, -1, 1001, 973, 978, 1006, 982
    .4byte  996, 974, 1003, 972, 1000

# KUHN: the 24 models of the shadow: with all armour.
entry   kuhn13_shadows
    .4byte  -1, 4970, 4884, -1, -1, 4872, 4867, 4928
    .4byte  -1, 4986, 4981, 4923, -1, 4883, -1, 4854
    .4byte  4882, 4877, -1, -1, 4969, 4997, 4992, -1

# KUHN: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   kuhn13_models_lower_off
    .4byte  -1, 1002, -1, 1007, 998, 997, 988, -1
    .4byte  984, 983, 992, -1, 980, 1105, 1099, 1114
    .4byte  1108, 1100, 1102, 1103, 1098, 1090, 1104, 1107
    .4byte  970, 1008, 975, 1004, 976, 1005, 977, 981
    .4byte  995, -1, -1, 1111, 1094, 1089, 1119, 1086
    .4byte  1117, 1087, 1118, 1084, 1115

# KUHN: the 24 models of the shadow: without the lower armour.
entry   kuhn13_shadows_lower_off
    .4byte  -1, 4970, 4884, -1, -1, 4872, 4867, 4928
    .4byte  -1, 4986, 4981, 4923, -1, 4933, -1, 4853
    .4byte  4881, 4876, -1, -1, 4968, 4996, 4991, -1

# KUHN: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   kuhn13_models_upper_off
    .4byte  -1, 1095, -1, 1120, 1113, 1112, 1101, -1
    .4byte  1097, 1096, 1106, -1, 1093, 971, 986, 999
    .4byte  994, 987, 989, 990, 985, 979, 991, 993
    .4byte  1083, 1121, 1088, 1109, 1091, 1110, 1092, 1085
    .4byte  1116, -1, -1, 1001, 973, 978, 1006, 982
    .4byte  996, 974, 1003, 972, 1000

# KUHN: the 24 models of the shadow: without the upper armour.
entry   kuhn13_shadows_upper_off
    .4byte  -1, 4916, 4934, -1, -1, 4871, 4866, 4928
    .4byte  -1, 4985, 4980, 4923, -1, 4883, -1, 4854
    .4byte  4882, 4877, -1, -1, 4969, 4997, 4992, -1

# KUHN: the 24 models of the body, then 21 for its joints: without armour.
entry   kuhn13_models_all_off
    .4byte  -1, 1095, -1, 1120, 1113, 1112, 1101, -1
    .4byte  1097, 1096, 1106, -1, 1093, 1105, 1099, 1114
    .4byte  1108, 1100, 1102, 1103, 1098, 1090, 1104, 1107
    .4byte  1083, 1121, 1088, 1109, 1091, 1110, 1092, 1085
    .4byte  1116, -1, -1, 1111, 1094, 1089, 1119, 1086
    .4byte  1117, 1087, 1118, 1084, 1115

# KUHN: the 24 models of the shadow: without armour.
entry   kuhn13_shadows_all_off
    .4byte  -1, 4916, 4934, -1, -1, 4871, 4866, 4928
    .4byte  -1, 4985, 4980, 4923, -1, 4933, -1, 4853
    .4byte  4881, 4876, -1, -1, 4968, 4996, 4991, -1

# DELSOL: the 24 models of the body, then 21 for its joints: with all armour.
entry   delsol_models
    .4byte  -1, 1170, -1, 1255, 1219, 1217, 1226, -1
    .4byte  1207, 1205, 1193, -1, 1192, 1240, 1230, 1221
    .4byte  1211, 1263, 1228, 1197, 1209, 1202, 1261, 1195
    .4byte  1245, 1243, 1171, 1238, 1177, 1239, 1178, 1200
    .4byte  1232, -1, -1, 1249, 1183, 1182, 1248, 1201
    .4byte  1233, 1180, 1242, 1176, 1237

# DELSOL: the 24 models of the shadow: with all armour.
entry   delsol_shadows
    .4byte  -1, 5291, 5217, 5214, -1, 5227, 5213, 5228
    .4byte  -1, 5219, 5232, 5220, -1, 5216, -1, 5229
    .4byte  5226, 5230, -1, -1, 5221, 5224, 5218, -1

# DELSOL: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   delsol_models_lower_off
    .4byte  -1, 1170, -1, 1255, 1219, 1217, 1226, -1
    .4byte  1207, 1205, 1193, -1, 1192, 1199, 1231, 1222
    .4byte  1212, 1264, 1229, 1198, 1210, 1203, 1262, 1196
    .4byte  1245, 1243, 1171, 1238, 1177, 1239, 1178, 1200
    .4byte  1232, -1, -1, 1223, 1189, 1181, 1247, 1175
    .4byte  1236, 1179, 1241, 1173, 1234

# DELSOL: the 24 models of the shadow: without the lower armour.
entry   delsol_shadows_lower_off
    .4byte  -1, 5291, 5217, 5214, -1, 5227, 5213, 5228
    .4byte  -1, 5219, 5232, 5220, -1, 5216, -1, 5229
    .4byte  5225, 5230, -1, -1, 5221, 5223, 5218, -1

# DELSOL: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   delsol_models_upper_off
    .4byte  -1, 1215, -1, 1254, 1220, 1218, 1227, -1
    .4byte  1208, 1206, 1194, -1, 1188, 1240, 1230, 1221
    .4byte  1211, 1263, 1228, 1197, 1209, 1202, 1261, 1195
    .4byte  1246, 1244, 1172, 1224, 1190, 1225, 1191, 1174
    .4byte  1235, -1, -1, 1249, 1183, 1182, 1248, 1201
    .4byte  1233, 1180, 1242, 1176, 1237

# DELSOL: the 24 models of the shadow: without the upper armour.
entry   delsol_shadows_upper_off
    .4byte  -1, 5222, 5217, 5215, -1, 5227, 5212, 5228
    .4byte  -1, 5219, 5231, 5220, -1, 5216, -1, 5229
    .4byte  5226, 5230, -1, -1, 5221, 5224, 5218, -1

# DELSOL: the 24 models of the body, then 21 for its joints: without armour.
entry   delsol_models_all_off
    .4byte  -1, 1215, -1, 1254, 1220, 1218, 1227, -1
    .4byte  1208, 1206, 1194, -1, 1188, 1199, 1231, 1222
    .4byte  1212, 1264, 1229, 1198, 1210, 1203, 1262, 1196
    .4byte  1246, 1244, 1172, 1224, 1190, 1225, 1191, 1174
    .4byte  1235, -1, -1, 1223, 1189, 1181, 1247, 1175
    .4byte  1236, 1179, 1241, 1173, 1234

# DELSOL: the 24 models of the shadow: without armour.
entry   delsol_shadows_all_off
    .4byte  -1, 5222, 5217, 5215, -1, 5227, 5212, 5228
    .4byte  -1, 5219, 5231, 5220, -1, 5216, -1, 5229
    .4byte  5225, 5230, -1, -1, 5221, 5223, 5218, -1

# KUMA: the 24 models of the body, then 21 for its joints: with all armour.
entry   kuma_models
    .4byte  -1, 4748, -1, 4742, -1, -1, 4712, 4815
    .4byte  -1, 4758, 4743, 4647, -1, 4691, -1, 4692
    .4byte  -1, 4730, -1, -1, 4760, -1, 4752, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1

# KUMA: the 24 models of the shadow: with all armour.
entry   kuma_shadows
    .4byte  -1, 4813, 4668, 4745, 4706, 4708, 4659, 4747
    .4byte  4772, 4773, 4786, 4720, 4650, 4670, 4660, 4698
    .4byte  4694, 4675, 4656, 4787, 4765, 4762, 4799, 4783

# KUMA: the 24 models of the body, then 21 for its joints: without the lower armour.
entry   kuma_models_lower_off
    .4byte  -1, 4748, -1, 4742, -1, -1, 4712, 4815
    .4byte  -1, 4758, 4743, 4647, -1, 4739, -1, 4648
    .4byte  -1, 4685, -1, -1, 4611, -1, 4757, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1

# KUMA: the 24 models of the shadow: without the lower armour.
entry   kuma_shadows_lower_off
    .4byte  -1, 4813, 4668, 4745, 4706, 4708, 4659, 4747
    .4byte  4772, 4773, 4786, 4720, 4650, 4670, 4660, 4698
    .4byte  4694, 4675, 4656, 4787, 4765, 4762, 4799, 4783

# KUMA: the 24 models of the body, then 21 for its joints: without the upper armour.
entry   kuma_models_upper_off
    .4byte  -1, 4776, -1, 4681, -1, -1, 4695, 4781
    .4byte  -1, 4809, 4764, 4654, -1, 4691, -1, 4692
    .4byte  -1, 4730, -1, -1, 4760, -1, 4752, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1

# KUMA: the 24 models of the shadow: without the upper armour.
entry   kuma_shadows_upper_off
    .4byte  -1, 4813, 4668, 4745, 4706, 4708, 4659, 4747
    .4byte  4772, 4773, 4786, 4720, 4650, 4670, 4660, 4698
    .4byte  4694, 4675, 4656, 4787, 4765, 4762, 4799, 4783

# KUMA: the 24 models of the body, then 21 for its joints: without armour.
entry   kuma_models_all_off
    .4byte  -1, 4776, -1, 4681, -1, -1, 4695, 4781
    .4byte  -1, 4809, 4764, 4654, -1, 4739, -1, 4648
    .4byte  -1, 4685, -1, -1, 4611, -1, 4757, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1, -1, -1, -1
    .4byte  -1, -1, -1, -1, -1

# KUMA: the 24 models of the shadow: without armour.
entry   kuma_shadows_all_off
    .4byte  -1, 4813, 4668, 4745, 4706, 4708, 4659, 4747
    .4byte  4772, 4773, 4786, 4720, 4650, 4670, 4660, 4698
    .4byte  4694, 4675, 4656, 4787, 4765, 4762, 4799, 4783

# Fighter 0, GRACE.
entry   grace_chara
    # models: with armour, upper off, lower off, all off
    .4byte  grace_models, grace_models_upper_off, grace_models_lower_off, grace_models_all_off
    # the same for the shadow
    .4byte  grace_shadows, grace_shadows_upper_off, grace_shadows_lower_off, grace_shadows_all_off
    .4byte  grace_shadows, grace_shadows_upper_off, grace_shadows_lower_off, grace_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  grace_hands, grace_heads                        # hands, heads
    .4byte  grace_joints                                    # bones
    .4byte  grace_moves, grace_places                       # moves, places of the body
    .float  4.0
    .float  55.0, 10.0, 10.0                                # weight of the body and of the armour, upper and lower
    .float  1.5, 0.04                                       # times the gravity, height above the floor
    .2byte  5
    .2byte  150, 175                                        # strength of the armour, upper and lower
    .2byte  15, 14, 61, 61                                  # textures of the two costumes, more of them (255: none)
    .2byte  1467
    .byte   46, 24, 28, 0
    .4byte  grace_colors                                    # colours of the two costumes

# Fighter 1, BAHN.
entry   bahn_chara
    # models: with armour, upper off, lower off, all off
    .4byte  bahn_models, bahn_models_upper_off, bahn_models_lower_off, bahn_models_all_off
    # the same for the shadow
    .4byte  bahn_shadows, bahn_shadows_upper_off, bahn_shadows_lower_off, bahn_shadows_all_off
    .4byte  bahn_shadows, bahn_shadows_upper_off, bahn_shadows_lower_off, bahn_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  bahn_hands, bahn_heads                          # hands, heads
    .4byte  bahn_joints                                     # bones
    .4byte  bahn_moves, bahn_places                         # moves, places of the body
    .float  3.0
    .float  80.0, 18.0, 12.0                                # weight of the body and of the armour, upper and lower
    .float  2.0, -0.01                                      # times the gravity, height above the floor
    .2byte  7
    .2byte  200, 200                                        # strength of the armour, upper and lower
    .2byte  13, 12, 255, 255                                # textures of the two costumes, more of them (255: none)
    .2byte  765
    .byte   40, 24, 28, 0
    .4byte  bahn_colors                                     # colours of the two costumes

# Fighter 2, RAXEL.
entry   raxel_chara
    # models: with armour, upper off, lower off, all off
    .4byte  raxel_models, raxel_models_upper_off, raxel_models_lower_off, raxel_models_all_off
    # the same for the shadow
    .4byte  raxel_shadows, raxel_shadows_upper_off, raxel_shadows_lower_off, raxel_shadows_all_off
    .4byte  raxel_shadows, raxel_shadows_upper_off, raxel_shadows_lower_off, raxel_shadows_all_off
    .4byte  raxel_parts                                     # models on parts of the body (-1: none)
    .4byte  raxel_hands, raxel_heads                        # hands, heads
    .4byte  raxel_joints                                    # bones
    .4byte  raxel_moves, raxel_places                       # moves, places of the body
    .float  3.0
    .float  54.0, 13.0, 8.0                                 # weight of the body and of the armour, upper and lower
    .float  2.0, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  150, 200                                        # strength of the armour, upper and lower
    .2byte  19, 18, 66, 66                                  # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   40, 24, 32, 0
    .4byte  raxel_colors                                    # colours of the two costumes

# Fighter 3, TOKIO.
entry   tokio_chara
    # models: with armour, upper off, lower off, all off
    .4byte  tokio_models, tokio_models_upper_off, tokio_models_lower_off, tokio_models_all_off
    # the same for the shadow
    .4byte  tokio_shadows, tokio_shadows_upper_off, tokio_shadows_lower_off, tokio_shadows_all_off
    .4byte  tokio_shadows, tokio_shadows_upper_off, tokio_shadows_lower_off, tokio_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  tokio_hands, tokio_heads                        # hands, heads
    .4byte  tokio_joints                                    # bones
    .4byte  tokio_moves, tokio_places                       # moves, places of the body
    .float  3.0
    .float  69.0, 11.0, 6.0                                 # weight of the body and of the armour, upper and lower
    .float  1.5, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  150, 200                                        # strength of the armour, upper and lower
    .2byte  25, 24, 72, 71                                  # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 28, 0
    .4byte  tokio_colors                                    # colours of the two costumes

# Fighter 4, SANMAN.
entry   sanman_chara
    # models: with armour, upper off, lower off, all off
    .4byte  sanman_models, sanman_models_upper_off, sanman_models_lower_off, sanman_models_all_off
    # the same for the shadow
    .4byte  sanman_shadows, sanman_shadows_upper_off, sanman_shadows_lower_off, sanman_shadows_all_off
    .4byte  sanman_shadows, sanman_shadows_upper_off, sanman_shadows_lower_off, sanman_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  sanman_hands, sanman_heads                      # hands, heads
    .4byte  sanman_joints                                   # bones
    .4byte  sanman_moves, sanman_places                     # moves, places of the body
    .float  2.7
    .float  108.0, 33.3, 9.9                                # weight of the body and of the armour, upper and lower
    .float  2.5, -0.01                                      # times the gravity, height above the floor
    .2byte  9
    .2byte  150, 225                                        # strength of the armour, upper and lower
    .2byte  38, 37, 67, 67                                  # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   38, 24, 28, 0
    .4byte  sanman_colors                                   # colours of the two costumes

# Fighter 5, JANE.
entry   jane_chara
    # models: with armour, upper off, lower off, all off
    .4byte  jane_models, jane_models_upper_off, jane_models_lower_off, jane_models_all_off
    # the same for the shadow
    .4byte  jane_shadows, jane_shadows_upper_off, jane_shadows_lower_off, jane_shadows_all_off
    .4byte  jane_shadows, jane_shadows_upper_off, jane_shadows_lower_off, jane_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  jane_hands, jane_heads                          # hands, heads
    .4byte  jane_joints                                     # bones
    .4byte  jane_moves, jane_places                         # moves, places of the body
    .float  2.7
    .float  72.0, 13.0, 7.0                                 # weight of the body and of the armour, upper and lower
    .float  2.0, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  150, 300                                        # strength of the armour, upper and lower
    .2byte  17, 16, 64, 64                                  # textures of the two costumes, more of them (255: none)
    .2byte  1484
    .byte   40, 24, 28, 0
    .4byte  jane_colors                                     # colours of the two costumes

# Fighter 6, HONEY.
entry   honey_chara
    # models: with armour, upper off, lower off, all off
    .4byte  honey_models, honey_models_upper_off, honey_models_lower_off, honey_models_all_off
    # the same for the shadow
    .4byte  honey_shadows, honey_shadows_upper_off, honey_shadows_lower_off, honey_shadows_all_off
    .4byte  honey_shadows, honey_shadows_upper_off, honey_shadows_lower_off, honey_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  honey_hands, honey_heads                        # hands, heads
    .4byte  honey_joints                                    # bones
    .4byte  honey_moves, honey_places                       # moves, places of the body
    .float  4.0
    .float  44.0, 13.0, 7.4                                 # weight of the body and of the armour, upper and lower
    .float  2.0, 0.01                                       # times the gravity, height above the floor
    .2byte  5
    .2byte  175, 150                                        # strength of the armour, upper and lower
    .2byte  30, 29, 63, 62                                  # textures of the two costumes, more of them (255: none)
    .2byte  1333
    .byte   40, 24, 28, 0
    .4byte  honey_colors                                    # colours of the two costumes

# Fighter 7, PICKY.
entry   picky_chara
    # models: with armour, upper off, lower off, all off
    .4byte  picky_models, picky_models_upper_off, picky_models_lower_off, picky_models_all_off
    # the same for the shadow
    .4byte  picky_shadows, picky_shadows_upper_off, picky_shadows_lower_off, picky_shadows_all_off
    .4byte  picky_shadows, picky_shadows_upper_off, picky_shadows_lower_off, picky_shadows_all_off
    .4byte  picky_parts                                     # models on parts of the body (-1: none)
    .4byte  picky_hands, picky_heads                        # hands, heads
    .4byte  picky_joints                                    # bones
    .4byte  picky_moves, picky_places                       # moves, places of the body
    .float  4.0
    .float  48.0, 8.1, 6.3                                  # weight of the body and of the armour, upper and lower
    .float  1.75, -0.04                                     # times the gravity, height above the floor
    .2byte  5
    .2byte  150, 175                                        # strength of the armour, upper and lower
    .2byte  36, 35, 65, 65                                  # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   44, 24, 32, 0
    .4byte  picky_colors                                    # colours of the two costumes

# Fighter 8, MAHLER.
entry   mahler_chara
    # models: with armour, upper off, lower off, all off
    .4byte  mahler_models, mahler_models_upper_off, mahler_models_lower_off, mahler_models_all_off
    # the same for the shadow
    .4byte  mahler_shadows, mahler_shadows_upper_off, mahler_shadows_lower_off, mahler_shadows_all_off
    .4byte  mahler_shadows, mahler_shadows_upper_off, mahler_shadows_lower_off, mahler_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  mahler_hands, mahler_heads                      # hands, heads
    .4byte  mahler_joints                                   # bones
    .4byte  mahler_moves, mahler_places                     # moves, places of the body
    .float  3.0
    .float  90.0, 8.8, 8.4                                  # weight of the body and of the armour, upper and lower
    .float  1.5, 0.02                                       # times the gravity, height above the floor
    .2byte  3
    .2byte  150, 200                                        # strength of the armour, upper and lower
    .2byte  34, 33, 255, 255                                # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 28, 0
    .4byte  mahler_colors                                   # colours of the two costumes

# Fighter 9, BM.
entry   bm_chara
    # models: with armour, upper off, lower off, all off
    .4byte  bm_models, bm_models_upper_off, bm_models_lower_off, bm_models_all_off
    # the same for the shadow
    .4byte  bm_shadows, bm_shadows_upper_off, bm_shadows_lower_off, bm_shadows_all_off
    .4byte  bm_shadows, bm_shadows_upper_off, bm_shadows_lower_off, bm_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  bm_hands, bm_heads                              # hands, heads
    .4byte  bm_joints                                       # bones
    .4byte  bm_moves, bm_places                             # moves, places of the body
    .float  3.0
    .float  110.0, 21.2, 14.4                               # weight of the body and of the armour, upper and lower
    .float  1.5, 0.14                                       # times the gravity, height above the floor
    .2byte  3
    .2byte  400, 400                                        # strength of the armour, upper and lower
    .2byte  26, 26, 255, 255                                # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   42, 24, 28, 0
    .4byte  bm_colors                                       # colours of the two costumes

# Fighter 10, CHARLIE.
entry   charlie_chara
    # models: with armour, upper off, lower off, all off
    .4byte  charlie_models, charlie_models_upper_off, charlie_models_lower_off, charlie_models_all_off
    # the same for the shadow
    .4byte  charlie_shadows, charlie_shadows_upper_off, charlie_shadows_lower_off, charlie_shadows_all_off
    .4byte  charlie_shadows, charlie_shadows_upper_off, charlie_shadows_lower_off
    .4byte  charlie_shadows_all_off
    .4byte  charlie_parts                                   # models on parts of the body (-1: none)
    .4byte  charlie_hands, charlie_heads                    # hands, heads
    .4byte  charlie_joints                                  # bones
    .4byte  charlie_moves, charlie_places                   # moves, places of the body
    .float  3.0
    .float  80.0, 10.0, 10.0                                # weight of the body and of the armour, upper and lower
    .float  1.5, 0.01                                       # times the gravity, height above the floor
    .2byte  7
    .2byte  180, 200                                        # strength of the armour, upper and lower
    .2byte  28, 27, 59, 59                                  # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 32, 0
    .4byte  charlie_colors                                  # colours of the two costumes

# Fighter 11, EMI.
entry   emi_chara
    # models: with armour, upper off, lower off, all off
    .4byte  emi_models, emi_models_upper_off, emi_models_lower_off, emi_models_all_off
    # the same for the shadow
    .4byte  emi_shadows, emi_shadows_upper_off, emi_shadows_lower_off, emi_shadows_all_off
    .4byte  emi_shadows, emi_shadows_upper_off, emi_shadows_lower_off, emi_shadows_all_off
    .4byte  emi_parts                                       # models on parts of the body (-1: none)
    .4byte  emi_hands, emi_heads                            # hands, heads
    .4byte  emi_joints                                      # bones
    .4byte  emi_moves, emi_places                           # moves, places of the body
    .float  4.0
    .float  44.0, 5.0, 5.0                                  # weight of the body and of the armour, upper and lower
    .float  1.5, -0.07                                      # times the gravity, height above the floor
    .2byte  7
    .2byte  150, 200                                        # strength of the armour, upper and lower
    .2byte  23, 22, 70, 70                                  # textures of the two costumes, more of them (255: none)
    .2byte  1362
    .byte   46, 24, 32, 0
    .4byte  emi_colors                                      # colours of the two costumes

# Fighter 12, KUHN.
entry   kuhn12_chara
    # models: with armour, upper off, lower off, all off
    .4byte  kuhn12_models, kuhn12_models_upper_off, kuhn12_models_lower_off, kuhn12_models_all_off
    # the same for the shadow
    .4byte  kuhn12_shadows, kuhn12_shadows_upper_off, kuhn12_shadows_lower_off, kuhn12_shadows_all_off
    .4byte  kuhn12_shadows, kuhn12_shadows_upper_off, kuhn12_shadows_lower_off, kuhn12_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  kuhn12_hands, kuhn12_heads                      # hands, heads
    .4byte  kuhn_joints                                     # bones
    .4byte  kuhn_moves, kuhn_places                         # moves, places of the body
    .float  3.0
    .float  45.0, 20.0, 20.0                                # weight of the body and of the armour, upper and lower
    .float  1.5, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  1200, 1200                                      # strength of the armour, upper and lower
    .2byte  32, 31, 255, 255                                # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 28, 0
    .4byte  kuhn_colors                                     # colours of the two costumes

# Fighter 13, KUHN.
entry   kuhn13_chara
    # models: with armour, upper off, lower off, all off
    .4byte  kuhn13_models, kuhn13_models_upper_off, kuhn13_models_lower_off, kuhn13_models_all_off
    # the same for the shadow
    .4byte  kuhn13_shadows, kuhn13_shadows_upper_off, kuhn13_shadows_lower_off, kuhn13_shadows_all_off
    .4byte  kuhn13_shadows, kuhn13_shadows_upper_off, kuhn13_shadows_lower_off, kuhn13_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  kuhn13_hands, kuhn13_heads                      # hands, heads
    .4byte  kuhn_joints                                     # bones
    .4byte  kuhn_moves, kuhn_places                         # moves, places of the body
    .float  3.0
    .float  45.0, 20.0, 20.0                                # weight of the body and of the armour, upper and lower
    .float  1.5, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  400, 400                                        # strength of the armour, upper and lower
    .2byte  32, 31, 255, 255                                # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 28, 0
    .4byte  kuhn_colors                                     # colours of the two costumes

# Fighter 14, DELSOL.
entry   delsol_chara
    # models: with armour, upper off, lower off, all off
    .4byte  delsol_models, delsol_models_upper_off, delsol_models_lower_off, delsol_models_all_off
    # the same for the shadow
    .4byte  delsol_shadows, delsol_shadows_upper_off, delsol_shadows_lower_off, delsol_shadows_all_off
    .4byte  delsol_shadows, delsol_shadows_upper_off, delsol_shadows_lower_off, delsol_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  delsol_hands, delsol_heads                      # hands, heads
    .4byte  delsol_joints                                   # bones
    .4byte  delsol_moves, delsol_places                     # moves, places of the body
    .float  3.0
    .float  80.0, 5.0, 5.0                                  # weight of the body and of the armour, upper and lower
    .float  1.5, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  120, 150                                        # strength of the armour, upper and lower
    .2byte  21, 20, 69, 68                                  # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 28, 0
    .4byte  delsol_colors                                   # colours of the two costumes

# Fighter 15, KUMA.
entry   kuma_chara
    # models: with armour, upper off, lower off, all off
    .4byte  kuma_models, kuma_models_upper_off, kuma_models_lower_off, kuma_models_all_off
    # the same for the shadow
    .4byte  kuma_shadows, kuma_shadows_upper_off, kuma_shadows_lower_off, kuma_shadows_all_off
    .4byte  kuma_shadows, kuma_shadows_upper_off, kuma_shadows_lower_off, kuma_shadows_all_off
    .4byte  -1                                              # models on parts of the body (-1: none)
    .4byte  kuma_hands, kuma_heads                          # hands, heads
    .4byte  bahn_joints                                     # bones
    .4byte  bahn_moves, kuma_places                         # moves, places of the body
    .float  3.0
    .float  70.0, 10.0, 10.0                                # weight of the body and of the armour, upper and lower
    .float  1.5, 0.0                                        # times the gravity, height above the floor
    .2byte  7
    .2byte  150, 200                                        # strength of the armour, upper and lower
    .2byte  13, 13, 255, 255                                # textures of the two costumes, more of them (255: none)
    .2byte  -1
    .byte   46, 24, 28, 0
    .4byte  kuma_colors                                     # colours of the two costumes

# The fighters by number.
# Used by get_costume_colors, joint_load, start_winner_pose, start_defeat_scene,
# player_load_chara, player_place and 4 more.
entry   chara_records
    .4byte  grace_chara                                     # 0 GRACE
    .4byte  bahn_chara                                      # 1 BAHN
    .4byte  raxel_chara                                     # 2 RAXEL
    .4byte  tokio_chara                                     # 3 TOKIO
    .4byte  sanman_chara                                    # 4 SANMAN
    .4byte  jane_chara                                      # 5 JANE
    .4byte  honey_chara                                     # 6 HONEY
    .4byte  picky_chara                                     # 7 PICKY
    .4byte  mahler_chara                                    # 8 MAHLER
    .4byte  bm_chara                                        # 9 BM
    .4byte  charlie_chara                                   # 10 CHARLIE
    .4byte  emi_chara                                       # 11 EMI
    .4byte  kuhn12_chara                                    # 12 KUHN
    .4byte  kuhn13_chara                                    # 13 KUHN
    .4byte  delsol_chara                                    # 14 DELSOL
    .4byte  kuma_chara                                      # 15 KUMA

# GRACE: colours of the two costumes, two for each.
entry   grace_colors
    .byte   255, 255, 255, 0
    .byte   102, 0, 255, 0
    .byte   255, 255, 255, 0
    .byte   51, 255, 0, 0

# BAHN: colours of the two costumes, two for each.
entry   bahn_colors
    .byte   0, 25, 76, 0
    .byte   76, 0, 0, 0
    .byte   0, 25, 76, 0
    .byte   255, 255, 255, 0

# RAXEL: colours of the two costumes, two for each.
entry   raxel_colors
    .byte   76, 0, 0, 0
    .byte   255, 255, 255, 0
    .byte   76, 0, 76, 0
    .byte   255, 255, 255, 0

# TOKIO: colours of the two costumes, two for each.
entry   tokio_colors
    .byte   0, 76, 255, 0
    .byte   0, 0, 0, 0
    .byte   255, 0, 204, 0
    .byte   127, 127, 127, 0

# SANMAN: colours of the two costumes, two for each.
entry   sanman_colors
    .byte   255, 255, 255, 0
    .byte   0, 255, 255, 0
    .byte   255, 255, 255, 0
    .byte   255, 0, 0, 0

# JANE: colours of the two costumes, two for each.
entry   jane_colors
    .byte   255, 255, 255, 0
    .byte   0, 0, 255, 0
    .byte   255, 255, 255, 0
    .byte   153, 0, 0, 0

# HONEY: colours of the two costumes, two for each.
entry   honey_colors
    .byte   76, 0, 0, 0
    .byte   0, 0, 255, 0
    .byte   76, 0, 51, 0
    .byte   255, 255, 0, 0

# PICKY: colours of the two costumes, two for each.
entry   picky_colors
    .byte   255, 0, 0, 0
    .byte   255, 255, 255, 0
    .byte   0, 102, 255, 0
    .byte   255, 255, 255, 0

# MAHLER: colours of the two costumes, two for each.
entry   mahler_colors
    .byte   25, 204, 255, 0
    .byte   0, 0, 153, 0
    .byte   255, 255, 255, 0
    .byte   255, 0, 76, 0

# BM: colours of the two costumes, two for each.
entry   bm_colors
    .byte   76, 229, 255, 0
    .byte   255, 255, 255, 0
    .byte   76, 229, 255, 0
    .byte   255, 255, 255, 0

# CHARLIE: colours of the two costumes, two for each.
entry   charlie_colors
    .byte   204, 0, 127, 0
    .byte   0, 255, 0, 0
    .byte   255, 255, 0, 0
    .byte   0, 51, 255, 0

# EMI: colours of the two costumes, two for each.
entry   emi_colors
    .byte   255, 153, 255, 0
    .byte   255, 255, 102, 0
    .byte   76, 255, 76, 0
    .byte   0, 0, 76, 0

# KUHN: colours of the two costumes, two for each.
entry   kuhn_colors
    .byte   255, 255, 255, 0
    .byte   255, 255, 255, 0
    .byte   0, 153, 204, 0
    .byte   0, 153, 204, 0

# DELSOL: colours of the two costumes, two for each.
entry   delsol_colors
    .byte   0, 204, 255, 0
    .byte   0, 0, 255, 0
    .byte   255, 0, 127, 0
    .byte   255, 0, 0, 0

# KUMA: colours of the two costumes, two for each.
entry   kuma_colors
    .space  16

# The models a fighter carries (PartModel in include/player.h), ended by -1: the model when it is on
# the body, in the hand and moving by itself, the same for the shadow, whether it is placed on the
# first one, the matrix it hangs from and the hand that holds it, its angles on the body and in the
# hand, and its place.

# PICKY.
entry   picky_parts
    .2byte  0, 4826, 4826, 4827, 0, 5210, 5210, 5211
    .byte   0, 1, 1, 255
    .2byte  1280, 2048, 17408, 0, 0, 0
    .float  0.2, 0.14, 0.1
    .4byte  -1, -1

# RAXEL.
entry   raxel_parts
    .2byte  0, 4830, 4830, 4852, 0, 4954, 4954, 5130
    .byte   0, 1, 1, 255
    .2byte  16384, -18432, 0, 0, 0, 0
    .float  0.5, 0.15, 0.1
    .4byte  -1, -1

# RAXEL with the other guitar: the player chose it by holding the stick up when the choice of the
# fighters began (raxel_guitar_2).
# Used by player_load_chara.
entry   raxel_other_guitar
    .2byte  0, 5034, 5034, 5129, 0, 4954, 4954, 5130
    .byte   0, 1, 1, 255
    .2byte  16384, -18432, 0, 0, 0, 0
    .float  0.5, 0.15, 0.1
    .4byte  -1, -1

# CHARLIE.
entry   charlie_parts
    .2byte  0, 4751, 4751, 4751, 0, 4976, 4976, 4976
    .byte   0, 1, 1, 255
    .2byte  -728, 16384, 0, 0, 0, 0
    .float  0.235, 0.215, 0.145
    .2byte  0, 4839, 4839, 4839, 0, 4920, 4920, 4920
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.0, 0.0, 0.0
    .2byte  0, 4823, 4823, 4823, 0, -1, -1, -1
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.294, 0.0, -0.438
    .2byte  0, 4824, 4824, 4824, 0, 4967, 4967, 4967
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.397, 0.0, 0.021
    .2byte  0, 4824, 4824, 4824, 0, 4967, 4967, 4967
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.244, 0.0, -0.738
    .4byte  -1, -1

# CHARLIE without the logos of his bike, for the option BIKE LOGO set to OFF and for every country but
# Japan.
# Used by player_load_chara.
entry   charlie_no_logo
    .2byte  0, 4751, 4751, 4751, 0, 4976, 4976, 4976
    .byte   0, 1, 1, 255
    .2byte  -728, 16384, 0, 0, 0, 0
    .float  0.235, 0.215, 0.145
    .2byte  0, 4620, 4620, 4620, 0, 4920, 4920, 4920
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.0, 0.0, 0.0
    .2byte  0, 4823, 4823, 4823, 0, -1, -1, -1
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.294, 0.0, -0.438
    .2byte  0, 4824, 4824, 4824, 0, 4967, 4967, 4967
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.397, 0.0, 0.021
    .2byte  0, 4824, 4824, 4824, 0, 4967, 4967, 4967
    .byte   1, 1, 2, 0
    .2byte  0, 0, 0, 0, 0, 0
    .float  0.244, 0.0, -0.738
    .4byte  -1, -1

# EMI.
entry   emi_parts
    .space  0
    .4byte  -1, -1

# GRACE: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   grace_places
    .float  0.16, -0.025, 0.065, 0.14; .2byte  48, 0
    .float  0.16, -0.025, -0.065, 0.14; .2byte  48, 0
    .float  0.025, 0.0, 0.07, 0.12; .2byte  144, 0
    .float  0.035, 0.0, 0.0, 0.09; .2byte  240, 0
    .float  0.15, 0.0, 0.0, 0.08; .2byte  240, 0
    .float  0.025, 0.0, 0.0, 0.075; .2byte  288, 0
    .float  0.17, 0.0, 0.0, 0.075; .2byte  288, 0
    .float  0.07, 0.0, 0.0, 0.085; .2byte  336, 0
    .float  0.035, 0.0, 0.0, 0.09; .2byte  432, 0
    .float  0.15, 0.0, 0.0, 0.08; .2byte  432, 0
    .float  0.025, 0.0, 0.0, 0.075; .2byte  480, 0
    .float  0.17, 0.0, 0.0, 0.075; .2byte  480, 0
    .float  0.07, 0.0, 0.0, 0.085; .2byte  528, 0
    .float  0.02, 0.0, 0.0, 0.11; .2byte  576, 0
    .float  -0.05, 0.0, 0.0, 0.12; .2byte  672, 0
    .float  0.165, 0.0, 0.0, 0.115; .2byte  720, 0
    .float  0.33, 0.0, 0.0, 0.11; .2byte  720, 0
    .float  0.195, 0.0, 0.0, 0.11; .2byte  768, 0
    .float  0.39, 0.0, 0.0, 0.105; .2byte  768, 0
    .float  0.0, -0.12, 0.0, 0.13; .2byte  816, 0
    .float  0.0, 0.0, -0.05, 0.1; .2byte  864, 0
    .float  -0.05, 0.0, 0.0, 0.12; .2byte  912, 0
    .float  0.165, 0.0, 0.0, 0.115; .2byte  960, 0
    .float  0.33, 0.0, 0.0, 0.11; .2byte  960, 0
    .float  0.195, 0.0, 0.0, 0.11; .2byte  1008, 0
    .float  0.39, 0.0, 0.0, 0.105; .2byte  1008, 0
    .float  0.0, -0.12, 0.0, 0.13; .2byte  1056, 0
    .float  0.0, 0.0, -0.05, 0.1; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# BAHN: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   bahn_places
    .float  0.17, 0.025, 0.13, 0.2; .2byte  48, 0
    .float  0.17, 0.025, -0.13, 0.2; .2byte  48, 0
    .float  0.0, 0.0, 0.06, 0.13; .2byte  144, 0
    .float  -0.04, 0.0, 0.0, 0.16; .2byte  240, 0
    .float  0.17, 0.0, 0.0, 0.125; .2byte  240, 0
    .float  0.0, 0.0, 0.0, 0.11; .2byte  288, 0
    .float  0.16, 0.0, 0.0, 0.1; .2byte  288, 0
    .float  0.085, 0.0, 0.0, 0.105; .2byte  336, 0
    .float  -0.04, 0.0, 0.0, 0.16; .2byte  432, 0
    .float  0.17, 0.0, 0.0, 0.125; .2byte  432, 0
    .float  0.0, 0.0, 0.0, 0.11; .2byte  480, 0
    .float  0.16, 0.0, 0.0, 0.1; .2byte  480, 0
    .float  0.085, 0.0, 0.0, 0.105; .2byte  528, 0
    .float  0.0, -0.05, 0.0, 0.175; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.175; .2byte  672, 0
    .float  0.215, 0.0, 0.0, 0.14; .2byte  720, 0
    .float  0.38, -0.02, 0.0, 0.12; .2byte  720, 0
    .float  0.185, 0.0, 0.0, 0.13; .2byte  768, 0
    .float  0.345, 0.025, 0.0, 0.13; .2byte  768, 0
    .float  0.0, -0.005, -0.04, 0.13; .2byte  816, 0
    .float  0.0, 0.01, -0.06, 0.09; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.175; .2byte  912, 0
    .float  0.215, 0.0, 0.0, 0.14; .2byte  960, 0
    .float  0.38, -0.02, 0.0, 0.12; .2byte  960, 0
    .float  0.185, 0.0, 0.0, 0.13; .2byte  1008, 0
    .float  0.345, 0.025, 0.0, 0.13; .2byte  1008, 0
    .float  0.0, -0.005, -0.04, 0.13; .2byte  1056, 0
    .float  0.0, 0.01, -0.06, 0.09; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# RAXEL: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   raxel_places
    .float  0.15, 0.015, 0.095, 0.14; .2byte  48, 0
    .float  0.15, 0.015, -0.095, 0.14; .2byte  48, 0
    .float  0.0, 0.0, 0.035, 0.11; .2byte  144, 0
    .float  0.045, 0.0, 0.0, 0.1; .2byte  240, 0
    .float  0.175, 0.0, 0.0, 0.07; .2byte  240, 0
    .float  0.02, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.165, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.05, 0.0, -0.04, 0.09; .2byte  336, 0
    .float  0.045, 0.0, 0.0, 0.1; .2byte  432, 0
    .float  0.175, 0.0, 0.0, 0.07; .2byte  432, 0
    .float  0.02, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.165, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.05, 0.0, -0.04, 0.09; .2byte  528, 0
    .float  0.055, -0.045, 0.0, 0.145; .2byte  576, 0
    .float  0.025, 0.0, 0.0, 0.13; .2byte  672, 0
    .float  0.185, -0.035, 0.0, 0.105; .2byte  720, 0
    .float  0.375, -0.055, 0.0, 0.11; .2byte  720, 0
    .float  0.235, -0.055, 0.0, 0.115; .2byte  768, 0
    .float  0.41, -0.025, 0.0, 0.105; .2byte  768, 0
    .float  0.0, -0.07, 0.04, 0.105; .2byte  816, 0
    .float  0.0, 0.05, -0.025, 0.1; .2byte  864, 0
    .float  0.025, 0.0, 0.0, 0.13; .2byte  912, 0
    .float  0.185, -0.035, 0.0, 0.105; .2byte  960, 0
    .float  0.375, -0.055, 0.0, 0.11; .2byte  960, 0
    .float  0.235, -0.055, 0.0, 0.115; .2byte  1008, 0
    .float  0.41, -0.025, 0.0, 0.105; .2byte  1008, 0
    .float  0.0, -0.07, 0.04, 0.105; .2byte  1056, 0
    .float  0.0, 0.05, -0.025, 0.1; .2byte  1104, 0
    .float  0.0, 0.25, 0.0, 0.16; .2byte  1152, 0
    .float  -0.08, 0.64, 0.0, 0.19; .2byte  1152, 0
    .float  0.0, 0.25, 0.0, 0.16; .2byte  1248, 0
    .float  -0.08, 0.64, 0.0, 0.19; .2byte  1248, 0

# TOKIO: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   tokio_places
    .float  0.125, 0.0, 0.085, 0.155; .2byte  48, 0
    .float  0.125, 0.0, -0.085, 0.155; .2byte  48, 0
    .float  0.0, 0.0, 0.07, 0.135; .2byte  144, 0
    .float  0.05, 0.0, 0.0, 0.125; .2byte  240, 0
    .float  0.19, 0.0, 0.0, 0.095; .2byte  240, 0
    .float  0.01, 0.0, 0.0, 0.09; .2byte  288, 0
    .float  0.18, 0.0, 0.0, 0.085; .2byte  288, 0
    .float  0.085, 0.0, 0.0, 0.085; .2byte  336, 0
    .float  0.05, 0.0, 0.0, 0.125; .2byte  432, 0
    .float  0.19, 0.0, 0.0, 0.095; .2byte  432, 0
    .float  0.01, 0.0, 0.0, 0.09; .2byte  480, 0
    .float  0.18, 0.0, 0.0, 0.085; .2byte  480, 0
    .float  0.085, 0.0, 0.0, 0.085; .2byte  528, 0
    .float  0.0, 0.0, 0.0, 0.165; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.125; .2byte  672, 0
    .float  0.19, 0.015, 0.0, 0.125; .2byte  720, 0
    .float  0.37, 0.04, 0.0, 0.09; .2byte  720, 0
    .float  0.12, 0.0, 0.0, 0.11; .2byte  768, 0
    .float  0.32, 0.0, 0.0, 0.11; .2byte  768, 0
    .float  0.0, -0.05, 0.0, 0.12; .2byte  816, 0
    .float  0.0, 0.01, -0.015, 0.08; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.125; .2byte  912, 0
    .float  0.19, 0.015, 0.0, 0.125; .2byte  960, 0
    .float  0.37, 0.04, 0.0, 0.09; .2byte  960, 0
    .float  0.12, 0.0, 0.0, 0.11; .2byte  1008, 0
    .float  0.32, 0.0, 0.0, 0.11; .2byte  1008, 0
    .float  0.0, -0.05, 0.0, 0.12; .2byte  1056, 0
    .float  0.0, 0.01, -0.015, 0.08; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# SANMAN: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   sanman_places
    .float  0.15, 0.0, 0.1, 0.22; .2byte  48, 0
    .float  0.15, 0.0, -0.1, 0.22; .2byte  48, 0
    .float  0.045, 0.0, 0.06, 0.155; .2byte  144, 0
    .float  0.05, 0.0, 0.0, 0.16; .2byte  240, 0
    .float  0.195, 0.0, 0.0, 0.13; .2byte  240, 0
    .float  0.005, 0.0, 0.0, 0.115; .2byte  288, 0
    .float  0.2, 0.0, 0.0, 0.105; .2byte  288, 0
    .float  0.17, 0.0, 0.0, 0.105; .2byte  336, 0
    .float  0.05, 0.0, 0.0, 0.16; .2byte  432, 0
    .float  0.195, 0.0, 0.0, 0.13; .2byte  432, 0
    .float  0.005, 0.0, 0.0, 0.115; .2byte  480, 0
    .float  0.2, 0.0, 0.0, 0.105; .2byte  480, 0
    .float  0.17, 0.0, 0.0, 0.105; .2byte  528, 0
    .float  0.07, -0.05, 0.0, 0.22; .2byte  576, 0
    .float  0.0, 0.0, 0.045, 0.195; .2byte  672, 0
    .float  0.26, 0.0, 0.0, 0.155; .2byte  720, 0
    .float  0.45, 0.0, 0.0, 0.155; .2byte  720, 0
    .float  0.2, 0.0, 0.0, 0.16; .2byte  768, 0
    .float  0.35, 0.0, 0.0, 0.165; .2byte  768, 0
    .float  0.0, -0.04, 0.02, 0.15; .2byte  816, 0
    .float  0.0, 0.06, -0.07, 0.11; .2byte  864, 0
    .float  0.0, 0.0, 0.045, 0.195; .2byte  912, 0
    .float  0.26, 0.0, 0.0, 0.155; .2byte  960, 0
    .float  0.45, 0.0, 0.0, 0.155; .2byte  960, 0
    .float  0.2, 0.0, 0.0, 0.16; .2byte  1008, 0
    .float  0.35, 0.0, 0.0, 0.165; .2byte  1008, 0
    .float  0.0, -0.04, 0.02, 0.15; .2byte  1056, 0
    .float  0.0, 0.06, -0.07, 0.11; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# JANE: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   jane_places
    .float  0.1, -0.045, 0.065, 0.2; .2byte  48, 0
    .float  0.1, -0.045, -0.065, 0.2; .2byte  48, 0
    .float  0.0, 0.0, 0.09, 0.14; .2byte  144, 0
    .float  0.065, 0.0, 0.0, 0.12; .2byte  240, 0
    .float  0.21, 0.0, 0.0, 0.11; .2byte  240, 0
    .float  -0.015, 0.0, 0.0, 0.115; .2byte  288, 0
    .float  0.15, 0.0, 0.0, 0.135; .2byte  288, 0
    .float  0.045, 0.0, 0.0, 0.135; .2byte  336, 0
    .float  0.065, 0.0, 0.0, 0.12; .2byte  432, 0
    .float  0.21, 0.0, 0.0, 0.11; .2byte  432, 0
    .float  0.01, 0.0, 0.0, 0.105; .2byte  480, 0
    .float  0.16, 0.0, 0.0, 0.085; .2byte  480, 0
    .float  0.08, 0.0, 0.0, 0.09; .2byte  528, 0
    .float  0.03, 0.0, 0.0, 0.145; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.17; .2byte  672, 0
    .float  0.21, 0.0, -0.045, 0.14; .2byte  720, 0
    .float  0.425, 0.0, -0.045, 0.14; .2byte  720, 0
    .float  0.205, 0.0, -0.035, 0.13; .2byte  768, 0
    .float  0.36, 0.0, -0.04, 0.12; .2byte  768, 0
    .float  0.0, -0.04, 0.0, 0.135; .2byte  816, 0
    .float  0.0, 0.05, -0.07, 0.105; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.17; .2byte  912, 0
    .float  0.21, 0.0, 0.045, 0.14; .2byte  960, 0
    .float  0.425, 0.0, 0.045, 0.14; .2byte  960, 0
    .float  0.205, 0.0, 0.035, 0.13; .2byte  1008, 0
    .float  0.36, 0.0, 0.04, 0.12; .2byte  1008, 0
    .float  0.0, -0.04, 0.0, 0.135; .2byte  1056, 0
    .float  0.0, 0.05, -0.07, 0.105; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# HONEY: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   honey_places
    .float  0.1, 0.0, 0.075, 0.12; .2byte  48, 0
    .float  0.1, 0.0, -0.075, 0.12; .2byte  48, 0
    .float  0.0, 0.0, 0.075, 0.135; .2byte  144, 0
    .float  0.0, 0.0, 0.0, 0.125; .2byte  240, 0
    .float  0.14, 0.0, 0.0, 0.08; .2byte  240, 0
    .float  0.01, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.135, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.07, 0.0, 0.0, 0.085; .2byte  336, 0
    .float  0.0, 0.0, 0.0, 0.125; .2byte  432, 0
    .float  0.14, 0.0, 0.0, 0.08; .2byte  432, 0
    .float  0.01, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.135, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.07, 0.0, 0.0, 0.085; .2byte  528, 0
    .float  0.02, -0.015, 0.0, 0.12; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.135; .2byte  672, 0
    .float  0.19, 0.0, 0.0, 0.12; .2byte  720, 0
    .float  0.35, 0.0, 0.0, 0.105; .2byte  720, 0
    .float  0.185, -0.015, 0.0, 0.105; .2byte  768, 0
    .float  0.36, -0.02, 0.0, 0.1; .2byte  768, 0
    .float  0.0, -0.12, 0.0, 0.1; .2byte  816, 0
    .float  0.0, -0.015, -0.06, 0.075; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.135; .2byte  912, 0
    .float  0.19, 0.0, 0.0, 0.12; .2byte  960, 0
    .float  0.35, 0.0, 0.0, 0.105; .2byte  960, 0
    .float  0.185, -0.015, 0.0, 0.105; .2byte  1008, 0
    .float  0.36, -0.02, 0.0, 0.1; .2byte  1008, 0
    .float  0.0, -0.12, 0.0, 0.1; .2byte  1056, 0
    .float  0.0, -0.015, -0.06, 0.075; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# PICKY: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   picky_places
    .float  0.125, 0.0, 0.075, 0.15; .2byte  48, 0
    .float  0.125, 0.0, -0.075, 0.15; .2byte  48, 0
    .float  0.0, 0.0, 0.11, 0.14; .2byte  144, 0
    .float  0.02, 0.0, 0.0, 0.13; .2byte  240, 0
    .float  0.17, 0.0, 0.0, 0.08; .2byte  240, 0
    .float  0.0, 0.0, 0.0, 0.085; .2byte  288, 0
    .float  0.15, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.075, 0.0, 0.0, 0.1; .2byte  336, 0
    .float  0.02, 0.0, 0.0, 0.13; .2byte  432, 0
    .float  0.17, 0.0, 0.0, 0.08; .2byte  432, 0
    .float  0.0, 0.0, 0.0, 0.085; .2byte  480, 0
    .float  0.15, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.075, 0.0, 0.0, 0.1; .2byte  528, 0
    .float  0.0, 0.0, 0.0, 0.12; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.13; .2byte  672, 0
    .float  0.2, -0.02, -0.025, 0.115; .2byte  720, 0
    .float  0.395, -0.02, -0.01, 0.115; .2byte  720, 0
    .float  0.155, 0.0, 0.0, 0.1; .2byte  768, 0
    .float  0.3, 0.0, 0.0, 0.1; .2byte  768, 0
    .float  0.0, -0.025, 0.0, 0.12; .2byte  816, 0
    .float  0.0, 0.045, -0.045, 0.085; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.13; .2byte  912, 0
    .float  0.2, -0.02, 0.025, 0.115; .2byte  960, 0
    .float  0.395, -0.02, 0.01, 0.115; .2byte  960, 0
    .float  0.155, 0.0, 0.0, 0.1; .2byte  1008, 0
    .float  0.3, 0.0, 0.0, 0.1; .2byte  1008, 0
    .float  0.0, -0.025, 0.0, 0.12; .2byte  1056, 0
    .float  0.0, 0.045, -0.045, 0.085; .2byte  1104, 0
    .float  0.085, 0.28, -0.11, 0.16; .2byte  1152, 0
    .float  0.085, 0.63, -0.11, 0.16; .2byte  1152, 0
    .float  0.085, 0.28, 0.11, 0.16; .2byte  1248, 0
    .float  0.085, 0.63, 0.11, 0.16; .2byte  1248, 0

# MAHLER: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   mahler_places
    .float  0.145, -0.025, 0.09, 0.185; .2byte  48, 0
    .float  0.145, -0.025, -0.09, 0.185; .2byte  48, 0
    .float  0.0, 0.0, 0.075, 0.14; .2byte  144, 0
    .float  -0.04, 0.0, 0.0, 0.155; .2byte  240, 0
    .float  0.165, 0.0, 0.0, 0.105; .2byte  240, 0
    .float  0.03, -0.055, 0.0, 0.1; .2byte  288, 0
    .float  0.175, 0.0, 0.0, 0.075; .2byte  288, 0
    .float  0.08, 0.0, 0.0, 0.09; .2byte  336, 0
    .float  -0.04, 0.0, 0.0, 0.155; .2byte  432, 0
    .float  0.165, 0.0, 0.0, 0.105; .2byte  432, 0
    .float  0.03, -0.055, 0.0, 0.1; .2byte  480, 0
    .float  0.175, 0.0, 0.0, 0.075; .2byte  480, 0
    .float  0.08, 0.0, 0.0, 0.09; .2byte  528, 0
    .float  0.0, 0.0, 0.0, 0.15; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.155; .2byte  672, 0
    .float  0.2, 0.0, 0.0, 0.125; .2byte  720, 0
    .float  0.43, 0.0, 0.0, 0.12; .2byte  720, 0
    .float  0.185, 0.0, 0.0, 0.105; .2byte  768, 0
    .float  0.32, 0.0, 0.0, 0.09; .2byte  768, 0
    .float  0.0, -0.035, -0.06, 0.09; .2byte  816, 0
    .float  0.0, 0.02, -0.06, 0.08; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.155; .2byte  912, 0
    .float  0.2, 0.0, 0.0, 0.125; .2byte  960, 0
    .float  0.43, 0.0, 0.0, 0.12; .2byte  960, 0
    .float  0.185, 0.0, 0.0, 0.105; .2byte  1008, 0
    .float  0.32, 0.0, 0.0, 0.09; .2byte  1008, 0
    .float  0.0, -0.035, -0.06, 0.09; .2byte  1056, 0
    .float  0.0, 0.02, -0.06, 0.08; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# BM: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   bm_places
    .float  0.175, 0.0, 0.12, 0.22; .2byte  48, 0
    .float  0.175, 0.0, -0.12, 0.22; .2byte  48, 0
    .float  0.0, 0.0, 0.075, 0.165; .2byte  144, 0
    .float  -0.04, 0.0, 0.0, 0.17; .2byte  240, 0
    .float  0.15, 0.035, 0.02, 0.12; .2byte  240, 0
    .float  0.0, 0.0, 0.085, 0.17; .2byte  288, 0
    .float  0.23, 0.0, 0.035, 0.16; .2byte  288, 0
    .float  0.095, 0.0, 0.0, 0.135; .2byte  336, 0
    .float  -0.04, 0.0, 0.0, 0.17; .2byte  432, 0
    .float  0.15, 0.035, 0.02, 0.12; .2byte  432, 0
    .float  0.0, 0.0, 0.085, 0.17; .2byte  480, 0
    .float  0.23, 0.0, 0.035, 0.16; .2byte  480, 0
    .float  0.095, 0.0, 0.0, 0.135; .2byte  528, 0
    .float  0.0, -0.03, 0.0, 0.21; .2byte  576, 0
    .float  0.0, 0.0, 0.03, 0.185; .2byte  672, 0
    .float  0.22, 0.0, 0.0, 0.155; .2byte  720, 0
    .float  0.455, 0.0, 0.0, 0.15; .2byte  720, 0
    .float  0.285, 0.0, 0.0, 0.145; .2byte  768, 0
    .float  0.495, 0.0, 0.0, 0.135; .2byte  768, 0
    .float  0.0, -0.1, 0.0, 0.135; .2byte  816, 0
    .float  0.0, -0.055, -0.085, 0.125; .2byte  864, 0
    .float  0.0, 0.0, 0.03, 0.185; .2byte  912, 0
    .float  0.22, 0.0, 0.0, 0.155; .2byte  960, 0
    .float  0.455, 0.0, 0.0, 0.15; .2byte  960, 0
    .float  0.285, 0.0, 0.0, 0.145; .2byte  1008, 0
    .float  0.495, 0.0, 0.0, 0.135; .2byte  1008, 0
    .float  0.0, -0.1, 0.0, 0.135; .2byte  1056, 0
    .float  0.0, -0.055, -0.085, 0.125; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.15; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.15; .2byte  1248, 0

# CHARLIE: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   charlie_places
    .float  0.15, 0.0, 0.095, 0.17; .2byte  48, 0
    .float  0.15, 0.0, -0.095, 0.17; .2byte  48, 0
    .float  0.0, 0.0, 0.07, 0.135; .2byte  144, 0
    .float  0.035, 0.0, 0.0, 0.11; .2byte  240, 0
    .float  0.195, 0.0, 0.0, 0.1; .2byte  240, 0
    .float  -0.015, 0.0, 0.0, 0.1; .2byte  288, 0
    .float  0.16, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.05, 0.0, 0.0, 0.11; .2byte  336, 0
    .float  0.035, 0.0, 0.0, 0.11; .2byte  432, 0
    .float  0.195, 0.0, 0.0, 0.1; .2byte  432, 0
    .float  -0.015, 0.0, 0.0, 0.1; .2byte  480, 0
    .float  0.16, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.05, 0.0, 0.0, 0.11; .2byte  528, 0
    .float  -0.04, -0.06, 0.0, 0.15; .2byte  576, 0
    .float  0.0, 0.075, 0.0, 0.125; .2byte  672, 0
    .float  0.245, 0.025, -0.03, 0.12; .2byte  720, 0
    .float  0.42, 0.0, 0.0, 0.11; .2byte  720, 0
    .float  0.18, 0.0, 0.0, 0.11; .2byte  768, 0
    .float  0.35, 0.0, 0.0, 0.095; .2byte  768, 0
    .float  0.0, -0.075, -0.005, 0.1; .2byte  816, 0
    .float  0.0, 0.025, -0.025, 0.08; .2byte  864, 0
    .float  0.0, 0.075, 0.0, 0.125; .2byte  912, 0
    .float  0.245, 0.025, -0.03, 0.12; .2byte  960, 0
    .float  0.42, 0.0, 0.0, 0.11; .2byte  960, 0
    .float  0.18, 0.0, 0.0, 0.11; .2byte  1008, 0
    .float  0.35, 0.0, 0.0, 0.095; .2byte  1008, 0
    .float  0.0, -0.075, -0.005, 0.1; .2byte  1056, 0
    .float  0.0, 0.025, -0.025, 0.08; .2byte  1104, 0
    .float  0.395, 0.0, 0.0, 0.22; .2byte  1152, 0
    .float  0.245, 0.0, -0.745, 0.22; .2byte  1200, 0
    .float  -0.395, 0.0, 0.0, 0.22; .2byte  1248, 0
    .float  -0.245, 0.0, -0.745, 0.22; .2byte  1296, 0

# EMI: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   emi_places
    .float  0.11, 0.0, 0.065, 0.13; .2byte  48, 0
    .float  0.11, 0.0, -0.065, 0.13; .2byte  48, 0
    .float  0.0, 0.0, 0.085, 0.135; .2byte  144, 0
    .float  0.025, 0.0, 0.0, 0.1; .2byte  240, 0
    .float  0.155, 0.0, 0.0, 0.075; .2byte  240, 0
    .float  0.0, 0.0, 0.0, 0.085; .2byte  288, 0
    .float  0.13, 0.0, 0.0, 0.09; .2byte  288, 0
    .float  0.025, 0.0, 0.0, 0.12; .2byte  336, 0
    .float  0.025, 0.0, 0.0, 0.1; .2byte  432, 0
    .float  0.155, 0.0, 0.0, 0.075; .2byte  432, 0
    .float  0.0, 0.0, 0.0, 0.085; .2byte  480, 0
    .float  0.13, 0.0, 0.0, 0.09; .2byte  480, 0
    .float  0.025, 0.0, 0.0, 0.12; .2byte  528, 0
    .float  0.02, -0.02, 0.0, 0.11; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.135; .2byte  672, 0
    .float  0.205, 0.0, 0.0, 0.115; .2byte  720, 0
    .float  0.335, 0.0, 0.0, 0.11; .2byte  720, 0
    .float  0.19, 0.0, 0.0, 0.1; .2byte  768, 0
    .float  0.345, 0.0, 0.0, 0.09; .2byte  768, 0
    .float  0.0, -0.115, 0.0, 0.13; .2byte  816, 0
    .float  0.0, 0.045, -0.09, 0.1; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.135; .2byte  912, 0
    .float  0.205, 0.0, 0.0, 0.115; .2byte  960, 0
    .float  0.335, 0.0, 0.0, 0.11; .2byte  960, 0
    .float  0.19, 0.0, 0.0, 0.1; .2byte  1008, 0
    .float  0.345, 0.0, 0.0, 0.09; .2byte  1008, 0
    .float  0.0, -0.115, 0.0, 0.13; .2byte  1056, 0
    .float  0.0, 0.045, -0.09, 0.1; .2byte  1104, 0
    .float  -0.22, 0.3, -0.12, 0.15; .2byte  1152, 0
    .float  -0.26, 0.65, -0.14, 0.15; .2byte  1200, 0
    .float  -0.22, 0.3, 0.12, 0.15; .2byte  1248, 0
    .float  -0.26, 0.65, 0.14, 0.15; .2byte  1296, 0

# KUHN: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   kuhn_places
    .float  0.165, 0.0, 0.085, 0.15; .2byte  48, 0
    .float  0.165, 0.0, -0.085, 0.15; .2byte  48, 0
    .float  0.0, 0.0, 0.065, 0.125; .2byte  144, 0
    .float  0.085, 0.0, 0.0, 0.1; .2byte  240, 0
    .float  0.2, 0.0, 0.0, 0.085; .2byte  240, 0
    .float  0.025, 0.0, 0.0, 0.08; .2byte  288, 0
    .float  0.175, 0.0, 0.0, 0.075; .2byte  288, 0
    .float  0.06, 0.0, 0.0, 0.085; .2byte  336, 0
    .float  0.085, 0.0, 0.0, 0.1; .2byte  432, 0
    .float  0.2, 0.0, 0.0, 0.085; .2byte  432, 0
    .float  0.025, 0.0, 0.0, 0.08; .2byte  480, 0
    .float  0.175, 0.0, 0.0, 0.075; .2byte  480, 0
    .float  0.06, 0.0, 0.0, 0.085; .2byte  528, 0
    .float  0.055, -0.02, 0.0, 0.14; .2byte  576, 0
    .float  0.0, 0.0, 0.0, 0.135; .2byte  672, 0
    .float  0.17, -0.02, 0.0, 0.12; .2byte  720, 0
    .float  0.395, -0.035, 0.0, 0.115; .2byte  720, 0
    .float  0.185, -0.07, 0.0, 0.105; .2byte  768, 0
    .float  0.365, -0.055, 0.0, 0.1; .2byte  768, 0
    .float  0.0, -0.11, 0.0, 0.115; .2byte  816, 0
    .float  0.0, 0.03, -0.005, 0.08; .2byte  864, 0
    .float  0.0, 0.0, 0.0, 0.135; .2byte  912, 0
    .float  0.17, -0.02, 0.0, 0.12; .2byte  960, 0
    .float  0.395, -0.035, 0.0, 0.115; .2byte  960, 0
    .float  0.185, -0.07, 0.0, 0.105; .2byte  1008, 0
    .float  0.365, -0.055, 0.0, 0.1; .2byte  1008, 0
    .float  0.0, -0.11, 0.0, 0.115; .2byte  1056, 0
    .float  0.0, 0.03, -0.005, 0.08; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.001; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.001; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.001; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.001; .2byte  1248, 0

# DELSOL: 32 places of the body: x, y, z, radius and the part (48 for each).
entry   delsol_places
    .float  0.13, 0.0, 0.1, 0.165; .2byte  48, 0
    .float  0.13, 0.0, -0.1, 0.165; .2byte  48, 0
    .float  0.035, 0.0, 0.09, 0.145; .2byte  144, 0
    .float  0.07, 0.0, 0.0, 0.125; .2byte  240, 0
    .float  0.2, 0.0, 0.0, 0.11; .2byte  240, 0
    .float  0.005, 0.0, 0.0, 0.1; .2byte  288, 0
    .float  0.175, 0.0, 0.0, 0.105; .2byte  288, 0
    .float  0.075, 0.0, 0.0, 0.1; .2byte  336, 0
    .float  0.07, 0.0, 0.0, 0.125; .2byte  432, 0
    .float  0.2, 0.0, 0.0, 0.11; .2byte  432, 0
    .float  0.005, 0.0, 0.0, 0.1; .2byte  480, 0
    .float  0.175, 0.0, 0.0, 0.105; .2byte  480, 0
    .float  0.075, 0.0, 0.0, 0.1; .2byte  528, 0
    .float  0.0, -0.025, 0.0, 0.16; .2byte  576, 0
    .float  0.03, -0.03, 0.0, 0.15; .2byte  672, 0
    .float  0.195, 0.0, 0.0, 0.135; .2byte  720, 0
    .float  0.4, 0.0, 0.0, 0.125; .2byte  720, 0
    .float  0.185, 0.0, 0.0, 0.125; .2byte  768, 0
    .float  0.355, 0.0, 0.0, 0.125; .2byte  768, 0
    .float  0.0, -0.085, 0.02, 0.105; .2byte  816, 0
    .float  0.0, 0.025, -0.045, 0.1; .2byte  864, 0
    .float  0.03, -0.03, 0.0, 0.15; .2byte  912, 0
    .float  0.195, 0.0, 0.0, 0.135; .2byte  960, 0
    .float  0.4, 0.0, 0.0, 0.125; .2byte  960, 0
    .float  0.185, 0.0, 0.0, 0.125; .2byte  1008, 0
    .float  0.355, 0.0, 0.0, 0.125; .2byte  1008, 0
    .float  0.0, -0.085, 0.02, 0.105; .2byte  1056, 0
    .float  0.0, 0.025, -0.045, 0.1; .2byte  1104, 0
    .float  0.04, 0.32, 0.0, 0.001; .2byte  1152, 0
    .float  0.08, 0.65, 0.0, 0.001; .2byte  1152, 0
    .float  0.04, 0.32, 0.0, 0.001; .2byte  1248, 0
    .float  0.08, 0.65, 0.0, 0.001; .2byte  1248, 0

# GRACE: models of the hands: with and without the upper armour.
entry   grace_hands
    .4byte  grace_hands_0, grace_hands_1

# GRACE: models of the hands with the upper armour: two lists.
entry   grace_hands_0
    .4byte  grace_hands_0_0, grace_hands_0_1

# GRACE: models of the hands without the upper armour: two lists.
entry   grace_hands_1
    .4byte  grace_hands_1_0, grace_hands_1_1

# GRACE: the 8 shapes of a hand with the upper armour.
entry   grace_hands_0_0
    .2byte  1142, 1141, 1143, 1144, 1141, 1141, 1141, 1141

# GRACE: the 8 shapes of a hand with the upper armour.
entry   grace_hands_0_1
    .2byte  1146, 1145, 1147, 1148, 5093, 1145, 1145, 1145

# GRACE: the 8 shapes of a hand without the upper armour.
entry   grace_hands_1_0
    .2byte  1142, 1141, 1143, 1144, 1141, 1141, 1141, 1141

# GRACE: the 8 shapes of a hand without the upper armour.
entry   grace_hands_1_1
    .2byte  1146, 1145, 1147, 1148, 5093, 1145, 1145, 1145

# BAHN: models of the hands: with and without the upper armour.
entry   bahn_hands
    .4byte  bahn_hands_0, bahn_hands_1

# BAHN: models of the hands with the upper armour: two lists.
entry   bahn_hands_0
    .4byte  bahn_hands_0_0, bahn_hands_0_1

# BAHN: models of the hands without the upper armour: two lists.
entry   bahn_hands_1
    .4byte  bahn_hands_1_0, bahn_hands_1_1

# BAHN: the 8 shapes of a hand with the upper armour.
entry   bahn_hands_0_0
    .2byte  637, 636, 634, 635, 636, 636, 636, 636

# BAHN: the 8 shapes of a hand with the upper armour.
entry   bahn_hands_0_1
    .2byte  748, 747, 745, 746, 747, 747, 747, 747

# BAHN: the 8 shapes of a hand without the upper armour.
entry   bahn_hands_1_0
    .2byte  629, 628, 626, 627, 628, 628, 628, 628

# BAHN: the 8 shapes of a hand without the upper armour.
entry   bahn_hands_1_1
    .2byte  740, 739, 737, 738, 739, 739, 739, 739

# RAXEL: models of the hands: with and without the upper armour.
entry   raxel_hands
    .4byte  raxel_hands_0, raxel_hands_1

# RAXEL: models of the hands with the upper armour: two lists.
entry   raxel_hands_0
    .4byte  raxel_hands_0_0, raxel_hands_0_1

# RAXEL: models of the hands without the upper armour: two lists.
entry   raxel_hands_1
    .4byte  raxel_hands_1_0, raxel_hands_1_1

# RAXEL: the 8 shapes of a hand with the upper armour.
entry   raxel_hands_0_0
    .2byte  1065, 1064, 1066, 1067, 1260, 1064, 1064, 1064

# RAXEL: the 8 shapes of a hand with the upper armour.
entry   raxel_hands_0_1
    .2byte  1061, 1060, 1062, 1063, 1257, 1258, 1259, 1060

# RAXEL: the 8 shapes of a hand without the upper armour.
entry   raxel_hands_1_0
    .2byte  1065, 1064, 1066, 1067, 1260, 1064, 1064, 1064

# RAXEL: the 8 shapes of a hand without the upper armour.
entry   raxel_hands_1_1
    .2byte  1061, 1060, 1062, 1063, 1257, 1258, 1259, 1060

# TOKIO: models of the hands: with and without the upper armour.
entry   tokio_hands
    .4byte  tokio_hands_0, tokio_hands_1

# TOKIO: models of the hands with the upper armour: two lists.
entry   tokio_hands_0
    .4byte  tokio_hands_0_0, tokio_hands_0_1

# TOKIO: models of the hands without the upper armour: two lists.
entry   tokio_hands_1
    .4byte  tokio_hands_1_0, tokio_hands_1_1

# TOKIO: the 8 shapes of a hand with the upper armour.
entry   tokio_hands_0_0
    .2byte  1372, 1373, 1375, 1374, 1377, 1373, 1373, 1373

# TOKIO: the 8 shapes of a hand with the upper armour.
entry   tokio_hands_0_1
    .2byte  1382, 1383, 1385, 1384, 1387, 1383, 1383, 1383

# TOKIO: the 8 shapes of a hand without the upper armour.
entry   tokio_hands_1_0
    .2byte  1368, 1369, 1371, 1370, 1376, 1369, 1369, 1369

# TOKIO: the 8 shapes of a hand without the upper armour.
entry   tokio_hands_1_1
    .2byte  1378, 1379, 1381, 1380, 1386, 1379, 1379, 1379

# SANMAN: models of the hands: with and without the upper armour.
entry   sanman_hands
    .4byte  sanman_hands_0, sanman_hands_1

# SANMAN: models of the hands with the upper armour: two lists.
entry   sanman_hands_0
    .4byte  sanman_hands_0_0, sanman_hands_0_1

# SANMAN: models of the hands without the upper armour: two lists.
entry   sanman_hands_1
    .4byte  sanman_hands_1_0, sanman_hands_1_1

# SANMAN: the 8 shapes of a hand with the upper armour.
entry   sanman_hands_0_0
    .2byte  1057, 1056, 1058, 1059, 1274, 1056, 1056, 1056

# SANMAN: the 8 shapes of a hand with the upper armour.
entry   sanman_hands_0_1
    .2byte  1053, 1052, 1054, 1055, 1273, 1052, 1052, 1052

# SANMAN: the 8 shapes of a hand without the upper armour.
entry   sanman_hands_1_0
    .2byte  1057, 1056, 1058, 1059, 1274, 1056, 1056, 1056

# SANMAN: the 8 shapes of a hand without the upper armour.
entry   sanman_hands_1_1
    .2byte  1053, 1052, 1054, 1055, 1273, 1052, 1052, 1052

# JANE: models of the hands: with and without the upper armour.
entry   jane_hands
    .4byte  jane_hands_0, jane_hands_1

# JANE: models of the hands with the upper armour: two lists.
entry   jane_hands_0
    .4byte  jane_hands_0_0, jane_hands_0_1

# JANE: models of the hands without the upper armour: two lists.
entry   jane_hands_1
    .4byte  jane_hands_1_0, jane_hands_1_1

# JANE: the 8 shapes of a hand with the upper armour.
entry   jane_hands_0_0
    .2byte  -1, -1, -1, -1, -1, -1, -1, -1

# JANE: the 8 shapes of a hand with the upper armour.
entry   jane_hands_0_1
    .2byte  752, 751, 749, 750, 751, 751, 751, 751

# JANE: the 8 shapes of a hand without the upper armour.
entry   jane_hands_1_0
    .2byte  633, 632, 630, 631, 632, 632, 632, 632

# JANE: the 8 shapes of a hand without the upper armour.
entry   jane_hands_1_1
    .2byte  744, 743, 741, 742, 743, 743, 743, 743

# HONEY: models of the hands: with and without the upper armour.
entry   honey_hands
    .4byte  honey_hands_0, honey_hands_1

# HONEY: models of the hands with the upper armour: two lists.
entry   honey_hands_0
    .4byte  honey_hands_0_0, honey_hands_0_1

# HONEY: models of the hands without the upper armour: two lists.
entry   honey_hands_1
    .4byte  honey_hands_1_0, honey_hands_1_1

# HONEY: the 8 shapes of a hand with the upper armour.
entry   honey_hands_0_0
    .2byte  639, 638, 640, 641, 5292, 638, 638, 638

# HONEY: the 8 shapes of a hand with the upper armour.
entry   honey_hands_0_1
    .2byte  754, 753, 755, 756, 5100, 753, 753, 753

# HONEY: the 8 shapes of a hand without the upper armour.
entry   honey_hands_1_0
    .2byte  639, 638, 640, 641, 5292, 638, 638, 638

# HONEY: the 8 shapes of a hand without the upper armour.
entry   honey_hands_1_1
    .2byte  754, 753, 755, 756, 5100, 753, 753, 753

# PICKY: models of the hands: with and without the upper armour.
entry   picky_hands
    .4byte  picky_hands_0, picky_hands_1

# PICKY: models of the hands with the upper armour: two lists.
entry   picky_hands_0
    .4byte  picky_hands_0_0, picky_hands_0_1

# PICKY: models of the hands without the upper armour: two lists.
entry   picky_hands_1
    .4byte  picky_hands_1_0, picky_hands_1_1

# PICKY: the 8 shapes of a hand with the upper armour.
entry   picky_hands_0_0
    .2byte  711, 712, 710, 709, 5099, 712, 712, 712

# PICKY: the 8 shapes of a hand with the upper armour.
entry   picky_hands_0_1
    .2byte  679, 680, 678, 677, 680, 680, 680, 680

# PICKY: the 8 shapes of a hand without the upper armour.
entry   picky_hands_1_0
    .2byte  707, 708, 706, 705, 5098, 708, 708, 708

# PICKY: the 8 shapes of a hand without the upper armour.
entry   picky_hands_1_1
    .2byte  675, 676, 674, 673, 676, 676, 676, 676

# MAHLER: models of the hands: with and without the upper armour.
entry   mahler_hands
    .4byte  mahler_hands_0, mahler_hands_1

# MAHLER: models of the hands with the upper armour: two lists.
entry   mahler_hands_0
    .4byte  mahler_hands_0_0, mahler_hands_0_1

# MAHLER: models of the hands without the upper armour: two lists.
entry   mahler_hands_1
    .4byte  mahler_hands_1_0, mahler_hands_1_1

# MAHLER: the 8 shapes of a hand with the upper armour.
entry   mahler_hands_0_0
    .2byte  655, 654, 656, 657, 654, 654, 654, 654

# MAHLER: the 8 shapes of a hand with the upper armour.
entry   mahler_hands_0_1
    .2byte  721, 720, 722, 723, 720, 720, 720, 720

# MAHLER: the 8 shapes of a hand without the upper armour.
entry   mahler_hands_1_0
    .2byte  655, 654, 656, 657, 654, 654, 654, 654

# MAHLER: the 8 shapes of a hand without the upper armour.
entry   mahler_hands_1_1
    .2byte  721, 720, 722, 723, 720, 720, 720, 720

# BM: models of the hands: with and without the upper armour.
entry   bm_hands
    .4byte  bm_hands_0, bm_hands_1

# BM: models of the hands with the upper armour: two lists.
entry   bm_hands_0
    .4byte  bm_hands_0_0, bm_hands_0_1

# BM: models of the hands without the upper armour: two lists.
entry   bm_hands_1
    .4byte  bm_hands_1_0, bm_hands_1_1

# BM: the 8 shapes of a hand with the upper armour.
entry   bm_hands_0_0
    .2byte  670, 669, 671, 672, 669, 669, 669, 669

# BM: the 8 shapes of a hand with the upper armour.
entry   bm_hands_0_1
    .2byte  702, 701, 703, 704, 701, 701, 701, 701

# BM: the 8 shapes of a hand without the upper armour.
entry   bm_hands_1_0
    .2byte  670, 669, 671, 672, 669, 669, 669, 669

# BM: the 8 shapes of a hand without the upper armour.
entry   bm_hands_1_1
    .2byte  702, 701, 703, 704, 701, 701, 701, 701

# CHARLIE: models of the hands: with and without the upper armour.
entry   charlie_hands
    .4byte  charlie_hands_0, charlie_hands_1

# CHARLIE: models of the hands with the upper armour: two lists.
entry   charlie_hands_0
    .4byte  charlie_hands_0_0, charlie_hands_0_1

# CHARLIE: models of the hands without the upper armour: two lists.
entry   charlie_hands_1
    .4byte  charlie_hands_1_0, charlie_hands_1_1

# CHARLIE: the 8 shapes of a hand with the upper armour.
entry   charlie_hands_0_0
    .2byte  787, 786, 788, 789, 786, 786, 786, 786

# CHARLIE: the 8 shapes of a hand with the upper armour.
entry   charlie_hands_0_1
    .2byte  791, 790, 792, 793, 790, 790, 790, 790

# CHARLIE: the 8 shapes of a hand without the upper armour.
entry   charlie_hands_1_0
    .2byte  787, 786, 788, 789, 786, 786, 786, 786

# CHARLIE: the 8 shapes of a hand without the upper armour.
entry   charlie_hands_1_1
    .2byte  791, 790, 792, 793, 790, 790, 790, 790

# EMI: models of the hands: with and without the upper armour.
entry   emi_hands
    .4byte  emi_hands_0, emi_hands_1

# EMI: models of the hands with the upper armour: two lists.
entry   emi_hands_0
    .4byte  emi_hands_0_0, emi_hands_0_1

# EMI: models of the hands without the upper armour: two lists.
entry   emi_hands_1
    .4byte  emi_hands_1_0, emi_hands_1_1

# EMI: the 8 shapes of a hand with the upper armour.
entry   emi_hands_0_0
    .2byte  873, 685, 875, 874, 685, 685, 685, 685

# EMI: the 8 shapes of a hand with the upper armour.
entry   emi_hands_0_1
    .2byte  879, 692, 881, 880, 692, 692, 692, 692

# EMI: the 8 shapes of a hand without the upper armour.
entry   emi_hands_1_0
    .2byte  870, 684, 872, 871, 684, 684, 684, 684

# EMI: the 8 shapes of a hand without the upper armour.
entry   emi_hands_1_1
    .2byte  876, 691, 878, 877, 691, 691, 691, 691

# KUHN: models of the hands: with and without the upper armour.
entry   kuhn12_hands
    .4byte  kuhn12_hands_0, kuhn12_hands_1

# KUHN: models of the hands with the upper armour: two lists.
entry   kuhn12_hands_0
    .4byte  kuhn12_hands_0_0, kuhn12_hands_0_1

# KUHN: models of the hands without the upper armour: two lists.
entry   kuhn12_hands_1
    .4byte  kuhn12_hands_1_0, kuhn12_hands_1_1

# KUHN: the 8 shapes of a hand with the upper armour.
entry   kuhn12_hands_0_0
    .2byte  1129, 1128, 1126, 1127, 1128, 1128, 1128, 1128

# KUHN: the 8 shapes of a hand with the upper armour.
entry   kuhn12_hands_0_1
    .2byte  1137, 1136, 1134, 1135, 1136, 1136, 1136, 1136

# KUHN: the 8 shapes of a hand without the upper armour.
entry   kuhn12_hands_1_0
    .2byte  1125, 1124, 1122, 1123, 1124, 1124, 1124, 1124

# KUHN: the 8 shapes of a hand without the upper armour.
entry   kuhn12_hands_1_1
    .2byte  1133, 1132, 1130, 1131, 1132, 1132, 1132, 1132

# KUHN: models of the hands: with and without the upper armour.
entry   kuhn13_hands
    .4byte  kuhn13_hands_0, kuhn13_hands_1

# KUHN: models of the hands with the upper armour: two lists.
entry   kuhn13_hands_0
    .4byte  kuhn13_hands_0_0, kuhn13_hands_0_1

# KUHN: models of the hands without the upper armour: two lists.
entry   kuhn13_hands_1
    .4byte  kuhn13_hands_1_0, kuhn13_hands_1_1

# KUHN: the 8 shapes of a hand with the upper armour.
entry   kuhn13_hands_0_0
    .2byte  1129, 1128, 1126, 1127, 1128, 1128, 1128, 1128

# KUHN: the 8 shapes of a hand with the upper armour.
entry   kuhn13_hands_0_1
    .2byte  1137, 1136, 1134, 1135, 1136, 1136, 1136, 1136

# KUHN: the 8 shapes of a hand without the upper armour.
entry   kuhn13_hands_1_0
    .2byte  1125, 1124, 1122, 1123, 1124, 1124, 1124, 1124

# KUHN: the 8 shapes of a hand without the upper armour.
entry   kuhn13_hands_1_1
    .2byte  1133, 1132, 1130, 1131, 1132, 1132, 1132, 1132

# DELSOL: models of the hands: with and without the upper armour.
entry   delsol_hands
    .4byte  delsol_hands_0, delsol_hands_1

# DELSOL: models of the hands with the upper armour: two lists.
entry   delsol_hands_0
    .4byte  delsol_hands_0_0, delsol_hands_0_1

# DELSOL: models of the hands without the upper armour: two lists.
entry   delsol_hands_1
    .4byte  delsol_hands_1_0, delsol_hands_1_1

# DELSOL: the 8 shapes of a hand with the upper armour.
entry   delsol_hands_0_0
    .2byte  1251, 1250, 1252, 1253, 1250, 1250, 1250, 1250

# DELSOL: the 8 shapes of a hand with the upper armour.
entry   delsol_hands_0_1
    .2byte  1185, 1184, 1186, 1187, 1184, 1184, 1184, 1184

# DELSOL: the 8 shapes of a hand without the upper armour.
entry   delsol_hands_1_0
    .2byte  1251, 1250, 1252, 1253, 1250, 1250, 1250, 1250

# DELSOL: the 8 shapes of a hand without the upper armour.
entry   delsol_hands_1_1
    .2byte  1185, 1184, 1186, 1187, 1184, 1184, 1184, 1184

# KUMA: models of the hands: with and without the upper armour.
entry   kuma_hands
    .4byte  kuma_hands_0, kuma_hands_1

# KUMA: models of the hands with the upper armour: two lists.
entry   kuma_hands_0
    .4byte  kuma_hands_0_0, kuma_hands_0_1

# KUMA: models of the hands without the upper armour: two lists.
entry   kuma_hands_1
    .4byte  kuma_hands_1_0, kuma_hands_1_1

# KUMA: the 8 shapes of a hand with the upper armour.
entry   kuma_hands_0_0
    .2byte  670, 669, 671, 672, 669, 669, 669, 669

# KUMA: the 8 shapes of a hand with the upper armour.
entry   kuma_hands_0_1
    .2byte  702, 701, 703, 704, 701, 701, 701, 701

# KUMA: the 8 shapes of a hand without the upper armour.
entry   kuma_hands_1_0
    .2byte  670, 669, 671, 672, 669, 669, 669, 669

# KUMA: the 8 shapes of a hand without the upper armour.
entry   kuma_hands_1_1
    .2byte  702, 701, 703, 704, 701, 701, 701, 701

# GRACE: models of the head: two lists, of which player_set_head reads only the first.
entry   grace_heads
    .4byte  grace_heads_0, grace_heads_1

# GRACE: the head with the upper armour, then without it.
entry   grace_heads_0
    .4byte  grace_heads_0_0, grace_heads_0_1

# GRACE: the 5 faces with the upper armour.
entry   grace_heads_0_0
    .2byte  5031, 5031, 5031, 5031, 5031

# GRACE: the 5 faces without the upper armour.
entry   grace_heads_0_1
    .2byte  5031, 5031, 5031, 5031, 5031

# GRACE: the same two lists again, which nothing reads.
entry   grace_heads_1
    .4byte  grace_heads_1_0, grace_heads_1_1

# GRACE: the 5 faces with the upper armour, again.
entry   grace_heads_1_0
    .2byte  5031, 5031, 5031, 5031, 5031

# GRACE: the 5 faces without the upper armour, again.
entry   grace_heads_1_1
    .2byte  5031, 5031, 5031, 5031, 5031

# BAHN: models of the head: two lists, of which player_set_head reads only the first.
entry   bahn_heads
    .4byte  bahn_heads_0, bahn_heads_1

# BAHN: the head with the upper armour, then without it.
entry   bahn_heads_0
    .4byte  bahn_heads_0_0, bahn_heads_0_1

# BAHN: the 5 faces with the upper armour.
entry   bahn_heads_0_0
    .2byte  38, 38, 38, 38, 38

# BAHN: the 5 faces without the upper armour.
entry   bahn_heads_0_1
    .2byte  39, 39, 39, 39, 39

# BAHN: the same two lists again, which nothing reads.
entry   bahn_heads_1
    .4byte  bahn_heads_1_0, bahn_heads_1_1

# BAHN: the 5 faces with the upper armour, again.
entry   bahn_heads_1_0
    .2byte  38, 38, 38, 38, 38

# BAHN: the 5 faces without the upper armour, again.
entry   bahn_heads_1_1
    .2byte  39, 39, 39, 39, 39

# RAXEL: models of the head: two lists, of which player_set_head reads only the first.
entry   raxel_heads
    .4byte  raxel_heads_0, raxel_heads_1

# RAXEL: the head with the upper armour, then without it.
entry   raxel_heads_0
    .4byte  raxel_heads_0_0, raxel_heads_0_1

# RAXEL: the 5 faces with the upper armour.
entry   raxel_heads_0_0
    .2byte  5010, 5010, 5010, 5010, 5010

# RAXEL: the 5 faces without the upper armour.
entry   raxel_heads_0_1
    .2byte  5010, 5010, 5010, 5010, 5010

# RAXEL: the same two lists again, which nothing reads.
entry   raxel_heads_1
    .4byte  raxel_heads_1_0, raxel_heads_1_1

# RAXEL: the 5 faces with the upper armour, again.
entry   raxel_heads_1_0
    .2byte  5010, 5010, 5010, 5010, 5010

# RAXEL: the 5 faces without the upper armour, again.
entry   raxel_heads_1_1
    .2byte  5010, 5010, 5010, 5010, 5010

# TOKIO: models of the head: two lists, of which player_set_head reads only the first.
entry   tokio_heads
    .4byte  tokio_heads_0, tokio_heads_1

# TOKIO: the head with the upper armour, then without it.
entry   tokio_heads_0
    .4byte  tokio_heads_0_0, tokio_heads_0_1

# TOKIO: the 5 faces with the upper armour.
entry   tokio_heads_0_0
    .2byte  5024, 5024, 5024, 5024, 5024

# TOKIO: the 5 faces without the upper armour.
entry   tokio_heads_0_1
    .2byte  5024, 5024, 5024, 5024, 5024

# TOKIO: the same two lists again, which nothing reads.
entry   tokio_heads_1
    .4byte  tokio_heads_1_0, tokio_heads_1_1

# TOKIO: the 5 faces with the upper armour, again.
entry   tokio_heads_1_0
    .2byte  5024, 5024, 5024, 5024, 5024

# TOKIO: the 5 faces without the upper armour, again.
entry   tokio_heads_1_1
    .2byte  5024, 5024, 5024, 5024, 5024

# SANMAN: models of the head: two lists, of which player_set_head reads only the first.
entry   sanman_heads
    .4byte  sanman_heads_0, sanman_heads_1

# SANMAN: the head with the upper armour, then without it.
entry   sanman_heads_0
    .4byte  sanman_heads_0_0, sanman_heads_0_1

# SANMAN: the 5 faces with the upper armour.
entry   sanman_heads_0_0
    .2byte  5021, 5021, 5021, 5101, 5021

# SANMAN: the 5 faces without the upper armour.
entry   sanman_heads_0_1
    .2byte  5021, 5021, 5021, 5101, 5021

# SANMAN: the same two lists again, which nothing reads.
entry   sanman_heads_1
    .4byte  sanman_heads_1_0, sanman_heads_1_1

# SANMAN: the 5 faces with the upper armour, again.
entry   sanman_heads_1_0
    .2byte  5021, 5021, 5021, 5101, 5021

# SANMAN: the 5 faces without the upper armour, again.
entry   sanman_heads_1_1
    .2byte  5021, 5021, 5021, 5101, 5021

# JANE: models of the head: two lists, of which player_set_head reads only the first.
entry   jane_heads
    .4byte  jane_heads_0, jane_heads_1

# JANE: the head with the upper armour, then without it.
entry   jane_heads_0
    .4byte  jane_heads_0_0, jane_heads_0_1

# JANE: the 5 faces with the upper armour.
entry   jane_heads_0_0
    .2byte  5023, 5023, 5023, 5023, 5023

# JANE: the 5 faces without the upper armour.
entry   jane_heads_0_1
    .2byte  5023, 5023, 5023, 5023, 5023

# JANE: the same two lists again, which nothing reads.
entry   jane_heads_1
    .4byte  jane_heads_1_0, jane_heads_1_1

# JANE: the 5 faces with the upper armour, again.
entry   jane_heads_1_0
    .2byte  5023, 5023, 5023, 5023, 5023

# JANE: the 5 faces without the upper armour, again.
entry   jane_heads_1_1
    .2byte  5023, 5023, 5023, 5023, 5023

# HONEY: models of the head: two lists, of which player_set_head reads only the first.
entry   honey_heads
    .4byte  honey_heads_0, honey_heads_1

# HONEY: the head with the upper armour, then without it.
entry   honey_heads_0
    .4byte  honey_heads_0_0, honey_heads_0_1

# HONEY: the 5 faces with the upper armour.
entry   honey_heads_0_0
    .2byte  5022, 5002, 5022, 5022, 5022

# HONEY: the 5 faces without the upper armour.
entry   honey_heads_0_1
    .2byte  5022, 5002, 5022, 5022, 5022

# HONEY: the same two lists again, which nothing reads.
entry   honey_heads_1
    .4byte  honey_heads_1_0, honey_heads_1_1

# HONEY: the 5 faces with the upper armour, again.
entry   honey_heads_1_0
    .2byte  5022, 5002, 5022, 5022, 5022

# HONEY: the 5 faces without the upper armour, again.
entry   honey_heads_1_1
    .2byte  5022, 5002, 5022, 5022, 5022

# PICKY: models of the head: two lists, of which player_set_head reads only the first.
entry   picky_heads
    .4byte  picky_heads_0, picky_heads_1

# PICKY: the head with the upper armour, then without it.
entry   picky_heads_0
    .4byte  picky_heads_0_0, picky_heads_0_1

# PICKY: the 5 faces with the upper armour.
entry   picky_heads_0_0
    .2byte  5012, 5012, 5012, 4998, 4998

# PICKY: the 5 faces without the upper armour.
entry   picky_heads_0_1
    .2byte  5013, 5013, 5013, 4999, 4999

# PICKY: the same two lists again, which nothing reads.
entry   picky_heads_1
    .4byte  picky_heads_1_0, picky_heads_1_1

# PICKY: the 5 faces with the upper armour, again.
entry   picky_heads_1_0
    .2byte  5012, 5012, 5012, 4998, 4998

# PICKY: the 5 faces without the upper armour, again.
entry   picky_heads_1_1
    .2byte  5013, 5013, 5013, 4999, 4999

# MAHLER: models of the head: two lists, of which player_set_head reads only the first.
entry   mahler_heads
    .4byte  mahler_heads_0, mahler_heads_1

# MAHLER: the head with the upper armour, then without it.
entry   mahler_heads_0
    .4byte  mahler_heads_0_0, mahler_heads_0_1

# MAHLER: the 5 faces with the upper armour.
entry   mahler_heads_0_0
    .2byte  60, 60, 60, 60, 60

# MAHLER: the 5 faces without the upper armour.
entry   mahler_heads_0_1
    .2byte  58, 58, 58, 58, 58

# MAHLER: the same two lists again, which nothing reads.
entry   mahler_heads_1
    .4byte  mahler_heads_1_0, mahler_heads_1_1

# MAHLER: the 5 faces with the upper armour, again.
entry   mahler_heads_1_0
    .2byte  60, 60, 60, 60, 60

# MAHLER: the 5 faces without the upper armour, again.
entry   mahler_heads_1_1
    .2byte  58, 58, 58, 58, 58

# BM: models of the head: two lists, of which player_set_head reads only the first.
entry   bm_heads
    .4byte  bm_heads_0, bm_heads_1

# BM: the head with the upper armour, then without it.
entry   bm_heads_0
    .4byte  bm_heads_0_0, bm_heads_0_1

# BM: the 5 faces with the upper armour.
entry   bm_heads_0_0
    .2byte  53, 53, 53, 53, 53

# BM: the 5 faces without the upper armour.
entry   bm_heads_0_1
    .2byte  51, 51, 51, 51, 51

# BM: the same two lists again, which nothing reads.
entry   bm_heads_1
    .4byte  bm_heads_1_0, bm_heads_1_1

# BM: the 5 faces with the upper armour, again.
entry   bm_heads_1_0
    .2byte  53, 53, 53, 53, 53

# BM: the 5 faces without the upper armour, again.
entry   bm_heads_1_1
    .2byte  51, 51, 51, 51, 51

# CHARLIE: models of the head: two lists, of which player_set_head reads only the first.
entry   charlie_heads
    .4byte  charlie_heads_0, charlie_heads_1

# CHARLIE: the head with the upper armour, then without it.
entry   charlie_heads_0
    .4byte  charlie_heads_0_0, charlie_heads_0_1

# CHARLIE: the 5 faces with the upper armour.
entry   charlie_heads_0_0
    .2byte  5025, 5025, 5025, 5025, 5025

# CHARLIE: the 5 faces without the upper armour.
entry   charlie_heads_0_1
    .2byte  5026, 5026, 5026, 5026, 5026

# CHARLIE: the same two lists again, which nothing reads.
entry   charlie_heads_1
    .4byte  charlie_heads_1_0, charlie_heads_1_1

# CHARLIE: the 5 faces with the upper armour, again.
entry   charlie_heads_1_0
    .2byte  5025, 5025, 5025, 5025, 5025

# CHARLIE: the 5 faces without the upper armour, again.
entry   charlie_heads_1_1
    .2byte  5026, 5026, 5026, 5026, 5026

# EMI: models of the head: two lists, of which player_set_head reads only the first.
entry   emi_heads
    .4byte  emi_heads_0, emi_heads_1

# EMI: the head with the upper armour, then without it.
entry   emi_heads_0
    .4byte  emi_heads_0_0, emi_heads_0_1

# EMI: the 5 faces with the upper armour.
entry   emi_heads_0_0
    .2byte  5029, 5029, 5029, 5003, 5003

# EMI: the 5 faces without the upper armour.
entry   emi_heads_0_1
    .2byte  5209, 5209, 5209, 5004, 5004

# EMI: the same two lists again, which nothing reads.
entry   emi_heads_1
    .4byte  emi_heads_1_0, emi_heads_1_1

# EMI: the 5 faces with the upper armour, again.
entry   emi_heads_1_0
    .2byte  5029, 5029, 5029, 5003, 5003

# EMI: the 5 faces without the upper armour, again.
entry   emi_heads_1_1
    .2byte  5209, 5209, 5209, 5004, 5004

# KUHN: models of the head: two lists, of which player_set_head reads only the first.
entry   kuhn12_heads
    .4byte  kuhn12_heads_0, kuhn12_heads_1

# KUHN: the head with the upper armour, then without it.
entry   kuhn12_heads_0
    .4byte  kuhn_heads_0_0, kuhn_heads_0_1

# KUHN: the same two lists again, which nothing reads.
entry   kuhn12_heads_1
    .4byte  kuhn_heads_1_0, kuhn_heads_1_1

# KUHN: models of the head: two lists, of which player_set_head reads only the first.
entry   kuhn13_heads
    .4byte  kuhn13_heads_0, kuhn13_heads_1

# KUHN: the head with the upper armour, then without it.
entry   kuhn13_heads_0
    .4byte  kuhn_heads_0_0, kuhn_heads_0_1

# KUHN: the 5 faces with the upper armour.
entry   kuhn_heads_0_0
    .2byte  1007, 1007, 1007, 1007, 1007

# KUHN: the 5 faces without the upper armour.
entry   kuhn_heads_0_1
    .2byte  1120, 1120, 1120, 1120, 1120

# KUHN: the same two lists again, which nothing reads.
entry   kuhn13_heads_1
    .4byte  kuhn_heads_1_0, kuhn_heads_1_1

# KUHN: the 5 faces with the upper armour, again.
entry   kuhn_heads_1_0
    .2byte  1007, 1007, 1007, 1007, 1007

# KUHN: the 5 faces without the upper armour, again.
entry   kuhn_heads_1_1
    .2byte  1120, 1120, 1120, 1120, 1120

# DELSOL: models of the head: two lists, of which player_set_head reads only the first.
entry   delsol_heads
    .4byte  delsol_heads_0, delsol_heads_1

# DELSOL: the head with the upper armour, then without it.
entry   delsol_heads_0
    .4byte  delsol_heads_0_0, delsol_heads_0_1

# DELSOL: the 5 faces with the upper armour.
entry   delsol_heads_0_0
    .2byte  1255, 1255, 1255, 1255, 1255

# DELSOL: the 5 faces without the upper armour.
entry   delsol_heads_0_1
    .2byte  5104, 5104, 5104, 5104, 5104

# DELSOL: the same two lists again, which nothing reads.
entry   delsol_heads_1
    .4byte  delsol_heads_1_0, delsol_heads_1_1

# DELSOL: the 5 faces with the upper armour, again.
entry   delsol_heads_1_0
    .2byte  1255, 1255, 1255, 1255, 1255

# DELSOL: the 5 faces without the upper armour, again.
entry   delsol_heads_1_1
    .2byte  5104, 5104, 5104, 5104, 5104

# KUMA: models of the head: two lists, of which player_set_head reads only the first.
entry   kuma_heads
    .4byte  kuma_heads_0, kuma_heads_1

# KUMA: the head with the upper armour, then without it.
entry   kuma_heads_0
    .4byte  kuma_heads_0_0, kuma_heads_0_1

# KUMA: the 5 faces with the upper armour.
entry   kuma_heads_0_0
    .2byte  1334, 1334, 1334, 1334, 1334

# KUMA: the 5 faces without the upper armour.
entry   kuma_heads_0_1
    .2byte  5104, 5104, 5104, 5104, 5104

# KUMA: the same two lists again, which nothing reads.
entry   kuma_heads_1
    .4byte  kuma_heads_1_0, kuma_heads_1_1

# KUMA: the 5 faces with the upper armour, again.
entry   kuma_heads_1_0
    .2byte  1334, 1334, 1334, 1334, 1334

# KUMA: the 5 faces without the upper armour, again.
entry   kuma_heads_1_1
    .2byte  5104, 5104, 5104, 5104, 5104

# Textures and colours of the eight faces of each fighter, as numbers to add.
# Used by draw_fighter.
entry   face_skins
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0  # 0 GRACE
    .2byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  # 1 BAHN
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0  # 2 RAXEL
    .2byte  0, 0, 4, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0  # 3 TOKIO
    .2byte  0, 0, 4, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  # 4 SANMAN
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0  # 5 JANE
    .2byte  0, 0, 0, 0, 0, 4, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0  # 6 HONEY
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0  # 7 PICKY
    .2byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  # 8 MAHLER
    .2byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  # 9 BM
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0  # 10 CHARLIE
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0  # 11 EMI
    .2byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  # 12 KUHN
    .2byte  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  # 13 KUHN
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0  # 14 DELSOL
    .2byte  0, 0, 4, 0, 0, 4, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0  # 15 KUMA

# Heads for the models with one skin: with and without the upper armour.
# Used by draw_fighter.
entry   one_skin_heads
    .2byte  5020, 5014                                      # 0 GRACE
    .2byte  0, 0                                            # 1 BAHN
    .2byte  5009, 5009                                      # 2 RAXEL
    .2byte  5016, 5016                                      # 3 TOKIO
    .2byte  5007, 5017                                      # 4 SANMAN
    .2byte  5028, 5028                                      # 5 JANE
    .2byte  5030, 5030                                      # 6 HONEY
    .2byte  5011, 5019                                      # 7 PICKY
    .2byte  0, 0                                            # 8 MAHLER
    .2byte  0, 0                                            # 9 BM
    .2byte  5018, 5008                                      # 10 CHARLIE
    .2byte  5015, 5027                                      # 11 EMI
    .2byte  0, 0                                            # 12 KUHN
    .2byte  0, 0                                            # 13 KUHN
    .2byte  0, 5103                                         # 14 DELSOL
    .2byte  0, 5103                                         # 15 KUMA
