/* RODATA 0x862A4 */
# The armour of the fighters
#
# Each fighter has an entry for the 24 parts of the body: a piece of armour or none.
# armor_clear_pieces makes the pieces that fly off from them.

    .include "asm.inc"

    .section .rodata

# The armour by fighter.
# Used by player_reset_armor, armor_throw_pieces, armor_hide_pieces, armor_reset_pieces.
entry   armor_starts
    .4byte  D_862E4                                         # 0 GRACE
    .4byte  D_86344                                         # 1 BAHN
    .4byte  D_86524                                         # 2 RAXEL
    .4byte  D_866A4                                         # 3 TOKIO
    .4byte  D_867C4                                         # 4 SANMAN
    .4byte  D_863A4                                         # 5 JANE
    .4byte  D_86464                                         # 6 HONEY
    .4byte  D_86404                                         # 7 PICKY
    .4byte  D_86584                                         # 8 MAHLER
    .4byte  D_864C4                                         # 9 BM
    .4byte  D_865E4                                         # 10 CHARLIE
    .4byte  D_86644                                         # 11 EMI
    .4byte  D_86704                                         # 12 KUHN
    .4byte  D_86704                                         # 13 KUHN
    .4byte  D_86764                                         # 14 DELSOL
    .4byte  D_86344                                         # 15 KUMA

# GRACE: armour by part of the body, 24 parts.
entry   D_862E4
    .4byte  0, D_86884, 0, D_868CC, 0, D_868F0
    .4byte  D_86914, 0, 0, D_868F0, D_86914, 0
    .4byte  D_868A8, D_86938, D_8695C, D_86980, D_869A4, D_869C8
    .4byte  0, 0, D_86980, D_869A4, D_869C8, 0

# BAHN, KUMA: armour by part of the body, 24 parts.
entry   D_86344
    .4byte  0, D_869EC, 0, 0, 0, D_86A10
    .4byte  0, 0, 0, D_86A10, D_86A34, 0
    .4byte  0, D_86A58, 0, 0, D_86A7C, 0
    .4byte  0, 0, 0, D_86A7C, 0, 0

# JANE: armour by part of the body, 24 parts.
entry   D_863A4
    .4byte  0, D_86AA0, 0, 0, 0, 0
    .4byte  D_86AC4, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, D_86AE8, 0
    .4byte  0, 0, 0, D_86AE8, 0, 0

# PICKY: armour by part of the body, 24 parts.
entry   D_86404
    .4byte  0, D_86B0C, 0, D_86B30, 0, D_86B54
    .4byte  0, 0, 0, D_86B54, 0, 0
    .4byte  0, 0, D_86B9C, D_86BC0, D_86B78, 0
    .4byte  0, 0, D_86BC0, 0, 0, 0

# HONEY: armour by part of the body, 24 parts.
entry   D_86464
    .4byte  0, D_86BE4, 0, 0, D_86C08, D_86C2C
    .4byte  0, 0, D_86C08, D_86C2C, 0, 0
    .4byte  0, D_86C50, 0, D_86C74, D_86C98, 0
    .4byte  0, 0, D_86C74, D_86C98, 0, 0

# BM: armour by part of the body, 24 parts.
entry   D_864C4
    .4byte  0, 0, 0, D_86CBC, D_86CE0, 0
    .4byte  D_86D28, 0, D_86D04, 0, D_86D28, 0
    .4byte  0, 0, 0, 0, D_86D4C, 0
    .4byte  0, 0, 0, D_86D4C, 0, 0

# RAXEL: armour by part of the body, 24 parts.
entry   D_86524
    .4byte  D_86D70, D_86D94, 0, 0, 0, D_86DB8
    .4byte  D_86DDC, 0, 0, D_86DB8, D_86DDC, 0
    .4byte  0, 0, 0, 0, D_86E00, 0
    .4byte  0, 0, 0, D_86E24, 0, 0

# MAHLER: armour by part of the body, 24 parts.
entry   D_86584
    .4byte  D_86E48, D_86E6C, 0, D_86E90, 0, D_86EB4
    .4byte  D_86ED8, 0, 0, D_86EB4, D_86ED8, 0
    .4byte  0, 0, 0, 0, D_86EFC, 0
    .4byte  0, 0, 0, D_86EFC, 0, 0

# CHARLIE: armour by part of the body, 24 parts.
entry   D_865E4
    .4byte  0, D_86F20, 0, D_86F44, 0, D_86F68
    .4byte  D_86F8C, 0, 0, D_86F68, D_86F8C, 0
    .4byte  0, D_86FB0, 0, 0, D_86FD4, 0
    .4byte  0, 0, 0, D_86FD4, 0, 0

# EMI: armour by part of the body, 24 parts.
entry   D_86644
    .4byte  0, D_86FF8, 0, 0, 0, D_8701C
    .4byte  D_87040, 0, 0, D_8701C, D_87040, 0
    .4byte  0, 0, 0, 0, D_87064, 0
    .4byte  0, 0, 0, D_87064, 0, 0

