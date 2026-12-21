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
    .4byte  grace_armor                                     # 0 GRACE
    .4byte  bahn_armor                                      # 1 BAHN
    .4byte  raxel_armor                                     # 2 RAXEL
    .4byte  tokio_armor                                     # 3 TOKIO
    .4byte  sanman_armor                                    # 4 SANMAN
    .4byte  jane_armor                                      # 5 JANE
    .4byte  honey_armor                                     # 6 HONEY
    .4byte  picky_armor                                     # 7 PICKY
    .4byte  mahler_armor                                    # 8 MAHLER
    .4byte  bm_armor                                        # 9 BM
    .4byte  charlie_armor                                   # 10 CHARLIE
    .4byte  emi_armor                                       # 11 EMI
    .4byte  kuhn_armor                                      # 12 KUHN
    .4byte  kuhn_armor                                      # 13 KUHN
    .4byte  delsol_armor                                    # 14 DELSOL
    .4byte  bahn_armor                                      # 15 KUMA

# GRACE: armour by part of the body, 24 parts.
entry   grace_armor
    .4byte  0, grace_armor_1, 0, grace_armor_3, 0, grace_armor_5, grace_armor_6, 0, 0, grace_armor_5
    .4byte  grace_armor_6, 0, grace_armor_12, grace_armor_13, grace_armor_14, grace_armor_15
    .4byte  grace_armor_16, grace_armor_17, 0, 0, grace_armor_15, grace_armor_16, grace_armor_17, 0

# BAHN, KUMA: armour by part of the body, 24 parts.
entry   bahn_armor
    .4byte  0, bahn_armor_1, 0, 0, 0, bahn_armor_5
    .4byte  0, 0, 0, bahn_armor_5, bahn_armor_10, 0
    .4byte  0, bahn_armor_13, 0, 0, bahn_armor_16, 0
    .4byte  0, 0, 0, bahn_armor_16, 0, 0

# JANE: armour by part of the body, 24 parts.
entry   jane_armor
    .4byte  0, jane_armor_1, 0, 0, 0, 0
    .4byte  jane_armor_6, 0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, jane_armor_16, 0
    .4byte  0, 0, 0, jane_armor_16, 0, 0

# PICKY: armour by part of the body, 24 parts.
entry   picky_armor
    .4byte  0, picky_armor_1, 0, picky_armor_3, 0, picky_armor_5
    .4byte  0, 0, 0, picky_armor_5, 0, 0
    .4byte  0, 0, picky_armor_14, picky_armor_15, picky_armor_16, 0
    .4byte  0, 0, picky_armor_15, 0, 0, 0

# HONEY: armour by part of the body, 24 parts.
entry   honey_armor
    .4byte  0, honey_armor_1, 0, 0, honey_armor_4, honey_armor_5
    .4byte  0, 0, honey_armor_4, honey_armor_5, 0, 0
    .4byte  0, honey_armor_13, 0, honey_armor_15, honey_armor_16, 0
    .4byte  0, 0, honey_armor_15, honey_armor_16, 0, 0

# BM: armour by part of the body, 24 parts.
entry   bm_armor
    .4byte  0, 0, 0, bm_armor_3, bm_armor_4, 0
    .4byte  bm_armor_6, 0, bm_armor_8, 0, bm_armor_6, 0
    .4byte  0, 0, 0, 0, bm_armor_16, 0
    .4byte  0, 0, 0, bm_armor_16, 0, 0

# RAXEL: armour by part of the body, 24 parts.
entry   raxel_armor
    .4byte  raxel_armor_0, raxel_armor_1, 0, 0, 0, raxel_armor_5
    .4byte  raxel_armor_6, 0, 0, raxel_armor_5, raxel_armor_6, 0
    .4byte  0, 0, 0, 0, raxel_armor_16, 0
    .4byte  0, 0, 0, raxel_armor_21, 0, 0

# MAHLER: armour by part of the body, 24 parts.
entry   mahler_armor
    .4byte  mahler_armor_0, mahler_armor_1, 0, mahler_armor_3, 0, mahler_armor_5
    .4byte  mahler_armor_6, 0, 0, mahler_armor_5, mahler_armor_6, 0
    .4byte  0, 0, 0, 0, mahler_armor_16, 0
    .4byte  0, 0, 0, mahler_armor_16, 0, 0