# TOKIO: armour by part of the body, 24 parts.
entry   D_866A4
    .4byte  0, 0, 0, 0, 0, D_87088
    .4byte  D_870AC, 0, 0, D_87088, D_870AC, 0
    .4byte  0, 0, 0, 0, D_870D0, 0
    .4byte  0, 0, 0, D_870D0, 0, 0

# KUHN: armour by part of the body, 24 parts.
entry   D_86704
    .4byte  D_870F4, D_87118, 0, 0, 0, D_8713C
    .4byte  0, 0, 0, D_8713C, 0, 0
    .4byte  0, 0, 0, D_87160, 0, 0
    .4byte  0, 0, D_87160, 0, 0, 0

# DELSOL: armour by part of the body, 24 parts.
entry   D_86764
    .4byte  0, D_87184, 0, D_871A8, 0, 0
    .4byte  D_871F0, 0, 0, 0, D_871F0, 0
    .4byte  0, D_871CC, 0, 0, D_87214, 0
    .4byte  0, 0, 0, D_87214, 0, 0

# SANMAN: armour by part of the body, 24 parts.
entry   D_867C4
    .4byte  0, D_87238, 0, 0, 0, 0
    .4byte  D_87280, 0, 0, 0, D_87280, 0
    .4byte  0, D_8725C, 0, 0, D_872A4, 0
    .4byte  0, 0, 0, D_872A4
    .space  104

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_86884
    .4byte  1150, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_868A8
    .4byte  1151, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_868CC
    .4byte  1157, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_868F0
    .4byte  1152, 4745, 1728; .float  0.0, 0.1, 1.8; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_86914
    .4byte  1158, 4745, 1472; .float  0.01, 0.06, 1.0; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_86938
    .4byte  1156, 4720, 1472; .float  -0.01, 0.05, 0.8; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_8695C
    .4byte  1149, 4720, 1472; .float  -0.01, 0.05, 0.8; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_86980
    .4byte  1154, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_869A4
    .4byte  1153, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   D_869C8
    .4byte  1155, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   D_869EC
    .4byte  647, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   D_86A10
    .4byte  715, 4745, 1728; .float  0.0, 0.1, 1.8; .2byte  0, 0; .float  0.0; .4byte  0x0000DC00

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   D_86A34
    .4byte  659, 4745, 1472; .float  0.01, 0.06, 1.0; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   D_86A58
    .4byte  731, 4720, 1472; .float  -0.01, 0.05, 0.8; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   D_86A7C
    .4byte  730, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# JANE: a piece of armour: its models, where it sits, its angle.
entry   D_86AA0
    .4byte  682, 4745, 1472; .float  0.09, 0.12, 1.4; .2byte  -1536, 16384; .float  -2.0152588, 0.0

# JANE: a piece of armour: its models, where it sits, its angle.
entry   D_86AC4
    .4byte  733, 4745, 1472; .float  0.05, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# JANE: a piece of armour: its models, where it sits, its angle.
entry   D_86AE8
    .4byte  884, 4745, 1472; .float  0.05, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   D_86B0C
    .4byte  694, 4745, 1472; .float  0.0, 0.12, 1.4; .2byte  -1536, 16384; .float  -2.0152588, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   D_86B30
    .4byte  767, 4745, 1472; .float  0.0, 0.12, 1.4; .2byte  -1536, 16384; .float  -2.0152588, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   D_86B54
    .4byte  714, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   D_86B78
    .4byte  666, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   D_86B9C
    .4byte  644, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   D_86BC0
    .4byte  726, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   D_86BE4
    .4byte  667, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   D_86C08
    .4byte  728, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   D_86C2C
    .4byte  716, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   D_86C50
    .4byte  695, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   D_86C74
    .4byte  725, 4747, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   D_86C98
    .4byte  727, 4747, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   D_86CBC
    .4byte  768, 4745, 1344; .float  0.0, 0.15, 1.5; .2byte  0, 0; .float  0.0, 0.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   D_86CE0
    .4byte  734, 4745, 1472; .float  0.0, 0.3, 2.5; .2byte  0, -16384; .float  0.0, -2.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   D_86D04
    .4byte  734, 4745, 1472; .float  0.0, 0.3, 2.5; .2byte  0, 16384; .float  0.0, 2.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   D_86D28
    .4byte  688, 4745, 1472; .float  0.0, 0.2, 1.8; .2byte  0, 0; .float  0.0, 0.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   D_86D4C
    .4byte  729, 4745, 1472; .float  0.0, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   D_86D70
    .4byte  1071, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   D_86D94
    .4byte  1068, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   D_86DB8
    .4byte  1073, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   D_86DDC
    .4byte  1069, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   D_86E00
    .4byte  1072, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   D_86E24
    .4byte  1070, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   D_86E48
    .4byte  775, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   D_86E6C
    .4byte  771, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   D_86E90
    .4byte  776, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   D_86EB4
    .4byte  773, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   D_86ED8
    .4byte  772, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   D_86EFC
    .4byte  774, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   D_86F20
    .4byte  845, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   D_86F44
    .4byte  850, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   D_86F68
    .4byte  847, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   D_86F8C
    .4byte  846, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   D_86FB0
    .4byte  848, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   D_86FD4
    .4byte  849, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   D_86FF8
    .4byte  858, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   D_8701C
    .4byte  859, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   D_87040
    .4byte  861, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   D_87064
    .4byte  860, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# TOKIO: a piece of armour: its models, where it sits, its angle.