# CHARLIE: armour by part of the body, 24 parts.
entry   charlie_armor
    .4byte  0, charlie_armor_1, 0, charlie_armor_3, 0, charlie_armor_5
    .4byte  charlie_armor_6, 0, 0, charlie_armor_5, charlie_armor_6, 0
    .4byte  0, charlie_armor_13, 0, 0, charlie_armor_16, 0
    .4byte  0, 0, 0, charlie_armor_16, 0, 0

# EMI: armour by part of the body, 24 parts.
entry   emi_armor
    .4byte  0, emi_armor_1, 0, 0, 0, emi_armor_5
    .4byte  emi_armor_6, 0, 0, emi_armor_5, emi_armor_6, 0
    .4byte  0, 0, 0, 0, emi_armor_16, 0
    .4byte  0, 0, 0, emi_armor_16, 0, 0

# TOKIO: armour by part of the body, 24 parts.
entry   tokio_armor
    .4byte  0, 0, 0, 0, 0, tokio_armor_5
    .4byte  tokio_armor_6, 0, 0, tokio_armor_5, tokio_armor_6, 0
    .4byte  0, 0, 0, 0, tokio_armor_16, 0
    .4byte  0, 0, 0, tokio_armor_16, 0, 0

# KUHN: armour by part of the body, 24 parts.
entry   kuhn_armor
    .4byte  kuhn12_armor_0, kuhn12_armor_1, 0, 0, 0, kuhn12_armor_5
    .4byte  0, 0, 0, kuhn12_armor_5, 0, 0
    .4byte  0, 0, 0, kuhn12_armor_15, 0, 0
    .4byte  0, 0, kuhn12_armor_15, 0, 0, 0

# DELSOL: armour by part of the body, 24 parts.
entry   delsol_armor
    .4byte  0, delsol_armor_1, 0, delsol_armor_3, 0, 0
    .4byte  delsol_armor_6, 0, 0, 0, delsol_armor_6, 0
    .4byte  0, delsol_armor_13, 0, 0, delsol_armor_16, 0
    .4byte  0, 0, 0, delsol_armor_16, 0, 0

# SANMAN: armour by part of the body, 24 parts.
entry   sanman_armor
    .4byte  0, sanman_armor_1, 0, 0, 0, 0
    .4byte  sanman_armor_6, 0, 0, 0, sanman_armor_6, 0
    .4byte  0, sanman_armor_13, 0, 0, sanman_armor_16, 0
    .4byte  0, 0, 0, sanman_armor_16
    .space  104

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_1
    .4byte  1150, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_12
    .4byte  1151, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_3
    .4byte  1157, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_5
    .4byte  1152, 4745, 1728; .float  0.0, 0.1, 1.8; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_6
    .4byte  1158, 4745, 1472; .float  0.01, 0.06, 1.0; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_13
    .4byte  1156, 4720, 1472; .float  -0.01, 0.05, 0.8; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_14
    .4byte  1149, 4720, 1472; .float  -0.01, 0.05, 0.8; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_15
    .4byte  1154, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_16
    .4byte  1153, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# GRACE: a piece of armour: its models, where it sits, its angle.
entry   grace_armor_17
    .4byte  1155, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   bahn_armor_1
    .4byte  647, 4745, 1472; .float  0.03, 0.12, 1.4; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   bahn_armor_5
    .4byte  715, 4745, 1728; .float  0.0, 0.1, 1.8; .2byte  0, 0; .float  0.0; .4byte  0x0000DC00

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   bahn_armor_10
    .4byte  659, 4745, 1472; .float  0.01, 0.06, 1.0; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   bahn_armor_13
    .4byte  731, 4720, 1472; .float  -0.01, 0.05, 0.8; .2byte  0, 0; .float  0.0, 0.0

# BAHN, KUMA: a piece of armour: its models, where it sits, its angle.
entry   bahn_armor_16
    .4byte  730, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 0; .float  0.0, 0.0

# JANE: a piece of armour: its models, where it sits, its angle.
entry   jane_armor_1
    .4byte  682, 4745, 1472; .float  0.09, 0.12, 1.4; .2byte  -1536, 16384; .float  -2.0152588, 0.0

# JANE: a piece of armour: its models, where it sits, its angle.
entry   jane_armor_6
    .4byte  733, 4745, 1472; .float  0.05, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# JANE: a piece of armour: its models, where it sits, its angle.
entry   jane_armor_16
    .4byte  884, 4745, 1472; .float  0.05, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   picky_armor_1
    .4byte  694, 4745, 1472; .float  0.0, 0.12, 1.4; .2byte  -1536, 16384; .float  -2.0152588, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   picky_armor_3
    .4byte  767, 4745, 1472; .float  0.0, 0.12, 1.4; .2byte  -1536, 16384; .float  -2.0152588, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   picky_armor_5
    .4byte  714, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, 0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   picky_armor_16
    .4byte  666, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   picky_armor_14
    .4byte  644, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# PICKY: a piece of armour: its models, where it sits, its angle.
entry   picky_armor_15
    .4byte  726, 4745, 1472; .float  0.0, 0.24, 2.0; .2byte  0, 16384; .float  -2.0, -0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   honey_armor_1
    .4byte  667, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   honey_armor_4
    .4byte  728, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   honey_armor_5
    .4byte  716, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   honey_armor_13
    .4byte  695, 4745, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   honey_armor_15
    .4byte  725, 4747, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# HONEY: a piece of armour: its models, where it sits, its angle.
entry   honey_armor_16
    .4byte  727, 4747, 1472; .float  0.0, 0.24, 1.0; .2byte  0, 0; .float  0.0, 0.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   bm_armor_3
    .4byte  768, 4745, 1344; .float  0.0, 0.15, 1.5; .2byte  0, 0; .float  0.0, 0.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   bm_armor_4
    .4byte  734, 4745, 1472; .float  0.0, 0.3, 2.5; .2byte  0, -16384; .float  0.0, -2.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   bm_armor_8
    .4byte  734, 4745, 1472; .float  0.0, 0.3, 2.5; .2byte  0, 16384; .float  0.0, 2.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   bm_armor_6
    .4byte  688, 4745, 1472; .float  0.0, 0.2, 1.8; .2byte  0, 0; .float  0.0, 0.0

# BM: a piece of armour: its models, where it sits, its angle.
entry   bm_armor_16
    .4byte  729, 4745, 1472; .float  0.0, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   raxel_armor_0
    .4byte  1071, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   raxel_armor_1
    .4byte  1068, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   raxel_armor_5
    .4byte  1073, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   raxel_armor_6
    .4byte  1069, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   raxel_armor_16
    .4byte  1072, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# RAXEL: a piece of armour: its models, where it sits, its angle.
entry   raxel_armor_21
    .4byte  1070, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   mahler_armor_0
    .4byte  775, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   mahler_armor_1
    .4byte  771, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   mahler_armor_3
    .4byte  776, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   mahler_armor_5
    .4byte  773, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   mahler_armor_6
    .4byte  772, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# MAHLER: a piece of armour: its models, where it sits, its angle.
entry   mahler_armor_16
    .4byte  774, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   charlie_armor_1
    .4byte  845, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   charlie_armor_3
    .4byte  850, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   charlie_armor_5
    .4byte  847, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   charlie_armor_6
    .4byte  846, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   charlie_armor_13
    .4byte  848, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# CHARLIE: a piece of armour: its models, where it sits, its angle.
entry   charlie_armor_16
    .4byte  849, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   emi_armor_1
    .4byte  858, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   emi_armor_5
    .4byte  859, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   emi_armor_6
    .4byte  861, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# EMI: a piece of armour: its models, where it sits, its angle.
entry   emi_armor_16
    .4byte  860, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# TOKIO: a piece of armour: its models, where it sits, its angle.
entry   tokio_armor_5
    .4byte  1445, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# TOKIO: a piece of armour: its models, where it sits, its angle.
entry   tokio_armor_6
    .4byte  1446, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# TOKIO: a piece of armour: its models, where it sits, its angle.
entry   tokio_armor_16
    .4byte  1447, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   kuhn12_armor_0
    .4byte  1165, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   kuhn12_armor_1
    .4byte  1166, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   kuhn12_armor_5
    .4byte  1167, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# KUHN: a piece of armour: its models, where it sits, its angle.
entry   kuhn12_armor_15
    .4byte  1168, 4745, 384; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   delsol_armor_1
    .4byte  1216, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   delsol_armor_3
    .4byte  1204, 4745, 1472; .float  0.0, 0.2, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   delsol_armor_13
    .4byte  1213, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   delsol_armor_6
    .4byte  1214, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# DELSOL: a piece of armour: its models, where it sits, its angle.