entry   D_87088
    .4byte  1445, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# TOKIO: a piece of armour: its models, where it sits, its angle.
entry   D_870AC
    .4byte  1446, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# TOKIO: a piece of armour: its models, where it sits, its angle.
entry   D_870D0
    .4byte  1447, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   D_870F4
    .4byte  1165, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   D_87118
    .4byte  1166, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   D_8713C
    .4byte  1167, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   D_87160
    .4byte  1168, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   D_87184
    .4byte  1216, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   D_871A8
    .4byte  1204, 4745, 1472; .float  0.0, 0.2, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   D_871CC
    .4byte  1213, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   D_871F0
    .4byte  1214, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   D_87214
    .4byte  1169, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   D_87238
    .4byte  1082, 4745, 3520; .float  0.33, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   D_8725C
    .4byte  1268, 4745, 1472; .float  0.0, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   D_87280
    .4byte  1269, 4745, 1472; .float  0.08, 0.2, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   D_872A4
    .4byte  1271, 4745, 1472; .float  0.15, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# The flash where the armour comes off, by player: the models of both its sides, one for each of 64
# frames.
# Used by armor_draw_burst.
entry   armor_bursts
    .4byte  D_872D0, D_872D8

entry   D_872D0
    .4byte  D_872E0, D_87360

entry   D_872D8
    .4byte  D_873E0, D_87460

# The first model of player 1, a new one each frame.
entry   D_872E0
    .2byte  3459, 3485, 3505, 3519, 3532, 3544, 3556, 3568, 3587, 3613, 3461, 3487
    .2byte  3506, 3520, 3533, 3545, 3557, 3569, 3589, 3615, 3463, 3489, 3507, 3521
    .2byte  3534, 3546, 3558, 3570, 3591, 3617, 3465, 3491, 3508, 3522, 3535, 3547
    .2byte  3559, 3571, 3593, 3619, 3467, 3493, 3509, 3523, 3536, 3548, 3560, 3572
    .2byte  3595, 3621, 3469, 3495, 3510, 3524, 3537, 3549, 3561, 3573, 3597, 3623
    .2byte  3471, 3497, 3511, 3525

# The second model of player 1.
entry   D_87360
    .2byte  3446, 3472, 3498, 3512, 3526, 3538, 3550, 3562, 3574, 3600, 3448, 3474
    .2byte  3499, 3513, 3527, 3539, 3551, 3563, 3576, 3602, 3450, 3476, 3500, 3514
    .2byte  3528, 3540, 3552, 3564, 3578, 3604, 3452, 3478, 3501, 3515, 3529, 3541
    .2byte  3553, 3565, 3580, 3606, 3454, 3480, 3502, 3516, 3530, 3542, 3554, 3566
    .2byte  3582, 3608, 3456, 3482, 3503, 3517, 3531, 3543, 3555, 3567, 3584, 3610
    .2byte  3458, 3484, 3504, 3518

# The first model of player 2.
entry   D_873E0
    .2byte  3588, 3614, 3633, 3647, 3660, 3672, 3684, 3696, 3460, 3486, 3590, 3616
    .2byte  3634, 3648, 3661, 3673, 3685, 3697, 3462, 3488, 3592, 3618, 3635, 3649
    .2byte  3662, 3674, 3686, 3698, 3464, 3490, 3594, 3620, 3636, 3650, 3663, 3675
    .2byte  3687, 3699, 3466, 3492, 3596, 3622, 3637, 3651, 3664, 3676, 3688, 3700
    .2byte  3468, 3494, 3598, 3624, 3638, 3652, 3665, 3677, 3689, 3701, 3470, 3496
    .2byte  3599, 3625, 3639, 3653

# The second model of player 2.
entry   D_87460
    .2byte  3575, 3601, 3626, 3640, 3654, 3666, 3678, 3690, 3447, 3473, 3577, 3603
    .2byte  3627, 3641, 3655, 3667, 3679, 3691, 3449, 3475, 3579, 3605, 3628, 3642
    .2byte  3656, 3668, 3680, 3692, 3451, 3477, 3581, 3607, 3629, 3643, 3657, 3669
    .2byte  3681, 3693, 3453, 3479, 3583, 3609, 3630, 3644, 3658, 3670, 3682, 3694
    .2byte  3455, 3481, 3585, 3611, 3631, 3645, 3659, 3671, 3683, 3695, 3457, 3483
    .2byte  3586, 3612, 3632, 3646