entry   delsol_armor_16
    .4byte  1169, 4745, 1472; .float  0.0, 0.15, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   sanman_armor_1
    .4byte  1082, 4745, 3520; .float  0.33, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   sanman_armor_13
    .4byte  1268, 4745, 1472; .float  0.0, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   sanman_armor_6
    .4byte  1269, 4745, 1472; .float  0.08, 0.2, 2.0; .2byte  0, 0; .float  0.0, 0.0

# SANMAN: a piece of armour: its models, where it sits, its angle.
entry   sanman_armor_16
    .4byte  1271, 4745, 1472; .float  0.15, 0.3, 2.0; .2byte  0, 0; .float  0.0, 0.0

# The flash where the armour comes off, by player: the models of both its sides, one for each of 64
# frames.
# Used by armor_draw_burst.
entry   armor_bursts
    .4byte  armor_burst_0, armor_burst_1

entry   armor_burst_0
    .4byte  armor_burst_0_0, armor_burst_0_1

entry   armor_burst_1
    .4byte  armor_burst_1_0, armor_burst_1_1

# The first model of player 1, a new one each frame.
entry   armor_burst_0_0
    .2byte  3459, 3485, 3505, 3519, 3532, 3544, 3556, 3568, 3587, 3613, 3461, 3487
    .2byte  3506, 3520, 3533, 3545, 3557, 3569, 3589, 3615, 3463, 3489, 3507, 3521
    .2byte  3534, 3546, 3558, 3570, 3591, 3617, 3465, 3491, 3508, 3522, 3535, 3547
    .2byte  3559, 3571, 3593, 3619, 3467, 3493, 3509, 3523, 3536, 3548, 3560, 3572
    .2byte  3595, 3621, 3469, 3495, 3510, 3524, 3537, 3549, 3561, 3573, 3597, 3623
    .2byte  3471, 3497, 3511, 3525

# The second model of player 1.
entry   armor_burst_0_1
    .2byte  3446, 3472, 3498, 3512, 3526, 3538, 3550, 3562, 3574, 3600, 3448, 3474
    .2byte  3499, 3513, 3527, 3539, 3551, 3563, 3576, 3602, 3450, 3476, 3500, 3514
    .2byte  3528, 3540, 3552, 3564, 3578, 3604, 3452, 3478, 3501, 3515, 3529, 3541
    .2byte  3553, 3565, 3580, 3606, 3454, 3480, 3502, 3516, 3530, 3542, 3554, 3566
    .2byte  3582, 3608, 3456, 3482, 3503, 3517, 3531, 3543, 3555, 3567, 3584, 3610
    .2byte  3458, 3484, 3504, 3518

# The first model of player 2.
entry   armor_burst_1_0
    .2byte  3588, 3614, 3633, 3647, 3660, 3672, 3684, 3696, 3460, 3486, 3590, 3616
    .2byte  3634, 3648, 3661, 3673, 3685, 3697, 3462, 3488, 3592, 3618, 3635, 3649
    .2byte  3662, 3674, 3686, 3698, 3464, 3490, 3594, 3620, 3636, 3650, 3663, 3675
    .2byte  3687, 3699, 3466, 3492, 3596, 3622, 3637, 3651, 3664, 3676, 3688, 3700
    .2byte  3468, 3494, 3598, 3624, 3638, 3652, 3665, 3677, 3689, 3701, 3470, 3496
    .2byte  3599, 3625, 3639, 3653

# The second model of player 2.
entry   armor_burst_1_1
    .2byte  3575, 3601, 3626, 3640, 3654, 3666, 3678, 3690, 3447, 3473, 3577, 3603
    .2byte  3627, 3641, 3655, 3667, 3679, 3691, 3449, 3475, 3579, 3605, 3628, 3642
    .2byte  3656, 3668, 3680, 3692, 3451, 3477, 3581, 3607, 3629, 3643, 3657, 3669
    .2byte  3681, 3693, 3453, 3479, 3583, 3609, 3630, 3644, 3658, 3670, 3682, 3694
    .2byte  3455, 3481, 3585, 3611, 3631, 3645, 3659, 3671, 3683, 3695, 3457, 3483
    .2byte  3586, 3612, 3632, 3646
