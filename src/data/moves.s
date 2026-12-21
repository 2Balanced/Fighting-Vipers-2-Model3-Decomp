/* RODATA 0xB4368 */
# The moves
#
# A move has the name of the motion it plays (include/motions.inc). It starts with a head, then come
# commands that are carried out when the move starts, and events that happen at a frame of it.
# include/move.inc explains every line.

    .include "asm.inc"
    .include "motions.inc"
    .include "move.inc"
    .include "sound.inc"

    .section .rodata

# Every move by its number, from 1 on: at the end of each line the number of its first move.
entry   moves
    .4byte  move_AB_021, move_AFP_381_01, move_AFP_381_02                                           # 1
    .4byte  move_AIFT_022_NA, move_AIFT_022_YA, move_AIRZ_NAGE_MISS                                 # 4
    .4byte  move_AIRZ_NAGE_MISS_2, move_AI_KOBI_WPU, move_AI_PU_01_VF3                              # 7
    .4byte  move_AI_PU_03_VF3, move_AI_PU_04_VF3, move_AI_SY_KI_CYC                                 # 10
    .4byte  move_AKIRA_KI_00_13, move_AKIRA_KI_01, move_AKIRA_TA_KAMAE_VF3                          # 13
    .4byte  move_AK_CANCEL, move_AK_COMBO01_DW, move_AK_COMBO01_NA                                  # 16
    .4byte  move_AK_COMBO01_YA, move_AK_COMBO02_NA, move_AK_COMBO02_YA                              # 19
    .4byte  move_AK_COMBO_00_VF3, move_AK_FB_CHG_ACT, move_AK_FB_CHG_YA                             # 22
    .4byte  move_AK_GU_HAZUSARE, move_AK_GU_PU_L, move_AK_GU_PU_R                                   # 25
    .4byte  move_AK_JUS_KI_01, move_AK_RKI_SYO_L_SY_TSU, move_AK_SY_KAMAE                           # 28
    .4byte  move_AK_SY_PU_SYO_L_VF3, move_AK_SY_TA, move_AK_SY_TA_B                                 # 31
    .4byte  move_AK_SY_TA_F, move_AK_SY_WALK_B00, move_AK_SY_WALK_B01                               # 34
    .4byte  move_AK_SY_WALK_F00, move_AK_SY_WALK_F01, move_AK_TA_B_00                               # 37
    .4byte  move_AK_TA_F_00, move_AK_TA_KAMAE, move_AK_TA_SY                                        # 40
    .4byte  move_AK_TA_SY_B, move_AK_TA_SY_F, move_AK_TA_WALK_B                                     # 43
    .4byte  move_AK_TA_WALK_BS, move_AK_UPPER1, move_AK_WALKFS_04                                   # 46
    .4byte  move_AK_WALKF_04, move_AK_YOKO_NAGE_L_NA, move_AK_YOKO_NAGE_L_YA                        # 49
    .4byte  move_AK_YOKO_NAGE_R_NA, move_AK_YOKO_NAGE_R_YA, move_ARM_BREAK_N                        # 52
    .4byte  move_ARM_BREAK_Y, move_ARPD_062_NA, move_ARPD_062_YA                                    # 55
    .4byte  move_ARPD_062_YA_DW, move_ASHI_00_N_WA, move_ASHI_00_Y_WA                               # 58
    .4byte  move_ATAMA_N, move_ATAMA_Y, move_ATOM_N                                                 # 61
    .4byte  move_ATOM_SY_N, move_ATOM_Y, move_ATTA_GU_N                                             # 64
    .4byte  move_ATTA_GU_Y, move_BACK_BL_00_VF3, move_BACK_BST_N                                    # 67
    .4byte  move_BACK_BST_Y, move_BACK_DROP_N, move_BACK_DROP_SHA_N                                 # 70
    .4byte  move_BACK_DROP_SHA_Y, move_BACK_DROP_Y, move_BAN_FURI_N                                 # 73
    .4byte  move_BAN_FURI_Y, move_BAN_KATUAGE_N, move_BAN_KATUAGE_Y                                 # 76
    .4byte  move_BA_00, move_BA_02_N, move_BA_02_Y                                                  # 79
    .4byte  move_BEAT_NUCKLE_00, move_BEAT_NUCKLE_01, move_BM_NAGE_N                                # 82
    .4byte  move_BM_NAGE_Y, move_BOWL_N, move_BOWL_Y                                                # 85
    .4byte  move_BRA_N, move_BRA_Y, move_BUTUKE_N                                                   # 88
    .4byte  move_BUTUKE_Y, move_CHABU_PUNCH, move_COCO_MIR_NA                                       # 91
    .4byte  move_COCO_MIR_YA, move_COCO_NA, move_COCO_YA                                            # 94
    .4byte  move_COM_HIZA_N, move_COM_HIZA_Y, move_CURINCH_KI1_N                                    # 97
    .4byte  move_CURINCH_KI1_Y, move_CURINCH_N, move_CURINCH_PU1_N                                  # 100
    .4byte  move_CURINCH_PU1_Y, move_CURINCH_PU2_N, move_CURINCH_PU2_Y                              # 103
    .4byte  move_CURINCH_Y, move_DAT_BAHN_ATK, move_DAT_BAHN_KICK                                   # 106
    .4byte  move_DAT_BAHN_MISS, move_DAT_FUMITUKE, move_DAT_GUITAR                                  # 109
    .4byte  move_DAT_GUITAR00, move_DAT_GUITAR01_ATK, move_DAT_GUITAR01_MISS                        # 112
    .4byte  move_DAT_HIP2_ATK, move_DAT_HIP2_MISS, move_DAT_JUPU_ATK                                # 115
    .4byte  move_DAT_JUPU_MISS, move_DAT_KAKATO_JAP, move_DAT_MUNE_ATK                              # 118
    .4byte  move_DAT_MUNE_MISS, move_DAT_ONIFUMI, move_DAT_PKY_BOAD                                 # 121
    .4byte  move_DAT_PKY_FUMI00, move_DAT_PKY_FUMI01, move_DAT_PKY_FUMI02                           # 124
    .4byte  move_DAT_PUNCH_00, move_DAT_PUNCH_11, move_DAT_PUNCH_BAS                                # 127
    .4byte  move_DAT_PUNCH_HNY01, move_DAT_PUNCH_HNY02, move_DAT_PUNCH_HNY03                        # 130
    .4byte  move_DAT_ROLL_ATK, move_DAT_ROLL_MISS, move_DAT_SBA_TUKI                                # 133
    .4byte  move_DAT_VEGA_ATK, move_DAT_VEGA_MISS, move_DB_031                                      # 136
    .4byte  move_DDT_JU_N, move_DDT_JU_Y, move_DDT_NA_WA                                            # 139
    .4byte  move_DDT_YA_WA, move_DMY_GAT_SBA_TUKI, move_DMY_HI_MD_KI_B                              # 142
    .4byte  move_DMY_JEF_TA_KI_HIZA_L, move_DMY_JUS_KI_DK_B, move_DMY_KICK_SUKUI_2_NA_M             # 145
    .4byte  move_DMY_LP_SY_KI_SYO_L, move_DMY_M_YOROKE_01L, move_DMY_M_YOROKE_CG_L                  # 148
    .4byte  move_DMY_OKOSHI_B_UP_YA, move_DMY_PAI_SIDE_BACK_NA, move_DMY_PAI_ST_KI_01               # 151
    .4byte  move_DMY_ST_KI_HI_D, move_DMY_SUKUI_KAESI_NA_M, move_DMY_SY_SKI_MISS_40                 # 154
    .4byte  move_DMY_TA_2PUKI_00, move_DMY_TA_DOWN_B, move_DMY_TA_KI_BROLL_BACK                     # 157
    .4byte  move_DMY_TA_KI_MID_B, move_DMY_TA_KI_MID_C, move_DMY_TA_SBA_TATE                        # 160
    .4byte  move_DMY_TA_SBA_TUKI, move_DMY_TA_SBA_YOKO, move_DMY_TOMOE_02_SK_N                      # 163
    .4byte  move_DMY_TOMOE_02_SK_Y, move_DMY_TOMOE_03_SK_N, move_DMY_TOMOE_03_SK_Y                  # 166
    .4byte  move_DOMI_GU_TA_2, move_DOMI_GU_TA_EN_2, move_DOMI_GU_TA_ST_2                           # 169
    .4byte  move_DOMI_SY_TA_2, move_DOMI_SY_TA_WALKBS, move_DOMI_SY_TA_WALKFS                       # 172
    .4byte  move_DOMI_TA_B_00, move_DOMI_TA_F_00, move_DOMI_TA_KAMAE_2                              # 175
    .4byte  move_DOMI_TA_SY_2, move_DOMI_TA_SY_WALKBS, move_DOMI_TA_SY_WALKFS                       # 178
    .4byte  move_DOMI_TA_WALKBS, move_DOSUN_N, move_DOSUN_Y                                         # 181
    .4byte  move_DOUBLE_FEET_BFAIL, move_DOUBLE_FEET_SF, move_DOUBLE_FEET_SFAIL                     # 184
    .4byte  move_DOUBLE_FEET_SF_DOU, move_DOUBLE_FEET_SF_ITA, move_DOUBLE_FEET_SF_ITA_DOU           # 187
    .4byte  move_DOUBLE_FEET_SHIT, move_DOWN_UNDER_VF3, move_DROP_WAL_N                             # 190
    .4byte  move_DROP_WAL_Y, move_DRP_062_ACT, move_DRP_062_YA                                      # 193
    .4byte  move_DURAL_TA_KAMAE_VF3, move_DW_JU_PU_L, move_DW_KAMAE_01                              # 196
    .4byte  move_DW_TA_SKI_00, move_DW_TA_SKI_00_R, move_D_GU_SY                                    # 199
    .4byte  move_D_GU_SY_EN, move_D_GU_SY_MOV, move_D_GU_SY_MOV_ST                                  # 202
    .4byte  move_D_GU_SY_ST, move_D_GU_SY_TA, move_D_GU_TA                                          # 205
    .4byte  move_D_GU_TA_EN, move_D_GU_TA_MOV, move_D_GU_TA_MOV_ST                                  # 208
    .4byte  move_D_GU_TA_ST, move_D_GU_TA_SY, move_D_KNACKLE_CHABU                                  # 211
    .4byte  move_D_KNACKLE_DK, move_D_KNACKLE_DK2, move_D_KNACKLE_X2                                # 214
    .4byte  move_D_ROT_R, move_D_SY_KAMAE, move_D_SY_ROT_R                                          # 217
    .4byte  move_D_SY_TA, move_D_SY_TA_WALKBS, move_D_SY_TA_WALKFS                                  # 220
    .4byte  move_D_SY_TA_WBC, move_D_SY_TA_WFC, move_D_SY_WALKBS                                    # 223
    .4byte  move_D_SY_WALKFS, move_D_SY_WALK_B01, move_D_SY_WALK_B02                                # 226
    .4byte  move_D_SY_WALK_F01, move_D_TA_B_01, move_D_TA_F_00                                      # 229
    .4byte  move_D_TA_F_01, move_D_TA_KAMAE, move_D_TA_SY                                           # 232
    .4byte  move_D_TA_SY_WALKBS, move_D_TA_SY_WALKFS, move_D_TA_SY_WBC                              # 235
    .4byte  move_D_TA_SY_WFC, move_D_TA_WALKBS, move_D_TA_WALKF                                     # 238
    .4byte  move_D_TA_WALKFS, move_D_THUNDER, move_ELBO_ITA3                                        # 241
    .4byte  move_ELBO_ITA_R, move_ENS_ER_091, move_EX_STEP                                          # 244
    .4byte  move_EX_STEP2, move_EX_STEP_KICK, move_FLYING_BP_MIS                                    # 247
    .4byte  move_FLYING_BP_MIS_VF3, move_FLYING_BP_NA, move_FLYX_N                                  # 250
    .4byte  move_FL_PU_01, move_FRAN_JU_N, move_FRAN_JU_Y                                           # 253
    .4byte  move_FUS_JU_N, move_FUS_JU_Y, move_FUT_HI_DOWN                                          # 256
    .4byte  move_GALI_N, move_GALI_Y, move_GANMEN_SY_F_NA                                           # 259
    .4byte  move_GANMEN_SY_F_YA, move_GAT_KAG_NSTART, move_GAT_LAU_SUPPER                           # 262
    .4byte  move_GAT_SBA_TUKI, move_GAT_SRR01, move_GAT_SRR03                                       # 265
    .4byte  move_GAT_SUSO_KI, move_GMS_N, move_GMS_SYA_N                                            # 268
    .4byte  move_GMS_SYA_Y, move_GMS_Y, move_GRA_GU_SY_TA                                           # 271
    .4byte  move_GRA_GU_TA, move_GRA_GU_TA_EN, move_GRA_GU_TA_ST                                    # 274
    .4byte  move_GRA_GU_TA_SY, move_GRA_SY_TA, move_GRA_SY_TA_WALKBS                                # 277
    .4byte  move_GRA_SY_TA_WALKFS, move_GRA_TA_B_00, move_GRA_TA_B_01                               # 280
    .4byte  move_GRA_TA_F_00, move_GRA_TA_F_01, move_GRA_TA_KAMAE                                   # 283
    .4byte  move_GRA_TA_SY, move_GRA_TA_SY_WALKBS, move_GRA_TA_SY_WALKFS                            # 286
    .4byte  move_GRA_TA_WALKBS, move_GRA_TA_WALKF, move_GRA_TA_WALKFS                               # 289
    .4byte  move_GU_HIJI_00, move_GU_JU_PU_01, move_GU_LKI_00                                       # 292
    .4byte  move_GU_PUKI_01, move_GU_SY_00, move_GU_SY_EN                                           # 295
    .4byte  move_GU_SY_ST, move_GU_SY_TA, move_GU_TA_00                                             # 298
    .4byte  move_GU_TA_EN, move_GU_TA_KI_L, move_GU_TA_KI_R                                         # 301
    .4byte  move_GU_TA_MOV_00, move_GU_TA_MOV_00_ST, move_GU_TA_PU_00                               # 304
    .4byte  move_GU_TA_PU_01, move_GU_TA_ST, move_GU_TA_SY                                          # 307
    .4byte  move_HANAGE_N, move_HANAGE_S_N, move_HANAGE_S_Y                                         # 310
    .4byte  move_HANAGE_Y, move_HANY_GU_SY_TA, move_HANY_GU_TA                                      # 313
    .4byte  move_HANY_GU_TA_EN, move_HANY_GU_TA_ST, move_HANY_GU_TA_SY                              # 316
    .4byte  move_HANY_SY_TA, move_HANY_SY_TA_WALKBS, move_HANY_SY_TA_WALKFS                         # 319
    .4byte  move_HANY_TA_B00, move_HANY_TA_B01, move_HANY_TA_F00                                    # 322
    .4byte  move_HANY_TA_F01, move_HANY_TA_KAMAE, move_HANY_TA_KAMAE_2                              # 325
    .4byte  move_HANY_TA_SY, move_HANY_TA_SY_WALKBS, move_HANY_TA_SY_WALKFS                         # 328
    .4byte  move_HANY_TA_WALKBS, move_HANY_TA_WALKF, move_HANY_TA_WALKFS                            # 331
    .4byte  move_HASE_N, move_HASE_SYA_N, move_HASE_SYA_Y                                           # 334
    .4byte  move_HASE_Y, move_HAZUSI_A, move_HDSH_N                                                 # 337
    .4byte  move_HDSH_Y, move_HEADS_O2_HIZA3_N, move_HEADS_O2_HIZA3_SK_N                            # 340
    .4byte  move_HEADS_O2_HIZA3_SK_Y, move_HEADS_O2_HIZA3_Y, move_HIJI_NOU_WA                       # 343
    .4byte  move_HIZAGERI3_N_WA, move_HIZAGERI3_VF2_Y_WA, move_HIZAKERI02_N                         # 346
    .4byte  move_HIZAKERI02_Y, move_HIZAKERI2_NN, move_HIZAKERI2_NY                                 # 349
    .4byte  move_HIZAKERI_N, move_HIZAKERI_NN, move_HIZAKERI_NY                                     # 352
    .4byte  move_HIZAKERI_Y, move_HIZAW_N, move_HIZAW_Y                                             # 355
    .4byte  move_HIZA_KAKU_N, move_HIZA_KAKU_Y, move_HIZA_NSTART                                    # 358
    .4byte  move_HI_MD_KI, move_HOIP_MIR_NA, move_HOIP_MIR_YA                                       # 361
    .4byte  move_HOIP_NA, move_HOIP_YA, move_H_HIJI_00                                              # 364
    .4byte  move_H_H_KI_01, move_H_H_KI_L_01, move_H_H_KI_R_00                                      # 367
    .4byte  move_H_H_PU_L_00, move_H_H_PU_L_01, move_H_H_PU_R_00                                    # 370
    .4byte  move_H_H_PU_R_01, move_H_H_PU_UP_00, move_H_H_PU_UP_02                                  # 373
    .4byte  move_H_H_PU_UP_B1, move_H_L_KI_L_00, move_H_L_KI_L_01                                   # 376
    .4byte  move_H_L_KI_R_00, move_H_L_KI_R_01, move_H_L_PU_00                                      # 379
    .4byte  move_H_L_PU_01, move_IZUNA_ACT_01, move_IZUNA_YARARE                                    # 382
    .4byte  move_JACKY_LITE_KI_05, move_JACKY_LITE_KI_07, move_JACKY_PU_01_VF3                      # 385
    .4byte  move_JACKY_PU_11, move_JACKY_PU_11_VF3, move_JACKY_PU_12                                # 388
    .4byte  move_JACKY_SY_KI_SYO_L, move_JACKY_SY_KI_SYO_L_02, move_JACKY_TA_CHANGE_TSU             # 391
    .4byte  move_JAC_SDNG_M_NA, move_JAC_SDNG_M_YA, move_JAC_SDNG_NA                                # 394
    .4byte  move_JAC_SDNG_YA, move_JAS_IWA_N, move_JAS_IWA_Y                                        # 397
    .4byte  move_JAS_NAGE_DOWN, move_JAS_NAGE_ISA_WA, move_JAS_NSTART                               # 400
    .4byte  move_JAS_YARARE_DOWN, move_JAS_YARARE_ISA_WA, move_JEF_3HEADS_01_DWN                    # 403
    .4byte  move_JEF_3HEADS_01_NA, move_JEF_3HEADS_01_YA, move_JEF_3HEADS_02_NA                     # 406
    .4byte  move_JEF_3HEADS_02_YA, move_JEF_DN_FUCK_YA, move_JEF_DON2                               # 409
    .4byte  move_JEF_DON_WA, move_JEF_WCHOP_N, move_JEF_WFP_013                                     # 412
    .4byte  move_JEF_WFP_101, move_JUDO_OG_NA, move_JUDO_OG_YA                                      # 415
    .4byte  move_JUN_BACK, move_JUS_BRKI_DK, move_JUS_DKMKI_01                                      # 418
    .4byte  move_JUS_D_KNACKLE_DK, move_JUS_KI_01_01, move_JUS_KI_DK                                # 421
    .4byte  move_JUS_KI_KAGE, move_JUS_LANDKI_DK, move_JUS_PKY_ROLL_KI                              # 424
    .4byte  move_JUS_PU_KAGE, move_JUS_SKI_DK, move_JUS_SKI_DK1                                     # 427
    .4byte  move_JUS_SKI_DK2, move_JUS_SY_LANDKI_DK, move_JU_BKI_SYO_BIRD                           # 430
    .4byte  move_JU_BKI_SYO_DK6, move_JU_BKI_SYO_S, move_JU_DKAKI_01                                # 433
    .4byte  move_JU_DKAKI_02, move_JU_DKKI_01, move_JU_DKLKI_01                                     # 436
    .4byte  move_JU_HIZAOTOSHI, move_JU_KA_UP1R, move_JU_KI_M_3PU                                   # 439
    .4byte  move_JU_KI_START, move_JU_KI_SYO_L, move_JU_KI_SYO_S                                    # 442
    .4byte  move_JU_PKY_BOAD, move_JU_PU_DH, move_JU_PU_SH                                          # 445
    .4byte  move_JU_PU_SYO_AKI, move_JU_YARARE, move_KABENAGEN_N                                    # 448
    .4byte  move_KABENAGE_N, move_KABENAGE_Y, move_KABE_NSTART                                      # 451
    .4byte  move_KABE_SORI_NA, move_KABE_SORI_YA, move_KAGE_HIZA_OTOSHI                             # 454
    .4byte  move_KAGE_PU_00_01_VF3, move_KAGE_PU_03_01_VF3, move_KAGE_PU_07_01_VF3                  # 457
    .4byte  move_KAGE_SAKA_NA, move_KAGE_SAKA_YA, move_KAGE_SY_KI_SYO_L                             # 460
    .4byte  move_KAG_TP_462, move_KATAGURUMA_NA_RT_WA, move_KATAGURUMA_YA_RT_WA                     # 463
    .4byte  move_KB_TA_DOWN_B_R, move_KICK_01, move_KICK_02                                         # 466
    .4byte  move_KICK_CHAGI, move_KICK_NERI, move_KICK_SUKUI_2_NAGE_WA                              # 469
    .4byte  move_KICK_SUKUI_2_YARARE_WA, move_KICK_TOE_00, move_KICK_YAKUZA                         # 472
    .4byte  move_KICK_YAKUZA01, move_KIRARE_DOWN, move_KI_LOW_YOKO                                  # 475
    .4byte  move_KI_ROLLRUN_PKY, move_KKT_SY_SKI, move_KOE_LB_011                                   # 478
    .4byte  move_KOSURI_2_N, move_KOSURI_2_Y, move_KOSURI_N                                         # 481
    .4byte  move_KOSURI_NSTART, move_KOSURI_Y, move_KOU_NA                                          # 484
    .4byte  move_KOU_YA, move_KUBIORI_N, move_KUBIORI_SY_N                                          # 487
    .4byte  move_KUBIORI_SY_Y, move_KUBIORI_Y, move_KUGURI_KI_N                                     # 490
    .4byte  move_KUGURI_KI_Y, move_KUGURI_N, move_KUGURI_Y                                          # 493
    .4byte  move_LAU_BACK_NA, move_LAU_BACK_YA, move_LAU_BDKICK                                     # 496
    .4byte  move_LAU_CHISOTAI, move_LAU_DAT_SHIT, move_LAU_DAT_SMISS                                # 499
    .4byte  move_LAU_DK_N, move_LAU_DK_Y, move_LAU_D_HAND                                           # 502
    .4byte  move_LAU_FROLL_KI01, move_LAU_HIJI_LL, move_LAU_HIJI_STR                                # 505
    .4byte  move_LAU_KBNG_NA, move_LAU_KBNG_YA, move_LAU_KOKUU                                      # 508
    .4byte  move_LAU_LB_031_01, move_LAU_LB_031_02, move_LAU_PK                                     # 511
    .4byte  move_LAU_PPK, move_LAU_PPPBUK, move_LAU_PPPDK                                           # 514
    .4byte  move_LAU_PPPK, move_LAU_PU00, move_LAU_PU01                                             # 517
    .4byte  move_LAU_PU01R2, move_LAU_PU02, move_LAU_PU02RDH                                        # 520
    .4byte  move_LAU_PU10, move_LAU_PU20, move_LAU_RUPPER00                                         # 523
    .4byte  move_LAU_RUPPER01, move_LAU_RUP_SKI, move_LAU_RUP_SYKI                                  # 526
    .4byte  move_LAU_SUPPER, move_LAU_SYAJO, move_LAU_SYAJOLL_PU                                    # 529
    .4byte  move_LAU_SYAJOL_PU, move_LAU_SYAJO_L, move_LAU_SYAJO_PU                                 # 532
    .4byte  move_LAU_SYAJO_SUP, move_LAU_SYAJ_2L, move_LAU_SYAKA                                    # 535
    .4byte  move_LAU_SYAKA_L, move_LAU_SYAKA_LL, move_LAU_SYAKA_PU                                  # 538
    .4byte  move_LAU_SYAKA_PU02, move_LAU_SY_KI04, move_LAU_SY_KI_SYO_L_03                          # 541
    .4byte  move_LAU_SY_SKI_WA, move_LAU_TAITO, move_LAU_TAITO_L                                    # 544
    .4byte  move_LAU_TA_KAMAE_VF3, move_LAU_TA_KI_SYO_C, move_LAU_TA_RPU_MID                        # 547
    .4byte  move_LAU_TA_SKI, move_LAU_TA_SKI_L, move_LAU_TA_STRAIGHT                                # 550
    .4byte  move_LAU_TA_USKI_WA, move_LAU_TS_SKI, move_LAU_USI_MIR_NA                               # 553
    .4byte  move_LAU_USI_MIR_YA, move_LAU_USI_NA, move_LAU_USI_YA                                   # 556
    .4byte  move_LF_N, move_LF_Y, move_LUNER_PRESSURE_N                                             # 559
    .4byte  move_LUNER_PRESSURE_Y, move_L_WALKFS_04_TSU, move_L_WALKF_04_TSU                        # 562
    .4byte  move_MDKI_PU, move_MDKI_PUPU, move_MOFL_N                                               # 565
    .4byte  move_MOFL_Y, move_M_YOROKE_01, move_M_YOROKE_CG                                         # 568
    .4byte  move_NAGE_FAIL, move_NEK_AIR_N, move_NEK_AIR_Y                                          # 571
    .4byte  move_NODO_NAGE_WA, move_NODO_YARARE_02_WA, move_OKOSHI_B_UP_NA                          # 574
    .4byte  move_OKOSHI_UN_NA, move_OKOSHI_UN_YA, move_OKOSHI_UP_NA                                 # 577
    .4byte  move_OKOSHI_UP_YA, move_OUT_DW_00_DM_L, move_OUT_DW_00_DM_SEA                           # 580
    .4byte  move_OUT_DW_00_UM_L, move_OUT_DW_00_UM_SEA, move_OUT_DW_F00_DM_L                        # 583
    .4byte  move_OUT_DW_F00_DM_SEA, move_OUT_DW_F00_UM_L, move_OUT_DW_F00_UM_SEA                    # 586
    .4byte  move_OUT_JU_00_DM_L, move_OUT_JU_00_DM_SEA, move_OUT_JU_00_UM_L                         # 589
    .4byte  move_OUT_JU_00_UM_SEA, move_OUT_JU_F00_DM_L, move_OUT_JU_F00_DM_SEA                     # 592
    .4byte  move_OUT_JU_F00_UM_L, move_OUT_JU_F00_UM_SEA, move_OUT_SEA_D                            # 595
    .4byte  move_OUT_SEA_U, move_OUT_TA_00_BM_L, move_OUT_TA_00_BM_SEA                              # 598
    .4byte  move_OUT_TA_F00_FM_L, move_OUT_TA_F00_FM_SEA, move_PACHIKI_N                            # 601
    .4byte  move_PACHIKI_Y, move_PAI_FB_CHG_ACT, move_PAI_FB_CHG_YA                                 # 604
    .4byte  move_PAI_PPPK, move_PAI_PU_01_01_WA, move_PAI_PU_03_01_WA                               # 607
    .4byte  move_PAI_PU_07_01_WA, move_PAI_SIDE_BACK_NA, move_PAI_SIDE_BACK_YA                      # 610
    .4byte  move_PAI_SIDE_BACK_YA_MR, move_PAI_SUKUI_KAESI_NA, move_PAI_SUKUI_KAESI_YA              # 613
    .4byte  move_PAI_SY_SKI_02, move_PAI_TAO_KI_01, move_PAI_TA_KI00                                # 616
    .4byte  move_PAI_TA_KI01, move_PAI_YOKO_NAGE_L_NA, move_PAI_YOKO_NAGE_L_YA                      # 619
    .4byte  move_PAI_YOKO_NAGE_R_NA, move_PAI_YOKO_NAGE_R_YA, move_PBOM_WAL1_N                      # 622
    .4byte  move_PBOM_WAL1_Y, move_PG_NG_MIS_00, move_PILE_SY_N                                     # 625
    .4byte  move_PILE_SY_Y, move_PKG_NG_MIS_00, move_PKY_BOAD_ATK1                                  # 628
    .4byte  move_PKY_BOAD_ATK2, move_PKY_BOAD_HADOU, move_PKY_RUN_BOAD                              # 631
    .4byte  move_POWER_ITA_NA, move_POWER_ITA_YA, move_PRI_DFP_042                                  # 634
    .4byte  move_PRI_DFP_062, move_PU_BKI_SYO_FC, move_PYK_GU_SY_2                                  # 637
    .4byte  move_PYK_GU_SY_EN_2, move_PYK_GU_SY_ST_2, move_PYK_GU_SY_TA_2                           # 640
    .4byte  move_PYK_GU_TA_2, move_PYK_GU_TA_EN_2, move_PYK_GU_TA_ST_2                              # 643
    .4byte  move_PYK_GU_TA_SY_2, move_PYK_SY_KAMAE_2, move_PYK_SY_TA_2                              # 646
    .4byte  move_PYK_SY_TA_WALKBS, move_PYK_SY_TA_WALKFS, move_PYK_SY_WALKBS                        # 649
    .4byte  move_PYK_SY_WALKFS, move_PYK_SY_WALK_B01, move_PYK_SY_WALK_F01                          # 652
    .4byte  move_PYK_TA_KAMAE_2, move_PYK_TA_SY_2, move_PYK_TA_SY_WALKBS                            # 655
    .4byte  move_PYK_TA_SY_WALKFS, move_PYK_TA_WALKBS_2, move_PYK_TA_WALKB_2                        # 658
    .4byte  move_PYK_TA_WALKFS_2, move_PYK_TA_WALKF_2, move_PY_TA_KAM_KUBI                          # 661
    .4byte  move_RAIDEN_D_MISS, move_RAX_GU_TA_2, move_RAX_GU_TA_EN_2                               # 664
    .4byte  move_RAX_GU_TA_ST_2, move_RAX_SY_TA_2, move_RAX_SY_TA_WALKBS                            # 667
    .4byte  move_RAX_SY_TA_WALKFS, move_RAX_TA_B_00_2, move_RAX_TA_B_01_2                           # 670
    .4byte  move_RAX_TA_F_00, move_RAX_TA_KAMAE_2, move_RAX_TA_SY_2                                 # 673
    .4byte  move_RAX_TA_SY_WALKBS, move_RAX_TA_SY_WALKFS, move_RAX_TA_WALKBS_2                      # 676
    .4byte  move_RAX_TA_WALKFS_2, move_RAX_TA_WALKF_2, move_RISE_HS_B                               # 679
    .4byte  move_RISE_HS_F, move_RISE_KOUTEN_SY_B, move_RISE_KOUTEN_SY_F                            # 682
    .4byte  move_RISE_LEFT_B, move_RISE_LEFT_F, move_RISE_RIGHT_B                                   # 685
    .4byte  move_RISE_RIGHT_F, move_RISE_SY_B, move_RISE_SY_F                                       # 688
    .4byte  move_RISE_ZENTEN_SY_B, move_RISE_ZENTEN_SY_F, move_RKI_00                               # 691
    .4byte  move_RKI_00_L, move_ROLL_KI_FS, move_RPU_00                                             # 694
    .4byte  move_RSKI_00, move_RSKI_PU, move_RUNNING_FRI_YOKE                                       # 697
    .4byte  move_RUNNING_FRI_YS4N, move_RUN_BODY_ATTACK, move_RUN_HIP_ATTACK                        # 700
    .4byte  move_RUN_SLD_BP_TSU, move_RUN_START, move_RUN_STOP_TWO                                  # 703
    .4byte  move_RUN_TWO, move_SABAORI2_N, move_SABAORI2_Y                                          # 706
    .4byte  move_SABAORI_N, move_SABAORI_Y, move_SAN_TA_B_00                                        # 709
    .4byte  move_SAN_TA_B_01, move_SARAH_TRK_032, move_SARA_FACNEK_NA                               # 712
    .4byte  move_SARA_FACNEK_YA, move_SARHA_LYK_NA, move_SARHA_LYK_YA                               # 715
    .4byte  move_SARHA_RYK_NA, move_SARHA_RYK_YA, move_SAR_TA_FROLL                                 # 718
    .4byte  move_SA_DOWN_B, move_SA_DOWN_BR, move_SA_HKI_STP                                        # 721
    .4byte  move_SEK_ABK_026, move_SEK_ABK_026_02, move_SEK_DA_061                                  # 724
    .4byte  move_SEK_JR_042, move_SEK_JR_052, move_SEK_JR_082                                       # 727
    .4byte  move_SEK_JR_082_02, move_SEK_JR_122, move_SEK_SKI_02                                    # 730
    .4byte  move_SFV_LSPIN_KICK, move_SFV_ROT_UPPER, move_SFV_SY_LSPIKI                             # 733
    .4byte  move_SFV_TA_STRAIGHT, move_SHOL_WAL_N, move_SHOL_WAL_Y                                  # 736
    .4byte  move_SHUN_OUT_SAKA_TSU, move_SIDE_ROLL_PAI, move_SJU_LOW_SKI                            # 739
    .4byte  move_SJU_MID_KICK, move_SJU_PKY_BOAD, move_SJU_PU_00                                    # 742
    .4byte  move_SJU_PU_01, move_SJU_PU_DH, move_SJU_PU_SH                                          # 745
    .4byte  move_SKATE_KI_00, move_SKATE_KI_01, move_SKI_URA_01                                     # 748
    .4byte  move_SLIDING_00, move_SORI_COMBO_N, move_SORI_COMBO_Y                                   # 751
    .4byte  move_SRR_DOWN, move_SRR_DOWN_R, move_ST_BAHN_UPPER                                      # 754
    .4byte  move_ST_DRAGON, move_ST_DRAGON_X2, move_ST_DSKI_01                                      # 757
    .4byte  move_ST_HIZA_KI, move_ST_HIZA_KI_B, move_ST_KI_01                                       # 760
    .4byte  move_ST_KI_03, move_ST_KI_07, move_ST_KI_HI                                             # 763
    .4byte  move_ST_PU_05_M_VF3, move_ST_REN_UPPER, move_ST_SYORYU                                  # 766
    .4byte  move_ST_SYORYU_B, move_ST_TUUTEN_PU, move_ST_UMA_KICK                                   # 769
    .4byte  move_ST_UPPER_HNY, move_ST_UPPER_JAP, move_ST_UPPER_TKO                                 # 772
    .4byte  move_SUI_DFP_073_02, move_SUI_DFP_073_03, move_SUI_DRK_012_01                           # 775
    .4byte  move_SUI_DRP_092_00, move_SUI_DRP_092_01, move_SUI_ZZZZ                                 # 778
    .4byte  move_SUI_ZZZZ_MKIP_00, move_SUI_ZZZZ_MKI_00, move_SUKUI_N                               # 781
    .4byte  move_SUKUI_Y, move_SUKU_NAGE, move_SUKU_YARARE                                          # 784
    .4byte  move_SUPER_FUKKU, move_SUPER_STRAIGHT, move_SUPPER_DOWN                                 # 787
    .4byte  move_SUR_NG_N, move_SUR_NG_Y, move_SUR_OLI_N                                            # 790
    .4byte  move_SUR_OLI_Y, move_SUSO_DKKI, move_SUSO_KI_00_C_12                                    # 793
    .4byte  move_SUSO_KI_00_C_TSU, move_SUSO_KI_01_C_VF3, move_SUSO_KI_02_C_12                      # 796
    .4byte  move_SUSO_KI_02_C_TSU, move_SUSO_KI_03_C_VF3S, move_SUSO_KI_04_12                       # 799
    .4byte  move_SUSO_KI_05, move_SY_BRANKA_KICK, move_SY_BRANKA_KICK_L                             # 802
    .4byte  move_SY_CAT_PUNCH, move_SY_CKI_HIGH02, move_SY_CKI_HIGH03                               # 805
    .4byte  move_SY_CKI_LOW, move_SY_CKI_LOW02, move_SY_CKI_LOW03                                   # 808
    .4byte  move_SY_CKI_MID, move_SY_CKI_PUNCH, move_SY_DSKI_00                                     # 811
    .4byte  move_SY_DSKI_01, move_SY_DSKI_02, move_SY_DSKI_PU                                       # 814
    .4byte  move_SY_JANE_KICK_X2, move_SY_KI_BM, move_SY_KI_LOW                                     # 817
    .4byte  move_SY_KI_MDKI, move_SY_KI_MDKIR, move_SY_KI_SYO_L                                     # 820
    .4byte  move_SY_PU_JAP, move_SY_PU_JINGI, move_SY_PU_SYO_L_2                                    # 823
    .4byte  move_SY_RKI00, move_SY_RKI_00, move_SY_RPU                                              # 826
    .4byte  move_SY_SKI_GRA, move_SY_SKI_GRA02, move_SY_SKI_GRA03                                   # 829
    .4byte  move_SY_SKI_LOW, move_SY_SKI_LOW_S, move_SY_SKI_MISS                                    # 832
    .4byte  move_SY_SKI_URA_L, move_SY_SKI_VLOW, move_SY_SLIDING_DK                                 # 835
    .4byte  move_SY_SYA_NA_WA, move_SY_SYA_YA_WA, move_SY_YR_BK_CH_M                                # 838
    .4byte  move_SY_YR_BK_CH_U, move_S_TACKLE_NP, move_S_TACKLE_NP_D_NA                             # 841
    .4byte  move_S_TACKLE_NP_D_YA, move_TACKLE_N, move_TAIOTOSHI_N                                  # 844
    .4byte  move_TAIOTOSHI_Y, move_TA_2PUKI_00, move_TA_2PU_HNY                                     # 847
    .4byte  move_TA_3PUKI_00, move_TA_3PU_HNY, move_TA_BACK_NACKLE                                  # 850
    .4byte  move_TA_BAHN_HIJI, move_TA_BAHN_HIJI2, move_TA_BAHN_HIJI22                              # 853
    .4byte  move_TA_BAHN_KI, move_TA_BAHN_KI_L, move_TA_BAHN_LKI                                    # 856
    .4byte  move_TA_BAHN_MKI, move_TA_BAHN_NHIJI, move_TA_BAHN_PACHIKI                              # 859
    .4byte  move_TA_BAHN_UPPER, move_TA_BB_HATAKI, move_TA_BINTA                                    # 862
    .4byte  move_TA_BRK_KICK, move_TA_BROLL, move_TA_CAT_KICK                                       # 865
    .4byte  move_TA_CHOP_HIP, move_TA_CHOP_PUNCH, move_TA_CHU_KI_SKI                                # 868
    .4byte  move_TA_CH_UPPER, move_TA_CPU_M00, move_TA_CPU_M01                                      # 871
    .4byte  move_TA_CPU_M02, move_TA_DOWN_05, move_TA_DOWN_B                                        # 874
    .4byte  move_TA_DOWN_BASE, move_TA_DOWN_B_R, move_TA_DOWN_B_SY                                  # 877
    .4byte  move_TA_DOWN_B_SY_R, move_TA_DOWN_B_TEST, move_TA_DOWN_SY_LSKI                          # 880
    .4byte  move_TA_DOWN_SY_RSKI, move_TA_DOWN_WALL_BNR, move_TA_DOWN_WALL_TST_B                    # 883
    .4byte  move_TA_DOWN_W_TST_B_MN, move_TA_DRAGON_KICK, move_TA_DSKI_00                           # 886
    .4byte  move_TA_DSKI_01, move_TA_DSKI_02, move_TA_ELB_STAMP                                     # 889
    .4byte  move_TA_GAT_HIJI, move_TA_GMOUKO, move_TA_GUITAR_SAB                                    # 892
    .4byte  move_TA_GUITAR_UP, move_TA_GUI_UPPER, move_TA_GUS_HIZA                                  # 895
    .4byte  move_TA_GUS_SKICK, move_TA_GUX_HIJI, move_TA_GUX_HIP                                    # 898
    .4byte  move_TA_GUX_HIZA, move_TA_GUX_MDKI, move_TA_GUX_SKICK                                   # 901
    .4byte  move_TA_GUX_STRAIGHT, move_TA_GU_BINTA, move_TA_GU_HIJI                                 # 904
    .4byte  move_TA_GU_HIP, move_TA_GU_HIZA, move_TA_GU_MDKI                                        # 907
    .4byte  move_TA_GU_SKICK, move_TA_GU_SRR01, move_TA_GU_SRR02                                    # 910
    .4byte  move_TA_GU_SRR03, move_TA_GU_STRAIGHT, move_TA_GU_UPPER                                 # 913
    .4byte  move_TA_HADOU_JAP, move_TA_HATAKI, move_TA_HIJI22_JAP                                   # 916
    .4byte  move_TA_HIJI2_JAP, move_TA_HIJI_HIZA_00, move_TA_HIJI_JAP                               # 919
    .4byte  move_TA_HIJI_JYAI, move_TA_HIJI_L2, move_TA_HIJI_LL                                     # 922
    .4byte  move_TA_HIJI_PU, move_TA_HIKI_TRKI, move_TA_HIP_ATTACK                                  # 925
    .4byte  move_TA_HIP_ATTACKX, move_TA_JUMP, move_TA_JUMP_NEW                                     # 928
    .4byte  move_TA_JUMP_S, move_TA_JU_KI_S_00, move_TA_KAKATO_BM                                   # 931
    .4byte  move_TA_KI_BROLL, move_TA_KI_CHU_MID, move_TA_KI_HIZA_L                                 # 934
    .4byte  move_TA_KI_HIZA_RUN, move_TA_KI_IAI_L, move_TA_KI_JAP                                   # 937
    .4byte  move_TA_KI_JAP_L, move_TA_KI_KAKATO, move_TA_KI_KAKATO_B                                # 940
    .4byte  move_TA_KI_LOW_03, move_TA_KI_LOW_HI, move_TA_KI_MID                                    # 943
    .4byte  move_TA_KI_MID_MDKI, move_TA_KI_MID_RUN, move_TA_KI_ROLL_RUN                            # 946
    .4byte  move_TA_KI_SYO_L, move_TA_KI_SYO_L2, move_TA_KI_SYO_LL                                  # 949
    .4byte  move_TA_KI_SYO_LL2, move_TA_KI_SYO_MID, move_TA_KI_UPKI                                 # 952
    .4byte  move_TA_KI_UPPER, move_TA_KSM_SJKI, move_TA_LRB                                         # 955
    .4byte  move_TA_LRF, move_TA_L_BBLOW, move_TA_L_STRAIGHT                                        # 958
    .4byte  move_TA_L_UPPER, move_TA_L_UPPER01, move_TA_MHKI_KI                                     # 961
    .4byte  move_TA_MKI_JAP, move_TA_NEK_NA_WA, move_TA_NEK_YA_WA                                   # 964
    .4byte  move_TA_NG_IP_N, move_TA_NG_IP_Y, move_TA_NIGE_HIJI                                     # 967
    .4byte  move_TA_PACHIKI, move_TA_PKY_KICK_L, move_TA_PKY_KICK_LL                                # 970
    .4byte  move_TA_PKY_PPK, move_TA_PKY_PU00, move_TA_PKY_PU01                                     # 973
    .4byte  move_TA_PKY_PU02, move_TA_PKY_UPPER, move_TA_PKY_UPPER_HIKI                             # 976
    .4byte  move_TA_PKY_UPPER_MDKI, move_TA_PUKI_01, move_TA_PUKI_01_00                             # 979
    .4byte  move_TA_PUNCH_00, move_TA_PUNCH_01, move_TA_PUNCH_02                                    # 982
    .4byte  move_TA_PUNCH_G11, move_TA_PUNCH_G12, move_TA_PUNCH_GRE1                                # 985
    .4byte  move_TA_PUNCH_GRE2, move_TA_PUNCH_J00, move_TA_PUNCH_J01                                # 988
    .4byte  move_TA_PUNCH_J02, move_TA_PU_BODY, move_TA_PU_BODY_03                                  # 991
    .4byte  move_TA_PU_TKO_00, move_TA_PU_TKO_01, move_TA_PU_TKO_02                                 # 994
    .4byte  move_TA_PU_USKI, move_TA_RENTA_KICK, move_TA_REN_MKI_HKI                                # 997
    .4byte  move_TA_REN_PU01, move_TA_REN_PU02, move_TA_REN_UPPER                                   # 1000
    .4byte  move_TA_ROBO_PU00, move_TA_ROBO_PU01, move_TA_ROBO_PU02                                 # 1003
    .4byte  move_TA_ROLL_FJ_R2, move_TA_ROLL_NERI, move_TA_ROT_R                                    # 1006
    .4byte  move_TA_RPU00, move_TA_RPU_12RU, move_TA_SAN_KI                                         # 1009
    .4byte  move_TA_SAN_KI_L, move_TA_SAN_PUKI, move_TA_SASO_KI                                     # 1012
    .4byte  move_TA_SBA_TATE, move_TA_SBA_TUKI, move_TA_SBA_TUKI_H                                  # 1015
    .4byte  move_TA_SBA_UPPER_C, move_TA_SBA_YOKO, move_TA_SB_NAGE_WA                               # 1018
    .4byte  move_TA_SB_YARARE_WA, move_TA_SIDE_KI_PU, move_TA_SIDE_KI_PU01                          # 1021
    .4byte  move_TA_SKI_00, move_TA_SKI_FAST_00, move_TA_SKI_FAST_01                                # 1024
    .4byte  move_TA_SKI_FAST_02, move_TA_SKI_HI2_DK, move_TA_SKI_HIGH                               # 1027
    .4byte  move_TA_SKI_HI_BM2, move_TA_SKI_HI_DK, move_TA_SKI_MID                                  # 1030
    .4byte  move_TA_SKI_MID_BM, move_TA_SKI_MID_BM2, move_TA_SKI_MID_DK                             # 1033
    .4byte  move_TA_SKI_URA, move_TA_SKI_URA_L, move_TA_SKI_URA_MIR                                 # 1036
    .4byte  move_TA_SPU_DK2, move_TA_SPU_DK2_02, move_TA_SPU_DK2_03                                 # 1039
    .4byte  move_TA_SUSO_DKKI, move_TA_SUSO_KI, move_TA_SYORYU_HNY                                  # 1042
    .4byte  move_TA_S_DOWN_B, move_TA_TURN_LPU, move_TA_TURN_LPU_BM                                 # 1045
    .4byte  move_TA_TURN_LPU_LOW, move_TA_TUUTEN_PU, move_TA_UPPER                                  # 1048
    .4byte  move_TA_UPPER_HEI1, move_TA_UPPER_HEI2, move_TA_UPPER_HIP                               # 1051
    .4byte  move_TA_UPPER_HNY, move_TA_UPPER_JAP, move_TA_UPPER_TKO                                 # 1054
    .4byte  move_TA_UP_KICK, move_TA_UP_KICK02, move_TA_USKI_00                                     # 1057
    .4byte  move_TEKITOU_N, move_TEKITOU_Y, move_TEK_TFK_352                                        # 1060
    .4byte  move_TEK_TFK_392_01, move_TEK_TFK_392_02, move_TEK_TFK_392_03                           # 1063
    .4byte  move_TEK_TFK_393_01, move_TEK_TFK_393_02, move_TEK_TFK_393_03                           # 1066
    .4byte  move_TEK_TFK_WKI, move_TENAG_N, move_TENAG_Y                                            # 1069
    .4byte  move_TEST_PAR_L, move_TEST_PAR_R, move_TETSUZAN                                         # 1072
    .4byte  move_TETSUZAN_B, move_THFB_N, move_THFB_Y                                               # 1075
    .4byte  move_THFL_1, move_THFL_1Y, move_TIGERS_N                                                # 1078
    .4byte  move_TIGERS_SY_N, move_TIGERS_SY_Y, move_TIGERS_Y                                       # 1081
    .4byte  move_TKI_SKI, move_TOE_KI_KI, move_TOE_KI_SASO_KI                                       # 1084
    .4byte  move_TOE_SUSO_KI, move_TOMOENA_N, move_TOMOENA_Y                                        # 1087
    .4byte  move_TOMOE_01_N, move_TOMOE_01_SK_N, move_TOMOE_01_SK_Y                                 # 1090
    .4byte  move_TOMOE_01_Y, move_TOM_FB_N, move_TOM_FB_SK_N                                        # 1093
    .4byte  move_TOM_FB_SK_Y, move_TOM_FB_Y, move_TOM_NAGE2_N                                       # 1096
    .4byte  move_TOM_NAGE2_Y, move_TOM_NAGE_N, move_TOM_NAGE_Y                                      # 1099
    .4byte  move_TOM_NSTART, move_TOU_SJU_PU_01, move_TOU_TA_KI_LOW                                 # 1102
    .4byte  move_TOU_TA_PU_01_SY, move_TOU_TBP_012_01, move_TOU_TBP_012_02                          # 1105
    .4byte  move_TOU_TFE_012_VF3, move_TOU_TFE_012_VF3_02, move_TOU_TFK_212_01                      # 1108
    .4byte  move_TOU_TFK_212_02, move_TOU_TFK_222, move_TOU_TP_241                                  # 1111
    .4byte  move_TOU_TP_351_01, move_TOU_TP_561, move_TOU_TP_D_NA                                   # 1114
    .4byte  move_TOU_TP_D_SK_NA, move_TOU_TP_D_SK_YA, move_TOU_TP_D_YA                              # 1117
    .4byte  move_TO_GU_SY_TA, move_TO_GU_TA, move_TO_GU_TA_EN                                       # 1120
    .4byte  move_TO_GU_TA_ST, move_TO_GU_TA_SY, move_TO_SY_TA                                       # 1123
    .4byte  move_TO_SY_TA_WALKBS, move_TO_SY_TA_WALKFS, move_TO_TA_B_00                             # 1126
    .4byte  move_TO_TA_B_01, move_TO_TA_F_00, move_TO_TA_F_01                                       # 1129
    .4byte  move_TO_TA_KAMAE, move_TO_TA_SY, move_TO_TA_SY_WALKBS                                   # 1132
    .4byte  move_TO_TA_SY_WALKFS, move_TO_TA_WALKBS, move_TO_TA_WALKF                               # 1135
    .4byte  move_TO_TA_WALKFS, move_TSST_N, move_TSST_Y                                             # 1138
    .4byte  move_TS_DSKI_01, move_TS_PU_DSKI, move_TS_PU_SYO_L_VF3                                  # 1141
    .4byte  move_TU_YR_BK_JO_M, move_TU_YR_BK_JO_U, move_WAL_ELB_N                                  # 1144
    .4byte  move_WAL_ELB_Y, move_WLF_DA_021, move_WLF_DA_023                                        # 1147
    .4byte  move_WLF_ER_322_MIS_NN, move_WLF_ER_322_NN, move_WLF_WB_041                             # 1150
    .4byte  move_WLF_WFK_061_VF3, move_WLF_WFP_021, move_YOKE_SFV_L                                 # 1153
    .4byte  move_YOKE_SFV_R, move_UKEMI_BROLL, move_UKEMI_GROUND_R                                  # 1156
    .4byte  move_TA_FUKKU_HI, move_TA_FUKKU_MID, move_TA_MID_STRAIGHT                               # 1159
    .4byte  move_MDSTR_DBKICK00, move_MDSTR_DBKICK01, move_MDSTR_DBKICK_LOW                         # 1162
    .4byte  move_MDSTR_DBKICK_MID, move_DW_KAMAE_R, move_MDSTR_DBKICK3                              # 1165
    .4byte  move_TA_YA_UP01, move_TA_YA_UP01, move_TS_YA_MID00                                      # 1168
    .4byte  move_TA_HIKI_R, move_TA_HIKI01_R, move_TA_YA_UP00L                                      # 1171
    .4byte  move_TA_DOWN_BETA_R, move_RISE_SY_BR, move_RISE_SY_FR                                   # 1174
    .4byte  move_TA_HEAD_ATTACK, move_TA_HEAD_DUPPER, move_TA_UPPER_FV2                             # 1177
    .4byte  move_TA_USKI_PU, move_SY_PU_HIJI, move_TA_DOWN_BETA                                     # 1180
    .4byte  move_TA_CHANGE_LR, move_TA_SLOW_SPIKI_MID, move_TS_YA_LEG00                             # 1183
    .4byte  move_TA_CH_UP_KICK, move_TA_CH_ROT, move_TA_BACK_KICK_HNY                               # 1186
    .4byte  move_SEXY_BLONCO_KI, move_VOLCANO_EXP_NA, move_VOLCANO_EXP_YA                           # 1189
    .4byte  move_SEXY_CON2, move_SEXY_BRONCO_SP_NA, move_SEXY_BRONCO_SP_YA                          # 1192
    .4byte  move_SINKU_NAGE, move_SINKU_YARARE, move_TA_DOWN_LOW_R                                  # 1195
    .4byte  move_TA_DSKI_02D, move_TA_DOWN_LOW_L, move_TA_CHOP_UPPER                                # 1198
    .4byte  move_TA_CHUP_STR, move_RSKI_KAKATO, move_RUPPER_00                                      # 1201
    .4byte  move_TA_FN_KICK, move_TA_FN_KICK_FAST, move_TA_FNK_BRKICK                               # 1204
    .4byte  move_TA_FNK_LSKI, move_RISE_BACK_FR, move_RISE_BACK_BR                                  # 1207
    .4byte  move_RISE_FRONT_FR, move_RISE_FRONT_BR, move_RISE_RIGHT_FR                              # 1210
    .4byte  move_RISE_RIGHT_BR, move_RISE_LEFT_FR, move_RISE_LEFT_BR                                # 1213
    .4byte  move_RISE_LEFT_FR, move_RISE_RIGHT_FR, move_TS_SLANT_R                                  # 1216
    .4byte  move_TA_KICK00_GRA, move_TA_KICK01_GRA, move_TA_KICK02_GRA                              # 1219
    .4byte  move_TKO_FURI_N, move_TKO_FURI_Y, move_TA_TOR_PUNCH                                     # 1222
    .4byte  move_TA_TOR_PUNCH_FAST, move_TA_JUMP_SAN, move_SY_SKI_TA_KI                             # 1225
    .4byte  move_HANY_SY_KAMAE, move_HANY_SY_PUNCH, move_TA_KI_MKI_GRA                              # 1228
    .4byte  move_HKIMKI_HIKI, move_SY_CAT_PUNCH_X2, move_SY_CAT_PUNCH_X3                            # 1231
    .4byte  move_RAX_FRI_Y, move_PKY_FRI_Y, move_TA_DOWN_YORO                                       # 1234
    .4byte  move_TA_DOWN_BETA_A, move_DASH_HI_KICK, move_LSPKI_HIKNEE                               # 1237
    .4byte  move_DHK_KKT, move_TA_PP_JANE, move_TA_PP_BBLOW                                         # 1240
    .4byte  move_TA_BBLOW_STR, move_TA_BBLOW_STR_FAST, move_SY_KI_TA_SKI                            # 1243
    .4byte  move_TA_BB_HATAKI_X2, move_SY_CPX2_MID, move_TA_ROLL_NERI_S                             # 1246
    .4byte  move_TA_ROLL_NERI_X2, move_TA_PKY_PPKK, move_TA_PKY_PU_BOAD                             # 1249
    .4byte  move_TA_STRAIGHT_MID, move_ROLL_CAT_UPPER, move_CPX2_ROLL_UPPER                         # 1252
    .4byte  move_CPX2_ROLL_LOW, move_HIJI_PU02, move_TA_RAX_3KI                                     # 1255
    .4byte  move_YT_RSTRAIGHT_MID, move_YT_RKICK_MID, move_TA_SUPER_UPPER                           # 1258
    .4byte  move_PKY_MPU, move_PKY_MPU_X2, move_PKY_MPU_X3                                          # 1261
    .4byte  move_PKY_MPU_UPPER, move_YA_MID_R, move_YA_MID_R                                        # 1264
    .4byte  move_TA_JUMP_SAN2, move_PKY_YOKE_MPU_X3, move_TA_YA_UP01                                # 1267
    .4byte  move_TA_YA_UP01, move_TA_YA_UP01, move_TA_ROLL_KI_GRA                                   # 1270
    .4byte  move_TA_ROLL_KI_GRA, move_ROLL_KI_SUSO_KI, move_SUSO_DKKI_AFTER                         # 1273
    .4byte  move_SPIN_KAKATO, move_SPIN_KAKATO_DAT, move_GRACE_KKK                                  # 1276
    .4byte  move_GRA_KICK02_SHELL, move_TA_KICK01B_GRA, move_TOE_KI_KAKATO                          # 1279
    .4byte  move_KAKATO_HIKI, move_KKT_HIKI_KKT, move_USKI_TOE_KI                                   # 1282
    .4byte  move_PKY_PP_TOE, move_PKY_PP_TOE_HIKI, move_AIR_KAKATO                                  # 1285
    .4byte  move_SJU_SPIN_KAKATO, move_M_YOROKE_CG_R, move_M_YOROKE_CG_RC                           # 1288
    .4byte  move_YA_MID_URA00, move_TA_DSKI_02M, move_HNY_HIP                                       # 1291
    .4byte  move_HNY_HIP_X2, move_HNY_RUN_SYPU, move_BODY_ROBO_PU                                   # 1294
    .4byte  move_HNY_HIKI_MDKI, move_BAN_FURI_Y2, move_ROT_SYKI                                     # 1297
    .4byte  move_TAKAHASI_KICK, move_MSKI_MID_PUNCH, move_CAP_ZENCHUU                               # 1300
    .4byte  move_CAP_ZENCHUU, move_AIRZ_NAGE_MISS, move_KAKATO_ROLL_KICK                            # 1303
    .4byte  move_CAP_KAMAE_SAN, move_TA_KAKATO_GRA, move_YA_LOW_URA00                               # 1306
    .4byte  move_CATCH_NA, move_CATCH_YA, move_CATCH_BK_YA                                          # 1309
    .4byte  move_CATCH_BK_NA, move_CATCH_FF_NA, move_CATCH_FF_YA                                    # 1312
    .4byte  move_CATCH_KAMAE_YA, move_CATCH_KAMAE_NA, move_CATCH_L_NA                               # 1315
    .4byte  move_CATCH_L_YA, move_CATCH_R_YA, move_CATCH_R_NA                                       # 1318
    .4byte  move_CATCH_OFF_NA, move_CATCH_OFF_YA, move_C_SEOI_NA                                    # 1321
    .4byte  move_C_SEOI_YA, move_TA_YA_UP01, move_TA_YA_UP01                                        # 1324
    .4byte  move_GU_SHI_R, move_GU_SHI_R, move_SUPPER_DOWN_R                                        # 1327
    .4byte  move_SUPPER_DOWN_A, move_SUPPER_DOWN_A, move_TA_UP_KICK03                               # 1330
    .4byte  move_GU_SHI_R, move_GUHA_FUT_HI, move_TS_WASI_SKI                                       # 1333
    .4byte  move_WASI_SKI_KOUTEN, move_DASI_SKI_DKICK, move_TA_FNK_KOUTEN                           # 1336
    .4byte  move_ROBOPU_URAPU, move_URAPU_DBPU, move_MSTR_DBK_YOKE                                  # 1339
    .4byte  move_ATTA_GU_Y2, move_HANAGE_Y2, move_HANAGE_S_Y2                                       # 1342
    .4byte  move_TENAG_Y2, move_UKG_FRONT, move_UKG_FRONT_R                                         # 1345
    .4byte  move_UKG_FRONT, move_UKG_FRONT_R, move_UKG_FRONT                                        # 1348
    .4byte  move_UKG_FRONT_R, move_UKG_FRONT, move_UKG_FRONT_R                                      # 1351
    .4byte  move_ATAMA_Y2, move_THFL_1Y2, move_SKI_URAKEN                                           # 1354
    .4byte  move_SKI_URAKEN_HIJI, move_KPH_STRAIGHT, move_ZENCHU_KICK                               # 1357
    .4byte  move_ZENCHU_KICK_AFTER, move_ZENCHU_KICK_AFTER2, move_ZENCHUU_MODORI                    # 1360
    .4byte  move_GRA_BINTA, move_TA_PUNCH_11, move_TA_PUNCH_12                                      # 1363
    .4byte  move_TKO_TA_KI_L, move_GAT_GRA_BINTA, move_YOKE_L30                                     # 1366
    .4byte  move_YOKE_L30, move_GUARD_ALL, move_SLIDING_DOWN                                        # 1369
    .4byte  move_SLIDING_DOWN, move_SFUKKU_CANCEL, move_BAHN_CAN_SYPU                               # 1372
    .4byte  move_BAHN_CAN_MDKI, move_DMY_GU_TA_00, move_CAN_SYORYU                                  # 1375
    .4byte  move_SY_WALK_F01, move_SY_WALK_B01, move_CAN_PP_TOE                                     # 1378
    .4byte  move_CAN_TOE_KICK, move_CAN_PK, move_CAN_KICK                                           # 1381
    .4byte  move_CAN_SY_KI, move_TA_TOR_PUNCH_NML, move_YOKE_UPPER00                                # 1384
    .4byte  move_TA_TOR_PUNCH_LOW, move_YOKE_UPPER_SKI, move_YOKE_UPPER_DSKI                        # 1387
    .4byte  move_DBK_YOKE_LOW, move_DBK_YOKE_MID, move_SY_KI_MDPU00                                 # 1390
    .4byte  move_TS_YKZ_KI, move_BM_TA_PU00, move_BM_TA_PU10                                        # 1393
    .4byte  move_BM_TA_PU11, move_BM_SY_KI, move_BM_SY_KI_KAKATO                                    # 1396
    .4byte  move_BM_SYKI_KKT_BBLOW, move_BM_TA_BBLOW, move_BM_TA_BBSTR                              # 1399
    .4byte  move_DEF_SY_NAGE_N, move_DEF_SY_NAGE_Y, move_HIJI_STR_TKO                               # 1402
    .4byte  move_JNE_KI_MDPU, move_SOKUTEN_KICK, move_SOKUTEN_BROLLKI                               # 1405
    .4byte  move_UKG_DB_FRONT, move_UKG_DB_FRONT_R, move_UKG_DB_FRONT                               # 1408
    .4byte  move_UKG_DB_FRONT_R, move_UKG_DB_RIGHT, move_UKG_DB_RIGHT_R                             # 1411
    .4byte  move_UKG_DB_RIGHT, move_UKG_DB_RIGHT_R, move_YT_DOWN_L                                  # 1414
    .4byte  move_YT_DOWN_R, move_TA_KICK02N_GRA, move_BM_SYK_KPP                                    # 1417
    .4byte  move_BM_SYK_KPP6K, move_BM_SYK_KPP6KP, move_BM_SYK_KPP6KP6P                             # 1420
    .4byte  move_BM_SYK_KPP6KP6PP, move_URAHIJI_MID00, move_UHIJI_STRAIGHT                          # 1423
    .4byte  move_TA_DOWN_BETA2, move_MR_TOR_PUNCH, move_MR_TOR_PUNCH_NML                            # 1426
    .4byte  move_MR_TOR_PUNCH_FAST, move_MR_TOR_PUNCH_LOW, move_BAHN_KATA00                         # 1429
    .4byte  move_PKY_YMPU_LSKI, move_GA_START60, move_GA_BINTA_HNY                                  # 1432
    .4byte  move_GA_BINTA_GRA, move_GA_UPPER, move_GA_STRAIGHT                                      # 1435
    .4byte  move_GA_HIZA_MID, move_GA_HATAKI, move_GA_YT_MPU                                        # 1438
    .4byte  move_GA_HIJI, move_KICK_TKO_01, move_GA_URAKEN_MID                                      # 1441
    .4byte  move_GA_SKICK, move_UKEMI_GROUND_L, move_GA_URAKEN_HIJI                                 # 1444
    .4byte  move_GA_SKI_LOW, move_UKEMI_GROUND_B, move_HIKI_MDKI01                                  # 1447
    .4byte  move_UKEMI_GROUND_F, move_JNE_BB_UPPER, move_UKEMI_GROUND_FR                            # 1450
    .4byte  move_UKEMI_GROUND_BR, move_UKEMI_GROUND_LR, move_UKEMI_GROUND_RR                        # 1453
    .4byte  move_JUL_SKI_LOW, move_JUL_SKI_MID, move_GA_START40                                     # 1456
    .4byte  move_JU_KA_UP1, move_KABE_JUMP, move_HIJI_DE_UPPER                                      # 1459
    .4byte  move_PNUT_CRASH_N, move_DIVERS_SUPLEX_N, move_FACE_S_N                                  # 1462
    .4byte  move_G_SUIHE_N, move_WHIP_N, move_KO_BU_SHI_Y                                           # 1465
    .4byte  move_KO_BU_SHI_N, move_FACE_S_Y, move_G_SUIHE_Y                                         # 1468
    .4byte  move_WHIP_Y, move_DIVERS_SUPLEX_Y, move_PNUT_CRASH_Y                                    # 1471
    .4byte  move_WIND_BRK_N, move_FWALL_DDT_N, move_SAKA_HIZA_N                                     # 1474
    .4byte  move_J_BRAIN_N, move_V_BRAIN_N, move_BWALL_FACE_N                                       # 1477
    .4byte  move_SAKA_HIZA_Y, move_J_BRAIN_Y, move_V_BRAIN_Y                                        # 1480
    .4byte  move_BWALL_FACE_Y, move_WIND_BRK_Y, move_FWALL_DDT_Y                                    # 1483
    .4byte  move_GRA_TA_SY_FV2, move_SUN_TA_SY_FV2, move_RAX_TA_SY_FV2                              # 1486
    .4byte  move_PYK_TA_SY_FV2, move_RENT_START, move_SIBA_START                                    # 1489
    .4byte  move_HUN_AD, move_FP_DE, move_TECNO_TA_SY_FV2                                           # 1492
    .4byte  move_JANE_TA_SY_FV2, move_TOKIO_TA_SY_FV2, move_UBAN_WIN                                # 1495
    .4byte  move_PICKY_TA_KAMAE_01, move_TOKIO_TA_KAMAE_01, move_W_POSE_CAP_04R                     # 1498
    .4byte  move_RAX_GU_TA_ST_FV2, move_MAHLER_TA_SY_FV2, move_TOKIO_GU_TA_ST_FV2                   # 1501
    .4byte  move_PYK_GU_TA_ST_FV2, move_LAU_WIN_242_VF3, move_SUN_GU_TA_ST_FV2                      # 1504
    .4byte  move_W_POSE_PAI_N01, move_TECHNO_GU_SY_TA_FV2, move_PKY_KATI1_N                         # 1507
    .4byte  move_PKY_KATI3_N, move_PKY_KATI4_N, move_SUN_GU_TA_EN_FV2                               # 1510
    .4byte  move_TOKIO_GU_TA_EN_FV2, move_PYK_GU_TA_EN_FV2, move_AK_TA_KAMAE_FV2                    # 1513
    .4byte  move_RAX_TA_KAMAE_01, move_RAX_GU_TA_EN_FV2, move_W_POSE_06_VF3                         # 1516
    .4byte  move_SIBA_WIN_01, move_TOM_NAGE2_04_Y, move_TOM_NAGE2_05_Y                              # 1519
    .4byte  move_TOM_NAGE2_02_Y, move_TOM_NAGE2_03_Y, move_PYK_SY_TA_FV2                            # 1522
    .4byte  move_RAX_SY_TA_FV2, move_SUN_SY_TA_FV2, move_HUN_WIN_01                                 # 1525
    .4byte  move_GRA_SY_TA_FV2, move_FP_GIRL, move_SIBA_WIN_02                                      # 1528
    .4byte  move_DOM_WIN_021, move_JANE_GU_TA_ST_FV2, move_JANE_GU_TA_EN_FV2                        # 1531
    .4byte  move_TOM_NAGE_02_Y, move_TOM_FB_02_Y, move_TOM_FB_03_Y                                  # 1534
    .4byte  move_TOM_FB_04_Y, move_GRACE_TA_KAMAE_01, move_HUN_WIN_03                               # 1537
    .4byte  move_TECNO_SY_TA_FV2, move_SANMAN_TA_KAMAE_01, move_JANE_SY_TA_FV2                      # 1540
    .4byte  move_TOKIO_SY_TA_FV2, move_JANE_TA_KAMAE_01, move_RENT_WIN_02                           # 1543
    .4byte  move_TO_WP_01, move_TOM_NAGE_02_N, move_TOM_FB_02_N                                     # 1546
    .4byte  move_TOM_FB_03_N, move_TOM_FB_04_N, move_SANM_WIN1                                      # 1549
    .4byte  move_DOM_WIN_03, move_GRE_KATI1, move_RAX_KATI1                                         # 1552
    .4byte  move_VIC_POSE_00_VF3, move_UBAN_APPEAR, move_TECHNO_GU_TA_EN_FV2                        # 1555
    .4byte  move_TOM_NAGE2_04_N, move_TOM_NAGE2_05_N, move_TOM_NAGE2_02_N                           # 1558
    .4byte  move_TOM_NAGE2_03_N, move_RAX_KATI2, move_GRACE_GU_TA_ST_FV2                            # 1561
    .4byte  move_SANM_WIN3, move_RENT_WIN_01, move_BM_WIN02                                         # 1564
    .4byte  move_TO_WP_02, move_TECHNO_GU_TA_SY_FV2, move_GRACE_GU_TA_EN_FV2                        # 1567
    .4byte  move_DOM_WIN_01, move_MAHLER_TA_KAMAE_01, move_W_POSE_CAP_04R                           # 1570
    .4byte  move_TECHNO_GU_TA_FV2, move_GRE_KATI3, move_RAX_KATI3                                   # 1573
    .4byte  move_TECHNO_TA_KAMAE_01, move_W_POSE_15_VF3, move_MAHLER_SY_TA_FV2                      # 1576
    .4byte  move_SANM_WIN2, move_FP_GRA, move_FP_RAX                                                # 1579
    .4byte  move_FP_TKO, move_FP_SAN, move_FP_JAN                                                   # 1582
    .4byte  move_FP_HNY, move_FP_PKY, move_TA_PUNCH_14                                              # 1585
    .4byte  move_PU_SY_SKI, move_TA_PUNCH_13, move_PU_SY_SKI                                        # 1588
    .4byte  move_BAN_TA_GUARD, move_BAN_TA_GUARD_F, move_BAN_TA_GUARD_B                             # 1591
    .4byte  move_LP00, move_RUN_SPIN_KICK, move_DOWN_HEAD                                           # 1594
    .4byte  move_MYO_PANDE_NERYOCHAGI, move_L_HOOK2UPPER, move_SLIP_ELBO_ELBO_DP                    # 1597
    .4byte  move_REV_HP, move_NIGE_KERI, move_KUBI_K01                                              # 1600
    .4byte  move_DOWN_LK, move_LOWKICK, move_MAWA_HK                                                # 1603
    .4byte  move_MAWA_MK, move_MAWA_LK, move_KUBI_K02                                               # 1606
    .4byte  move_RUN_BREAK, move_TOAKICK, move_REV_HK02                                             # 1609
    .4byte  move_SOKU_K, move_REV_MK02, move_REV_LK02                                               # 1612
    .4byte  move_KNEELKICK, move_DOWN_LK02, move_RUN_SHOULDER                                       # 1615
    .4byte  move_LOW_HIKICK, move_DOWN_ELBO, move_SLIP_ELBO                                         # 1618
    .4byte  move_B_HIZA_04_Y, move_SAN_PP, move_B_HIZA_04_N                                         # 1621
    .4byte  move_SAN_PPP, move_TA_SY_JUP, move_LOW_JAB_A                                            # 1624
    .4byte  move_L_HOOK, move_LOW_JAB_B, move_REV_HK                                                # 1627
    .4byte  move_REV_LK, move_REV_MK, move_LP00                                                     # 1630
    .4byte  move_FLIP_HK, move_FLIP_MK, move_SLIP_ELBO_ELBO                                         # 1633
    .4byte  move_HANY_GU_SY, move_HANY_GU_SY_ST, move_HANY_GU_SY_EN                                 # 1636
    .4byte  move_HNY_GU_TA_WALKF, move_HNY_GU_TA_WALKB, move_BUKI_TRANS                             # 1639
    .4byte  move_TOKIO_OPEN_POSE_C, move_SAN_OPEN_POSE_A, move_RAX_OPEN_POSE_B                      # 1642
    .4byte  move_JANE_OPEN_POSE_C, move_JANE_OPEN_POSE_A, move_BM_BB_UPPER                          # 1645
    .4byte  move_RUN_TWO2, move_SCREW_HEAD, move_NERYO_SUIK                                         # 1648
    .4byte  move_MRK2_FAST, move_NERYO_SUIK_HIK, move_NAGU_NAGU_NAGU                                # 1651
    .4byte  move_NAGU, move_NERYO_SUIK_HIK_MIK, move_NERYO_SUIK_HIK_HIK                             # 1654
    .4byte  move_AERIAL_K_LK2, move_BARRY_KICK, move_NAGU_NAGU                                      # 1657
    .4byte  move_TOE_TOE, move_RABIT_KNEE, move_CAMEL_04_N                                          # 1660
    .4byte  move_RABIT_KNEE_AERIAL_K, move_DEATH_F_04_N, move_RABIT_KNEE_AK                         # 1663
    .4byte  move_AERIAL_K_LK, move_DEATH_F_04_Y, move_CAMEL_04_Y                                    # 1666
    .4byte  move_MESURE_REAGUE_KAKATO2, move_GA_LOW_SPKI, move_KU_SUKUI_Y                           # 1669
    .4byte  move_KU_HANAGE_N, move_KU_ARM_BREAK_N, move_KU_HIZAW_Y                                  # 1672
    .4byte  move_KU_HANAGE_S_Y, move_KU_HIZAKERI_Y, move_KU_DROP_WAL_N                              # 1675
    .4byte  move_KU_DOSUN_Y, move_KU_HIZAKERI_Y, move_KU_HANAGE_Y2                                  # 1678
    .4byte  move_KU_TAIOTOSHI_N, move_KU_HIZAKERI_Y, move_KU_MOFL_N                                 # 1681
    .4byte  move_KU_HIZAKERI_NY, move_KU_LF_N, move_PICKY_OPEN_POSE_A                               # 1684
    .4byte  move_KU_LF_Y, move_HONEY_OPEN_POSE_B, move_KU_HIZAKERI_Y                                # 1687
    .4byte  move_KU_MOFL_Y, move_KU_HIZAKERI_NN, move_KU_ARM_BREAK_Y                                # 1690
    .4byte  move_KU_HIZAW_Y, move_KU_HANAGE_S_Y, move_KU_HIZAKERI_Y                                 # 1693
    .4byte  move_KU_DROP_WAL_N, move_KU_DOSUN_N, move_KU_HIZAKERI_Y                                 # 1696
    .4byte  move_KU_TAIOTOSHI_Y, move_KU_SUKUI_N, move_RENTA_OPEN_POSE_A                            # 1699
    .4byte  move_BAHN_OPEN_POSE_B, move_KU_FUS_JU_N, move_KU_KUGURI_N                               # 1702
    .4byte  move_KU_TA_NG_IP_N, move_GRACE_OPEN_POSE_C, move_KU_CURINCH_Y                           # 1705
    .4byte  move_KU_TOMOENA_Y, move_KU_HIZAW_Y, move_KU_ATTA_GU_Y                                   # 1708
    .4byte  move_KU_ATTA_GU_N, move_TECHNO_OPEN_POSE_B, move_KU_CURINCH_N                           # 1711
    .4byte  move_KU_TOMOENA_N, move_KU_HIZAW_Y, move_MAHLER_OPEN_POSE_C                             # 1714
    .4byte  move_KU_FUS_JU_Y, move_KU_KUGURI_Y, move_KU_TA_NG_IP_Y                                  # 1717
    .4byte  move_BM_OPEN_POSE_A, move_GAS_JINGI, move_GAS_CAT_PUNCH                                 # 1720
    .4byte  move_GAS_LOW_SPKI, move_WALL_BACK3_Y, move_WALL_BACK3_N                                 # 1723
    .4byte  move_SUPERDIVERS_N, move_NAGE_AIR_01_N, move_RUN_PG_START                               # 1726
    .4byte  move_NAGE_AIR_01_Y, move_SUPERDIVERS_Y, move_RUN_START2                                 # 1729
    .4byte  move_SY_NE, move_SCREW_HEAD_FUSE, move_INSIDE_MDL_HI                                    # 1732
    .4byte  move_TAKA_P, move_TOE_TOE_MKMK, move_KUBI_K01_NE                                        # 1735
    .4byte  move_TOE_TOE_MK, move_NE_KUBI_K, move_INSIDE_MDL_HI_LO                                  # 1738
    .4byte  move_TOE_02, move_NE_FWALK, move_NE_BWALK                                               # 1741
    .4byte  move_INSIDE_MDL_HI_KENKEN, move_NE_POSE, move_TKO_GU_WALKB                              # 1744
    .4byte  move_MOROTE, move_TKO_GU_WALKF, move_INSIDE_MIDDLE                                      # 1747
    .4byte  move_TKO_GU_TA, move_LOW_DROP, move_NE_SY                                               # 1750
    .4byte  move_INSIDE_MDL_HI_LO2, move_NE_MK, move_MAWA_LK02                                      # 1753
    .4byte  move_SKO_STRAIGHT, move_KU_TOM_NAGE_N, move_KU_HASE_SYA_Y                               # 1756
    .4byte  move_KU_TENAG_Y, move_KU_PBOM_WAL1_N, move_KU_SUR_NG_N                                  # 1759
    .4byte  move_KU_GMS_N, move_KU_BM_NAGE_Y, move_KU_HIZA_KAKU_Y                                   # 1762
    .4byte  move_KU_PBOM_WAL1_N, move_KU_HIZA_KAKU_N, move_KU_PBOM_WAL1_N                           # 1765
    .4byte  move_KU_GMS_Y, move_KU_BM_NAGE_N, move_KU_PBOM_WAL1_N                                   # 1768
    .4byte  move_KU_SUR_NG_Y, move_KU_TOM_NAGE_Y, move_KU_HASE_SYA_N                                # 1771
    .4byte  move_KU_TENAG_N, move_KU_KABENAGE_Y, move_KU_ATAMA_Y                                    # 1774
    .4byte  move_KU_LUNER_PRESSURE_Y, move_KU_TIGERS_N, move_KU_KABENAGE_Y                          # 1777
    .4byte  move_KU_KUBIORI_Y, move_KU_SABAORI_Y, move_KU_SUR_OLI_Y                                 # 1780
    .4byte  move_KU_THFB_N, move_KU_RAX_FRI_Y, move_KU_BOWL_N                                       # 1783
    .4byte  move_KU_PILE_SY_Y, move_KU_PILE_SY_N, move_KU_KUBIORI_N                                 # 1786
    .4byte  move_KU_SABAORI_N, move_KU_SUR_OLI_N, move_KU_BOWL_Y                                    # 1789
    .4byte  move_KU_KABENAGE_Y, move_KU_KABENAGE_Y, move_KU_ATAMA_N                                 # 1792
    .4byte  move_KU_LUNER_PRESSURE_N, move_KU_TIGERS_Y, move_TOKIO_WIN_POSE_C                       # 1795
    .4byte  move_HONEY_WIN_POSE_B, move_TECHNO_WIN_POSE_B, move_SANMAN_WIN_POSE_A                   # 1798
    .4byte  move_GRACE_WIN_POSE_A, move_BAHN_WIN_POSE_B, move_JANE_WIN_POSE_B                       # 1801
    .4byte  move_RENTA_WIN_POSE_B, move_PICKY_WIN_POSE_B, move_BM_WIN_POSE_A                        # 1804
    .4byte  move_MAHLER_WIN_POSE_B, move_RAX_WIN_POSE_B, move_HIZAKERI2_Y                           # 1807
    .4byte  move_HIZAKERI2_N, move_GAS_GRA_BINTA, move_GAS_GU_MDKI                                  # 1810
    .4byte  move_GAS_GU_STRAIGHT, move_GAS_SUSO_KI, move_GAS_GAT_HIJI                               # 1813
    .4byte  move_GAS_GU_UPPER, move_GAS_GU_HIZA, move_GAS_GU_HIP                                    # 1816
    .4byte  move_GAS_GU_SKICK, move_AK_TA_B_00_R1, move_AK_TA_F_00_R1                               # 1819
    .4byte  move_SANMAN_GU_TA_ST, move_MAHLER_GU_WALKB, move_PICKY_GU_WALKB                         # 1822
    .4byte  move_JANE_GU_TA_EN, move_SANMAN_GU_WALKF, move_PICKY_GU_WALKB                           # 1825
    .4byte  move_JANE_GU_TA_EN, move_JANE_GU_TA_EN, move_GRACE_GU_TA                                # 1828
    .4byte  move_MAHLER_GU_WALKF, move_JANE_GU_TA_EN, move_SANMAN_GU_TA_ST                          # 1831
    .4byte  move_SANMAN_GU_WALKF, move_SANMAN_GU_TA_ST, move_PICKY_GU_WALKB                         # 1834
    .4byte  move_SANMAN_GU_TA_ST, move_SANMAN_GU_WALKF, move_JANE_GU_TA                             # 1837
    .4byte  move_MAHLER_GU_TA, move_PICKY_GU_TA, move_SANMAN_GU_TA_ST                               # 1840
    .4byte  move_MAHLER_GU_WALKF, move_JANE_GU_TA_EN, move_SANMAN_GU_TA                             # 1843
    .4byte  move_PICKY_KABE_NIGE01, move_SANMAN_GU_WALKF, move_SANMAN_GU_TA_ST                      # 1846
    .4byte  move_JANE_GU_TA_EN, move_JANE_GU_TA_EN, move_RAX_GU_TA                                  # 1849
    .4byte  move_MAHLER_GU_WALKB, move_SANMAN_GU_TA_ST, move_SANMAN_GU_TA_ST                        # 1852
    .4byte  move_JANE_GU_TA_EN, move_PICKY_GU_WALKB, move_BIKE_ATTACK                               # 1855
    .4byte  move_JUMP_FAN, move_F_HOP, move_B_HOP                                                   # 1858
    .4byte  move_CHARI_TEST, move_GRACE_KABE_NIGE01, move_GRACE_KICK04                              # 1861
    .4byte  move_GRACE_KICK05, move_GRACE_KICK06, move_GRACE_KICK03                                 # 1864
    .4byte  move_ONLY_BUKI, move_GITA, move_GA_RABBIT_KNEE                                          # 1867
    .4byte  move_SWING, move_MJ_FOX_01, move_DWN_ATK_SUCCESS                                        # 1870
    .4byte  move_GUITAR_UPPER, move_MAL_B_REVV2_Y, move_GITA2FOX                                    # 1873
    .4byte  move_MAL_B_REVV2_N, move_GRACE_KICK04_HIT, move_AK_TA_B_00_WALK                         # 1876
    .4byte  move_AK_TA_F_00_WALK, move_RUN_BACK, move_GAS_GU_BINTA                                  # 1879
    .4byte  move_BAHN_WIN_POSE_A, move_BAHN_WIN_POSE_C, move_BM_WIN_POSE_B                          # 1882
    .4byte  move_JANE_WIN_POSE_A, move_JANE_WIN_POSE_C, move_MAHLER_OPEN_POSE_A                     # 1885
    .4byte  move_MAHLER_OPEN_POSE_B, move_MAHLER_WIN_POSE_A, move_MAHLER_WIN_POSE_C                 # 1888
    .4byte  move_RAX_WIN_POSE_A, move_RAX_WIN_POSE_C, move_RENTA_WIN_POSE_A                         # 1891
    .4byte  move_SAN_WIN_POSE_B, move_SAN_WIN_POSE_C, move_TOKIO_WIN_POSE_A                         # 1894
    .4byte  move_TOKIO_WIN_POSE_B, move_DWN_TSUKAMI, move_D_FACE_N                                  # 1897
    .4byte  move_D_FACE_Y, move_GITA2FOX2LK, move_GITA2FOX2UPPER                                    # 1900
    .4byte  move_GITA_GITA, move_GITA_GITA_CHON, move_GITA_TOE                                      # 1903
    .4byte  move_GITTAN, move_GORON, move_GORON_GORON                                               # 1906
    .4byte  move_GUITAR_GUARD, move_HIRA_OYO, move_KANI_N                                           # 1909
    .4byte  move_KANI_Y, move_RAXEL_TORALE_N, move_RAXEL_TORALE_Y                                   # 1912
    .4byte  move_SCREW_DDT_N, move_SCREW_DDT_Y, move_TSUKI                                          # 1915
    .4byte  move_GUHA_HAZUSI, move_L_JUMP_GUITER, move_S_JUMP_GUITER                                # 1918
    .4byte  move_TOE_TOE_ELBO, move_CHA_GUSY, move_CHA_GUSY_GUTA                                    # 1921
    .4byte  move_CHA_GUSY_SY, move_CHA_GUTA, move_CHA_GUTA_GUSY                                     # 1924
    .4byte  move_CHA_GU_TA, move_CHA_SY_GUSY, move_CHA_SY_KAMAE                                     # 1927
    .4byte  move_CHA_SY_TA, move_CHA_TA_GU, move_CHA_TA_KAMAE                                       # 1930
    .4byte  move_CHA_TA_SY, move_HONEY_KABE_NIGE01, move_JANE_KABE_NIGE01                           # 1933
    .4byte  move_TOKIO_GU_TA, move_TOKIO_KABE_NIGE01, move_WALK_B                                   # 1936
    .4byte  move_WALK_F, move_NE_LOW_DROP, move_NE_KUBI_K2                                          # 1939
    .4byte  move_JU_RKI_00, move_RABIT_KNEE_NE, move_RABIT_KNEE_AK_NE                               # 1942
    .4byte  move_GA_RABBIT_KNEE_R, move_TEC_SYKI_LDROP, move_TEC_SY_SKI                             # 1945
    .4byte  move_BAHN_OPEN_POSE_A, move_JANE_OPEN_POSE_B, move_RAX_OPEN_POSE_A                      # 1948
    .4byte  move_RAX_OPEN_POSE_C, move_RENTA_OPEN_POSE_B, move_SAN_OPEN_POSE_B                      # 1951
    .4byte  move_SAN_OPEN_POSE_C, move_TECHNO_OPEN_POSE_C, move_TOKIO_OPEN_POSE_A                   # 1954
    .4byte  move_TOKIO_OPEN_POSE_B, move_KA_DOWN, move_PUNCH_TEC01                                  # 1957
    .4byte  move_PUNCH_TEC02, move_PUNCH_TEC03, move_PPPK_TEC                                       # 1960
    .4byte  move_PUKI_TEC, move_TEC_SY_PU, move_BARRY_NE                                            # 1963
    .4byte  move_LOW_DROP_R, move_MAHLER_TA_KAMAE_FV2, move_BARU_JUMP                               # 1966
    .4byte  move_SCREW_BUSTER_N, move_SCREW_BUSTER_Y, move_ACCELL_CANCEL                            # 1969
    .4byte  move_CR_FLY_N, move_CR_FLY_Y, move_DOUBL_ACCELL                                         # 1972
    .4byte  move_DWN_ATK, move_HINGIS2, move_KAGAMI                                                 # 1975
    .4byte  move_KAGAMI, move_KAGAMI, move_KEMI_MID_PU                                              # 1978
    .4byte  move_KONO_KONO, move_SINGLE_ACCELL, move_SUIMEN_GUITER                                  # 1981
    .4byte  move_SUIMEN_GUITER_FAST, move_TRIPLE_ACCELL, move_WALL_GUITER                           # 1984
    .4byte  move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY, move_CHA_SY_TA                                # 1987
    .4byte  move_CHA_TA_SY, move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY                                # 1990
    .4byte  move_CHA_SY_TA, move_CHA_TA_SY, move_GRACE_GUSY_GUTA                                    # 1993
    .4byte  move_CHA_GUTA_GUSY, move_CHA_SY_TA, move_CHA_TA_SY                                      # 1996
    .4byte  move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY, move_CHA_SY_TA                                # 1999
    .4byte  move_CHA_TA_SY, move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY                                # 2002
    .4byte  move_SANMAN_KABE_NIGE01, move_CHA_SY_TA, move_CHA_TA_SY                                 # 2005
    .4byte  move_TECHNO_KABE_NIGE01, move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY                       # 2008
    .4byte  move_CHA_SY_TA, move_CHA_TA_SY, move_BIKE_BDASH                                         # 2011
    .4byte  move_BIKE_FDASH, move_BIKE_KAMAE, move_BIKE_OFF                                         # 2014
    .4byte  move_BIKE_RIDE, move_B_HIKI_AO, move_B_HIKI_AO_YA                                       # 2017
    .4byte  move_B_HIKI_UTSU_YA, move_B_RUN, move_B_SLIDING                                         # 2020
    .4byte  move_CHARRY_SAMMER, move_KEMI_HOMING_K, move_THIRTY_SIXTY_01                            # 2023
    .4byte  move_B_BIKE_BDASH, move_B_BIKE_BDASH, move_BIKE_KAMAE                                   # 2026
    .4byte  move_BIKE_OFF, move_BIKE_RIDE, move_B_BIKE_BDASH                                        # 2029
    .4byte  move_B_BIKE_BDASH, move_B_BIKE_BDASH, move_B_BIKE_BDASH                                 # 2032
    .4byte  move_B_BIKE_BDASH, move_B_BIKE_BDASH, move_B_JUMP_FAN                                   # 2035
    .4byte  move_B_BIKE_BDASH, move_GUITAR_GUARD, move_BACK_RIDE_LK                                 # 2038
    .4byte  move_BACK_TURN_RIDE, move_BAN_BANZAI, move_B_L_JUMP                                     # 2041
    .4byte  move_B_S_JUMP, move_B_TURN, move_CHA_GU_SY                                              # 2044
    .4byte  move_CHA_GU_TA_00, move_CHA_GU_TA_EN, move_CHA_TA_GU                                    # 2047
    .4byte  move_CHA_SY_TA, move_CHA_TA_SY, move_CHA_TA_KA                                          # 2050
    .4byte  move_C_BRIDGE_N, move_C_BRIDGE_Y, move_HIRA_OYO_OYO                                     # 2053
    .4byte  move_HONEY_OPEN_POSE_A, move_HONEY_OPEN_POSE_C, move_HONEY_WIN_POSE_A                   # 2056
    .4byte  move_HONEY_WIN_POSE_C, move_JG2G_UPPER, move_L_JUMP_G                                   # 2059
    .4byte  move_NE_BANZAI, move_NE_MATA, move_NE_REV_LK                                            # 2062
    .4byte  move_NE_REV_LKLK, move_NE_REV_MP, move_NE_REV_MPMP                                      # 2065
    .4byte  move_PICKY_OPEN_POSE_A_01, move_PICKY_OPEN_POSE_A_02, move_PICKY_OPEN_POSE_C            # 2068
    .4byte  move_PICKY_WIN_POSE_A, move_PICKY_WIN_POSE_C, move_ROLLER                               # 2071
    .4byte  move_TECHNO_OPEN_POSE_A, move_TECHNO_WIN_POSE_C, move_B_AIRPLANE_KICK                   # 2074
    .4byte  move_B_BACK_RIDE_LK, move_B_BACK_TURN_RIDE, move_B_B_L_JUMP                             # 2077
    .4byte  move_B_B_S_JUMP, move_B_B_TURN, move_B_ROLLER                                           # 2080
    .4byte  move_NE_REV_MP2, move_NE_REV_MP3, move_BRAIN_BOM_N                                      # 2083
    .4byte  move_BRAIN_BOM_Y, move_CHARRY_SAMMER2, move_CHARRY_TOJO_2                               # 2086
    .4byte  move_CHARRY_WIN, move_DWN_ATK_FAILED, move_KEMI_DAT_PUNCH                               # 2089
    .4byte  move_KONO_KONO_NE, move_NE_REV_MP_NE, move_NE_TURN                                      # 2092
    .4byte  move_ROLL_DDT_N, move_ROLL_DDT_Y, move_ST_BANZAI                                        # 2095
    .4byte  move_TA_SKI_FAST_00_FAR, move_B_CHARRY_SAMMER2, move_CHARRY_TOJO_2                      # 2098
    .4byte  move_CHARRY_WIN, move_CAMEL_SY_N, move_CAMEL_SY_Y                                       # 2101
    .4byte  move_CHA_PPPK, move_CHA_PUNCH_00, move_CHA_PUNCH_10                                     # 2104
    .4byte  move_CHA_PUNCH_20, move_DAAASH_KICK, move_NE_DKICK                                      # 2107
    .4byte  move_SUPYA_STRAIGHT, move_UPPER_HINGIS, move_AIRPLANE_N                                 # 2110
    .4byte  move_AIRPLANE_Y, move_BAHN_OPEN_POSE_C, move_D_GU_SY_00                                 # 2113
    .4byte  move_GRACE_WIN_POSE_B, move_HIP_BOMB_N, move_HIP_BOMB_Y                                 # 2116
    .4byte  move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY, move_CHA_SY_TA                                # 2119
    .4byte  move_CHA_TA_SY, move_JU_KI_START02, move_KOTENAGE_N                                     # 2122
    .4byte  move_KOTENAGE_Y, move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY                               # 2125
    .4byte  move_CHA_SY_TA, move_CHA_TA_SY, move_MUE_GAI_P                                          # 2128
    .4byte  move_MUE_LOWKICK, move_MUE_LOW_HI, move_MUE_MAEK                                        # 2131
    .4byte  move_MUE_TEE_SOOK, move_MUE_TEE_TEE, move_MUE_TEE_TEE_HIZA                              # 2134
    .4byte  move_NE_REV_MP_02, move_NE_REV_MP_03, move_NE_REV_MP_04                                 # 2137
    .4byte  move_NE_REV_MP_05, move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY                             # 2140
    .4byte  move_TECHNO_GU_TA, move_JANE_GU_TA_EN, move_SANMAN_GU_TA_ST                             # 2143
    .4byte  move_TECHNO_KABE_NAGE_N, move_TECHNO_KABE_NAGE_Y, move_CHA_SY_TA                        # 2146
    .4byte  move_TECHNO_WIN_POSE_A, move_TURN_BOM_N, move_TURN_BOM_Y                                # 2149
    .4byte  move_V_ROMERO_A_N, move_V_ROMERO_A_Y, move_B_PICKY_OPEN_POSE_A_01                       # 2152
    .4byte  move_B_PICKY_WIN_POSE_A, move_B_PICKY_WIN_POSE_B, move_AK_GU_TA                         # 2155
    .4byte  move_GRACE_GUSY_GUTA, move_CHA_GUTA_GUSY, move_CHA_SY_TA                                # 2158
    .4byte  move_CHA_TA_SY, move_DI_MUE_RPLF, move_MUE_REV_ELBO                                     # 2161
    .4byte  move_MUE_REV_HIZA, move_MUE_REV_HIZA_HIZA, move_MUE_RP                                  # 2164
    .4byte  move_MUE_RPLF, move_MUE_RPLFRU, move_MUE_RPLFRUKA                                       # 2167
    .4byte  move_MUE_RPLF_CANCEL, move_CHA_TA_KA, move_CHA_TA_SY                                    # 2170
    .4byte  move_BACKWALK, move_BACKWALK, move_CHARRY_SAMMER2_ANC                                   # 2173
    .4byte  move_CHARRY_TOMOE_N, move_CHARRY_TOMOE_Y, move_EMI_KO2                                  # 2176
    .4byte  move_FURIMAWA, move_L_B_JUMP, move_L_F_JUMP                                             # 2179
    .4byte  move_SENTONE, move_SENTONE_FAILED, move_SENTONE_SUCCESS                                 # 2182
    .4byte  move_SPIRING_BIKE, move_SUPERMAN, move_B_BIKE_BDASH                                     # 2185
    .4byte  move_CHARRY_TOMOE_N, move_FURIMAWA, move_L_B_JUMP                                       # 2188
    .4byte  move_L_F_JUMP, move_SPIRING_BIKE, move_SUPERMAN                                         # 2191
    .4byte  move_PKY_BOAD_HADOU2, move_JNE_PPDK, move_JNE_SY_PUKI                                   # 2194
    .4byte  move_SY_GU_KOUGEKI, move_HAZUSI_AIR, move_DW_KAMAE_FM                                   # 2197
    .4byte  move_BAHN_TA_B_00, move_RAX_TA_F_00, move_BALLADE                                       # 2200
    .4byte  move_BAHN_TA_B_00, move_RAX_TA_F_00, move_DOWN_LKRK                                     # 2203
    .4byte  move_GRACE_OPEN_POSE_A, move_GRACE_OPEN_POSE_B, move_BAHN_TA_B_00                       # 2206
    .4byte  move_RAX_TA_F_00, move_GRACE_WIN_POSE_C, move_BAHN_TA_B_00                              # 2209
    .4byte  move_RAX_TA_F_00, move_HIP_BOMGS_N, move_HIP_BOMGS_Y                                    # 2212
    .4byte  move_BAHN_TA_B_00, move_RAX_TA_F_00, move_L_FLANKEN_N                                   # 2215
    .4byte  move_L_FLANKEN_Y, move_L_SUIHEY_N, move_L_SUIHEY_Y                                      # 2218
    .4byte  move_BAHN_TA_B_00, move_RAX_TA_F_00, move_MAHLER_WIN_POSE_E                             # 2221
    .4byte  move_NAGASHI, move_NIGHTS_SLIDER, move_PICKY_KABE_NIGE02                                # 2224
    .4byte  move_BAHN_TA_B_00, move_RAX_TA_F_00, move_BAHN_TA_B_00                                  # 2227
    .4byte  move_R_FLANKEN_N, move_R_FLANKEN_Y, move_R_WIND_BRK_N                                   # 2230
    .4byte  move_R_WIND_BRK_Y, move_BAHN_TA_B_00, move_RAX_TA_F_00                                  # 2233
    .4byte  move_BAHN_TA_B_00, move_RAX_TA_F_00, move_BAHN_TA_B_00                                  # 2236
    .4byte  move_RAX_TA_F_00, move_V_ROMERO_AD_58_N, move_V_ROMERO_AD_58_N                          # 2239
    .4byte  move_V_ROMERO_B_58_N, move_V_ROMERO_B_58_Y, move_V_ROMERO_C_140_N                       # 2242
    .4byte  move_V_ROMERO_C_140_Y, move_RAX_WIN_POSE_B, move_CHA_UPPER                              # 2245
    .4byte  move_KABE_KARA_ATK, move_DMY_TA_DOWN_B_R, move_PP_TKO                                   # 2248
    .4byte  move_SKO_BOAD_ATK, move_SKO_DKICK, move_SKO_STR2                                        # 2251
    .4byte  move_ASHI_TORI_N, move_ASHI_TORI_Y, move_DE_FO_FO_URA                                   # 2254
    .4byte  move_DE_FO_FO_URA, move_FOX_FOX, move_FOX_FOX_FOX                                       # 2257
    .4byte  move_FO_FO, move_FO_FO_URA, move_FO_FO_URA_LK                                           # 2260
    .4byte  move_FO_FO_URA_UP, move_GRACE_KABE_NIGE02, move_GRACE_KABE_NIGE03                       # 2263
    .4byte  move_L_SIHO_N, move_L_SIHO_Y, move_MUE_WILD_FOOK                                        # 2266
    .4byte  move_MUE_WILD_FOOK_LK, move_PICKY_KABE_NIGE03, move_SAMMER_RIDE                         # 2269
    .4byte  move_TEE_TEE_DROP, move_TOJO_02, move_TOJO_03                                           # 2272
    .4byte  move_TOM_FB_03_SK_N, move_TOM_FB_03_SK_Y, move_WAL_FLANKEN_N                            # 2275
    .4byte  move_WAL_FLANKEN_Y, move_WIN_02, move_WIN_03                                            # 2278
    .4byte  move_SAMMER_RIDE, move_TEE_TEE_DROP, move_TOJO_02                                       # 2281
    .4byte  move_TOJO_03, move_WIN_02, move_WIN_03                                                  # 2284
    .4byte  move_CHA_HIZA, move_CHA_HIZA_S, move_CHA_KK                                             # 2287
    .4byte  move_COMBO_JAS_N, move_COMBO_JAS_Y, move_COMBO_PILE_N                                   # 2290
    .4byte  move_COMBO_PILE_Y, move_GAT_SRR_STR, move_MAH_PP                                        # 2293
    .4byte  move_BAHN_SY_KI, move_BM_MDLOW_KI, move_BM_MD_KICK                                      # 2296
    .4byte  move_PK, move_BACK_TRICK, move_DOWN_LKRKMS                                              # 2299
    .4byte  move_FURIMAWA_WALK, move_RAXEL_TORALE_N, move_GRACE_COMBO_P1                            # 2302
    .4byte  move_GRACE_COMBO_P2, move_RAXEL_TORALE_N, move_RAXEL_TORALE_N                           # 2305
    .4byte  move_RAXEL_TORALE_N, move_GRACE_KABE_NIGE_F, move_HOLD_TA_SY_TA                         # 2308
    .4byte  move_HONEY_KABE_NIGE02, move_HONEY_KABE_NIGE_F, move_JANE_KABE_NIGE02                   # 2311
    .4byte  move_JANE_KABE_NIGE_F, move_L_BODY_N, move_L_BODY_Y                                     # 2314
    .4byte  move_L_MAKI_NAGE_N, move_L_MAKI_NAGE_Y, move_PICKY_KABE_NIGE_F                          # 2317
    .4byte  move_PICKY_OPEN_POSE_B, move_R_BODY_N, move_R_BODY_Y                                    # 2320
    .4byte  move_R_KAKAE_N, move_R_KAKAE_Y, move_R_MAKI_NAGE_N                                      # 2323
    .4byte  move_R_MAKI_NAGE_Y, move_SLIDING02_N, move_SLIDING02_Y                                  # 2326
    .4byte  move_SPIN_KAKATO_02, move_TAIYO_GUSY_GUTA, move_TAIYO_GUTA_GUSY                         # 2329
    .4byte  move_TAIYO_GU_SY_EN, move_TAIYO_GU_SY_ST, move_TAIYO_GU_TA_EN                           # 2332
    .4byte  move_TAIYO_GU_TA_ST, move_TAIYO_KASY_KATA, move_TAIYO_KATA_KASY                         # 2335
    .4byte  move_TAIYO_SY_GUARD_01, move_TAIYO_SY_GUARD_01, move_TAIYO_TA_GUARD_01                  # 2338
    .4byte  move_TAIYO_TA_KAMAE_01, move_TAIYO_TOJO_01, move_TAIYO_WIN_01                           # 2341
    .4byte  move_TAIYO_WIN_02, move_RAXEL_TORALE_N, move_TECHNO_KABE_NIGE02                         # 2344
    .4byte  move_TECHNO_KABE_NIGE_F, move_URANAGE_N, move_URANAGE_Y                                 # 2347
    .4byte  move_B_PICKY_OPEN_POSE_B, move_CHA_UPPER_KICK, move_DAIDEN_N                            # 2350
    .4byte  move_DAIDEN_Y, move_JNE_ST_TOE, move_JNE_SYKI2                                          # 2353
    .4byte  move_JNE_SYPU2, move_JNE_YOKE_KATA, move_PPK                                            # 2356
    .4byte  move_BBLOW_TOR_PU, move_CAN_TOR_PUNCH, move_CAN_TOR_PUNCH_M                             # 2359
    .4byte  move_MAH_TOR_PUNCH, move_SUPERDIVERS_N2, move_SUPERDIVERS_Y2                            # 2362
    .4byte  move_CAN_NAGU, move_ST_UPPER_DEF, move_HNY_SYKI_BIG                                     # 2365
    .4byte  move_KI_LOW_YOKO_FAR, move_MAE_KERI1, move_KUMA_LASER                                   # 2368
    .4byte  move_YARARE_DOWN80, move_ARM_DRIVE_N, move_ARM_DRIVE_Y                                  # 2371
    .4byte  move_BUNNAGE_N, move_BUNNAGE_Y, move_B_TSUBUSI_N                                        # 2374
    .4byte  move_RAXEL_TORALE_N, move_EBI_N, move_EBI_Y                                             # 2377
    .4byte  move_FURI_FURIMAWA, move_GRACE_COMBO_P3, move_HIZA_KAKU_KABE_N                          # 2380
    .4byte  move_HIZA_KAKU_KABE_Y, move_HIZ_HIZ_HAMMER_N, move_HIZ_HIZ_HAMMER_Y                     # 2383
    .4byte  move_KABE_HEAD_N, move_KABE_HEAD_Y, move_L_B_JUMP_KICK                                  # 2386
    .4byte  move_L_F_JUMP_KICK, move_L_HIJI_N, move_L_HIJI_Y                                        # 2389
    .4byte  move_L_JUMP_KICK, move_L_KOKOKO_N, move_L_KOKOKO_Y                                      # 2392
    .4byte  move_L_LLL_N, move_L_LLL_Y, move_MOONTWIST                                              # 2395
    .4byte  move_PACHIKI_KABE_N, move_PACHIKI_KABE_Y, move_RIDE_B_MK                                # 2398
    .4byte  move_RIDE_B_MKMK, move_RIDE_OFF, move_R_KUBIKUBI_N                                      # 2401
    .4byte  move_R_KUBIKUBI_Y, move_R_WAKI_N, move_R_WAKI_Y                                         # 2404
    .4byte  move_SAMMER_RIDEB, move_SAMMER_RIDEC, move_SCREW_HEAD2                                  # 2407
    .4byte  move_SOL_TURN, move_SPIDER, move_SPIDER_DIVE                                            # 2410
    .4byte  move_SPIDER_MISSILE, move_SPIRING_FURIMAWA, move_TAIYO_KEN                              # 2413
    .4byte  move_TAIYO_KEN50, move_TAIYO_OPEN_POSE_02, move_TAIYO_OPEN_POSE_03                      # 2416
    .4byte  move_TEE_TEE_DROP_R, move_TURN_RIDE_GRD, move_RAXEL_TORALE_N                            # 2419
    .4byte  move_RAXEL_TORALE_N, move_RAXEL_TORALE_N, move_RAXEL_TORALE_N                           # 2422
    .4byte  move_WHELEE_SAMMER, move_WHELEE_SAMMER2, move_WIND2MOON_N                               # 2425
    .4byte  move_WIND2SKY_N, move_BACK_TRICK, move_B_BIKE_ATTACK                                    # 2428
    .4byte  move_B_FURIMAWA_WALK, move_RAXEL_TORALE_N, move_B_FURI_FURIMAWA                         # 2431
    .4byte  move_HOLD_TA_SY_TA, move_L_B_JUMP_KICK, move_L_F_JUMP_KICK                              # 2434
    .4byte  move_L_JUMP_KICK, move_RIDE_B_MK, move_RIDE_B_MKMK                                      # 2437
    .4byte  move_RIDE_OFF, move_B_SAMMER_RIDEB, move_B_SAMMER_RIDEC                                 # 2440
    .4byte  move_B_SPIRING_FURIMAWA, move_TEE_TEE_DROP_R, move_TURN_RIDE_GRD                        # 2443
    .4byte  move_B_WHELEE_SAMMER, move_B_WHELEE_SAMMER2, move_KABE_NIGHTS                           # 2446
    .4byte  move_KABE_NIGHTS2, move_NE_JUMP, move_NE_JUMP_X2                                        # 2449
    .4byte  move_NIGHTS_SLIDER2, move_HAZUSI_A2, move_HIJI_HI                                       # 2452
    .4byte  move_KABE_MOON, move_SY_GU_HA00, move_RAXEL_TORALE_N                                    # 2455
    .4byte  move_TYOHATU_B, move_YOKOHIZA_N, move_YOKOHIZA_Y                                        # 2458
    .4byte  move_AI_PU_H_CHOP_01, move_AI_PU_H_CHOP_02, move_AK_COMBO00_NA                          # 2461
    .4byte  move_AK_COMBO00_NA, move_AK_TA_PUKI_01, move_AK_TA_PUKI_02                              # 2464
    .4byte  move_AK_WHAND, move_HEAD_ATTACK_1_GD, move_HEAD_ATTACK_1_NG                             # 2467
    .4byte  move_JACKY_LITE_KI_01, move_JACKY_LITE_KI_02, move_JACKY_LITE_KI_03                     # 2470
    .4byte  move_JACKY_LITE_KI_04, move_JACKY_PP_HIJI, move_JACKY_PU_03_VF3                         # 2473
    .4byte  move_JACKY_RISE_KI_01, move_JACKY_RISE_KI_02, move_JACKY_RISE_KI_03                     # 2476
    .4byte  move_JACKY_RISE_KI_04, move_JACKY_RISE_KI_05, move_JACKY_RISE_KI_05_UNDER               # 2479
    .4byte  move_JACKY_RISE_KI_07, move_JACKY_RISE_KI_07_UNDER, move_JEF_INO_3P_NA                  # 2482
    .4byte  move_JEF_INO_3P_YA, move_JEF_NISHI_DA_F, move_JEF_NISHI_DA_N                            # 2485
    .4byte  move_KAGE_HIJI_ROLL, move_LION_DK, move_LION_DKK                                        # 2488
    .4byte  move_LION_DKKG, move_PAI_SY_PUKI01, move_PAI_SY_PUKI02                                  # 2491
    .4byte  move_PAI_SY_PUKI_03, move_SARAH_HIJI_LL_01, move_SKO_STR_KAN                            # 2494
    .4byte  move_SUI_SUFA_010_01, move_SUI_SUFA_010_02, move_SUI_SUFA_010_03                        # 2497
    .4byte  move_S_KERI, move_TA_EBI_NAGE, move_TA_EBI_YARARE                                       # 2500
    .4byte  move_TOU_SENSIPPO, move_TOU_SENSIPPO_UNDER, move_TOU_TP_502_03_VF3                      # 2503
    .4byte  move_WOLF_SY_RARI, move_ATAMA_BM_N, move_SKO_ACCELL                                     # 2506
    .4byte  move_SKO_HIP_ATTACK, move_SKO_JANE_PU, move_SY_DSKI_00R                                 # 2509
    .4byte  move_CAN_PP_TOE2, move_SARA_FACNEK_MISS, move_RAXEL_TORALE_N                            # 2512
    .4byte  move_CHA_WALL_N, move_CHA_WALL_Y, move_GAS_GAT_HIJI_M2                                  # 2515
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2518
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2521
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2524
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2527
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2530
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2533
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2536
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2539
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2542
    .4byte  move_HINGIS4, move_HIP_BOMGS_N_SK, move_HIP_BOMGS_Y_SK                                  # 2545
    .4byte  move_HONEY_SKO, move_RAXEL_TORALE_N, move_RAXEL_TORALE_N                                # 2548
    .4byte  move_DE_FO_FO_URA, move_RAXEL_TORALE_N, move_RAXEL_TORALE_N                             # 2551
    .4byte  move_RAXEL_TORALE_N, move_SORI_COMBO_SK_N, move_SORI_COMBO_SK_Y                         # 2554
    .4byte  move_TAIYO_SY_GUARD_00, move_TAIYO_SY_KAMAE_00, move_GAS_GAT_HIJI_M2                    # 2557
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2560
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2563
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2566
    .4byte  move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2, move_GAS_GAT_HIJI_M2                        # 2569
    .4byte  move_GAS_GAT_HIJI_M2, move_TOKIO_GU_WALKB, move_TOKIO_GU_WALKF                          # 2572
    .4byte  move_RAXEL_TORALE_N, move_RAXEL_TORALE_N, move_TYOHATU_G                                # 2575
    .4byte  move_V_ROMERO_B_SK_N, move_V_ROMERO_B_SK_Y, move_V_ROMERO_C_SK_N                        # 2578
    .4byte  move_V_ROMERO_C_SK_Y, move_CHA_WALL_N, move_TA_DOWN_BETA_R2                             # 2581
    .4byte  move_RAXEL_TORALE_N, move_ASTEKA_DRV_Y, move_RAXEL_TORALE_N                             # 2584
    .4byte  move_BACK_TRICK2, move_CPX2_ROLL_UPPER, move_DEMO_BAHN                                  # 2587
    .4byte  move_DEMO_BM, move_DEMO_HONEY, move_DEMO_KARN                                           # 2590
    .4byte  move_DEMO_PICKY, move_DEMO_TOKIO, move_RAXEL_TORALE_N                                   # 2593
    .4byte  move_RAXEL_TORALE_N, move_RAXEL_TORALE_N, move_RAXEL_TORALE_N                           # 2596
    .4byte  move_HOLDING_HAMMER, move_ORA_BAKI_N, move_ORA_BAKI_Y                                   # 2599
    .4byte  move_ORA_N, move_ORA_SEOI_N, move_ORA_SEOI_Y                                            # 2602
    .4byte  move_ORA_Y, move_RIDE_LP, move_ROLL_CAT_UPPER                                           # 2605
    .4byte  move_ST_UPPER_HNY, move_TA_CH_UPPER, move_TA_SYORYU_HNY                                 # 2608
    .4byte  move_TA_UPPER_HNY, move_TOKIO_OPEN_POSE_C, move_TYOHATU_C                               # 2611
    .4byte  move_TYOHATU_I, move_TYOHATU_J, move_BACK_TRICK2                                        # 2614
    .4byte  move_HOLDING_HAMMER, move_RIDE_LP, move_DMY_TOU_SENSIPPO                                # 2617
    .4byte  move_TOU_SENSIPPO_UNDER, move_TA_EBI_NAGE, move_TA_EBI_YARARE                           # 2620
    .4byte  move_DMY_S_KERI, move_DMY_SUI_SUFA_010_01, move_DMY_SUI_SUFA_010_02                     # 2623
    .4byte  move_DMY_SUI_SUFA_010_03, move_DMY_SARAH_HIJI_LL_01, move_DMY_PAI_SY_PUKI01             # 2626
    .4byte  move_DMY_PAI_SY_PUKI02, move_DMY_PAI_SY_PUKI_03, move_LION_DK                           # 2629
    .4byte  move_DMY_LION_DKK, move_LION_DKKG, move_DMY_KAGE_HIJI_ROLL                              # 2632
    .4byte  move_JEF_NISHI_DA_F, move_DMY_JEF_NISHI_DA_N, move_JEF_INO_3P_NA                        # 2635
    .4byte  move_JEF_INO_3P_YA, move_DMY_AI_PU_H_CHOP_01, move_DMY_AI_PU_H_CHOP_02                  # 2638
    .4byte  move_DMY_AK_TA_PUKI_01, move_AK_COMBO00_NA, move_AK_COMBO00_NA                          # 2641
    .4byte  move_DMY_AK_TA_PUKI_02, move_DMY_BEAT_NUCKLE_00, move_BEAT_NUCKLE_01                    # 2644
    .4byte  move_LAU_PPPBUK, move_LAU_SYAJO_L, move_DMY_LAU_SYAJOLL_PU                              # 2647
    .4byte  move_LAU_SYAJO_PU, move_LAU_SYAKA_LL, move_DMY_ST_PU_05_M_VF3                           # 2650
    .4byte  move_DMY_TA_HIJI_HIZA_00, move_DMY_HEAD_ATTACK_1_NG, move_DMY_HEAD_ATTACK_1_GD          # 2653
    .4byte  move_DMY_WOLF_SY_RARI, move_DMY_JACKY_LITE_KI_01, move_JACKY_LITE_KI_02                 # 2656
    .4byte  move_DMY_JACKY_LITE_KI_03, move_JACKY_LITE_KI_04, move_JACKY_LITE_KI_05                 # 2659
    .4byte  move_JACKY_LITE_KI_07, move_JACKY_RISE_KI_01, move_JACKY_RISE_KI_02                     # 2662
    .4byte  move_DMY_JACKY_RISE_KI_03, move_JACKY_RISE_KI_04, move_JACKY_RISE_KI_05                 # 2665
    .4byte  move_JACKY_RISE_KI_05_UNDER, move_JACKY_RISE_KI_07, move_JACKY_RISE_KI_07_UNDER         # 2668
    .4byte  move_DMY_JACKY_PU_01_VF3, move_DMY_JACKY_PU_03_VF3, move_DMY_JACKY_PP_HIJI              # 2671
    .4byte  move_HIZAGERI3_N_WA, move_HIZAGERI3_VF2_Y_WA, move_TOU_TFK_212_01                       # 2674
    .4byte  move_TOU_TFK_212_02, move_DMY_LAU_D_HAND, move_DMY_AK_WHAND                             # 2677
    .4byte  move_TOU_TP_502_03_VF3, move_DMY_TOU_TP_351_01, move_SARA_FACNEK_MISS                   # 2680
    .4byte  move_SARA_FACNEK_NA, move_SARA_FACNEK_YA, move_DMY_AIRPLANE_N                           # 2683
    .4byte  move_DMY_AIRPLANE_Y, move_DMY_ARM_BREAK_N, move_ARM_BREAK_Y                             # 2686
    .4byte  move_DMY_ARM_DRIVE_N, move_ARM_DRIVE_Y, move_DMY_ATAMA_BM_N                             # 2689
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N                           # 2692
    .4byte  move_DMY_BACK_BST_N, move_BACK_BST_Y, move_DMY_ATAMA_BM_N                               # 2695
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_BM_NAGE_N, move_DMY_BM_NAGE_Y                             # 2698
    .4byte  move_DMY_BOWL_N, move_DMY_BOWL_Y, move_DMY_BRAIN_BOM_N                                  # 2701
    .4byte  move_BRAIN_BOM_Y, move_DMY_BRA_N, move_BRA_Y                                            # 2704
    .4byte  move_DMY_BUNNAGE_N, move_BUNNAGE_Y, move_DMY_ATAMA_BM_N                                 # 2707
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_CHARRY_TOMOE_N, move_DMY_CHARRY_TOMOE_Y                   # 2710
    .4byte  move_DMY_DAIDEN_N, move_DMY_DAIDEN_Y, move_DMY_DEATH_F_04_N                             # 2713
    .4byte  move_DEATH_F_04_Y, move_DMY_DOSUN_N, move_DOSUN_Y                                       # 2716
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_FACE_S_N                             # 2719
    .4byte  move_FACE_S_Y, move_DMY_FUS_JU_N, move_FUS_JU_Y                                         # 2722
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_HIZAKERI_NN                          # 2725
    .4byte  move_HIZAKERI_NY, move_DMY_JAS_IWA_N, move_DMY_JAS_IWA_Y                                # 2728
    .4byte  move_DMY_KU_JEF_INO_3P_NA, move_DMY_KU_JEF_INO_3P_YA, move_DMY_JUDO_OG_NA               # 2731
    .4byte  move_JUDO_OG_YA, move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N                               # 2734
    .4byte  move_DMY_KOTENAGE_N, move_KOTENAGE_Y, move_DMY_KUGURI_N                                 # 2737
    .4byte  move_KUGURI_Y, move_DMY_LF_N, move_LF_Y                                                 # 2740
    .4byte  move_DMY_LUNER_PRESSURE_N, move_LUNER_PRESSURE_Y, move_DMY_MOFL_N                       # 2743
    .4byte  move_DMY_MOFL_Y, move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N                               # 2746
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_ROLL_DDT_N                           # 2749
    .4byte  move_ROLL_DDT_Y, move_DMY_SABAORI_N, move_SABAORI_Y                                     # 2752
    .4byte  move_DMY_SAKA_HIZA_N, move_SAKA_HIZA_Y, move_DMY_SCREW_BUSTER_N                         # 2755
    .4byte  move_SCREW_BUSTER_Y, move_DMY_SCREW_DDT_N, move_SCREW_DDT_Y                             # 2758
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_SINKU_NAGE                           # 2761
    .4byte  move_SINKU_YARARE, move_DMY_SUKUI_N, move_DMY_SUKUI_Y                                   # 2764
    .4byte  move_DMY_SUR_NG_N, move_DMY_SUR_NG_Y, move_DMY_SUR_OLI_N                                # 2767
    .4byte  move_SUR_OLI_Y, move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N                                # 2770
    .4byte  move_DMY_KU_TA_EBI_NAGE, move_TA_EBI_YARARE, move_DMY_ATAMA_BM_N                        # 2773
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N                           # 2776
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N, move_DMY_TOMOENA_N                            # 2779
    .4byte  move_DMY_TOMOENA_Y, move_DMY_ATAMA_BM_N, move_DMY_ATAMA_BM_N                            # 2782
    .4byte  move_DMY_TURN_BOM_N, move_TURN_BOM_Y, move_DMY_ATAMA_BM_N                               # 2785
    .4byte  move_DMY_ATAMA_BM_N, move_DMY_V_BRAIN_N, move_V_BRAIN_Y                                 # 2788
    .4byte  move_DMY_WHIP_N, move_WHIP_Y, move_DMY_WIND_BRK_N                                       # 2791
    .4byte  move_WIND_BRK_Y, move_DMY_YOKOHIZA_N, move_DMY_YOKOHIZA_Y                               # 2794
    .4byte  move_DMY_HAZUSI_AIR, move_DEMO_HELI_A_01, move_DEMO_HELI_A_01                           # 2797
    .4byte  move_DEMO_HELI_A_01, move_ASTEKA_DRV_N_EP, move_ASTEKA_KIC_EP                           # 2800
    .4byte  move_BOIN_AT_N, move_BOIN_AT_Y, move_G_LEGS_N_EP                                        # 2803
    .4byte  move_G_LEGS_Y_EP, move_G_TRD_N_EP, move_G_TRD_Y_EP                                      # 2806
    .4byte  move_KAKATO_AT_N, move_KAKATO_AT_Y, move_MAR_SY_N                                       # 2809
    .4byte  move_MAR_SY_Y, move_P_RIDE_N, move_P_RIDE_Y                                             # 2812
    .4byte  move_TAIYO_OPEN_POSE_02, move_TAIYO_OPEN_POSE_03, move_TOJO_02                          # 2815
    .4byte  move_RAX_WIN_POSE_B, move_TOJO_02, move_RAXEL_TORALE_N_EP                               # 2818
    .4byte  move_TAIYO_WIN_03_EP, move_DMY_RAXEL_TORALE_N_EP, move_B_TSUBUSI_Y_EP                   # 2821
    .4byte  move_RAXEL_TORALE_SY_Y, move_DEMO_CHARY, move_DEMO_GRACE                                # 2824
    .4byte  move_DEMO_JANE, move_DEMO_KARN, move_DEMO_RAX                                           # 2827
    .4byte  move_DEMO_SANMAN, move_DEMO_TECHNO, move_L_F_JUMP_KICK_EP                               # 2830
    .4byte  move_L_F_JUMP_KICK_EP, move_DEMO_KARN, move_DEMO_KARN                                   # 2833
    .4byte  move_DEMO_KARN, move_DEMO_KARN, move_DEMO_KARN                                          # 2836
    .4byte  move_DEMO_KARN, move_DOWN_LKRKMS_EP, move_DOWN_LKRK_EP                                  # 2839
    .4byte  move_DOWN_LK_EP, move_HUMMER_C_N, move_HUMMER_C_Y                                       # 2842
    .4byte  move_HUMMER_D_44_N, move_HUMMER_D_44_Y, move_SYA_NA_DWN_N                               # 2845
    .4byte  move_SYA_NA_DWN_Y, move_SYA_NA_N, move_SYA_NA_Y                                         # 2848
    .4byte  move_H_H_PU_UP_00_EP, move_YOKE_L30, move_YOKE_L30                                      # 2851
    .4byte  move_H_H_PU_UP_02_EP, move_GITA, move_J_HIN_N                                           # 2854
    .4byte  move_J_HIN_Y, move_J_URA_N, move_J_URA_Y                                                # 2857
    .4byte  move_MOONTWIST, move_SENTONE_SU_EP, move_TYOHATU_E                                      # 2860
    .4byte  move_TYOHATU_H, move_BALLADE3, move_PYK_SY_TA_WALKBS                                    # 2863
    .4byte  move_PYK_SY_TA_WALKFS, move_PYK_TA_SY_WALKBS, move_PYK_TA_SY_WALKFS                     # 2866
    .4byte  move_GRACE_TA_KAMAE_01_EP, move_GUITAR_UPPER_EP, move_HINGIS4_EP                        # 2869
    .4byte  move_JANE_POSE1, move_PYK_SY_TA_WALKBS, move_PYK_SY_TA_WALKFS                           # 2872
    .4byte  move_PYK_TA_SY_WALKBS, move_PYK_TA_SY_WALKFS, move_DMY_KU_BA_02_N                       # 2875
    .4byte  move_DMY_KU_BA_02_Y, move_DMY_KU_TSST_N, move_TSST_Y                                    # 2878
    .4byte  move_DMY_G_TRD_N_EP, move_DMY_G_TRD_Y_EP, move_DMY_G_LEGS_N_EP                          # 2881
    .4byte  move_G_LEGS_Y_EP, move_DMY_J_HIN_N, move_J_HIN_Y                                        # 2884
    .4byte  move_DMY_J_URA_N, move_J_URA_Y, move_DMY_P_RIDE_N                                       # 2887
    .4byte  move_DMY_P_RIDE_Y, move_BA_02_N, move_BA_02_Y                                           # 2890
    .4byte  move_DMY_KU_BRA_N, move_BRA_Y, move_DMY_KU_WIND_BRK_N                                   # 2893
    .4byte  move_WIND_BRK_Y, move_NAGASI_EN, move_SAN_DIVE_N                                        # 2896
    .4byte  move_SAN_DIVE_Y, move_SAN_HASAMI_N, move_SAN_HASAMI_Y                                   # 2899
    .4byte  move_DEMO_PICKY, move_RAX_GUT_N, move_RAX_GUT_Y                                         # 2902
    .4byte  move_RAXEL_TORALE_N, move_RAXEL_TORALE_N, move_TOM_FB_05_N                              # 2905
    .4byte  move_TOM_FB_05_Y, move_TOM_NAGE2_06_N, move_TOM_NAGE2_06_Y                              # 2908
    .4byte  move_TYOHATU_A_EP, move_TYOHATU_K, move_TYOHATU_L                                       # 2911
    .4byte  move_GA_START40_ORG_EP, move_GA_START40_SY, move_KUMA_LASER_EP                          # 2914
    .4byte  move_TEC_SY_SKI_NE, move_GA_START40_EP, move_DEMO_BAHN_H                                # 2917
    .4byte  move_DEMO_BAHN_H, move_DEMO_BAHN_H, move_DEMO_BAHN_H                                    # 2920
    .4byte  move_DEMO_BAHN_H, move_DEMO_BAHN_H, move_DEMO_BAHN_H                                    # 2923
    .4byte  move_DEMO_BAHN_H, move_DEMO_BAHN_H, move_DEMO_BAHN_H                                    # 2926
    .4byte  move_DEMO_BAHN_H, move_DEMO_BAHN_H, move_DEMO_BAHN_H                                    # 2929
    .4byte  move_DEMO_BAHN_H, move_DEMO_BAHN_H, move_DEMO_BAHN_H                                    # 2932
    .4byte  move_DEMO_BAHN_H, move_GR_SY_NA, move_GR_SY_YA                                          # 2935
    .4byte  move_SUIMEN_GUITER_EP, move_SY_LF_N, move_SY_LF_Y                                       # 2938
    .4byte  move_CATCH_LL_NA, move_CATCH_RR_NA, move_DMY_SARHA_RYK_NA                               # 2941
    .4byte  move_DMY_SARHA_LYK_NA, move_DMY_L_KOKOKO_N, move_DMY_R_KUBIKUBI_N                       # 2944
    .4byte  move_DMY_L_HIJI_N, move_DMY_R_FLANKEN_N, move_DMY_L_FLANKEN_N                           # 2947
    .4byte  move_DMY_R_KAKAE_N, move_DMY_L_SUIHEY_N, move_DMY_R_WAKI_N                              # 2950
    .4byte  move_DMY_L_SIHO_N, move_DMY_L_LLL_N, move_DMY_R_MAKI_NAGE_N                             # 2953
    .4byte  move_DMY_L_MAKI_NAGE_N, move_DMY_R_WIND_BRK_N, move_RAX_WIN_POSE_B                      # 2956
    .4byte  move_SY_LFNAGE_N, move_SY_LFNAGE_Y, move_TYOHATU_M                                      # 2959
    .4byte  move_DMY_TA_CHOP_PUNCH, move_DMY_SAN_DIVE_N, move_SAN_DIVE_Y                            # 2962
    .4byte  move_BM_OPEN_DATUI, move_GRACE_KABE_NIGE03, move_HO_TURN_N                              # 2965
    .4byte  move_HO_TURN_Y, move_MAHLER_WIN_POSE_A, move_PICKY_KABE_NIGE03                          # 2968
    .4byte  move_TYOHATU_F_EP, move_DEL_SLIDING_00, move_DEL_GA_START40_SY                          # 2971
    .4byte  move_DEL_GA_START40_EP, move_DEL_GA_START40_ORG_EP, move_DEL_TA_GU_STRAIGHT             # 2974
    .4byte  move_DEL_GAS_LOW_SPKI, move_UKEMI_BROLL, move_DEMO_HONEY                                # 2977
    .4byte  move_PICKY_GU_WALKB, move_SANMAN_GU_WALKF, move_JANE_POSE2                              # 2980
    .4byte  move_PICKY_GU_WALKB, move_SANMAN_GU_WALKF, move_PICKY_GU_WALKB                          # 2983
    .4byte  move_SANMAN_GU_WALKF, move_RAX_WIN_POSE_C, move_PICKY_GU_WALKB                          # 2986
    .4byte  move_SANMAN_GU_WALKF, move_BAN_FURI_N, move_SETUNA_N                                    # 2989
    .4byte  move_SETUNA_Y, move_DMY_HO_TURN_N, move_HO_TURN_Y                                       # 2992
    .4byte  move_RENTA_OPEN_POSE_A, move_BAHN_WIN_POSE_D, move_JANE_WIN_POSE_B                      # 2995
    .4byte  move_TA_GU_HIP, move_TA_UPPER_HIP, move_DEMO_HELI_A_01                                  # 2998
    .4byte  move_DEMO_HELI_A_01, move_DEMO_HELI_A_01, move_DEMO_HELI_A_01                           # 3001

move_AB_021:                            # 1
    move 0x86800000, 0, 0
      frames 18, 19, 40
      attack 9, 2, 14, 0, 0, 0x30010, 7
      blow_kind 0x80010000
      events
    at_effect 13, 0x20003, 9
    at_sound 15, sd_kaiten1_22
    at_end

move_AFP_381_01:                        # 2
    move 0x84800000, 0, 0x7F
      frames 16, 19, 45
      attack 5, 1, 15, 0, 0, 0x11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 12, sd_kaiten1_22
    at_end

move_AFP_381_02:                        # 3
    move 0x84800000, 0x7F, 0
      frames 13, 16, 39
      attack 5, 0, 14, 32768, 0, 0x4020000
      blow_kind 0x80A00000
      events
    at_sound 9, sd_kaiten1_22
    at_hand 20, 0, 2, 30
    at_hand 20, 1, 2, 30
    at_end

move_AIFT_022_NA:                       # 4
    move 0x87002000, 0, 0
      frames 10, 145, 145
      throw 50, M_AIFT_022_YA, 0x638E, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 4
    at_sound 10, sd_kaiten1_22
    at_voice 80, 1
    at_state 98, 23
    at_sound 100, sd_bakuten1_22
    at_end

move_AIFT_022_YA:                       # 5
    move 0x87021800, 0, 4
      lands_at 113, 0x6AAA
      events
    at_face 1, 1
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_effect 97, 0x30003, 9
    at_state 98, 23
    at_wall_hit 101, 1, M_DMY_TA_DOWN_B, 55
    at_effect 102, 0, 9
    at_wall_hit 109, 0, M_DMY_TA_DOWN_B, 0
    at_sound 113, sd_Down05_16
    at_effect 113, 5, 9
    at_end

# Also AIRZ_NAGE_MISS2 (1304).
move_AIRZ_NAGE_MISS:                    # 6
    move 0x8C8A0000, 0, 4, 1
      frames 33, 36, 110
      attack 34, 3, 10, 32768, 0, 0x20013, 9
      jump 0, 1, 35, 37, 0.22, 0.0, 1.0
      throw_on_hit M_FRAN_JU_N
      events
    at_voice 10, 2
    at_sound 38, sd_Khit6_22
    at_hurt 38, 10
    at_lie_down 42
    at_end

move_AIRZ_NAGE_MISS_2:                  # 7
    move 0x8C8A0000, 0, 4, 1
      frames 33, 36, 110
      attack 34, 3, 10, 32768, 0, 0x20013, 9
      jump 0, 1, 35, 37, 0.22, 0.0, 1.0
      throw_on_hit M_HDSH_N
      events
    at_voice 1, 2
    at_sound 38, sd_Khit6_22
    at_hurt 38, 10
    at_lie_down 42
    at_end

move_AI_KOBI_WPU:                       # 8
    move 0x84800000, 0, 0
      frames 13, 15, 36
      attack 39, 1, 15, 0, 0, 0x40011
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 0, 10
    at_status 1, 3
    at_sound 10, sd_motion4e_44
    at_no_status 13, 3
    at_end

move_AI_PU_01_VF3:                      # 9
    move 0x84800000, 0, 0
      frames 9, 11, 23
      attack 5, 0, 10, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 8
    at_hand 1, 1, 2, 4
    at_sound 8, sd_motion4e_44
    at_end

move_AI_PU_03_VF3:                      # 10
    move 0x84800000, 0x7F, 0
      frames 8, 9, 24
      attack 27, 0, 10, 0, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 1, 1, 8
    at_hand 1, 0, 2, 4
    at_sound 7, sd_motion4e_44
    at_end

move_AI_PU_04_VF3:                      # 11
    move 0x84800400, 0, 0
      frames 16, 18, 42
      attack 26, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 5
    at_hand 7, 1, 1, 12
    at_sound 14, sd_motion4e_44
    at_hand 18, 0, 0, 27
    at_hand 22, 1, 0, 27
    at_flip_mirror 27
    at_end

move_AI_SY_KI_CYC:                      # 12
    move 0x94800000, 0x7F, 0x80, 0x8000
      frames 19, 23, 54
      attack 15, 2, 20, 0, 0x4000, 0x3002A
      blow_kind 0x1000
      events
    at_hand 1, 0, 0, 8
    at_hand 1, 1, 0, 8
    at_voice 12, 1
    at_sound 22, sd_Sonic03_16
    at_end

move_AKIRA_KI_00_13:                    # 13
    move 0x8C800000, 0, 0
      frames 13, 15, 47
      attack 10, 1, 20, 32768, -0x1C71, 0x2000A, 1
      blow_kind 0x440000
      events
    at_effect 9, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_AKIRA_KI_01:                       # 14
    move 0x8C800000, 0, 0
      frames 11, 14, 40
      attack 9, 1, 40, 32768, 0, 0x20014, 6
      blow_kind 0x80440000
      events
    at_sound 7, sd_kaiten1_22
    at_effect 9, 0x20003, 9
    at_end

move_AKIRA_TA_KAMAE_VF3:                # 15
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 2, 30
    at_hand 1, 1, 2, 30
    at_hand 31, 0, 1, 60
    at_hand 31, 1, 1, 60
    at_end

move_AK_CANCEL:                         # 16
    move 0x80000000, 0x7F, 0
      frames 1, 1, 10
      events
    at_end

move_AK_COMBO01_DW:                     # 17
    move 0x87020900, 0x7F, 0x7F
      turned -0x2AAA
      events
    at_sound 30, sd_Down05_16
    at_effect 30, 5, 9
    at_end

move_AK_COMBO01_NA:                     # 18
    move 0x87002000, 0x7F, 0
      frames 17, 18, 66
      throw 21, M_AK_COMBO01_YA, 0x5C71, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 14, 0
    at_state 18, 23
    at_hand 40, 0, 1, 55
    at_hand 50, 1, 1, 55
    at_end

move_AK_COMBO01_YA:                     # 19
    move 0x87001800, 0x7F, 0
      frames 1, 60, 60
      lands_at 17, 0x71C7
      choice 3, 18, M_AK_COMBO01_DW
      events
    at_face 1, 1
    at_sound 17, sd_Khit1_22
    at_part_effect 17, 1
    at_state 18, 23
    at_face 40, 0
    at_end

move_AK_COMBO02_NA:                     # 20
    move 0x86002800, 0x7F, 0
      frames 19, 20, 53
      throw 34, M_AK_COMBO02_YA, 0x6000, 0, 10
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_voice 15, 1
    at_state 20, 23
    at_hand 30, 0, 1, 45
    at_hand 30, 1, 1, 45
    at_end

move_AK_COMBO02_YA:                     # 21
    move 0x87021900, 0x7F, 0x7F
      lands_at 19, -0x238F
      events
    at_face 1, 1
    at_sound 19, sd_Khit1_22
    at_part_effect 19, 1
    at_state 20, 23
    at_wall_hit 21, 1, M_DMY_TA_DOWN_B, 10
    at_wall_hit 38, 0, M_DMY_TA_DOWN_B, 0
    at_sound 47, sd_Down05_16
    at_lie_down 47
    at_down_time 47, 42
    at_effect 47, 5, 9
    at_end

move_AK_COMBO_00_VF3:                   # 22
    move 0x84800000, 0, 0
      frames 19, 21, 50
      attack 5, 1, 18, 32768, 0, 0x11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 0, 16
    at_hand 1, 1, 0, 16
    at_voice 15, 0
    at_shake 18, 0.1
    at_sound 18, 0
    at_sound 17, sd_motion4e_44
    at_hand 36, 0, 1, 46
    at_hand 36, 1, 1, 46
    at_end

move_AK_FB_CHG_ACT:                     # 23
    move 0x86002000, 0, 0
      frames 1, 30, 30
      throw 0, M_AK_FB_CHG_YA, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_sound 10, sd_kaiten1_22
    at_state 22, 23
    at_hand 25, 0, 1, 35
    at_hand 25, 1, 1, 35
    at_end

move_AK_FB_CHG_YA:                      # 24
    move 0x87001800, 0, 0
      frames 1, 30, 30
      lands_at 30, -0x8000
      events
    at_status 21, 24
    at_state 22, 23
    at_end

move_AK_GU_HAZUSARE:                    # 25
    move 0x84000000, 0, 0
      frames 1, 2, 40
      events
    at_status 20, 24
    at_end

move_AK_GU_PU_L:                        # 26
    move 0x80040000, 3, 0, 1
      frames 1, 10, 19
      stop

move_AK_GU_PU_R:                        # 27
    move 0x80040000, 3, 0, 1
      frames 1, 10, 19
      stop

move_AK_JUS_KI_01:                      # 28
    move 0x8C880000, 0, 0
      frames 12, 14, 36
      attack 10, 3, 24, 32768, 0, 0x20025
      jump 0, 1, 8, 18, 1.07, 0.0, 1.0
      events
    at_sound 10, sd_kaiten1_22
    at_end

move_AK_RKI_SYO_L_SY_TSU:               # 29
    move 0x95800800, 0x80, 0x80
      frames 15, 18, 50
      attack 9, 2, 19, 32768, 0, 0x30003
      blow_kind 0x80010000
      events
    at_effect 6, 0x20003, 9
    at_sound 9, sd_kaiten1_22
    at_end

move_AK_SY_KAMAE:                       # 30
    move 0x10400000, 0x80, 0x80
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_AK_SY_PU_SYO_L_VF3:                # 31
    move 0x90800000, 0x80, 0x80
      frames 10, 11, 24
      attack 5, 6, 10, 0, 0, 0x10002, 1
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_AK_SY_TA:                          # 32
    move 0x30000000, 0, 0x80
      stop

move_AK_SY_TA_B:                        # 33
    move 0x44300000, 0x80, 0
      stop

move_AK_SY_TA_F:                        # 34
    move 0x44200000, 0x80, 0
      stop

move_AK_SY_WALK_B00:                    # 35
    move 0x14300000, 0x82, 0x82
      stop

move_AK_SY_WALK_B01:                    # 36
    move 0x15300000, 0x82, 0x82
      stop

move_AK_SY_WALK_F00:                    # 37
    move 0x14200000, 0x81, 0x81
      stop

move_AK_SY_WALK_F01:                    # 38
    move 0x14200000, 0x81, 0x81
      frames 1, 18, 18
      stop

move_AK_TA_B_00:                        # 39
    move 0x25000000, 0, 0
      frames 1, 6, 14
      stop

move_AK_TA_F_00:                        # 40
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_AK_TA_KAMAE:                       # 41
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# No number leads here. A move of 22 frames that takes status 27 away at frame 8, with no attack and no
# sound; no used move is like it. It lies between AK_TA_KAMAE and AK_TA_SY, where the moves still lie
# in the order of their names.
unused_after_AK_TA_KAMAE:
    move 0x84000010, 0, 0
      frames 1, 7, 22
      events
    at_no_status 8, 27
    at_end

move_AK_TA_SY:                          # 42
    move 0x20000000, 0x80, 0
      stop

move_AK_TA_SY_B:                        # 43
    move 0x54300000, 0, 0x80
      stop

move_AK_TA_SY_F:                        # 44
    move 0x54200000, 0, 0x80
      stop

move_AK_TA_WALK_B:                      # 45
    move 0x4300000, 2, 2
      stop

move_AK_TA_WALK_BS:                     # 46
    move 0x4300000, 0, 2
      stop

move_AK_UPPER1:                         # 47
    move 0x85800000, 0, 0
      frames 17, 20, 42
      attack 5, 1, 35, 8192, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_motion4e_44
    at_shake 16, 0.15
    at_sound 16, 0
    at_end

move_AK_WALKFS_04:                      # 48
    move 0x44200000, 0, 1
      stop

move_AK_WALKF_04:                       # 49
    move 0x4200000, 1, 1
      stop

move_AK_YOKO_NAGE_L_NA:                 # 50
    move 0x83002400, 0, 0
      frames 15, 66, 66
      throw 10, M_AK_YOKO_NAGE_L_YA, 0x4000, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x40001000
      events
    at_voice 1, 7
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_state 29, 23
    at_flip_mirror 55
    at_end

move_AK_YOKO_NAGE_L_YA:                 # 51
    move 0x87021800, 0, 4
      frames 10, 59, 59
      lands_at 44, 0x4000
      events
    at_face 1, 1
    at_hand 17, 0, 0, 26
    at_hand 17, 1, 0, 26
    at_sound 25, sd_cannon02_16
    at_sound 25, sd_Khit1_22
    at_hurt 25, 30
    at_part_effect 26, 1
    at_effect 27, 0x30003, 9
    at_state 29, 23
    at_wall_hit 30, 1, M_DMY_TA_DOWN_B, 15
    at_effect 33, 0, 9
    at_wall_hit 37, 0, M_DMY_TA_DOWN_B, 0
    at_sound 44, sd_Down05_16
    at_effect 44, 5, 9
    at_hand 49, 0, 1, 59
    at_hand 49, 1, 1, 59
    at_end

move_AK_YOKO_NAGE_R_NA:                 # 52
    move 0x83002000, 0, 0
      frames 15, 66, 66
      throw 10, M_AK_YOKO_NAGE_R_YA, -0x4000, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x40002000
      events
    at_voice 1, 7
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_state 29, 23
    at_end

move_AK_YOKO_NAGE_R_YA:                 # 53
    move 0x87021800, 0, 4
      frames 10, 59, 59
      lands_at 44, -0x4000
      events
    at_face 1, 1
    at_hand 17, 0, 0, 26
    at_hand 17, 1, 0, 26
    at_sound 25, sd_cannon02_16
    at_sound 25, sd_Khit1_22
    at_hurt 25, 30
    at_part_effect 26, 1
    at_effect 27, 0x30003, 9
    at_state 29, 23
    at_wall_hit 30, 1, M_DMY_TA_DOWN_B, 15
    at_effect 33, 0, 9
    at_wall_hit 37, 0, M_DMY_TA_DOWN_B, 0
    at_sound 44, sd_Down05_16
    at_effect 44, 5, 9
    at_hand 49, 0, 1, 59
    at_hand 49, 1, 1, 59
    at_end

move_ARM_BREAK_N:                       # 54
    move 0x86002000, 0, 0
      frames 10, 131, 131
      throw 45, M_ARM_BREAK_Y, 0x51C7, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 4
    at_state 90, 23
    at_hand 120, 0, 1, 131
    at_hand 120, 1, 1, 131
    at_end

# Also DMY_ARM_BREAK_Y (2688).
move_ARM_BREAK_Y:                       # 55
    move 0x87021800, 0, 4
      lands_at 55, 0x5C71
      events
    at_face 1, 1
    at_sound 20, sd_submission01_22
    at_part_effect 30, 1
    at_sound 40, sd_kaiten1_22
    at_sound 55, sd_Down05_16
    at_effect 55, 5, 9
    at_state 90, 23
    at_end

move_ARPD_062_NA:                       # 56
    move 0x87002C00, 0, 0
      frames 20, 60, 60
      throw 10, M_ARPD_062_YA, 0x1555, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x4000
      events
    at_sound 10, sd_kaiten1_22
    at_voice 10, 7
    at_state 28, 23
    at_flip_mirror 50
    at_end

move_ARPD_062_YA:                       # 57
    move 0x86001400, 0, 0
      frames 1, 94, 94
      lands_at 27, -0x71C8
      choice 3, 28, M_ARPD_062_YA_DW
      events
    at_face 1, 1
    at_sound 27, sd_Down05_16
    at_effect 27, 5, 9
    at_state 28, 23
    at_face 40, 0
    at_flip_mirror 50
    at_status 60, 24
    at_end

move_ARPD_062_YA_DW:                    # 58
    move 0x86020900, 0x7F, 0x7F
      turned -0x5555
      stop

move_ASHI_00_N_WA:                      # 59
    move 0x87002800, 0x7F, 0
      frames 1, 68, 71
      throw 25, M_ASHI_00_Y_WA, -0x2000, 0, 10
      events
    at_voice 1, 5
    at_state 54, 23
    at_end

move_ASHI_00_Y_WA:                      # 60
    move 0x85021000, 0x7F, 4
      lands_at 52
      events
    at_face 1, 1
    at_sound 28, sd_Khit1_22
    at_sound 29, sd_bakuten1_22
    at_effect 30, 0x30003, 9
    at_effect 40, 0, 9
    at_sound 52, sd_Down05_16
    at_effect 52, 5, 9
    at_state 54, 23
    at_end

move_ATAMA_N:                           # 61
    move 0x85002000, 0, 0
      frames 6, 95, 95
      throw 0, M_ATAMA_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 5
    at_turn 20, 0x4000
    at_sound 88, sd_motion4e_44
    at_state 95, 23
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_end

move_ATAMA_Y:                           # 62
    move 0x87001800, 0, 0
      frames 6, 96, 156
      mash 97, 141, 699, 45
      lands_at 69, 0x4000, 1
      events
    at_face 1, 1
    at_state 95, 23
    at_wall_hit 95, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 130, 0, M_DMY_TA_DOWN_B, 0
    at_face 142, 0
    at_end

move_ATOM_N:                            # 63
    move 0x85002000, 0, 0
      frames 10, 180, 180
      throw 60, M_ATOM_Y, 0, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 60, sd_motion4e_44
    at_state 150, 23
    at_hand 170, 0, 1, 192
    at_hand 170, 1, 1, 192
    at_end

move_ATOM_SY_N:                         # 64
    move 0x85002000, 0, 0
      frames 10, 180, 180
      throw 60, M_ATOM_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 90, sd_motion4e_44
    at_hand 170, 0, 1, 192
    at_hand 170, 1, 1, 192
    at_end

move_ATOM_Y:                            # 65
    move 0x85021100, 0, 0x7F
      lands_at 100
      events
    at_face 1, 1
    at_sound 100, sd_Down05_16
    at_sound 146, sd_Down05_16
    at_effect 146, 5, 9
    at_state 150, 23
    at_end

move_ATTA_GU_N:                         # 66
    move 0x87002000, 0, 0
      frames 10, 60, 60
      throw 0, M_ATTA_GU_Y2, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_state 47, 23
    at_sound 48, sd_motion4e_44
    at_hand 60, 0, 1, 82
    at_hand 60, 1, 1, 82
    at_end

move_ATTA_GU_Y:                         # 67
    move 0x87001800, 0, 0
      frames 10, 44, 65535
      lands_at 40, -0x4000, 1
      events
    at_face 1, 1
    at_state 47, 23
    at_wall_hit 47, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 85, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_BACK_BL_00_VF3:                    # 68
    move 0x94800000, 0, 0x80
      frames 16, 17, 46
      attack 5, 2, 20, 32768, -0x2000, 0x4000010
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_kaiten1_22
    at_end

move_BACK_BST_N:                        # 69
    move 0x85002000, 0, 0
      frames 10, 200, 200
      throw 10, M_BACK_BST_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x80000
      events
    at_voice 10, 5
    at_voice 95, 1
    at_state 151, 23
    at_end

# Also DMY_BACK_BST_Y (2696).
move_BACK_BST_Y:                        # 70
    move 0x87021800, 0, 4
      lands_at 179, -0x8000
      break_fall 175, 1, 999, 2
      events
    at_face 1, 1
    at_sound 40, sd_kaiten1_22
    at_sound 95, sd_submission01_8
    at_part_effect 95, 1
    at_hurt 95, 40
    at_sound 150, sd_kaiten1_22
    at_state 151, 23
    at_wall_hit 152, 1, M_DMY_TA_DOWN_B, 10
    at_wall_hit 162, 0, M_DMY_TA_DOWN_B, 0
    at_shake 178, 0.08
    at_sound 179, sd_Down05_16
    at_end

move_BACK_DROP_N:                       # 71
    move 0x87002000, 0, 0
      frames 10, 180, 180
      throw 60, M_BACK_DROP_Y, -0x8000, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_hand 120, 0, 1, 142
    at_hand 120, 1, 1, 142
    at_end

move_BACK_DROP_Y:                       # 74
    move 0x87021000, 0, 4
      lands_at 109, -0x4000
      events
    at_face 1, 1
    at_sound 78, sd_motion4e_44
    at_sound 109, sd_Down05_16
    at_effect 109, 5, 9
    at_end

move_BACK_DROP_SHA_N:                   # 72
    move 0x87002000, 0x80, 0
      frames 10, 180, 180
      throw 60, M_BACK_DROP_SHA_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_hand 120, 0, 1, 142
    at_hand 120, 1, 1, 142
    at_end

move_BACK_DROP_SHA_Y:                   # 73
    move 0x87021000, 0, 4
      lands_at 109, -0x4000
      events
    at_face 1, 1
    at_sound 78, sd_motion4e_44
    at_sound 109, sd_Down05_16
    at_effect 109, 5, 9
    at_end

# Also BAN_FURI_EP_N (2990).
move_BAN_FURI_N:                        # 75
    move 0x85002800, 0, 0
      frames 6, 8, 56
      throw 0, M_BAN_FURI_Y2, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 4
    at_sound 38, sd_motion4e_44
    at_state 40, 23
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_BAN_FURI_Y:                        # 76
    move 0x85001000, 0, 0x7F
      frames 6, 50, 65535
      lands_at 50, 0, 1
      events
    at_face 1, 1
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_end

move_BAN_KATUAGE_N:                     # 77
    move 0x85002800, 0, 0
      frames 1, 220, 220
      throw 40, M_BAN_KATUAGE_Y, 0, 0, 10
      events
    at_voice 1, 4
    at_end

move_BAN_KATUAGE_Y:                     # 78
    move 0x87021800, 0, 4
      lands_at 190, -0x4000
      events
    at_face 1, 1
    at_hand 1, 1, 2, 50
    at_hand 1, 0, 2, 50
    at_sound 95, sd_Khit1_22
    at_hurt 95, 20
    at_sound 170, sd_kaiten1_22
    at_sound 190, sd_Down05_16
    at_end

move_BA_00:                             # 79
    move 0x84800000, 0, 0, 0x20000000
      frames 12, 14, 56
      attack 20, 1, 80, 32768, 0, 0x60024, 5, 0, 34
      damage_by_distance 20, 0.9, 1.55, 40, 1.15
      blow_kind 0x4000000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_shake 11, 0.1
    at_sound 11, 0
    at_voice 12, 2
    at_hand 30, 0, 1, 50
    at_hand 30, 1, 1, 50
    at_no_state 32, 2
    at_end

# Also DMY_BA_02_N (2891).
move_BA_02_N:                           # 80
    move 0x87002800, 0, 0
      frames 20, 109, 109
      throw 25, M_BA_02_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 40, 23
    at_end

# Also DMY_BA_02_Y (2892).
move_BA_02_Y:                           # 81
    move 0x8D021000, 0, 4
      lands_at 68
      break_fall 64, 1, 999, 20
      events
    at_hurt 33, 25
    at_sound 33, sd_ArmerBreak01
    at_sound 33, sd_Newhit_01
    at_state 33, 23
    at_wall_hit 34, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 59, 0, M_DMY_TA_DOWN_B, 0
    at_sound 68, sd_Down05_16
    at_effect 68, 5, 9
    at_end

move_BM_NAGE_N:                         # 84
    move 0x85002800, 0, 0
      frames 10, 160, 160
      throw 25, M_BM_NAGE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 10, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_hand 92, 0, 1, 104
    at_hand 92, 1, 1, 104
    at_sound 138, sd_kaiten1_22
    at_end

move_BM_NAGE_Y:                         # 85
    move 0x85021000, 0, 4
      lands_at 142
      events
    at_face 1, 1
    at_sound 80, sd_submission01_22
    at_part_effect 80, 3
    at_hurt 90, 30
    at_sound 142, sd_Down05_16
    at_effect 142, 5, 9
    at_end

move_BOWL_N:                            # 86
    move 0x85002000, 0, 0
      frames 10, 170, 170
      throw 50, M_BOWL_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_voice 85, 3
    at_sound 104, sd_motion4e_44
    at_state 116, 23
    at_hand 125, 0, 1, 147
    at_hand 125, 1, 1, 147
    at_end

move_BOWL_Y:                            # 87
    move 0x87021800, 0, 4
      lands_at 165, -0x8000
      events
    at_face 1, 1
    at_state 116, 23
    at_wall_hit 116, 1, M_DMY_TA_DOWN_B, 50, 0xA02F00
    at_sound 120, sd_kaiten1_22
    at_sound 130, sd_kaiten1_22
    at_sound 140, sd_kaiten1_22
    at_sound 150, sd_kaiten1_22
    at_wall_hit 150, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_DMY_BRA_N:                         # 2705
    move 0x85022000, 0, 4
      frames 10, 143, 143
      throw 50, M_DMY_BRA_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 48, sd_motion4e_44
    at_sound 108, sd_motion4e_44
    at_state 117, 23
    at_lie_down 117
    at_status 117, 16
    at_hand 130, 0, 1, 143
    at_hand 130, 1, 1, 143
    at_end

move_BRA_N:                             # 88
    move 0x85022000, 0, 4
      frames 10, 143, 143
      throw 50, M_BRA_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 48, sd_motion4e_44
    at_sound 108, sd_motion4e_44
    at_state 117, 23
    at_lie_down 117
    at_status 117, 16
    at_hand 130, 0, 1, 143
    at_hand 130, 1, 1, 143
    at_end

# Also DMY_BRA_Y (2706), DMY_KU_BRA_Y (2894).
move_BRA_Y:                             # 89
    move 0x87021800, 0, 4
      lands_at 117, -0x8000
      events
    at_face 1, 1
    at_state 117, 23
    at_sound 117, sd_Down05_16
    at_effect 117, 5, 9
    at_end

move_BUTUKE_N:                          # 90
    move 0x85002800, 0, 0
      frames 10, 58, 58
      throw 0, M_BUTUKE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 20, sd_kaiten1_22
    at_state 26, 23
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_BUTUKE_Y:                          # 91
    move 0x85001000, 0, 0
      lands_at 26
      frames 10, 70, 70
      events
    at_face 1, 1
    at_state 26, 23
    at_wall_hit 32, 1, M_DMY_TA_DOWN_B, 20
    at_end

move_CHABU_PUNCH:                       # 92
    move 0x84800000, 0, 0
      frames 27, 29, 52
      attack 40, 1, 32, 0, 0, 0xA0014, 6, 5, 27
      events
    at_hand 1, 0, 2, 12
    at_hand 1, 1, 2, 12
    at_voice 19, 1
    at_trail 20, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 20, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_motion4e_44
    at_effect 36, 0x20, 9
    at_hand 45, 0, 1, 52
    at_hand 45, 1, 1, 52
    at_end

move_COCO_MIR_NA:                       # 93
    move 0x87002000, 0, 0
      frames 15, 131, 131
      throw 10, M_COCO_MIR_YA, -0x2000, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 7
    at_effect 34, 0x10003, 9
    at_effect 44, 0, 9
    at_sound 55, sd_kaiten1_22
    at_hand 63, 1, 0, 130
    at_state 72, 23
    at_hand 115, 0, 0, 130
    at_end

move_COCO_MIR_YA:                       # 94
    move 0x87021800, 0, 4
      lands_at 107, 0x6000
      events
    at_face 1, 1
    at_sound 60, sd_cannon02_16
    at_hurt 61, 40
    at_part_effect 61, 3
    at_sound 68, sd_submission01_22
    at_sound 68, sd_Khit1_22
    at_state 72, 23
    at_sound 107, sd_Down05_16
    at_effect 107, 5, 9
    at_end

move_COCO_NA:                           # 95
    move 0x87002000, 0, 0
      frames 15, 131, 131
      throw 10, M_COCO_YA, 0x2000, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 7
    at_effect 34, 0x20003, 9
    at_effect 44, 0, 9
    at_sound 55, sd_kaiten1_22
    at_hand 63, 1, 0, 130
    at_state 72, 23
    at_hand 115, 0, 0, 130
    at_end

move_COCO_YA:                           # 96
    move 0x87021800, 0, 4
      lands_at 107, -0x6000
      events
    at_face 1, 1
    at_sound 60, sd_cannon02_16
    at_hurt 61, 40
    at_part_effect 61, 3
    at_sound 68, sd_submission01_22
    at_sound 68, sd_Khit1_22
    at_state 72, 23
    at_sound 107, sd_Down05_16
    at_effect 107, 5, 9
    at_end

move_COM_HIZA_N:                        # 97
    move 0x85002000, 0, 0
      frames 10, 41, 70
      throw 24, M_COM_HIZA_Y, 0, 1, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 36, sd_kaiten1_22
    at_end

move_COM_HIZA_Y:                        # 98
    move 0x87021800, 0, 4
      lands_at 40, -0x8000
      events
    at_face 1, 1
    at_sound 39, sd_cannon02_16
    at_sound 40, sd_hit07
    at_sound 80, sd_Down05_16
    at_effect 80, 5, 9
    at_end

move_CURINCH_KI1_N:                     # 99
    move 0x85002400, 0, 0
      frames 1, 70, 70
      throw 18, M_CURINCH_KI1_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 10, 0x40002000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_sound 29, sd_kaiten1_22
    at_flip_mirror 40
    at_state 50, 23
    at_end

move_CURINCH_KI1_Y:                     # 100
    move 0x87021C00, 0, 4
      lands_at 58, -0x8000
      break_fall 54, 1, 999, 18
      events
    at_face 1, 1
    at_sound 32, sd_cannon02_16
    at_sound 32, sd_Newhit_01
    at_sound 33, sd_hit07
    at_state 50, 23
    at_sound 63, sd_Down05_16
    at_flip_mirror 63
    at_effect 63, 5, 9
    at_status 70, 16
    at_end

move_CURINCH_N:                         # 101
    move 0x87002800, 0, 0
      frames 10, 45, 94
      throw 25, M_CURINCH_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 5
    at_trail 30, 0, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_state 65, 23
    at_end

move_CURINCH_Y:                         # 106
    move 0x85021100, 0, 0x7F
      lands_at 43, -0x8000
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 43, sd_cannon02_16
    at_hand 43, 0, 0, 53
    at_hand 43, 1, 0, 53
    at_voice 44, 18
    at_state 65, 23
    at_turn 65, -0x8000
    at_sound 92, sd_Down05_16
    at_effect 92, 5, 9
    at_end

move_CURINCH_PU1_N:                     # 102
    move 0x87002800, 0x7F, 0
      frames 1, 31, 94
      throw 15, M_CURINCH_PU1_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 10, 0x40001000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_trail 33, 0, 255, 13, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 37, sd_motion4e_44
    at_state 60, 23
    at_end

move_CURINCH_PU1_Y:                     # 103
    move 0x87021100, 0x7F, 0x7F
      lands_at 39, -0x8000
      events
    at_face 1, 1
    at_hand 20, 0, 1, 30
    at_hand 20, 1, 1, 30
    at_sound 39, sd_cannon02_16
    at_voice 40, 18
    at_hand 50, 0, 0, 60
    at_hand 50, 1, 0, 60
    at_state 60, 23
    at_sound 90, sd_Down05_16
    at_effect 91, 5, 9
    at_status 95, 16
    at_end

move_CURINCH_PU2_N:                     # 104
    move 0x85002400, 0, 0
      frames 1, 89, 89
      throw 15, M_CURINCH_PU2_Y, 0, 0, 10
      events
    at_voice 10, 5
    at_state 62, 23
    at_flip_mirror 80
    at_end

move_CURINCH_PU2_Y:                     # 105
    move 0x87021800, 0, 4
      lands_at 59, -0x8000
      events
    at_face 1, 1
    at_state 62, 23
    at_sound 80, sd_Down05_16
    at_effect 80, 5, 9
    at_end

move_DAT_BAHN_ATK:                      # 107
    move 0x84080200, 0x7F, 0
      frames 0, 70, 70
      events
    at_face 1, 0
    at_no_status 50, 22
    at_end

move_DAT_BAHN_KICK:                     # 108
    move 0x84800000, 0, 0
      frames 19, 20, 79
      attack 10, 4, 14, 32768, 0, 0x20007
      leap -0.5, 0.0, 1.2, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 10, 0x10003, 9
    at_voice 15, 1
    at_sound 17, sd_kaiten1_22
    at_end

move_DAT_BAHN_MISS:                     # 109
    move 0x8C880200, 0, 0
      frames 40, 41, 90
      attack 21, 4, 30, 32768, 0, 0x20007
      jump 0, 7, 37, 39, 1.0, 0.0, 1.0
      leap -0.5, 0.0, 1.3, 34, 1
      choice 1, 42, M_DAT_BAHN_ATK
      events
    at_voice 10, 1
    at_face 40, 1
    at_sound 41, sd_Khit6_22
    at_no_status 42, 22
    at_end

move_DAT_FUMITUKE:                      # 110
    move 0x84800200, 0, 0
      frames 33, 34, 80
      attack 9, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 2, 0x20003, 9
    at_sound 30, sd_kaiten1_22
    at_shake 33, 0.08
    at_end

move_DAT_GUITAR:                        # 111
    move 0x84800000, 0, 0
      frames 29, 31, 70
      attack 5, 4, 14, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 25, 0
    at_sound 27, sd_motion4e_44
    at_weapon 60, 0, 18
    at_end

move_DAT_GUITAR00:                      # 112
    move 0x84800000, 0, 0
      frames 25, 26, 67
      attack 5, 4, 14, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_weapon 60, 0, 18
    at_end

move_DAT_GUITAR01_ATK:                  # 113
    move 0x8C080200, 0, 0
      frames 0, 1, 66
      events
    at_face 1, 0
    at_weapon 1, 1, 18
    at_no_status 40, 22
    at_weapon 50, 0, 18
    at_end

move_DAT_GUITAR01_MISS:                 # 114
    move 0x8C880200, 0, 0
      frames 39, 40, 110
      attack 5, 4, 30, 32768, 0, 0x20007
      jump 0, 1, 16, 38, 0.79, 0.0, 1.0
      leap -1.5, 0.0, 1.2, 34, 1
      choice 1, 41, M_DAT_GUITAR01_ATK
      events
    at_weapon 9, 1, 18
    at_voice 10, 1
    at_sound 36, sd_Khit6_22
    at_face 36, 1
    at_no_status 42, 22
    at_weapon 100, 0, 18
    at_face 100, 0
    at_end

move_DAT_HIP2_ATK:                      # 115
    move 0x84080200, 0x7F, 0
      frames 0, 63, 63
      events
    at_face 1, 0
    at_effect 1, 5, 9
    at_no_status 54, 22
    at_end

move_DAT_HIP2_MISS:                     # 116
    move 0x8C880200, 0, 0
      frames 38, 39, 130
      attack 34, 4, 35, 32768, 0, 0x20007
      jump 0, 7, 36, 37, 0.79, 0.0, 1.0
      leap -0.5, 0.0, 1.2, 38, 1
      choice 1, 40, M_DAT_HIP2_ATK
      events
    at_voice 10, 1
    at_sound 38, sd_Khit6_22
    at_no_status 39, 22
    at_status 90, 24
    at_face 129, 0
    at_end

move_DAT_JUPU_ATK:                      # 117
    move 0x8C080200, 0, 0
      frames 0, 60, 60
      events
    at_face 1, 0
    at_no_status 59, 22
    at_end

move_DAT_JUPU_MISS:                     # 118
    move 0x8C880200, 0, 0
      frames 40, 41, 120
      attack 5, 4, 30, 32768, 0, 0x20007
      jump 0, 1, 20, 37, 0.79, 0.0, 1.0
      leap -0.5, 0.0, 1.2, 34, 1
      choice 1, 42, M_DAT_JUPU_ATK
      events
    at_voice 10, 1
    at_face 40, 1
    at_sound 41, sd_Khit6_22
    at_no_status 41, 22
    at_face 110, 0
    at_end

move_DAT_KAKATO_JAP:                    # 119
    move 0x84800000, 0, 0
      frames 13, 15, 58
      attack 10, 4, 14, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 15
    at_sound 11, sd_kaiten1_22
    at_end

move_DAT_MUNE_ATK:                      # 120
    move 0x84080200, 0x7F, 0
      frames 0, 64, 64
      events
    at_face 1, 0
    at_no_status 54, 22
    at_end

move_DAT_MUNE_MISS:                     # 121
    move 0x8C880200, 0, 0
      frames 36, 37, 120
      attack 20, 4, 30, 32768, 0, 0x20007
      jump 0, 7, 34, 35, 0.79, 0.0, 1.0
      leap -0.5, 0.0, 1.2, 34, 1
      choice 1, 37, M_DAT_MUNE_ATK
      events
    at_voice 10, 1
    at_face 35, 1
    at_sound 36, sd_Khit6_22
    at_no_status 39, 22
    at_face 110, 0
    at_end

move_DAT_ONIFUMI:                       # 122
    move 0x84800000, 0, 0
      frames 27, 28, 70
      attack 10, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 22, 7
    at_sound 24, sd_kaiten1_22
    at_shake 27, 0.08
    at_end

move_DAT_PKY_BOAD:                      # 123
    move 0x81800200, 0, 0
      frames 16, 19, 70
      attack 5, 4, 20, 32768, 0, 0x20007, 9
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 7, 1, 18
    at_voice 14, 3
    at_sound 16, sd_motion4e_44
    at_weapon 45, 0, 18
    at_end

move_DAT_PKY_FUMI00:                    # 124
    move 0x84800200, 0, 0
      frames 27, 28, 63
      attack 9, 4, 10, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 2, 0x20003, 9
    at_voice 23, 3
    at_sound 25, sd_kaiten1_22
    at_end

move_DAT_PKY_FUMI01:                    # 125
    move 0x84800200, 0, 0
      frames 31, 32, 74
      attack 9, 4, 5, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 5, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 2, 0x20003, 9
    at_voice 28, 1
    at_sound 30, sd_kaiten1_22
    at_end

move_DAT_PKY_FUMI02:                    # 126
    move 0x84800200, 0, 0
      frames 31, 32, 74
      attack 9, 4, 5, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 5, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 2, 0x20003, 9
    at_voice 28, 1
    at_sound 30, sd_kaiten1_22
    at_end

move_DAT_PUNCH_00:                      # 127
    move 0x84800200, 0, 0
      frames 19, 20, 59
      attack 6, 4, 10, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 1
    at_sound 17, sd_motion4e_44
    at_end

move_DAT_PUNCH_11:                      # 128
    move 0x84800200, 0, 0
      frames 18, 20, 59
      attack 5, 4, 10, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 0
    at_no_status 17, 22
    at_sound 18, sd_motion4e_44
    at_end

move_DAT_PUNCH_BAS:                     # 129
    move 0x84800000, 0, 0
      frames 29, 30, 60
      attack 5, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 25, sd_motion4e_44
    at_end

move_DAT_PUNCH_HNY01:                   # 130
    move 0x8C800200, 0, 0
      frames 23, 24, 59
      attack 5, 4, 5, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 19, 13
    at_sound 21, sd_motion4e_44
    at_no_status 26, 4
    at_end

move_DAT_PUNCH_HNY02:                   # 131
    move 0x8C800200, 0, 0
      frames 17, 18, 66
      attack 6, 4, 5, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 13, 13
    at_sound 15, sd_motion4e_44
    at_no_status 20, 4
    at_end

move_DAT_PUNCH_HNY03:                   # 132
    move 0x8C800200, 0, 0
      frames 15, 16, 62
      attack 5, 4, 5, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 13
    at_sound 13, sd_motion4e_44
    at_no_status 18, 4
    at_end

move_DAT_ROLL_ATK:                      # 133
    move 0x84080200, 0x7F, 0
      frames 0, 61, 61
      events
    at_turning 1, 0
    at_face 1, 0
    at_no_status 54, 22
    at_end

move_DAT_ROLL_MISS:                     # 134
    move 0x8C880200, 0, 0
      frames 45, 46, 120
      attack 21, 4, 30, 32768, 0, 0x20007
      jump 0, 10, 43, 44, 1.4, 0.0, 1.0
      leap -0.5, 0.0, 1.6, 34, 1
      choice 1, 47, M_DAT_ROLL_ATK
      events
    at_voice 10, 1
    at_face 46, 1
    at_sound 47, sd_Khit6_22
    at_no_status 50, 22
    at_face 110, 0
    at_end

move_DAT_SBA_TUKI:                      # 135
    move 0x84800000, 0, 0
      frames 38, 40, 85
      attack 43, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_weapon 9, 1, 18
    at_sound 35, sd_motion4e_44
    at_weapon 80, 0, 18
    at_end

move_DAT_VEGA_ATK:                      # 136
    move 0x84080200, 0x7F, 0
      frames 0, 70, 70
      events
    at_face 1, 0
    at_no_status 28, 22
    at_end

move_DAT_VEGA_MISS:                     # 137
    move 0x8C880200, 0, 0
      frames 30, 31, 120
      attack 21, 4, 30, 32768, 0, 0x20007
      jump 0, 7, 27, 29, 1.0, 0.0, 1.0
      leap -0.5, 0.0, 1.2, 34, 1
      choice 1, 31, M_DAT_VEGA_ATK
      events
    at_voice 10, 1
    at_face 30, 1
    at_sound 31, sd_Khit6_22
    at_no_status 32, 22
    at_status 80, 24
    at_face 110, 0
    at_end

move_DB_031:                            # 138
    move 0x86800400, 0, 0, 1
      frames 20, 24, 45
      attack 10, 0, 30, 0, -0x2000, 0x402000E
      blow_kind 0x2000
      events
    at_effect 13, 0x10003, 9
    at_sound 15, sd_Sonic03_16
    at_flip_mirror 40
    at_end

move_DDT_JU_N:                          # 139
    move 0x8E0A2800, 0, 4
      frames 5, 77, 77
      jump 0, 1, 12, 50, 0.3, 0.0, 1.0
      throw 25, M_DDT_JU_Y, -0x8000, 0, 10
      events
    at_voice 1, 4
    at_state 50, 23
    at_status 50, 16
    at_lie_down 65
    at_end

move_DDT_JU_Y:                          # 140
    move 0x8C0A1000, 0, 4
      frames 5, 60, 60
      jump 0, 1, 12, 50, 0.3, 0.0, 1.0
      lands_at 50
      events
    at_face 1, 1
    at_state 50, 23
    at_sound 50, sd_Down05_16
    at_effect 50, 5, 9
    at_end

move_DDT_NA_WA:                         # 141
    move 0x85002800, 0, 4
      frames 20, 93, 65535
      throw 20, M_DDT_YA_WA, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_turn 20, -0x8000
    at_voice 38, 6
    at_lie_down 40
    at_sound 49, sd_kaiten1_22
    at_state 77, 23
    at_status 77, 16
    at_end

move_DDT_YA_WA:                         # 142
    move 0x85021000, 0, 4
      lands_at 74
      events
    at_face 1, 1
    at_effect 50, 0x30003, 9
    at_hurt 58, 35
    at_part_effect 58, 3
    at_sound 58, sd_Khit1_22
    at_effect 60, 0, 9
    at_sound 74, sd_Down05_16
    at_effect 74, 5, 9
    at_state 77, 23
    at_end

move_DMY_GAT_SBA_TUKI:                  # 143
    move 0x84840000, 0, 0, 0x20010000
      frames 30, 33, 65
      attack 43, 1, 30, 0, 0, 0x820019
      blow_kind 0x80A00000
      damage_by_distance 10, 1.5, 2.55, 0, 0.0
      choice 1, 34, M_TA_SBA_TUKI_H
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 3, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 33, 2
    at_turning 40, 1
    at_weapon 60, 0, 18
    at_end

move_DMY_HI_MD_KI_B:                    # 144
    move 0x84800000, 0, 0
      frames 20, 22, 50
      attack 14, 7, 20, 0, 0, 0xA
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 18, sd_kaiten1_22
    at_end

move_DMY_JEF_TA_KI_HIZA_L:              # 145
    move 0x8C800400, 0, 0
      frames 15, 17, 46
      attack 8, 1, 32, 8192, 0, 0x2000A, 1
      blow_kind 0xC00
      events
    at_effect 12, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_DMY_JUS_KI_DK_B:                   # 146
    move 0x8C880000, 0, 0
      frames 18, 19, 40
      attack 14, 3, 35, 32768, 0, 0xA001F
      jump 0, 1, 18, 19, 1.0, 0.0, 1.0
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_DMY_KICK_SUKUI_2_NA_M:             # 147
    move 0x87002800, 0, 0
      frames 20, 65, 65
      throw 25, M_KICK_SUKUI_2_YARARE_WA, -0x471D, 0, 10
      answer M_DMY_SUKUI_KAESI_NA_M, 15, 15, 2
      events
    at_voice 1, 5
    at_sound 25, sd_kaiten1_22
    at_end

move_DMY_LP_SY_KI_SYO_L:                # 148
    move 0x94800400, 0x80, 0x80
      frames 14, 15, 40
      attack 10, 2, 15, 0, 0, 0x4000003
      blow_kind 0x10000
      events
    at_effect 8, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_DMY_M_YOROKE_01L:                  # 149
    move 0x84004000, 0, 0
      frames 1, 33, 33
      events
    at_face 1, 1
    at_face 7, 0
    at_status 10, 24
    at_end

move_DMY_M_YOROKE_CG_L:                 # 150
    move 0x84004000, 0, 0
      frames 1, 49, 49
      events
    at_face 1, 1
    at_face 7, 0
    at_status 10, 24
    at_end

move_DMY_OKOSHI_B_UP_YA:                # 151
    move 0x84001400, 4, 0
      frames 1, 116, 116
      events
    at_face 1, 1
    at_hand 1, 1, 2, 50
    at_hand 1, 0, 2, 50
    at_status 97, 24
    at_face 97, 0
    at_flip_mirror 97
    at_end

move_DMY_PAI_SIDE_BACK_NA:              # 152
    move 0x84002400, 0, 0
      frames 20, 42, 42
      throw 0, M_PAI_SIDE_BACK_YA_MR, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_effect 10, 0x30003, 9
    at_voice 12, 4
    at_sound 18, sd_bakuten1_22
    at_effect 23, 0, 9
    at_sound 36, sd_Khit6_22
    at_state 36, 23
    at_hand 40, 0, 1, 50
    at_hand 40, 1, 1, 50
    at_flip_mirror 40
    at_end

move_DMY_PAI_ST_KI_01:                  # 153
    move 0x85800000, 0, 0
      frames 16, 18, 48
      attack 10, 1, 32, 32768, 0, 0x2000A
      blow_kind 0x440000
      events
    at_effect 12, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_DMY_ST_KI_HI_D:                    # 154
    move 0x84800000, 0, 0
      frames 14, 18, 54
      attack 10, 7, 30, 0, 0, 0xA
      blow_kind 0x440000
      events
    at_voice 10, 0
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_DMY_SUKUI_KAESI_NA_M:              # 155
    move 0x87002800, 0x7F, 0
      frames 1, 124, 124
      throw 10, 16999, 0x1C71, 0, 10
      events
    at_face 1, 0
    at_voice 10, 4
    at_end

move_DMY_SY_SKI_MISS_40:                # 156
    move 0x94000400, 0x80, 0x80
      frames 1, 2, 40
      events
    at_flip_mirror 25
    at_end

move_DMY_TA_2PUKI_00:                   # 157
    move 0x84800000, 0, 0
      frames 13, 16, 44
      attack 14, 7, 16, 0, 0, 0xD
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 11, sd_kaiten1_22
    at_end

move_DMY_TA_DOWN_B:                     # 158
    move 0x8C020000, 0x7F, 4
      jump 0, 2, 40, 120, 0.1, 0.0, 1.0
      break_fall 12, 1, 10
      events
    at_face 1, 1
    at_effect 121, 5, 9
    at_lie_down 123
    at_status 123, 16
    at_end

move_DMY_TA_KI_BROLL_BACK:              # 159
    move 0x8C800000, 0, 0
      frames 26, 31, 56
      attack 9, 3, 40, 32768, -0x8000, 0x20006, 10
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 4, sd_bakuten1_22
    at_effect 19, 0x20003, 9
    at_effect 22, 0x10003, 9
    at_effect 24, 0, 9
    at_sound 31, sd_punchD_2_22
    at_hand 32, 0, 2, 44
    at_hand 32, 1, 2, 44
    at_sound 37, sd_Khit6_22
    at_end

move_DMY_TA_KI_MID_B:                   # 160
    move 0x84800000, 0, 0
      frames 15, 17, 48
      attack 14, 1, 14, 36864, 0, 4, 0, 0, 26, 28
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_DMY_TA_KI_MID_C:                   # 161
    move 0x84800000, 0, 0
      frames 15, 17, 48
      attack 14, 1, 20, 0, 0, 4
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_DMY_TA_SBA_TATE:                   # 162
    move 0x84800000, 0, 0, 0x20000000
      frames 27, 30, 70
      attack 43, 1, 30, 0, 0, 0x820019
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 5, 1, 18
    at_voice 21, 0
    at_sound 23, sd_kaiten1_22
    at_no_state 38, 2
    at_turning 40, 1
    at_weapon 60, 0, 18
    at_end

move_DMY_TA_SBA_TUKI:                   # 163
    move 0x84800000, 0, 0, 0x20000000
      frames 30, 33, 65
      attack 43, 1, 50, 0, 0, 0x820019
      damage_by_distance 20, 1.5, 1.95, 0, 0.0
      choice 1, 34, M_TA_SBA_TUKI_H
      blow_kind 0x80A00000
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 33, 2
    at_turning 40, 1
    at_weapon 60, 0, 18
    at_end

move_DMY_TA_SBA_YOKO:                   # 164
    move 0x84800000, 0, 0, 0x20000000
      frames 28, 30, 75
      attack 43, 1, 20, 0, 0, 0x820019
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_kaiten1_22
    at_no_state 38, 2
    at_turning 40, 1
    at_weapon 70, 0, 18
    at_end

move_DMY_TOMOE_02_SK_N:                 # 165
    move 0x85001000, 0x7F, 0
      frames 1, 63, 63
      lands_at 40
      events
    at_voice 1, 21
    at_state 37, 23
    at_end

move_DMY_TOMOE_02_SK_Y:                 # 166
    move 0x87002800, 0x7F, 0
      frames 1, 63, 63
      throw 0, 16549, 0x4E38, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_voice 10, 20
    at_state 37, 23
    at_end

move_DMY_TOMOE_03_SK_N:                 # 167
    move 0x85001000, 0x7F, 0
      frames 1, 63, 63
      lands_at 40
      events
    at_voice 1, 21
    at_state 37, 23
    at_end

move_DMY_TOMOE_03_SK_Y:                 # 168
    move 0x87002000, 0x7F, 0
      frames 1, 63, 63
      throw 0, 16551, 0x31C7, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_voice 10, 20
    at_state 37, 23
    at_end

move_DOMI_GU_TA_2:                      # 169
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_DOMI_GU_TA_EN_2:                   # 170
    move 0x20000000, 3, 0
      stop

move_DOMI_GU_TA_ST_2:                   # 171
    move 0x40040000, 0, 3
      next_move M_DOMI_GU_TA_2
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_DOMI_SY_TA_2:                      # 172
    move 0x20000000, 0x80, 0
      stop

move_DOMI_SY_TA_WALKBS:                 # 173
    move 0x44300000, 0x80, 0
      stop

move_DOMI_SY_TA_WALKFS:                 # 174
    move 0x44200000, 0x80, 0
      stop

move_DOMI_TA_B_00:                      # 175
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_DOMI_TA_F_00:                      # 176
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_DOMI_TA_KAMAE_2:                   # 177
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_DOMI_TA_SY_2:                      # 178
    move 0x30000000, 0, 0x80
      stop

move_DOMI_TA_SY_WALKBS:                 # 179
    move 0x54300000, 0, 0x80
      stop

move_DOMI_TA_SY_WALKFS:                 # 180
    move 0x54200000, 0, 0x80
      stop

move_DOMI_TA_WALKBS:                    # 181
    move 0x4300000, 0, 2
      stop

move_DOSUN_N:                           # 182
    move 0x87002000, 0, 0
      frames 10, 80, 80
      throw 50, M_DOSUN_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 17
    at_sound 14, sd_kaiten1_22
    at_throw_camera 16, 6, 0, 1
    at_sound 32, sd_kaiten1_22
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_state 70, 23
    at_end

# Also DMY_DOSUN_Y (2718).
move_DOSUN_Y:                           # 183
    move 0x87021800, 0, 4
      lands_at 42, -0x8000
      events
    at_face 1, 1
    at_sound 42, sd_Down05_16
    at_effect 42, 5, 9
    at_end

move_DOUBLE_FEET_BFAIL:                 # 184
    move 0x8C880200, 0, 0, 0x400000
      frames 48, 49, 100
      attack 21, 4, 35, 32768, 0, 0x20007
      jump 0, 1, 6, 47, 1.5, 0.0, 1.0
      leap -0.5, 0.0, 0.6, 40, 1
      choice 1, 51, M_DOUBLE_FEET_SHIT
      events
    at_voice 1, 1
    at_no_state 15, 9
    at_no_status 60, 22
    at_end

move_DOUBLE_FEET_SF:                    # 185
    move 0xA4080200, 0x7F, 0
      frames 0, 1, 60
      events
    at_turning 8, 0
    at_turning 44, 1
    at_sound 56, sd_Khit6_22
    at_end

move_DOUBLE_FEET_SFAIL:                 # 186
    move 0x8C880200, 0, 0, 0x400000
      frames 48, 49, 100
      attack 21, 4, 35, 32768, 0, 0x20007
      jump 0, 10, 16, 47, 1.5, 0.0, 1.0
      leap -0.5, 0.0, 0.6, 40, 1
      choice 1, 51, M_DOUBLE_FEET_SHIT
      events
    at_voice 1, 1
    at_no_state 15, 9
    at_no_status 60, 22
    at_end

move_DOUBLE_FEET_SF_DOU:                # 187
    move 0x8C880200, 0x7F, 0
      frames 50, 53, 110
      attack 21, 4, 10, 32768, 0, 0x20007
      jump 0, 1, 22, 52, 1.04, 0.0, 1.0
      leap -0.5, 0.0, 1.0, 64, 1
      events
    at_voice 20, 1
    at_turning 56, 0
    at_turning 98, 1
    at_end

move_DOUBLE_FEET_SF_ITA:                # 188
    move 0x8C880200, 0, 0
      frames 42, 49, 72
      attack 21, 4, 25, 32768, 0, 0x20007
      jump 0, 10, 32, 48, 1.04, 0.0, 1.0
      leap -0.5, 0.0, 0.9, 36, 1
      choice 1, 50, M_DOUBLE_FEET_SF
      events
    at_voice 1, 1
    at_effect 9, 0x30003, 9
    at_effect 17, 0, 9
    at_no_status 51, 22
    at_end

move_DOUBLE_FEET_SF_ITA_DOU:            # 189
    move 0x8C880200, 0, 0
      frames 47, 49, 69
      attack 21, 4, 30, 0, 0, 0x20007, 3
      jump 0, 10, 32, 48, 1.04, 0.0, 1.0
      leap -0.5, 0.0, 0.6, 46, 1
      choice 1, 50, M_DOUBLE_FEET_SF_DOU
      events
    at_voice 1, 1
    at_no_status 51, 22
    at_end

move_DOUBLE_FEET_SHIT:                  # 190
    move 0x84080200, 0x7F, 0
      frames 0, 60, 60
      events
    at_turning 8, 0
    at_no_status 50, 22
    at_turning 59, 1
    at_end

move_DOWN_UNDER_VF3:                    # 191
    move 0x85428100, 0x7F, 0x7F
      next_move 16575
      events
    at_hand 1, 0, 2, 20
    at_hand 1, 1, 2, 20
    at_end

move_DROP_WAL_N:                        # 192
    move 0x8D002000, 0, 0
      frames 10, 80, 80
      throw 50, M_DROP_WAL_Y, 0, 30, 38
      answer M_DMY_TOMOE_03_SK_Y, 10, 7, 2
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_sound 10, sd_kaiten1_22
    at_throw_camera 11, 4, 0, 1
    at_voice 15, 6
    at_sound 27, sd_motion4e_44
    at_sound 35, sd_Khit1_22
    at_state 44, 23
    at_hand 50, 0, 1, 66
    at_hand 50, 1, 1, 66
    at_sound 55, sd_kaiten1_22
    at_sound 65, sd_punchD_2_22
    at_end

move_DROP_WAL_Y:                        # 193
    move 0x87021800, 0, 4
      lands_at 38, -0x8000
      events
    at_face 1, 1
    at_unused 38, 36
    at_sound 38, sd_Net1e_22
    at_state 44, 23
    at_sound 58, sd_Down05_16
    at_effect 58, 5, 9
    at_end

move_DRP_062_ACT:                       # 194
    move 0x87002000, 0, 0
      frames 10, 179, 179
      throw 10, M_DRP_062_YA, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_voice 10, 4
    at_state 77, 23
    at_weapon 90, 1, 18
    at_voice 110, 5
    at_weapon 144, 0, 18
    at_end

move_DRP_062_YA:                        # 195
    move 0x85021800, 0, 4
      lands_at 85
      events
    at_face 1, 1
    at_hurt 12, 10
    at_sound 12, sd_Khit1_22
    at_part_effect 12, 3
    at_hurt 28, 10
    at_sound 28, sd_Khit1_22
    at_part_effect 28, 1
    at_hurt 43, 10
    at_sound 43, sd_Phit6_16
    at_part_effect 43, 1
    at_hurt 65, 10
    at_sound 65, sd_Khit1_22
    at_part_effect 65, 3
    at_state 77, 23
    at_sound 85, sd_Down05_16
    at_effect 85, 5, 9
    at_end

move_DURAL_TA_KAMAE_VF3:                # 196
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_end

move_DW_JU_PU_L:                        # 197
    move 0x8C020000, 0, 4
      jump 0, 15, 40, 41, 0.1, 0.0, 1.0
      thrown_off 0x3000, 0.4
      break_fall 16, 1, 10
      events
    at_face 1, 1
    at_wall_hit 12, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 38, 0, M_DMY_TA_DOWN_B, 0
    at_effect 41, 5, 9
    at_lie_down 43
    at_status 43, 16
    at_end

move_DW_KAMAE_01:                       # 198
    move 0x85428000, 4, 4
      next_move 0x7FFF
      events
    at_hand 1, 0, 1, 2
    at_hand 1, 1, 1, 2
    at_end

move_DW_TA_SKI_00:                      # 199
    move 0x8E020000, 0, 4
      jump 0, 4, 40, 40, 0.1, 0.0, 1.0
      thrown_off 0x3800, 1.0
      turned -0x4000
      break_fall 10, 1, 100
      events
    at_face 1, 1
    at_wall_hit 4, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 41, 0, M_DMY_TA_DOWN_B, 0
    at_effect 41, 5, 9
    at_lie_down 43
    at_status 43, 16
    at_end

move_DW_TA_SKI_00_R:                    # 200
    move 0x8E020000, 0, 4
      jump 0, 4, 40, 40, 0.1, 0.0, 1.0
      thrown_off 0x3800, 1.0
      turned 0x4000
      break_fall 10, 1, 100
      events
    at_face 1, 1
    at_wall_hit 4, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 41, 0, M_DMY_TA_DOWN_B, 0
    at_effect 41, 5, 9
    at_lie_down 43
    at_status 43, 16
    at_end

move_D_GU_SY:                           # 201
    move 0x10040000, 0x83, 0x83
      frames 1, 4, 30
      next_move 0x7FFF
      stop

move_D_GU_SY_EN:                        # 202
    move 0x30000000, 0x83, 0x80
      stop

move_D_GU_SY_MOV:                       # 203
    move 0x50040000, 0x83, 0x83
      next_move M_D_GU_SY
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_GU_SY_MOV_ST:                    # 204
    move 0x50040000, 0x80, 0x83
      next_move M_D_GU_SY
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_GU_SY_ST:                        # 205
    move 0x50040000, 0x80, 0x83
      next_move 0x7FFB
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_GU_SY_TA:                        # 206
    move 0x20040000, 0x83, 3
      next_move 0x7FFC
      stop

move_D_GU_TA:                           # 207
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_D_GU_TA_EN:                        # 208
    move 0x20000000, 3, 0
      stop

move_D_GU_TA_MOV:                       # 209
    move 0x40000, 3, 3
      next_move M_D_GU_TA
      stop

move_D_GU_TA_MOV_ST:                    # 210
    move 0x40040000, 0, 3
      next_move M_D_GU_TA
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_GU_TA_ST:                        # 211
    move 0x40040000, 0, 3
      next_move M_D_GU_TA
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_GU_TA_SY:                        # 212
    move 0x30040000, 3, 0x83
      next_move M_D_GU_SY
      stop

move_D_KNACKLE_CHABU:                   # 213
    move 0x84800000, 0, 0, 0x800
      frames 18, 21, 56
      attack 40, 1, 27, 0, 0, 0x20014, 6, 5
      events
    at_hand 1, 0, 2, 12
    at_hand 1, 1, 2, 12
    at_trail 10, 0, 255, 13, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 10, 1, 255, 13, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 12, 0
    at_sound 16, sd_motion4e_44
    at_hand 46, 0, 1, 52
    at_hand 46, 1, 1, 52
    at_end

move_D_KNACKLE_DK:                      # 214
    move 0x84800000, 0, 0
      frames 20, 22, 50
      attack 40, 1, 30, 0, 0, 0x10020015, 9
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 14, 2
    at_trail 15, 0, 255, 8, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 15, 1, 255, 8, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 18, sd_motion4e_44
    at_end

move_D_KNACKLE_DK2:                     # 215
    move 0x84800000, 0, 0
      frames 20, 22, 60
      attack 40, 1, 27, 0, 0, 0x20015, 9
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 16, 1
    at_sound 18, sd_motion4e_44
    at_end

move_D_KNACKLE_X2:                      # 216
    move 0x84800000, 0, 0, 0x800
      frames 26, 28, 50
      attack 40, 1, 27, 0, 0, 0x20015, 9, 0, 16
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_trail 20, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 20, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 22, 1
    at_sound 24, sd_motion4e_44
    at_end

move_D_ROT_R:                           # 217
    move 0x86000000, 0, 0
      frames 1, 4, 24
      stop

move_D_SY_KAMAE:                        # 218
    move 0x10400000, 0x80, 0x80
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_SY_ROT_R:                        # 219
    move 0x96000000, 0x80, 0x80
      frames 1, 4, 24
      stop

move_D_SY_TA:                           # 220
    move 0x20000000, 0x80, 0
      stop

move_D_SY_TA_WALKBS:                    # 221
    move 0x44300000, 0x80, 0
      stop

move_D_SY_TA_WALKFS:                    # 222
    move 0x44200000, 0x80, 0
      stop

move_D_SY_TA_WBC:                       # 223
    move 0x44300400, 0x80, 0
      events
    at_flip_mirror 16
    at_end

move_D_SY_TA_WFC:                       # 224
    move 0x44200400, 0x80, 0
      events
    at_flip_mirror 16
    at_end

move_D_SY_WALKBS:                       # 225
    move 0x15300000, 0x82, 0x82
      stop

move_D_SY_WALKFS:                       # 226
    move 0x54200000, 0x81, 0x81
      stop

move_D_SY_WALK_B01:                     # 227
    move 0x95300000, 0x82, 0x82
      frames 1, 24, 24
      stop

move_D_SY_WALK_B02:                     # 228
    move 0x95300000, 0x82, 0x82
      frames 1, 24, 24
      stop

move_D_SY_WALK_F01:                     # 229
    move 0x14200000, 0x81, 0x81
      frames 1, 18, 18
      stop

move_D_TA_B_01:                         # 230
    move 0x24000000, 0, 0
      frames 1, 16, 16
      frames 1, 20, 20
      stop

move_D_TA_F_00:                         # 231
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_D_TA_F_01:                         # 232
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_D_TA_KAMAE:                        # 233
    move 0x400000, 0, 0
      next_move M_D_TA_KAMAE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_D_TA_SY:                           # 234
    move 0x30000000, 0, 0x80
      stop

move_D_TA_SY_WALKBS:                    # 235
    move 0x54300000, 0, 0x80
      stop

move_D_TA_SY_WALKFS:                    # 236
    move 0x54200000, 0, 0x80
      stop

move_D_TA_SY_WBC:                       # 237
    move 0x54300400, 0, 0x80
      events
    at_flip_mirror 16
    at_end

move_D_TA_SY_WFC:                       # 238
    move 0x54200400, 0, 0x80
      events
    at_flip_mirror 16
    at_end

move_D_TA_WALKBS:                       # 239
    move 0x4300000, 0, 2
      stop

move_D_TA_WALKF:                        # 240
    move 0x4200000, 1, 1
      stop

move_D_TA_WALKFS:                       # 241
    move 0x44200000, 1, 1
      stop

move_D_THUNDER:                         # 242
    move 0x84000000, 0, 0
      frames 1, 26, 60
      attack 5, 4, 50, 0, 0, 0x40009
      events
    at_voice 14, 0
    at_unused 25, 42, 3
    .4byte  0, 0x7280000, 0, 0x3F800000, 0, 0x3F800000, 0
    at_end

move_ELBO_ITA3:                         # 243
    move 0x81028000, 4, 4
      events
    at_face 1, 1
    at_effect 1, 5, 9
    at_end

move_ELBO_ITA_R:                        # 244
    move 0x81028100, 0x7F, 0x7F
      events
    at_face 1, 1
    at_end

move_ENS_ER_091:                        # 245
    move 0x85800400, 0, 0
      frames 22, 23, 40
      attack 6, 0, 12, 0, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_sound 19, sd_kaiten1_22
    at_flip_mirror 35
    at_end

move_EX_STEP:                           # 246
    move 0xB4000000, 0, 0x80
      frames 1, 15, 31
      stop

move_EX_STEP2:                          # 247
    move 0xB4000000, 0, 0x80
      frames 1, 15, 31
      stop

move_EX_STEP_KICK:                      # 248
    move 0x84800000, 0, 0
      frames 11, 16, 48
      attack 15, 1, 24, 0, 0, 0x20014, 6, 1, 20
      blow_kind 0x440000
      events
    at_state 1, 2
    at_trail 7, 4, 255, 16, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 7, 1
    at_sound 9, sd_kaiten1_22
    at_no_state 26, 2
    at_end

move_FLYING_BP_MIS:                     # 249
    move 0x9C880000, 0, 0x80
      frames 21, 31, 90
      attack 20, 3, 32, 32768, 0, 0xA0013, 9
      jump 0, 1, 22, 30, 0.07, 0.0, 1.0
      events
    at_voice 17, 1
    at_sound 31, sd_Khit6_22
    at_end

move_FLYING_BP_MIS_VF3:                 # 250
    move 0x8C880200, 0, 0
      frames 25, 31, 109
      attack 20, 4, 25, 32768, 0, 0x20007
      jump 0, 1, 22, 30, 0.07, 0.0, 1.0
      leap -0.5, 0.0, 1.0, 40, 1
      choice 1, 36, M_FLYING_BP_NA
      events
    at_voice 10, 1
    at_sound 32, sd_Khit6_22
    at_turning 32, 0
    at_no_status 37, 22
    at_turning 92, 1
    at_end

move_FLYING_BP_NA:                      # 251
    move 0xA6080200, 0x7F, 0
      frames 0, 1, 60
      turned 0x4000
      events
    at_turning 1, 0
    at_no_status 38, 22
    at_turning 42, 1
    at_end

move_FLYX_N:                            # 252
    move 0x8D800000, 0, 0
      frames 40, 50, 76
      attack 40, 1, 32, 0, 0, 0xA0018, 5
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, sd_kaiten1_22
    at_sound 30, sd_Net1e_22
    at_unused 30, 36
    at_sound 35, sd_kaiten1_22
    at_voice 37, 1
    at_sound 55, sd_punchD_2_22
    at_end

move_FL_PU_01:                          # 253
    move 0x8E880000, 0, 0
      frames 23, 27, 69
      attack 13, 3, 30, 32768, 0, 0x30000
      jump 0, 1, 1, 30, 0.67, 0.0, 1.0
      turned 0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_sound 20, sd_kaiten1_22
    at_end

move_FRAN_JU_N:                         # 254
    move 0x8C082000, 0x7F, 0
      frames 3, 16, 122
      throw 50, M_FRAN_JU_Y, -0x8000, 0, 10
      events
    at_sound 1, sd_Khit1_22
    at_voice 10, 4
    at_hand 40, 0, 0, 49
    at_hand 40, 1, 0, 49
    at_sound 48, sd_bakuten1_22
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_state 72, 23
    at_sound 97, sd_bakuten1_22
    at_turn 100, -0x8000
    at_end

move_FRAN_JU_Y:                         # 255
    move 0x87021800, 0, 4
      lands_at 60, -0x8000
      events
    at_face 1, 1
    at_throw_camera 1, 5, 0, 1
    at_part_effect 58, 3
    at_sound 67, sd_Down05_16
    at_effect 67, 5, 9
    at_state 72, 23
    at_end

move_FUS_JU_N:                          # 256
    move 0x8C082000, 0x7F, 0
      frames 10, 125, 126
      throw 50, M_FUS_JU_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_effect 3, 0x30003, 9
    at_voice 10, 4
    at_throw_camera 16, 9, 0, 1
    at_effect 39, 0, 9
    at_sound 62, sd_Khit6_22
    at_state 130, 23
    at_hand 113, 1, 1, 125
    at_hand 113, 0, 1, 125
    at_end

# Also DMY_FUS_JU_Y (2724).
move_FUS_JU_Y:                          # 257
    move 0x87021800, 0x7F, 4
      lands_at 67, 0x4000
      events
    at_face 1, 1
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_effect 33, 0x30003, 9
    at_sound 35, sd_kaiten1_22
    at_effect 39, 0, 9
    at_sound 66, sd_Khit1_22
    at_sound 66, sd_cannon02_16
    at_effect 67, 5, 9
    at_part_effect 68, 1
    at_sound 68, sd_submission01_8
    at_sound 68, sd_Khit1_22
    at_sound 130, sd_Down05_16
    at_state 130, 23
    at_lie_down 130
    at_status 130, 16
    at_end

move_FUT_HI_DOWN:                       # 258
    move 0x8C020000, 0, 4
      jump 0, 3, 66, 67, 0.1, 0.0, 1.0
      break_fall 6, 8, 10
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 68, 0, M_DMY_TA_DOWN_B, 0
    at_shake 68, 0.08
    at_effect 68, 5, 9
    at_lie_down 70
    at_status 70, 16
    at_end

move_GALI_N:                            # 259
    move 0x85002000, 0, 0
      frames 10, 140, 140
      throw 30, M_GALI_Y, 0, 10, 18
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 6
    at_sound 38, sd_kaiten1_22
    at_voice 81, 1
    at_hand 110, 0, 1, 132
    at_hand 110, 1, 1, 132
    at_end

move_GALI_Y:                            # 260
    move 0x87021800, 0, 4
      lands_at 91, -0x4000
      events
    at_face 1, 1
    at_sound 30, sd_Net1e_22
    at_unused 30, 36
    at_hurt 30, 20
    at_sound 45, sd_Scrape00_22
    at_sound 91, sd_Down05_16
    at_effect 91, 5, 9
    at_end

move_GANMEN_SY_F_NA:                    # 261
    move 0x85002000, 0, 0
      frames 10, 180, 180
      throw 65, M_GANMEN_SY_F_YA, 0, 100, 113
      events
    at_voice 10, 5
    at_sound 108, sd_motion4e_44
    at_end

move_GANMEN_SY_F_YA:                    # 262
    move 0x87021800, 0, 4
      lands_at 148, -0x8000, 1
      events
    at_face 1, 1
    at_sound 113, sd_Net1e_22
    at_sound 148, sd_Down05_16
    at_effect 148, 5, 9
    at_end

move_GAT_KAG_NSTART:                    # 263
    move 0x84840000, 0, 0, 0x10000
      frames 22, 25, 80
      attack 13, 0, 0, 32768, 0, 0
      throw_on_hit M_TOMOE_01_N
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_voice 9, 0
    at_hand 10, 0, 2, 15
    at_hand 10, 1, 2, 15
    at_sound 13, sd_kaiten1_22
    at_hand 20, 0, 2, 35
    at_hand 20, 1, 2, 35
    at_no_status 23, 13
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_end

move_GAT_LAU_SUPPER:                    # 264
    move 0x84840002, 0, 0, 0x20010000
      frames 26, 29, 80
      attack 5, 1, 23, 32768, 0, 0x60014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 24, sd_motion4e_44
    at_no_status 27, 13
    at_no_state 40, 2
    at_end

move_GAT_SBA_TUKI:                      # 265
    move 0x84840000, 0, 0, 0x20010000
      frames 30, 33, 65
      attack 43, 1, 60, 0, 0, 0x820019
      blow_kind 0x80A00000
      damage_by_distance 30, 1.5, 2.55, 0, 0.0
      choice 1, 34, M_TA_SBA_TUKI_H
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 3, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 33, 2
    at_turning 40, 1
    at_weapon 60, 0, 18
    at_end

move_GAT_SRR01:                         # 266
    move 0x84840002, 0, 0, 0x10000
      frames 21, 24, 48
      attack 6, 1, 22, 0, -0x8000, 0x4000A, 0, 1, 21, 24
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 17, sd_motion4e_44
    at_no_status 23, 13
    at_end

move_GAT_SRR03:                         # 267
    move 0x8C800000, 0x7F, 0, 0x20000000
      frames 17, 21, 70
      attack 5, 1, 24, 32768, 0, 0x60014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 1, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_motion4e_44
    at_no_state 30, 2
    at_end

move_GAT_SUSO_KI:                       # 268
    move 0x8C840002, 0, 0, 0x20010000
      frames 29, 32, 65
      attack 14, 1, 23, 32768, 0, 0x60014, 6, 1, 20
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 26, sd_kaiten1_22
    at_no_status 32, 13
    at_no_state 40, 2
    at_sound 56, sd_punchD_2_22
    at_end

move_GMS_N:                             # 269
    move 0x87002000, 0, 0
      frames 10, 172, 172
      throw 70, M_GMS_Y, -0x8000, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 3
    at_sound 79, sd_kaiten1_22
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_end

move_GMS_Y:                             # 272
    move 0x85021000, 0, 4
      lands_at 86
      events
    at_face 1, 1
    at_sound 84, sd_Down05_16
    at_effect 84, 5, 9
    at_end

move_GMS_SYA_N:                         # 270
    move 0x87002000, 0, 0
      frames 10, 170, 170
      throw 70, M_GMS_SYA_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 70, sd_motion4e_44
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_end

move_GMS_SYA_Y:                         # 271
    move 0x85021000, 0x80, 4
      lands_at 81
      events
    at_face 1, 1
    at_sound 79, sd_Down05_16
    at_effect 79, 5, 9
    at_end

move_GRA_GU_SY_TA:                      # 273
    move 0x20040000, 0x83, 3
      next_move M_GRA_GU_TA
      stop

move_GRA_GU_TA:                         # 274
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_GRA_GU_TA_EN:                      # 275
    move 0x20000000, 3, 0
      stop

move_GRA_GU_TA_ST:                      # 276
    move 0x40040000, 0, 3
      next_move M_GRA_GU_TA
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRA_GU_TA_SY:                      # 277
    move 0x30040000, 3, 0x83
      next_move M_D_GU_SY
      stop

move_GRA_SY_TA:                         # 278
    move 0x20000000, 0x80, 0
      stop

move_GRA_SY_TA_WALKBS:                  # 279
    move 0x44300000, 0x80, 0
      stop

move_GRA_SY_TA_WALKFS:                  # 280
    move 0x44200000, 0x80, 0
      stop

move_GRA_TA_B_00:                       # 281
    move 0x24000000, 0, 0
      frames 1, 16, 16
      frames 1, 20, 20
      stop

move_GRA_TA_B_01:                       # 282
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_GRA_TA_F_00:                       # 283
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_GRA_TA_F_01:                       # 284
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_GRA_TA_KAMAE:                      # 285
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRA_TA_SY:                         # 286
    move 0x30000000, 0, 0x80
      stop

move_GRA_TA_SY_WALKBS:                  # 287
    move 0x54300000, 0, 0x80
      stop

move_GRA_TA_SY_WALKFS:                  # 288
    move 0x54200000, 0, 0x80
      stop

move_GRA_TA_WALKBS:                     # 289
    move 0x4300000, 0, 2
      stop

move_GRA_TA_WALKF:                      # 290
    move 0x4200000, 1, 1
      stop

move_GRA_TA_WALKFS:                     # 291
    move 0x44200000, 1, 1
      stop

move_GU_HIJI_00:                        # 292
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_JU_PU_01:                       # 293
    move 0x80040000, 3, 0, 1
      frames 1, 8, 38
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_LKI_00:                         # 294
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_PUKI_01:                        # 295
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_SY_00:                          # 296
    move 0x10040000, 0x83, 0x83
      next_move 0x7FFF
      stop

move_GU_SY_EN:                          # 297
    move 0x30000000, 0x83, 0x80
      stop

move_GU_SY_ST:                          # 298
    move 0x50040000, 0x80, 0x83
      next_move M_GU_SY_00
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GU_SY_TA:                          # 299
    move 0x20040000, 0x83, 3
      next_move M_GU_TA_00
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GU_TA_00:                          # 300
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_DMY_GU_TA_00:                      # 1376
    move 0x80040000, 3, 3
      frames 1, 70, 70
      unused25
      stop

move_GU_TA_EN:                          # 301
    move 0x20000000, 3, 0
      stop

move_GU_TA_KI_L:                        # 302
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_TA_KI_R:                        # 303
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_TA_MOV_00:                      # 304
    move 0x40000, 3, 3
      next_move M_GU_TA_00
      stop

move_GU_TA_MOV_00_ST:                   # 305
    move 0x40000, 0, 3
      next_move M_GU_TA_00
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GU_TA_PU_00:                       # 306
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_TA_PU_01:                       # 307
    move 0x80040000, 3, 0, 1
      frames 1, 8, 18
      events
    at_hand 1, 0, 1, 1
    at_hand 1, 1, 1, 1
    at_end

move_GU_TA_ST:                          # 308
    move 0x40040000, 0, 3
      next_move M_GU_TA_00
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GU_TA_SY:                          # 309
    move 0x30040000, 0, 0x83
      next_move M_GU_SY_00
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HANAGE_N:                          # 310
    move 0x85002C00, 0, 0
      frames 6, 57, 58
      throw 0, M_HANAGE_Y2, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 4
    at_state 40, 23
    at_flip_mirror 50
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_HANAGE_S_N:                        # 311
    move 0x87002C00, 0, 0
      frames 6, 57, 58
      throw 0, M_HANAGE_S_Y2, 0x4000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 4
    at_sound 35, sd_kaiten1_22
    at_state 40, 23
    at_flip_mirror 50
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_HANAGE_S_Y:                        # 312
    move 0x85001000, 0, 0x7F
      frames 6, 33, 65535
      lands_at 39, 0x4000
      events
    at_face 1, 1
    at_face 40, 0
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_end

move_HANAGE_Y:                          # 313
    move 0x85001000, 0, 0x7F
      frames 6, 40, 65535
      lands_at 38, 0, 1
      events
    at_face 1, 1
    at_face 40, 0
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_end

move_HANY_GU_SY_TA:                     # 314
    move 0x20040000, 0x83, 3
      next_move M_HANY_GU_TA
      stop

move_HANY_GU_TA:                        # 315
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_HANY_GU_TA_EN:                     # 316
    move 0x20000000, 3, 0
      stop

move_HANY_GU_TA_ST:                     # 317
    move 0x40040000, 0, 3
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HANY_GU_TA_SY:                     # 318
    move 0x30040000, 3, 0x83
      next_move M_HANY_GU_SY
      stop

move_HANY_SY_TA:                        # 319
    move 0x20000000, 0x80, 0
      stop

move_HANY_SY_TA_WALKBS:                 # 320
    move 0x45300000, 0x80, 0
      stop

move_HANY_SY_TA_WALKFS:                 # 321
    move 0x45200000, 0x80, 0
      stop

move_HANY_TA_B00:                       # 322
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_HANY_TA_B01:                       # 323
    move 0x24000000, 0, 0
      frames 1, 16, 16
      frames 1, 20, 20
      stop

move_HANY_TA_F00:                       # 324
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_HANY_TA_F01:                       # 325
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_HANY_TA_KAMAE:                     # 326
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_unused 1, 12
    .4byte  0x24920147
    at_end

move_HANY_TA_KAMAE_2:                   # 327
    move 0x400000, 0, 0
      next_move M_HANY_TA_KAMAE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HANY_TA_SY:                        # 328
    move 0x30000000, 0, 0x80
      stop

move_HANY_TA_SY_WALKBS:                 # 329
    move 0x54300000, 0, 0x80
      stop

move_HANY_TA_SY_WALKFS:                 # 330
    move 0x54200000, 0, 0x80
      stop

move_HANY_TA_WALKBS:                    # 331
    move 0x4300000, 0, 2
      stop

move_HANY_TA_WALKF:                     # 332
    move 0x4200000, 1, 1
      stop

move_HANY_TA_WALKFS:                    # 333
    move 0x44200000, 1, 1
      stop

move_HASE_N:                            # 334
    move 0x87002000, 0, 0
      frames 10, 150, 150
      throw 60, M_HASE_Y, -0x4E39, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_throw_camera 31, 11, 0, 1
    at_sound 50, sd_kaiten1_22
    at_sound 76, sd_kaiten1_22
    at_hand 115, 0, 1, 127
    at_hand 115, 1, 1, 127
    at_end

move_HASE_SYA_N:                        # 335
    move 0x87002000, 0, 0
      frames 10, 150, 150
      throw 60, M_HASE_SYA_Y, -0x4E39, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 112, sd_kaiten1_22
    at_hand 130, 0, 1, 152
    at_hand 130, 1, 1, 152
    at_end

move_HASE_SYA_Y:                        # 336
    move 0x87021000, 0x80, 4
      lands_at 81, 0x5BBB
      events
    at_face 1, 1
    at_sound 81, sd_Down05_16
    at_effect 81, 5, 9
    at_end

move_HASE_Y:                            # 337
    move 0x87021000, 0, 4
      lands_at 81, 0x5BBB
      events
    at_face 1, 1
    at_sound 81, sd_Down05_16
    at_effect 81, 5, 9
    at_end

move_HAZUSI_A:                          # 338
    move 0x84800000, 0, 0, 9
      frames 20, 24, 44
      attack 41, 1, 6, 0, 0, 0x80014, 6, 0, 26, 28, 28
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 0, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 1, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 16, 1
    at_face 17, 3
    at_sound 18, sd_kaiten1_22
    at_hand 19, 0, 0, 29
    at_hand 19, 1, 0, 29
    at_sound 20, sd_Armer1e_22
    at_sound 20, sd_Armer3e_22
    at_sound 20, sd_Armer4e_22
    at_state 20, 6
    at_unused 20, 38
    at_hand 30, 0, 1, 38
    at_hand 30, 1, 1, 38
    at_end

move_HDSH_N:                            # 339
    move 0x8E082000, 0x7F, 0
      frames 1, 134, 134
      throw 50, M_HDSH_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 4
    at_state 82, 23
    at_hand 90, 0, 1, 112
    at_hand 90, 1, 1, 112
    at_end

move_HDSH_Y:                            # 340
    move 0x87021800, 0, 4
      frames 1, 114, 114
      lands_at 78, -0x8000
      events
    at_face 1, 1
    at_throw_camera 1, 18, 0, 1
    at_sound 78, sd_Down05_16
    at_effect 78, 5, 9
    at_state 82, 23
    at_end

move_HEADS_O2_HIZA3_N:                  # 341
    move 0x85002000, 0x7F, 0
      frames 10, 103, 103
      throw 20, M_HEADS_O2_HIZA3_Y, 0, 0, 10
      answer M_HEADS_O2_HIZA3_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 42, 0
    at_hand 74, 1, 0, 100
    at_hand 74, 0, 0, 100
    at_end

move_HEADS_O2_HIZA3_SK_N:               # 342
    move 0x85001000, 0x7F, 0
      frames 10, 100, 100
      lands_at 0
      stop

move_HEADS_O2_HIZA3_SK_Y:               # 343
    move 0x87002400, 0x7F, 0
      frames 10, 100, 100
      throw 0, 16726, -0x8000, 0, 10
      unused15 30
      events
    at_face 1, 0
    at_voice 40, 4
    at_flip_mirror 100
    at_end

move_HEADS_O2_HIZA3_Y:                  # 344
    move 0x87021800, 0x7F, 4
      lands_at 74, -0x8000
      events
    at_face 1, 1
    at_hurt 50, 20
    at_sound 50, sd_cannon02_16
    at_sound 56, sd_submission01_22
    at_sound 56, sd_Khit1_22
    at_sound 74, sd_Down05_16
    at_end

move_HIJI_NOU_WA:                       # 345
    move 0x84800000, 0x7F, 0
      frames 30, 33, 60
      attack 13, 1, 27, 32768, 0, 0x20009
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 0, 1, 10
    at_sound 24, sd_kaiten1_22
    at_hand 50, 0, 2, 60
    at_hand 50, 0, 2, 60
    at_end

move_HIZAKERI02_N:                      # 348
    move 0x85002000, 0, 0
      frames 1, 54, 80
      throw 24, M_HIZAKERI02_Y, 0, 50, 54
      events
    at_voice 10, 5
    at_sound 48, sd_motion4e_44
    at_end

move_HIZAKERI02_Y:                      # 349
    move 0x87021800, 0, 4
      lands_at 53, -0x8000
      events
    at_face 1, 1
    at_sound 52, sd_Khit1_22
    at_sound 53, sd_Net1e_22
    at_sound 93, sd_Down05_16
    at_effect 93, 5, 9
    at_status 95, 16
    at_end

move_HIZAKERI2_NN:                      # 350
    move 0x85002000, 0, 0
      frames 10, 94, 105
      throw 20, M_HIZAKERI2_NY, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_voice 10, 5
    at_sound 32, sd_motion4e_44
    at_sound 64, sd_motion4e_44
    at_end

move_HIZAKERI2_NY:                      # 351
    move 0x87021800, 0, 4
      lands_at 70, -0x8000
      events
    at_face 1, 1
    at_sound 39, sd_Khit1_22
    at_hurt 40, 20
    at_sound 69, sd_Khit1_22
    at_status 98, 24
    at_sound 122, sd_Down05_16
    at_effect 122, 5, 9
    at_status 124, 16
    at_end

move_HIZAKERI_N:                        # 352
    move 0x85002000, 0, 0
      frames 10, 41, 70
      throw 30, M_HIZAKERI_Y, 0, 1, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_voice 10, 5
    at_end

move_HIZAKERI_NN:                       # 353
    move 0x85002000, 0, 0
      frames 10, 41, 70
      throw 25, M_HIZAKERI_NY, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_voice 10, 5
    at_sound 32, sd_motion4e_44
    at_end

# Also DMY_HIZAKERI_NY (2728).
move_HIZAKERI_NY:                       # 354
    move 0x87021800, 0, 4
      lands_at 40, -0x8000
      events
    at_face 1, 1
    at_sound 36, sd_kaiten1_22
    at_sound 39, sd_cannon02_16
    at_sound 39, sd_hit07
    at_sound 80, sd_Down05_16
    at_effect 80, 5, 9
    at_status 80, 16
    at_end

move_HIZAKERI_Y:                        # 355
    move 0x87021800, 0, 4
      lands_at 40, -0x8000
      events
    at_face 1, 1
    at_sound 39, sd_Khit1_22
    at_sound 40, sd_Net1e_22
    at_sound 80, sd_Down05_16
    at_effect 80, 5, 9
    at_end

move_HIZAW_N:                           # 356
    move 0x85002000, 0, 0
      frames 10, 180, 180
      throw 30, M_HIZAW_Y, 0, 10, 20
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 45, sd_kaiten1_22
    at_sound 102, sd_motion4e_44
    at_hand 130, 0, 1, 152
    at_hand 130, 1, 1, 152
    at_end

move_HIZAW_Y:                           # 357
    move 0x87021800, 0, 4
      lands_at 103, 0x5555
      events
    at_face 1, 1
    at_unused 18, 36
    at_sound 18, sd_Net1e_22
    at_sound 48, sd_Khit1_22
    at_hurt 48, 25
    at_unused 53, 36
    at_sound 53, sd_Net1e_22
    at_sound 105, sd_Khit1_22
    at_unused 111, 36
    at_sound 111, sd_Net1e_22
    at_sound 148, sd_Down05_16
    at_effect 148, 5, 9
    at_end

move_HIZA_KAKU_N:                       # 358
    move 0x87002800, 0, 0
      frames 10, 78, 78
      throw 0, M_HIZA_KAKU_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 4
    at_sound 26, sd_kaiten1_22
    at_state 60, 23
    at_hand 70, 0, 1, 79
    at_hand 70, 1, 1, 79
    at_end

move_HIZA_KAKU_Y:                       # 359
    move 0x85001C00, 0, 0
      frames 6, 90, 90
      lands_at 50, -0x8000
      events
    at_face 1, 1
    at_throw_camera 1, 7, 0, 1
    at_voice 45, 18
    at_state 60, 23
    at_flip_mirror 80
    at_face 80, 0
    at_end

move_HIZA_NSTART:                       # 360
    move 0x84800000, 0, 0
      frames 14, 16, 45
      attack 13, 8, 0, 32768, 0, 0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HI_MD_KI:                          # 361
    move 0x84800000, 0, 0
      frames 20, 22, 50
      attack 14, 7, 16, 0, 0, 0x2000A
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 18, sd_kaiten1_22
    at_end

move_HOIP_MIR_NA:                       # 362
    move 0x87002000, 0, 0
      frames 10, 91, 91
      throw 50, M_HOIP_MIR_YA, 0x638E, 0, 10
      events
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_sound 10, sd_kaiten1_22
    at_voice 10, 7
    at_sound 42, sd_kaiten1_22
    at_state 45, 23
    at_end

move_HOIP_MIR_YA:                       # 363
    move 0x87021800, 0, 4
      lands_at 44, -0x5C71
      events
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_effect 36, 0x30003, 9
    at_effect 43, 0, 9
    at_sound 44, sd_Down05_16
    at_effect 44, 5, 9
    at_state 45, 23
    at_end

move_HOIP_NA:                           # 364
    move 0x87002400, 0, 0
      frames 10, 91, 91
      throw 50, M_HOIP_YA, -0x638F, 0, 10
      events
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_sound 10, sd_kaiten1_22
    at_voice 10, 7
    at_sound 42, sd_kaiten1_22
    at_state 45, 23
    at_flip_mirror 85
    at_end

move_HOIP_YA:                           # 365
    move 0x87021800, 0, 4
      lands_at 44, 0x58E3
      events
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_effect 36, 0x30003, 9
    at_effect 43, 0, 9
    at_sound 44, sd_Down05_16
    at_effect 44, 5, 9
    at_state 45, 23
    at_end

move_H_HIJI_00:                         # 366
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 7, 0
    at_end

move_H_H_KI_01:                         # 367
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 7, 0
    at_end

move_H_H_KI_L_01:                       # 368
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 7, 0
    at_end

move_H_H_KI_R_00:                       # 369
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 7, 0
    at_end

move_H_H_PU_L_00:                       # 370
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_L_01:                       # 371
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_R_00:                       # 372
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_R_01:                       # 373
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_UP_00:                      # 374
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_UP_00_EP:                   # 2851
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_UP_02:                      # 375
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_UP_02_EP:                   # 2854
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_H_PU_UP_B1:                      # 376
    move 0x84004000, 0, 0
      frames 1, 52, 52
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_status 1, 24
    at_face 7, 0
    at_end

move_H_L_KI_L_00:                       # 377
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_L_KI_L_01:                       # 378
    move 0x90004000, 0x80, 0x80
      frames 1, 2, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_L_KI_R_00:                       # 379
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_L_KI_R_01:                       # 380
    move 0x90004000, 0x80, 0x80
      frames 1, 2, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_L_PU_00:                         # 381
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_H_L_PU_01:                         # 382
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_IZUNA_ACT_01:                      # 383
    move 0x8D002800, 0x7F, 0
      frames 107, 178, 178
      throw 48, M_IZUNA_YARARE, 0, 0, 10
      jump 0, 61, 107, 107, 0.1, 0.0, 1.0
      events
    at_sound 4, sd_kaiten1_22
    at_voice 55, 0
    at_sound 60, sd_kaiten1_22
    at_effect 61, 0x30003, 9
    at_effect 72, 0, 9
    at_sound 92, sd_kaiten1_22
    at_sound 105, sd_kaiten1_22
    at_sound 146, sd_kaiten1_22
    at_state 151, 23
    at_sound 155, sd_Khit6_22
    at_end

move_IZUNA_YARARE:                      # 384
    move 0x8F021800, 0x7F, 4
      lands_at 108, -0x8000
      jump 0, 1, 107, 107, 0.63, 0.0, 1.0
      events
    at_face 1, 1
    at_effect 1, 0x30003, 9
    at_effect 12, 0, 9
    at_sound 108, sd_Khit1_22
    at_sound 108, sd_Down05_16
    at_part_effect 108, 3
    at_effect 108, 5, 9
    at_state 151, 23
    at_end

move_JACKY_PU_11:                       # 388
    move 0x84800000, 0, 0
      frames 8, 10, 28
      attack 6, 0, 10, 16384, 0, 0x4000000, 0, 0, 18
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_JACKY_PU_11_VF3:                   # 389
    move 0x84800000, 0, 0
      frames 8, 10, 28
      attack 6, 0, 12, 32768, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_JACKY_PU_12:                       # 390
    move 0x84800000, 0, 0
      frames 11, 13, 30
      attack 5, 0, 12, 0, 0, 0xA
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_JACKY_SY_KI_SYO_L:                 # 391
    move 0x94800400, 0x80, 0x80
      frames 14, 15, 40
      attack 10, 2, 15, 0, 0, 0x4000003
      blow_kind 0x10000
      events
    at_effect 9, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_JACKY_SY_KI_SYO_L_02:              # 392
    move 0x95800000, 0x80, 0x80
      frames 20, 21, 48
      attack 14, 2, 19, 0, 0, 0x4000003
      blow_kind 0x80010000
      events
    at_effect 8, 0x20003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_JACKY_TA_CHANGE_TSU:               # 393
    move 0x85000400, 0, 0
      frames 1, 1, 20
      events
    at_sound 1, sd_kaiten1_22
    at_status 9, 21
    at_sound 19, sd_Khit6_22
    at_end

move_JAC_SDNG_M_NA:                     # 394
    move 0x87002400, 0, 0
      frames 10, 113, 113
      throw 10, M_JAC_SDNG_M_YA, -0x31C7, 0, 10
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 10
    at_effect 5, 0x10003, 9
    at_voice 10, 7
    at_sound 10, sd_motion4e_44
    at_effect 14, 0, 9
    at_sound 27, sd_kaiten1_22
    at_effect 27, 0x10003, 9
    at_effect 33, 0, 9
    at_effect 49, 0x10003, 9
    at_sound 55, sd_kaiten1_22
    at_hand 65, 1, 1, 80
    at_voice 68, 0
    at_state 73, 23
    at_effect 78, 0, 9
    at_flip_mirror 103
    at_end

move_JAC_SDNG_M_YA:                     # 395
    move 0x87021900, 0, 0x7F
      lands_at 76, -0x8000
      events
    at_face 1, 1
    at_sound 14, sd_Khit1_22
    at_hurt 14, 5
    at_sound 32, sd_Khit1_22
    at_hurt 32, 10
    at_part_effect 32, 1
    at_sound 71, sd_Khit1_22
    at_hurt 71, 15
    at_part_effect 71, 3
    at_sound 78, sd_Down05_16
    at_effect 78, 5, 9
    at_end

move_JAC_SDNG_NA:                       # 396
    move 0x87002000, 0, 0
      frames 10, 113, 113
      throw 10, M_JAC_SDNG_YA, 0x31C7, 0, 10
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 10
    at_effect 5, 0x20003, 9
    at_voice 10, 7
    at_sound 10, sd_motion4e_44
    at_effect 14, 0, 9
    at_sound 27, sd_kaiten1_22
    at_effect 27, 0x20003, 9
    at_effect 33, 0, 9
    at_effect 49, 0x20003, 9
    at_sound 55, sd_kaiten1_22
    at_hand 65, 1, 1, 80
    at_voice 68, 0
    at_state 73, 23
    at_effect 78, 0, 9
    at_end

move_JAC_SDNG_YA:                       # 397
    move 0x87021900, 0, 0x7F
      lands_at 78, -0x8000
      events
    at_face 1, 1
    at_sound 14, sd_Khit1_22
    at_hurt 14, 5
    at_sound 32, sd_Khit1_22
    at_hurt 32, 10
    at_part_effect 32, 1
    at_sound 71, sd_Khit1_22
    at_hurt 71, 15
    at_part_effect 71, 3
    at_sound 78, sd_Down05_16
    at_effect 78, 5, 9
    at_end

move_JAS_IWA_N:                         # 398
    move 0x87002000, 0, 0
      frames 20, 250, 250
      throw 65, M_JAS_IWA_Y, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_throw_camera 16, 15, 144, 1
    at_effect 50, 0x20, 9
    at_sound 55, sd_kaiten1_22
    at_sound 75, sd_kaiten1_22
    at_effect 90, 0x20, 9
    at_sound 95, sd_kaiten1_22
    at_sound 110, sd_kaiten1_22
    at_sound 119, sd_kaiten1_22
    at_voice 125, 3
    at_sound 134, sd_kaiten1_22
    at_sound 142, sd_kaiten1_22
    at_state 145, 23
    at_hand 150, 0, 1, 172
    at_hand 150, 1, 1, 172
    at_effect 210, 0x20, 9
    at_end

move_JAS_IWA_Y:                         # 399
    move 0x87021800, 0, 4
      lands_at 177, 0x4000
      break_fall 173, 1, 999, 50
      events
    at_face 1, 1
    at_hand 1, 0, 0, 22
    at_hand 1, 1, 0, 22
    at_trail 40, 0, 255, 120, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 40, 1, 255, 120, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 40, 8, 255, 120, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_state 145, 23
    at_wall_hit 147, 1, M_DMY_TA_DOWN_B, 80
    at_wall_hit 165, 0, M_DMY_TA_DOWN_B, 0
    at_sound 177, sd_Down05_16
    at_effect 177, 5, 9
    at_end

move_JAS_NAGE_DOWN:                     # 400
    move 0x87002000, 0, 0
      frames 1, 212, 212
      throw 40, M_JAS_YARARE_DOWN, -0x8000, 0, 10
      events
    at_voice 1, 5
    at_sound 88, sd_kaiten1_22
    at_sound 108, sd_kaiten1_22
    at_sound 128, sd_kaiten1_22
    at_sound 144, sd_kaiten1_22
    at_state 163, 23
    at_end

move_JAS_YARARE_DOWN:                   # 403
    move 0x85021800, 4, 4
      lands_at 192
      break_fall 188, 1, 999, 30
      events
    at_face 1, 1
    at_trail 70, 0, 255, 80, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 70, 1, 255, 80, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 70, 8, 255, 80, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_state 163, 23
    at_wall_hit 164, 1, M_DMY_TA_DOWN_B, 45
    at_wall_hit 191, 0, M_DMY_TA_DOWN_B, 0
    at_sound 192, sd_Down05_16
    at_effect 192, 5, 9
    at_status 195, 24
    at_status 220, 16
    at_end

move_JAS_NSTART:                        # 402
    move 0x84800200, 0, 0
      frames 21, 23, 60
      attack 40, 9, 0, 32768, 0, 7
      leap -0.5, 0.0, 0.9, 15, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_JAS_NAGE_ISA_WA:                   # 401
    move 0x87002000, 0, 0
      frames 20, 240, 240
      throw 100, M_JAS_YARARE_ISA_WA, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_voice 10, 5
    at_sound 10, sd_kaiten1_22
    at_sound 104, sd_kaiten1_22
    at_sound 124, sd_kaiten1_22
    at_sound 144, sd_kaiten1_22
    at_sound 164, sd_kaiten1_22
    at_state 179, 23
    at_sound 180, sd_kaiten1_22
    at_end

move_JAS_YARARE_ISA_WA:                 # 404
    move 0x8D021800, 0, 4
      frames 1, 230, 230
      lands_at 208
      jump 0, 1, 206, 208, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_hand 1, 0, 0, 22
    at_hand 1, 1, 0, 22
    at_effect 90, 0xC0003, 9
    at_effect 140, 0, 9
    at_state 179, 23
    at_wall_hit 180, 1, M_DMY_TA_DOWN_B, 80
    at_push 185, 0x7FF8, 0.07, 0.0
    at_wall_hit 194, 0, M_DMY_TA_DOWN_B, 0
    at_sound 208, sd_Down05_16
    at_effect 208, 5, 9
    at_end

move_JEF_3HEADS_01_DWN:                 # 405
    move 0x87020800, 0x7F, 4
      turned -0x8000
      events
    at_face 1, 1
    at_sound 12, sd_Down05_16
    at_end

move_JEF_3HEADS_01_NA:                  # 406
    move 0x84002000, 0, 0
      frames 20, 27, 87
      throw 20, M_JEF_3HEADS_01_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 4
    at_effect 11, 0x20003, 9
    at_effect 17, 0, 9
    at_state 32, 23
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_end

move_JEF_3HEADS_01_YA:                  # 407
    move 0x87001800, 0, 0
      frames 1, 89, 89
      lands_at 26, -0x8000
      choice 3, 27, M_JEF_3HEADS_01_DWN
      events
    at_face 1, 1
    at_sound 26, sd_submission01_22
    at_sound 26, sd_Khit1_22
    at_part_effect 27, 3
    at_state 32, 23
    at_face 40, 0
    at_end

move_JEF_3HEADS_02_NA:                  # 408
    move 0x84002000, 0x7F, 0
      frames 20, 34, 98
      throw 13, M_JEF_3HEADS_02_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_state 70, 23
    at_end

move_JEF_3HEADS_02_YA:                  # 409
    move 0x87001800, 0x7F, 0
      frames 1, 103, 103
      lands_at 33, -0x8000
      choice 3, 34, M_JEF_3HEADS_01_DWN
      events
    at_face 1, 1
    at_sound 33, sd_submission01_22
    at_sound 33, sd_Khit1_22
    at_part_effect 34, 3
    at_face 45, 0
    at_state 70, 23
    at_end

move_JEF_DN_FUCK_YA:                    # 410
    move 0x95004000, 0, 0x80
      frames 2, 3, 26
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_face 1, 1
    at_face 25, 0
    at_status 25, 24
    at_end

move_JEF_DON2:                          # 411
    move 0x84800400, 0x7F, 0, 0x20000000
      frames 17, 21, 52
      attack 39, 1, 30, 32768, 0, 0x20014, 6
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 0
    at_sound 15, sd_kaiten1_22
    at_no_state 30, 2
    at_hand 45, 0, 2, 52
    at_hand 45, 1, 2, 52
    at_flip_mirror 50
    at_end

move_JEF_DON_WA:                        # 412
    move 0x84800000, 0, 0
      frames 19, 20, 65
      attack 39, 1, 20, 0, 0, 0x20009
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 14, 4
    at_sound 14, sd_kaiten1_22
    at_hand 50, 0, 2, 65
    at_hand 50, 1, 2, 65
    at_end

move_JEF_WCHOP_N:                       # 413
    move 0x85800000, 0, 0
      frames 18, 20, 36
      attack 39, 3, 15, 0, 0, 0x11
      events
    at_hand 1, 0, 0, 15
    at_hand 1, 1, 0, 15
    at_effect 7, 0x30003, 9
    at_status 9, 4
    at_voice 12, 0
    at_effect 14, 0, 9
    at_sound 17, sd_kaiten1_22
    at_sound 19, sd_Khit6_22
    at_no_status 19, 4
    at_hand 22, 0, 2, 35
    at_hand 22, 1, 2, 35
    at_end

move_JEF_WFP_013:                       # 414
    move 0x85800000, 0, 0
      frames 19, 23, 56
      attack 17, 1, 40, 32768, 0, 0x20008
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 16, sd_kaiten1_22
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_end

move_JEF_WFP_101:                       # 415
    move 0x84800000, 0, 0
      frames 15, 16, 36
      attack 5, 0, 20, 0, 0, 0x30000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 12
    at_sound 10, sd_motion4e_44
    at_hand 25, 0, 2, 35
    at_hand 25, 1, 2, 35
    at_end

move_JUDO_OG_NA:                        # 416
    move 0x87002000, 0, 0
      frames 20, 99, 99
      throw 45, M_JUDO_OG_YA, 0x444, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 0, 10
    at_sound 10, sd_kaiten1_22
    at_voice 10, 13
    at_effect 24, 0x20003, 9
    at_sound 44, sd_kaiten1_22
    at_effect 48, 0, 9
    at_state 67, 23
    at_end

# Also DMY_JUDO_OG_YA (2734).
move_JUDO_OG_YA:                        # 417
    move 0x87021800, 0, 4
      frames 20, 80, 80
      lands_at 58, -0x29F5
      events
    at_face 1, 1
    at_effect 40, 0x30003, 9
    at_effect 48, 0, 9
    at_sound 58, sd_Down05_16
    at_effect 58, 5, 9
    at_state 67, 23
    at_end

move_JUN_BACK:                          # 418
    move 0x8E880000, 0, 0
      frames 30, 68, 113
      attack 19, 3, 30, 0, 0, 9
      jump 0, 13, 93, 95, 0.8, 0.0, 1.0
      turned 0
      events
    at_sound 12, sd_kaiten1_22
    at_end

move_JUS_BRKI_DK:                       # 419
    move 0x8C880800, 0x7F, 0
      frames 15, 16, 45
      attack 14, 3, 24, 32768, 0, 0x2001F
      jump 0, 1, 17, 25, 1.0, 0.0, 1.0
      events
    at_effect 1, 0x30003, 9
    at_effect 4, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_JUS_DKMKI_01:                      # 420
    move 0x8C800000, 0, 0
      frames 9, 11, 40
      attack 15, 3, 24, 0, 0, 0x20014, 6
      jump 0, 1, 12, 22, 0.8, 0.0, 1.0
      events
    at_hand 1, 0, 1, 7
    at_hand 1, 1, 1, 7
    at_sound 7, sd_kaiten1_22
    at_end

move_JUS_D_KNACKLE_DK:                  # 421
    move 0x8C880000, 0, 0
      frames 18, 20, 65
      attack 40, 3, 32, 32768, 0, 0x20015, 9
      jump 0, 11, 29, 45, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_trail 1, 1, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 0, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 12, 0
    at_sound 14, sd_motion4e_44
    at_end

move_JUS_KI_01_01:                      # 422
    move 0x8C800000, 0, 0
      frames 16, 18, 34
      attack 9, 3, 20, 32768, 0, 0x11
      jump 0, 1, 8, 32, 1.07, 0.0, 1.0
      events
    at_sound 14, sd_kaiten1_22
    at_end

move_JUS_KI_DK:                         # 423
    move 0x8C880000, 0, 0
      frames 18, 19, 40
      attack 14, 3, 30, 32768, 0, 1
      jump 0, 1, 18, 19, 1.0, 0.0, 1.0
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_JUS_KI_KAGE:                       # 424
    move 0x8C880000, 0, 0
      frames 10, 12, 45
      attack 10, 3, 20, 32768, 0, 0x20025
      jump 0, 10, 22, 40, 1.07, 0.0, 1.0
      events
    at_sound 5, sd_kaiten1_22
    at_effect 7, 0x10003, 9
    at_end

move_JUS_LANDKI_DK:                     # 425
    move 0x8C880000, 0x7F, 0
      frames 14, 16, 38
      attack 14, 1, 24, 32768, 0, 0x20001
      jump 0, 1, 4, 5, 1.5, 0.0, 1.0
      events
    at_sound 11, sd_kaiten1_22
    at_end

move_JUS_PKY_ROLL_KI:                   # 426
    move 0x8C800000, 0, 0
      frames 24, 28, 54
      attack 15, 3, 24, 0, 0, 0xA0001
      jump 0, 1, 5, 25, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 6, 0x10003, 9
    at_voice 12, 0
    at_sound 22, sd_kaiten1_22
    at_end

move_JUS_PU_KAGE:                       # 427
    move 0x8C880000, 0, 0
      frames 22, 24, 45
      attack 6, 3, 15, 32768, 0, 0x20013, 9
      jump 0, 10, 19, 41, 1.07, 0.0, 1.0
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_effect 7, 0x30003, 9
    at_effect 18, 0, 9
    at_sound 19, sd_kaiten1_22
    at_hand 35, 0, 2, 42
    at_hand 35, 1, 2, 42
    at_end

move_JUS_SKI_DK:                        # 428
    move 0x8C880400, 0x7F, 0
      frames 15, 16, 45
      attack 15, 3, 20, 32768, 0, 0x2001F
      jump 0, 1, 17, 25, 1.0, 0.0, 1.0
      events
    at_sound 13, sd_kaiten1_22
    at_flip_mirror 32
    at_end

move_JUS_SKI_DK1:                       # 429
    move 0x8C880000, 0x7F, 0
      frames 14, 17, 37
      attack 15, 3, 24, 32768, 0x38E3, 0x3000E
      jump 0, 1, 4, 29, 1.2, 0.0, 1.0
      events
    at_sound 12, sd_kaiten1_22
    at_end

move_JUS_SKI_DK2:                       # 430
    move 0x8C880400, 0x7F, 0
      frames 15, 16, 45
      attack 15, 3, 24, 32768, 0, 0x2001F
      jump 0, 1, 17, 25, 1.0, 0.0, 1.0
      events
    at_effect 1, 0x30003, 9
    at_effect 4, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_flip_mirror 32
    at_end

move_JUS_SY_LANDKI_DK:                  # 431
    move 0x8C880000, 0x7F, 0x80
      frames 16, 18, 50
      attack 14, 2, 15, 32768, 0, 0x30010
      jump 0, 1, 5, 6, 1.5, 0.0, 1.0
      events
    at_status 6, 3
    at_sound 14, sd_kaiten1_22
    at_end

move_JU_BKI_SYO_BIRD:                   # 432
    move 0x8C880800, 0x7F, 0, 0x400000
      frames 11, 23, 50
      attack 9, 3, 30, 32768, 0, 0x20006, 10, 0, 22
      jump 0, 1, 22, 24, 0.8, 0.0, 1.0
      leap -0.5, 0.0, 1.2, 10, 1
      events
    at_trail 8, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 9, sd_kaiten1_22
    at_end

move_JU_BKI_SYO_DK6:                    # 433
    move 0x8E880000, 0, 0
      frames 12, 16, 69
      attack 21, 3, 32, 32768, 0, 0xA0017, 5, 0, 32
      jump 0, 1, 14, 15, 1.0, 0.0, 1.0
      turned 0
      events
    at_wall_jump 1, 1
    at_voice 8, 0
    at_sound 10, sd_kaiten1_22
    at_wall_jump 16, 0
    at_status 17, 31
    at_sound 18, sd_Khit6_22
    at_no_status 41, 31
    at_end

move_JU_BKI_SYO_S:                      # 434
    move 0x8C880000, 0, 0
      frames 12, 16, 59
      attack 21, 3, 32, 32768, -0x8000, 0xA0001, 5, 1
      jump 0, 1, 1, 15, 1.0, 0.0, 1.0
      events
    at_voice 8, 0
    at_sound 10, sd_kaiten1_22
    at_status 23, 31
    at_no_status 48, 31
    at_end

move_JU_DKAKI_01:                       # 435
    move 0x8C880000, 0, 0
      frames 15, 17, 40
      attack 14, 3, 25, 32768, 0, 0x20013
      jump 0, 1, 18, 31, 0.98, 0.0, 1.0
      events
    at_sound 13, sd_kaiten1_22
    at_end

move_JU_DKAKI_02:                       # 436
    move 0x8C880400, 0x7F, 0
      frames 15, 16, 45
      attack 15, 3, 35, 32768, 0, 0x30001, 5, 1
      jump 0, 1, 17, 25, 1.0, 0.0, 1.0
      events
    at_sound 13, sd_kaiten1_22
    at_flip_mirror 32
    at_end

move_JU_DKKI_01:                        # 437
    move 0x8C880000, 0, 0
      frames 15, 17, 30
      attack 14, 3, 24, 32768, 0, 0x20013, 9
      jump 0, 1, 16, 18, 0.72, 0.0, 1.0
      events
    at_sound 13, sd_kaiten1_22
    at_end

move_JU_DKLKI_01:                       # 438
    move 0x8C880000, 0, 0
      frames 8, 11, 30
      attack 15, 7, 24, 0, 0, 0xA0014, 6, 0, 17
      jump 0, 1, 5, 9, 1.0, 0.0, 1.0
      events
    at_sound 6, sd_kaiten1_22
    at_end

move_JU_HIZAOTOSHI:                     # 439
    move 0x8C880000, 0, 0
      frames 9, 24, 39
      attack 14, 3, 20, 0, 0, 0x10001
      jump 0, 1, 11, 28, 0.98, 0.0, 1.0
      events
    at_sound 9, sd_kaiten1_22
    at_end

move_JU_KA_UP1R:                        # 440
    move 0x8080000, 0x7F, 0x7F, 0x400001
      frames 1, 20, 30
      jump 0, 1, 30, 30, 1.15, 0.0, 1.0
      stop

move_JU_KI_M_3PU:                       # 441
    move 0x8C800400, 0, 0, 0x20000000
      frames 15, 18, 70
      attack 10, 3, 30, 32768, 0, 0x20018, 5
      events
    at_effect 12, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_no_state 23, 2
    at_flip_mirror 60
    at_end

move_JU_KI_START:                       # 442
    move 0x8C880000, 0, 0
      frames 15, 18, 80
      attack 10, 3, 15, 32768, 0, 0x20001, 6, 1, 5
      jump 0, 14, 42, 66, 1.02, 0.0, 1.0, 2
      events
    at_sound 14, sd_kaiten1_22
    at_end

move_JU_KI_SYO_L:                       # 443
    move 0x8C880000, 0x7F, 0
      frames 10, 12, 39
      attack 10, 3, 30, 32768, -0x2000, 0x4020001
      jump 0, 1, 14, 28, 1.02, 0.0, 1.0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_kaiten1_22
    at_end

move_JU_KI_SYO_S:                       # 444
    move 0x8C880000, 0, 0
      frames 12, 16, 26
      attack 14, 3, 30, 32768, 0, 0x30001
      jump 0, 1, 18, 20, 0.91, 0.0, 1.0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_kaiten1_22
    at_end

move_JU_PKY_BOAD:                       # 445
    move 0x8C880000, 0, 0
      frames 50, 55, 79
      attack 13, 3, 50, 32768, 0, 0xA0013, 9
      jump 0, 1, 1, 49, 0.67, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_wall_jump 1, 1
    at_wall_jump 16, 0
    at_weapon 19, 1, 18
    at_voice 46, 0
    at_sound 48, sd_motion4e_44
    at_weapon 75, 0, 18
    at_end

move_JU_PU_DH:                          # 446
    move 0x8C880000, 0, 0
      frames 60, 62, 80
      attack 13, 3, 40, 32768, 0, 0xA0013, 9
      jump 0, 9, 9, 59, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_voice 60, 0
    at_sound 60, sd_motion4e_44
    at_end

move_JU_PU_SH:                          # 447
    move 0x8C880000, 0, 0
      frames 50, 55, 79
      attack 5, 3, 40, 32768, 0, 0xA0013, 9
      jump 0, 1, 1, 49, 0.67, 0.0, 1.0
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_wall_jump 1, 1
    at_wall_jump 16, 0
    at_voice 46, 0
    at_sound 48, sd_motion4e_44
    at_end

move_JU_PU_SYO_AKI:                     # 448
    move 0x8C880000, 0, 0
      frames 35, 37, 66
      attack 6, 3, 20, 32768, 0, 0x20009
      jump 0, 1, 32, 32, 1.07, 0.0, 1.0
      events
    at_hand 1, 0, 1, 35
    at_hand 1, 1, 1, 35
    at_sound 31, sd_kaiten1_22
    at_end

move_JU_YARARE:                         # 449
    move 0x87020800, 0, 4
      jump 0, 2, 11, 11, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_sound 11, sd_Down05_16
    at_effect 11, 5, 9
    at_end

move_KABENAGE_N:                        # 451
    move 0x87002800, 0, 0
      frames 10, 150, 150
      throw 50, M_KABENAGE_Y, -0x8000, 52, 59
      events
    at_hand 1, 1, 2, 22
    at_voice 10, 6
    at_sound 52, sd_kaiten1_22
    at_hand 140, 1, 1, 162
    at_end

move_KABENAGEN_N:                       # 450
    move 0x87002800, 0, 0
      frames 10, 130, 130
      throw 35, M_KABENAGE_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 10, 7, 2
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 6
    at_sound 52, sd_kaiten1_22
    at_state 122, 23
    at_end

move_KABENAGE_Y:                        # 452
    move 0x85021000, 0, 4
      lands_at 60
      events
    at_face 1, 1
    at_unused 59, 36
    at_sound 60, sd_Net1e_22
    at_sound 120, sd_Down05_16
    at_effect 120, 5, 9
    at_state 122, 23
    at_end

move_KABE_NSTART:                       # 453
    move 0x84800000, 0, 0
      frames 11, 13, 30
      attack 13, 8, 4, 32768, 0, 0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_KABE_SORI_NA:                      # 454
    move 0x85002800, 0, 0
      frames 78, 170, 170
      throw 60, M_KABE_SORI_YA, 0, 0, 10
      events
    at_sound 10, sd_kaiten1_22
    at_voice 40, 5
    at_sound 68, sd_kaiten1_22
    at_state 117, 23
    at_end

move_KABE_SORI_YA:                      # 455
    move 0x85021000, 0, 4
      lands_at 78, 0x4000
      events
    at_face 1, 1
    at_turning 1, 0
    at_part_effect 73, 1
    at_sound 73, sd_Net1e_22
    at_unused 78, 36
    at_part_effect 78, 1
    at_sound 78, sd_Down05_16
    at_sound 78, sd_Net1e_22
    at_turning 79, 1
    at_state 117, 23
    at_end

move_KAGE_HIZA_OTOSHI:                  # 456
    move 0x84800000, 0, 0
      frames 32, 36, 66
      attack 21, 1, 32, 32768, -0x8000, 0x20028
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 18, 0x30003, 9
    at_sound 25, sd_bakuten1_22
    at_effect 28, 0, 9
    at_sound 41, sd_Khit6_22
    at_hand 51, 0, 0, 70
    at_hand 51, 1, 0, 70
    at_end

move_KAGE_PU_00_01_VF3:                 # 457
    move 0x84800000, 0, 0
      frames 8, 10, 21
      attack 5, 0, 10, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 8, sd_motion4e_44
    at_end

move_KAGE_PU_03_01_VF3:                 # 458
    move 0x84800000, 0x7F, 0
      frames 8, 10, 26
      attack 6, 0, 10, 0, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_KAGE_PU_07_01_VF3:                 # 459
    move 0x84800000, 0x7F, 0
      frames 8, 10, 28
      attack 5, 0, 12, 0, 0, 0x26
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 7, sd_motion4e_44
    at_end

move_KAGE_SAKA_NA:                      # 460
    move 0x87002000, 0x7F, 0
      frames 19, 100, 100
      throw 40, M_KAGE_SAKA_YA, 0x4000, 0, 10
      events
    at_voice 1, 0
    at_sound 2, sd_punchD_2_22
    at_sound 14, sd_kaiten1_22
    at_state 22, 23
    at_end

move_KAGE_SAKA_YA:                      # 461
    move 0x87021000, 0, 4
      lands_at 36, 0x271C
      events
    at_face 1, 1
    at_hand 1, 1, 2, 9
    at_hand 1, 0, 2, 9
    at_effect 16, 0x30003, 9
    at_state 22, 23
    at_wall_hit 23, 1, M_DMY_TA_DOWN_B, 55
    at_effect 24, 0, 9
    at_wall_hit 28, 0, M_DMY_TA_DOWN_B, 0
    at_sound 36, sd_Down05_16
    at_effect 36, 5, 9
    at_end

move_KAGE_SY_KI_SYO_L:                  # 462
    move 0x94800000, 0x80, 0x80
      frames 16, 17, 40
      attack 9, 2, 15, 0, 0, 0x10003
      blow_kind 0x80010000
      events
    at_sound 12, sd_kaiten1_22
    at_effect 13, 0x20003, 9
    at_end

move_KAG_TP_462:                        # 463
    move 0x8C800400, 0, 0, 0x20000000
      frames 25, 33, 75
      attack 21, 3, 40, 32768, 0, 0x20009, 5
      events
    at_sound 17, sd_kaiten1_22
    at_effect 19, 0x30003, 9
    at_turning 21, 0
    at_no_state 35, 2
    at_flip_mirror 40
    at_end

move_KATAGURUMA_NA_RT_WA:               # 464
    move 0x87002000, 0, 0
      frames 20, 110, 110
      throw 40, M_KATAGURUMA_YA_RT_WA, 0x78E3, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      events
    at_sound 10, sd_kaiten1_22
    at_voice 10, 4
    at_end

move_KATAGURUMA_YA_RT_WA:               # 465
    move 0x87021800, 0, 4
      frames 20, 90, 90
      lands_at 72, 0x671C
      events
    at_face 1, 1
    at_effect 42, 0x30003, 9
    at_effect 53, 0, 9
    at_sound 65, sd_kaiten1_22
    at_sound 72, sd_Down05_16
    at_effect 72, 5, 9
    at_end

move_KB_TA_DOWN_B_R:                    # 466
    move 0x8C020900, 0, 0x7F
      jump 0, 2, 11, 12, 1.14, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 3, 29
    .4byte  0xA02E08
    at_sound 48, sd_Down05_16
    at_end

move_KICK_01:                           # 467
    move 0x84800000, 0, 0
      frames 14, 17, 43
      attack 10, 1, 24, 32768, 0, 0x2000A
      blow_kind 0x440000
      events
    at_effect 8, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_KICK_02:                           # 468
    move 0x84800000, 0, 0
      frames 14, 16, 46
      attack 15, 1, 25, 0, 0, 0x2000A
      cancel 11, 6, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 8, 0
    at_sound 10, sd_kaiten1_22
    at_end

move_KICK_CHAGI:                        # 469
    move 0x84800000, 0x7F, 0
      frames 16, 21, 45
      attack 15, 1, 20, 0, 0, 6, 10
      blow_kind 0x440000
      events
    at_trail 1, 4, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 8, 1
    at_sound 10, sd_kaiten1_22
    at_end

move_KICK_NERI:                         # 470
    move 0x84800000, 0, 0x7F
      frames 12, 14, 65535
      attack 15, 1, 20, 32768, 0, 0xC, 7
      next_move M_KICK_CHAGI
      blow_kind 0x28000
      events
    at_trail 5, 4, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 8, 0
    at_sound 10, sd_kaiten1_22
    at_end

move_KICK_SUKUI_2_NAGE_WA:              # 471
    move 0x87002800, 0, 0
      frames 20, 65, 65
      throw 25, M_KICK_SUKUI_2_YARARE_WA, -0x471D, 0, 10
      answer M_PAI_SUKUI_KAESI_NA, 15, 15, 2
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 0, 10
    at_voice 1, 5
    at_sound 25, sd_kaiten1_22
    at_state 40, 23
    at_end

move_KICK_SUKUI_2_YARARE_WA:            # 472
    move 0x87021000, 0x7F, 4
      lands_at 40, 0x71C7
      events
    at_face 1, 1
    at_sound 40, sd_Down05_16
    at_effect 40, 5, 9
    at_end

move_KICK_TOE_00:                       # 473
    move 0x84800000, 0, 0
      frames 14, 16, 46
      attack 15, 1, 19, 32768, 0, 0xA, 1, 0, 26, 20
      cancel 11, 6, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_KICK_YAKUZA:                       # 474
    move 0x84800000, 0, 0
      frames 18, 20, 48
      attack 15, 1, 30, 0, 0, 0x20004
      cancel 11, 6, 6
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_voice 14, 1
    at_sound 16, sd_kaiten1_22
    at_end

move_KICK_YAKUZA01:                     # 475
    move 0x84800000, 0, 0
      frames 18, 20, 48
      attack 15, 1, 24, 32768, 0, 0x20004, 0, 0, 20
      cancel 14, 11, 11
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_voice 14, 0
    at_sound 16, sd_kaiten1_22
    at_end

move_KIRARE_DOWN:                       # 476
    move 0x8D020000, 0, 4
      jump 0, 2, 11, 11, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_sound 54, sd_Down05_16
    at_effect 54, 5, 9
    at_end

move_KI_LOW_YOKO:                       # 477
    move 0x94800000, 0x80, 0x80
      frames 18, 20, 49
      attack 14, 2, 20, 0, 0, 0x20010, 0, 0, 19
      blow_kind 0x80010000
      events
    at_effect 1, 0x20003, 9
    at_voice 14, 0
    at_sound 16, sd_kaiten1_22
    at_end

move_KI_ROLLRUN_PKY:                    # 478
    move 0x8C880000, 0x7F, 0
      frames 30, 35, 64
      attack 14, 1, 32, 32768, 0, 0x20006, 10
      blow_kind 0x80440000
      events
    at_effect 6, 0x10003, 9
    at_trail 10, 5, 255, 26, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 22, 1
    at_sound 24, sd_kaiten1_22
    at_sound 34, sd_Khit6_22
    at_end

move_KKT_SY_SKI:                        # 479
    move 0x94800000, 0x80, 0x80
      frames 19, 25, 50
      attack 15, 2, 35, 0, 0, 0x20010, 1
      blow_kind 0x1000
      events
    at_effect 7, 0x20003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_KOE_LB_011:                        # 480
    move 0x87800400, 0, 0
      frames 10, 11, 26
      attack 5, 0, 14, 0, 0, 0x400002B
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_flip_mirror 25
    at_end

move_KOSURI_2_N:                        # 481
    move 0x85002000, 0, 0
      frames 10, 124, 124
      throw 15, M_KOSURI_2_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 10, 7, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 1, 6
    at_sound 2, sd_motion4e_44
    at_sound 37, sd_kaiten1_22
    at_hand 80, 0, 1, 102
    at_hand 80, 1, 1, 102
    at_state 100, 23
    at_end

move_KOSURI_2_Y:                        # 482
    move 0x87021800, 0, 4
      lands_at 50, -0x4000
      events
    at_face 1, 1
    at_sound 11, sd_submission01_22
    at_unused 12, 36
    at_hurt 12, 20
    at_sound 12, sd_Net1e_22
    at_sound 49, sd_Down05_16
    at_effect 49, 5, 9
    at_state 100, 23
    at_end

move_KOSURI_N:                          # 483
    move 0x85002000, 0, 0
      frames 10, 100, 100
      throw 30, M_KOSURI_Y, 0, 10, 20
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 6
    at_sound 25, sd_motion4e_44
    at_state 50, 23
    at_hand 80, 0, 1, 102
    at_hand 80, 1, 1, 102
    at_end

move_KOSURI_Y:                          # 485
    move 0x87021800, 0, 4
      lands_at 52, -0x4000
      events
    at_face 1, 1
    at_sound 16, sd_submission01_22
    at_unused 16, 36
    at_hurt 16, 20
    at_sound 16, sd_Net1e_22
    at_sound 44, sd_BahnWall00_22
    at_state 50, 23
    at_sound 52, sd_Down05_16
    at_effect 52, 5, 9
    at_end

move_KOSURI_NSTART:                     # 484
    move 0x84800000, 0, 0
      frames 11, 13, 30
      attack 13, 8, 4, 32768, 0, 0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_KOU_NA:                            # 486
    move 0x87002000, 0, 0
      frames 20, 119, 119
      throw 50, M_KOU_YA, -0x8000, 0, 10
      events
    at_voice 10, 4
    at_end

move_KOU_YA:                            # 487
    move 0x87021800, 0, 4
      lands_at 48, -0x8000
      events
    at_sound 48, sd_Down05_16
    at_end

move_KUBIORI_N:                         # 488
    move 0x85002000, 0, 0
      frames 6, 150, 150
      throw 20, M_KUBIORI_Y, 0, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 4
    at_hand 10, 0, 1, 22
    at_hand 10, 1, 1, 22
    at_throw_camera 31, 10, 0, 1
    at_end

move_KUBIORI_SY_N:                      # 489
    move 0x85002000, 0, 0
      frames 6, 150, 150
      throw 20, M_KUBIORI_SY_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 4
    at_hand 10, 0, 1, 22
    at_hand 10, 1, 1, 22
    at_throw_camera 31, 10, 0, 1
    at_end

move_KUBIORI_SY_Y:                      # 490
    move 0x85021000, 0x80, 4
      frames 6, 150, 150
      lands_at 126
      events
    at_face 1, 1
    at_sound 77, sd_submission01_8
    at_part_effect 77, 3
    at_hurt 80, 40
    at_effect 124, 5, 9
    at_sound 126, sd_Down05_16
    at_end

move_KUBIORI_Y:                         # 491
    move 0x85021000, 0x80, 4
      lands_at 126
      events
    at_face 1, 1
    at_sound 77, sd_submission01_8
    at_part_effect 77, 3
    at_hurt 80, 40
    at_effect 124, 5, 9
    at_sound 126, sd_Down05_16
    at_end

move_KUGURI_KI_N:                       # 492
    move 0x85002800, 0, 0
      frames 1, 70, 70
      throw 20, M_KUGURI_KI_Y, 0, 0, 10
      events
    at_hand 1, 0, 0, 22
    at_hand 1, 1, 0, 22
    at_sound 22, sd_kaiten1_22
    at_state 29, 23
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_KUGURI_KI_Y:                       # 493
    move 0x85021000, 0, 4
      lands_at 27
      events
    at_face 27, 1
    at_sound 27, sd_Khit1_22
    at_state 29, 23
    at_wall_hit 30, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 47, 0, M_DMY_TA_DOWN_B, 0
    at_sound 50, sd_Down05_16
    at_effect 50, 5, 9
    at_end

move_KUGURI_N:                          # 494
    move 0x87002000, 0, 0
      frames 10, 24, 56
      throw 0, M_KUGURI_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_effect 11, 0x11, 9
    at_sound 16, sd_motion4e_44
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

# Also DMY_KUGURI_Y (2740).
move_KUGURI_Y:                          # 495
    move 0x87001800, 0, 0
      frames 10, 68, 68
      lands_at 10, -0x8000
      events
    at_face 1, 1
    at_face 60, 0
    at_end

move_LAU_BACK_NA:                       # 496
    move 0x87002000, 0, 0
      frames 20, 100, 100
      throw 50, M_LAU_BACK_YA, -0x38E3, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 4
    at_sound 10, sd_kaiten1_22
    at_end

move_LAU_BACK_YA:                       # 497
    move 0x87021100, 0, 0x7F
      lands_at 49, 0x2AAA
      events
    at_face 1, 1
    at_effect 28, 0x30003, 9
    at_sound 31, sd_kaiten1_22
    at_effect 34, 0, 9
    at_state 37, 23
    at_wall_hit 38, 1, M_DMY_TA_DOWN_B, 55
    at_wall_hit 43, 0, M_DMY_TA_DOWN_B, 0
    at_sound 49, sd_Down05_16
    at_effect 49, 5, 9
    at_end

move_LAU_BDKICK:                        # 498
    move 0x8C800000, 0, 0
      frames 22, 25, 60
      attack 21, 3, 40, 32768, -0x8000, 0x20017, 5, 1, 10
      events
    at_voice 18, 3
    at_sound 20, sd_kaiten1_22
    at_status 29, 16
    at_no_status 48, 16
    at_end

move_LAU_CHISOTAI:                      # 499
    move 0x94800000, 0, 0x80
      frames 20, 22, 54
      attack 15, 2, 25, 0, 0, 0x30003
      blow_kind 0x10000
      events
    at_hand 5, 1, 0, 15
    at_effect 12, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_hand 35, 1, 1, 45
    at_end

move_LAU_DAT_SHIT:                      # 500
    move 0xA4000200, 0, 0
      frames 1, 1, 60
      events
    at_voice 1, 2
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_LAU_DAT_SMISS:                     # 501
    move 0x84800600, 0, 0
      frames 19, 21, 40
      attack 10, 4, 10, 32768, 0, 0x20007
      choice 1, 22, M_LAU_DAT_SHIT
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 3, 0x10003, 9
    at_effect 12, 0, 9
    at_sound 18, sd_kaiten1_22
    at_sound 20, sd_Khit6_22
    at_turning 21, 1
    at_flip_mirror 30
    at_end

move_LAU_DK_N:                          # 502
    move 0x87002000, 0, 0
      frames 20, 130, 130
      throw 65, M_LAU_DK_Y, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x20000
      events
    at_sound 10, sd_kaiten1_22
    at_voice 10, 5
    at_effect 44, 0x30003, 9
    at_sound 44, sd_kaiten1_22
    at_effect 55, 0, 9
    at_sound 75, sd_Khit6_22
    at_state 81, 23
    at_end

move_LAU_DK_Y:                          # 503
    move 0x85021800, 0, 4
      lands_at 80
      events
    at_face 1, 1
    at_sound 80, sd_Down05_16
    at_effect 80, 5, 9
    at_state 81, 23
    at_end

move_LAU_FROLL_KI01:                    # 505
    move 0x8C800000, 0, 0
      frames 21, 25, 48
      attack 15, 3, 30, 32768, 0, 0x4020001
      events
    at_effect 14, 0x10003, 9
    at_sound 19, sd_kaiten1_22
    at_sound 38, sd_Khit6_22
    at_end

move_LAU_HIJI_LL:                       # 506
    move 0x84800000, 0, 0
      frames 12, 14, 37
      attack 3, 1, 19, 32768, 0, 0x110011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_LAU_HIJI_STR:                      # 507
    move 0x85800400, 0x7F, 0
      frames 21, 23, 42
      attack 6, 0, 20, 32768, 0, 0x20017, 5
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_sound 17, sd_motion4e_44
    at_voice 17, 1
    at_flip_mirror 24
    at_end

move_LAU_KBNG_NA:                       # 508
    move 0x85002000, 0, 0
      frames 14, 125, 125
      throw 50, M_LAU_KBNG_YA, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 5
    at_effect 33, 0x30003, 9
    at_sound 37, sd_bakuten1_22
    at_effect 40, 0, 9
    at_sound 71, sd_Khit6_22
    at_sound 75, sd_kaiten1_22
    at_state 78, 23
    at_end

move_LAU_KBNG_YA:                       # 509
    move 0x85021900, 0, 0x7F
      frames 14, 90, 90
      lands_at 83
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_face 1, 1
    at_effect 65, 0x20003, 9
    at_effect 72, 0, 9
    at_state 78, 23
    at_wall_hit 79, 1, M_DMY_TA_DOWN_B, 55
    at_wall_hit 81, 0, M_DMY_TA_DOWN_B, 0
    at_sound 83, sd_Down05_16
    at_effect 83, 5, 9
    at_end

move_LAU_KOKUU:                         # 510
    move 0x8D800000, 0, 0
      frames 25, 28, 53
      attack 14, 3, 30, 32768, 0, 0x20011
      blow_kind 0x80028000
      events
    at_effect 13, 0x20003, 9
    at_sound 15, sd_kaiten1_22
    at_sound 40, sd_Khit6_22
    at_end

move_LAU_LB_031_01:                     # 511
    move 0x86800000, 0, 0x7F
      frames 12, 13, 65535
      attack 5, 2, 10, 0, -0x8000, 0x10002
      next_move M_LAU_LB_031_02
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 10, sd_motion4e_44
    at_end

move_LAU_LB_031_02:                     # 512
    move 0x86800C00, 0x7F, 0
      frames 5, 6, 22
      attack 6, 2, 10, 0, -0x8000, 0x4000002
      blow_kind 0x100000
      events
    at_hand 1, 0, 0, 4
    at_sound 2, sd_motion4e_44
    at_hand 10, 0, 1, 20
    at_hand 10, 1, 1, 20
    at_flip_mirror 15
    at_end

move_LAU_PK:                            # 513
    move 0x84800000, 0, 0
      frames 15, 16, 42
      attack 15, 7, 27, 0, 0, 0x10001
      blow_kind 0x440000
      events
    at_hand 1, 0, 1, 13
    at_hand 1, 1, 1, 13
    at_effect 3, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_LAU_PPK:                           # 514
    move 0x84800000, 0x7F, 0
      frames 16, 18, 42
      attack 10, 7, 30, 32768, 0, 0x3000D, 0, 0, 16
      blow_kind 0x440000
      events
    at_effect 10, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_LAU_PPPDK:                         # 516
    move 0x94800000, 0x7F, 0x80, 0x8000
      frames 17, 22, 56
      attack 15, 2, 40, 32768, 0x4000, 0x30019
      blow_kind 0x1000
      events
    at_effect 10, 0x10003, 9
    at_voice 12, 1
    at_sound 18, sd_Sonic03_16
    at_end

move_LAU_PPPK:                          # 517
    move 0x84800000, 0x7F, 0, 0x8000
      frames 17, 22, 56
      attack 10, 7, 50, 32768, 0x4000, 0x3000E
      blow_kind 0x2000
      events
    at_effect 11, 0x10003, 9
    at_voice 12, 0
    at_sound 22, sd_Sonic03_16
    at_end

move_LAU_PU00:                          # 518
    move 0x80800000, 0, 0
      frames 9, 11, 22
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 8
    at_sound 8, sd_motion4e_44
    at_hand 10, 1, 1, 12
    at_end

move_LAU_PU01:                          # 519
    move 0x84800000, 0, 0
      frames 8, 10, 25
      attack 6, 0, 12, 0, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_LAU_PU01R2:                        # 520
    move 0x87800000, 0x7F, 0
      frames 15, 18, 44
      attack 6, 1, 24, 0, 0, 0x4040000, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_LAU_PU02:                          # 521
    move 0x84800000, 0x7F, 0
      frames 10, 12, 30
      attack 5, 0, 14, 32768, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_LAU_PU02RDH:                       # 522
    move 0x85800800, 0x7F, 0, 0x20000000
      frames 29, 30, 62
      attack 13, 1, 28, 32768, 0, 0x20018, 5
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_sound 28, sd_motion4e_44
    at_no_state 35, 2
    at_end

move_LAU_PU10:                          # 523
    move 0x84800000, 0, 0
      frames 9, 11, 22
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 8
    at_sound 8, sd_motion4e_44
    at_hand 10, 1, 1, 12
    at_end

move_LAU_PU20:                          # 524
    move 0x84800000, 1, 0
      frames 9, 11, 22
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 8
    at_sound 8, sd_motion4e_44
    at_hand 10, 1, 1, 12
    at_end

move_LAU_RUPPER00:                      # 525
    move 0x86800000, 0, 0
      frames 21, 25, 54
      attack 5, 1, 27, 0, 0, 0x6000A, 4, 0, 18
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 3
    at_sound 19, sd_motion4e_44
    at_end

move_LAU_RUPPER01:                      # 526
    move 0x84800800, 0x7F, 0
      frames 27, 28, 46
      attack 5, 1, 19, 32768, 0, 0x4000A, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 25, sd_motion4e_44
    at_end

move_LAU_RUP_SKI:                       # 527
    move 0x84800800, 0, 0, 0x8000
      frames 33, 37, 64
      attack 15, 1, 30, 32768, 0x4000, 0x3000E
      blow_kind 0x2000
      events
    at_voice 20, 1
    at_effect 24, 0x10003, 9
    at_sound 27, sd_Sonic03_16
    at_end

move_LAU_RUP_SYKI:                      # 528
    move 0x94800800, 0, 0x80
      frames 18, 20, 50
      attack 15, 5, 25, 32768, 0, 0x3002A
      blow_kind 0x10000
      events
    at_hand 2, 1, 0, 15
    at_sound 16, sd_kaiten1_22
    at_effect 16, 0x10003, 9
    at_hand 30, 1, 1, 45
    at_end

move_LAU_SUPPER:                        # 529
    move 0x84800000, 0, 0, 0x20000000
      frames 21, 25, 57
      attack 5, 1, 35, 32768, 0x1C71, 0x20014, 8
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 5
    at_sound 13, sd_motion4e_44
    at_no_state 30, 2
    at_end

move_LAU_SYAJO:                         # 530
    move 0x84800000, 0, 0
      frames 13, 16, 38
      attack 6, 1, 22, 0, 0, 0x4000A, 1
      blow_kind 0xA00000
      events
    at_status 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_no_status 10, 3
    at_end

move_LAU_SYAJOL_PU:                     # 532
    move 0x84800000, 0x7F, 0
      frames 13, 14, 24
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 8
    at_sound 8, sd_motion4e_44
    at_end

move_LAU_SYAJO_SUP:                     # 535
    move 0x8C800000, 0x7F, 0
      frames 23, 27, 54
      attack 5, 1, 22, 32768, 0x1C71, 0x2000A, 4
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 14, 5
    at_sound 18, sd_motion4e_44
    at_end

move_LAU_SYAJ_2L:                       # 536
    move 0x84800000, 0, 0
      frames 13, 15, 38
      attack 6, 1, 22, 0, 0, 0x4000A, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_LAU_SYAKA:                         # 537
    move 0x84800000, 0, 0
      frames 13, 14, 35
      attack 5, 1, 17, 0, 0, 0x40027, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 0, 10
    at_sound 12, sd_motion4e_44
    at_end

move_LAU_SYAKA_L:                       # 538
    move 0x84800000, 0, 0
      frames 17, 18, 40
      attack 5, 1, 15, 0, 0, 0x40027, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 0, 10
    at_sound 16, sd_motion4e_44
    at_end

move_LAU_SYAKA_PU:                      # 540
    move 0x84800000, 0x7F, 0
      frames 9, 10, 32
      attack 6, 0, 10, 32768, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_LAU_SYAKA_PU02:                    # 541
    move 0x84800000, 0x7F, 0
      frames 10, 12, 32
      attack 5, 0, 14, 32768, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_LAU_SY_KI04:                       # 542
    move 0x95800400, 0x80, 0x80, 0x8000
      frames 19, 23, 60
      attack 14, 2, 19, 32768, -0x4000, 0x4020010
      blow_kind 0x80002000
      events
    at_sound 8, sd_Sonic03_16
    at_voice 10, 1
    at_effect 11, 0x20003, 9
    at_flip_mirror 50
    at_end

move_LAU_SY_KI_SYO_L_03:                # 543
    move 0x95800400, 0x80, 0x80
      frames 20, 21, 50
      attack 15, 2, 10, 0, -0x2000, 0x4000003
      blow_kind 0x10000
      events
    at_voice 15, 3
    at_effect 16, 0x10003, 9
    at_sound 18, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_LAU_SY_SKI_WA:                     # 544
    move 0x94800000, 0x80, 0x80, 0x8000
      frames 24, 29, 60
      attack 15, 2, 35, 32768, 0x4000, 0x30010
      damage_by_distance 20, 2.2, 1.4, 0, 0.0
      blow_kind 0x1000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 18, 0x10003, 9
    at_end

move_LAU_TAITO:                         # 545
    move 0x85800000, 0, 0
      frames 14, 16, 44
      attack 10, 1, 40, 32768, 0, 0x2000A
      blow_kind 0x440000
      events
    at_effect 8, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_LAU_TAITO_L:                       # 546
    move 0x85800000, 0, 0
      frames 16, 18, 48
      attack 10, 1, 32, 32768, 0, 0x2000A
      blow_kind 0x440000
      events
    at_effect 11, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_LAU_TA_KAMAE_VF3:                  # 547
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 2, 40
    at_hand 1, 1, 2, 40
    at_hand 60, 0, 2, 100
    at_hand 60, 1, 2, 100
    at_end

move_LAU_TA_KI_SYO_C:                   # 548
    move 0x84800400, 0x7F, 0, 0x8000
      frames 22, 25, 55
      attack 9, 7, 30, 32768, -0x2000, 0x402000E
      damage_by_distance 20, 2.2, 1.4, 0, 0.0
      blow_kind 0x80002000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 10, 0x20003, 9
    at_flip_mirror 30
    at_end

move_LAU_TA_RPU_MID:                    # 549
    move 0x86800000, 0, 0
      frames 15, 16, 34
      attack 5, 1, 19, 32768, -0x8000, 0x4000A
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 0, 10
    at_sound 12, sd_motion4e_44
    at_end

move_LAU_TA_SKI:                        # 550
    move 0x84800000, 0, 0, 0x8000
      frames 26, 29, 50
      attack 10, 7, 45, 32768, 0x4000, 0x3000E
      damage_by_distance 25, 2.2, 1.4, 0, 0.0
      blow_kind 0x2000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 18, 0x10003, 9
    at_end

move_LAU_TA_SKI_L:                      # 551
    move 0x84800000, 0, 0, 0x8000
      frames 15, 20, 56
      attack 10, 7, 50, 32768, 0x4000, 0xB000E
      blow_kind 0x2000
      events
    at_effect 11, 0x10003, 9
    at_voice 12, 0
    at_sound 15, sd_Sonic03_16
    at_end

move_LAU_TA_STRAIGHT:                   # 552
    move 0x84800400, 0, 0
      frames 12, 14, 40
      attack 6, 7, 24, 32768, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_voice 11, 1
    at_flip_mirror 12
    at_end

move_LAU_TA_USKI_WA:                    # 553
    move 0x86800000, 0, 0
      frames 15, 20, 40
      attack 9, 7, 30, 32768, -0x4000, 0x402000E
      blow_kind 0x80002000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 9, 0x20003, 9
    at_end

move_LAU_TS_SKI:                        # 554
    move 0x94800000, 0x80, 0x80, 0x8000
      frames 19, 23, 46
      attack 15, 2, 35, 32768, 0x4000, 0x30010
      blow_kind 0x1000
      damage_by_distance 20, 2.2, 1.4, 30, 1.8
      events
    at_sound 4, sd_Sonic03_16
    at_effect 12, 0x10003, 9
    at_end

move_LAU_USI_MIR_NA:                    # 555
    move 0x87002400, 0, 0
      frames 15, 112, 112
      throw 40, M_LAU_USI_MIR_YA, 0x5C71, 0, 10
      events
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_sound 8, sd_kaiten1_22
    at_voice 10, 7
    at_flip_mirror 100
    at_end

move_LAU_USI_MIR_YA:                    # 556
    move 0x87021800, 0, 4
      frames 1, 85, 85
      lands_at 65, 0x58E3
      events
    at_face 1, 1
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_sound 55, sd_Khit1_22
    at_sound 57, sd_submission01_22
    at_effect 59, 0x30003, 9
    at_effect 63, 0, 9
    at_sound 65, sd_Down05_16
    at_effect 65, 5, 9
    at_state 80, 23
    at_end

move_LAU_USI_NA:                        # 557
    move 0x87002000, 0, 0
      frames 15, 112, 112
      throw 40, M_LAU_USI_YA, -0x5C71, 0, 10
      events
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_sound 8, sd_kaiten1_22
    at_voice 10, 7
    at_end

move_LAU_USI_YA:                        # 558
    move 0x87021800, 0, 4
      frames 1, 85, 85
      lands_at 65, -0x6000
      events
    at_face 1, 1
    at_hand 1, 0, 2, 5
    at_hand 1, 1, 2, 5
    at_sound 55, sd_Khit1_22
    at_sound 57, sd_submission01_22
    at_effect 59, 0x30003, 9
    at_effect 63, 0, 9
    at_sound 65, sd_Down05_16
    at_effect 65, 5, 9
    at_state 80, 23
    at_end

move_LF_N:                              # 559
    move 0x85002000, 0, 0
      frames 10, 44, 52
      throw 0, M_LF_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x10000
      events
    at_voice 10, 5
    at_sound 24, sd_kaiten1_22
    at_sound 40, sd_punchD_2_22
    at_state 40, 23
    at_end

# Also DMY_LF_Y (2742).
move_LF_Y:                              # 560
    move 0x87001800, 0, 0
      frames 10, 60, 60
      lands_at 10, -0x8000
      events
    at_face 1, 1
    at_state 40, 23
    at_face 50, 0
    at_end

move_LUNER_PRESSURE_N:                  # 561
    move 0x85002000, 0, 0
      frames 10, 160, 160
      throw 56, M_LUNER_PRESSURE_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_throw_camera 16, 21, 0, 1
    at_sound 35, sd_kaiten1_22
    at_hand 110, 0, 1, 132
    at_hand 110, 1, 1, 132
    at_state 135, 23
    at_end

# Also DMY_LUNER_PRESSURE_Y (2744).
move_LUNER_PRESSURE_Y:                  # 562
    move 0x87021800, 0, 4
      lands_at 98, -0x8000
      events
    at_face 1, 1
    at_sound 50, sd_kaiten1_22
    at_sound 70, sd_kaiten1_22
    at_sound 98, sd_Down05_16
    at_effect 98, 5, 9
    at_state 135, 23
    at_end

move_L_WALKFS_04_TSU:                   # 563
    move 0x44200000, 0, 1
      stop

move_L_WALKF_04_TSU:                    # 564
    move 0x4200000, 1, 1
      stop

move_MDKI_PU:                           # 565
    move 0x84800000, 0, 0
      frames 31, 33, 50
      attack 5, 0, 14, 16384, -0x1556, 0x4000000, 0, 0, 18
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 15, 1, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 29, sd_motion4e_44
    at_end

move_MDKI_PUPU:                         # 566
    move 0x84800000, 0, 0
      frames 11, 13, 50
      attack 3, 1, 19, 0, 0, 6, 10
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_MOFL_N:                            # 567
    move 0x87002400, 0, 0
      frames 10, 153, 153
      throw 45, M_MOFL_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 20, sd_kaiten1_22
    at_sound 69, sd_Khit6_22
    at_state 76, 23
    at_flip_mirror 100
    at_hand 125, 0, 1, 152
    at_hand 125, 1, 1, 152
    at_end

move_MOFL_Y:                            # 568
    move 0x87021800, 0, 4
      lands_at 86, -0x8000
      events
    at_face 1, 1
    at_sound 70, sd_kaiten1_22
    at_state 76, 23
    at_wall_hit 78, 1, M_DMY_TA_DOWN_B, 55
    at_sound 86, sd_Down05_16
    at_effect 86, 5, 9
    at_wall_hit 88, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_M_YOROKE_01:                       # 569
    move 0x84004000, 0, 0
      frames 1, 33, 33
      events
    at_face 1, 1
    at_status 1, 24
    at_face 7, 0
    at_end

move_M_YOROKE_CG:                       # 570
    move 0x84004000, 0, 0
      frames 1, 49, 49
      events
    at_face 1, 1
    at_status 1, 24
    at_face 7, 0
    at_end

move_NAGE_FAIL:                         # 571
    move 0x85800000, 0, 0
      frames 15, 16, 50
      attack 5, 8, 5, 32768, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 13, sd_motion4e_44
    at_hand 49, 0, 1, 59
    at_hand 49, 1, 1, 59
    at_end

move_NEK_AIR_N:                         # 572
    move 0x8E082000, 0, 0
      frames 5, 118, 118
      jump 0, 1, 22, 50, 0.3, 0.0, 1.0
      throw 25, M_NEK_AIR_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 1, 4
    at_state 80, 23
    at_hand 100, 0, 1, 118
    at_hand 100, 1, 1, 118
    at_end

move_NEK_AIR_Y:                         # 573
    move 0x8E0A1800, 0, 4
      frames 5, 84, 84
      jump 0, 1, 22, 50, 0.3, 0.0, 1.0
      lands_at 50, -0x8000
      throw_offset 0.0, 0.0, -0.17
      events
    at_face 1, 1
    at_sound 50, sd_Down05_16
    at_effect 50, 5, 9
    at_state 80, 23
    at_end

move_NODO_NAGE_WA:                      # 574
    move 0x87002000, 0, 0
      frames 20, 165, 165
      throw 60, M_NODO_YARARE_02_WA, 0x4E38, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_sound 10, sd_kaiten1_22
    at_voice 10, 5
    at_sound 74, sd_kaiten1_22
    at_effect 74, 0x30003, 9
    at_effect 83, 0, 9
    at_state 138, 23
    at_end

move_NODO_YARARE_02_WA:                 # 575
    move 0x87021800, 0, 4
      frames 20, 125, 125
      lands_at 102, 0x6AAA
      events
    at_face 1, 1
    at_sound 102, sd_Down05_16
    at_effect 102, 5, 9
    at_state 138, 23
    at_end

# No number leads here. The first of four moves of 80 frames among the OKOSHI throws: the two lines for
# the hands, and in this one a turn at frame 40 and at_flip_mirror at 50. No used move has these frames;
# the throws name other moves for the one who is thrown.
unused_after_NODO_YARARE_02_WA:
    move 0x87000C00, 0, 0
      frames 1, 1, 80
      turned 0
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_turn 40, 0x5555
    at_flip_mirror 50
    at_end

move_OKOSHI_B_UP_NA:                    # 576
    move 0x87002800, 0x7F, 0
      frames 1, 110, 110
      throw 0, M_DMY_OKOSHI_B_UP_YA, -0x8000, 0, 10
      events
    at_voice 1, 4
    at_end

# No number leads here. The second of the four: 80 frames and the hands, nothing else.
unused_after_OKOSHI_B_UP_NA:
    move 0x87000800, 0, 0
      frames 1, 1, 80
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_end

move_OKOSHI_UN_NA:                      # 577
    move 0x87002000, 0x7F, 0
      frames 1, 121, 121
      throw 0, M_OKOSHI_UN_YA, -0x8000, 0, 10
      events
    at_voice 1, 4
    at_end

# No number leads here. The third of the four: 80 frames, the hands, turned a quarter at the start.
unused_after_OKOSHI_UN_NA:
    move 0x86000000, 0, 0
      frames 1, 1, 80
      turned 0x4000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_end

move_OKOSHI_UN_YA:                      # 578
    move 0x87001C00, 4, 0
      frames 1, 127, 127
      lands_at 0, -0x8000
      events
    at_hand 1, 1, 2, 30
    at_hand 1, 0, 2, 30
    at_face 1, 1
    at_flip_mirror 108
    at_status 108, 24
    at_face 108, 0
    at_end

move_OKOSHI_UP_NA:                      # 579
    move 0x86002800, 0x7F, 0
      frames 1, 110, 110
      throw 0, M_OKOSHI_UP_YA, -0x8000, 0, 10
      events
    at_voice 1, 4
    at_end

# No number leads here. The fourth of the four: 80 frames, the hands, a quarter turn at frame 16.
unused_after_OKOSHI_UP_NA:
    move 0x87000000, 0, 0
      frames 1, 1, 80
      turned 0
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_turn 16, 0x4000
    at_end

move_OKOSHI_UP_YA:                      # 580
    move 0x84001C00, 4, 0
      frames 1, 116, 116
      events
    at_face 1, 1
    at_hand 1, 1, 2, 50
    at_hand 1, 0, 2, 50
    at_status 97, 24
    at_face 97, 0
    at_flip_mirror 97
    at_end

move_OUT_DW_00_DM_L:                    # 581
    move 0x85020900, 0, 0x7F
      jump 0, 10, 38, 38, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_DW_00_DM_SEA:                  # 582
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_DW_00_UM_L:                    # 583
    move 0x85020100, 0, 0x7F
      jump 0, 10, 44, 44, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_DW_00_UM_SEA:                  # 584
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_DW_F00_DM_L:                   # 585
    move 0x85020900, 0, 0x7F
      jump 0, 10, 39, 39, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_DW_F00_DM_SEA:                 # 586
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_DW_F00_UM_L:                   # 587
    move 0x85020100, 0, 0x7F
      jump 0, 10, 39, 39, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_DW_F00_UM_SEA:                 # 588
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_JU_00_DM_L:                    # 589
    move 0x85020900, 0, 0x7F
      jump 0, 2, 47, 47, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_JU_00_DM_SEA:                  # 590
    move 0x85020900, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_JU_00_UM_L:                    # 591
    move 0x85020100, 0, 0x7F
      jump 0, 2, 48, 48, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_JU_00_UM_SEA:                  # 592
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_JU_F00_DM_L:                   # 593
    move 0x85020900, 0, 0x7F
      jump 0, 2, 49, 49, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_JU_F00_DM_SEA:                 # 594
    move 0x85020900, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_JU_F00_UM_L:                   # 595
    move 0x85020100, 0, 0x7F
      jump 0, 2, 48, 48, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_JU_F00_UM_SEA:                 # 596
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_SEA_D:                         # 597
    move 0x80020800, 0, 0x7F
      jump 0, 2, 91, 90, 0.1, 0.0, 1.0, 1
      next_move 0x7FFF
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_face 1, 1
    at_end

move_OUT_SEA_U:                         # 598
    move 0x80020000, 0, 0x7F
      jump 0, 2, 91, 90, 0.1, 0.0, 1.0, 1
      next_move 0x7FFF
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_face 1, 1
    at_end

move_OUT_TA_00_BM_L:                    # 599
    move 0x85020100, 0, 0x7F
      jump 0, 10, 40, 40, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 15, 34
    at_end

move_OUT_TA_00_BM_SEA:                  # 600
    move 0x85020100, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      events
    at_face 1, 1
    at_end

move_OUT_TA_F00_FM_L:                   # 601
    move 0x85020900, 0, 0x7F
      jump 0, 10, 39, 39, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 20, 34
    at_end

move_OUT_TA_F00_FM_SEA:                 # 602
    move 0x85020900, 0, 0x7F
      jump 0, 2, 140, 140, 0.1, 0.0, 1.0, 1
      frames 1, 140, 140
      events
    at_face 1, 1
    at_end

move_PACHIKI_N:                         # 603
    move 0x87002800, 0, 0
      frames 10, 100, 100
      throw 40, M_PACHIKI_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 11, 0, 1, 44
    at_hand 11, 1, 1, 44
    at_sound 54, sd_Bigswing1_16
    at_state 64, 23
    at_end

move_PACHIKI_Y:                         # 604
    move 0x85001000, 0, 0
      frames 10, 110, 110
      lands_at 57
      choice 3, 58, M_TA_DOWN_BETA2
      events
    at_face 1, 1
    at_throw_camera 16, 25, 54, 1
    at_sound 57, sd_submission01_22
    at_sound 57, sd_Khit1_22
    at_part_effect 57, 3
    at_state 64, 23
    at_status 70, 24
    at_no_status 72, 24
    at_status 100, 24
    at_end

move_PAI_FB_CHG_ACT:                    # 605
    move 0x87002400, 0x7F, 0
      frames 10, 60, 60
      throw 0, M_PAI_FB_CHG_YA, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 1, 2, 20
    at_hand 1, 0, 2, 20
    at_voice 10, 5
    at_effect 26, 0x30003, 9
    at_effect 36, 0, 9
    at_flip_mirror 45
    at_hand 54, 1, 1, 60
    at_hand 54, 0, 1, 60
    at_state 60, 23
    at_end

move_PAI_FB_CHG_YA:                     # 606
    move 0x87001800, 0, 0
      frames 1, 70, 70
      lands_at 22, -0x8000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_face 18, 1
    at_face 42, 0
    at_state 60, 23
    at_end

move_PAI_PPPK:                          # 607
    move 0x84800000, 0, 0, 0x8000
      frames 17, 22, 56
      attack 10, 7, 45, 0, 0x4000, 0x3000E
      blow_kind 0x2000
      events
    at_voice 12, 0
    at_sound 22, sd_Sonic03_16
    at_end

move_PAI_PU_01_01_WA:                   # 608
    move 0x84800000, 0, 0
      frames 8, 10, 22
      attack 5, 0, 10, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 8
    at_sound 6, sd_motion4e_44
    at_hand 10, 1, 1, 12
    at_end

move_PAI_PU_03_01_WA:                   # 609
    move 0x84800000, 0, 0
      frames 7, 9, 22
      attack 6, 0, 10, 0, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 5, sd_motion4e_44
    at_end

move_PAI_PU_07_01_WA:                   # 610
    move 0x84800000, 0, 0
      frames 10, 12, 30
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_PAI_SIDE_BACK_NA:                  # 611
    move 0x86002400, 0, 0
      frames 20, 42, 42
      throw 0, M_PAI_SIDE_BACK_YA, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_effect 10, 0x30003, 9
    at_voice 12, 4
    at_sound 18, sd_bakuten1_22
    at_effect 23, 0, 9
    at_sound 36, sd_Khit6_22
    at_state 36, 23
    at_hand 40, 0, 1, 50
    at_hand 40, 1, 1, 50
    at_flip_mirror 40
    at_end

move_PAI_SIDE_BACK_YA:                  # 612
    move 0x97001800, 0x80, 0x80
      frames 1, 56, 56
      lands_at 30, -0x8000
      events
    at_face 1, 1
    at_state 36, 23
    at_face 40, 0
    at_end

move_PAI_SIDE_BACK_YA_MR:               # 613
    move 0x97001C00, 0x80, 0x80
      frames 1, 56, 56
      lands_at 30, -0x8000
      events
    at_face 1, 1
    at_state 36, 23
    at_face 40, 0
    at_flip_mirror 40
    at_end

move_PAI_SUKUI_KAESI_NA:                # 614
    move 0x87002000, 0x7F, 0
      frames 1, 124, 124
      throw 10, 0xC267, 0x1C71, 0, 10
      events
    at_face 1, 0
    at_voice 10, 4
    at_end

move_PAI_SUKUI_KAESI_YA:                # 615
    move 0x87021000, 0x7F, 4
      lands_at 64, -0x1C71
      events
    at_hurt 45, 10
    at_face 45, 1
    at_sound 47, sd_Khit1_22
    at_sound 64, sd_Down05_16
    at_end

move_PAI_SY_SKI_02:                     # 616
    move 0x94800000, 0x80, 0x80, 0x8000
      frames 21, 26, 52
      attack 15, 2, 30, 32768, 0x4000, 0x30010
      blow_kind 0x1000
      damage_by_distance 20, 2.2, 1.4, 0, 0.0
      events
    at_sound 4, sd_Sonic03_16
    at_effect 16, 0x10003, 9
    at_end

move_PAI_TAO_KI_01:                     # 617
    move 0x84800000, 0, 0
      frames 15, 21, 60
      attack 15, 7, 40, 0, 0x4000, 0x7000E
      blow_kind 0x2000
      events
    at_effect 1, 0x10003, 9
    at_voice 10, 1
    at_sound 13, sd_kaiten1_22
    at_no_state 40, 2
    at_end

move_PAI_TA_KI00:                       # 618
    move 0x84800000, 0, 0
      frames 13, 16, 42
      attack 9, 7, 20, 0, 0, 0x20014, 4
      blow_kind 0x80440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_kaiten1_22
    at_effect 10, 0x20003, 9
    at_end

move_PAI_TA_KI01:                       # 619
    move 0x84800000, 0x7F, 0
      frames 15, 18, 45
      attack 9, 1, 16, 32768, 0, 0x2001B, 10
      blow_kind 0x80440000
      events
    at_voice 10, 5
    at_effect 11, 0x20003, 9
    at_sound 15, sd_kaiten1_22
    at_end

move_PAI_YOKO_NAGE_L_NA:                # 620
    move 0x83002400, 0, 0
      frames 19, 58, 58
      throw 40, M_PAI_YOKO_NAGE_L_YA, 0x6AAA, 0, 10
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 0, 5
    at_voice 13, 7
    at_sound 14, sd_motion4e_44
    at_state 30, 23
    at_flip_mirror 50
    at_end

move_PAI_YOKO_NAGE_L_YA:                # 621
    move 0x85021800, 0, 4
      lands_at 41
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 19, sd_Khit1_22
    at_part_effect 20, 1
    at_effect 22, 0x10003, 9
    at_state 30, 23
    at_effect 32, 0, 9
    at_sound 41, sd_Down05_16
    at_effect 41, 5, 9
    at_end

move_PAI_YOKO_NAGE_R_NA:                # 622
    move 0x83002000, 0, 0
      frames 19, 58, 58
      throw 40, M_PAI_YOKO_NAGE_R_YA, -0x6AAA, 0, 10
      events
    at_hand 1, 1, 1, 5
    at_hand 1, 0, 0, 5
    at_voice 13, 7
    at_sound 14, sd_motion4e_44
    at_state 30, 23
    at_end

move_PAI_YOKO_NAGE_R_YA:                # 623
    move 0x85021800, 0, 4
      lands_at 41
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 19, sd_Khit1_22
    at_part_effect 20, 1
    at_effect 22, 0x10003, 9
    at_state 30, 23
    at_effect 32, 0, 9
    at_sound 41, sd_Down05_16
    at_effect 41, 5, 9
    at_end

move_PBOM_WAL1_N:                       # 624
    move 0x85002000, 0, 0
      frames 10, 165, 165
      throw 30, M_PBOM_WAL1_Y, 0, 30, 35
      answer M_TOMOE_01_SK_Y, 15, 7, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 40, sd_kaiten1_22
    at_sound 80, sd_motion4e_44
    at_sound 96, sd_motion4e_44
    at_state 130, 23
    at_hand 135, 0, 1, 157
    at_hand 135, 1, 1, 157
    at_end

move_PBOM_WAL1_Y:                       # 625
    move 0x87021800, 0, 4
      lands_at 120, -0x8000
      events
    at_face 1, 1
    at_hurt 85, 25
    at_unused 85, 36
    at_sound 85, sd_Net1e_22
    at_shake 85, 0.08
    at_sound 120, sd_Down05_16
    at_effect 120, 5, 9
    at_state 130, 23
    at_end

move_PG_NG_MIS_00:                      # 626
    move 0x85800000, 0, 0
      frames 11, 12, 32
      attack 13, 8, 0, 32768, 0, 0x10000
      attack_size 0
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_sound 9, sd_motion4e_44
    at_hand 11, 1, 1, 22
    at_hand 11, 0, 1, 22
    at_end

move_PILE_SY_N:                         # 627
    move 0x85002000, 0, 0
      frames 10, 180, 180
      throw 50, M_PILE_SY_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_throw_camera 11, 14, 0, 1
    at_sound 46, sd_kaiten1_22
    at_sound 85, sd_kaiten1_22
    at_sound 100, sd_motion4e_44
    at_hand 130, 0, 1, 152
    at_hand 130, 1, 1, 152
    at_state 143, 23
    at_end

move_PILE_SY_Y:                         # 628
    move 0x87021800, 0x80, 4
      lands_at 119, -0x8000
      events
    at_face 1, 1
    at_sound 119, sd_Down05_16
    at_effect 119, 5, 9
    at_state 143, 23
    at_end

move_PKG_NG_MIS_00:                     # 629
    move 0x95800000, 0, 0x80
      frames 15, 16, 32
      attack 13, 9, 0, 32768, 0, 0x10002
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_sound 13, sd_motion4e_44
    at_hand 11, 1, 1, 22
    at_hand 11, 0, 1, 22
    at_end

move_PKY_BOAD_ATK1:                     # 630
    move 0x81800000, 0, 0
      frames 23, 26, 60
      attack 5, 1, 32, 0, 0, 0x20015, 9
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 7, 1, 18
    at_voice 13, 3
    at_sound 15, sd_motion4e_44
    at_weapon 45, 0, 18
    at_end

move_PKY_BOAD_ATK2:                     # 631
    move 0x81800000, 0, 0
      frames 17, 19, 60
      attack 5, 1, 20, 0, 0, 0x20015, 9
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 7, 1, 18
    at_voice 13, 3
    at_sound 15, sd_motion4e_44
    at_weapon 45, 0, 18
    at_end

move_PKY_BOAD_HADOU2:                   # 2194
    move 0x81800000, 0, 0, 0x20000000
      frames 17, 18, 60
      attack 5, 1, 26, 0, 0, 0x10020018, 5
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_weapon 5, 1, 18
    at_voice 12, 3
    at_sound 15, sd_motion4e_44
    at_no_state 28, 2
    at_weapon 47, 0, 18
    at_end

move_PKY_BOAD_HADOU:                    # 632
    move 0x81800000, 0, 0, 0x20000000
      frames 23, 24, 61
      attack 5, 1, 34, 0, 0, 0x10020018, 5
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_weapon 5, 1, 18
    at_voice 12, 3
    at_sound 21, sd_motion4e_44
    at_no_state 28, 2
    at_weapon 47, 0, 18
    at_end

move_PKY_RUN_BOAD:                      # 633
    move 0x81800000, 0, 0, 0x20000000
      frames 17, 18, 50
      attack 5, 1, 28, 0, 0, 0x10020018, 5
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_weapon 5, 1, 18
    at_voice 12, 3
    at_sound 15, sd_motion4e_44
    at_no_state 28, 2
    at_weapon 47, 0, 18
    at_end

move_POWER_ITA_NA:                      # 634
    move 0x8E082000, 0x7F, 0
      frames 5, 120, 120
      jump 0, 1, 22, 42, 0.3, 0.0, 1.0
      throw 25, M_POWER_ITA_YA, -0x6CCD, 0, 10
      events
    at_voice 1, 17
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_sound 8, sd_kaiten1_22
    at_status 43, 22
    at_state 80, 23
    at_hand 81, 0, 1, 103
    at_hand 81, 1, 1, 103
    at_no_status 83, 22
    at_end

move_POWER_ITA_YA:                      # 635
    move 0x8E0A1800, 0x7F, 4
      frames 5, 64, 64
      jump 0, 1, 22, 42, 0.3, 0.0, 1.0
      lands_at 43, 0x6C16
      events
    at_face 1, 1
    at_sound 43, sd_Down05_16
    at_effect 43, 5, 9
    at_end

move_PRI_DFP_042:                       # 636
    move 0x84800000, 0, 0
      frames 14, 17, 40
      attack 5, 1, 24, 32768, 0, 0x60014, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_end

move_PRI_DFP_062:                       # 637
    move 0x8C800000, 0, 0
      frames 22, 26, 64
      attack 5, 3, 30, 32768, 0, 0x4020000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 13, 0x30003, 9
    at_sound 19, sd_motion4e_44
    at_effect 20, 0, 9
    at_end

move_PU_BKI_SYO_FC:                     # 638
    move 0x8E880000, 0, 0
      frames 26, 28, 69
      attack 13, 3, 30, 32768, 0, 0x30000
      jump 0, 1, 12, 30, 0.8, 0.0, 1.0
      turned 0
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 16, sd_kaiten1_22
    at_hand 35, 0, 2, 45
    at_hand 35, 1, 2, 45
    at_end

move_PYK_GU_SY_2:                       # 639
    move 0x10040000, 0x83, 0x83
      frames 1, 4, 60
      next_move 0x7FFF
      stop

move_PYK_GU_SY_EN_2:                    # 640
    move 0x30000000, 0x83, 0x80
      stop

move_PYK_GU_SY_ST_2:                    # 641
    move 0x50040000, 0x80, 0x83
      next_move M_PYK_GU_SY_2
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PYK_GU_SY_TA_2:                    # 642
    move 0x20040000, 0x83, 3
      next_move M_PYK_GU_TA_2
      stop

move_PYK_GU_TA_2:                       # 643
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_PYK_GU_TA_EN_2:                    # 644
    move 0x20000000, 3, 0
      stop

move_PYK_GU_TA_ST_2:                    # 645
    move 0x40040000, 0, 3
      next_move M_PYK_GU_TA_2
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PYK_GU_TA_SY_2:                    # 646
    move 0x30040000, 3, 0x83
      next_move M_PYK_GU_SY_2
      stop

move_PYK_SY_KAMAE_2:                    # 647
    move 0x10400000, 0x80, 0x80
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PYK_SY_TA_2:                       # 648
    move 0x20000000, 0x80, 0
      stop

# Also CHA_SY_TA_WALKBS_EP (2865), PYK_SY_TA_WALKBS_EP (2873).
move_PYK_SY_TA_WALKBS:                  # 649
    move 0x44300000, 0x80, 0
      stop

# Also CHA_SY_TA_WALKFS_EP (2866), PYK_SY_TA_WALKFS_EP (2874).
move_PYK_SY_TA_WALKFS:                  # 650
    move 0x44200000, 0x80, 0
      stop

move_PYK_SY_WALKBS:                     # 651
    move 0x15300000, 0x82, 0x82
      stop

move_PYK_SY_WALKFS:                     # 652
    move 0x54200000, 0x81, 0x81
      stop

move_PYK_SY_WALK_B01:                   # 653
    move 0x95300000, 0x82, 0x82
      frames 1, 22, 22
      stop

move_PYK_SY_WALK_F01:                   # 654
    move 0x14200000, 0x81, 0x81
      frames 1, 18, 18
      stop

move_PYK_TA_KAMAE_2:                    # 655
    move 0x400000, 0, 0
      next_move M_PYK_TA_KAMAE_2
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PYK_TA_SY_2:                       # 656
    move 0x30000000, 0, 0x80
      stop

# Also CHA_TA_SY_WALKBS_EP (2867), PYK_TA_SY_WALKBS_EP (2875).
move_PYK_TA_SY_WALKBS:                  # 657
    move 0x54300000, 0, 0x80
      stop

# Also CHA_TA_SY_WALKFS_EP (2868), PYK_TA_SY_WALKFS_EP (2876).
move_PYK_TA_SY_WALKFS:                  # 658
    move 0x54200000, 0, 0x80
      stop

move_PYK_TA_WALKBS_2:                   # 659
    move 0x4300000, 0, 2
      stop

move_PYK_TA_WALKB_2:                    # 660
    move 0x4300000, 0, 2
      stop

move_PYK_TA_WALKFS_2:                   # 661
    move 0x44200000, 1, 1
      stop

move_PYK_TA_WALKF_2:                    # 662
    move 0x4200000, 1, 1
      stop

move_PY_TA_KAM_KUBI:                    # 663
    move 0x400000, 0, 0
      next_move M_D_TA_KAMAE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RAIDEN_D_MISS:                     # 664
    move 0x8C8A0000, 0, 4
      frames 30, 35, 90
      attack 34, 3, 32, 32768, 0, 0xA0013, 9
      jump 0, 1, 30, 34, 0.22, 0.0, 1.0
      events
    at_voice 20, 2
    at_sound 36, sd_Khit6_22
    at_lie_down 38
    at_end

move_RAX_GU_TA_2:                       # 665
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_RAX_GU_TA_EN_2:                    # 666
    move 0x20000000, 3, 0
      stop

move_RAX_GU_TA_ST_2:                    # 667
    move 0x40040000, 0, 3
      next_move M_RAX_GU_TA_2
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RAX_SY_TA_2:                       # 668
    move 0x20000000, 0x80, 0
      stop

move_RAX_SY_TA_WALKBS:                  # 669
    move 0x44300000, 0x80, 0
      stop

move_RAX_SY_TA_WALKFS:                  # 670
    move 0x44200000, 0x80, 0
      stop

move_RAX_TA_B_00_2:                     # 671
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_RAX_TA_B_01_2:                     # 672
    move 0x24000000, 0, 0
      frames 1, 16, 16
      frames 1, 20, 20
      stop

move_RAX_TA_KAMAE_2:                    # 674
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RAX_TA_SY_2:                       # 675
    move 0x30000000, 0, 0x80
      stop

move_RAX_TA_SY_WALKBS:                  # 676
    move 0x54300000, 0, 0x80
      stop

move_RAX_TA_SY_WALKFS:                  # 677
    move 0x54200000, 0, 0x80
      stop

move_RAX_TA_WALKBS_2:                   # 678
    move 0x4300000, 0, 2
      stop

move_RAX_TA_WALKFS_2:                   # 679
    move 0x44200000, 1, 1
      stop

move_RAX_TA_WALKF_2:                    # 680
    move 0x4200000, 1, 1
      stop

move_RISE_HS_B:                         # 681
    move 0x87018001, 4, 0
      frames 1, 51, 52
      rise_cancel 40
      events
    at_face 1, 0
    at_turning 1, 0
    at_effect 10, 0x30003, 9
    at_turning 25, 1
    at_effect 35, 0, 9
    at_end

move_RISE_HS_F:                         # 682
    move 0x85018001, 4, 0
      frames 1, 50, 50
      rise_cancel 40
      events
    at_face 1, 0
    at_turning 1, 0
    at_effect 10, 0x30003, 9
    at_turning 25, 1
    at_end

move_RISE_KOUTEN_SY_B:                  # 683
    move 0x97018001, 4, 0x80, 0x20
      frames 1, 50, 50
      rise_cancel 45
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 18, 1
    at_end

move_RISE_KOUTEN_SY_F:                  # 684
    move 0x95018001, 4, 0x80, 0x20
      frames 1, 40, 40
      rise_cancel 35
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 25, 1
    at_end

move_RISE_LEFT_B:                       # 685
    move 0x97018001, 4, 0x80, 0x20
      frames 1, 60, 60
      rise_cancel 50
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 28, 1
    at_end

move_RISE_LEFT_F:                       # 686
    move 0x95018011, 4, 0x80, 0x20
      frames 1, 60, 60
      rise_cancel 50
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 28, 1
    at_end

move_RISE_RIGHT_B:                      # 687
    move 0x97018001, 4, 0x80, 0x20
      frames 1, 60, 60
      rise_cancel 50
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 28, 1
    at_end

move_RISE_RIGHT_F:                      # 688
    move 0x95018011, 4, 0x80, 0x20
      frames 1, 60, 60
      rise_cancel 50
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 28, 1
    at_end

move_RISE_SY_B:                         # 689
    move 0x97018001, 4, 0x80
      frames 1, 29, 30
      rise_cancel 20
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 10, 1
    at_end

move_RISE_SY_F:                         # 690
    move 0x95018001, 4, 0x80
      frames 1, 29, 30
      rise_cancel 24
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 15, 1
    at_end

move_RISE_ZENTEN_SY_B:                  # 691
    move 0x97018001, 4, 0x80, 0x20
      frames 1, 60, 60
      rise_cancel 50
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 18, 1
    at_end

move_RISE_ZENTEN_SY_F:                  # 692
    move 0x95018001, 4, 0x80, 0x20
      frames 1, 60, 60
      rise_cancel 50
      events
    at_face 1, 0
    at_turning 1, 0
    at_turning 18, 1
    at_end

move_RKI_00:                            # 693
    move 0x84800800, 0, 0
      frames 12, 14, 44
      attack 14, 7, 30, 0, 0, 0x4020001
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_RKI_00_L:                          # 694
    move 0x86800800, 0, 0
      frames 13, 14, 44
      attack 14, 1, 20, 0, 0, 0x4020001, 5, 1
      blow_kind 0x80028000
      turned 0
      events
    at_effect 1, 0x20003, 9
    at_voice 8, 2
    at_sound 10, sd_kaiten1_22
    at_end

move_ROLL_KI_FS:                        # 695
    move 0x8D800000, 0, 0, 0x20000000
      frames 22, 40, 116
      attack 38, 2, 40, 32768, 0, 0x20017, 5
      events
    at_effect 14, 0x30003, 9
    at_turning 20, 0
    at_sound 22, sd_kaiten1_22
    at_effect 24, 0, 9
    at_effect 25, 0xC0003, 9
    at_effect 35, 0, 9
    at_no_state 41, 2
    at_sound 51, sd_Khit6_22
    at_sound 92, sd_kaiten1_22
    at_sound 102, sd_Khit6_22
    at_end

move_RPU_00:                            # 696
    move 0x86800400, 0, 0
      frames 13, 14, 20
      attack 5, 0, 14, 0, -0x8000, 0
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_flip_mirror 10
    at_voice 11, 0
    at_sound 11, sd_motion4e_44
    at_end

move_RSKI_00:                           # 697
    move 0x8C800800, 0, 0
      frames 17, 23, 50
      attack 15, 7, 20, 0, 0x4000, 0x402000E
      blow_kind 0x440000
      turned -0x8000
      events
    at_voice 9, 1
    at_sound 10, sd_kaiten1_22
    at_trail 15, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_end

move_RSKI_PU:                           # 698
    move 0x85800000, 0x7F, 0
      frames 20, 22, 40
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 19, sd_motion4e_44
    at_end

move_RUNNING_FRI_YOKE:                  # 699
    move 0x87001400, 0x7F, 0
      frames 1, 15, 15
      turned -0x8000
      events
    at_face 1, 0
    at_flip_mirror 14
    at_end

move_RUNNING_FRI_YS4N:                  # 700
    move 0x85000000, 0x7F, 0
      frames 1, 59, 59
      events
    at_face 1, 1
    at_effect 1, 0x30003, 9
    at_wall_hit 1, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 28, 0, M_DMY_TA_DOWN_B, 0
    at_effect 28, 0, 9
    at_face 40, 0
    at_end

move_RUN_BODY_ATTACK:                   # 701
    move 0x8C800000, 0, 0
      frames 15, 23, 60
      attack 20, 1, 25, 0, 0, 0xA000B, 5
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 9, 2
    at_effect 10, 0x20, 9
    at_sound 13, sd_motion4e_44
    at_end

move_RUN_HIP_ATTACK:                    # 702
    move 0x8C800000, 0, 0
      frames 15, 20, 54
      attack 34, 1, 20, 0, 0, 0xA000B, 5, 25
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 7, 3
    at_sound 13, sd_motion4e_44
    at_end

move_RUN_SLD_BP_TSU:                    # 703
    move 0x8D800000, 0x7F, 0
      frames 18, 29, 106
      attack 20, 1, 40, 0, 0, 0x20013, 9
      damage_by_distance 20, 0.9, 2.5, 0, 0.0
      events
    at_voice 6, 0
    at_turning 8, 0
    at_effect 13, 0x30003, 9
    at_sound 17, sd_kaiten1_22
    at_effect 21, 0, 9
    at_sound 42, sd_Khit6_22
    at_status 70, 24
    at_end

move_RUN_START:                         # 704
    move 0x24200408, 0x7F, 0x7F
      next_move 0x82C1
      events
    at_flip_mirror 23
    at_end

move_RUN_STOP_TWO:                      # 705
    move 0x24200000, 0x7F, 0
      events
    at_end

move_RUN_TWO:                           # 706
    move 0x24200408, 0x7F, 0x7F
      next_move 0x82C1
      events
    at_wall_hit 1, 1, M_DMY_TA_DOWN_B, 30
    at_effect 1, 0x30003, 9
    at_flip_mirror 10
    at_end

move_SABAORI2_N:                        # 707
    move 0x87002800, 0, 0
      frames 10, 136, 136
      throw 24, M_SABAORI2_Y, -0x8000, 0, 10
      answer M_SORI_COMBO_SK_Y, 11, 10, 0x40001000
      events
    at_effect 70, 0x20, 9
    at_voice 73, 1
    at_end

move_SABAORI2_Y:                        # 708
    move 0x85021000, 0, 4
      frames 10, 136, 136
      lands_at 79
      events
    at_face 1, 1
    at_sound 73, sd_submission01_22
    at_part_effect 79, 1
    at_effect 124, 5, 9
    at_sound 126, sd_Down05_16
    at_end

move_SABAORI_N:                         # 709
    move 0x87002800, 0, 0
      frames 10, 44, 99
      throw 30, M_SABAORI_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_voice 10, 5
    at_effect 40, 0x20, 9
    at_voice 40, 1
    at_state 90, 23
    at_end

# Also DMY_SABAORI_Y (2754).
move_SABAORI_Y:                         # 710
    move 0x85021000, 0, 4
      lands_at 43
      events
    at_face 1, 1
    at_sound 42, sd_submission01_22
    at_part_effect 43, 1
    at_effect 90, 5, 9
    at_sound 90, sd_Down05_16
    at_state 90, 23
    at_end

move_SAN_TA_B_00:                       # 711
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_SAN_TA_B_01:                       # 712
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_SARAH_TRK_032:                     # 713
    move 0x8C800000, 0, 0
      frames 20, 23, 42
      attack 15, 3, 25, 32768, 0, 0x20011
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_SARHA_LYK_NA:                      # 716
    move 0x85002400, 0, 0
      frames 10, 112, 112
      throw 40, M_SARHA_LYK_YA, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 7
    at_sound 56, sd_motion4e_44
    at_turn 60, 0x4000
    at_state 98, 23
    at_hand 100, 1, 1, 112
    at_hand 100, 0, 1, 112
    at_flip_mirror 100
    at_end

move_DMY_SARHA_LYK_NA:                  # 2944
    move 0x85002400, 0, 0
      frames 10, 112, 112
      throw 40, M_SARHA_LYK_YA, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 7
    at_sound 56, sd_motion4e_44
    at_turn 60, 0x4000
    at_state 98, 23
    at_hand 100, 1, 1, 112
    at_hand 100, 0, 1, 112
    at_flip_mirror 100
    at_end

move_SARHA_LYK_YA:                      # 717
    move 0x85021800, 0, 0x7F
      lands_at 58
      events
    at_face 1, 1
    at_sound 58, sd_Khit1_22
    at_part_effect 59, 1
    at_sound 59, sd_Khit1_22
    at_turn 60, -0x8000
    at_status 60, 6
    at_state 98, 23
    at_sound 99, sd_Down05_16
    at_effect 99, 5, 9
    at_end

move_SARHA_RYK_NA:                      # 718
    move 0x85002000, 0, 0
      frames 10, 112, 112
      throw 45, M_SARHA_RYK_YA, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 7
    at_sound 56, sd_motion4e_44
    at_turn 60, -0x4000
    at_state 98, 23
    at_hand 100, 1, 1, 112
    at_hand 100, 0, 1, 112
    at_end

move_DMY_SARHA_RYK_NA:                  # 2943
    move 0x87002000, 0, 0
      frames 10, 112, 112
      throw 45, M_SARHA_RYK_YA, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 7
    at_sound 56, sd_motion4e_44
    at_turn 60, -0x4000
    at_state 98, 23
    at_hand 100, 1, 1, 112
    at_hand 100, 0, 1, 112
    at_end

move_SARHA_RYK_YA:                      # 719
    move 0x85021800, 0, 0x7F
      lands_at 58
      events
    at_face 1, 1
    at_sound 58, sd_Khit1_22
    at_part_effect 59, 1
    at_sound 59, sd_Khit1_22
    at_turn 60, -0x8000
    at_status 60, 6
    at_state 98, 23
    at_sound 99, sd_Down05_16
    at_effect 99, 5, 9
    at_end

move_SAR_TA_FROLL:                      # 720
    move 0x84800000, 0, 0
      frames 23, 25, 47
      attack 38, 1, 30, 32768, 0, 0x20013, 9
      events
    at_hand 1, 0, 0, 12
    at_hand 1, 1, 0, 12
    at_effect 10, 0x30003, 9
    at_status 10, 25
    at_sound 10, sd_bakuten1_22
    at_turning 18, 0
    at_sound 18, sd_punchD_2_22
    at_sound 20, sd_kaiten1_22
    at_no_status 21, 25
    at_sound 33, sd_Khit6_22
    at_hand 38, 0, 2, 42
    at_hand 38, 1, 2, 42
    at_end

move_SA_DOWN_B:                         # 721
    move 0x8E020000, 0x7F, 4
      jump 0, 2, 23, 24, 0.1, 1.0, 1.0
      events
    at_face 1, 1
    at_end

move_SA_DOWN_BR:                        # 722
    move 0x8E020000, 0x7F, 4
      jump 0, 2, 23, 24, 0.1, 1.0, 1.0
      turned 0
      events
    at_face 1, 1
    at_end

move_SA_HKI_STP:                        # 723
    move 0x84800000, 0, 0
      frames 22, 24, 36
      attack 5, 0, 10, 16384, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, sd_motion4e_44
    at_end

move_SEK_ABK_026:                       # 724
    move 0x86800000, 0, 0
      frames 14, 17, 59
      attack 9, 7, 32, 0, -0x8000, 0x4020001
      blow_kind 0x80440000
      choice 4, 31, M_SEK_ABK_026_02
      events
    at_effect 10, 0x20003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_SEK_ABK_026_02:                    # 725
    move 0x86000800, 0x7F, 0
      frames 1, 2, 71
      stop

move_SEK_DA_061:                        # 726
    move 0x84800000, 0, 0
      frames 18, 21, 69
      attack 10, 4, 14, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 7, 0x10003, 9
    at_sound 15, sd_kaiten1_22
    at_end

move_SEK_JR_042:                        # 727
    move 0x85800000, 0, 0
      frames 18, 19, 50
      attack 6, 1, 32, 32768, 0, 0x4120011
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 16, sd_kaiten1_22
    at_end

move_SEK_JR_052:                        # 728
    move 0x85800000, 0, 0
      frames 18, 19, 44
      attack 14, 1, 16, 32768, 0, 0x20011
      blow_kind 0x80440000
      events
    at_effect 7, 0x20003, 9
    at_sound 9, sd_kaiten1_22
    at_end

move_SEK_JR_082:                        # 729
    move 0x85800400, 0, 0
      frames 17, 20, 60
      attack 10, 1, 32, 32768, -0x2000, 0x20011
      choice 4, 19, M_SEK_JR_082_02
      blow_kind 0x28000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 9, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_flip_mirror 50
    at_end

move_SEK_JR_082_02:                     # 730
    move 0x84000400, 0x7F, 0
      frames 1, 2, 126
      events
    at_flip_mirror 50
    at_end

move_SEK_JR_122:                        # 731
    move 0x85800000, 0, 0
      frames 16, 18, 50
      attack 5, 1, 24, 32768, 0, 0x130011
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_kaiten1_22
    at_end

move_SEK_SKI_02:                        # 732
    move 0x84800000, 0, 0
      frames 24, 30, 45
      attack 15, 7, 45, 32768, 0x38E3, 0x3000E
      damage_by_distance 25, 2.2, 1.4, 0, 0.0
      blow_kind 0x2000
      events
    at_effect 12, 0x10003, 9
    at_voice 20, 0
    at_sound 22, sd_kaiten1_22
    at_end

move_SFV_LSPIN_KICK:                    # 733
    move 0x84800000, 0, 0
      frames 16, 18, 40
      attack 15, 7, 32, 0, 0x1555, 0x402000E
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 15, sd_kaiten1_22
    at_end

move_SFV_ROT_UPPER:                     # 734
    move 0x85800000, 0, 0
      frames 14, 17, 46
      attack 5, 1, 35, 0, 0, 0x2000A, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 2
    at_status 8, 3
    at_sound 13, sd_motion4e_44
    at_no_status 13, 3
    at_end

move_SFV_SY_LSPIKI:                     # 735
    move 0x94800000, 0x80, 0x80
      frames 24, 26, 60
      attack 15, 2, 22, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_voice 11, 0
    at_trail 16, 4, 255, 19, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 22, sd_kaiten1_22
    at_end

move_SFV_TA_STRAIGHT:                   # 736
    move 0x81800400, 0, 0, 0x20000000
      frames 9, 10, 49
      attack 27, 7, 16, 32768, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 14
    at_sound 12, sd_motion4e_44
    at_flip_mirror 15
    at_no_state 40, 2
    at_end

move_SHOL_WAL_N:                        # 737
    move 0x85002000, 0, 0
      frames 10, 100, 100
      throw 30, M_SHOL_WAL_Y, 0, 30, 35
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 7
    at_sound 35, sd_kaiten1_22
    at_hand 65, 0, 1, 80
    at_hand 65, 1, 1, 80
    at_state 80, 23
    at_end

move_SHOL_WAL_Y:                        # 738
    move 0x87021800, 0, 4
      lands_at 40, -0x8000
      events
    at_face 1, 1
    at_unused 39, 36
    at_sound 40, sd_Net1e_22
    at_hurt 70, 20
    at_sound 70, sd_Down05_16
    at_effect 70, 5, 9
    at_state 80, 23
    at_end

move_SHUN_OUT_SAKA_TSU:                 # 739
    move 0x85020100, 0, 0x7F
      jump 0, 2, 20, 20, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 10, 34
    at_end

# No number leads here. SIDE_ROLL_PAI, the next move, line for line, without its three effects. It has a
# place of its own before it, so it belonged to a motion that is gone, not to SIDE_ROLL_PAI itself.
unused_SIDE_ROLL_PAI_alt:
    move 0x8C000000, 0, 0
      frames 1, 46, 46
      events
    at_hand 1, 0, 0, 20
    at_hand 1, 1, 0, 20
    at_sound 14, sd_bakuten1_22
    at_sound 28, sd_Khit6_22
    at_hand 32, 0, 2, 60
    at_hand 32, 1, 2, 60
    at_sound 44, sd_punchD_2_22
    at_end

move_SIDE_ROLL_PAI:                     # 740
    move 0x8C000000, 0, 0
      frames 1, 46, 46
      events
    at_hand 1, 0, 0, 20
    at_hand 1, 1, 0, 20
    at_effect 3, 0x10003, 9
    at_sound 14, sd_bakuten1_22
    at_effect 16, 0x20003, 9
    at_effect 20, 0, 9
    at_sound 28, sd_Khit6_22
    at_hand 32, 0, 2, 60
    at_hand 32, 1, 2, 60
    at_sound 44, sd_punchD_2_22
    at_end

move_SJU_LOW_SKI:                       # 741
    move 0x9C880000, 0x7F, 0x80, 0x8000
      frames 15, 19, 40
      attack 15, 5, 15, 32768, 0, 0x30010
      jump 0, 1, 1, 4, 1.07, 0.0, 1.0
      events
    at_sound 5, sd_Sonic03_16
    at_effect 10, 0x10003, 9
    at_end

move_SJU_MID_KICK:                      # 742
    move 0x8C880000, 0x7F, 0
      frames 16, 18, 40
      attack 9, 3, 24, 32768, 0, 0x20011
      jump 0, 1, 7, 9, 1.18, 0.0, 1.0
      events
    at_sound 9, sd_kaiten1_22
    at_end

move_SJU_PKY_BOAD:                      # 743
    move 0x8C880000, 0, 0
      frames 28, 31, 50
      attack 13, 3, 32, 32768, 0, 0x30000
      jump 0, 1, 1, 25, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_weapon 15, 1, 18
    at_voice 24, 0
    at_sound 26, sd_motion4e_44
    at_weapon 45, 0, 18
    at_end

move_SJU_PU_00:                         # 744
    move 0x8C880000, 0, 0
      frames 34, 38, 64
      attack 5, 3, 24, 32768, 0, 9
      jump 0, 1, 26, 32, 0.8, 0.0, 1.0
      events
    at_hand 1, 0, 1, 38
    at_hand 1, 1, 1, 38
    at_effect 1, 0x30003, 9
    at_effect 10, 0, 9
    at_sound 32, sd_motion4e_44
    at_end

move_SJU_PU_01:                         # 745
    move 0x8C880000, 0, 0
      frames 16, 18, 40
      attack 5, 3, 20, 32768, 0, 0x11
      jump 0, 1, 12, 13, 0.8, 0.0, 1.0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_end

move_SJU_PU_DH:                         # 746
    move 0x8C880000, 0, 0
      frames 26, 28, 41
      attack 13, 3, 24, 32768, 0, 0x20009
      jump 0, 1, 19, 25, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_voice 24, 0
    at_sound 26, sd_motion4e_44
    at_end

move_SJU_PU_SH:                         # 747
    move 0x8C880000, 0, 0
      frames 26, 28, 41
      attack 5, 3, 24, 32768, 0, 0x20009
      jump 0, 1, 1, 25, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_voice 24, 0
    at_sound 26, sd_motion4e_44
    at_end

move_SKATE_KI_00:                       # 748
    move 0x84800000, 0, 0
      frames 15, 16, 46
      attack 15, 1, 15, 0, 0, 0xA, 1
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_SKATE_KI_01:                       # 749
    move 0x84800400, 0, 0
      frames 27, 29, 60
      attack 14, 1, 20, 0, 0, 0x2000E
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_trail 15, 5, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_kaiten1_22
    at_flip_mirror 50
    at_end

move_SKI_URA_01:                        # 750
    move 0x94800400, 0x80, 0x80, 0x8000
      frames 29, 33, 68
      attack 14, 5, 35, 32768, -0x4000, 0x4020010
      damage_by_distance 20, 2.2, 1.4, 0, 0.0
      blow_kind 0x80001000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 24, 0x20003, 9
    at_flip_mirror 56
    at_end

move_SLIDING_00:                        # 751
    move 0x84800000, 0, 0, 0x20000000
      frames 21, 23, 54
      attack 38, 5, 32, 32768, 0, 0x2001D, 1
      damage_by_distance 20, 1.15, 1.95, 0, 0.0
      events
    at_effect 9, 0x11, 9
    at_sound 10, sd_Friction3_16
    at_voice 14, 0
    at_sound 16, sd_kaiten1_22
    at_no_state 41, 2
    at_end

move_DEL_SLIDING_00:                    # 2972
    move 0x84800000, 0, 0, 0x20000000
      frames 21, 23, 54
      attack 38, 5, 32, 32768, 0, 0x2001D, 1
      damage_by_distance 20, 1.15, 1.95, 0, 0.0
      events
    at_effect 9, 0x11, 9
    at_sound 10, sd_Friction3_16
    at_voice 14, 2
    at_sound 16, sd_kaiten1_22
    at_no_state 41, 2
    at_end

move_SORI_COMBO_N:                      # 752
    move 0x87002800, 0x7F, 0
      frames 10, 106, 136
      throw 16, M_SORI_COMBO_Y, -0x8000, 0, 10
      answer M_SORI_COMBO_SK_Y, 11, 10, 0x40002000
      events
    at_voice 70, 2
    at_effect 80, 0x20, 9
    at_state 123, 23
    at_end

move_SORI_COMBO_Y:                      # 753
    move 0x85021000, 0x7F, 4
      lands_at 79
      events
    at_face 1, 1
    at_sound 45, sd_kaiten1_22
    at_sound 72, sd_kaiten1_22
    at_sound 80, sd_Down05_16
    at_effect 80, 5, 9
    at_end

move_SRR_DOWN:                          # 754
    move 0x8C020000, 0, 4
      jump 0, 3, 86, 87, 0.1, 0.0, 1.0
      break_fall 6, 25, 1
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 88, 0, M_DMY_TA_DOWN_B, 0
    at_shake 88, 0.08
    at_effect 88, 5, 9
    at_end

move_SRR_DOWN_R:                        # 755
    move 0x8C020000, 0, 4
      jump 0, 3, 86, 87, 0.1, 0.0, 1.0
      break_fall 6, 25, 1
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 88, 0, M_DMY_TA_DOWN_B, 0
    at_shake 88, 0.08
    at_effect 88, 5, 9
    at_end

move_ST_BAHN_UPPER:                     # 756
    move 0x95800000, 0x80, 0
      frames 11, 16, 46
      attack 5, 1, 26, 0, 0, 0x20014, 6, 5, 25
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 2, 0
    at_sound 8, sd_motion4e_44
    at_no_status 11, 3
    at_end

move_ST_DRAGON:                         # 757
    move 0x8D800400, 0x80, 0
      frames 10, 12, 55
      attack 5, 1, 28, 32768, 0, 0xA000A, 1, 1
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 2
    at_sound 8, sd_motion4e_44
    at_trail 8, 1, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_no_status 11, 3
    at_flip_mirror 50
    at_end

move_ST_DRAGON_X2:                      # 758
    move 0x8D800400, 0x80, 0
      frames 13, 19, 55
      attack 5, 1, 30, 32768, 0, 0xA000A, 1, 1, 27
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 2
    at_sound 11, sd_motion4e_44
    at_trail 14, 1, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_no_status 15, 3
    at_flip_mirror 50
    at_end

move_ST_DSKI_01:                        # 759
    move 0x84800400, 0x7F, 0
      frames 21, 28, 54
      attack 14, 7, 25, 0, -0x38E3, 0x3000E
      blow_kind 0x80040000
      events
    at_trail 15, 5, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_kaiten1_22
    at_flip_mirror 50
    at_end

move_ST_HIZA_KI:                        # 760
    move 0x8C800400, 0, 0
      frames 17, 20, 56
      attack 8, 1, 28, 0, 0, 0x10020014, 6, 5
      blow_kind 0xC00
      events
    at_trail 1, 4, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 1
    at_sound 11, sd_kaiten1_22
    at_flip_mirror 49
    at_end

move_ST_HIZA_KI_B:                      # 761
    move 0x8C800400, 0, 0
      frames 17, 20, 54
      attack 8, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0xC00
      events
    at_trail 1, 4, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 1
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 49
    at_end

move_ST_KI_01:                          # 762
    move 0x85800000, 0, 0
      frames 14, 16, 48
      attack 10, 1, 40, 0, 0, 0x2000A
      blow_kind 0x440000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_ST_KI_03:                          # 763
    move 0x85800000, 0, 0
      frames 16, 18, 46
      attack 10, 1, 40, 32768, 0, 0x20018, 5
      blow_kind 0x440000
      events
    at_effect 11, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_ST_KI_07:                          # 764
    move 0x8C800400, 0, 0
      frames 16, 19, 60
      attack 8, 3, 35, 32768, 0, 0x2000A, 1
      blow_kind 0xC00
      events
    at_turning 1, 0
    at_voice 6, 2
    at_sound 10, sd_kaiten1_22
    at_effect 10, 0x30003, 9
    at_turning 50, 1
    at_flip_mirror 58
    at_end

move_ST_KI_HI:                          # 765
    move 0x85800000, 0, 0
      frames 14, 18, 48
      attack 10, 1, 25, 0, 0, 0x2000A, 1
      blow_kind 0x440000
      attack_size 0
      events
    at_voice 10, 1
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_ST_REN_UPPER:                      # 767
    move 0x81800000, 0, 0
      frames 12, 14, 43
      attack 5, 1, 50, 0, 0, 0x20014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_ST_SYORYU:                         # 768
    move 0x8D800400, 0x80, 0
      frames 10, 12, 60
      attack 5, 1, 32, 32768, 0, 0xA000A, 1
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 2
    at_sound 8, sd_motion4e_44
    at_no_status 11, 3
    at_flip_mirror 50
    at_end

move_ST_SYORYU_B:                       # 769
    move 0x8D800400, 0x80, 0
      frames 10, 12, 70
      attack 5, 1, 45, 32768, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 2
    at_sound 8, sd_motion4e_44
    at_no_status 11, 3
    at_flip_mirror 50
    at_end

move_ST_TUUTEN_PU:                      # 770
    move 0x85800000, 0x80, 0
      frames 15, 18, 48
      attack 5, 1, 20, 0, 0, 0x20014, 6, 5, 24
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 4, 2
    at_sound 11, sd_motion4e_44
    at_end

move_ST_UMA_KICK:                       # 771
    move 0x85800000, 0, 0
      frames 25, 28, 58
      attack 21, 1, 30, 0, 0, 0x60014, 6
      events
    at_effect 17, 0x30003, 9
    at_hand 20, 0, 2, 22
    at_hand 20, 1, 2, 22
    at_voice 21, 2
    at_sound 23, sd_kaiten1_22
    at_hand 30, 0, 2, 52
    at_hand 30, 1, 2, 52
    at_end

# Also ST_UPPER_HNY_T (2608).
move_ST_UPPER_HNY:                      # 772
    move 0x85800000, 0x80, 0
      frames 13, 15, 44
      attack 26, 1, 20, 0, 0, 0x20014, 6, 5, 25
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 6, 3
    at_sound 8, sd_motion4e_44
    at_end

move_ST_UPPER_JAP:                      # 773
    move 0x85800000, 0, 0
      frames 10, 12, 46
      attack 5, 1, 32, 0, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 2, 0
    at_sound 8, sd_motion4e_44
    at_no_status 11, 3
    at_end

move_ST_UPPER_TKO:                      # 774
    move 0x84800000, 0x80, 0
      frames 13, 16, 46
      attack 5, 1, 20, 0, 0, 0x20014, 6, 5, 24
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 9, 1
    at_sound 11, sd_motion4e_44
    at_end

move_SUI_DFP_073_02:                    # 775
    move 0x8D800000, 0, 0
      frames 17, 20, 49
      attack 10, 1, 30, 32768, 0, 0x20011
      blow_kind 0x440000
      events
    at_voice 6, 2
    at_effect 10, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_SUI_DFP_073_03:                    # 776
    move 0x85800000, 0x7F, 0
      frames 45, 47, 70
      attack 13, 7, 24, 0, 0, 0x20017, 5
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 42, sd_motion4e_44
    at_end

move_SUI_DRK_012_01:                    # 777
    move 0x84800000, 0, 4
      frames 16, 18, 53
      attack 10, 1, 25, 0, 0, 0x23
      blow_kind 0x28000
      events
    at_effect 6, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_sound 40, sd_Khit6_22
    at_lie_down 48
    at_down_time 48, 70
    at_end

# No number leads here. The first of five moves among those named SUI_: 29 frames and nothing else,
# the shape of TEST_PAR_L and TEST_PAR_R with other frames.
unused_after_SUI_DRK_012_01:
    move 0x85000000, 0, 0
      frames 1, 13, 29
      stop

# No number leads here. A high punch of damage 15 at frames 10 to 12, with the sound the standing
# punches have; no used move has these numbers.
unused_after_SUI_DRK_012_01_2:
    move 0x84800000, 0, 0
      frames 10, 12, 28
      attack 5, 0, 15, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_sound 7, sd_motion4e_44
    at_end

move_SUI_DRP_092_00:                    # 778
    move 0x8D800000, 0, 0x7F
      frames 15, 17, 65535
      attack 9, 7, 20, 32768, 0xAAA, 0x30001
      next_move M_SUI_DRP_092_01
      blow_kind 0x80440000
      events
    at_effect 7, 0x20003, 9
    at_sound 9, sd_kaiten1_22
    at_end

move_SUI_DRP_092_01:                    # 779
    move 0x8C800000, 0x7F, 4
      frames 11, 14, 26
      attack 10, 7, 16, 32768, 0x1555, 0x30001
      blow_kind 0x440000
      events
    at_sound 6, sd_kaiten1_22
    at_effect 6, 0x10003, 9
    at_lie_down 20
    at_down_time 20, 70
    at_sound 28, sd_Khit6_22
    at_end

# No number leads here. 35 frames, state 31 taken away at frame 8; no attack.
unused_after_SUI_DRP_092_01:
    move 0x84000000, 0, 0, 1
      frames 1, 13, 35
      events
    at_no_state 8, 31
    at_end

# No number leads here. A high punch of damage 20 at frames 9 to 13, like unused_after_SUI_DRK_012_01_2.
unused_after_SUI_DRP_092_01_2:
    move 0x84800000, 0, 0
      frames 9, 13, 30
      attack 5, 0, 20, 0, 0, 0x10000
      blow_kind 0xA00000
      events
    at_sound 6, sd_motion4e_44
    at_end

# No number leads here. A slower high blow of damage 30 at frames 19 to 23, with the same sound.
unused_after_SUI_DRP_092_01_3:
    move 0x84800000, 0, 0
      frames 19, 23, 50
      attack 13, 0, 30, 0, 0, 0x30000
      events
    at_sound 16, sd_motion4e_44
    at_end

move_SUI_ZZZZ:                          # 780
    move 0x84000000, 0, 0
      frames 1, 34, 105
      events
    at_hand 1, 1, 2, 25
    at_hand 1, 0, 1, 25
    at_effect 4, 0x20003, 9
    at_turning 24, 0
    at_sound 24, sd_Khit6_22
    at_effect 30, 0, 9
    at_turning 53, 1
    at_status 75, 23
    at_no_status 85, 23
    at_end

move_SUI_ZZZZ_MKIP_00:                  # 781
    move 0x85800000, 0x7F, 0
      frames 12, 13, 44
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_SUI_ZZZZ_MKI_00:                   # 782
    move 0x85800000, 0x7F, 0
      frames 14, 16, 58
      attack 15, 1, 18, 32768, 0, 0x11
      blow_kind 0x28000
      events
    at_sound 12, sd_kaiten1_22
    at_end

move_SUKUI_N:                           # 783
    move 0x85002000, 0, 0
      frames 10, 74, 74
      throw 40, M_SUKUI_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 33, sd_motion4e_44
    at_state 40, 23
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_SUKUI_Y:                           # 784
    move 0x87021800, 0, 4
      lands_at 60, -0x8000
      break_fall 56, 1, 999, 25
      events
    at_face 1, 1
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 35
    at_wall_hit 60, 0, M_DMY_TA_DOWN_B, 0
    at_sound 60, sd_Down05_16
    at_effect 60, 5, 9
    at_end

move_SUKU_NAGE:                         # 785
    move 0x85002000, 0, 0
      frames 20, 80, 80
      throw 50, M_SUKU_YARARE, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x20000
      events
    at_sound 10, sd_kaiten1_22
    at_voice 20, 6
    at_state 53, 23
    at_end

move_SUKU_YARARE:                       # 786
    move 0x87021800, 0, 4
      lands_at 60, 0x2000
      events
    at_face 1, 1
    at_effect 42, 0x30003, 9
    at_sound 45, sd_kaiten1_22
    at_effect 49, 0, 9
    at_state 53, 23
    at_sound 60, sd_Down05_16
    at_effect 60, 5, 9
    at_end

move_SUPER_FUKKU:                       # 787
    move 0x85800000, 0, 0, 0x20000000
      frames 25, 26, 65
      attack 26, 1, 30, 32768, 0x38E3, 0xA0013, 9
      blow_kind 0x80A00000
      cancel 18, 26, 10
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_trail 1, 1, 255, 34, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 23, sd_kaiten1_22
    at_no_state 30, 2
    at_end

move_SUPER_STRAIGHT:                    # 788
    move 0x85800000, 0, 0, 0x20000000
      frames 19, 20, 49
      attack 26, 7, 40, 32768, 0, 0xA0017, 5, 1, 33
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_trail 5, 1, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_Bigswing1_16
    at_no_state 30, 2
    at_end

move_SUR_NG_N:                          # 790
    move 0x85002000, 0, 0
      frames 10, 56, 93
      throw 40, M_SUR_NG_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 26, sd_kaiten1_22
    at_voice 56, 1
    at_sound 57, sd_punchD_2_22
    at_state 74, 23
    at_hand 90, 0, 1, 96
    at_hand 90, 1, 1, 96
    at_end

move_SUR_NG_Y:                          # 791
    move 0x87021800, 0, 4
      lands_at 89, -0x8000
      break_fall 85, 1, 999, 35
      events
    at_face 1, 1
    at_sound 62, sd_Sonic03_16
    at_state 74, 23
    at_wall_hit 74, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 83, 0, M_DMY_TA_DOWN_B, 0
    at_sound 89, sd_Down05_16
    at_effect 89, 5, 9
    at_end

move_SUR_OLI_N:                         # 792
    move 0x85002000, 0, 0
      frames 10, 196, 196
      throw 45, M_SUR_OLI_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_throw_camera 16, 22, 0, 1
    at_sound 45, sd_kaiten1_22
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_state 170, 23
    at_end

# Also DMY_SUR_OLI_Y (2770).
move_SUR_OLI_Y:                         # 793
    move 0x87021800, 0, 4
      lands_at 100, -0x8000
      events
    at_face 1, 1
    at_sound 90, sd_submission01_8
    at_part_effect 100, 3
    at_state 170, 23
    at_effect 178, 5, 9
    at_sound 179, sd_Down05_16
    at_end

move_SUSO_DKKI:                         # 794
    move 0x8C880000, 0, 0
      frames 12, 16, 64
      jump 0, 8, 43, 44, 1.0, 0.0, 1.0
      attack 14, 3, 40, 0, 0, 0x20014, 6, 37
      choice 1, 17, M_SUSO_DKKI_AFTER
      choice 2, 17, M_SUSO_DKKI_AFTER
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 14
    at_hand 1, 1, 1, 14
    at_trail 1, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 7, 1
    at_sound 8, sd_kaiten1_22
    at_hand 22, 0, 1, 34
    at_hand 22, 1, 1, 34
    at_sound 44, sd_punchD_2_22
    at_end

move_SUSO_KI_00_C_12:                   # 795
    move 0x8C800000, 0, 0
      frames 12, 16, 58
      attack 14, 1, 30, 0, 0, 0xA000C
      choice 1, 17, M_SUSO_KI_01_C_VF3
      choice 2, 17, M_SUSO_KI_01_C_VF3
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 6, sd_bakuten1_22
    at_effect 9, 0x30003, 9
    at_hand 24, 0, 2, 34
    at_hand 24, 1, 2, 34
    at_sound 39, sd_Khit6_22
    at_end

move_SUSO_KI_00_C_TSU:                  # 796
    move 0x8C800000, 0, 0
      frames 10, 14, 56
      attack 14, 1, 50, 0, 0, 0x12000C
      choice 1, 15, M_SUSO_KI_01_C_VF3
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 4, sd_bakuten1_22
    at_hand 22, 0, 2, 34
    at_hand 22, 1, 2, 34
    at_end

move_SUSO_KI_01_C_VF3:                  # 797
    move 0x8C000000, 0x7F, 0
      frames 1, 4, 70
      events
    at_hand 8, 0, 2, 20
    at_hand 8, 1, 2, 20
    at_sound 24, sd_Khit6_22
    at_end

move_SUSO_KI_02_C_12:                   # 798
    move 0x8C800000, 0, 0, 0x20000000
      frames 12, 16, 66
      attack 14, 1, 30, 32768, 0, 0x12000C, 5
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 6, sd_bakuten1_22
    at_effect 10, 0x30003, 9
    at_no_state 22, 2
    at_hand 24, 0, 1, 34
    at_hand 24, 1, 1, 34
    at_sound 46, sd_Khit6_22
    at_end

move_SUSO_KI_02_C_TSU:                  # 799
    move 0x8C800000, 0, 0
      frames 10, 14, 64
      attack 14, 1, 50, 0, 0, 0x12000C
      choice 1, 15, M_SUSO_KI_03_C_VF3S
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 4, sd_bakuten1_22
    at_hand 22, 0, 2, 34
    at_hand 22, 1, 2, 34
    at_end

move_SUSO_KI_03_C_VF3S:                 # 800
    move 0x8C000000, 0x7F, 0
      frames 1, 3, 94
      events
    at_hand 30, 0, 2, 35
    at_hand 30, 1, 2, 35
    at_sound 32, sd_Khit6_22
    at_hand 35, 0, 1, 90
    at_hand 35, 1, 1, 90
    at_end

move_SUSO_KI_04_12:                     # 801
    move 0x8C800000, 0, 0
      frames 12, 16, 74
      attack 14, 1, 30, 32768, 0, 0xA000C
      choice 1, 17, M_SUSO_KI_05
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 6, sd_bakuten1_22
    at_effect 10, 0x30003, 9
    at_hand 24, 0, 2, 34
    at_hand 24, 1, 2, 34
    at_sound 55, sd_Khit6_22
    at_end

move_SUSO_KI_05:                        # 802
    move 0x8C000000, 0x7F, 0
      frames 1, 3, 60
      events
    at_hand 8, 0, 2, 20
    at_hand 8, 1, 2, 20
    at_sound 41, sd_Khit6_22
    at_end

move_SY_BRANKA_KICK:                    # 803
    move 0x94800000, 0x80, 0x80
      frames 19, 20, 55
      attack 15, 2, 19, 16384, 0, 0x10003
      blow_kind 0x1000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_SY_BRANKA_KICK_L:                  # 804
    move 0x94800000, 0x80, 0x80
      frames 17, 19, 55
      attack 15, 2, 19, 16384, 0, 0x10003
      blow_kind 0x1000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_SY_CAT_PUNCH:                      # 805
    move 0x94800000, 0x80, 0x80
      frames 20, 22, 48
      attack 26, 2, 25, 32768, 0, 0x4000010, 0, 0, 20
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 3
    at_sound 19, sd_motion4e_44
    at_end

move_SY_CKI_HIGH02:                     # 806
    move 0x84800000, 0x7F, 0
      frames 22, 24, 50
      attack 14, 7, 20, 0, 0, 0x20001, 5
      blow_kind 0x80440000
      events
    at_effect 15, 0x20003, 9
    at_voice 18, 2
    at_sound 20, sd_kaiten1_22
    at_end

move_SY_CKI_HIGH03:                     # 807
    move 0x84800000, 0x80, 0
      frames 30, 32, 54
      attack 14, 1, 25, 0, 0, 0x60001, 5
      blow_kind 0x80440000
      events
    at_effect 19, 0x20003, 9
    at_voice 26, 2
    at_sound 28, sd_kaiten1_22
    at_end

move_SY_CKI_LOW:                        # 808
    move 0x94800000, 0x80, 0x80
      frames 21, 23, 52
      attack 14, 2, 14, 20480, 0, 0x10
      blow_kind 0x80010000
      events
    at_effect 11, 0x20003, 9
    at_sound 19, sd_kaiten1_22
    at_end

move_SY_CKI_LOW02:                      # 809
    move 0x94800000, 0x80, 0x80
      frames 14, 16, 46
      attack 14, 2, 19, 32768, 0, 0x10, 0, 0, 24
      blow_kind 0x80010000
      events
    at_effect 4, 0x20003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_SY_CKI_LOW03:                      # 810
    move 0x94800000, 0x80, 0x80
      frames 30, 32, 54
      attack 14, 2, 19, 0, 0, 0x20010
      blow_kind 0x80010000
      events
    at_effect 19, 0x20003, 9
    at_voice 26, 1
    at_sound 28, sd_kaiten1_22
    at_end

move_SY_CKI_MID:                        # 811
    move 0x94800000, 0x80, 0x80
      frames 17, 18, 50
      attack 14, 1, 20, 0, 0, 0x40004, 0, 0, 0, 20
      blow_kind 0x80028000
      events
    at_effect 7, 0x20003, 9
    at_voice 13, 7
    at_sound 15, sd_kaiten1_22
    at_end

move_SY_CKI_PUNCH:                      # 812
    move 0x94800000, 0x80, 0x80, 0x20000000
      frames 24, 26, 64
      attack 5, 2, 20, 0, 0, 0x4020010
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 3
    at_sound 22, sd_motion4e_44
    at_no_state 33, 2
    at_end

move_SY_DSKI_00:                        # 813
    move 0x94800000, 0x80, 0x80
      frames 22, 25, 51
      attack 14, 2, 16, 0, 0, 0x30019, 1
      blow_kind 0x80010000
      events
    at_trail 8, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 14, 0
    at_sound 18, sd_kaiten1_22
    at_turn 50, -0x8000
    at_end

move_SY_DSKI_01:                        # 814
    move 0x94800000, 0x80, 0x80
      frames 14, 19, 46
      attack 15, 2, 15, 0, 0, 0x10010
      blow_kind 0x1000
      events
    at_trail 10, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_kaiten1_22
    at_end

move_SY_DSKI_02:                        # 815
    move 0x94800000, 0x80, 0x80
      frames 35, 40, 60
      attack 15, 5, 15, 0, 0, 0x30010
      blow_kind 0x1000
      events
    at_trail 30, 4, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 30, sd_kaiten1_22
    at_end

move_SY_DSKI_PU:                        # 816
    move 0x85800000, 0x7F, 0
      frames 23, 24, 38
      attack 5, 0, 12, 16384, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 1, 255, 16, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 21, sd_motion4e_44
    at_end

move_SY_JANE_KICK_X2:                   # 817
    move 0x94800000, 0x80, 0x80
      frames 23, 25, 55
      attack 14, 2, 16, 16384, 0, 3, 0, 0, 20
      blow_kind 0x80010000
      events
    at_sound 20, sd_kaiten1_22
    at_end

move_SY_KI_BM:                          # 818
    move 0x94800000, 0x80, 0x80
      frames 16, 18, 46
      attack 15, 2, 19, 0, 0, 3
      blow_kind 0x10000
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_SY_KI_LOW:                         # 819
    move 0x94800000, 0x80, 0x80
      frames 18, 19, 48
      attack 14, 2, 19, 16384, 0, 3
      blow_kind 0x80010000
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_SY_KI_MDKI:                        # 820
    move 0x85800000, 0x7F, 0
      frames 22, 24, 50
      attack 14, 1, 16, 0, 0, 4
      blow_kind 0x80028000
      events
    at_effect 11, 0x20003, 9
    at_sound 20, sd_kaiten1_22
    at_end

move_SY_KI_MDKIR:                       # 821
    move 0x85800000, 0x7F, 0
      frames 22, 24, 50
      attack 14, 1, 25, 0, 0, 4
      blow_kind 0x80028000
      events
    at_effect 11, 0x20003, 9
    at_sound 20, sd_kaiten1_22
    at_end

move_SY_KI_SYO_L:                       # 822
    move 0x94800000, 0x80, 0x80
      frames 16, 17, 46
      .ifdef FVIPERS2O
      attack 15, 2, 12, 0, 0, 3, 0, 0, 18, 23
      .else
      attack 15, 2, 12, 0, 0, 3, 0, 0, 18, 15
      .endif
      blow_kind 0x10000
      cancel 10, 1, 1
      events
    at_sound 13, sd_kaiten1_22
    at_end

move_SY_PU_JAP:                         # 823
    move 0x94800000, 0x80, 0x80, 0x24000000
      frames 21, 22, 52
      attack 26, 2, 25, 8192, 0, 0x30019
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 2
    at_sound 19, sd_motion4e_44
    at_no_state 33, 2
    at_end

move_SY_PU_JINGI:                       # 824
    move 0x94800000, 0x80, 0x80, 0x20000000
      frames 21, 22, 54
      attack 26, 2, 25, 0, 0, 0x20019, 0, 0, 23
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 1, 255, 28, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 2
    at_sound 19, sd_motion4e_44
    at_no_state 33, 2
    at_end

move_SY_PU_SYO_L_2:                     # 825
    move 0x94800000, 0x80, 0x80
      frames 13, 14, 28
      attack 5, 6, 10, 0, 0, 0x10002, 0, 0, 12, 15, 16
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_SY_RKI00:                          # 826
    move 0x96800000, 0x80, 0x80
      frames 16, 20, 43
      attack 14, 2, 19, 16384, -0x8000, 0x4000003
      blow_kind 0x80010000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 8, 0x20003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_SY_RKI_00:                         # 827
    move 0x94800800, 0x80, 0x80
      frames 12, 14, 44
      attack 14, 2, 20, 16384, 0, 0x10
      blow_kind 0x80010000
      events
    at_effect 1, 0x20003, 9
    at_voice 10, 0
    at_sound 10, sd_kaiten1_22
    at_end

move_SY_RPU:                            # 828
    move 0x96800000, 0x80, 0x80
      frames 14, 15, 28
      attack 5, 2, 14, 0, -0x8000, 2
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 11, sd_motion4e_44
    at_end

move_SY_SKI_GRA:                        # 829
    move 0x94800000, 0x80, 0x80
      frames 21, 27, 60
      attack 15, 2, 15, 0, 0, 0x30010, 7
      blow_kind 0x1000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 13, 0
    at_sound 19, sd_kaiten1_22
    at_end

move_SY_SKI_GRA02:                      # 830
    move 0x94800000, 0x80, 0x80, 0x800
      frames 15, 21, 56
      attack 15, 2, 10, 16384, 0, 0x10010, 7
      blow_kind 0x1000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 0
    at_sound 12, sd_kaiten1_22
    at_end

move_SY_SKI_GRA03:                      # 831
    move 0x94800000, 0x80, 0x80, 0x800
      frames 15, 21, 56
      attack 15, 2, 9, 16384, 0, 0x10010, 7
      blow_kind 0x1000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 0
    at_sound 12, sd_kaiten1_22
    at_end

move_SY_SKI_LOW:                        # 832
    move 0x94800000, 0x80, 0x80
      frames 17, 18, 48
      attack 15, 2, 19, 16384, 0, 0x10003
      blow_kind 0x1000
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_SY_SKI_LOW_S:                      # 833
    move 0x94800000, 0x80, 0x80
      frames 17, 18, 48
      attack 15, 2, 19, 0, 0, 0x10003
      blow_kind 0x1000
      events
    at_voice 13, 0
    at_sound 15, sd_kaiten1_22
    at_end

move_SY_SKI_MISS:                       # 834
    move 0x94000400, 0x80, 0x80
      frames 1, 2, 50
      events
    at_flip_mirror 35
    at_end

move_SY_SKI_URA_L:                      # 835
    move 0x94800000, 0x7F, 0x80, 0x800
      frames 24, 28, 66
      attack 14, 2, 30, 0, -0x4000, 0x4020019, 1
      damage_by_distance 20, 2.2, 1.4, 0, 0.0
      blow_kind 0x80001000
      events
    at_trail 10, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 20, sd_kaiten1_22
    at_voice 20, 0
    at_end

move_SY_SKI_VLOW:                       # 836
    move 0x94800000, 0x80, 0x80
      frames 16, 19, 50
      attack 15, 2, 19, 0, 0, 0x10003, 0, 0, 0, 30
      blow_kind 0x1000
      events
    at_effect 1, 0x10003, 9
    at_voice 15, 0
    at_sound 15, sd_kaiten1_22
    at_end

move_SY_SLIDING_DK:                     # 837
    move 0x84800000, 0, 0
      frames 26, 29, 74
      attack 38, 5, 20, 0, 0, 0x10
      events
    at_voice 12, 0
    at_sound 18, sd_Friction3_16
    at_effect 18, 0x11, 9
    at_end

move_SY_SYA_NA_WA:                      # 838
    move 0x85002000, 0, 4
      frames 20, 99, 99
      throw 50, M_SY_SYA_YA_WA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      events
    at_sound 10, sd_kaiten1_22
    at_voice 40, 6
    at_sound 70, sd_kaiten1_22
    at_lie_down 80
    at_state 85, 23
    at_end

move_SY_SYA_YA_WA:                      # 839
    move 0x87021800, 0, 4
      lands_at 76, -0x8000
      events
    at_face 1, 1
    at_sound 76, sd_Down05_16
    at_effect 76, 5, 9
    at_state 85, 23
    at_end

move_SY_YR_BK_CH_M:                     # 840
    move 0x94004000, 0x80, 0x80
      frames 1, 2, 30
      events
    at_face 1, 1
    at_face 7, 0
    at_end

move_SY_YR_BK_CH_U:                     # 841
    move 0x94004000, 0x80, 0x80
      frames 1, 2, 30
      events
    at_face 1, 1
    at_face 7, 0
    at_end

move_S_TACKLE_NP:                       # 842
    move 0x84800000, 0, 0, 0x20000000
      frames 19, 24, 58
      attack 1, 1, 65, 32768, 0, 0x20012, 5
      blow_kind 0x40000000, 0x34C
      damage_by_distance 20, 0.8, 2.5, 0, 0.0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 8, 0
    at_sound 10, sd_motion4e_44
    at_turning 18, 0
    at_no_state 30, 2
    at_end

move_S_TACKLE_NP_D_NA:                  # 843
    move 0x85021000, 0x7F, 4
      frames 20, 57, 57
      lands_at 36
      events
    at_sound 36, sd_Khit6_22
    at_effect 36, 5, 9
    at_end

move_S_TACKLE_NP_D_YA:                  # 844
    move 0x87002800, 0x80, 0x80
      frames 20, 50, 50
      throw 0, M_S_TACKLE_NP_D_NA, -0x8000, 0, 10
      stop

move_TACKLE_N:                          # 845
    move 0x84800000, 0, 0, 0x20000000
      frames 19, 22, 45
      attack 1, 1, 32, 32768, 0, 0xA0012, 5
      events
    at_effect 1, 0x30003, 9
    at_voice 1, 3
    at_sound 14, sd_motion4e_44
    at_no_state 36, 2
    at_end

move_TAIOTOSHI_N:                       # 846
    move 0x87002000, 0, 0
      frames 10, 20, 80
      throw 40, M_TAIOTOSHI_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 20, 0, 1, 114
    at_hand 20, 1, 1, 114
    at_state 70, 23
    at_end

move_TAIOTOSHI_Y:                       # 847
    move 0x87021800, 0, 4
      lands_at 57, 0x4000
      events
    at_face 1, 1
    at_sound 48, sd_kaiten1_22
    at_sound 57, sd_Down05_16
    at_effect 57, 5, 9
    at_state 70, 23
    at_end

move_TA_2PUKI_00:                       # 848
    move 0x84800000, 0, 0
      frames 14, 16, 44
      attack 14, 7, 20, 0, 0, 0x2000D
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_voice 10, 1
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_2PU_HNY:                        # 849
    move 0x85800000, 0, 0
      frames 15, 16, 40
      attack 27, 0, 10, 16384, 0, 0, 0, 0, 24
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_sound 13, sd_motion4e_44
    at_end

move_TA_3PUKI_00:                       # 850
    move 0x84800000, 0x7F, 0
      frames 18, 20, 52
      attack 10, 1, 30, 32768, 0, 0x120023
      blow_kind 0x28000
      events
    at_effect 12, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_TA_3PU_HNY:                        # 851
    move 0x85800000, 0, 0
      frames 15, 18, 34
      attack 26, 0, 12, 16384, 0, 0, 0, 0, 16
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_sound 12, sd_motion4e_44
    at_end

move_TA_BACK_NACKLE:                    # 852
    move 0x84800000, 0, 0
      frames 14, 18, 32
      attack 5, 0, 14, 0, 0, 0x10000, 0, 0, 16
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_TA_BAHN_HIJI:                      # 853
    move 0x84800000, 0, 0
      frames 12, 13, 37
      attack 3, 1, 20, 0, 0, 8, 0, 0, 22, 26
      attack_size 2
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 0
    at_sound 9, sd_motion4e_44
    at_end

move_TA_BAHN_HIJI2:                     # 854
    move 0x84800000, 0, 0
      frames 19, 20, 40
      attack 3, 1, 25, 0, 0, 0x8000008, 0, 0, 16, 20
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_end

move_TA_BAHN_HIJI22:                    # 855
    move 0x84800400, 0, 0
      frames 9, 11, 38
      attack 4, 1, 20, 0, 0, 0x2000F, 5
      blow_kind 0x84000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 0
    at_sound 9, sd_motion4e_44
    at_flip_mirror 13
    at_end

move_TA_BAHN_KI:                        # 856
    move 0x80800000, 0, 0
      frames 16, 17, 40
      attack 15, 7, 30, 0, 0x1555, 0x4020001
      cancel 13, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_BAHN_KI_L:                      # 857
    move 0x81800000, 0, 0
      frames 16, 17, 40
      attack 15, 7, 30, 0, 0x1555, 0x4020001
      cancel 13, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_BAHN_LKI:                       # 858
    move 0x94800000, 0, 0
      frames 16, 18, 48
      attack 15, 2, 20, 16384, 0, 0x10
      blow_kind 0x10000
      cancel 15, 1, 1
      events
    at_effect 1, 0x10003, 9
    at_voice 10, 1
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_BAHN_MKI:                       # 859
    move 0x84800000, 0, 0
      frames 14, 16, 45
      attack 15, 1, 30, 0, 0, 0x20004
      cancel 11, 6, 6
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_voice 10, 0
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_BAHN_NHIJI:                     # 860
    move 0x84800000, 0, 0, 0x20
      frames 24, 26, 60
      attack 3, 1, 30, 0, -0x4000, 0x2001C, 11, 1, 18
      blow_kind 0x80084000
      events
    at_turning 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 1, 255, 32, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 3, 255, 32, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_turning 15, 1
    at_voice 22, 0
    at_sound 23, sd_motion4e_44
    at_hand 36, 0, 1, 50
    at_end

move_TA_BAHN_PACHIKI:                   # 861
    move 0x84800000, 0, 0, 0x20000000
      frames 19, 20, 50
      attack 17, 1, 45, 0, 0, 0x20013, 9
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_no_state 40, 2
    at_end

move_TA_BAHN_UPPER:                     # 862
    move 0x84800000, 0, 0
      frames 15, 17, 47
      attack 5, 1, 24, 0, 0, 0x20014, 6, 5, 27
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_no_status 13, 3
    at_end

move_TA_BB_HATAKI:                      # 863
    move 0x84800000, 0, 0
      frames 19, 21, 46
      attack 5, 1, 17, 16384, 0, 0x15, 9
      blow_kind 0x80200000
      events
    at_sound 17, sd_motion4e_44
    at_end

move_TA_BINTA:                          # 864
    move 0x84800000, 0, 0, 0x20000000
      frames 18, 21, 50
      attack 5, 1, 20, 0, 0, 0xA001E, 9, 9
      blow_kind 0x80200000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 14, 1
    at_sound 16, sd_motion4e_44
    at_no_state 37, 2
    at_end

move_TA_BRK_KICK:                       # 865
    move 0x85800000, 0, 0
      frames 24, 29, 56
      attack 21, 1, 27, 0, 0, 0x2000E
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 3
    at_trail 10, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 10, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 15, 6, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 15, 7, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 13, sd_motion4e_44
    at_sound 22, sd_motion4e_44
    at_end

move_TA_BROLL:                          # 866
    move 0x8C000000, 0, 0
      frames 1, 34, 45
      events
    at_hand 1, 0, 1, 20
    at_hand 1, 1, 1, 20
    at_effect 8, 0x30003, 9
    at_state 10, 21
    at_sound 12, sd_kaiten1_22
    at_hand 15, 0, 0, 60
    at_hand 15, 1, 0, 60
    at_effect 20, 0, 9
    at_sound 21, sd_Khit6_22
    at_no_state 26, 21
    at_hand 30, 0, 1, 60
    at_hand 30, 1, 1, 60
    at_sound 34, sd_Khit6_22
    at_unused 34, 10
    .4byte  0x220, 0x362F000
    at_end

move_TA_CAT_KICK:                       # 867
    move 0x84800000, 0, 0
      frames 18, 20, 56
      attack 15, 1, 30, 0, 0, 0x20014, 6, 5
      blow_kind 0x28000
      events
    at_trail 7, 4, 255, 16, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 14, 1
    at_hand 15, 0, 0, 22
    at_hand 15, 1, 0, 22
    at_sound 16, sd_kaiten1_22
    at_hand 35, 0, 1, 57
    at_hand 35, 1, 1, 57
    at_end

move_TA_CHOP_HIP:                       # 868
    move 0x84800000, 0x7F, 0
      frames 19, 20, 50
      attack 34, 1, 14, 0, 0, 0x11, 0, 25, 0, 14
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_hand 10, 1, 1, 16
    at_sound 14, sd_motion4e_44
    at_end

move_TA_CHOP_PUNCH:                     # 869
    move 0x84800000, 0, 0
      frames 16, 18, 50
      attack 3, 1, 13, 16384, 0, 0x11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 13, 0
    at_sound 14, sd_motion4e_44
    at_hand 30, 1, 1, 40
    at_end

move_DMY_TA_CHOP_PUNCH:                 # 2962
    move 0x84800000, 0, 0
      frames 16, 18, 42
      attack 3, 1, 20, 16384, 0, 0x18000008
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_trail 6, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 13, 0
    at_sound 14, sd_motion4e_44
    at_hand 30, 1, 1, 40
    at_end

move_TA_CHU_KI_SKI:                     # 870
    move 0x85800000, 0, 0
      frames 20, 22, 48
      attack 10, 1, 16, 0, 0, 0x10004, 0, 0, 22, 17
      blow_kind 0x28000
      events
    at_voice 10, 0
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

# Also TA_CH_UPPER_T (2609).
move_TA_CH_UPPER:                       # 871
    move 0x85800000, 0, 0
      frames 31, 34, 68
      attack 26, 1, 24, 32768, 0, 0xA0014, 6, 5, 24
      blow_kind 0x80A00000
      cancel 30, 20, 21
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 26, 3
    at_sound 29, sd_motion4e_44
    at_end

move_TA_CPU_M00:                        # 872
    move 0x94800000, 0, 0x80
      frames 19, 20, 37
      attack 26, 1, 19, 4096, 0, 0x1B, 10, 0, 17, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_no_status 1, 3
    at_voice 15, 0
    at_sound 17, sd_motion4e_44
    at_status 21, 3
    at_end

move_TA_CPU_M01:                        # 873
    move 0x84800000, 0, 0
      frames 20, 22, 52
      attack 27, 1, 19, 0, 0, 0x1B, 10
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 16, 0
    at_sound 18, sd_motion4e_44
    at_end

move_TA_CPU_M02:                        # 874
    move 0x85800000, 0, 0
      frames 19, 24, 50
      attack 26, 1, 20, 0, 0, 0x60014, 6, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 3
    at_sound 17, sd_motion4e_44
    at_end

move_TA_DOWN_05:                        # 875
    move 0x8C020000, 0, 4
      jump 0, 2, 32, 32, 0.1, 0.0, 1.0
      thrown_off 0x1500, 1.2
      events
    at_face 1, 1
    at_end

move_TA_DOWN_B:                         # 876
    move 0x8C020000, 0, 4
      jump 0, 3, 40, 120, 0.1, 0.0, 1.0
      break_fall 6, 1, 10
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 111, 0, M_DMY_TA_DOWN_B, 0
    at_effect 121, 5, 9
    at_lie_down 130
    at_status 130, 16
    at_end

move_TA_DOWN_BASE:                      # 877
    move 0x8C020000, 0, 4
      jump 0, 2, 24, 62, 0.1, 0.0, 1.0
      break_fall 6, 1, 10
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 63, 0, M_DMY_TA_DOWN_B, 0
    at_effect 63, 5, 9
    at_lie_down 65
    at_status 65, 16
    at_end

move_TA_DOWN_B_R:                       # 878
    move 0x8C020100, 0, 0x7F
      jump 0, 2, 68, 68, 0.1, 0.0, 1.0
      break_fall 6, 1, 10
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 60, 0, M_DMY_TA_DOWN_B, 0
    at_effect 69, 5, 9
    at_end

move_TA_DOWN_B_SY:                      # 879
    move 0x8C020000, 0x80, 4
      jump 0, 2, 70, 70, 0.1, 0.0, 1.0
      break_fall 6, 1, 100
      events
    at_face 1, 1
    at_effect 70, 5, 9
    at_lie_down 74
    at_status 74, 16
    at_end

move_TA_DOWN_B_SY_R:                    # 880
    move 0x8C020100, 0x80, 0x7F
      jump 0, 2, 68, 68, 0.1, 0.0, 1.0
      break_fall 6, 1, 100
      events
    at_face 1, 1
    at_effect 69, 5, 9
    at_lie_down 72
    at_status 72, 16
    at_end

move_TA_DOWN_B_TEST:                    # 881
    move 0x8C020000, 0, 4
      jump 0, 2, 70, 70, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_end

move_TA_DOWN_SY_LSKI:                   # 882
    move 0x8E020100, 0, 0x7F
      jump 0, 2, 24, 38, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      events
    at_face 1, 1
    at_effect 1, 0x30003, 9
    at_effect 10, 0, 9
    at_effect 39, 5, 9
    at_lie_down 40
    at_status 40, 16
    at_end

move_TA_DOWN_SY_RSKI:                   # 883
    move 0x8E020100, 0, 0x7F
      jump 0, 2, 24, 38, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      events
    at_face 1, 1
    at_effect 1, 0x30003, 9
    at_effect 10, 0, 9
    at_effect 39, 5, 9
    at_lie_down 40
    at_status 40, 16
    at_end

move_TA_DOWN_WALL_BNR:                  # 884
    move 0x8C020000, 0, 4
      jump 0, 2, 18, 19, 1.23, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 6, 29
    .4byte  0xA02E08
    at_sound 38, sd_Down05_16
    at_end

move_TA_DOWN_WALL_TST_B:                # 885
    move 0x8C020000, 0, 4
      jump 0, 5, 22, 22, 0.75, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 5, 29
    .4byte  0xA02E08
    at_end

move_TA_DOWN_W_TST_B_MN:                # 886
    move 0x8C020000, 0, 4
      jump 0, 5, 18, 18, 0.75, 0.0, 1.0
      events
    at_face 1, 1
    at_unused 5, 29
    .4byte  0xA02E08
    at_end

move_TA_DRAGON_KICK:                    # 887
    move 0x8D800000, 0, 0, 0x20000000
      frames 18, 22, 52
      attack 38, 3, 32, 0, 0, 0xA0017, 5
      events
    at_effect 8, 0x30003, 9
    at_voice 15, 1
    at_sound 16, sd_kaiten1_22
    at_no_state 30, 2
    at_sound 34, sd_punchD_2_22
    at_end

move_TA_DSKI_00:                        # 888
    move 0x84800000, 0, 0
      frames 22, 25, 51
      attack 14, 7, 22, 0, 0xE38, 0x3000E, 0, 0, 20
      blow_kind 0x80440000
      events
    at_trail 13, 5, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 14, 0
    at_sound 20, sd_kaiten1_22
    at_end

move_TA_DSKI_01:                        # 889
    move 0x84800000, 0, 0, 0x800
      frames 16, 19, 44
      attack 15, 1, 16, 0, 0xE38, 0x3000E
      blow_kind 0x2000
      events
    at_trail 1, 4, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_end

move_TA_DSKI_02:                        # 890
    move 0x84800400, 0, 0
      frames 14, 16, 50
      attack 15, 1, 16, 0, 0, 4, 5
      blow_kind 0x28000
      events
    at_trail 10, 4, 255, 10, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_TA_ELB_STAMP:                      # 891
    move 0x84800000, 0, 0, 0x20000000
      frames 22, 25, 50
      attack 5, 1, 27, 0, 0, 0x10020015, 9
      blow_kind 0x80200000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 16, 1
    at_sound 20, sd_motion4e_44
    at_no_state 41, 2
    at_end

move_TA_GAT_HIJI:                       # 892
    move 0x84840002, 0, 0, 0x20010000
      frames 30, 31, 60
      attack 3, 1, 27, 32768, 0, 0x6000F, 5, 1, 15
      attack_size 2
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 27, sd_motion4e_44
    at_no_status 31, 13
    at_no_state 36, 2
    at_end

move_TA_GMOUKO:                         # 893
    move 0x84800000, 0, 0, 0x20000000
      frames 25, 26, 58
      attack 5, 1, 30, 0, 0, 0xA000F, 5, 0, 34
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 30, 2
    at_weapon 60, 0, 18
    at_end

move_TA_GUITAR_SAB:                     # 894
    move 0x84800000, 0, 0
      frames 32, 38, 60
      attack 5, 1, 45, 0, 0, 0xA0018, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 26, 3
    at_sound 28, sd_motion4e_44
    at_weapon 60, 0, 18
    at_end

move_TA_GUITAR_UP:                      # 895
    move 0x84800000, 0, 0
      frames 19, 21, 50
      attack 5, 1, 35, 0, 0, 0x20014, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 10, 2
    at_sound 17, sd_motion4e_44
    at_weapon 45, 0, 18
    at_end

move_TA_GUI_UPPER:                      # 896
    move 0x85800000, 0, 0
      frames 15, 17, 47
      attack 5, 1, 22, 0, 0, 0x20014, 6, 5, 26
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 1
    at_no_status 13, 3
    at_sound 13, sd_motion4e_44
    at_end

move_TA_GUS_HIZA:                       # 897
    move 0x84840402, 0, 0, 0x20010000
      frames 23, 25, 60
      attack 8, 1, 22, 32768, 0, 0x60018, 5, 1
      blow_kind 0xC00
      events
    at_voice 1, 1
    at_effect 20, 0x20003, 9
    at_sound 24, sd_kaiten1_22
    at_no_status 29, 13
    at_no_state 39, 2
    at_flip_mirror 50
    at_end

move_TA_GUS_SKICK:                      # 898
    move 0x85840002, 0, 0, 0x20010000
      frames 28, 30, 70
      attack 10, 1, 35, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x28000
      events
    at_voice 1, 0
    at_effect 18, 0x10003, 9
    at_sound 26, sd_kaiten1_22
    at_no_status 29, 13
    at_no_state 35, 2
    at_end

move_TA_GUX_HIJI:                       # 899
    move 0x8C840000, 0, 0, 0x20010000
      frames 24, 26, 70
      attack 3, 1, 26, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 23, sd_motion4e_44
    at_no_status 26, 13
    at_no_state 36, 2
    at_end

move_TA_GUX_HIP:                        # 900
    move 0x8C840000, 0, 0, 0x20010000
      frames 25, 28, 70
      attack 34, 1, 26, 32768, 0, 0x60018, 5, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 24, sd_motion4e_44
    at_no_status 28, 13
    at_no_state 38, 2
    at_end

move_TA_GUX_HIZA:                       # 901
    move 0x84840400, 0, 0, 0x20010000
      frames 23, 25, 60
      attack 8, 1, 26, 32768, 0, 0x60018, 5, 1
      blow_kind 0xC00
      events
    at_voice 1, 1
    at_effect 20, 0x20003, 9
    at_sound 24, sd_kaiten1_22
    at_no_status 29, 13
    at_no_state 39, 2
    at_flip_mirror 50
    at_end

move_TA_GUX_MDKI:                       # 902
    move 0x84840000, 0, 0, 0x20010000
      frames 25, 27, 70
      attack 14, 1, 26, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 22, sd_motion4e_44
    at_no_status 28, 13
    at_no_state 38, 2
    at_end

move_TA_GUX_SKICK:                      # 903
    move 0x85840000, 0, 0, 0x20010000
      frames 28, 30, 70
      attack 10, 1, 26, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x28000
      events
    at_voice 1, 0
    at_effect 18, 0x10003, 9
    at_sound 26, sd_kaiten1_22
    at_no_status 29, 13
    at_no_state 39, 2
    at_end

move_TA_GUX_STRAIGHT:                   # 904
    move 0x84840000, 0, 0, 0x20010000
      frames 29, 30, 60
      attack 6, 1, 26, 32768, 0, 0x6000F, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 27, sd_motion4e_44
    at_no_status 30, 13
    at_no_state 40, 2
    at_end

move_TA_GU_BINTA:                       # 905
    move 0x85840002, 0, 0, 0x20010000
      frames 28, 31, 60
      attack 5, 1, 26, 32768, 0, 0x2001E, 9, 1, 15
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 0
    at_hand 20, 1, 0, 25
    at_sound 26, sd_motion4e_44
    at_no_status 31, 13
    at_no_state 43, 2
    at_hand 51, 0, 1, 65
    at_hand 51, 1, 1, 65
    at_end

move_TA_GU_HIJI:                        # 906
    move 0x84840002, 0, 0, 0x20010000
      frames 24, 26, 56
      attack 3, 1, 26, 32768, 0, 0x6000F, 5, 1, 15
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 23, sd_motion4e_44
    at_no_status 26, 13
    at_no_state 36, 2
    at_end

# Also TA_GU_HIP_EP (2998).
move_TA_GU_HIP:                         # 907
    move 0x8C840002, 0, 0, 0x20010000
      frames 29, 31, 63
      attack 34, 1, 22, 32768, 0, 0x60018, 5, 1, 18
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 26, sd_kaiten1_22
    at_no_status 31, 13
    at_no_state 40, 2
    at_end

move_TA_GU_HIZA:                        # 908
    move 0x84840402, 0, 0, 0x20010000
      frames 29, 31, 61
      attack 8, 1, 22, 32768, 0, 0x60018, 5, 1, 15
      blow_kind 0xC00
      events
    at_voice 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 20, 0x20003, 9
    at_sound 26, sd_kaiten1_22
    at_no_status 31, 13
    at_no_state 39, 2
    at_flip_mirror 50
    at_end

move_TA_GU_MDKI:                        # 909
    move 0x84840002, 0, 0, 0x20010000
      frames 29, 31, 60
      attack 14, 1, 22, 32768, 0, 0x6000F, 5, 1, 15
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 27, sd_kaiten1_22
    at_no_status 31, 13
    at_no_state 38, 2
    at_end

move_TA_GU_SKICK:                       # 910
    move 0x85840002, 0, 0, 0x20010000
      frames 28, 30, 60
      attack 10, 1, 22, 32768, 0, 0x6000F, 5, 1, 14
      blow_kind 0x28000
      events
    at_voice 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 18, 0x10003, 9
    at_sound 25, sd_kaiten1_22
    at_no_status 28, 13
    at_no_state 39, 2
    at_end

move_TA_GU_SRR01:                       # 911
    move 0x84840002, 0, 0, 0x10000
      frames 17, 20, 70
      attack 6, 1, 22, 0, 0, 0x4000A, 0, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 19, sd_motion4e_44
    at_no_status 23, 13
    at_end

move_TA_GU_SRR02:                       # 912
    move 0x8C800000, 0x7F, 0
      frames 27, 35, 70
      attack 5, 1, 22, 32768, 0, 0x60014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, sd_motion4e_44
    at_end

move_TA_GU_SRR03:                       # 913
    move 0x8C800000, 0x7F, 0, 0x20000000
      frames 27, 35, 70
      attack 5, 1, 26, 32768, 0, 0x60014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, sd_motion4e_44
    at_no_state 46, 2
    at_end

move_TA_GU_STRAIGHT:                    # 914
    move 0x84840002, 0, 0, 0x20010000
      frames 29, 31, 60
      attack 27, 1, 22, 32768, 0, 0x6000F, 5, 1, 15
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 27, sd_motion4e_44
    at_no_status 31, 13
    at_no_state 40, 2
    at_end

move_DEL_TA_GU_STRAIGHT:                # 2976
    move 0x84840002, 0, 0, 0x20010000
      frames 29, 31, 60
      attack 27, 1, 22, 32768, 0, 0x6000F, 5, 1, 15
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 16
    at_voice 20, 1
    at_sound 27, sd_motion4e_44
    at_no_status 31, 13
    at_no_state 40, 2
    at_end

move_TA_GU_UPPER:                       # 915
    move 0x84840402, 0, 0, 0x20010000
      frames 28, 31, 61
      attack 6, 1, 22, 32768, 0, 0x60014, 6, 1, 15
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 25, sd_motion4e_44
    at_no_status 31, 13
    at_no_state 39, 2
    at_flip_mirror 40
    at_end

move_TA_HADOU_JAP:                      # 916
    move 0x84800000, 0, 0, 8
      frames 24, 25, 60
      attack 3, 1, 28, 32768, 0, 0x2000F, 5
      events
    at_hand 1, 0, 1, 19
    at_hand 1, 1, 1, 19
    at_voice 5, 2
    at_sound 17, sd_motion4e_44
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_end

move_TA_HATAKI:                         # 917
    move 0x84800000, 0, 0
      frames 21, 23, 55
      attack 5, 1, 25, 0, 0, 0x80015, 9, 0, 22
      blow_kind 0x80200000
      events
    at_voice 12, 1
    at_sound 14, sd_motion4e_44
    at_end

move_TA_HIJI22_JAP:                     # 918
    move 0x84800400, 0, 0
      frames 17, 18, 53
      attack 4, 1, 27, 0, 0, 0x2000F, 5
      damage_by_distance 20, 0.85, 1.55, 25, 0.95
      blow_kind 0x84000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 13, 0
    at_sound 15, sd_motion4e_44
    at_flip_mirror 20
    at_end

move_TA_HIJI2_JAP:                      # 919
    move 0x84800000, 0, 0
      frames 19, 20, 45
      attack 3, 1, 40, 32768, 0, 4, 0, 0, 16
      damage_by_distance 20, 0.85, 1.55, 25, 0.95
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_end

move_TA_HIJI_JAP:                       # 921
    move 0x84800000, 0, 0
      frames 11, 12, 37
      attack 3, 1, 20, 32768, 0, 0x30011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 7, 0
    at_sound 9, sd_motion4e_44
    at_end

move_TA_HIJI_JYAI:                      # 922
    move 0x84800000, 0, 0
      frames 19, 20, 46
      attack 3, 1, 15, 0, 0, 0x11, 0, 0, 18
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 13, 0
    at_sound 17, sd_motion4e_44
    at_end

move_TA_HIJI_L2:                        # 923
    move 0x84800000, 0, 0
      frames 14, 16, 35
      attack 3, 1, 19, 4096, 0, 0x10011, 0, 0, 18
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_TA_HIJI_LL:                        # 924
    move 0x84800000, 0, 0
      frames 13, 14, 39
      attack 3, 1, 19, 0, 0, 0x110011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_TA_HIJI_PU:                        # 925
    move 0x85800000, 0, 0
      frames 19, 20, 42
      attack 5, 1, 14, 0, 0, 0x10000, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 17, sd_motion4e_44
    at_end

move_TA_HIKI_TRKI:                      # 926
    move 0x84800000, 0, 0
      frames 31, 33, 53
      attack 15, 1, 24, 0, 0, 0x100023
      blow_kind 0x28000
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_HIP_ATTACK:                     # 927
    move 0x8C800000, 0, 0
      frames 16, 18, 44
      attack 34, 1, 25, 0, 0, 0x6000B, 1, 25
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 2, 2
    at_sound 14, sd_motion4e_44
    at_turn 40, -0x8000
    at_end

move_TA_HIP_ATTACKX:                    # 928
    move 0x8C800000, 0, 0
      frames 32, 34, 76
      attack 34, 1, 25, 0, 0, 0x2000B, 1, 25
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_sound 30, sd_motion4e_44
    at_end

move_TA_JUMP:                           # 929
    move 0x80000, 0, 0
      frames 1, 70, 70
      jump 0, 7, 43, 61, 1.02, 0.0, 1.0
      events
    at_wall_jump 12, 1
    at_state 50, 10
    at_end

move_TA_JUMP_NEW:                       # 930
    move 0x80000, 0, 0
      frames 1, 70, 70
      jump 0, 7, 43, 65, 1.02, 0.0, 1.0
      events
    at_wall_jump 12, 1
    at_end

move_TA_JUMP_S:                         # 931
    move 0x80000, 0, 0
      frames 1, 47, 47
      jump 0, 4, 18, 40, 1.2, 0.0, 1.0
      events
    at_end

move_TA_JU_KI_S_00:                     # 932
    move 0x8C880000, 0, 0, 0x8000
      frames 21, 24, 52
      attack 15, 5, 19, 32768, 0, 0x30010
      jump 0, 1, 8, 8, 1.07, 0.0, 1.0
      events
    at_sound 5, sd_Sonic03_16
    at_sound 12, sd_Khit6_22
    at_effect 15, 0x10003, 9
    at_end

move_TA_KAKATO_BM:                      # 933
    move 0x81800000, 0, 0
      frames 22, 25, 51
      attack 15, 1, 40, 0, 0, 0x400006, 10
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 13, 1
    at_sound 15, sd_kaiten1_22
    at_end

move_TA_KI_BROLL:                       # 934
    move 0x8C800000, 0, 0
      frames 20, 23, 56
      attack 9, 3, 30, 0, 0, 0x2000A
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 14
    at_hand 1, 1, 0, 14
    at_sound 4, sd_bakuten1_22
    at_effect 18, 0x30003, 9
    at_hand 32, 0, 2, 44
    at_hand 32, 1, 2, 44
    at_end

move_TA_KI_CHU_MID:                     # 935
    move 0x84800000, 0, 0
      frames 15, 17, 48
      attack 14, 1, 16, 0, 0, 4
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_KI_HIZA_L:                      # 936
    move 0x8C800400, 0, 0
      frames 15, 17, 50
      attack 8, 1, 25, 8192, 0, 0x2000A, 1
      blow_kind 0xC00
      events
    at_effect 8, 0x30003, 9
    at_sound 13, sd_kaiten1_22
    at_flip_mirror 20
    at_end

move_TA_KI_HIZA_RUN:                    # 937
    move 0x8C800400, 0, 0
      frames 14, 18, 40
      attack 8, 1, 28, 0, 0, 0xA000A, 0, 0, 20
      blow_kind 0xC00
      events
    at_effect 1, 0x30003, 9
    at_voice 10, 1
    at_sound 11, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_TA_KI_IAI_L:                       # 938
    move 0x80800000, 0, 0
      frames 13, 16, 48
      attack 15, 7, 32, 0, -0x71D, 0x4020001, 1, 0, 15
      blow_kind 0x440000
      cancel 14, 3, 6
      events
    at_effect 1, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_TA_KI_JAP:                         # 939
    move 0x80800000, 0, 0
      frames 15, 16, 40
      attack 15, 7, 30, 0, 0x1555, 0x30001
      cancel 13, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_KI_JAP_L:                       # 940
    move 0x81800000, 0, 0
      frames 16, 17, 40
      attack 15, 7, 30, 0, 0x1555, 0x30001
      cancel 13, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_KI_KAKATO:                      # 941
    move 0x81800000, 0, 0
      frames 18, 21, 51
      attack 15, 1, 35, 16384, 0, 0x80006, 10
      blow_kind 0x440000
      events
    at_trail 13, 4, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 13, 1
    at_sound 15, sd_kaiten1_22
    at_end

move_TA_KI_KAKATO_B:                    # 942
    move 0x81800000, 0, 0
      frames 18, 21, 51
      attack 15, 1, 20, 32768, 0, 6, 10, 0, 22
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 13, 1
    at_sound 15, sd_kaiten1_22
    at_end

move_TA_KI_LOW_03:                      # 943
    move 0x84800000, 0, 0
      frames 16, 18, 42
      attack 14, 1, 24, 0, 0, 0x100023
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_effect 8, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_KI_LOW_HI:                      # 944
    move 0x85800400, 0x7F, 0
      frames 17, 18, 47
      attack 9, 7, 20, 32768, 0, 0x4020001
      blow_kind 0x80440000
      events
    at_effect 12, 0x20003, 9
    at_sound 14, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_TA_KI_MID:                         # 945
    move 0x84800000, 0, 0
      frames 15, 17, 48
      attack 14, 1, 20, 0, 0, 5
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_KI_MID_MDKI:                    # 946
    move 0x84800000, 0, 0
      frames 21, 23, 53
      attack 15, 1, 15, 32768, -0x71D, 4, 0, 0, 22
      blow_kind 0x28000
      events
    at_effect 10, 0x10003, 9
    at_sound 19, sd_kaiten1_22
    at_end

move_TA_KI_MID_RUN:                     # 947
    move 0x84800000, 0, 0
      frames 15, 17, 48
      attack 14, 1, 32, 0, 0, 0x10020018, 5, 1, 25
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_KI_ROLL_RUN:                    # 948
    move 0x8C800000, 0, 0
      frames 25, 30, 55
      attack 14, 1, 30, 32768, 0, 0xA0006, 10, 0, 15
      blow_kind 0x80440000
      events
    at_voice 15, 1
    at_sound 23, sd_kaiten1_22
    at_end

move_TA_KI_SYO_L:                       # 949
    move 0x80800000, 0, 0
      frames 12, 16, 42
      attack 15, 7, 25, 0, -0x71D, 0x4020001
      cancel 11, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_TA_KI_SYO_L2:                      # 950
    move 0x80800000, 0, 0
      frames 12, 16, 42
      attack 15, 7, 18, 0, -0x71D, 0x4000001
      cancel 11, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_TA_KI_SYO_LL:                      # 951
    move 0x84800000, 1, 0
      frames 13, 16, 44
      attack 15, 7, 25, 0, -0x71D, 0x4020001
      cancel 12, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_TA_KI_SYO_LL2:                     # 952
    move 0x84800000, 1, 0
      frames 12, 16, 44
      attack 15, 7, 25, 0, -0x71D, 0x4000001
      cancel 11, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_TA_KI_SYO_MID:                     # 953
    move 0x84800000, 0, 0
      frames 14, 16, 46
      attack 15, 1, 20, 32768, -0x71D, 5, 0, 0, 24
      cancel 11, 6, 6
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_KI_UPKI:                        # 954
    move 0x84800000, 0, 0
      frames 22, 26, 56
      attack 14, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x80048000
      events
    at_status 10, 3
    at_voice 12, 0
    at_no_status 22, 3
    at_sound 23, sd_kaiten1_22
    at_end

move_TA_KI_UPPER:                       # 955
    move 0x84800400, 0, 0
      frames 20, 22, 46
      attack 6, 1, 20, 0, 0, 0x6000A, 1, 0, 22
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 17, 1
    at_sound 19, sd_motion4e_44
    at_flip_mirror 40
    at_end

move_TA_KSM_SJKI:                       # 956
    move 0x8D800000, 0, 0
      frames 29, 30, 60
      attack 15, 1, 20, 32768, 0, 0x10020018, 5, 0, 20
      blow_kind 0x28000
      events
    at_state 1, 2
    at_trail 14, 4, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 17, 1
    at_sound 24, sd_kaiten1_22
    at_no_state 31, 2
    at_end

move_TA_LRB:                            # 957
    move 0x44300400, 0, 0
      events
    at_flip_mirror 10
    at_end

move_TA_LRF:                            # 958
    move 0x44200400, 0, 0
      events
    at_flip_mirror 10
    at_end

move_TA_L_BBLOW:                        # 959
    move 0x81800000, 0, 0
      frames 15, 16, 42
      attack 27, 1, 19, 36864, 0, 0x11, 0, 0, 22
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 2, 0
    at_sound 13, sd_motion4e_44
    at_end

move_TA_L_STRAIGHT:                     # 960
    move 0x81800000, 0, 0, 0x20000000
      frames 19, 20, 48
      attack 27, 7, 45, 32768, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 17, sd_motion4e_44
    at_no_state 40, 2
    at_end

move_TA_L_UPPER:                        # 961
    move 0x84800000, 0, 0
      frames 15, 16, 43
      attack 6, 1, 24, 0, 0, 0x6000A, 1, 0, 18
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 3
    at_sound 13, sd_motion4e_44
    at_end

move_TA_L_UPPER01:                      # 962
    move 0x84800000, 0, 0
      frames 17, 18, 45
      attack 6, 1, 10, 0, 0, 0x4000A, 1, 0, 0, 17
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 13, 0
    at_sound 15, sd_motion4e_44
    at_end

move_TA_MHKI_KI:                        # 963
    move 0x81800000, 0, 0
      frames 21, 24, 50
      attack 15, 7, 14, 32768, -0x71D, 0x4000001, 0, 0, 27
      cancel 20, 16, 16
      blow_kind 0x440000
      events
    at_effect 10, 0x10003, 9
    at_sound 19, sd_kaiten1_22
    at_end

move_TA_MKI_JAP:                        # 964
    move 0x84800000, 0, 0
      frames 14, 16, 45
      attack 15, 1, 25, 0, 0, 0x2001F
      cancel 11, 6, 6
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_voice 10, 0
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_NEK_NA_WA:                      # 965
    move 0x87002000, 0, 4
      frames 20, 90, 65535
      throw 40, M_TA_NEK_YA_WA, 0x1555, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_sound 10, sd_kaiten1_22
    at_voice 10, 5
    at_effect 13, 0x30003, 9
    at_effect 30, 0, 9
    at_lie_down 62
    at_state 63, 23
    at_status 63, 16
    at_end

move_TA_NEK_YA_WA:                      # 966
    move 0x87021800, 0, 4
      lands_at 62, -0x7C72
      events
    at_face 1, 1
    at_effect 49, 0x30003, 9
    at_effect 55, 0, 9
    at_sound 62, sd_Down05_16
    at_effect 62, 5, 9
    at_state 63, 23
    at_end

move_TA_NG_IP_N:                        # 967
    move 0x87002000, 0, 0
      frames 10, 80, 80
      throw 45, M_TA_NG_IP_Y, -0x64FB, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_throw_camera 16, 12, 0, 1
    at_sound 49, sd_kaiten1_22
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_TA_NG_IP_Y:                        # 968
    move 0x87021800, 0, 4
      lands_at 62, -0x6000
      events
    at_face 1, 1
    at_sound 62, sd_Down05_16
    at_effect 62, 5, 9
    at_end

move_TA_NIGE_HIJI:                      # 969
    move 0x84800000, 0, 0, 0x20000000
      frames 28, 30, 60
      attack 3, 1, 35, 32768, 0, 0x20014, 6, 1
      blow_kind 0x80084000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_voice 24, 0
    at_sound 25, sd_motion4e_44
    at_hand 40, 0, 1, 50
    at_no_state 41, 2
    at_end

move_TA_PACHIKI:                        # 970
    move 0x84800000, 0, 0, 0x20000000
      frames 19, 20, 50
      attack 17, 1, 35, 0, 0, 0x20013, 9
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_no_state 40, 2
    at_end

move_TA_PKY_KICK_L:                     # 971
    move 0x84800000, 0, 0
      frames 10, 12, 32
      attack 8, 1, 12, 0, 0, 0x4000A, 0, 0, 16
      blow_kind 0xC00
      events
    at_sound 6, sd_kaiten1_22
    at_end

move_TA_PKY_KICK_LL:                    # 972
    move 0x84800000, 0, 0
      frames 12, 14, 34
      attack 8, 1, 12, 0, 0, 0x4000A, 0, 0, 16
      blow_kind 0xC00
      events
    at_sound 8, sd_kaiten1_22
    at_end

move_TA_PKY_PPK:                        # 973
    move 0x84800000, 0, 0
      frames 18, 19, 50
      attack 7, 1, 15, 16384, 0, 0xA
      blow_kind 0x80000C00
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_TA_PKY_PU00:                       # 974
    move 0x81800000, 0, 0
      frames 14, 15, 27
      attack 26, 0, 12, 0, 0, 0x10000, 0, 0, 14, 15
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_TA_PKY_PU01:                       # 975
    move 0x81800400, 0x7F, 0
      frames 11, 12, 36
      attack 27, 1, 15, 32768, 0, 0x11, 0, 0, 20
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_flip_mirror 30
    at_end

move_TA_PKY_PU02:                       # 976
    move 0x81800000, 0x7F, 0
      frames 22, 24, 44
      attack 26, 1, 24, 0, 0, 0x2000A, 1, 0, 15
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, sd_motion4e_44
    at_end

move_TA_PKY_UPPER:                      # 977
    move 0x85800000, 0, 0
      frames 15, 17, 47
      attack 5, 1, 24, 0, 0, 0x60014, 6, 5, 23
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 13, sd_motion4e_44
    at_no_status 13, 3
    at_end

move_TA_PKY_UPPER_HIKI:                 # 978
    move 0x84800000, 0, 0
      frames 16, 18, 49
      attack 15, 7, 25, 0, -0x4000, 0x402000E, 0, 0, 23
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 12, 1
    at_sound 14, sd_kaiten1_22
    at_end

move_TA_PKY_UPPER_MDKI:                 # 979
    move 0x84800000, 0, 0
      frames 16, 18, 49
      attack 15, 1, 24, 0, -0x4000, 4, 0, 0, 23, 29
      blow_kind 0x28000
      events
    at_effect 11, 0x10003, 9
    at_voice 12, 0
    at_sound 14, sd_kaiten1_22
    at_end

move_TA_PUKI_01:                        # 980
    move 0x80800000, 0, 0
      frames 14, 16, 42
      attack 15, 7, 20, 16384, -0x71D, 0x4000001, 0, 0, 0, 28
      cancel 11, 6, 6
      blow_kind 0x440000
      events
    at_sound 10, sd_kaiten1_22
    at_end

move_TA_PUKI_01_00:                     # 981
    move 0x84800000, 0, 0
      frames 14, 16, 40
      attack 14, 1, 20, 0, 0, 0x23
      blow_kind 0x80028000
      events
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_PUNCH_00:                       # 982
    move 0x80800000, 0, 0
      frames 8, 10, 24
      attack 5, 0, 12, 16384, 0, 0x10000, 0, 0, 14
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_01:                       # 983
    move 0x84800000, 0, 0
      frames 9, 10, 30
      attack 5, 0, 12, 16384, 0, 0x10000, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_02:                       # 984
    move 0x84800000, 1, 0
      frames 10, 11, 30
      attack 5, 0, 12, 16384, 0, 0x10000, 0, 0, 19
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_G11:                      # 985
    move 0x84800000, 0, 0
      frames 8, 10, 28
      attack 6, 0, 8, 0, 0, 0x4000000, 0, 0, 17
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_TA_PUNCH_G12:                      # 986
    move 0x84800000, 0, 0
      frames 11, 13, 30
      attack 5, 0, 8, 16384, 0, 0, 0, 0, 16
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_TA_PUNCH_GRE1:                     # 987
    move 0x84800000, 0, 0
      frames 9, 10, 30
      attack 5, 0, 10, 16384, 0, 0x10000, 0, 0, 19
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_GRE2:                     # 988
    move 0x84800000, 1, 0
      frames 9, 10, 30
      attack 5, 0, 10, 16384, 0, 0x10000, 0, 0, 19
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_J00:                      # 989
    move 0x80800000, 0, 0
      frames 9, 10, 24
      attack 5, 0, 12, 16384, 0, 0x10000, 0, 0, 15, 17
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_J01:                      # 990
    move 0x84800000, 0, 0
      frames 9, 10, 30
      attack 5, 0, 12, 16384, 0, 0x10000, 0, 0, 21, 23
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_J02:                      # 991
    move 0x84800000, 1, 0
      frames 9, 10, 30
      attack 5, 0, 12, 16384, 0, 0x10000, 0, 0, 21, 23
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PU_BODY:                        # 992
    move 0x84800000, 0, 0
      frames 13, 14, 40
      attack 26, 1, 20, 0, 0, 0x60008, 5, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 1, 0x20003, 9
    at_voice 7, 2
    at_effect 9, 0, 9
    at_sound 11, sd_motion4e_44
    at_end

move_TA_PU_BODY_03:                     # 993
    move 0x84800000, 0, 0
      frames 15, 17, 44
      attack 26, 1, 20, 0, 0, 0x60008, 5, 1, 24
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 1, 0x20003, 9
    at_effect 9, 0, 9
    at_voice 10, 1
    at_sound 13, sd_motion4e_44
    at_end

move_TA_PU_TKO_00:                      # 994
    move 0x85800000, 0, 0
      frames 15, 16, 40
      attack 3, 1, 15, 16384, 0, 0x10011, 0, 0, 23
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 13, sd_motion4e_44
    at_end

move_TA_PU_TKO_01:                      # 995
    move 0x85800000, 0x7F, 0
      frames 11, 12, 30
      attack 3, 1, 10, 0, 0, 1, 0, 0, 16, 11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 6
    at_hand 1, 1, 1, 6
    at_sound 9, sd_motion4e_44
    at_end

move_TA_PU_TKO_02:                      # 996
    move 0x81800000, 0, 0
      frames 10, 11, 34
      attack 27, 0, 24, 0, 0, 0x10020017, 5, 1, 20
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 2, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_TA_PU_USKI:                        # 997
    move 0x84800400, 0, 0
      frames 14, 17, 40
      attack 14, 0, 25, 32768, -0x4000, 0x402000E, 0, 0, 20
      blow_kind 0x80440000
      events
    at_trail 9, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 0
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_TA_RENTA_KICK:                     # 998
    move 0x8D800000, 0, 0
      frames 18, 29, 60
      attack 38, 3, 50, 0, 0, 0xA0017, 5
      events
    at_effect 8, 0x30003, 9
    at_voice 15, 1
    at_sound 16, sd_kaiten1_22
    at_sound 34, sd_Khit6_22
    at_end

move_TA_REN_MKI_HKI:                    # 999
    move 0x8D800000, 0, 0
      frames 19, 23, 60
      attack 15, 7, 30, 32768, 0x38E3, 0x402000E
      blow_kind 0x440000
      events
    at_voice 14, 1
    at_sound 20, sd_kaiten1_22
    at_end

move_TA_REN_PU01:                       # 1000
    move 0x81800000, 0, 0
      frames 15, 16, 24
      attack 5, 0, 22, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_end

move_TA_REN_PU02:                       # 1001
    move 0x81800000, 0, 0
      frames 16, 18, 40
      attack 5, 1, 40, 0, 0, 0x20014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_end

move_TA_REN_UPPER:                      # 1002
    move 0x81800000, 0, 0
      frames 15, 17, 40
      attack 5, 1, 40, 0, 0, 0x20014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_end

move_TA_ROBO_PU00:                      # 1003
    move 0x84800400, 0, 0
      frames 16, 19, 40
      attack 26, 1, 15, 36864, 0, 0x15, 9, 0, 18
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 10, 0x20, 9
    at_voice 12, 0
    at_sound 14, sd_motion4e_44
    at_flip_mirror 36
    at_end

move_TA_ROBO_PU01:                      # 1004
    move 0x85800000, 0, 0
      frames 13, 16, 44
      attack 27, 1, 12, 32768, 0, 0x15, 9, 0, 20
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 1, 0x20, 9
    at_voice 10, 1
    at_sound 12, sd_motion4e_44
    at_end

move_TA_ROBO_PU02:                      # 1005
    move 0x85800400, 0, 0
      frames 15, 18, 44
      attack 26, 1, 14, 16384, 0, 0x15, 9
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 1, 0x20, 9
    at_voice 10, 0
    at_sound 12, sd_motion4e_44
    at_flip_mirror 36
    at_end

move_TA_ROLL_FJ_R2:                     # 1006
    move 0x8F000000, 0x7F, 0
      frames 1, 2, 55
      jump 0, 8, 46, 46, 0.8, 0.0, 1.0
      events
    at_effect 8, 0x30003, 9
    at_sound 8, sd_kaiten1_22
    at_status 21, 25
    at_no_status 33, 25
    at_sound 46, sd_Khit6_22
    at_end

move_TA_ROLL_NERI:                      # 1007
    move 0x8C800000, 0, 0
      frames 26, 31, 60
      attack 14, 1, 25, 0, 0, 0x20006, 10
      blow_kind 0x80440000
      events
    at_effect 6, 0x10003, 9
    at_voice 20, 0
    at_sound 24, sd_kaiten1_22
    at_end

move_TA_ROT_R:                          # 1008
    move 0x86000000, 0, 0
      frames 1, 4, 15
      stop

move_TA_RPU00:                          # 1009
    move 0x86800000, 0, 0
      frames 11, 12, 22
      attack 5, 0, 12, 0, -0x8000, 0x4000000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_RPU_12RU:                       # 1010
    move 0x84800000, 0, 0
      frames 17, 18, 44
      attack 5, 0, 24, 0, 0, 0x400002B
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_TA_SAN_KI:                         # 1011
    move 0x84800000, 0, 0
      frames 15, 17, 42
      attack 15, 7, 30, 0, 0, 0x4020001
      cancel 14, 6, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_SAN_KI_L:                       # 1012
    move 0x84800000, 0, 0
      frames 15, 17, 42
      attack 15, 7, 30, 0, 0, 0x4020001
      cancel 13, 6, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_SAN_PUKI:                       # 1013
    move 0x84800000, 0, 0
      frames 15, 16, 42
      attack 15, 7, 16, 0, 0, 0x4020001, 0, 0, 20
      cancel 13, 8, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_SASO_KI:                        # 1014
    move 0x85800000, 0, 0
      frames 15, 16, 45
      attack 15, 1, 18, 0, 0, 0x2001B, 10
      events
    at_effect 1, 0x10003, 9
    at_voice 10, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_SBA_TATE:                       # 1015
    move 0x84800000, 0, 0, 0x20000000
      frames 27, 30, 70
      attack 43, 1, 60, 0, 0, 0x820019
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 5, 1, 18
    at_voice 21, 0
    at_sound 23, sd_kaiten1_22
    at_no_state 38, 2
    at_turning 40, 1
    at_weapon 60, 0, 18
    at_end

move_TA_SBA_TUKI:                       # 1016
    move 0x84800000, 0, 0, 0x20000000
      frames 30, 33, 65
      attack 43, 1, 120, 0, 0, 0x820019
      damage_by_distance 50, 1.5, 1.95, 0, 0.0
      choice 1, 34, M_TA_SBA_TUKI_H
      blow_kind 0x80A00000
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 33, 2
    at_turning 40, 1
    at_weapon 60, 0, 18
    at_end

move_TA_SBA_TUKI_H:                     # 1017
    move 0x84000000, 0x7F, 0, 0x20000000
      frames 1, 10, 60
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_no_state 10, 2
    at_weapon 50, 0, 18
    at_end

move_TA_SBA_UPPER_C:                    # 1018
    move 0x84800000, 0, 0
      frames 18, 20, 46
      attack 5, 1, 19, 0, 0, 0x4000A, 4
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 16, sd_motion4e_44
    at_hand 30, 0, 2, 40
    at_hand 30, 1, 2, 40
    at_end

move_TA_SBA_YOKO:                       # 1019
    move 0x84800000, 0, 0, 0x20000000
      frames 28, 30, 75
      attack 43, 1, 60, 0, 0, 0x820019
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_kaiten1_22
    at_no_state 38, 2
    at_turning 40, 1
    at_weapon 70, 0, 18
    at_end

move_TA_SB_NAGE_WA:                     # 1020
    move 0x87002400, 0, 0
      frames 20, 200, 200
      throw 80, M_TA_SB_YARARE_WA, -0x1555, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 10, sd_kaiten1_22
    at_voice 10, 5
    at_flip_mirror 100
    at_end

move_TA_SB_YARARE_WA:                   # 1021
    move 0x87021000, 0, 4
      frames 1, 175, 175
      lands_at 104, 0x31C7
      events
    at_face 1, 1
    at_effect 62, 0x30003, 9
    at_sound 72, sd_kaiten1_22
    at_effect 80, 0, 9
    at_sound 104, sd_Khit1_22
    at_sound 104, sd_cannon02_16
    at_effect 104, 5, 9
    at_part_effect 105, 1
    at_sound 112, sd_submission01_22
    at_sound 112, sd_Khit1_22
    at_sound 183, sd_Down05_16
    at_state 183, 23
    at_end

move_TA_SIDE_KI_PU:                     # 1022
    move 0x84800000, 0x7F, 0
      frames 19, 20, 44
      attack 6, 0, 16, 32768, 0, 0x4000000, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_motion4e_44
    at_end

move_TA_SIDE_KI_PU01:                   # 1023
    move 0x84800000, 0, 0
      frames 16, 18, 40
      attack 5, 0, 15, 32768, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 15, sd_motion4e_44
    at_voice 15, 1
    at_end

move_TA_SKI_00:                         # 1024
    move 0x84800000, 0, 0, 0x8000
      frames 18, 23, 46
      attack 10, 7, 40, 32768, 0x4000, 0x3000E
      damage_by_distance 20, 2.2, 1.4, 0, 0.0
      blow_kind 0x2000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 13, 0x10003, 9
    at_end

move_TA_SKI_FAST_00:                    # 1025
    move 0x84800000, 0, 0, 0x20000000
      frames 15, 20, 60
      attack 15, 7, 35, 0, 0x38E3, 0xB000E, 0, 0, 24
      blow_kind 0x2000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 11, 2
    at_sound 13, sd_Sonic03_16
    at_no_state 40, 2
    at_end

move_TA_SKI_FAST_01:                    # 1026
    move 0x84800000, 0, 0, 0x20000800
      frames 16, 21, 59
      attack 15, 7, 25, 32768, 0x38E3, 0x3000E
      blow_kind 0x2000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 13, 1
    at_sound 15, sd_Sonic03_16
    at_no_state 28, 2
    at_end

move_TA_SKI_FAST_02:                    # 1027
    move 0x84800000, 0, 0, 0x20000800
      frames 16, 22, 66
      attack 15, 7, 25, 32768, 0x38E3, 0x3000E
      blow_kind 0x2000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 1
    at_sound 15, sd_Sonic03_16
    at_no_state 23, 2
    at_end

move_TA_SKI_HI2_DK:                     # 1028
    move 0x84800400, 0, 0
      frames 16, 19, 54
      attack 14, 7, 33, 0, 0x2AAA, 0xB000E
      unused23 6, 63
      blow_kind 0x80440000
      events
    at_trail 12, 5, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 12, 7, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_TA_SKI_HIGH:                       # 1029
    move 0x85800000, 0, 0
      frames 14, 18, 48
      attack 10, 7, 32, 0, 0, 0x2000A
      blow_kind 0x440000
      events
    at_voice 10, 0
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_SKI_HI_BM2:                     # 1030
    move 0x85800000, 0, 0
      frames 18, 20, 40
      attack 15, 7, 26, 0, 0, 0xA0017, 5, 1
      blow_kind 0x2000
      events
    at_effect 11, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_TA_SKI_HI_DK:                      # 1031
    move 0x84800400, 0, 0
      frames 17, 21, 47
      attack 14, 7, 20, 0, 0x2AAA, 0x1000E
      blow_kind 0x80440000
      events
    at_voice 11, 0
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_TA_SKI_MID:                        # 1032
    move 0x85800000, 0, 0
      frames 14, 18, 48
      attack 15, 1, 24, 0, 0, 4, 0, 0, 23
      blow_kind 0x28000
      events
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_SKI_MID_BM:                     # 1033
    move 0x85800000, 0, 0
      frames 14, 18, 48
      attack 15, 1, 24, 0, 0, 4, 0, 0, 22, 24
      blow_kind 0x28000
      events
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_SKI_MID_BM2:                    # 1034
    move 0x85800000, 0, 0
      frames 18, 20, 40
      attack 15, 1, 24, 0, 0, 0x20018, 5, 1
      blow_kind 0x28000
      events
    at_effect 11, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_end

move_TA_SKI_MID_DK:                     # 1035
    move 0x84800000, 0, 0
      frames 14, 16, 44
      attack 15, 1, 24, 16384, -0x2AAB, 4
      blow_kind 0x28000
      events
    at_effect 11, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_TA_SKI_URA:                        # 1036
    move 0x84800400, 0x7F, 0, 0x8000
      frames 25, 28, 55
      attack 9, 7, 50, 32768, -0x4000, 0x402000E
      damage_by_distance 30, 2.2, 1.4, 0, 0.0
      blow_kind 0x80002000
      events
    at_trail 1, 5, 255, 32, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 6, sd_Sonic03_16
    at_flip_mirror 8
    at_end

move_TA_SKI_URA_L:                      # 1037
    move 0x84800400, 0x7F, 0, 0x800
      frames 18, 22, 47
      attack 9, 7, 30, 32768, -0x4000, 0x40A000E, 0, 0, 30
      blow_kind 0x80002000
      events
    at_trail 1, 5, 255, 28, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 2
    at_sound 16, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_TA_SKI_URA_MIR:                    # 1038
    move 0x84800000, 0x7F, 0, 0x8000
      frames 25, 28, 60
      attack 10, 7, 50, 32768, 0x4000, 0x3000E
      damage_by_distance 30, 2.2, 1.4, 0, 0.0
      blow_kind 0x2000
      events
    at_sound 6, sd_Sonic03_16
    at_effect 19, 0x10003, 9
    at_end

move_TA_SPU_DK2:                        # 1039
    move 0x85800000, 0, 0
      frames 19, 21, 46
      attack 5, 1, 15, 32768, 0, 0x10004, 0, 0, 26
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 0
    at_sound 17, sd_motion4e_44
    at_end

move_TA_SPU_DK2_02:                     # 1040
    move 0x85800000, 0, 0
      frames 23, 27, 50
      attack 5, 1, 28, 32768, -0x4000, 0xA001C, 11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_end

move_TA_SPU_DK2_03:                     # 1041
    move 0x85800000, 0, 0
      frames 16, 17, 46
      attack 5, 1, 15, 32768, 0, 0x20000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 12, 0
    at_sound 14, sd_motion4e_44
    at_end

move_TA_SUSO_DKKI:                      # 1042
    move 0x8C880000, 0, 0
      frames 17, 21, 50
      attack 9, 3, 35, 0, 0, 0x20014, 6
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 14
    at_hand 1, 1, 1, 14
    at_status 1, 3
    at_trail 6, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 6, sd_kaiten1_22
    at_voice 7, 1
    at_sound 8, sd_kaiten1_22
    at_no_status 8, 3
    at_hand 30, 0, 1, 44
    at_hand 30, 1, 1, 44
    at_sound 32, sd_punchD_2_22
    at_end

move_TA_SUSO_KI:                        # 1043
    move 0x8C880000, 0, 0
      frames 14, 17, 50
      attack 9, 3, 30, 0, 0, 0x30001, 0, 0, 18
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 14
    at_hand 1, 1, 1, 14
    at_effect 6, 0x20003, 9
    at_voice 7, 1
    at_trail 10, 5, 255, 13, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_sound 14, sd_kaiten1_22
    at_hand 26, 0, 0, 44
    at_hand 26, 1, 0, 44
    at_sound 28, sd_Khit6_22
    at_sound 35, sd_Khit6_22
    at_end

# Also TA_SYORYU_HNY_T (2610).
move_TA_SYORYU_HNY:                     # 1044
    move 0x8D800000, 0, 0
      frames 22, 25, 58
      attack 26, 1, 35, 8192, 0, 0xA0014, 6, 5
      blow_kind 0x80A00000
      cancel 20, 20, 10
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 16, sd_motion4e_44
    at_voice 20, 3
    at_end

move_TA_S_DOWN_B:                       # 1045
    move 0x8C020000, 0, 4, 1
      jump 0, 2, 40, 40, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_end

move_TA_TURN_LPU:                       # 1046
    move 0x81800000, 0, 0, 0x20000000
      frames 39, 40, 76
      attack 27, 1, 80, 32768, 0, 0xA0017, 5, 1
      damage_by_distance 40, 2.4, 1.4, 0, 0.0
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_effect 20, 0x40003, 9
    at_sound 37, sd_motion4e_44
    at_no_state 45, 2
    at_end

move_TA_TURN_LPU_BM:                    # 1047
    move 0x81800000, 0, 0
      frames 30, 32, 60
      attack 27, 1, 60, 32768, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 34, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 28, sd_motion4e_44
    at_end

move_TA_TURN_LPU_LOW:                   # 1048
    move 0x81800000, 0, 0, 0x20000000
      frames 39, 40, 76
      attack 27, 2, 45, 32768, 0, 0x20019
      damage_by_distance 20, 2.4, 1.4, 0, 0.0
      blow_kind 0x100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_effect 20, 0x40003, 9
    at_sound 37, sd_motion4e_44
    at_no_state 46, 2
    at_end

move_TA_TUUTEN_PU:                      # 1049
    move 0x85800000, 0, 0
      frames 17, 20, 50
      attack 5, 1, 24, 0, 0, 0x20014, 6, 5, 27
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 2
    at_no_status 13, 3
    at_sound 15, sd_motion4e_44
    at_end

move_TA_UPPER:                          # 1050
    move 0x84800000, 0, 0
      frames 15, 18, 43
      attack 5, 1, 12, 0, 0, 0x4000A, 1, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 3
    at_sound 13, sd_motion4e_44
    at_end

move_TA_UPPER_HEI1:                     # 1051
    move 0x84800000, 0, 0
      frames 15, 18, 41
      attack 5, 1, 12, 0, 0, 0x4000A, 1, 0, 19
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 9, 0
    at_sound 11, sd_motion4e_44
    at_effect 20, 0x20, 9
    at_end

move_TA_UPPER_HEI2:                     # 1052
    move 0x85800000, 0, 0
      frames 19, 22, 45
      attack 6, 1, 16, 0, 0, 0x6000A, 1, 0, 18
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 16, 1
    at_sound 18, sd_motion4e_44
    at_effect 24, 0x20, 9
    at_end

# Also TA_UPPER_HIP_EP (2999).
move_TA_UPPER_HIP:                      # 1053
    move 0x8C800000, 0, 0
      frames 22, 24, 62
      attack 34, 1, 24, 0, 0, 0x6000B, 1
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 2, 2
    at_sound 14, sd_motion4e_44
    at_end

# Also TA_UPPER_HNY_T (2611).
move_TA_UPPER_HNY:                      # 1054
    move 0x85800000, 0, 0
      frames 15, 18, 45
      attack 26, 1, 22, 0, 0, 0x20014, 6, 5, 23
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 3
    at_sound 10, sd_motion4e_44
    at_no_status 13, 3
    at_end

move_TA_UPPER_JAP:                      # 1055
    move 0x84800000, 0, 0
      frames 14, 16, 42
      attack 5, 1, 27, 0, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_TA_UPPER_TKO:                      # 1056
    move 0x84800000, 0, 0
      frames 15, 18, 48
      attack 5, 1, 22, 0, 0, 0x20014, 6, 5, 26
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 1
    at_sound 13, sd_motion4e_44
    at_no_status 13, 3
    at_end

move_TA_UP_KICK:                        # 1057
    move 0x84800000, 0, 0
      frames 16, 20, 50
      attack 15, 1, 28, 0, 0, 0x10020014, 6, 5
      blow_kind 0x48000
      events
    at_trail 10, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 12, 0
    at_sound 14, sd_kaiten1_22
    at_end

move_TA_UP_KICK02:                      # 1058
    move 0x84800000, 0, 0
      frames 15, 18, 50
      attack 15, 1, 30, 0, 0, 0x10020014, 6, 5
      blow_kind 0x440000
      events
    at_trail 8, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 11, 2
    at_sound 13, sd_kaiten1_22
    at_end

move_TA_USKI_00:                        # 1059
    move 0x84800400, 0, 0
      frames 16, 19, 50
      attack 14, 7, 20, 32768, -0x4000, 0x402000E, 0, 0, 28
      blow_kind 0x80440000
      events
    at_trail 9, 5, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 14, 0
    at_sound 15, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_TEKITOU_N:                         # 1060
    move 0x85002800, 0, 0
      frames 10, 60, 70
      throw 50, M_TEKITOU_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 74, sd_motion4e_44
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_end

move_TEKITOU_Y:                         # 1061
    move 0x85021000, 0, 4
      lands_at 48
      events
    at_face 1, 1
    at_sound 48, sd_Down05_16
    at_effect 48, 5, 9
    at_end

move_TEK_TFK_352:                       # 1062
    move 0x85800000, 0, 0
      frames 23, 25, 46
      attack 14, 7, 30, 0, 0, 0x4020001
      blow_kind 0x80440000
      events
    at_turning 13, 0
    at_sound 17, sd_kaiten1_22
    at_effect 17, 0x20003, 9
    at_end

move_TEK_TFK_392_01:                    # 1063
    move 0x8C800000, 0, 0x7F
      frames 24, 26, 65535
      attack 10, 7, 10, 0, 0, 0x4000001
      next_move M_TEK_TFK_392_02
      blow_kind 0x440000
      events
    at_sound 20, sd_kaiten1_22
    at_effect 22, 0x30003, 9
    at_end

move_TEK_TFK_392_02:                    # 1064
    move 0x8C800000, 0x7F, 0x7F
      frames 4, 6, 65535
      attack 9, 7, 10, 0, 0, 0x10001
      next_move M_TEK_TFK_392_03
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 1, sd_kaiten1_22
    at_end

move_TEK_TFK_392_03:                    # 1065
    move 0x8C800400, 0x7F, 0, 0x20000000
      frames 5, 9, 28
      attack 10, 7, 10, 32768, 0, 0x4020001
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 2, sd_kaiten1_22
    at_no_state 15, 2
    at_flip_mirror 15
    at_end

move_TEK_TFK_393_01:                    # 1066
    move 0x8D800400, 0, 0
      frames 13, 15, 36
      attack 10, 3, 16, 0, 0, 0x25
      blow_kind 0x440000
      events
    at_sound 8, sd_kaiten1_22
    at_effect 9, 0x10003, 9
    at_flip_mirror 20
    at_sound 30, sd_Khit6_22
    at_end

move_TEK_TFK_393_02:                    # 1067
    move 0x8C800000, 0x7F, 0x7F
      frames 4, 7, 65535
      attack 10, 3, 16, 32768, 0, 0x20025
      next_move M_TEK_TFK_393_03
      events
    at_sound 1, sd_kaiten1_22
    at_sound 5, sd_kaiten1_22
    at_end

move_TEK_TFK_393_03:                    # 1068
    move 0x8C800400, 0x7F, 0
      frames 2, 4, 44
      attack 9, 3, 16, 32768, 0, 0x20025
      events
    at_hand 1, 1, 0, 17
    at_sound 22, sd_Khit6_22
    at_flip_mirror 25
    at_hand 28, 1, 1, 43
    at_end

move_TEK_TFK_WKI:                       # 1069
    move 0x94800000, 0, 0x80
      frames 21, 22, 54
      attack 15, 2, 25, 32768, 0, 0x30003
      blow_kind 0x10000
      events
    at_hand 5, 1, 0, 15
    at_effect 13, 0x10003, 9
    at_sound 16, sd_kaiten1_22
    at_hand 35, 1, 1, 45
    at_end

move_TENAG_N:                           # 1070
    move 0x85002000, 0, 0
      frames 6, 90, 90
      throw 0, M_TENAG_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 6
    at_turn 20, -0x4000
    at_sound 28, sd_kaiten1_22
    at_state 52, 23
    at_hand 70, 0, 1, 82
    at_hand 70, 1, 1, 82
    at_end

move_TENAG_Y:                           # 1071
    move 0x87001800, 0, 0
      frames 6, 54, 118
      mash 61, 103, 699, 31
      lands_at 50, -0x4000
      events
    at_face 1, 1
    at_face 40, 0
    at_state 52, 23
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 40
    at_state 53, 23
    at_wall_hit 82, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_TEST_PAR_L:                        # 1072
    move 0x85000000, 0, 0
      frames 1, 10, 30
      stop

move_TEST_PAR_R:                        # 1073
    move 0x85000000, 0, 0
      frames 1, 10, 30
      stop

move_TETSUZAN:                          # 1074
    move 0x85800000, 0, 0, 0x20000000
      frames 13, 14, 52
      attack 42, 1, 65, 32768, 0, 0xE000F, 5, 21, 28
      damage_by_distance 25, 0.6, 1.55, 35, 1.15
      unused23 16, 63
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 13
    at_sound 11, sd_Bigswing2_16
    at_no_status 13, 3
    at_no_state 34, 2
    at_end

move_TETSUZAN_B:                        # 1075
    move 0x85800000, 0, 0, 0x20000000
      frames 13, 14, 56
      attack 42, 1, 45, 32768, 0, 0x1006000F, 5, 21, 23
      damage_by_distance 25, 0.6, 1.45, 32, 1.0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 0
    at_sound 11, sd_motion4e_44
    at_no_state 34, 2
    at_end

move_THFB_N:                            # 1076
    move 0x85002C00, 0, 0
      frames 6, 80, 81
      throw 0, M_RAX_FRI_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 5
    at_sound 38, sd_motion4e_44
    at_state 40, 23
    at_flip_mirror 70
    at_hand 71, 0, 1, 93
    at_hand 71, 1, 1, 93
    at_end

move_THFB_Y:                            # 1077
    move 0x85001000, 0, 0x7F
      frames 6, 40, 65535
      lands_at 54, -0x8000, 1
      events
    at_face 1, 1
    at_face 40, 0
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_end

move_THFL_1:                            # 1078
    move 0x85002000, 0, 0
      frames 6, 70, 72
      throw 0, M_THFL_1Y2, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 6
    at_sound 42, sd_motion4e_44
    at_state 52, 23
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_THFL_1Y:                           # 1079
    move 0x87001800, 0, 0x7F
      frames 6, 59, 65535
      lands_at 54, -0x4000, 1
      events
    at_face 1, 1
    at_face 40, 0
    at_state 52, 23
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 40
    at_end

move_TIGERS_N:                          # 1080
    move 0x87002000, 0, 0
      frames 10, 224, 224
      throw 65, M_TIGERS_Y, -0x8000, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 85, sd_kaiten1_22
    at_hand 197, 0, 1, 220
    at_hand 197, 1, 1, 220
    at_end

move_TIGERS_Y:                          # 1083
    move 0x85021000, 0, 4
      lands_at 97
      events
    at_face 1, 1
    at_sound 97, sd_Down05_16
    at_effect 97, 5, 9
    at_end

move_TIGERS_SY_N:                       # 1081
    move 0x87002000, 0, 0
      frames 10, 219, 219
      throw 70, M_TIGERS_SY_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 85, sd_motion4e_44
    at_hand 110, 0, 1, 132
    at_hand 110, 1, 1, 132
    at_end

move_TIGERS_SY_Y:                       # 1082
    move 0x85021000, 0x80, 4
      lands_at 97
      events
    at_face 1, 1
    at_sound 97, sd_Down05_16
    at_effect 97, 5, 9
    at_end

move_TKI_SKI:                           # 1084
    move 0x84800400, 0, 0
      frames 18, 20, 48
      attack 10, 1, 23, 32768, 0, 0x20011
      blow_kind 0x28000
      events
    at_effect 13, 0x10003, 9
    at_sound 15, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_TOE_KI_KI:                         # 1085
    move 0x84800000, 0x7F, 0
      frames 16, 19, 46
      attack 15, 7, 16, 0, -0x71D, 0x4020001, 0, 0, 16
      blow_kind 0x440000
      events
    at_sound 14, sd_kaiten1_22
    at_end

move_TOE_KI_SASO_KI:                    # 1086
    move 0x84800000, 0x7F, 0
      frames 25, 26, 55
      attack 15, 1, 15, 0, 0, 0x20004
      events
    at_effect 1, 0x10003, 9
    at_voice 15, 0
    at_sound 20, sd_kaiten1_22
    at_end

move_TOE_SUSO_KI:                       # 1087
    move 0x8C880000, 0, 0
      frames 22, 26, 64
      attack 9, 3, 20, 0, 0, 0x20014, 6
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 14
    at_hand 1, 1, 1, 14
    at_sound 20, sd_kaiten1_22
    at_voice 21, 1
    at_trail 20, 5, 255, 10, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 22, sd_kaiten1_22
    at_effect 22, 0x20003, 9
    at_hand 40, 0, 1, 44
    at_hand 40, 1, 1, 44
    at_sound 44, sd_Khit6_22
    at_end

move_TOMOENA_N:                         # 1088
    move 0x87002000, 0, 0
      frames 10, 74, 74
      throw 50, M_TOMOENA_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 30, 0, 1, 44
    at_hand 30, 1, 1, 44
    at_state 41, 23
    at_end

move_TOMOENA_Y:                         # 1089
    move 0x87021800, 0, 4
      lands_at 59, -0x8000
      break_fall 55, 1, 999, 45
      events
    at_face 1, 1
    at_sound 37, sd_kaiten1_22
    at_state 41, 23
    at_wall_hit 41, 1, M_DMY_TA_DOWN_B, 55
    at_wall_hit 56, 0, M_DMY_TA_DOWN_B, 0
    at_sound 59, sd_Down05_16
    at_effect 59, 5, 9
    at_end

move_TOMOE_01_N:                        # 1090
    move 0x87002000, 0, 0
      frames 20, 28, 87
      throw 20, M_TOMOE_01_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 10, sd_kaiten1_22
    at_sound 30, sd_kaiten1_22
    at_state 31, 23
    at_end

move_TOMOE_01_SK_N:                     # 1091
    move 0x85001000, 0x7F, 0
      frames 1, 63, 63
      lands_at 40
      stop

move_TOMOE_01_SK_Y:                     # 1092
    move 0x87002000, 0x7F, 0
      frames 1, 63, 63
      throw 0, 17475, 0x31C7, 0, 10
      unused15 10
      events
    at_face 1, 0
    at_voice 10, 4
    at_end

move_TOMOE_01_Y:                        # 1093
    move 0x8F021800, 0, 4
      lands_at 120, -0x8000
      jump 0, 1, 1, 120, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_effect 29, 0x30003, 9
    at_push 30, 0x7FF8, 0.015, 42.0
    at_state 31, 23
    at_wall_hit 31, 1, M_DMY_TA_DOWN_B, 40
    at_effect 39, 0, 9
    at_wall_hit 100, 0, M_DMY_TA_DOWN_B, 0
    at_sound 120, sd_Down05_16
    at_effect 120, 5, 9
    at_end

move_TOM_FB_N:                          # 1094
    move 0x85002000, 0, 0
      frames 10, 117, 133
      throw 8, M_TOM_FB_Y, 0, 0, 10
      answer M_TOM_FB_SK_Y, 15, 10, 0x40003000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 20, 3
    at_sound 65, sd_motion4e_44
    at_voice 80, 3
    at_sound 110, sd_motion4e_44
    at_hand 134, 0, 1, 156
    at_hand 134, 1, 1, 156
    at_end

move_TOM_FB_Y:                          # 1097
    move 0x85021000, 0, 4
      lands_at 116
      events
    at_face 1, 1
    at_trail 50, 4, 255, 75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 50, 5, 255, 75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 50, 6, 255, 75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 50, 7, 255, 75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hurt 79, 23
    at_sound 79, sd_Down05_16
    at_shake 79, 0.08
    at_effect 79, 5, 9
    at_effect 80, 0, 9
    at_sound 116, sd_Down05_16
    at_effect 116, 5, 9
    at_end

move_TOM_FB_SK_N:                       # 1095
    move 0x85001000, 0x7F, 0
      frames 1, 80, 80
      lands_at 40
      events
    at_voice 1, 21
    at_state 36, 23
    at_end

move_TOM_FB_SK_Y:                       # 1096
    move 0x87002800, 4, 0
      frames 1, 80, 80
      throw 0, 17479, -0x8000, 0, 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_voice 10, 20
    at_state 36, 23
    at_end

move_TOM_NAGE2_N:                       # 1098
    move 0x85002000, 0, 0
      frames 10, 101, 115
      throw 25, M_TOM_NAGE2_Y, 0, 0, 10
      answer M_TOM_FB_SK_Y, 15, 10, 0x40004000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 45, 3
    at_sound 56, sd_kaiten1_22
    at_sound 88, sd_motion4e_44
    at_hand 100, 0, 1, 115
    at_hand 100, 1, 1, 115
    at_end

move_TOM_NAGE2_Y:                       # 1099
    move 0x84021000, 0, 4
      lands_at 100
      events
    at_face 1, 1
    at_trail 60, 4, 255, 43, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 60, 5, 255, 43, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 60, 6, 255, 43, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 60, 7, 255, 43, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 100, sd_Down05_16
    at_effect 100, 5, 9
    at_end

move_TOM_NAGE_N:                        # 1100
    move 0x85002800, 0, 0
      frames 10, 87, 99
      throw 15, M_TOM_NAGE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 74, sd_motion4e_44
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_end

move_TOM_NAGE_Y:                        # 1101
    move 0x85021000, 0, 4
      lands_at 82
      events
    at_face 1, 1
    at_trail 65, 4, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 65, 5, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 82, sd_Down05_16
    at_effect 82, 5, 9
    at_end

move_TOM_NSTART:                        # 1102
    move 0x84800200, 0, 0
      frames 22, 23, 49
      attack 26, 9, 0, 32768, 0, 7
      leap -0.5, 0.0, 0.9, 15, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# No number leads here. The first of three moves between TOM_NSTART and TOU_SJU_PU_01 that hold frames
# and nothing else: 24 frames.
unused_after_TOM_NSTART:
    move 0x84000000, 0, 0
      frames 1, 7, 24
      events
    at_end

# No number leads here. The same 24 frames, with 1 in the fourth word of the head.
unused_after_TOM_NSTART_2:
    move 0x84000000, 0, 0, 1
      frames 1, 7, 24
      stop

# No number leads here. 30 frames, with 1 in the fourth word of the head.
unused_after_TOM_NSTART_3:
    move 0x85000000, 0, 0, 1
      frames 1, 7, 30
      events
    at_end

move_TOU_SJU_PU_01:                     # 1103
    move 0x8C880000, 0, 0
      frames 27, 28, 55
      attack 5, 3, 20, 32768, 0, 0x20011
      jump 0, 1, 10, 17, 1.13, 0.0, 1.0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 21, sd_motion4e_44
    at_end

move_TOU_TA_KI_LOW:                     # 1104
    move 0x84800400, 0, 0
      frames 15, 17, 44
      attack 14, 1, 24, 32768, 0, 0x100023
      blow_kind 0x80028000
      events
    at_effect 10, 0x20003, 9
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_TOU_TA_PU_01_SY:                   # 1105
    move 0x85800800, 0x80, 0
      frames 11, 12, 24
      attack 5, 0, 12, 32768, -0x8000, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_TOU_TBP_012_01:                    # 1106
    move 0x86800000, 0, 0x7F
      frames 6, 7, 65535
      attack 6, 0, 12, 0, -0x8000, 0x10000
      blow_kind 0xA00000
      next_move M_TOU_TBP_012_02
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 4, sd_motion4e_44
    at_end

move_TOU_TBP_012_02:                    # 1107
    move 0x86800C00, 0x7F, 0
      frames 7, 8, 30
      attack 5, 0, 12, 0, -0x8000, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 4, sd_motion4e_44
    at_flip_mirror 10
    at_end

move_TOU_TFE_012_VF3:                   # 1108
    move 0x84800000, 0, 0
      frames 11, 13, 34
      attack 22, 1, 15, 0, 0, 0x110011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_TOU_TFE_012_VF3_02:                # 1109
    move 0x8C800000, 0, 0
      frames 27, 29, 54
      attack 5, 1, 19, 0, 0, 0x20024
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 5, 0
    at_turning 13, 0
    at_sound 24, sd_kaiten1_22
    at_end

move_TOU_TFK_222:                       # 1112
    move 0x84800400, 0, 0
      frames 27, 32, 74
      attack 9, 2, 25, 32768, -0x2000, 0x4020003
      blow_kind 0x80001000
      events
    at_voice 5, 1
    at_sound 6, sd_kaiten1_22
    at_effect 12, 0x10003, 9
    at_effect 20, 0x20003, 9
    at_flip_mirror 53
    at_end

move_TOU_TP_241:                        # 1113
    move 0x86800400, 0x7F, 0, 1
      frames 26, 33, 56
      attack 6, 0, 30, 0, 0, 0x4020000
      turned 0x4000
      blow_kind 0xA00000
      events
    at_turn_flag 1, 31
    at_sound 26, sd_kaiten1_22
    at_flip_mirror 35
    at_end

move_TOU_TP_561:                        # 1115
    move 0x84800000, 0, 0, 0x20000000
      frames 20, 25, 52
      attack 10, 7, 30, 32768, -0x4000, 0x402000E
      blow_kind 0x440000
      events
    at_sound 4, sd_Sonic03_16
    at_effect 8, 0x10003, 9
    at_no_state 30, 2
    at_end

move_TOU_TP_D_NA:                       # 1116
    move 0x87002800, 0, 0
      frames 14, 70, 70
      throw 10, M_TOU_TP_D_YA, -0x8000, 0, 10
      answer M_TOU_TP_D_SK_YA, 15, 15, 0x1000
      events
    at_voice 10, 4
    at_end

move_TOU_TP_D_SK_NA:                    # 1117
    move 0x86001000, 0x7F, 0
      frames 1, 58, 59
      lands_at 1, -0x8000
      events
    at_end

move_TOU_TP_D_SK_YA:                    # 1118
    move 0x84002400, 0x7F, 0
      frames 1, 58, 59
      throw 0, 17501, 0, 0, 10
      unused15 10
      events
    at_face 1, 0
    at_voice 10, 4
    at_flip_mirror 10
    at_state 45, 23
    at_end

move_TOU_TP_D_YA:                       # 1119
    move 0x85021000, 0, 4
      lands_at 69
      events
    at_face 1, 1
    at_hurt 15, 15
    at_sound 15, sd_Khit1_22
    at_part_effect 16, 3
    at_hurt 24, 15
    at_sound 24, sd_Khit1_22
    at_part_effect 25, 3
    at_hurt 39, 30
    at_sound 39, sd_Khit1_22
    at_part_effect 40, 3
    at_state 45, 23
    at_wall_hit 50, 1, M_DMY_TA_DOWN_B, 15
    at_effect 52, 0x30003, 9
    at_effect 58, 0, 9
    at_wall_hit 62, 0, M_DMY_TA_DOWN_B, 0
    at_sound 69, sd_Down05_16
    at_effect 69, 5, 9
    at_end

move_TO_GU_SY_TA:                       # 1120
    move 0x20040000, 0x83, 3
      next_move M_TO_GU_TA
      stop

move_TO_GU_TA:                          # 1121
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_TO_GU_TA_EN:                       # 1122
    move 0x20000000, 3, 0
      stop

move_TO_GU_TA_ST:                       # 1123
    move 0x40040000, 0, 3
      next_move M_TO_GU_TA
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TO_GU_TA_SY:                       # 1124
    move 0x30040000, 3, 0x83
      next_move M_D_GU_SY
      stop

move_TO_SY_TA:                          # 1125
    move 0x20000000, 0x80, 0
      stop

move_TO_SY_TA_WALKBS:                   # 1126
    move 0x44300000, 0x80, 0
      stop

move_TO_SY_TA_WALKFS:                   # 1127
    move 0x44200000, 0x80, 0
      stop

move_TO_TA_B_00:                        # 1128
    move 0x24000000, 0, 0
      frames 1, 16, 16
      stop

move_TO_TA_B_01:                        # 1129
    move 0x24000000, 0, 0
      frames 1, 16, 16
      frames 1, 20, 20
      stop

move_TO_TA_F_00:                        # 1130
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_TO_TA_F_01:                        # 1131
    move 0x24000000, 0, 0
      frames 1, 32, 32
      stop

move_TO_TA_KAMAE:                       # 1132
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TO_TA_SY:                          # 1133
    move 0x30000000, 0, 0x80
      stop

move_TO_TA_SY_WALKBS:                   # 1134
    move 0x54300000, 0, 0x80
      stop

move_TO_TA_SY_WALKFS:                   # 1135
    move 0x54200000, 0, 0x80
      stop

move_TO_TA_WALKBS:                      # 1136
    move 0x4300000, 0, 2
      stop

move_TO_TA_WALKF:                       # 1137
    move 0x4200000, 1, 1
      stop

move_TO_TA_WALKFS:                      # 1138
    move 0x44200000, 1, 1
      stop

move_TSST_N:                            # 1139
    move 0x85002000, 0, 0
      frames 20, 64, 64
      throw 30, M_TSST_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_hand 40, 0, 1, 62
    at_hand 40, 1, 1, 62
    at_end

# Also DMY_KU_TSST_Y (2880).
move_TSST_Y:                            # 1140
    move 0x87021800, 0, 4
      lands_at 37, -0x31C8
      events
    at_face 1, 1
    at_sound 37, sd_Down05_16
    at_effect 37, 5, 9
    at_end

move_TS_DSKI_01:                        # 1141
    move 0x94800000, 0, 0x80
      frames 21, 25, 55
      attack 15, 2, 25, 0, 0, 0x30019, 1
      blow_kind 0x1000
      events
    at_trail 15, 4, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 19, sd_kaiten1_22
    at_end

move_TS_PU_DSKI:                        # 1142
    move 0x94800000, 0, 0x80
      frames 21, 26, 58
      attack 14, 2, 25, 0, 0, 0x30010
      blow_kind 0x80010000
      events
    at_trail 15, 5, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 19, sd_kaiten1_22
    at_end

move_TS_PU_SYO_L_VF3:                   # 1143
    move 0x94800000, 0, 0x80
      frames 16, 17, 30
      attack 5, 2, 10, 8192, 0, 0x10002, 1
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_TU_YR_BK_JO_M:                     # 1144
    move 0x86004400, 0, 0
      frames 1, 2, 30
      turned -0x8000
      events
    at_flip_mirror 1
    at_face 1, 1
    at_face 7, 0
    at_end

move_TU_YR_BK_JO_U:                     # 1145
    move 0x86004400, 0, 0
      frames 1, 2, 30
      turned -0x8000
      events
    at_flip_mirror 1
    at_face 1, 1
    at_face 7, 0
    at_end

move_WAL_ELB_N:                         # 1146
    move 0x85002400, 0, 0
      frames 10, 113, 113
      throw 46, M_WAL_ELB_Y, 0, 31, 40
      answer M_TOMOE_01_SK_Y, 10, 7, 2
      events
    at_hand 1, 0, 1, 16
    at_hand 1, 1, 1, 16
    at_voice 10, 5
    at_sound 36, sd_motion4e_44
    at_state 80, 23
    at_flip_mirror 80
    at_end

move_WAL_ELB_Y:                         # 1147
    move 0x87021800, 0, 4
      lands_at 39, -0x8000
      events
    at_face 1, 1
    at_sound 38, sd_Phit6_16
    at_unused 39, 36
    at_sound 39, sd_Net1e_22
    at_sound 60, sd_Down05_16
    at_effect 60, 5, 9
    at_state 80, 23
    at_end

move_WLF_DA_021:                        # 1148
    move 0xAE000200, 0x7F, 0
      frames 1, 2, 62
      turned 0x4000
      events
    at_turning 1, 0
    at_turning 40, 1
    at_end

move_WLF_DA_023:                        # 1149
    move 0x8C800200, 0, 0
      frames 32, 35, 110
      attack 34, 4, 20, 32768, 0, 0x20007
      choice 1, 35, M_WLF_DA_021
      events
    at_turning 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 13, 0x30003, 9
    at_effect 23, 0, 9
    at_sound 25, sd_kaiten1_22
    at_sound 35, sd_Khit6_22
    at_turning 80, 1
    at_end

move_WLF_ER_322_MIS_NN:                 # 1150
    move 0x8D800000, 0, 4, 0x20000000
      frames 23, 28, 56
      attack 28, 3, 40, 32768, 0, 0x20017, 5
      choice 1, 24, 17535
      events
    at_effect 12, 0x30003, 9
    at_turning 13, 0
    at_effect 19, 0, 9
    at_sound 20, sd_kaiten1_22
    at_no_state 38, 2
    at_sound 40, sd_Khit6_22
    at_lie_down 40
    at_down_time 40, 60
    at_end

move_WLF_ER_322_NN:                     # 1151
    move 0x8F000000, 0x7F, 0, 1
      frames 0, 1, 76
      turned 0xAAA
      events
    at_effect 1, 0x30003, 9
    at_effect 9, 0, 9
    at_sound 26, sd_Khit6_22
    at_end

move_WLF_WB_041:                        # 1152
    move 0x8E800400, 0, 0
      frames 17, 18, 50
      attack 21, 2, 25, 0, -0x8000, 0x4020010
      blow_kind 0x10000
      events
    at_effect 11, 0x30003, 9
    at_sound 13, sd_kaiten1_22
    at_sound 25, sd_Khit6_22
    at_flip_mirror 40
    at_end

move_WLF_WFK_061_VF3:                   # 1153
    move 0x8C800000, 0, 0
      frames 19, 21, 52
      attack 14, 7, 32, 32768, 0, 0x4020001
      blow_kind 0x80440000
      events
    at_effect 12, 0x20003, 9
    at_sound 15, sd_kaiten1_22
    at_end

move_WLF_WFP_021:                       # 1154
    move 0x84800000, 0, 0
      frames 21, 23, 48
      attack 5, 0, 20, 0, -0x38E3, 0x4000000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 20
    at_sound 18, sd_motion4e_44
    at_hand 40, 1, 1, 55
    at_end

move_YOKE_SFV_L:                        # 1155
    move 0x84000000, 0, 0
      frames 1, 12, 25
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_YOKE_SFV_R:                        # 1156
    move 0x84000000, 0, 0
      frames 1, 12, 25
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_ONLY_BUKI:                         # 1867
    move 0, 0x7F, 0x7F
      stop

# Also DMY_UKEMI_BROLL (2978).
move_UKEMI_BROLL:                       # 1157
    move 0x8C000000, 0x7F, 0, 0x1000
      frames 1, 10, 84
      jump 0, 1, 74, 75, 1.2, 0.0, 1.0
      events
    at_status 1, 31
    at_state 1, 21
    at_no_status 8, 31
    at_no_state 14, 21
    at_status 70, 31
    at_state 75, 10
    at_no_state 76, 21
    at_no_status 84, 31
    at_end

# No number leads here. UKEMI_BROLL, the move before it, ten frames longer: 94 for 84 at the end of the
# frames and of status 31. Everything else is the same.
unused_UKEMI_BROLL_alt:
    move 0x8C000000, 0x7F, 0, 0x1000
      frames 1, 10, 94
      jump 0, 1, 74, 75, 1.2, 0.0, 1.0
      events
    at_status 1, 31
    at_state 1, 21
    at_no_status 8, 31
    at_no_state 14, 21
    at_status 70, 31
    at_state 75, 10
    at_no_state 76, 21
    at_no_status 94, 31
    at_end

move_UKEMI_GROUND_R:                    # 1158
    move 0x94010011, 0x7F, 0x80, 0x1020
      frames 1, 30, 34
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_L:                    # 1445
    move 0x94010011, 0x7F, 0x80, 0x1020
      frames 1, 30, 34
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_B:                    # 1448
    move 0x94010001, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_F:                    # 1450
    move 0x84010001, 0x7F, 0, 0x1020
      frames 1, 30, 40
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_FR:                   # 1452
    move 0x96010001, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_BR:                   # 1453
    move 0x86010001, 0x7F, 0, 0x1020
      frames 1, 30, 40
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_RR:                   # 1455
    move 0x96010001, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_UKEMI_GROUND_LR:                   # 1454
    move 0x96010001, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_sound 1, sd_Down05_16
    at_turning 1, 0
    at_turning 20, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_MDSTR_DBKICK00:                    # 1162
    move 0x84800000, 0, 0
      frames 16, 18, 34
      attack 14, 7, 10, 0, 0, 0x10001, 1, 0, 12, 15
      blow_kind 0x80440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_kaiten1_22
    at_turn 24, -0x8000
    at_end

move_MDSTR_DBKICK01:                    # 1163
    move 0x84800000, 0, 0
      frames 14, 16, 44
      attack 15, 7, 20, 32768, 0, 0x10001
      blow_kind 0x440000
      events
    at_sound 12, sd_kaiten1_22
    at_end

move_MDSTR_DBKICK3:                     # 1167
    move 0x86800000, 0, 0
      frames 18, 20, 40
      attack 14, 7, 10, 0, 0x1C71, 0x3000E
      blow_kind 0x80440000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_MDSTR_DBKICK_LOW:                  # 1164
    move 0x94800000, 0, 0x80
      frames 23, 26, 56
      attack 14, 2, 20, 32768, 0, 0x20010
      blow_kind 0x80010000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, sd_kaiten1_22
    at_hand 20, 0, 2, 50
    at_hand 20, 1, 2, 50
    at_end

move_MDSTR_DBKICK_MID:                  # 1165
    move 0x84800000, 0, 0
      frames 20, 22, 54
      attack 14, 1, 20, 0, 0, 0x2000A, 1, 0, 23
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 18, sd_kaiten1_22
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_end

move_TA_MID_STRAIGHT:                   # 1161
    move 0x84800400, 0, 0
      frames 15, 16, 40
      attack 6, 1, 15, 4096, 0, 8, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_kaiten1_22
    at_flip_mirror 24
    at_end

move_TA_FUKKU_HI:                       # 1159
    move 0x84800000, 0, 0
      frames 15, 16, 40
      attack 6, 7, 20, 0, 0, 0x2000E
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_kaiten1_22
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_end

move_TA_FUKKU_MID:                      # 1160
    move 0x84800000, 0, 0
      frames 15, 16, 40
      attack 6, 1, 20, 0, 0, 0x2000A
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_kaiten1_22
    at_hand 40, 0, 2, 50
    at_hand 40, 1, 2, 50
    at_end

move_TA_HIKI_R:                         # 1171
    move 0x84800000, 0, 0
      frames 18, 20, 34
      attack 14, 7, 15, 0, 0, 0x1000E, 1
      blow_kind 0x80440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 9, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_turn 30, -0x8000
    at_end

move_TA_HIKI01_R:                       # 1172
    move 0x84800000, 0, 0
      frames 12, 14, 44
      attack 15, 1, 25, 0, 0, 0x4020001, 5
      blow_kind 0x440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_kaiten1_22
    at_turn 30, -0x8000
    at_end

move_DW_KAMAE_R:                        # 1166
    move 0x85428100, 0x7F, 0x7F
      next_move 0x7FFF
      events
    at_hand 1, 0, 2, 20
    at_hand 1, 1, 2, 20
    at_end

# Also TA_YA_MID00 (1169), TA_YA_HI (1269), TA_YA_HI_R (1270), TA_YA_HI_L (1271), TA_YA_SHI_L
# (1325), TA_YA_SHI_R (1326).
move_TA_YA_UP01:                        # 1168
    move 0x84004000, 0, 0
      frames 1, 4, 29
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_TS_YA_MID00:                       # 1170
    move 0x94004000, 0, 0x80
      frames 1, 4, 39
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_TS_YA_LEG00:                       # 1185
    move 0x94004000, 0, 0x80
      frames 1, 4, 39
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_TA_YA_UP00L:                       # 1173
    move 0x84004000, 0, 0
      frames 1, 40, 79
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 39, 0
    at_end

move_TA_DOWN_BETA_R:                    # 1174
    move 0x87020100, 0, 0x7F
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_effect 9, 5, 9
    at_sound 9, sd_Down05_16
    at_status 30, 16
    at_lie_down 30
    at_end

move_TA_DOWN_BETA_R2:                   # 2583
    move 0x87020100, 0, 0x7F
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 6, 0, M_DMY_TA_DOWN_B, 0
    at_effect 9, 5, 9
    at_sound 9, sd_Down05_16
    at_lie_down 40
    at_status 40, 16
    at_end

move_RISE_SY_BR:                        # 1175
    move 0x95018101, 0x7F, 0x80
      frames 1, 39, 40
      rise_cancel 30
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 10, 1
    at_end

move_RISE_SY_FR:                        # 1176
    move 0x97018101, 0x7F, 0x80
      frames 1, 39, 40
      rise_cancel 30
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 20, 1
    at_end

move_TA_HEAD_ATTACK:                    # 1177
    move 0x84800000, 0, 0
      frames 19, 20, 43
      attack 17, 1, 18, 0, 0, 0x20015, 9, 0, 20
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_end

move_TA_HEAD_DUPPER:                    # 1178
    move 0x84800000, 0, 0
      frames 26, 29, 50
      attack 40, 1, 20, 0, 0, 0x20014, 6, 0, 18
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 1, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 0, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 20, 1
    at_sound 24, sd_motion4e_44
    at_end

move_TA_UPPER_FV2:                      # 1179
    move 0x84800000, 0, 0, 8
      frames 23, 26, 55
      attack 26, 1, 30, 0, 0, 0x20014, 6
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 1
    at_sound 22, sd_motion4e_44
    at_end

move_TA_USKI_PU:                        # 1180
    move 0x84800000, 0, 0
      frames 14, 16, 32
      attack 6, 0, 8, 16384, 0, 0x4000000, 0, 0, 16
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

# No number leads here. A blow of damage 8 at frames 13 to 15, guarded like a high kick, built like
# TA_USKI_PU before it; no used move has these numbers.
unused_after_TA_USKI_PU:
    move 0x84800000, 0, 0
      frames 13, 15, 36
      attack 5, 7, 8, 0, 0, 0x4000000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_SY_PU_HIJI:                        # 1181
    move 0x84800000, 0, 0
      frames 19, 21, 45
      attack 3, 1, 15, 32768, 0, 0x40004
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_end

move_TA_DOWN_BETA:                      # 1182
    move 0x87020800, 0, 4
      events
    at_face 1, 1
    at_effect 11, 5, 9
    at_sound 11, sd_Down05_16
    at_lie_down 50
    at_status 50, 16
    at_end

move_TA_DOWN_BETA2:                     # 1426
    move 0x87020800, 0, 4
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 6, 0, M_DMY_TA_DOWN_B, 0
    at_effect 11, 9, 9
    at_sound 11, sd_Down05_16
    at_effect 42, 0, 9
    at_lie_down 56
    at_status 56, 16
    at_end

move_TA_CHANGE_LR:                      # 1183
    move 0x85000400, 0, 0
      frames 1, 6, 30
      events
    at_sound 1, sd_kaiten1_22
    at_status 6, 21
    at_sound 15, sd_Khit6_22
    at_end

move_TA_SLOW_SPIKI_MID:                 # 1184
    move 0x84800000, 0, 0, 0x20000000
      frames 27, 33, 60
      attack 10, 1, 50, 32768, -0x4000, 0x402000E
      blow_kind 0x440000
      events
    at_sound 14, sd_Sonic03_16
    at_end

move_TA_CH_UP_KICK:                     # 1186
    move 0x85800000, 0, 0
      frames 15, 18, 44
      attack 15, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x28000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 3
    at_trail 8, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 13, sd_motion4e_44
    at_end

move_TA_CH_ROT:                         # 1187
    move 0x8C880000, 0, 0
      frames 40, 49, 60
      attack 38, 3, 24, 0, 0, 0x20013, 9
      blow_kind 0x28000
      events
    at_sound 18, sd_kaiten1_22
    at_voice 20, 4
    at_sound 50, sd_Khit6_22
    at_turn 60, -0x8000
    at_end

move_TA_BACK_KICK_HNY:                  # 1188
    move 0x87800800, 0, 0
      frames 16, 20, 60
      attack 15, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 3
    at_sound 14, sd_motion4e_44
    at_end

move_SEXY_BLONCO_KI:                    # 1189
    move 0x87800800, 0, 0
      frames 19, 22, 50
      attack 15, 7, 24, 0, 0, 1
      blow_kind 0x440000
      events
    at_sound 17, sd_kaiten1_22
    at_end

move_SEXY_CON2:                         # 1192
    move 0x95800000, 0x7F, 0x80
      frames 29, 33, 60
      attack 38, 2, 24, 0, 0, 1
      blow_kind 0x440000
      events
    at_sound 27, sd_kaiten1_22
    at_end

move_VOLCANO_EXP_NA:                    # 1190
    move 0x85002800, 0, 0
      frames 10, 158, 158
      throw 30, M_VOLCANO_EXP_YA, 0, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_end

move_VOLCANO_EXP_YA:                    # 1191
    move 0x85021000, 0, 4
      lands_at 96
      events
    at_face 1, 1
    at_sound 96, sd_Down05_16
    at_end

move_SINKU_NAGE:                        # 1195
    move 0x87002000, 0, 0
      frames 10, 95, 95
      throw 45, M_SINKU_YARARE, 0x2000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 48, 23
    at_end

# Also DMY_SINKU_YARARE (2764).
move_SINKU_YARARE:                      # 1196
    move 0x87021800, 0, 4
      lands_at 72, 0x4000
      break_fall 68, 1, 999, 40
      events
    at_face 1, 1
    at_sound 39, sd_kaiten1_22
    at_state 48, 23
    at_wall_hit 49, 1, M_DMY_TA_DOWN_B, 50
    at_wall_hit 64, 0, M_DMY_TA_DOWN_B, 0
    at_sound 72, sd_Down05_16
    at_effect 72, 5, 9
    at_status 110, 16
    at_end

move_TA_DOWN_LOW_R:                     # 1197
    move 0x8E020100, 0, 0x7F
      jump 0, 2, 44, 45, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      turned -0x4000
      events
    at_face 1, 1
    at_effect 1, 0x30003, 9
    at_effect 10, 0, 9
    at_effect 46, 5, 9
    at_lie_down 48
    at_status 48, 16
    at_end

move_TA_DOWN_LOW_L:                     # 1199
    move 0x8E020100, 0, 0x7F
      jump 0, 2, 44, 45, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      turned 0x4000
      events
    at_face 1, 1
    at_effect 1, 0x30003, 9
    at_effect 10, 0, 9
    at_effect 46, 5, 9
    at_lie_down 48
    at_status 48, 16
    at_end

move_YT_DOWN_R:                         # 1417
    move 0x8E020110, 0, 0x7F
      jump 0, 2, 44, 45, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      turned -0x4000
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 40, 0, M_DMY_TA_DOWN_B, 0
    at_effect 46, 5, 9
    at_lie_down 60
    at_status 60, 16
    at_end

move_YT_DOWN_L:                         # 1416
    move 0x8E020110, 0, 0x7F
      jump 0, 2, 44, 45, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      turned 0x4000
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 40, 0, M_DMY_TA_DOWN_B, 0
    at_effect 46, 5, 9
    at_lie_down 60
    at_status 60, 16
    at_end

move_TA_DSKI_02D:                       # 1198
    move 0x84800400, 0x7F, 0
      frames 18, 20, 60
      attack 15, 2, 16, 16384, 0, 0x10
      blow_kind 0x10000
      events
    at_trail 13, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_kaiten1_22
    at_flip_mirror 50
    at_end

move_TA_CHOP_UPPER:                     # 1200
    move 0x84800000, 0, 0
      frames 16, 18, 42
      attack 5, 1, 14, 0, 0, 0x4000A, 1, 0, 20, 15
      blow_kind 0x80A00000
      events
    at_trail 1, 1, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 10
    at_voice 10, 3
    at_sound 14, sd_motion4e_44
    at_end

move_TA_CHUP_STR:                       # 1201
    move 0x84800400, 0, 0
      frames 16, 18, 46
      attack 6, 1, 25, 0, 0, 0x2000F, 5, 0, 13
      blow_kind 0xA00000
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 10
    at_trail 5, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_motion4e_44
    at_flip_mirror 40
    at_end

move_RSKI_KAKATO:                       # 1202
    move 0x89800400, 0x7F, 0
      frames 24, 29, 54
      attack 14, 1, 24, 0, 0, 0x80006, 10
      blow_kind 0x80440000
      events
    at_voice 13, 1
    at_trail 14, 5, 255, 19, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_RUPPER_00:                         # 1203
    move 0x84800800, 0, 0
      frames 17, 20, 50
      attack 5, 1, 20, 0, 0, 0x20014, 6
      blow_kind 0x80A00000
      events
    at_trail 1, 1, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 3, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 15, sd_motion4e_44
    at_end

move_TA_FN_KICK:                        # 1204
    move 0x84800000, 0, 0
      frames 34, 41, 75
      attack 14, 1, 40, 0, 0, 0x20013, 9
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 28, sd_motion4e_44
    at_end

move_TA_FN_KICK_FAST:                   # 1205
    move 0x8C800000, 0, 0
      frames 27, 32, 70
      attack 14, 1, 30, 0, 0, 0x20013, 9
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 6, 0
    at_trail 10, 5, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 20, sd_motion4e_44
    at_end

move_TA_FNK_BRKICK:                     # 1206
    move 0x85800400, 0, 0
      frames 40, 47, 90
      attack 21, 1, 28, 0, 0, 0x2000E
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 3
    at_trail 25, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 25, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 30, 6, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 30, 7, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 38, sd_motion4e_44
    at_sound 44, sd_motion4e_44
    at_flip_mirror 80
    at_end

move_TA_FNK_LSKI:                       # 1207
    move 0x94800000, 0x80, 0x80
      frames 26, 31, 64
      attack 15, 2, 20, 0, 0, 0x20010
      blow_kind 0x10000
      events
    at_voice 7, 0
    at_trail 17, 4, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 24, sd_kaiten1_22
    at_end

move_RISE_BACK_BR:                      # 1209
    move 0x95018101, 0x7F, 0x80, 0x20
      frames 1, 39, 40
      rise_cancel 30
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 10, 1
    at_end

move_RISE_BACK_FR:                      # 1208
    move 0x97018101, 0x7F, 0x80, 0x20
      frames 1, 39, 40
      rise_cancel 30
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 20, 1
    at_end

move_RISE_FRONT_FR:                     # 1210
    move 0x97018101, 0x7F, 0x80, 0x20
      frames 1, 39, 40
      rise_cancel 30
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 10, 1
    at_end

move_RISE_FRONT_BR:                     # 1211
    move 0x95018101, 0x7F, 0x80, 0x20
      frames 1, 39, 40
      rise_cancel 30
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 10, 1
    at_end

# Also RISE_RIGHT_FR2 (1217).
move_RISE_RIGHT_FR:                     # 1212
    move 0x97018111, 0x7F, 0x80, 0x20
      frames 1, 49, 50
      rise_cancel 40
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 30, 1
    at_end

move_RISE_RIGHT_BR:                     # 1213
    move 0x95018101, 0x7F, 0x80, 0x20
      frames 1, 49, 50
      rise_cancel 40
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 20, 1
    at_end

# Also RISE_LEFT_FR2 (1216).
move_RISE_LEFT_FR:                      # 1214
    move 0x97018111, 0x7F, 0x80, 0x20
      frames 1, 49, 50
      rise_cancel 40
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 30, 1
    at_end

move_RISE_LEFT_BR:                      # 1215
    move 0x95018101, 0x7F, 0x80, 0x20
      frames 1, 49, 50
      rise_cancel 40
      events
    at_turning 1, 0
    at_face 1, 0
    at_turning 20, 1
    at_end

move_TS_SLANT_R:                        # 1218
    move 0x96800800, 0, 0x80
      frames 15, 16, 40
      attack 5, 2, 20, 0, 0, 0x20010
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 13, sd_motion4e_44
    at_end

move_TA_KICK00_GRA:                     # 1219
    move 0x84800000, 0, 0
      frames 13, 16, 44
      attack 14, 7, 16, 4096, 0, 0xD
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 11, sd_kaiten1_22
    at_end

move_TA_KICK01_GRA:                     # 1220
    move 0x84800000, 0, 0
      frames 16, 19, 50
      attack 14, 1, 16, 32768, 0, 0x50004, 0, 0, 18
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 14, sd_kaiten1_22
    at_end

move_TA_KICK01B_GRA:                    # 1280
    move 0x86000000, 0x7F, 0
      frames 1, 1, 29
      events
    at_end

move_TA_KICK02_GRA:                     # 1221
    move 0x81800000, 0, 0
      frames 26, 31, 51
      attack 15, 1, 30, 0, 0, 0x80006, 10
      blow_kind 0x440000
      events
    at_voice 13, 1
    at_sound 15, sd_kaiten1_22
    at_trail 17, 4, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_end

move_TKO_FURI_N:                        # 1222
    move 0x87002000, 0, 0
      frames 6, 70, 72
      throw 0, M_TKO_FURI_Y, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 6
    at_sound 42, sd_motion4e_44
    at_state 52, 23
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_TKO_FURI_Y:                        # 1223
    move 0x87001800, 0, 0
      frames 6, 59, 102
      lands_at 40, -0x4000
      mash 47, 87, 699, 27
      events
    at_face 1, 1
    at_face 40, 0
    at_state 52, 23
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 60, 1, M_DMY_TA_DOWN_B, 30
    at_effect 60, 0x30003, 9
    at_wall_hit 80, 1, M_DMY_TA_DOWN_B, 20
    at_wall_hit 87, 0, M_DMY_TA_DOWN_B, 0
    at_effect 87, 0, 9
    at_face 87, 0
    at_end

move_TA_TOR_PUNCH:                      # 1224
    move 0x81800000, 0, 0, 0x20000000
      frames 70, 71, 100
      attack 27, 1, 45, 0, 0, 0x820017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_voice 1, 17
    at_trail 1, 0, 255, 75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_turn_flag 1, 30
    at_no_turn_flag 49, 30
    at_part_effects 49, 1, 11
    at_sound 67, sd_motion4e_44
    at_no_state 85, 2
    at_end

move_TA_TOR_PUNCH_FAST:                 # 1225
    move 0x81800000, 0, 0, 0x20000000
      frames 15, 18, 50
      attack 27, 1, 30, 0, 0, 0x20017, 5, 1
      damage_by_hold 1, 0, 30, 40, 60
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_no_state 28, 2
    at_end

move_TA_TOR_PUNCH_NML:                  # 1385
    move 0x81800000, 0, 0, 0x20000000
      frames 13, 16, 50
      attack 27, 1, 80, 0, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_no_state 28, 2
    at_end

move_TA_TOR_PUNCH_LOW:                  # 1387
    move 0x91800000, 0, 0x80, 0x20000000
      frames 26, 27, 58
      attack 27, 2, 20, 0, 0, 0x20019, 0, 0, 20
      blow_kind 0x100000
      events
    at_trail 1, 0, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_no_state 32, 2
    at_end

move_MR_TOR_PUNCH:                      # 1427
    move 0x81800400, 0, 0, 0x20000000
      frames 70, 71, 100
      attack 26, 1, 45, 0, 0, 0x820017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_voice 1, 17
    at_trail 1, 1, 255, 75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_turn_flag 1, 30
    at_no_turn_flag 49, 30
    at_part_effects 49, 1, 7
    at_sound 67, sd_motion4e_44
    at_no_state 85, 2
    at_flip_mirror 90
    at_end

move_MR_TOR_PUNCH_FAST:                 # 1429
    move 0x81800400, 0, 0, 0x20000000
      frames 15, 18, 50
      attack 26, 1, 30, 0, 0, 0x20017, 5, 1
      blow_kind 0xA00000
      damage_by_hold 1, 0, 30, 40, 60
      events
    at_trail 1, 1, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_no_state 28, 2
    at_flip_mirror 40
    at_end

move_MR_TOR_PUNCH_NML:                  # 1428
    move 0x81800400, 0, 0, 0x20000000
      frames 13, 16, 50
      attack 26, 1, 80, 0, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_no_state 28, 2
    at_flip_mirror 40
    at_end

move_MR_TOR_PUNCH_LOW:                  # 1430
    move 0x91800400, 0, 0x80, 0x20000000
      frames 26, 28, 58
      attack 26, 2, 20, 0, 0, 0x20019, 0, 0, 20
      blow_kind 0x100000
      events
    at_trail 1, 1, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_no_state 32, 2
    at_flip_mirror 40
    at_end

move_TA_JUMP_SAN:                       # 1226
    move 0x8080000, 0, 0
      frames 1, 50, 50
      jump 0, 1, 20, 47, 1.02, 0.0, 1.0
      events
    at_sound 48, sd_Khit6_22
    at_end

move_TA_JUMP_SAN2:                      # 1267
    move 0x8080800, 0, 0
      frames 1, 50, 50
      jump 0, 1, 20, 47, 1.02, 0.0, 1.0
      events
    at_sound 48, sd_Khit6_22
    at_end

move_SY_SKI_TA_KI:                      # 1227
    move 0x84800000, 0, 0
      frames 19, 22, 48
      attack 14, 7, 16, 0, 0, 0xD, 1
      blow_kind 0x80440000
      events
    at_effect 1, 0x20003, 9
    at_sound 11, sd_kaiten1_22
    at_end

move_HANY_SY_KAMAE:                     # 1228
    move 0x10400000, 0x80, 0x80
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TA_KI_MKI_GRA:                     # 1230
    move 0x84800000, 0, 0
      frames 12, 14, 46
      attack 14, 1, 16, 0, 0, 4
      blow_kind 0x80028000
      events
    at_sound 8, sd_kaiten1_22
    at_end

move_HKIMKI_HIKI:                       # 1231
    move 0x84800000, 0, 0
      frames 18, 21, 45
      attack 14, 7, 16, 0, 0, 0x2000D, 5
      blow_kind 0x80440000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_HANY_SY_PUNCH:                     # 1229
    move 0x90800000, 0x80, 0x80
      frames 13, 14, 28
      attack 5, 6, 10, 4096, 0, 0x10002, 0, 0, 12, 15, 16
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_SY_CAT_PUNCH_X2:                   # 1232
    move 0x94800000, 0x80, 0x80
      frames 29, 31, 50
      attack 5, 2, 15, 32768, 0, 0x4000010, 0, 0, 13
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 3
    at_sound 26, sd_motion4e_44
    at_end

move_SY_CAT_PUNCH_X3:                   # 1233
    move 0x94800000, 0x80, 0x80, 0x20000000
      frames 29, 31, 54
      attack 5, 2, 25, 0, 0, 0x4020010
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 24, 3
    at_sound 27, sd_motion4e_44
    at_no_state 35, 2
    at_end

move_SY_CPX2_MID:                       # 1247
    move 0x8C800000, 0x80, 0
      frames 34, 37, 65
      attack 13, 1, 25, 0, 0, 0xA0015, 9
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 0, 255, 28, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 10, 1, 255, 28, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 2
    at_sound 30, sd_motion4e_44
    at_end

move_PKY_FRI_Y:                         # 1235
    move 0x87001C00, 0, 0
      frames 6, 54, 107
      lands_at 50, -0x4000
      mash 60, 92, 699, 30
      events
    at_face 1, 1
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 40
    at_state 53, 23
    at_effect 60, 0x30003, 9
    at_wall_hit 60, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 79, 1, M_DMY_TA_DOWN_B, 20
    at_wall_hit 86, 0, M_DMY_TA_DOWN_B, 0
    at_effect 86, 0, 9
    at_flip_mirror 86
    at_face 86, 0
    at_end

move_RAX_FRI_Y:                         # 1234
    move 0x85001000, 0, 0
      frames 6, 40, 106
      lands_at 38
      mash 47, 91, 699, 27
      events
    at_face 1, 1
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_effect 47, 0x30003, 9
    at_wall_hit 47, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 67, 1, M_DMY_TA_DOWN_B, 20
    at_wall_hit 74, 0, M_DMY_TA_DOWN_B, 0
    at_effect 74, 0, 9
    at_face 86, 0
    at_end

move_TA_DOWN_YORO:                      # 1236
    move 0x8F020100, 0, 0x7F
      jump 0, 2, 54, 54, 0.1, 0.0, 1.0
      events
    at_face 1, 1
    at_voice 1, 18
    at_lie_down 54
    at_status 54, 16
    at_sound 55, sd_Down05_16
    at_end

move_YARARE_DOWN80:                     # 2371
    move 0x8F020100, 0, 0x7F
      events
    at_face 1, 1
    at_voice 1, 18
    at_sound 55, sd_Down05_16
    at_effect 55, 5, 9
    at_lie_down 55
    at_status 55, 16
    at_end

move_TA_DOWN_BETA_A:                    # 1237
    move 0x8F020800, 0, 4
      jump 0, 4, 11, 11, 0.1, 0.0, 1.0
      break_fall 1, 1, 100
      events
    at_face 1, 1
    at_effect 12, 5, 9
    at_wall_hit 15, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 30, 0, M_DMY_TA_DOWN_B, 0
    at_sound 41, sd_Down05_16
    at_end

move_DASH_HI_KICK:                      # 1238
    move 0x84800000, 0, 0
      frames 19, 23, 43
      attack 14, 7, 26, 0, 0, 0x2000D, 0, 0, 21
      blow_kind 0x80440000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_LSPKI_HIKNEE:                      # 1239
    move 0x8C800400, 0x7F, 0
      frames 25, 28, 68
      attack 8, 1, 20, 0, 0, 0x60014, 6, 5, 28
      blow_kind 0xC00
      events
    at_trail 20, 4, 255, 9, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 20, 1
    at_sound 22, sd_kaiten1_22
    at_flip_mirror 59
    at_end

move_DHK_KKT:                           # 1240
    move 0x84800000, 0, 0
      frames 27, 33, 64
      attack 14, 1, 35, 0, 0, 0xA0006, 10
      blow_kind 0x80440000
      events
    at_trail 10, 5, 255, 26, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 24, sd_kaiten1_22
    at_end

move_TA_PP_JANE:                        # 1241
    move 0x85800000, 0, 0
      frames 14, 15, 36
      attack 5, 0, 14, 32768, 0, 0x10000, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 17, sd_motion4e_44
    at_end

move_TA_PP_BBLOW:                       # 1242
    move 0x81800000, 0, 0
      frames 19, 20, 44
      attack 27, 1, 19, 0, 0, 0x11, 0, 0, 23
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 2
    at_sound 17, sd_motion4e_44
    at_end

move_TA_BBLOW_STR:                      # 1243
    move 0x81800000, 0x7F, 0, 0x20000000
      frames 52, 55, 76
      attack 26, 1, 40, 0, 0, 0xA0017, 5, 1, 26
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_turn_flag 1, 30
    at_no_turn_flag 40, 30
    at_voice 41, 1
    at_sound 48, sd_Bigswing1_16
    at_no_state 60, 2
    at_end

move_TA_BBLOW_STR_FAST:                 # 1244
    move 0x81800000, 0x7F, 0
      frames 9, 12, 40
      attack 26, 1, 15, 0, 0, 0x60017, 5, 1, 23
      blow_kind 0x80A00000
      damage_by_hold 7, 0, 15, 35, 30
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 7, sd_motion4e_44
    at_end

move_SY_KI_TA_SKI:                      # 1245
    move 0x84800000, 0x7F, 0
      frames 15, 18, 42
      attack 14, 7, 20, 0, 0, 1, 0, 0, 0, 20
      blow_kind 0x80440000
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_TA_BB_HATAKI_X2:                   # 1246
    move 0x84800400, 0, 0
      frames 24, 27, 52
      attack 6, 1, 15, 0, 0, 0x20015, 9, 0, 23
      blow_kind 0x80200000
      events
    at_sound 22, sd_motion4e_44
    at_flip_mirror 50
    at_end

move_TA_ROLL_NERI_S:                    # 1248
    move 0x8C800000, 0, 0
      frames 26, 31, 60
      attack 14, 1, 25, 0, 0, 0x20006, 10
      blow_kind 0x80440000
      events
    at_effect 6, 0x10003, 9
    at_voice 20, 0
    at_sound 24, sd_kaiten1_22
    at_end

move_TA_ROLL_NERI_X2:                   # 1249
    move 0x8C800000, 0x7F, 0
      frames 30, 35, 60
      attack 14, 1, 20, 0, 0, 0x20006, 10
      blow_kind 0x80440000
      events
    at_effect 6, 0x10003, 9
    at_voice 24, 0
    at_sound 28, sd_kaiten1_22
    at_end

move_TA_PKY_PPKK:                       # 1250
    move 0x8C800400, 0x7F, 0
      frames 13, 16, 52
      attack 8, 1, 28, 0, 0, 0x20014, 6, 5
      blow_kind 0xC00
      events
    at_effect 1, 0x30003, 9
    at_voice 10, 1
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 49
    at_end

move_TA_PKY_PU_BOAD:                    # 1251
    move 0x81800000, 0, 0
      frames 24, 27, 56
      attack 5, 1, 20, 0, 0, 0x20015, 9, 0, 20
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 10, 1, 18
    at_voice 17, 3
    at_sound 20, sd_motion4e_44
    at_weapon 54, 0, 18
    at_end

move_TA_STRAIGHT_MID:                   # 1252
    move 0x85800400, 0, 0
      frames 17, 18, 47
      attack 26, 1, 30, 0, 0, 0x20008
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 2
    at_trail 1, 1, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 3, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_motion4e_44
    at_flip_mirror 40
    at_end

# Also ROLL_CAT_UPPER_T (2607).
move_ROLL_CAT_UPPER:                    # 1253
    move 0x85800000, 0, 0
      frames 33, 35, 70
      attack 26, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 3
    at_sound 30, sd_motion4e_44
    at_no_status 34, 3
    at_end

# Also CPX2_ROLL_UPPER_T (2588).
move_CPX2_ROLL_UPPER:                   # 1254
    move 0x85800000, 0, 0
      frames 49, 51, 60
      attack 26, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 8, 3
    at_sound 10, sd_motion4e_44
    at_end

move_CPX2_ROLL_LOW:                     # 1255
    move 0x94800000, 0x80, 0x80
      frames 57, 60, 90
      attack 5, 2, 25, 32768, 0, 0x4020010
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 24, 3
    at_sound 27, sd_motion4e_44
    at_end

move_HIJI_PU02:                         # 1256
    move 0x84800000, 0, 0
      frames 17, 18, 42
      attack 26, 1, 20, 0, 0, 0x1006000F, 5, 1, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_effect 1, 0x20003, 9
    at_effect 9, 0, 9
    at_voice 10, 1
    at_sound 13, sd_motion4e_44
    at_end

move_TA_RAX_3KI:                        # 1257
    move 0x84800000, 0, 0
      frames 26, 30, 60
      attack 15, 1, 26, 0, 0, 0x20014, 6, 5
      blow_kind 0x48000
      events
    at_trail 20, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 22, 0
    at_sound 24, sd_kaiten1_22
    at_end

move_YT_RKICK_MID:                      # 1259
    move 0x84800000, 0, 0
      frames 18, 22, 50
      attack 14, 1, 28, 0, 0x4000, 0xA001C, 11
      blow_kind 0x80048000
      events
    at_trail 5, 5, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_kaiten1_22
    at_end

move_YT_RSTRAIGHT_MID:                  # 1258
    move 0x85800400, 0, 0
      frames 18, 21, 46
      attack 26, 1, 24, 0, 0x4000, 0x1002001C, 11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 1, 255, 28, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 3, 255, 28, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 1, 3
    at_sound 16, sd_motion4e_44
    at_flip_mirror 40
    at_end

move_TA_SUPER_UPPER:                    # 1260
    move 0x85800000, 0, 0
      frames 35, 38, 60
      attack 26, 1, 35, 0, 0, 0xA0014, 6, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 33, sd_motion4e_44
    at_end

move_PKY_MPU:                           # 1261
    move 0x85800400, 0, 0
      frames 13, 15, 35
      attack 26, 1, 12, 20480, 0x1555, 0x50004
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_flip_mirror 30
    at_end

move_PKY_MPU_X2:                        # 1262
    move 0x85800000, 0, 0
      frames 11, 13, 35
      attack 27, 1, 12, 32768, -0x1555, 0x4040004, 0, 0, 11
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_PKY_MPU_X3:                        # 1263
    move 0x85800400, 0, 0
      frames 17, 19, 37
      attack 26, 1, 10, 0, 0x1555, 0x50004, 0, 0, 15
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_motion4e_44
    at_flip_mirror 35
    at_end

move_PKY_MPU_UPPER:                     # 1264
    move 0x85800000, 0, 0
      frames 17, 19, 50
      attack 27, 1, 16, 32768, 0, 0x20014, 6, 0, 18
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_motion4e_44
    at_end

# Also YA_MID_L (1266).
move_YA_MID_R:                          # 1265
    move 0x80004000, 0, 0
      frames 1, 4, 30
      events
    at_face 1, 1
    at_face 7, 0
    at_end

move_PKY_YOKE_MPU_X3:                   # 1268
    move 0x85800400, 0, 0, 0x20
      frames 34, 37, 72
      attack 26, 1, 16, 16384, 0x31C7, 0x10004
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_turning 1, 0
    at_turning 30, 1
    at_sound 30, sd_motion4e_44
    at_flip_mirror 60
    at_end

# Also TA_ROLL_KIL_GRA (1273).
move_TA_ROLL_KI_GRA:                    # 1272
    move 0x8C800000, 0, 0
      frames 24, 29, 60
      attack 14, 1, 28, 0, 0, 0x20006, 10
      blow_kind 0x80440000
      events
    at_effect 6, 0x10003, 9
    at_voice 20, 0
    at_sound 24, sd_kaiten1_22
    at_end

move_ROLL_KI_SUSO_KI:                   # 1274
    move 0x8C880000, 0, 0
      frames 18, 23, 60
      jump 0, 8, 34, 35, 1.0, 0.0, 1.0
      attack 14, 3, 30, 0, 0, 0x20014, 6
      blow_kind 0x80000200
      events
    at_trail 10, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 1
    at_sound 16, sd_kaiten1_22
    at_sound 36, sd_punchD_2_22
    at_end

move_SUSO_DKKI_AFTER:                   # 1275
    move 0x8C000000, 0x7F, 0, 0x800
      frames 1, 1, 42
      jump 0, 1, 31, 32, 1.0, 0.0, 1.0
      events
    at_sound 32, sd_punchD_2_22
    at_end

move_SPIN_KAKATO:                       # 1276
    move 0x81800000, 0, 0
      frames 23, 26, 58
      attack 15, 1, 28, 0, 0, 6, 10
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 18, 1
    at_sound 20, sd_kaiten1_22
    at_end

move_AIR_KAKATO:                        # 1287
    move 0x89800000, 0, 0
      frames 19, 24, 68
      attack 15, 3, 32, 0, 0, 6, 9
      jump 0, 0, 45, 49, 1.0, 0.0, 1.0
      events
    at_voice 3, 1
    at_trail 6, 4, 255, 19, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_kaiten1_22
    at_end

move_SPIN_KAKATO_DAT:                   # 1277
    move 0x81800200, 0, 0
      frames 23, 28, 70
      attack 15, 4, 14, 0, 0, 0x20007
      blow_kind 0x440000
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_effect 1, 0x10003, 9
    at_voice 18, 8
    at_sound 20, sd_kaiten1_22
    at_no_status 40, 22
    at_end

move_GRACE_KKK:                         # 1278
    move 0x84800000, 0, 0
      frames 16, 18, 48
      attack 14, 7, 13, 16384, 0, 0xD
      blow_kind 0x80440000
      events
    at_sound 14, sd_kaiten1_22
    at_end

move_GRA_KICK02_SHELL:                  # 1279
    move 0x8E800000, 0, 0
      frames 19, 25, 60
      attack 15, 1, 20, 0, 0, 0x10020014, 6
      events
    at_voice 1, 3
    at_trail 10, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 20, sd_bakuten1_22
    at_sound 46, sd_punchD_2_22
    at_end

move_TOE_KI_KAKATO:                     # 1281
    move 0x81800000, 0x7F, 0
      frames 30, 34, 66
      attack 15, 1, 28, 0, 0, 0x80006, 10
      blow_kind 0x440000
      events
    at_trail 1, 4, 255, 34, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 20, 1
    at_sound 28, sd_kaiten1_22
    at_end

move_KKT_HIKI_KKT:                      # 1283
    move 0x81800400, 0, 0
      frames 31, 35, 70
      attack 14, 1, 20, 0, 0, 0x80006, 10
      blow_kind 0x80440000
      events
    at_voice 20, 1
    at_sound 29, sd_kaiten1_22
    at_flip_mirror 60
    at_end

move_KAKATO_HIKI:                       # 1282
    move 0x84800400, 0, 0
      frames 17, 20, 45
      attack 14, 7, 20, 0, -0x4000, 0x10001
      blow_kind 0x440000
      events
    at_voice 12, 1
    at_sound 15, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_USKI_TOE_KI:                       # 1284
    move 0x84800000, 0, 0
      frames 30, 32, 50
      attack 15, 1, 20, 0, 0, 0xA, 1
      blow_kind 0x440000
      events
    at_sound 28, sd_kaiten1_22
    at_end

move_PKY_PP_TOE:                        # 1285
    move 0x84800400, 0x7F, 0
      frames 16, 18, 48
      attack 14, 1, 18, 0, 0, 0xA, 1
      cancel 14, 8, 9
      blow_kind 0x80440000
      events
    at_sound 16, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_PKY_PP_TOE_HIKI:                   # 1286
    move 0x84800400, 0x7F, 0
      frames 16, 19, 46
      attack 14, 7, 16, 16384, 0x1C71, 0x30001, 0, 0, 16
      blow_kind 0x80440000
      events
    at_sound 14, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_SJU_SPIN_KAKATO:                   # 1288
    move 0x89800000, 0, 0
      frames 22, 26, 40
      attack 15, 3, 32, 0, 0, 6, 10
      jump 0, 0, 28, 29, 1.0, 0.0, 1.0
      events
    at_voice 3, 1
    at_sound 20, sd_kaiten1_22
    at_end

move_M_YOROKE_CG_R:                     # 1289
    move 0x84004000, 0, 0
      frames 1, 49, 49
      events
    at_face 1, 1
    at_status 1, 24
    at_face 7, 0
    at_end

move_M_YOROKE_CG_RC:                    # 1290
    move 0x84004000, 0, 0
      frames 1, 49, 49
      events
    at_face 1, 1
    at_face 7, 0
    at_status 10, 24
    at_end

move_YA_MID_URA00:                      # 1291
    move 0x84004000, 0, 0
      frames 1, 4, 39
      events
    at_face 1, 1
    at_face 7, 0
    at_end

move_YA_LOW_URA00:                      # 1308
    move 0x84004000, 0, 0
      frames 1, 4, 39
      events
    at_face 1, 1
    at_face 7, 0
    at_end

move_TA_DSKI_02M:                       # 1292
    move 0x84800000, 0, 0, 0x800
      frames 23, 26, 56
      attack 14, 1, 16, 0, 0, 4, 5, 0, 18, 18
      blow_kind 0x80028000
      events
    at_trail 1, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 20, sd_kaiten1_22
    at_end

move_HNY_HIP:                           # 1293
    move 0x84800000, 0, 0
      frames 15, 17, 50
      attack 34, 1, 20, 0, 0, 0x11, 0, 25, 0, 25
      attack_size 2
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 6, 0
    at_sound 13, sd_motion4e_44
    at_end

move_HNY_HIP_X2:                        # 1294
    move 0x84800400, 0x7F, 0
      frames 28, 31, 56
      attack 34, 1, 20, 16384, 0, 0x11, 0, 25
      attack_size 2
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 16, 0
    at_sound 26, sd_motion4e_44
    at_flip_mirror 50
    at_end

move_HNY_RUN_SYPU:                      # 1295
    move 0x94800000, 0x80, 0x80
      frames 20, 22, 58
      attack 26, 2, 25, 0, 0, 0x4020019, 1
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 3
    at_sound 19, sd_motion4e_44
    at_end

move_BODY_ROBO_PU:                      # 1296
    move 0x84800000, 0, 0
      frames 31, 35, 60
      attack 27, 1, 15, 0, 0, 0x15, 9
      blow_kind 0x80A00000
      events
    at_sound 30, sd_motion4e_44
    at_end

move_HNY_HIKI_MDKI:                     # 1297
    move 0x85800400, 0, 0
      frames 23, 26, 54
      attack 14, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 18, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 21, 3
    at_sound 26, sd_motion4e_44
    at_flip_mirror 50
    at_end

# Also CAP_SOKUCHUU (1303).
move_CAP_ZENCHUU:                       # 1302
    move 0, 0, 0
      stop

move_TAKAHASI_KICK:                     # 1300
    move 0x80800000, 0, 0
      frames 12, 16, 42
      attack 15, 7, 25, 0, -0x71D, 0x4020001
      cancel 11, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_ROT_SYKI:                          # 1299
    move 0x96800000, 0x7F, 0x80
      frames 19, 23, 60
      attack 15, 2, 20, 0, 0x4000, 0x4020019, 1
      blow_kind 0x10000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 1, 0
    at_sound 9, sd_Sonic03_16
    at_hand 35, 1, 1, 60
    at_end

move_MSKI_MID_PUNCH:                    # 1301
    move 0x85800400, 0x7F, 0
      frames 24, 27, 56
      attack 26, 1, 20, 0, 0x4E38, 0x2001C, 5, 0, 23
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 1, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 10, 3, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 3
    at_sound 20, sd_motion4e_44
    at_flip_mirror 50
    at_end

move_KAKATO_ROLL_KICK:                  # 1305
    move 0x8C800000, 0, 0
      frames 28, 34, 70
      attack 14, 3, 20, 0, 0, 0x20006, 10
      blow_kind 0x80440000
      events
    at_voice 20, 0
    at_sound 26, sd_kaiten1_22
    at_end

move_CAP_KAMAE_SAN:                     # 1306
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 60
    at_hand 1, 1, 1, 60
    at_end

move_TA_KAKATO_GRA:                     # 1307
    move 0x81800000, 0, 0
      frames 24, 28, 54
      attack 15, 1, 35, 0, 0, 0x80006, 10, 0, 17
      blow_kind 0x440000
      events
    at_trail 18, 4, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 18, 1
    at_sound 20, sd_kaiten1_22
    at_end

move_CATCH_RR_NA:                       # 2942
    move 0x85002000, 0, 0x7F, 0x80000
      frames 10, 40, 65535
      throw 0, M_CATCH_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_voice 1, 21
    at_voice 1, 20
    at_face 1, 0
    at_no_state 1, 12
    at_state 36, 12
    at_end

move_CATCH_LL_NA:                       # 2941
    move 0x85002000, 0, 0x7F, 0x80000
      frames 10, 40, 65535
      throw 0, M_CATCH_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_voice 1, 21
    at_voice 1, 20
    at_face 1, 0
    at_no_state 1, 12
    at_state 36, 12
    at_end

move_CATCH_NA:                          # 1309
    move 0x85002000, 0, 0x7F, 0x80000
      frames 10, 40, 65535
      throw 0, M_CATCH_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_voice 1, 21
    at_voice 1, 20
    at_face 1, 0
    at_no_state 1, 12
    at_state 36, 12
    at_end

move_CATCH_YA:                          # 1310
    move 0x87001800, 0, 0x7F, 0x40000
      frames 10, 40, 65535
      lands_at 1, -0x8000
      next_move M_CATCH_KAMAE_YA
      events
    at_voice 1, 21
    at_face 1, 0
    at_no_state 1, 13
    at_state 38, 13
    at_end

move_CATCH_KAMAE_NA:                    # 1316
    move 0xA5002000, 0x7F, 0x7F, 0x80000
      frames 10, 50, 65535
      throw 0, M_CATCH_KAMAE_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move 0x7FFF
      events
    at_face 1, 0
    at_end

move_CATCH_KAMAE_YA:                    # 1315
    move 0xA7001800, 0x7F, 0x7F, 0x40000
      frames 10, 50, 65535
      lands_at 1, -0x8000
      next_move 0x7FFF
      events
    at_face 1, 0
    at_end

move_CATCH_BK_NA:                       # 1312
    move 0x85002000, 0x7F, 0x7F, 0xA0000
      frames 1, 30, 65535
      throw 0, M_CATCH_BK_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_end

move_CATCH_BK_YA:                       # 1311
    move 0x87001800, 0, 0x7F, 0x60000
      frames 1, 30, 65535
      lands_at 1, -0x8000
      next_move M_CATCH_KAMAE_YA
      events
    at_face 1, 1
    at_end

move_CATCH_FF_NA:                       # 1313
    move 0x85002000, 0x7F, 0x7F, 0xA0000
      frames 1, 30, 65535
      throw 0, M_CATCH_FF_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_end

move_CATCH_FF_YA:                       # 1314
    move 0x87001800, 0x7F, 0x7F, 0x60000
      frames 1, 30, 65535
      lands_at 1, -0x8000
      next_move M_CATCH_KAMAE_YA
      events
    at_face 1, 1
    at_end

move_CATCH_L_NA:                        # 1317
    move 0x85002000, 0x7F, 0x7F, 0xA0000
      frames 1, 30, 65535
      throw 0, M_CATCH_L_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_face 1, 0
    at_end

move_CATCH_L_YA:                        # 1318
    move 0x87001800, 0x7F, 0x7F, 0x60000
      frames 1, 30, 65535
      lands_at 1, -0x8000
      next_move M_CATCH_KAMAE_YA
      events
    at_face 1, 1
    at_end

move_CATCH_R_NA:                        # 1320
    move 0x85002000, 0x7F, 0x7F, 0xA0000
      frames 1, 30, 65535
      throw 0, M_CATCH_R_YA, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 2
      next_move M_CATCH_KAMAE_NA
      events
    at_face 1, 0
    at_end

move_CATCH_R_YA:                        # 1319
    move 0x87001800, 0x7F, 0x7F, 0x60000
      frames 1, 30, 65535
      lands_at 1, -0x8000
      next_move M_CATCH_KAMAE_YA
      events
    at_face 1, 1
    at_end

move_CATCH_OFF_NA:                      # 1321
    move 0x85002000, 0x7F, 0
      frames 1, 40, 40
      throw 0, M_CATCH_OFF_YA, 0, 0, 10
      events
    at_face 1, 0
    at_end

move_CATCH_OFF_YA:                      # 1322
    move 0x87001800, 0x7F, 0
      frames 1, 40, 40
      lands_at 1, -0x8000
      events
    at_face 1, 1
    at_end

move_C_SEOI_NA:                         # 1323
    move 0x87002000, 0, 0
      frames 10, 80, 80
      throw 50, M_C_SEOI_YA, -0x8000, 0, 10
      cancel 12, 1, 1
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      events
    at_face 1, 0
    at_voice 10, 4
    at_sound 30, sd_kaiten1_22
    at_end

move_C_SEOI_YA:                         # 1324
    move 0x87021800, 0, 4
      lands_at 61, -0x638F
      events
    at_face 1, 1
    at_sound 61, sd_Down05_16
    at_effect 61, 5, 9
    at_end

# Also GU_SHI_L (1328), GU_FUT_HI (1333).
move_GU_SHI_R:                          # 1327
    move 0x84040000, 3, 3
      frames 1, 4, 39
      events
    at_end

move_SY_GU_KOUGEKI:                     # 2197
    move 0x94040000, 0x83, 0x83
      frames 1, 3, 29
      events
    at_end

move_SUPPER_DOWN:                       # 789
    move 0x8C020000, 0, 4
      jump 0, 3, 78, 79, 0.6, 0.0, 1.0
      break_fall 20, 1, 16
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 77, 0, M_DMY_TA_DOWN_B, 0
    at_shake 80, 0.08
    at_effect 80, 5, 9
    at_lie_down 96
    at_status 96, 16
    at_end

move_SUPPER_DOWN_R:                     # 1329
    move 0x8C020000, 0, 4
      jump 0, 3, 78, 79, 0.6, 0.0, 1.0
      break_fall 24, 1, 18
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 77, 0, M_DMY_TA_DOWN_B, 0
    at_shake 80, 0.08
    at_effect 80, 5, 9
    at_lie_down 100
    at_status 100, 16
    at_end

# Also SUPPER_DOWN_AR (1331).
move_SUPPER_DOWN_A:                     # 1330
    move 0x8C020000, 0, 4
      jump 0, 1, 68, 69, 0.6, 0.0, 1.0
      break_fall 8, 9, 10
      events
    at_face 1, 1
    at_wall_hit 1, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 67, 0, M_DMY_TA_DOWN_B, 0
    at_shake 70, 0.08
    at_effect 70, 5, 9
    at_lie_down 71
    at_status 71, 16
    at_end

move_TA_UP_KICK03:                      # 1332
    move 0x84800000, 0, 0
      frames 16, 18, 42
      attack 14, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x80028000
      events
    at_status 1, 3
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_trail 8, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_no_status 12, 3
    at_sound 13, sd_kaiten1_22
    at_end

move_GUHA_FUT_HI:                       # 1334
    move 0x84004000, 0, 0
      frames 1, 4, 30
      events
    at_face 1, 1
    at_face 7, 0
    at_end

move_GUHA_HAZUSI:                       # 1918
    move 0x84004000, 0, 0
      frames 1, 4, 49
      events
    at_face 1, 1
    at_face 7, 0
    at_status 16, 24
    at_end

move_TS_WASI_SKI:                       # 1335
    move 0x94800000, 0, 0x80
      frames 24, 26, 64
      attack 38, 2, 25, 32768, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_hand 5, 1, 0, 15
    at_voice 13, 0
    at_sound 23, sd_kaiten1_22
    at_hand 35, 1, 1, 45
    at_end

move_WASI_SKI_KOUTEN:                   # 1336
    move 0x95000000, 0x7F, 0x80
      frames 1, 40, 54
      events
    at_end

move_TA_FNK_KOUTEN:                     # 1338
    move 0x95000000, 0x7F, 0x80
      frames 1, 40, 50
      events
    at_end

move_DASI_SKI_DKICK:                    # 1337
    move 0x8C800000, 0x7F, 0
      frames 25, 31, 60
      attack 21, 3, 24, 0, 0, 0x60017, 5, 0, 10
      events
    at_trail 15, 4, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 15, 5, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 23, 3
    at_sound 24, sd_kaiten1_22
    at_end

move_ROBOPU_URAPU:                      # 1339
    move 0x84800400, 0, 0
      frames 28, 30, 50
      attack 6, 0, 14, 0, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 26, sd_motion4e_44
    at_flip_mirror 36
    at_end

move_URAPU_DBPU:                        # 1340
    move 0x84800400, 0, 0
      frames 20, 22, 54
      attack 3, 1, 5, 0, 0, 8
      events
    at_sound 17, sd_motion4e_44
    at_flip_mirror 30
    at_end

move_MSTR_DBK_YOKE:                     # 1341
    move 0x95000000, 0x7F, 0x80, 0x20
      frames 1, 36, 50
      events
    at_status 10, 15
    at_no_status 43, 15
    at_end

move_HANAGE_S_Y2:                       # 1344
    move 0x87001000, 0, 0
      frames 6, 33, 103
      lands_at 39, 0x4000
      mash 46, 88, 699, 26
      events
    at_face 1, 1
    at_face 40, 0
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 68, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_HANAGE_Y2:                         # 1343
    move 0x85001000, 0, 0
      frames 6, 40, 103
      lands_at 38
      mash 46, 88, 699, 26
      events
    at_face 1, 1
    at_face 40, 0
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 68, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_TENAG_Y2:                          # 1345
    move 0x87001800, 0, 0
      frames 6, 54, 119
      mash 61, 104, 699, 31
      lands_at 50, -0x4000
      events
    at_face 1, 1
    at_face 40, 0
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 40
    at_state 53, 23
    at_wall_hit 82, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_ATTA_GU_Y2:                        # 1342
    move 0x87001800, 0, 0
      frames 10, 44, 111
      lands_at 40, -0x4000
      mash 53, 96, 699, 29
      events
    at_face 1, 1
    at_state 47, 23
    at_wall_hit 47, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 85, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_BAN_FURI_Y2:                       # 1298
    move 0x85001400, 0, 0
      frames 6, 50, 118
      mash 61, 103, 699, 32
      lands_at 50
      events
    at_face 1, 1
    at_flip_mirror 40
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 82, 0, M_DMY_TA_DOWN_B, 0
    at_end

# Also UKG_BACK (1348), UKG_RIGHT (1350), UKG_LEFT (1352).
move_UKG_FRONT:                         # 1346
    move 0x85000000, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_turning 1, 0
    at_status 8, 3
    at_status 8, 15
    at_turning 30, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

# Also UKG_BACK_R (1349), UKG_RIGHT_R (1351), UKG_LEFT_R (1353).
move_UKG_FRONT_R:                       # 1347
    move 0x87000000, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_turning 1, 0
    at_status 8, 3
    at_status 8, 15
    at_turning 30, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_SKI_URAKEN:                        # 1356
    move 0x84800400, 0, 0, 0x800
      frames 29, 30, 47
      attack 6, 0, 14, 16384, 0, 0x10000, 0, 0, 18
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 20, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 29, sd_motion4e_44
    at_flip_mirror 40
    at_end

move_SKI_URAKEN_HIJI:                   # 1357
    move 0x84800000, 0, 0, 0x800
      frames 10, 12, 39
      attack 3, 1, 19, 0, 0, 0x10011
      blow_kind 0x80084000
      events
    at_trail 1, 1, 255, 16, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_KPH_STRAIGHT:                      # 1358
    move 0x81800000, 0x7F, 0, 0x800
      frames 20, 22, 56
      attack 27, 1, 20, 0, 0, 0x20017, 5, 1
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 26, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 18, sd_motion4e_44
    at_end

move_ZENCHU_KICK:                       # 1359
    move 0x8C880000, 0, 0
      frames 38, 42, 50
      attack 21, 3, 30, 16384, 0, 0x480003
      choice 1, 39, M_ZENCHU_KICK_AFTER2
      choice 2, 39, M_ZENCHU_KICK_AFTER
      events
    at_sound 12, sd_kaiten1_22
    at_voice 24, 5
    at_sound 30, sd_kaiten1_22
    at_sound 42, sd_punchD_2_22
    at_end

move_ZENCHU_KICK_AFTER:                 # 1360
    move 0x8C000000, 0x7F, 0
      frames 1, 1, 50
      events
    at_sound 35, sd_punchD_2_22
    at_end

move_ZENCHU_KICK_AFTER2:                # 1361
    move 0x8C000000, 0x7F, 0
      frames 1, 32, 37
      events
    at_sound 35, sd_punchD_2_22
    at_end

move_ATAMA_Y2:                          # 1354
    move 0x87001800, 0, 0
      frames 6, 96, 156
      mash 97, 141, 699, 45
      lands_at 69, 0x4000, 1
      events
    at_face 1, 1
    at_state 88, 23
    at_wall_hit 88, 1, M_DMY_TA_DOWN_B, 40
    at_face 90, 0
    at_state 95, 23
    at_wall_hit 120, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_THFL_1Y2:                          # 1355
    move 0x87001800, 0, 0
      frames 6, 59, 65535
      lands_at 54, -0x4000, 1
      mash 59, 88, 699, 31
      events
    at_face 1, 1
    at_face 40, 0
    at_state 52, 23
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 40
    at_end

move_ZENCHUU_MODORI:                    # 1362
    move 0x8C800000, 0, 0
      frames 33, 41, 55
      attack 38, 4, 24, 0, 0, 0x20007, 9
      blow_kind 0x28000
      events
    at_turning 1, 0
    at_sound 1, sd_punchD_2_22
    at_sound 8, sd_kaiten1_22
    at_voice 10, 4
    at_sound 40, sd_punchD_2_22
    at_turning 43, 1
    at_end

move_GRA_BINTA:                         # 1363
    move 0x84800000, 0, 0
      frames 16, 21, 48
      attack 5, 1, 27, 0, 0, 0x10020014, 6, 9
      blow_kind 0x80200000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 14, 1
    at_sound 16, sd_motion4e_44
    at_hand 30, 1, 1, 40
    at_end

move_TA_PUNCH_11:                       # 1364
    move 0x84800000, 0x7F, 0
      frames 8, 10, 28
      attack 6, 0, 8, 16384, 0, 0x4000000, 0, 0, 17
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_TA_PUNCH_12:                       # 1365
    move 0x84800000, 0x7F, 0
      frames 8, 9, 28
      attack 5, 0, 6, 32768, 0, 0x10000, 0, 0, 18, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TA_PUNCH_13:                       # 1589
    move 0x84800000, 0x7F, 0
      frames 8, 10, 28
      attack 6, 0, 8, 16384, 0, 0x4000000, 0, 0, 14
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_TA_PUNCH_14:                       # 1587
    move 0x84800000, 0x7F, 0
      frames 8, 9, 28
      attack 5, 0, 6, 0, 0, 0x10000, 0, 0, 14
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TKO_TA_KI_L:                       # 1366
    move 0x81800000, 0, 0
      frames 15, 16, 40
      attack 15, 7, 30, 0, 0x1555, 0x4020001
      cancel 13, 2, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

# No number leads here. The head of TA_DOWN_LOW_R (1197) with 48 and 49 for 44 and 45 in the jump,
# and of its events only the face: no effects, no lying down.
unused_TA_DOWN_LOW_R_alt:
    move 0x8E020100, 0, 0x7F
      jump 0, 2, 48, 49, 0.4, 0.0, 1.0
      break_fall 10, 1, 100
      turned -0x4000
      events
    at_face 1, 1
    at_end

move_GAT_GRA_BINTA:                     # 1367
    move 0x85840002, 0, 0, 0x20010000
      frames 27, 31, 60
      attack 5, 1, 26, 32768, 0, 0x60014, 6, 1, 15
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 0
    at_hand 19, 1, 0, 24
    at_sound 25, sd_motion4e_44
    at_no_status 31, 13
    at_no_state 40, 2
    at_hand 42, 0, 1, 52
    at_hand 42, 1, 1, 52
    at_end

# Also YOKE_R30 (1369), YOKE_L30_EP (2852), YOKE_R30_EP (2853).
move_YOKE_L30:                          # 1368
    move 0x84000000, 0, 0, 0x20
      frames 6, 15, 20
      events
    at_status 1, 3
    at_no_status 15, 3
    at_end

move_GUARD_ALL:                         # 1370
    move 0x85040000, 0, 0
      frames 1, 33, 50
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also SLIDING_DOWN_R (1372).
move_SLIDING_DOWN:                      # 1371
    move 0x8C020000, 0, 4
      jump 0, 3, 78, 79, 0.6, 0.0, 1.0
      break_fall 16, 9, 10
      events
    at_face 1, 1
    at_wall_hit 2, 1, M_DMY_TA_DOWN_B, 0
    at_wall_hit 77, 0, M_DMY_TA_DOWN_B, 0
    at_shake 80, 0.08
    at_effect 80, 5, 9
    at_lie_down 84
    at_status 84, 16
    at_end

move_SFUKKU_CANCEL:                     # 1373
    move 0x95000000, 0x7F, 0x80
      frames 1, 1, 24
      events
    at_sound 1, sd_motion4e_44
    at_end

move_BAHN_CAN_MDKI:                     # 1375
    move 0x84800000, 0, 0
      frames 18, 22, 52
      attack 14, 1, 26, 0, 0x4000, 0x6001C, 5
      blow_kind 0x80048000
      events
    at_trail 1, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 7, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_kaiten1_22
    at_end

move_BAHN_CAN_SYPU:                     # 1374
    move 0x94800000, 0, 0x80
      frames 19, 21, 50
      attack 26, 2, 24, 0, 0, 0x20019, 1
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 1, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_kaiten1_22
    at_end

move_CAN_SYORYU:                        # 1377
    move 0x91000000, 0x7F, 0x80
      frames 1, 1, 30
      events
    at_end

move_SY_WALK_F01:                       # 1378
    move 0x14200000, 0x81, 0x81
      frames 1, 18, 18
      stop

move_SY_WALK_B01:                       # 1379
    move 0x95300000, 0x82, 0x82
      frames 1, 24, 24
      stop

move_CAN_NAGU:                          # 2365
    move 0x81000000, 0x7F, 0
      frames 1, 1, 14
      events
    at_voice 1, 15
    at_end

move_CAN_KICK:                          # 1383
    move 0x81000000, 0x7F, 0
      frames 1, 4, 10
      events
    at_end

move_CAN_PK:                            # 1382
    move 0x81000000, 0x7F, 0
      frames 1, 1, 12
      events
    at_end

move_CAN_TOE_KICK:                      # 1381
    move 0x81000000, 0x7F, 0
      frames 1, 1, 13
      events
    at_end

move_CAN_PP_TOE:                        # 1380
    move 0x81000000, 0x7F, 0
      frames 1, 1, 18
      events
    at_end

move_CAN_PP_TOE2:                       # 2512
    move 0x81000000, 0x7F, 0
      frames 1, 1, 18
      events
    at_end

move_CAN_SY_KI:                         # 1384
    move 0x95000400, 0x7F, 0x80
      frames 1, 4, 20
      events
    at_flip_mirror 10
    at_end

move_YOKE_UPPER00:                      # 1386
    move 0x84800000, 0, 0
      frames 17, 21, 56
      attack 26, 1, 20, 0, 0, 0x2000A, 1, 5
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_end

move_YOKE_UPPER_SKI:                    # 1388
    move 0x84800000, 0, 0
      frames 12, 16, 48
      attack 15, 7, 30, 0, 0, 0x17, 5
      blow_kind 0x440000
      events
    at_sound 10, sd_kaiten1_22
    at_end

move_YOKE_UPPER_DSKI:                   # 1389
    move 0x94800000, 0, 0x80
      frames 38, 42, 78
      attack 38, 2, 22, 32768, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_hand 20, 1, 0, 35
    at_sound 36, sd_kaiten1_22
    at_hand 70, 1, 1, 115
    at_end

move_DBK_YOKE_LOW:                      # 1390
    move 0x94800000, 0, 0x80
      frames 15, 17, 50
      attack 14, 2, 10, 16384, 0, 0x10
      blow_kind 0x80010000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_kaiten1_22
    at_end

move_DBK_YOKE_MID:                      # 1391
    move 0x84800000, 0, 0
      frames 25, 27, 55
      attack 15, 1, 15, 0, 0, 0xA, 1
      cancel 23, 1, 15
      blow_kind 0x440000
      events
    at_sound 23, sd_kaiten1_22
    at_end

move_SY_KI_MDPU00:                      # 1392
    move 0x84800000, 0, 0
      frames 25, 27, 56
      attack 3, 1, 12, 0, 0, 0x40008
      events
    at_sound 23, sd_motion4e_44
    at_end

move_TS_YKZ_KI:                         # 1393
    move 0x84800000, 0, 0
      frames 18, 21, 45
      attack 14, 1, 25, 0, 0, 0x20017, 5
      blow_kind 0x80028000
      events
    at_voice 10, 0
    at_sound 16, sd_kaiten1_22
    at_end

move_BM_TA_PU00:                        # 1394
    move 0x81800000, 0, 0
      frames 11, 12, 22
      attack 26, 0, 15, 24576, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_BM_TA_PU10:                        # 1395
    move 0x81800000, 0, 0
      frames 13, 14, 26
      attack 26, 0, 15, 24576, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_BM_TA_PU11:                        # 1396
    move 0x81800000, 0, 0
      frames 14, 16, 40
      attack 27, 1, 19, 24576, 0, 0x11
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 2
    at_sound 12, sd_motion4e_44
    at_end

move_BM_SY_KI:                          # 1397
    move 0x94800000, 0x80, 0x80
      frames 16, 17, 46
      attack 15, 2, 15, 16384, 0, 3
      blow_kind 0x10000
      cancel 15, 1, 1
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_BM_TA_BBLOW:                       # 1400
    move 0x81800000, 0, 0
      frames 16, 17, 40
      attack 27, 1, 19, 16384, 0, 0x11
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 2
    at_sound 14, sd_motion4e_44
    at_end

move_BM_SYKI_KKT_BBLOW:                 # 1399
    move 0x81800000, 0, 0
      frames 18, 19, 40
      attack 27, 1, 19, 16384, 0, 0x11
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 2
    at_sound 16, sd_motion4e_44
    at_end

move_BM_SY_KI_KAKATO:                   # 1398
    move 0x81800400, 0, 0
      frames 29, 32, 58
      attack 14, 1, 32, 0, 0, 4, 10
      blow_kind 0x80440000
      events
    at_voice 18, 1
    at_sound 27, sd_kaiten1_22
    at_flip_mirror 50
    at_end

move_BM_TA_BBSTR:                       # 1401
    move 0x81800000, 0, 0
      frames 13, 15, 26
      attack 26, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_BM_SYK_KPP:                        # 1419
    move 0x81800000, 0, 0
      frames 15, 16, 26
      attack 26, 0, 12, 16384, 0, 0x10000, 0, 0, 0, 24
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 11, sd_motion4e_44
    at_end

move_BM_SYK_KPP6K:                      # 1420
    move 0x84800000, 0, 0
      frames 22, 23, 48
      attack 14, 1, 20, 16384, 0, 4
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_BM_SYK_KPP6KP:                     # 1421
    move 0x84800000, 0, 0
      frames 25, 26, 40
      attack 5, 0, 14, 16384, -0x1556, 0x4000000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 29, sd_motion4e_44
    at_end

move_BM_SYK_KPP6KP6P:                   # 1422
    move 0x84800000, 0, 0
      frames 12, 13, 30
      attack 6, 1, 14, 0, 0, 6, 10
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_BM_SYK_KPP6KP6PP:                  # 1423
    move 0x81800400, 0, 0, 0x20000000
      frames 28, 29, 60
      attack 26, 1, 30, 0, 0, 0x2001F, 5, 1
      blow_kind 0x80A00000
      events
    at_trail 1, 1, 255, 31, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 25, sd_motion4e_44
    at_no_state 40, 2
    at_flip_mirror 50
    at_end

move_DEF_SY_NAGE_N:                     # 1402
    move 0x85002400, 0, 0
      frames 10, 65, 65
      throw 30, M_DEF_SY_NAGE_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 11, 0, 1, 44
    at_hand 11, 1, 1, 44
    at_sound 40, sd_kaiten1_22
    at_state 60, 23
    at_flip_mirror 60
    at_end

move_DEF_SY_NAGE_Y:                     # 1403
    move 0x87001800, 0x80, 0
      frames 10, 80, 80
      lands_at 42, -0x8000
      choice 3, 43, M_TA_DOWN_BETA2
      events
    at_face 1, 1
    at_sound 42, sd_Khit1_22
    at_part_effect 42, 3
    at_state 60, 23
    at_status 60, 24
    at_end

move_HIJI_STR_TKO:                      # 1404
    move 0x81800000, 0, 0
      frames 9, 10, 30
      attack 27, 0, 24, 32768, 0, 0x20017, 5, 1
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 13, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 2, 255, 13, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_JNE_KI_MDPU:                       # 1405
    move 0x85800400, 0, 0
      frames 27, 30, 54
      attack 26, 1, 20, 0, 0x4000, 0x2001C, 5, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_trail 15, 1, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 15, 3, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_motion4e_44
    at_flip_mirror 40
    at_end

move_SOKUTEN_KICK:                      # 1406
    move 0x84800400, 0, 0
      frames 19, 23, 60
      attack 14, 1, 20, 0, 0, 0x4020019, 1
      blow_kind 0x40000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 1, 0
    at_hand 35, 1, 1, 60
    at_flip_mirror 50
    at_end

move_SOKUTEN_BROLLKI:                   # 1407
    move 0x8E880000, 0, 0
      frames 44, 47, 76
      attack 9, 3, 32, 0, 0, 0x30001
      turned -0x4000
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 14
    at_hand 1, 1, 1, 14
    at_voice 37, 1
    at_sound 44, sd_kaiten1_22
    at_sound 44, sd_kaiten1_22
    at_hand 56, 0, 0, 100
    at_hand 56, 1, 0, 100
    at_sound 58, sd_punchD_2_22
    at_sound 65, sd_punchD_2_22
    at_end

# Also UKG_DB_BACK (1410).
move_UKG_DB_FRONT:                      # 1408
    move 0x85000000, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_turning 1, 0
    at_status 1, 3
    at_status 1, 15
    at_turning 30, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

# Also UKG_DB_LEFT (1414).
move_UKG_DB_RIGHT:                      # 1412
    move 0x85000000, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_turning 1, 0
    at_status 1, 3
    at_status 1, 15
    at_turning 30, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

# Also UKG_DB_BACK_R (1411).
move_UKG_DB_FRONT_R:                    # 1409
    move 0x87000000, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_turning 1, 0
    at_status 1, 3
    at_status 1, 15
    at_turning 30, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

# Also UKG_DB_LEFT_R (1415).
move_UKG_DB_RIGHT_R:                    # 1413
    move 0x87000000, 0x7F, 0x80, 0x1020
      frames 1, 30, 40
      events
    at_turning 1, 0
    at_status 1, 3
    at_status 1, 15
    at_turning 30, 1
    at_no_status 30, 15
    at_state 30, 10
    at_end

move_TA_KICK02N_GRA:                    # 1418
    move 0x84800000, 0, 0
      frames 19, 21, 54
      attack 15, 1, 26, 0, 0, 0x14020001, 5, 1
      blow_kind 0x440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_kaiten1_22
    at_end

move_URAHIJI_MID00:                     # 1424
    move 0x84800000, 0, 0
      frames 23, 24, 40
      attack 5, 1, 14, 0, 0, 6, 10
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 5, 1, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 5, 3, 255, 23, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 21, sd_motion4e_44
    at_end

move_UHIJI_STRAIGHT:                    # 1425
    move 0x84800000, 0, 0
      frames 17, 19, 42
      attack 6, 1, 25, 0, 0, 0x2000F, 5, 0, 20
      blow_kind 0xA00000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_trail 1, 0, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 2, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_motion4e_44
    at_end

move_BAHN_KATA00:                       # 1431
    move 0x84800000, 0, 0
      frames 17, 20, 45
      attack 2, 1, 31, 0, 0, 0x10020014, 6, 0, 23
      events
    at_voice 1, 0
    at_sound 14, sd_motion4e_44
    at_end

move_PKY_YMPU_LSKI:                     # 1432
    move 0x94800000, 0x80, 0x80, 0x20
      frames 45, 49, 74
      attack 15, 2, 25, 0, 0, 0x30019, 1, 0, 14
      blow_kind 0x10000
      events
    at_turning 1, 0
    at_turning 30, 1
    at_voice 40, 0
    at_sound 43, sd_kaiten1_22
    at_end

move_GA_START60:                        # 1433
    move 0x84040002, 0, 0
      frames 10, 50, 60
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_no_status 50, 13
    at_end

move_GA_START40:                        # 1458
    move 0x84040002, 0, 0
      frames 10, 30, 36
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_no_status 7, 13
    at_end

move_GA_START40_ORG_EP:                 # 2914
    move 0x84040002, 0, 0
      frames 10, 30, 36
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_no_status 7, 13
    at_end

move_DEL_GA_START40_ORG_EP:             # 2975
    move 0x84040002, 0, 0
      frames 10, 30, 36
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 16
    at_no_status 7, 13
    at_end

move_GA_START40_SY:                     # 2915
    move 0x94040002, 0x80, 0x80
      frames 10, 30, 40
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_no_status 7, 13
    at_end

move_DEL_GA_START40_SY:                 # 2973
    move 0x94040002, 0x80, 0x80
      frames 10, 30, 40
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 16
    at_no_status 7, 13
    at_end

move_GA_START40_EP:                     # 2918
    move 0x84040002, 0, 0
      frames 10, 20, 32
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_no_status 12, 13
    at_end

move_DEL_GA_START40_EP:                 # 2974
    move 0x84040002, 0, 0
      frames 10, 20, 32
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 16
    at_no_status 12, 13
    at_end

move_GA_BINTA_HNY:                      # 1434
    move 0x85840002, 0, 0, 0x20010000
      frames 10, 13, 45
      attack 5, 1, 26, 32768, 0, 0x2001E, 9, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 1, 0
    at_sound 6, sd_motion4e_44
    at_no_status 10, 13
    at_no_state 23, 2
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_end

move_GA_UPPER:                          # 1436
    move 0x84840002, 0, 0, 0x20010000
      frames 10, 13, 46
      attack 6, 1, 22, 32768, 0, 0x60014, 6, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 8, sd_motion4e_44
    at_no_status 10, 13
    at_no_state 23, 2
    at_end

move_GA_STRAIGHT:                       # 1437
    move 0x84840002, 0, 0, 0x20010000
      frames 15, 16, 45
      attack 27, 1, 22, 32768, 0, 0x6000F, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 13, sd_motion4e_44
    at_no_status 15, 13
    at_no_state 26, 2
    at_end

move_GA_HIZA_MID:                       # 1438
    move 0x84840402, 0, 0, 0x20010000
      frames 10, 12, 44
      attack 8, 1, 22, 32768, 0, 0x60018, 5, 1
      blow_kind 0xC00
      events
    at_voice 1, 1
    at_sound 8, sd_kaiten1_22
    at_no_status 10, 13
    at_no_state 23, 2
    at_flip_mirror 40
    at_end

move_GA_BINTA_GRA:                      # 1435
    move 0x85840002, 0, 0, 0x20010000
      frames 10, 14, 50
      attack 5, 1, 26, 32768, 0, 0x60014, 6, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 1, 0
    at_sound 8, sd_motion4e_44
    at_no_status 10, 13
    at_no_state 25, 2
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_end

move_GA_HATAKI:                         # 1439
    move 0x84800000, 0, 0, 0x20000000
      frames 13, 14, 50
      attack 6, 1, 18, 0, 0, 0x20015, 9
      blow_kind 0x80200000
      events
    at_voice 1, 1
    at_sound 11, sd_motion4e_44
    at_no_state 26, 2
    at_end

move_GA_YT_MPU:                         # 1440
    move 0x85800000, 0, 0
      frames 13, 14, 50
      attack 27, 1, 20, 32768, -0x4000, 0x2001C, 5
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 11, sd_motion4e_44
    at_end

move_GA_HIJI:                           # 1441
    move 0x8C840002, 0, 0, 0x20010000
      frames 11, 13, 44
      attack 3, 1, 27, 32768, 0, 0x6001E, 5, 1
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 10, sd_motion4e_44
    at_no_status 10, 13
    at_no_state 23, 2
    at_end

move_GA_SKI_LOW:                        # 1447
    move 0x94800000, 0x80, 0x80
      frames 22, 26, 60
      attack 15, 2, 25, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_sound 20, sd_kaiten1_22
    at_end

move_GA_URAKEN_MID:                     # 1443
    move 0x84800000, 0, 0
      frames 23, 24, 40
      attack 6, 1, 14, 0, 0, 4
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 21, sd_motion4e_44
    at_end

move_GA_URAKEN_HIJI:                    # 1446
    move 0x84800000, 0, 0
      frames 19, 21, 45
      attack 3, 1, 15, 32768, 0, 4
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 1
    at_sound 17, sd_motion4e_44
    at_end

move_GA_SKICK:                          # 1444
    move 0x85840002, 0, 0, 0x20010000
      frames 19, 21, 57
      attack 10, 1, 22, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x28000
      events
    at_voice 1, 0
    at_sound 10, sd_kaiten1_22
    at_no_status 12, 13
    at_no_state 24, 2
    at_end

move_JNE_BB_UPPER:                      # 1451
    move 0x85800400, 0, 0
      frames 25, 28, 55
      attack 6, 1, 20, 0, 0, 0x20014, 6, 5
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 14, 2
    at_sound 21, sd_motion4e_44
    at_flip_mirror 30
    at_end

move_KICK_TKO_01:                       # 1442
    move 0x8C800000, 0, 0
      frames 15, 18, 48
      attack 9, 1, 20, 32768, 0, 0x10020014, 6, 0, 20
      events
    at_effect 9, 0x20003, 9
    at_sound 11, sd_kaiten1_22
    at_end

move_HIKI_MDKI01:                       # 1449
    move 0x84800400, 0, 0
      frames 15, 17, 48
      attack 15, 1, 20, 0, 0, 4
      blow_kind 0x28000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_BARU_JUMP:                         # 1968
    move 0x8080000, 0, 0, 0x400000
      frames 1, 66, 75
      jump 0, 15, 50, 65, 1.02, 0.0, 1.0
      events
    at_effect 10, 0x80, 9
    at_effect 20, 0x40, 9
    at_no_state 50, 9
    at_end

move_KABE_JUMP:                         # 1460
    move 0x8080000, 0x7F, 0, 0x400000
      frames 1, 60, 75
      jump 0, 9, 20, 65, 1.02, 0.0, 1.0
      events
    at_turn 9, -0x8000
    at_no_state 20, 9
    at_end

move_JU_KA_UP1:                         # 1459
    move 0xA080000, 0x7F, 0x7F, 0x400001
      frames 1, 20, 30
      jump 0, 1, 30, 30, 1.15, 0.0, 1.0
      stop

move_JUL_SKI_LOW:                       # 1456
    move 0x8C880000, 0x7F, 0x80
      frames 20, 22, 52
      attack 15, 2, 15, 0, 0, 0x10010
      jump 0, 1, 2, 7, 1.5, 0.0, 1.0
      events
    at_status 10, 3
    at_sound 18, sd_kaiten1_22
    at_end

move_JUL_SKI_MID:                       # 1457
    move 0x8C880000, 0x7F, 0x80
      frames 12, 13, 38
      attack 15, 1, 15, 32768, 0, 0x3000E
      jump 0, 1, 2, 3, 1.5, 0.0, 1.0
      events
    at_status 6, 3
    at_sound 8, sd_kaiten1_22
    at_end

move_HIJI_DE_UPPER:                     # 1461
    move 0x84800400, 0, 0
      frames 16, 18, 45
      attack 3, 1, 35, 32768, 0, 0x20014, 6, 1
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_flip_mirror 20
    at_end

move_SAKA_HIZA_N:                       # 1476
    move 0x87002800, 0, 0
      frames 10, 120, 120
      throw 40, M_SAKA_HIZA_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 75, sd_kaiten1_22
    at_state 112, 23
    at_end

# Also DMY_SAKA_HIZA_Y (2756).
move_SAKA_HIZA_Y:                       # 1480
    move 0x87021100, 0, 0x7F
      lands_at 77, -0x8000
      events
    at_face 1, 1
    at_throw_camera 16, 17, 0, 1
    at_sound 77, sd_Down05_16
    at_effect 77, 5, 9
    at_part_effect 78, 3
    at_sound 78, sd_Khit1_22
    at_state 112, 23
    at_end

move_PNUT_CRASH_N:                      # 1462
    move 0x87002800, 0, 0
      frames 10, 155, 155
      throw 50, M_PNUT_CRASH_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 6
    at_sound 77, sd_Khit6_22
    at_state 140, 23
    at_end

move_PNUT_CRASH_Y:                      # 1473
    move 0x85021000, 0, 4
      lands_at 83
      events
    at_face 1, 1
    at_throw_camera 16, 20, 0, 1
    at_sound 83, sd_Down05_16
    at_state 140, 23
    at_status 150, 24
    at_sound 153, sd_Down05_16
    at_status 170, 16
    at_end

move_WIND_BRK_N:                        # 1474
    move 0x87002800, 0, 0
      frames 10, 109, 109
      throw 60, M_WIND_BRK_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x1000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_state 100, 23
    at_end

move_DMY_WIND_BRK_N:                    # 2793
    move 0x87002800, 0, 0
      frames 10, 109, 109
      throw 60, M_DMY_WIND_BRK_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_state 100, 23
    at_end

# Also DMY_WIND_BRK_Y (2794), DMY_KU_WIND_BRK_Y (2896).
move_WIND_BRK_Y:                        # 1484
    move 0x87021000, 0, 4
      lands_at 70, 0x4000
      events
    at_face 1, 1
    at_sound 70, sd_Down05_16
    at_sound 96, sd_Down05_16
    at_effect 96, 5, 9
    at_state 100, 23
    at_end

move_G_SUIHE_N:                         # 1465
    move 0x87002800, 0, 0
      frames 10, 110, 110
      throw 50, M_G_SUIHE_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 1
    at_end

move_G_SUIHE_Y:                         # 1470
    move 0x85021000, 0, 4
      lands_at 26
      events
    at_face 1, 1
    at_sound 60, sd_Down05_16
    at_effect 61, 5, 9
    at_end

move_J_BRAIN_N:                         # 1477
    move 0x85002800, 0, 0
      frames 10, 140, 140
      throw 53, M_J_BRAIN_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_sound 33, sd_kaiten1_22
    at_sound 70, sd_Khit6_22
    at_state 100, 23
    at_end

move_J_BRAIN_Y:                         # 1481
    move 0x85021000, 0, 4
      lands_at 69
      events
    at_face 1, 1
    at_sound 69, sd_Down05_16
    at_effect 69, 5, 9
    at_state 100, 23
    at_end

move_WHIP_N:                            # 1466
    move 0x87002800, 0, 0
      frames 10, 90, 90
      throw 40, M_WHIP_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 3
    at_sound 40, sd_bakuten1_22
    at_state 54, 23
    at_end

# Also DMY_WHIP_Y (2792).
move_WHIP_Y:                            # 1471
    move 0x87021100, 0, 0x7F
      lands_at 48, -0x8000
      events
    at_face 1, 1
    at_sound 48, sd_Down05_16
    at_effect 48, 5, 9
    at_state 54, 23
    at_end

move_FACE_S_N:                          # 1464
    move 0x85002800, 0, 0
      frames 10, 120, 120
      throw 45, M_FACE_S_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 115, 23
    at_end

# Also DMY_FACE_S_Y (2722).
move_FACE_S_Y:                          # 1469
    move 0x87021100, 0, 0x7F
      lands_at 59, -0x8000
      events
    at_face 1, 1
    at_sound 46, sd_bakuten1_22
    at_sound 59, sd_Down05_16
    at_effect 59, 5, 9
    at_state 115, 23
    at_end

move_BWALL_FACE_N:                      # 1479
    move 0x87002800, 0, 0
      frames 10, 155, 155
      throw 35, M_BWALL_FACE_Y, -0x8000, 20, 30
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 0x1000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 88, sd_punchD_2_22
    at_sound 119, sd_Khit6_22
    at_state 137, 23
    at_end

move_BWALL_FACE_Y:                      # 1483
    move 0x87021100, 0, 0x7F
      lands_at 123, -0x8000
      events
    at_face 1, 1
    at_unused 53, 36
    at_sound 53, sd_Net1e_22
    at_hurt 53, 25
    at_sound 129, sd_kaiten1_22
    at_sound 123, sd_Down05_16
    at_effect 123, 5, 9
    at_state 137, 23
    at_end

move_FWALL_DDT_N:                       # 1475
    move 0x85022900, 0, 0x7F
      frames 10, 115, 115
      throw 50, M_FWALL_DDT_Y, 0, 10, 30
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_sound 31, sd_punchD_2_22
    at_lie_down 78
    at_status 78, 16
    at_state 78, 23
    at_end

move_FWALL_DDT_Y:                       # 1485
    move 0x85021000, 0, 4
      lands_at 71
      events
    at_face 1, 1
    at_throw_camera 16, 16, 0, 1
    at_sound 57, sd_bakuten1_22
    at_sound 71, sd_Down05_16
    at_effect 71, 5, 9
    at_state 78, 23
    at_end

move_DIVERS_SUPLEX_N:                   # 1463
    move 0x87002800, 0, 0
      frames 10, 90, 190
      throw 55, M_DIVERS_SUPLEX_Y, -0x8000, 20, 60
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_state 30, 9
    at_sound 60, sd_Khit6_22
    at_no_state 135, 9
    at_state 176, 23
    at_end

move_DIVERS_SUPLEX_Y:                   # 1472
    move 0x85021100, 0, 0x7F
      lands_at 153, -0x8000
      events
    at_face 1, 1
    at_state 30, 9
    at_no_state 135, 9
    at_sound 153, sd_Down05_16
    at_effect 153, 5, 9
    at_state 176, 23
    at_turn 180, -0x8000
    at_end

move_V_BRAIN_N:                         # 1478
    move 0x87022800, 0, 4
      frames 10, 164, 164
      throw 47, M_V_BRAIN_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_status 103, 16
    at_state 103, 23
    at_end

# Also DMY_V_BRAIN_Y (2790).
move_V_BRAIN_Y:                         # 1482
    move 0x85021000, 0, 4
      lands_at 103
      events
    at_face 1, 1
    at_throw_camera 16, 23, 0, 1
    at_sound 103, sd_Down05_16
    at_effect 103, 5, 9
    at_state 103, 23
    at_end

move_KO_BU_SHI_N:                       # 1468
    move 0x87002800, 0, 0
      frames 10, 145, 145
      throw 50, M_KO_BU_SHI_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_end

move_KO_BU_SHI_Y:                       # 1467
    move 0x85021100, 0, 0x7F
      lands_at 50
      events
    at_face 1, 1
    at_sound 48, sd_Phit6_16
    at_sound 124, sd_Down05_16
    at_end

move_FP_DE:                             # 1493
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 93, sd_motion4e_44
    at_end

move_FP_GIRL:                           # 1529
    move 0x4400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RENT_START:                        # 1490
    move 0x4400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SIBA_START:                        # 1491
    move 0x4400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_UBAN_APPEAR:                       # 1556
    move 0x4400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HUN_AD:                            # 1492
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 8
    at_sound 46, sd_motion4e_44
    at_sound 62, sd_motion4e_44
    at_end

move_BM_WIN02:                          # 1566
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 58, 8
    at_sound 68, sd_kaiten1_22
    at_end

# Also W_POSE_CAP_04 (1572).
move_W_POSE_CAP_04R:                    # 1500
    move 0x84400000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_end

move_LAU_WIN_242_VF3:                   # 1505
    move 0x84400000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 0, 20
    at_hand 1, 1, 0, 20
    at_voice 65, 9
    at_end

move_PKY_KATI1_N:                       # 1509
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 18, sd_kaiten1_22
    at_voice 35, 8
    at_sound 60, sd_Khit6_22
    at_end

move_PKY_KATI4_N:                       # 1511
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 30, sd_kaiten1_22
    at_voice 37, 9
    at_sound 38, sd_Khit6_22
    at_sound 104, sd_motion4e_44
    at_end

move_PKY_KATI3_N:                       # 1510
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 35, 9
    at_sound 56, sd_kaiten1_22
    at_sound 98, sd_motion4e_44
    at_end

move_GRE_KATI3:                         # 1574
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 28, sd_kaiten1_22
    at_voice 30, 8
    at_end

move_GRE_KATI1:                         # 1553
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 2, sd_kaiten1_22
    at_voice 10, 8
    at_sound 58, sd_kaiten1_22
    at_end

move_TO_WP_02:                          # 1567
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 50, sd_kaiten1_22
    at_voice 54, 8
    at_end

move_TO_WP_01:                          # 1546
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 38, sd_kaiten1_22
    at_voice 42, 8
    at_end

move_UBAN_WIN:                          # 1497
    move 0x4400000, 0, 0
      events
    at_face 1, 3
    at_end

move_W_POSE_06_VF3:                     # 1518
    move 0x84400000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 10, 0, 0, 160
    at_hand 10, 1, 0, 160
    at_voice 70, 8
    at_end

move_SIBA_WIN_01:                       # 1519
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SIBA_WIN_02:                       # 1530
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HUN_WIN_01:                        # 1527
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 8
    at_sound 38, sd_kaiten1_22
    at_sound 48, sd_motion4e_44
    at_sound 70, sd_Khit6_22
    at_end

move_HUN_WIN_03:                        # 1539
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 30, 9
    at_sound 66, sd_motion4e_44
    at_end

move_RENT_WIN_01:                       # 1565
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 60, 1, 0, 70
    at_end

move_RENT_WIN_02:                       # 1545
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SANM_WIN1:                         # 1551
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 30, sd_Khit6_22
    at_voice 40, 8
    at_sound 50, sd_kaiten1_22
    at_end

move_SANM_WIN2:                         # 1579
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 30, 9
    at_sound 33, sd_kaiten1_22
    at_sound 40, sd_motion4e_44
    at_sound 59, sd_Khit6_22
    at_end

move_SANM_WIN3:                         # 1564
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 16, sd_motion4e_44
    at_sound 44, sd_Khit6_22
    at_voice 48, 10
    at_sound 50, sd_motion4e_44
    at_end

move_DOM_WIN_021:                       # 1531
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 68, sd_Khit6_22
    at_sound 75, sd_kaiten1_22
    at_voice 90, 9
    at_end

move_DOM_WIN_01:                        # 1570
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 68, 8
    at_sound 70, sd_kaiten1_22
    at_end

move_DOM_WIN_03:                        # 1552
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 70, 8
    at_sound 75, sd_kaiten1_22
    at_end

move_VIC_POSE_00_VF3:                   # 1555
    move 0x80000000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 60
    at_hand 1, 1, 1, 60
    at_face 50, 3
    at_sound 66, sd_Thunder1_22
    at_sound 86, sd_Thunder2_22
    at_end

move_W_POSE_15_VF3:                     # 1577
    move 0x80000000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 60
    at_hand 1, 1, 1, 60
    at_face 80, 3
    at_voice 90, 8
    at_end

move_RAX_KATI3:                         # 1575
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 41, sd_kaiten1_22
    at_voice 68, 10
    at_sound 70, sd_kaiten1_22
    at_end

move_RAX_KATI2:                         # 1562
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 9
    at_sound 28, sd_Khit6_22
    at_sound 52, sd_kaiten1_22
    at_end

move_RAX_KATI1:                         # 1554
    move 0x4400000, 0, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 40, 8
    at_sound 46, sd_kaiten1_22
    at_end

move_W_POSE_PAI_N01:                    # 1507
    move 0x80000000, 0x7F, 0x7F
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_hand 25, 0, 0, 55
    at_voice 122, 11
    at_end

move_FP_JAN:                            # 1584
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_FP_GRA:                            # 1580
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_FP_HNY:                            # 1585
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_FP_TKO:                            # 1582
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_FP_PKY:                            # 1586
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_FP_RAX:                            # 1581
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_FP_SAN:                            # 1583
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TOM_NAGE_02_N:                     # 1547
    move 0x85002800, 0, 0
      frames 10, 63, 85
      throw 15, M_TOM_NAGE_02_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 10, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_sound 35, sd_cannon02_16
    at_hand 76, 0, 1, 85
    at_hand 76, 1, 1, 85
    at_end

move_TOM_NAGE_02_Y:                     # 1534
    move 0x84021000, 0, 4
      lands_at 62
      events
    at_face 1, 1
    at_part_effect 35, 1
    at_sound 62, sd_Down05_16
    at_effect 62, 5, 9
    at_end

move_TOM_NAGE2_02_N:                    # 1560
    move 0x85002000, 0x7F, 0
      frames 10, 117, 117
      throw 20, M_TOM_NAGE2_02_Y, 0, 0, 10
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_hand 32, 0, 1, 42
    at_hand 32, 1, 1, 42
    at_voice 42, 0
    at_state 48, 23
    at_end

move_TOM_NAGE2_02_Y:                    # 1522
    move 0x8D021000, 0x7F, 4
      lands_at 56
      break_fall 52, 1, 999, 15
      events
    at_face 1, 1
    at_sound 46, sd_ArmerBreak01
    at_hurt 46, 8
    at_part_effect 46, 3
    at_state 48, 23
    at_sound 56, sd_Down05_16
    at_effect 56, 5, 9
    at_end

move_TOM_NAGE2_03_N:                    # 1561
    move 0x87002C00, 0x7F, 0
      frames 10, 220, 220
      throw 28, M_TOM_NAGE2_03_Y, -0x8000, 0, 10
      answer M_TOM_FB_03_SK_Y, 15, 10, 0x40001000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 6
    at_sound 82, sd_kaiten1_22
    at_flip_mirror 97
    at_sound 107, sd_Down05_16
    at_state 177, 23
    at_hand 210, 0, 1, 220
    at_hand 210, 1, 1, 220
    at_end

move_TOM_NAGE2_03_Y:                    # 1523
    move 0x87021000, 0x7F, 4
      lands_at 101, -0x8000
      events
    at_effect 1, 5, 9
    at_face 1, 1
    at_sound 101, sd_Down05_16
    at_effect 101, 5, 9
    at_state 177, 23
    at_end

move_TOM_NAGE2_04_N:                    # 1558
    move 0x87002800, 0x7F, 0
      frames 10, 218, 218
      throw 28, M_TOM_NAGE2_04_Y, -0x8000, 0, 10
      answer M_TOM_FB_03_SK_Y, 15, 10, 0x40002000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_hand 185, 0, 1, 195
    at_hand 185, 1, 1, 195
    at_end

move_TOM_NAGE2_04_Y:                    # 1520
    move 0x87021000, 0x7F, 4
      lands_at 112, -0x8000
      events
    at_effect 1, 5, 9
    at_face 1, 1
    at_sound 112, sd_Down05_16
    at_effect 112, 5, 9
    at_end

move_TOM_NAGE2_05_N:                    # 1559
    move 0x87002800, 0x7F, 0
      frames 10, 160, 160
      throw 20, M_TOM_NAGE2_05_Y, -0x8000, 0, 10
      answer M_TOM_FB_03_SK_Y, 15, 10, 0x40008000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_state 90, 23
    at_hand 137, 0, 1, 147
    at_hand 137, 1, 1, 147
    at_end

move_TOM_NAGE2_05_Y:                    # 1521
    move 0x8F021100, 0x7F, 0x7F
      lands_at 136, -0x6000
      break_fall 132, 1, 999, 15
      events
    at_effect 1, 5, 9
    at_face 1, 1
    at_sound 82, sd_Khit1_22
    at_sound 82, sd_cannon02_16
    at_hurt 82, 13
    at_part_effect 82, 1
    at_state 90, 23
    at_wall_hit 91, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 105, 0, M_DMY_TA_DOWN_B, 0
    at_sound 136, sd_Down05_16
    at_effect 136, 5, 9
    at_status 137, 16
    at_end

move_TOM_FB_02_N:                       # 1548
    move 0x85002000, 0x7F, 0
      frames 10, 102, 173
      throw 15, M_TOM_FB_02_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_sound 55, sd_kaiten1_22
    at_hand 86, 1, 0, 95
    at_hand 86, 0, 0, 95
    at_state 103, 23
    at_sound 127, sd_Khit6_22
    at_hand 163, 0, 1, 173
    at_hand 163, 1, 1, 173
    at_end

move_TOM_FB_02_Y:                       # 1535
    move 0x85021000, 0x7F, 4
      lands_at 150
      break_fall 146, 1, 999, 10
      events
    at_face 1, 1
    at_hurt 101, 13
    at_part_effect 101, 3
    at_sound 101, sd_ArmerBreak01
    at_state 103, 23
    at_sound 150, sd_Down05_16
    at_effect 150, 5, 9
    at_end

move_TOM_FB_03_N:                       # 1549
    move 0x87002000, 0x7F, 0
      frames 10, 125, 180
      throw 23, M_TOM_FB_03_Y, -0x8000, 0, 10
      answer M_TOM_FB_SK_Y, 15, 10, 0x40003000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_voice 114, 4
    at_state 151, 23
    at_hand 170, 0, 1, 180
    at_hand 170, 1, 1, 180
    at_end

move_TOM_FB_03_Y:                       # 1536
    move 0x85021100, 0x7F, 0x7F
      lands_at 124
      events
    at_face 1, 1
    at_sound 120, sd_kaiten1_22
    at_sound 124, sd_Down05_16
    at_effect 125, 5, 9
    at_state 151, 23
    at_end

move_TOM_FB_04_N:                       # 1550
    move 0x85002000, 0x7F, 0
      frames 10, 313, 313
      throw 15, M_TOM_FB_04_Y, 0, 0, 10
      answer M_TOM_FB_SK_Y, 15, 10, 0x40003000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 4
    at_sound 51, sd_kaiten1_22
    at_sound 124, sd_kaiten1_22
    at_voice 183, 6
    at_sound 248, sd_kaiten1_22
    at_state 300, 23
    at_hand 300, 0, 1, 313
    at_hand 300, 1, 1, 313
    at_end

move_TOM_FB_04_Y:                       # 1537
    move 0x85021100, 0x7F, 0x7F
      lands_at 251
      events
    at_face 1, 1
    at_sound 54, sd_ArmerBreak01
    at_hurt 54, 14
    at_part_effect 54, 3
    at_hurt 127, 14
    at_part_effect 127, 1
    at_sound 127, sd_ArmerBreak01
    at_sound 251, sd_Down05_16
    at_effect 251, 5, 9
    at_state 300, 23
    at_end

move_AK_TA_KAMAE_FV2:                   # 1515
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RAX_TA_KAMAE_01:                   # 1516
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRACE_TA_KAMAE_01:                 # 1538
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TECHNO_TA_KAMAE_01:                # 1576
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SANMAN_TA_KAMAE_01:                # 1541
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_MAHLER_TA_KAMAE_01:                # 1571
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TOKIO_TA_KAMAE_01:                 # 1499
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PICKY_TA_KAMAE_01:                 # 1498
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_JANE_TA_KAMAE_01:                  # 1544
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRA_TA_SY_FV2:                     # 1486
    move 0x30000000, 0, 0x80
      stop

move_SUN_TA_SY_FV2:                     # 1487
    move 0x30000000, 0, 0x80
      stop

move_RAX_TA_SY_FV2:                     # 1488
    move 0x30000000, 0, 0x80
      stop

move_PYK_TA_SY_FV2:                     # 1489
    move 0x30000000, 0, 0x80
      stop

move_TECNO_TA_SY_FV2:                   # 1494
    move 0x30000000, 0, 0x80
      stop

move_JANE_TA_SY_FV2:                    # 1495
    move 0x30000000, 0, 0x80
      stop

move_TOKIO_TA_SY_FV2:                   # 1496
    move 0x30000000, 0, 0x80
      stop

move_MAHLER_TA_SY_FV2:                  # 1502
    move 0x30000000, 0, 0x80
      stop

move_RAX_GU_TA_ST_FV2:                  # 1501
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TOKIO_GU_TA_ST_FV2:                # 1503
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PYK_GU_TA_ST_FV2:                  # 1504
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SUN_GU_TA_ST_FV2:                  # 1506
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_JANE_GU_TA_ST_FV2:                 # 1532
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRACE_GU_TA_ST_FV2:                # 1563
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SUN_GU_TA_EN_FV2:                  # 1512
    move 0x20000000, 3, 0
      stop

move_TOKIO_GU_TA_EN_FV2:                # 1513
    move 0x20000000, 3, 0
      stop

move_PYK_GU_TA_EN_FV2:                  # 1514
    move 0x20000000, 3, 0
      stop

move_RAX_GU_TA_EN_FV2:                  # 1517
    move 0x20000000, 3, 0
      stop

move_JANE_GU_TA_EN_FV2:                 # 1533
    move 0x20000000, 3, 0
      stop

move_TECHNO_GU_TA_EN_FV2:               # 1557
    move 0x20000000, 3, 0
      stop

move_GRACE_GU_TA_EN_FV2:                # 1569
    move 0x20000000, 3, 0
      stop

move_PYK_SY_TA_FV2:                     # 1524
    move 0x20000000, 0x80, 0
      stop

move_RAX_SY_TA_FV2:                     # 1525
    move 0x20000000, 0x80, 0
      stop

move_SUN_SY_TA_FV2:                     # 1526
    move 0x20000000, 0x80, 0
      stop

move_GRA_SY_TA_FV2:                     # 1528
    move 0x20000000, 0x80, 0
      stop

move_TECNO_SY_TA_FV2:                   # 1540
    move 0x20000000, 0x80, 0
      stop

move_JANE_SY_TA_FV2:                    # 1542
    move 0x20000000, 0x80, 0
      stop

move_TOKIO_SY_TA_FV2:                   # 1543
    move 0x20000000, 0x80, 0
      stop

move_MAHLER_SY_TA_FV2:                  # 1578
    move 0x20000000, 0x80, 0
      stop

move_TECHNO_GU_TA_SY_FV2:               # 1568
    move 0x30040000, 0, 0x83
      next_move 0x7FFB
      stop

move_TECHNO_GU_SY_TA_FV2:               # 1508
    move 0x20040000, 0x80, 3
      next_move 0x7FFC
      stop

move_TECHNO_GU_TA_FV2:                  # 1573
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_BAN_TA_GUARD:                      # 1591
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_BAN_TA_GUARD_F:                    # 1592
    move 0x4240000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_BAN_TA_GUARD_B:                    # 1593
    move 0x4340000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HNY_GU_TA_WALKF:                   # 1639
    move 0x4240000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HNY_GU_TA_WALKB:                   # 1640
    move 0x4340000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TKO_GU_TA:                         # 1750
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TKO_GU_WALKF:                      # 1748
    move 0x4240000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TKO_GU_WALKB:                      # 1746
    move 0x4340000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also SY_PU_SY_SKI (1590).
move_PU_SY_SKI:                         # 1588
    move 0x94800000, 0x80, 0x80
      frames 23, 26, 60
      attack 15, 2, 15, 0, 0, 0x30010, 7, 0, 21
      blow_kind 0x1000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 13, 0
    at_sound 19, sd_kaiten1_22
    at_end

move_SAN_PP:                            # 1622
    move 0x85800000, 0, 0
      frames 15, 20, 44
      attack 27, 1, 12, 32768, 0, 0x15, 9, 0, 24
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 10, 1
    at_sound 12, sd_motion4e_44
    at_end

move_SAN_PPP:                           # 1624
    move 0x84800000, 0, 0
      frames 22, 26, 60
      attack 40, 1, 30, 0, 0, 0x20015, 9
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_trail 13, 0, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 13, 1, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 18, 2
    at_sound 20, sd_motion4e_44
    at_end

move_B_HIZA_04_N:                       # 1623
    move 0x85002000, 0, 0
      frames 10, 120, 120
      throw 40, M_B_HIZA_04_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_state 103, 23
    at_end

move_B_HIZA_04_Y:                       # 1621
    move 0x85021100, 0, 0x7F
      lands_at 71
      events
    at_face 1, 1
    at_sound 30, sd_Khit1_22
    at_part_effect 30, 1
    at_hurt 30, 30
    at_sound 71, sd_Down05_16
    at_effect 71, 5, 9
    at_state 103, 23
    at_end

move_DOWN_HEAD:                         # 1596
    move 0x84800000, 0, 0
      frames 23, 24, 60
      attack 17, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 21, sd_motion4e_44
    at_end

move_SLIP_ELBO:                         # 1620
    move 0x84800000, 0, 0
      frames 16, 17, 45
      .ifdef FVIPERS2O
      attack 4, 1, 19, 0, 0, 0x10011
      .else
      attack 4, 1, 16, 0, 0, 0x10011
      .endif
      blow_kind 0x84000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 14, sd_motion4e_44
    at_end

move_SLIP_ELBO_ELBO:                    # 1635
    move 0x85800000, 0, 0
      frames 17, 18, 40
      .ifdef FVIPERS2O
      attack 5, 0, 24, 0, 0, 0x400002B
      .else
      attack 5, 0, 14, 0, 0, 0x400002B
      .endif
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_motion4e_44
    at_end

move_SLIP_ELBO_ELBO_DP:                 # 1599
    move 0x87800000, 0, 0
      frames 10, 14, 32
      .ifdef FVIPERS2O
      attack 27, 1, 19, 49152, 0, 0x1B, 10, 0, 0, 24
      .else
      attack 27, 1, 8, 49152, 0, 0x1B, 10, 0, 0, 24
      .endif
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 16, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_sound 8, sd_motion4e_44
    at_state 20, 22
    at_no_state 39, 22
    at_end

move_DOWN_ELBO:                         # 1619
    move 0x84820000, 0, 4
      frames 29, 31, 50
      attack 26, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 27, sd_motion4e_44
    at_turn 30, -0x8000
    at_lie_down 30
    at_end

move_RUN_SHOULDER:                      # 1617
    move 0x84800000, 0, 0, 0x20000000
      frames 17, 22, 52
      attack 1, 1, 32, 0, 0, 0xA0012, 5, 0, 31
      events
    at_voice 1, 3
    at_sound 14, sd_motion4e_44
    at_no_state 36, 2
    at_end

move_SOKU_K:                            # 1612
    move 0x84800000, 0, 0
      frames 14, 18, 48
      attack 15, 1, 24, 0, 0, 0x20014, 6, 5
      blow_kind 0x440000
      events
    at_effect 8, 0x10003, 9
    at_voice 8, 0
    at_sound 12, sd_kaiten1_22
    at_end

move_MYO_PANDE_NERYOCHAGI:              # 1597
    move 0x81800000, 0, 0
      frames 19, 22, 50
      attack 15, 1, 20, 0, 0, 0x4001B, 10, 0, 24
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 15, 0
    at_sound 17, sd_kaiten1_22
    at_end

move_L_HOOK:                            # 1627
    move 0x84800000, 0, 0
      frames 13, 15, 34
      attack 6, 1, 24, 0, 0, 0x404002B, 0, 0, 19
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_L_HOOK2UPPER:                      # 1598
    move 0x85800000, 0, 0
      frames 13, 15, 40
      attack 5, 1, 20, 0, 0, 0x2000A, 1, 5, 23
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 11, sd_motion4e_44
    at_end

move_TOAKICK:                           # 1610
    move 0x84800000, 0, 0
      frames 15, 17, 46
      attack 15, 1, 25, 0, 0, 0x2000A, 1
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_voice 8, 0
    at_sound 12, sd_kaiten1_22
    at_end

move_LOWKICK:                           # 1604
    move 0x94800000, 0x80, 0x80
      frames 10, 11, 46
      attack 15, 2, 15, 0, 0, 3
      blow_kind 0x10000
      cancel 15, 1, 1
      events
    at_effect 1, 0x10003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_LOW_HIKICK:                        # 1618
    move 0x84800000, 0x7F, 0
      frames 16, 18, 45
      attack 14, 7, 20, 16384, 0, 1
      blow_kind 0x80440000
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_HANY_GU_SY_ST:                     # 1637
    move 0x50040000, 0x80, 0x83
      next_move 0x7FFB
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_HANY_GU_SY:                        # 1636
    move 0x10040000, 0x83, 0x83
      frames 1, 4, 80
      next_move 0x7FFF
      stop

move_HANY_GU_SY_EN:                     # 1638
    move 0x30000000, 0x83, 0x80
      stop

move_BUKI_TRANS:                        # 1641
    move 0x84800000, 0, 0, 0x20000000
      frames 25, 26, 70
      attack 5, 1, 40, 0, 0, 0xA000F, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 30, 2
    at_weapon 60, 0, 18
    at_end

# Also TOKIO_OPEN_POSE_C_02 (2612).
move_TOKIO_OPEN_POSE_C:                 # 1642
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 22, 0, 4, 32
    at_hand 41, 0, 1, 51
    at_sound 55, sd_motion4e_44
    at_hand 100, 1, 2, 110
    at_hand 140, 1, 1, 150
    at_end

move_SAN_OPEN_POSE_A:                   # 1643
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_sound 113, sd_Slap_22
    at_sound 124, sd_Slap_22
    at_end

move_JANE_OPEN_POSE_C:                  # 1645
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 82, sd_Loading00_11
    at_end

move_JANE_OPEN_POSE_A:                  # 1646
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 42, sd_submission01_22
    at_sound 63, sd_submission01_22
    at_end

move_BM_BB_UPPER:                       # 1647
    move 0x85800000, 0, 0
      frames 17, 21, 45
      attack 5, 1, 15, 0, 0, 0x20014, 6, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 15, sd_motion4e_44
    at_end

move_RUN_BREAK:                         # 1609
    move 0x24200000, 0x7F, 0
      events
    at_end

move_RUN_SPIN_KICK:                     # 1595
    move 0x96800000, 0x7F, 0, 0x20000000
      frames 23, 27, 65
      attack 38, 2, 25, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_sound 20, sd_kaiten1_22
    at_no_status 27, 3
    at_no_state 34, 2
    at_end

move_KUBI_K01:                          # 1602
    move 0x94800000, 0, 0x7F
      frames 26, 29, 65535
      attack 38, 1, 20, 32768, 0, 0x20014, 6, 0, 24
      next_move M_NE_KUBI_K2
      events
    at_sound 24, sd_kaiten1_22
    at_no_status 29, 3
    at_end

move_KUBI_K02:                          # 1608
    move 0x96800000, 0x7F, 0x80
      frames 26, 29, 80
      attack 38, 1, 30, 32768, 0, 0x20014, 6
      events
    at_sound 24, sd_kaiten1_22
    at_no_status 29, 3
    at_end

move_KNEELKICK:                         # 1615
    move 0x8C800000, 0, 0
      frames 35, 38, 65
      attack 14, 1, 35, 0, 0, 0xA0013, 9
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 15, 3
    at_sound 30, sd_motion4e_44
    at_turn 40, -0x8000
    at_end

move_LOW_JAB_A:                         # 1626
    move 0x94800000, 0x80, 0x80
      frames 8, 9, 24
      attack 5, 6, 10, 0, 0, 0x10002
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_LOW_JAB_B:                         # 1628
    move 0x94800000, 0x80, 0x80
      frames 9, 10, 24
      attack 5, 6, 10, 0, 0, 0x10002
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_TAKA_P:                            # 1735
    move 0x8C800000, 0, 0
      frames 25, 27, 50
      attack 40, 1, 20, 0, 0, 0x20006, 10
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 16, 1
    at_hand 20, 0, 0, 22
    at_hand 20, 1, 0, 22
    at_sound 23, sd_motion4e_44
    at_hand 40, 0, 1, 52
    at_hand 40, 1, 1, 52
    at_end

move_TOE_TOE_MKMK:                      # 1736
    move 0x84800000, 0, 0
      frames 15, 17, 49
      attack 14, 1, 20, 0, 0, 0x20005
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_TOE_TOE_MK:                        # 1738
    move 0x84800000, 0, 0
      frames 19, 21, 50
      attack 15, 1, 15, 0, 0, 5, 0, 0, 20
      blow_kind 0x28000
      events
    at_effect 1, 0x20003, 9
    at_sound 17, sd_kaiten1_22
    at_end

move_TOE_02:                            # 1741
    move 0x84800000, 0, 0
      frames 14, 16, 44
      attack 15, 1, 22, 0, 0, 0x2000A, 1
      blow_kind 0x440000
      cancel 11, 6, 6
      events
    at_voice 8, 0
    at_trail 10, 4, 255, 11, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_end

move_FLIP_HK:                           # 1633
    move 0x84800000, 0, 0
      frames 14, 15, 45
      attack 15, 0, 20, 0, 0, 5
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_FLIP_MK:                           # 1634
    move 0x84800000, 0, 0
      frames 14, 16, 45
      attack 14, 1, 20, 16384, 0, 5
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

move_NIGE_KERI:                         # 1601
    move 0x84800000, 0, 0
      frames 15, 17, 60
      jump 0, 8, 43, 44, 1.0, 0.0, 1.0
      attack 15, 1, 30, 32768, -0x8000, 0xA0014, 6
      blow_kind 0x200
      events
    at_hand 1, 0, 1, 14
    at_hand 1, 1, 1, 14
    at_trail 6, 4, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_hand 22, 0, 1, 34
    at_hand 22, 1, 1, 34
    at_sound 34, sd_punchD_2_22
    at_end

move_MAWA_LK02:                         # 1755
    move 0x84800000, 0, 0
      frames 24, 25, 57
      attack 10, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 1
    at_sound 22, sd_kaiten1_22
    at_turn 50, -0x8000
    at_end

move_TA_SY_JUP:                         # 1625
    move 0x84800000, 0, 0
      frames 24, 25, 60
      attack 10, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 1
    at_sound 22, sd_kaiten1_22
    at_turn 50, -0x8000
    at_end

move_REV_HP:                            # 1600
    move 0x84800000, 0, 0
      frames 24, 25, 47
      attack 10, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 1
    at_sound 22, sd_kaiten1_22
    at_turn 50, -0x8000
    at_end

move_DOWN_LK02:                         # 1616
    move 0x84800000, 0, 0
      frames 20, 21, 61
      attack 10, 4, 20, 32768, 0, 0x20007
      events
    at_voice 10, 1
    at_sound 14, sd_kaiten1_22
    at_end

# Also L_UPPER (1632).
move_LP00:                              # 1594
    move 0x85800000, 0, 0
      frames 15, 20, 44
      events
    at_end

move_BARRY_KICK:                        # 1658
    move 0x84800000, 0, 0
      frames 18, 22, 44
      attack 15, 7, 25, 0, -0x2AAB, 0x402000E
      blow_kind 0x440000
      events
    at_voice 11, 0
    at_trail 14, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_kaiten1_22
    at_end

move_SCREW_HEAD:                        # 1649
    move 0x8C800000, 0, 0
      frames 17, 20, 50
      attack 17, 1, 24, 0, 0, 0x20014, 6
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 10, 0x40, 9
    at_voice 10, 1
    at_sound 15, sd_motion4e_44
    at_sound 48, sd_punchD_2_22
    at_end

move_SCREW_HEAD_FUSE:                   # 1733
    move 0x9C000000, 0x7F, 0x80
      frames 1, 20, 50
      events
    at_effect 18, 5, 9
    at_sound 18, sd_Down05_16
    at_end

move_MAWA_LK:                           # 1607
    move 0x94800000, 0, 0x80
      frames 27, 29, 54
      attack 14, 2, 20, 0, 0, 0x4020019, 1, 0, 12
      blow_kind 0x80010000
      events
    at_trail 9, 5, 255, 26, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_kaiten1_22
    at_end

move_MAWA_HK:                           # 1605
    move 0x94800000, 0, 0x80
      frames 23, 25, 44
      attack 14, 0, 35, 0, 0, 0xA0017, 5
      blow_kind 0x80040000
      events
    at_sound 21, sd_kaiten1_22
    at_end

move_MAWA_MK:                           # 1606
    move 0x84800000, 0, 0
      frames 19, 21, 42
      attack 14, 1, 25, 0, 0, 0x402000E
      blow_kind 0x80020000
      events
    at_sound 17, sd_kaiten1_22
    at_end

move_RUN_START2:                        # 1731
    move 0x24200408, 0x7F, 0x7F
      next_move 0x8649
      events
    at_flip_mirror 1
    at_end

move_RUN_TWO2:                          # 1648
    move 0x24200408, 0x7F, 0x7F
      next_move 0x8649
      events
    at_wall_hit 1, 1, M_DMY_TA_DOWN_B, 10
    at_effect 1, 0x30003, 9
    at_flip_mirror 1
    at_end

move_CAMEL_04_N:                        # 1662
    move 0x87002000, 0, 0
      frames 10, 150, 150
      throw 25, M_CAMEL_04_Y, 0x4000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 152, 23
    at_end

move_CAMEL_04_Y:                        # 1668
    move 0x87021100, 0, 0x7F
      lands_at 55, -0x8000
      events
    at_face 1, 1
    at_sound 55, sd_Down05_16
    at_effect 55, 5, 9
    at_sound 87, sd_submission01_8
    at_part_effect 87, 1
    at_hurt 87, 35
    at_state 152, 23
    at_end

move_CAMEL_SY_N:                        # 2102
    move 0x87002000, 0, 0
      frames 10, 160, 160
      throw 25, M_CAMEL_SY_Y, 0x4000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 18, 5
    at_state 155, 23
    at_end

move_CAMEL_SY_Y:                        # 2103
    move 0x87021100, 0, 0x7F
      lands_at 63, -0x8000
      events
    at_face 1, 1
    at_sound 63, sd_Down05_16
    at_effect 63, 5, 9
    at_part_effect 93, 1
    at_sound 93, sd_submission01_8
    at_hurt 93, 35
    at_state 155, 23
    at_end

move_DEATH_F_04_N:                      # 1664
    move 0x85002800, 0, 0
      frames 10, 150, 150
      throw 45, M_DEATH_F_04_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 86, sd_kaiten1_22
    at_state 142, 23
    at_end

# Also DMY_DEATH_F_04_Y (2716).
move_DEATH_F_04_Y:                      # 1667
    move 0x85021100, 0, 0x7F
      lands_at 101
      events
    at_face 1, 1
    at_sound 101, sd_Down05_16
    at_effect 101, 5, 9
    at_state 142, 23
    at_end

move_RABIT_KNEE:                        # 1661
    move 0x8C800000, 0, 0
      frames 18, 20, 44
      attack 38, 3, 28, 0, 0, 0xA
      blow_kind 0x28000
      events
    at_sound 11, sd_kaiten1_22
    at_sound 42, sd_punchD_2_22
    at_end

move_RABIT_KNEE_AK:                     # 1665
    move 0x8C800000, 0x7F, 0
      frames 19, 21, 65
      attack 38, 3, 20, 0, 0, 0x8000A
      blow_kind 0x28000
      events
    at_sound 1, sd_punchD_2_22
    at_sound 8, sd_kaiten1_22
    at_sound 39, sd_punchD_2_22
    at_end

move_RABIT_KNEE_AERIAL_K:               # 1663
    move 0x8D800000, 0x7F, 0
      frames 47, 49, 74
      attack 38, 3, 30, 0, 0, 0x8000A
      events
    at_sound 22, sd_punchD_2_22
    at_sound 35, sd_kaiten1_22
    at_sound 43, sd_kaiten1_22
    at_sound 67, sd_punchD_2_22
    at_end

move_AERIAL_K_LK:                       # 1666
    move 0x94800000, 0x7F, 0x80
      frames 50, 51, 74
      attack 14, 2, 24, 0, 0, 0x20010
      blow_kind 0x80010000
      events
    at_sound 20, sd_punchD_2_22
    at_sound 47, sd_kaiten1_22
    at_end

move_AERIAL_K_LK2:                      # 1657
    move 0x94800000, 0x7F, 0x80
      frames 24, 25, 60
      attack 14, 2, 20, 0, 0, 0x20010
      blow_kind 0x80010000
      events
    at_sound 21, sd_kaiten1_22
    at_end

move_TOE_TOE:                           # 1660
    move 0x84800000, 0x7F, 0
      frames 13, 14, 44
      attack 15, 1, 14, 0, 0, 0xA, 1, 0, 24
      blow_kind 0x440000
      events
    at_voice 10, 0
    at_sound 10, sd_kaiten1_22
    at_end

move_NAGU:                              # 1654
    move 0x84800000, 0, 0
      frames 36, 40, 58
      attack 6, 1, 35, 0, 0, 0x20006, 10, 0, 0, 15
      blow_kind 0x80200000
      cancel 24, 16, 17
      events
    at_sound 33, sd_motion4e_44
    at_end

move_NAGU_NAGU:                         # 1659
    move 0x85800000, 0x7F, 0
      frames 15, 18, 48
      attack 40, 1, 15, 0, 0, 0xA, 1
      blow_kind 0x80200000
      events
    at_sound 13, sd_motion4e_44
    at_end

move_NAGU_NAGU_NAGU:                    # 1653
    move 0x85800000, 0x7F, 0
      frames 10, 13, 44
      attack 40, 1, 30, 0, 0, 0x20015, 9
      blow_kind 0x80200000
      events
    at_sound 8, sd_motion4e_44
    at_end

move_MESURE_REAGUE_KAKATO2:             # 1669
    move 0x81800000, 0, 0
      frames 76, 79, 100
      attack 15, 1, 70, 0, 0, 0x820006, 10
      blow_kind 0x440000
      events
    at_turn_flag 1, 30
    at_no_turn_flag 56, 30
    at_part_effects 56, 1, 22
    at_trail 60, 4, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 60, 1
    at_sound 73, sd_kaiten1_22
    at_end

move_MRK2_FAST:                         # 1651
    move 0x81800000, 0, 0
      frames 20, 23, 42
      attack 15, 1, 32, 0, 0, 6, 10
      blow_kind 0x440000
      damage_by_hold 6, 0, 32, 50, 60
      events
    at_effect 1, 0x10003, 9
    at_voice 15, 1
    at_sound 17, sd_kaiten1_22
    at_end

move_GA_LOW_SPKI:                       # 1670
    move 0x84840000, 0x80, 0x80, 0x20010000
      frames 31, 35, 60
      attack 15, 2, 25, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_status 20, 3
    at_sound 28, sd_kaiten1_22
    at_status 36, 13
    at_no_state 40, 2
    at_end

move_REV_HK:                            # 1629
    move 0x86800000, 0, 0
      frames 14, 17, 46
      attack 15, 0, 30, 0, 0x78E3, 0x20001
      cancel 13, 6, 6
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 11, sd_kaiten1_22
    at_end

move_REV_MK:                            # 1631
    move 0x86800000, 0, 0
      frames 14, 17, 46
      attack 15, 1, 30, 0, 0x78E3, 5
      cancel 13, 6, 6
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_REV_LK:                            # 1630
    move 0x86800000, 0, 0
      frames 14, 17, 46
      attack 15, 2, 20, 0, 0x78E3, 0x20010
      cancel 13, 6, 6
      blow_kind 0x28000
      events
    at_effect 1, 0x10003, 9
    at_sound 12, sd_kaiten1_22
    at_end

move_REV_MK02:                          # 1613
    move 0x86800000, 0, 0
      frames 13, 16, 44
      attack 14, 1, 30, 0, 0, 0x4020001
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_REV_LK02:                          # 1614
    move 0x96800000, 0x80, 0x80
      frames 13, 16, 44
      attack 14, 2, 20, 0, 0, 0x4020010
      blow_kind 0x80010000
      events
    at_effect 1, 0x20003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_REV_HK02:                          # 1611
    move 0x86800000, 0, 0
      frames 13, 16, 44
      attack 14, 7, 30, 0, 0, 0x4020001
      blow_kind 0x80028000
      events
    at_effect 1, 0x20003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_NERYO_SUIK:                        # 1650
    move 0x94800000, 0x7F, 0
      frames 25, 27, 67
      attack 15, 2, 20, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_sound 22, sd_kaiten1_22
    at_no_status 48, 3
    at_end

move_NERYO_SUIK_HIK:                    # 1652
    move 0x84800000, 0, 0
      frames 13, 16, 44
      attack 15, 7, 16, 0, 0, 0xD
      blow_kind 0x440000
      events
    at_sound 11, sd_kaiten1_22
    at_end

move_NERYO_SUIK_HIK_HIK:                # 1656
    move 0x84800000, 0x7F, 0
      frames 18, 20, 50
      attack 15, 7, 16, 0, 0, 0xA0017, 5, 0, 30
      blow_kind 0x440000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_NERYO_SUIK_HIK_MIK:                # 1655
    move 0x84800000, 0x7F, 0
      frames 18, 20, 50
      attack 15, 1, 16, 0, 0, 0x20004
      blow_kind 0x440000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_GAS_LOW_SPKI:                      # 1723
    move 0x94840002, 0x80, 0x80, 0x20010000
      frames 31, 35, 75
      attack 15, 2, 25, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_sound 29, sd_kaiten1_22
    at_no_status 36, 13
    at_no_state 40, 2
    at_end

move_DEL_GAS_LOW_SPKI:                  # 2977
    move 0x94840002, 0x80, 0x80, 0x20010000
      frames 31, 35, 75
      attack 15, 2, 25, 0, 0, 0x30019, 1
      blow_kind 0x10000
      events
    at_voice 1, 16
    at_voice 20, 2
    at_sound 29, sd_kaiten1_22
    at_no_status 36, 13
    at_no_state 40, 2
    at_end

move_PICKY_OPEN_POSE_A:                 # 1686
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 85, sd_punchD_2_22
    at_end

move_BM_OPEN_POSE_A:                    # 1720
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_MAHLER_OPEN_POSE_C:                # 1716
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 43, sd_bakuten1_22
    at_sound 70, sd_punchD_2_22
    at_voice 120, 13
    at_end

move_BAHN_OPEN_POSE_B:                  # 1702
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also RENTA_OPEN_POSE_A_EP (2995).
move_RENTA_OPEN_POSE_A:                 # 1701
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 30, sd_kaiten1_22
    at_sound 40, sd_punchD_2_22
    at_end

move_HONEY_OPEN_POSE_B:                 # 1688
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRACE_OPEN_POSE_A:                 # 2206
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 90, 0, 4, 100
    at_hand 110, 0, 1, 120
    at_end

move_GRACE_OPEN_POSE_B:                 # 2207
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_hand 24, 0, 7, 40
    at_hand 129, 0, 1, 145
    at_hand 129, 1, 1, 145
    at_end

move_GRACE_OPEN_POSE_C:                 # 1706
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TECHNO_OPEN_POSE_B:                # 1712
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 70, 13
    at_voice 140, 14
    at_end

move_GAS_CAT_PUNCH:                     # 1722
    move 0x94840002, 0x80, 0x80, 0x20010000
      frames 33, 34, 75
      attack 5, 2, 23, 0, 0, 0x20019, 1
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 30, 3
    at_sound 32, sd_motion4e_44
    at_no_status 34, 13
    at_no_state 43, 2
    at_end

move_GAS_JINGI:                         # 1721
    move 0x94840002, 0x80, 0x80, 0x20010000
      frames 31, 32, 75
      attack 26, 2, 23, 0, 0, 0x20019, 1
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 25, 2
    at_sound 29, sd_motion4e_44
    at_no_status 32, 13
    at_no_state 43, 2
    at_end

move_SUPERDIVERS_N:                     # 1726
    move 0x87002000, 0x7F, 0
      frames 1, 170, 170
      throw 70, M_SUPERDIVERS_Y, -0x8000, 1, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_state 1, 9
    at_voice 10, 1
    at_sound 30, sd_kaiten1_22
    at_no_state 90, 9
    at_state 160, 23
    at_end

move_SUPERDIVERS_Y:                     # 1730
    move 0x87021100, 0x7F, 0x7F
      lands_at 105, -0x8000
      events
    at_face 1, 1
    at_state 1, 9
    at_no_state 90, 9
    at_sound 105, sd_Down05_16
    at_effect 105, 5, 9
    at_state 160, 23
    at_end

move_SUPERDIVERS_N2:                    # 2363
    move 0x87002000, 0, 0
      frames 1, 170, 170
      throw 65, M_SUPERDIVERS_Y2, -0x8000, 1, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_state 1, 9
    at_voice 10, 6
    at_sound 30, sd_kaiten1_22
    at_no_state 90, 9
    at_end

move_SUPERDIVERS_Y2:                    # 2364
    move 0x87021100, 0, 0x7F
      lands_at 105, -0x8000
      events
    at_face 1, 1
    at_state 1, 9
    at_throw_camera 1, 19, 0, 1
    at_no_state 90, 9
    at_sound 105, sd_Down05_16
    at_effect 105, 5, 9
    at_end

move_WALL_BACK3_N:                      # 1725
    move 0x87022800, 0, 4
      frames 10, 180, 180
      throw 20, M_WALL_BACK3_Y, 0, 20, 30
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 2
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_lie_down 50
    at_status 135, 16
    at_state 150, 23
    at_end

move_WALL_BACK3_Y:                      # 1724
    move 0x87021100, 0, 0x7F
      lands_at 135, -0x8000
      events
    at_face 1, 1
    at_throw_camera 16, 30, 0, 1
    at_unused 23, 36
    at_hurt 23, 15
    at_sound 23, sd_Net1e_22
    at_sound 70, sd_Net1e_22
    at_hurt 70, 15
    at_sound 135, sd_Down05_16
    at_effect 135, 5, 9
    at_state 150, 23
    at_end

move_NAGE_AIR_01_N:                     # 1727
    move 0x8E082800, 0, 0
      frames 5, 109, 109
      jump 0, 1, 44, 45, 0.3, 0.0, 1.0
      throw 25, M_NAGE_AIR_01_Y, -0x8000, 0, 10
      events
    at_voice 1, 4
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_sound 8, sd_kaiten1_22
    at_state 70, 23
    at_hand 81, 0, 1, 103
    at_hand 81, 1, 1, 103
    at_end

move_NAGE_AIR_01_Y:                     # 1729
    move 0x8C0A1000, 0, 4
      frames 5, 109, 109
      jump 0, 1, 44, 45, 0.3, 0.0, 1.0
      lands_at 46
      events
    at_face 1, 1
    at_sound 46, sd_Down05_16
    at_effect 46, 5, 9
    at_end

move_RUN_PG_START:                      # 1728
    move 0x85800000, 0, 0
      frames 23, 26, 50
      attack 13, 8, 0, 32768, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_sound 20, sd_motion4e_44
    at_hand 27, 1, 1, 32
    at_hand 27, 0, 1, 32
    at_end

move_INSIDE_MIDDLE:                     # 1749
    move 0x84800000, 0, 0
      frames 14, 15, 42
      attack 10, 1, 20, 0, 0, 4
      blow_kind 0x440000
      events
    at_sound 11, sd_kaiten1_22
    at_end

move_INSIDE_MDL_HI:                     # 1734
    move 0x85800000, 0x7F, 0
      frames 10, 13, 42
      attack 15, 0, 20, 0, 0, 1, 0, 0, 28
      blow_kind 0x440000
      events
    at_sound 9, sd_kaiten1_22
    at_end

move_INSIDE_MDL_HI_LO:                  # 1740
    move 0x84800000, 0x7F, 0x80
      frames 45, 50, 80
      attack 14, 2, 26, 0, -0x4000, 0x4020019, 1, 0, 20
      blow_kind 0x80010000
      events
    at_status 20, 3
    at_voice 35, 0
    at_trail 40, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_end

move_INSIDE_MDL_HI_LO2:                 # 1753
    move 0x84800000, 0x7F, 0x80
      frames 15, 20, 55
      attack 14, 2, 20, 0, -0x4000, 0x4020019, 1
      blow_kind 0x80010000
      events
    at_voice 5, 0
    at_sound 5, sd_Sonic03_16
    at_status 10, 3
    at_end

move_INSIDE_MDL_HI_KENKEN:              # 1744
    move 0x85800000, 0x7F, 0
      frames 15, 17, 44
      attack 10, 0, 20, 0, 0, 1
      blow_kind 0x440000
      events
    at_end

move_TEC_SY_SKI_NE:                     # 2917
    move 0x86000005, 0x7F, 0x7F
      frames 1, 15, 18
      next_move M_NE_POSE
      events
    at_end

move_NE_REV_MP_NE:                      # 2093
    move 0x86000004, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_KONO_KONO_NE:                      # 2092
    move 0x84000004, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_BARRY_NE:                          # 1965
    move 0x84000004, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_RABIT_KNEE_NE:                     # 1943
    move 0x8C000004, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_RABIT_KNEE_AK_NE:                  # 1944
    move 0x84000004, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_KUBI_K01_NE:                       # 1737
    move 0x84000004, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_NE_BWALK:                          # 1743
    move 0x4000005, 0x7F, 0x7F
      events
    at_end

move_NE_FWALK:                          # 1742
    move 0x4000005, 0x7F, 0x7F
      events
    at_end

move_NE_POSE:                           # 1745
    move 0x400005, 0x7F, 0x7F
      next_move 0x7FFF
      events
    at_end

move_NE_JUMP:                           # 2450
    move 0x88080000, 0x7F, 0
      frames 1, 15, 40
      events
    at_sound 1, sd_Sonic03_16
    at_effect 1, 0x40, 9
    at_sound 28, sd_Khit6_22
    at_end

move_NE_JUMP_X2:                        # 2451
    move 0x88080000, 0x7F, 0
      frames 1, 20, 50
      events
    at_sound 1, sd_Sonic03_16
    at_effect 1, 0x80, 9
    at_sound 37, sd_Khit6_22
    at_end

move_NE_TURN:                           # 2094
    move 0x82400005, 0x7F, 0x7F
      next_move M_NE_POSE
      events
    at_end

move_NE_SY:                             # 1752
    move 0x94000005, 0x7F, 0x80
      frames 1, 1, 16
      events
    at_no_status 10, 29
    at_no_status 10, 31
    at_end

move_NE_KUBI_K:                         # 1739
    move 0x84800005, 0x7F, 0x7F
      frames 30, 32, 65535
      attack 38, 1, 30, 32768, 0, 0x20014, 6, 0, 18
      next_move M_NE_KUBI_K2
      events
    at_sound 27, sd_kaiten1_22
    at_no_status 37, 31
    at_no_status 37, 29
    at_end

move_NE_KUBI_K2:                        # 1941
    move 0x84800005, 0x7F, 0
      frames 33, 36, 65
      attack 38, 1, 15, 32768, 0, 0xA0006, 9
      events
    at_sound 27, sd_kaiten1_22
    at_no_status 37, 31
    at_no_status 37, 29
    at_end

move_NE_MK:                             # 1754
    move 0x84800005, 0x7F, 0x7F
      frames 18, 19, 65535
      next_move M_NE_POSE
      attack 15, 2, 15, 32768, 0, 3
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_SY_NE:                             # 1732
    move 0x94000000, 0x80, 0x7F
      next_move M_NE_POSE
      events
    at_no_status 10, 3
    at_status 10, 29
    at_status 10, 31
    at_end

move_NE_LOW_DROP:                       # 1940
    move 0x94800100, 0x80, 0x7F
      frames 20, 23, 48
      attack 21, 2, 18, 32768, 0, 0x2001D, 1
      events
    at_sound 18, sd_kaiten1_22
    at_lie_down 40
    at_down_time 40, 40
    at_sound 43, sd_Khit6_22
    at_end

move_LOW_DROP:                          # 1751
    move 0x94800100, 0x80, 0x7F
      frames 20, 23, 48
      attack 21, 2, 18, 32768, 0, 0x2001D, 1
      events
    at_sound 18, sd_kaiten1_22
    at_lie_down 40
    at_down_time 40, 40
    at_sound 43, sd_Khit6_22
    at_end

move_SKO_STRAIGHT:                      # 1756
    move 0x85800000, 0, 0, 8
      frames 30, 32, 58
      attack 26, 1, 30, 0, 0, 0xA0017, 5, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 20, 1, 0, 30
    at_sound 23, sd_motion4e_44
    at_shake 25, 0.08
    at_end

move_SKO_STR_KAN:                       # 2496
    move 0x85800000, 0, 0, 8
      frames 15, 16, 40
      attack 26, 1, 30, 32768, 0, 0xA0017, 5, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 10, 1, 0, 30
    at_sound 13, sd_motion4e_44
    at_shake 15, 0.08
    at_end

move_KU_CURINCH_N:                      # 1713
    move 0x87002800, 0x7F, 0
      frames 10, 45, 95
      throw 30, M_KU_CURINCH_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_voice 10, 5
    at_state 69, 23
    at_end

move_KU_CURINCH_Y:                      # 1707
    move 0x85021100, 0x7F, 0x7F
      lands_at 43
      events
    at_face 1, 1
    at_sound 43, sd_cannon02_16
    at_hand 43, 0, 2, 53
    at_hand 43, 1, 2, 53
    at_voice 44, 18
    at_state 69, 23
    at_turn 69, -0x8000
    at_sound 102, sd_Down05_16
    at_effect 102, 5, 9
    at_end

move_KU_HIZAKERI_NN:                    # 1691
    move 0x85002000, 0x7F, 0
      frames 10, 41, 97
      throw 40, M_KU_HIZAKERI_NY, 0, 0, 10
      cancel 12, 1, 1
      events
    at_voice 10, 5
    at_sound 39, sd_motion4e_44
    at_end

move_KU_HIZAKERI_NY:                    # 1684
    move 0x87021800, 0x7F, 4
      lands_at 46, -0x8000
      events
    at_face 1, 1
    at_sound 46, sd_Khit1_22
    at_sound 87, sd_Down05_16
    at_effect 87, 5, 9
    at_end

move_KU_FUS_JU_N:                       # 1703
    move 0x8C082000, 0x7F, 0
      frames 10, 155, 156
      throw 60, M_KU_FUS_JU_Y, 0, 0, 10
      cancel 12, 1, 1
      events
    at_voice 10, 4
    at_effect 40, 0x30003, 9
    at_effect 46, 0, 9
    at_sound 65, sd_Khit6_22
    at_state 127, 23
    at_end

move_KU_FUS_JU_Y:                       # 1717
    move 0x87021800, 0x7F, 4
      lands_at 68, 0x4000
      events
    at_face 1, 1
    at_effect 40, 0x30003, 9
    at_effect 46, 0, 9
    at_sound 52, sd_kaiten1_22
    at_sound 68, sd_Khit1_22
    at_sound 68, sd_cannon02_16
    at_effect 68, 5, 9
    at_part_effect 69, 1
    at_sound 72, sd_submission01_8
    at_sound 72, sd_Khit1_22
    at_sound 117, sd_Down05_16
    at_state 127, 23
    at_end

move_KU_TIGERS_N:                       # 1778
    move 0x87002800, 0x7F, 0
      frames 10, 232, 232
      throw 70, M_KU_TIGERS_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 85, sd_motion4e_44
    at_hand 110, 0, 1, 132
    at_hand 110, 1, 1, 132
    at_end

move_KU_TIGERS_Y:                       # 1796
    move 0x85021000, 0x7F, 4
      lands_at 97
      events
    at_face 1, 1
    at_sound 97, sd_Down05_16
    at_effect 97, 5, 9
    at_end

move_KU_KUBIORI_N:                      # 1788
    move 0x85002800, 0x7F, 0
      frames 10, 190, 190
      throw 60, M_KU_KUBIORI_Y, 0, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 108, 4
    at_hand 164, 0, 1, 180
    at_hand 164, 1, 1, 180
    at_end

move_KU_KUBIORI_Y:                      # 1780
    move 0x85021000, 0x7F, 4
      lands_at 116
      events
    at_face 1, 1
    at_sound 116, sd_submission01_22
    at_part_effect 116, 3
    at_effect 167, 5, 9
    at_sound 167, sd_Down05_16
    at_end

# Also KU_BUTUKE_N (1679), KU_GALI_N (1682), KU_GALI_Y (1689), KU_HIZAKERI_N (1695), KU_BUTUKE_Y
# (1698).
move_KU_HIZAKERI_Y:                     # 1676
    move 0, 0x7F, 0
      stop

move_KU_SUKUI_N:                        # 1700
    move 0x85002000, 0x7F, 0
      frames 10, 74, 74
      throw 40, M_KU_SUKUI_Y, 0, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 33, sd_motion4e_44
    at_state 40, 23
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_KU_SUKUI_Y:                        # 1671
    move 0x87021800, 0x7F, 4
      lands_at 60, -0x8000
      events
    at_face 1, 1
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 30
    at_sound 60, sd_Down05_16
    at_effect 60, 5, 9
    at_end

move_KU_ARM_BREAK_N:                    # 1673
    move 0x8E082000, 0x7F, 0
      frames 10, 122, 122
      throw 50, M_KU_ARM_BREAK_Y, 0x51C7, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 4
    at_state 96, 23
    at_hand 120, 0, 1, 144
    at_hand 120, 1, 1, 144
    at_end

move_KU_ARM_BREAK_Y:                    # 1692
    move 0x87021800, 0x7F, 4
      frames 10, 102, 102
      lands_at 55, 0x5C71
      events
    at_face 1, 1
    at_sound 20, sd_submission01_22
    at_part_effect 30, 1
    at_sound 40, sd_kaiten1_22
    at_sound 55, sd_Down05_16
    at_effect 55, 5, 9
    at_state 96, 23
    at_end

move_KU_ATTA_GU_N:                      # 1711
    move 0x87002000, 0x7F, 0
      frames 10, 50, 50
      throw 0, M_KU_ATTA_GU_Y, -0x4000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_state 47, 23
    at_sound 48, sd_motion4e_44
    at_hand 60, 0, 1, 82
    at_hand 60, 1, 1, 82
    at_end

move_KU_ATTA_GU_Y:                      # 1710
    move 0x87001800, 0x7F, 0
      lands_at 40, -0x4000
      mash 43, 96, 699, 24
      events
    at_face 1, 1
    at_state 47, 23
    at_wall_hit 47, 1, M_DMY_TA_DOWN_B, 30
    at_end

move_KU_HASE_SYA_N:                     # 1773
    move 0x87002800, 0x7F, 0
      frames 10, 180, 180
      throw 60, M_KU_HASE_SYA_Y, -0x4000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 82, sd_kaiten1_22
    at_hand 130, 0, 1, 152
    at_hand 130, 1, 1, 152
    at_end

move_KU_HASE_SYA_Y:                     # 1758
    move 0x87021000, 0x7F, 4
      lands_at 113, 0x5BBB
      events
    at_face 1, 1
    at_sound 113, sd_Down05_16
    at_effect 113, 5, 9
    at_end

# Also KU_DROP_WAL_Y (1696).
move_KU_DROP_WAL_N:                     # 1677
    move 0, 0x7F, 0
      stop

move_KU_LF_N:                           # 1685
    move 0x85002000, 0x7F, 0
      frames 10, 54, 54
      throw 0, M_KU_LF_Y, 0, 0, 10
      cancel 12, 1, 1
      events
    at_voice 10, 5
    at_sound 25, sd_kaiten1_22
    at_sound 41, sd_punchD_2_22
    at_end

move_KU_LF_Y:                           # 1687
    move 0x87001800, 0x7F, 0
      lands_at 10, -0x8000
      frames 10, 67, 67
      events
    at_face 1, 1
    at_face 50, 0
    at_end

move_KU_MOFL_N:                         # 1683
    move 0x87002400, 0x7F, 0
      frames 10, 170, 170
      throw 50, M_KU_MOFL_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 20, sd_kaiten1_22
    at_sound 60, sd_punchD_2_22
    at_state 80, 23
    at_hand 85, 0, 1, 102
    at_hand 85, 1, 1, 102
    at_flip_mirror 85
    at_end

move_KU_MOFL_Y:                         # 1690
    move 0x87021800, 0x7F, 4
      lands_at 86, -0x8000
      events
    at_face 1, 1
    at_sound 69, sd_kaiten1_22
    at_state 80, 23
    at_wall_hit 80, 1, M_DMY_TA_DOWN_B, 50
    at_wall_hit 84, 0, M_DMY_TA_DOWN_B, 0
    at_sound 86, sd_Down05_16
    at_effect 86, 5, 9
    at_end

move_KU_DOSUN_N:                        # 1697
    move 0x87002000, 0x7F, 0
      frames 10, 100, 100
      throw 55, M_KU_DOSUN_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 15, 5
    at_sound 19, sd_kaiten1_22
    at_sound 37, sd_kaiten1_22
    at_hand 55, 0, 1, 77
    at_hand 55, 1, 1, 77
    at_state 79, 23
    at_end

move_KU_DOSUN_Y:                        # 1678
    move 0x87021800, 0x7F, 4
      lands_at 56, -0x8000
      events
    at_face 1, 1
    at_sound 56, sd_Down05_16
    at_effect 56, 5, 9
    at_end

move_KU_HANAGE_N:                       # 1672
    move 0x85002C00, 0x7F, 0
      frames 6, 55, 56
      throw 0, M_KU_HANAGE_Y2, 0, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 5
    at_state 40, 23
    at_flip_mirror 50
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_KU_HANAGE_Y2:                      # 1680
    move 0x85001000, 0x7F, 0
      frames 6, 40, 96
      lands_at 38
      mash 46, 73, 699, 26
      events
    at_face 1, 1
    at_face 40, 0
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 60
    at_end

move_KU_KUGURI_N:                       # 1704
    move 0x87002000, 0x7F, 0
      frames 10, 24, 72
      throw 0, M_KU_KUGURI_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 16, sd_motion4e_44
    at_effect 28, 0x11, 9
    at_effect 45, 0, 9
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_KU_KUGURI_Y:                       # 1718
    move 0x87001800, 0x7F, 0
      frames 10, 83, 84
      lands_at 10, -0x8000
      events
    at_face 1, 1
    at_face 60, 0
    at_end

move_KU_HIZA_KAKU_N:                    # 1766
    move 0x87002000, 0x7F, 0
      frames 10, 117, 117
      throw 0, M_KU_HIZA_KAKU_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 4
    at_sound 64, sd_kaiten1_22
    at_hand 108, 0, 1, 117
    at_hand 108, 1, 1, 117
    at_end

move_KU_HIZA_KAKU_Y:                    # 1764
    move 0x87001800, 0x7F, 0
      frames 10, 137, 137
      lands_at 50, -0x8000
      events
    at_face 1, 1
    at_face 127, 0
    at_end

# Also KU_HANAGE_S_N (1694).
move_KU_HANAGE_S_Y:                     # 1675
    move 0, 0x7F, 0
      stop

move_KU_TOMOENA_N:                      # 1714
    move 0x87002000, 0x7F, 0
      frames 10, 87, 87
      throw 40, M_KU_TOMOENA_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 40, 0, 1, 54
    at_hand 40, 1, 1, 54
    at_state 40, 23
    at_end

move_KU_TOMOENA_Y:                      # 1708
    move 0x87021800, 0x7F, 4
      lands_at 58, -0x8000
      events
    at_face 1, 1
    at_sound 36, sd_kaiten1_22
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 60
    at_wall_hit 53, 0, M_DMY_TA_DOWN_B, 0
    at_sound 58, sd_Down05_16
    at_effect 58, 5, 9
    at_end

move_KU_TA_NG_IP_N:                     # 1705
    move 0x87002000, 0x7F, 0
      frames 10, 81, 81
      throw 50, M_KU_TA_NG_IP_Y, -0x64FB, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 50, sd_kaiten1_22
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_KU_TA_NG_IP_Y:                     # 1719
    move 0x87021800, 0x7F, 4
      lands_at 62, -0x6000
      events
    at_face 1, 1
    at_sound 62, sd_Down05_16
    at_effect 62, 5, 9
    at_end

move_KU_TAIOTOSHI_N:                    # 1681
    move 0x87002000, 0, 0
      frames 10, 20, 126
      throw 45, M_KU_TAIOTOSHI_Y, -0x8000, 0, 10
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 80, 0, 1, 114
    at_hand 80, 1, 1, 114
    at_state 113, 23
    at_end

move_KU_TAIOTOSHI_Y:                    # 1699
    move 0x87021800, 0, 4
      lands_at 71, 0x4000
      events
    at_face 1, 1
    at_sound 58, sd_kaiten1_22
    at_sound 71, sd_Down05_16
    at_effect 71, 5, 9
    at_state 113, 23
    at_end

# Also KU_HIZAW_N (1693), KU_WAL_ELB_Y (1709), KU_WAL_ELB_N (1715).
move_KU_HIZAW_Y:                        # 1674
    move 0, 0x7F, 0
      stop

move_KU_BOWL_N:                         # 1785
    move 0x85002000, 0, 0
      frames 10, 159, 159
      throw 50, M_KU_BOWL_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_voice 85, 3
    at_sound 104, sd_motion4e_44
    at_state 116, 23
    at_hand 125, 0, 1, 147
    at_hand 125, 1, 1, 147
    at_end

move_KU_BOWL_Y:                         # 1791
    move 0x87021800, 0, 4
      lands_at 150, -0x8000, 1
      events
    at_face 1, 1
    at_state 116, 23
    at_wall_hit 116, 1, M_DMY_TA_DOWN_B, 70, 0xA02F00
    at_sound 120, sd_kaiten1_22
    at_sound 130, sd_kaiten1_22
    at_sound 140, sd_kaiten1_22
    at_sound 150, sd_kaiten1_22
    at_wall_hit 140, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_KU_TOM_NAGE_N:                     # 1757
    move 0x85002800, 0, 0
      frames 10, 87, 96
      throw 40, M_KU_TOM_NAGE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 74, sd_motion4e_44
    at_hand 95, 0, 1, 122
    at_hand 95, 1, 1, 122
    at_end

move_KU_TOM_NAGE_Y:                     # 1772
    move 0x85021000, 0, 4
      lands_at 82
      events
    at_face 1, 1
    at_sound 82, sd_Down05_16
    at_effect 82, 5, 9
    at_end

move_KU_PILE_SY_N:                      # 1787
    move 0x85002000, 0, 0
      frames 10, 182, 182
      throw 80, M_KU_PILE_SY_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x20000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 46, sd_kaiten1_22
    at_sound 85, sd_kaiten1_22
    at_sound 100, sd_motion4e_44
    at_hand 130, 0, 1, 152
    at_hand 130, 1, 1, 152
    at_end

move_KU_PILE_SY_Y:                      # 1786
    move 0x87021800, 0x80, 4
      lands_at 114, -0x8000
      events
    at_face 1, 1
    at_sound 114, sd_Down05_16
    at_effect 114, 5, 9
    at_end

move_KU_SABAORI_N:                      # 1789
    move 0x87002800, 0, 0
      frames 10, 42, 96
      throw 40, M_KU_SABAORI_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_voice 10, 5
    at_voice 37, 1
    at_end

move_KU_SABAORI_Y:                      # 1781
    move 0x85021000, 0, 4
      lands_at 40
      events
    at_face 1, 1
    at_sound 39, sd_submission01_22
    at_part_effect 40, 1
    at_effect 90, 5, 9
    at_sound 90, sd_Down05_16
    at_end

# Also KU_GANMEN_SY_F_N (1765), KU_GANMEN_SY_F_Y (1767), KU_PBOM_WAL1_Y (1770).
move_KU_PBOM_WAL1_N:                    # 1760
    move 0, 0x7F, 0
      stop

move_KU_TENAG_N:                        # 1774
    move 0x85002000, 0, 0
      frames 6, 90, 90
      throw 0, M_KU_TENAG_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 6
    at_turn 20, -0x4000
    at_sound 28, sd_kaiten1_22
    at_state 52, 23
    at_hand 70, 0, 1, 82
    at_hand 70, 1, 1, 82
    at_end

move_KU_TENAG_Y:                        # 1759
    move 0x87001800, 0, 0
      frames 6, 54, 119
      mash 61, 103, 699, 32
      lands_at 50, -0x4000
      events
    at_face 1, 1
    at_face 40, 0
    at_state 52, 23
    at_wall_hit 52, 1, M_DMY_TA_DOWN_B, 60
    at_end

move_KU_GMS_N:                          # 1762
    move 0x87002800, 0, 0
      frames 10, 206, 206
      throw 70, M_KU_GMS_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 3
    at_sound 113, sd_kaiten1_22
    at_hand 134, 0, 1, 156
    at_hand 134, 1, 1, 156
    at_end

move_KU_GMS_Y:                          # 1768
    move 0x85021000, 0, 4
      lands_at 119
      events
    at_face 1, 1
    at_sound 117, sd_Down05_16
    at_effect 117, 5, 9
    at_end

move_KU_BM_NAGE_N:                      # 1769
    move 0x85002800, 0, 0
      frames 10, 159, 159
      throw 20, M_KU_BM_NAGE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_hand 92, 0, 1, 104
    at_hand 92, 1, 1, 104
    at_sound 138, sd_kaiten1_22
    at_end

move_KU_BM_NAGE_Y:                      # 1763
    move 0x85021000, 0, 4
      lands_at 142
      events
    at_face 1, 1
    at_sound 88, sd_submission01_22
    at_part_effect 88, 3
    at_hurt 90, 40
    at_sound 142, sd_Down05_16
    at_effect 142, 5, 9
    at_end

move_KU_ATAMA_N:                        # 1794
    move 0x85002000, 0, 0
      frames 6, 95, 95
      throw 0, M_ATAMA_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 5
    at_turn 20, 0x4000
    at_sound 88, sd_motion4e_44
    at_state 95, 23
    at_hand 100, 0, 1, 104
    at_hand 100, 1, 1, 104
    at_end

move_KU_ATAMA_Y:                        # 1776
    move 0x87001800, 0, 0
      frames 6, 96, 154
      mash 97, 141, 699, 45
      lands_at 69, 0x4000, 1
      events
    at_face 1, 1
    at_state 95, 23
    at_wall_hit 95, 1, M_DMY_TA_DOWN_B, 60
    at_face 142, 0
    at_end

move_KU_SUR_NG_N:                       # 1761
    move 0x85002000, 0, 0
      frames 10, 51, 91
      throw 40, M_KU_SUR_NG_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 19, sd_kaiten1_22
    at_voice 51, 1
    at_sound 54, sd_Khit6_22
    at_sound 61, sd_kaiten1_22
    at_state 66, 23
    at_hand 84, 0, 1, 91
    at_hand 84, 1, 1, 91
    at_end

move_KU_SUR_NG_Y:                       # 1771
    move 0x87021800, 0, 4
      lands_at 87, -0x8000
      events
    at_face 1, 1
    at_state 71, 23
    at_wall_hit 71, 1, M_DMY_TA_DOWN_B, 50
    at_wall_hit 81, 0, M_DMY_TA_DOWN_B, 0
    at_sound 87, sd_Down05_16
    at_effect 87, 5, 9
    at_end

move_KU_SUR_OLI_N:                      # 1790
    move 0x85002000, 0, 0
      frames 10, 190, 190
      throw 50, M_KU_SUR_OLI_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 45, sd_kaiten1_22
    at_sound 50, sd_Khit6_22
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_state 170, 23
    at_end

move_KU_SUR_OLI_Y:                      # 1782
    move 0x87021800, 0, 4
      lands_at 97, -0x8000
      events
    at_face 1, 1
    at_sound 90, sd_submission01_8
    at_part_effect 97, 3
    at_state 170, 23
    at_effect 178, 5, 9
    at_sound 179, sd_Down05_16
    at_end

move_KU_LUNER_PRESSURE_N:               # 1795
    move 0x85002000, 0, 0
      frames 10, 160, 160
      throw 65, M_KU_LUNER_PRESSURE_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x8000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 38, sd_kaiten1_22
    at_hand 110, 0, 1, 132
    at_hand 110, 1, 1, 132
    at_state 135, 23
    at_end

move_KU_LUNER_PRESSURE_Y:               # 1777
    move 0x87021800, 0, 4
      lands_at 97, -0x8000
      events
    at_face 1, 1
    at_sound 50, sd_kaiten1_22
    at_sound 70, sd_kaiten1_22
    at_sound 97, sd_Down05_16
    at_effect 97, 5, 9
    at_state 135, 23
    at_end

move_KU_THFB_N:                         # 1783
    move 0x85002C00, 0, 0
      frames 6, 74, 77
      throw 0, M_KU_RAX_FRI_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 5
    at_sound 38, sd_motion4e_44
    at_state 40, 23
    at_flip_mirror 70
    at_hand 71, 0, 1, 76
    at_hand 71, 1, 1, 76
    at_end

move_KU_RAX_FRI_Y:                      # 1784
    move 0x85001000, 0, 0
      frames 6, 40, 100
      lands_at 38
      mash 47, 91, 699, 27
      events
    at_face 1, 1
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 60
    at_effect 47, 0x30003, 9
    at_wall_hit 47, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 67, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 74, 0, M_DMY_TA_DOWN_B, 0
    at_effect 74, 0, 9
    at_face 86, 0
    at_end

# Also KU_KOSURI_N (1779), KU_KOSURI_Y (1792), KU_KABENAGE_N (1793).
move_KU_KABENAGE_Y:                     # 1775
    move 0, 0x7F, 0
      stop

move_HIZAKERI2_N:                       # 1810
    move 0x85002000, 0, 0
      frames 10, 104, 105
      throw 20, M_HIZAKERI2_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      events
    at_voice 10, 5
    at_sound 32, sd_motion4e_44
    at_sound 64, sd_motion4e_44
    at_end

move_HIZAKERI2_Y:                       # 1809
    move 0x87021800, 0, 4
      lands_at 70, -0x8000
      events
    at_face 1, 1
    at_sound 39, sd_Khit1_22
    at_hurt 40, 20
    at_sound 69, sd_Khit1_22
    at_status 118, 24
    at_sound 122, sd_Down05_16
    at_effect 122, 5, 9
    at_end

move_TECHNO_WIN_POSE_B:                 # 1799
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 19, 10
    at_voice 73, 10
    at_face 130, 1
    at_voice 160, 11
    at_face 200, 3
    at_voice 245, 9
    at_end

move_GRACE_WIN_POSE_A:                  # 1801
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_hand 60, 1, 1, 70
    at_end

move_GRACE_WIN_POSE_B:                  # 2116
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_hand 90, 0, 1, 100
    at_hand 90, 1, 1, 100
    at_end

move_GRACE_WIN_POSE_C:                  # 2210
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 40, sd_kaiten1_22
    at_voice 43, 3
    at_hand 78, 0, 0, 88
    at_hand 78, 1, 0, 88
    at_end

move_BM_WIN_POSE_A:                     # 1806
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GAS_GRA_BINTA:                     # 1811
    move 0x94840000, 0x80, 0, 0x20010000
      frames 22, 25, 64
      attack 5, 1, 26, 32768, 0, 0x2001E, 9, 1
      blow_kind 0x10000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 0
    at_hand 16, 1, 0, 20
    at_sound 20, sd_motion4e_44
    at_no_status 22, 3
    at_no_status 25, 13
    at_no_state 35, 2
    at_hand 36, 1, 1, 46
    at_end

move_GAS_GU_MDKI:                       # 1812
    move 0x94840002, 0x80, 0, 0x20010000
      frames 25, 27, 70
      attack 14, 1, 22, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x80028000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 22, sd_motion4e_44
    at_no_status 25, 3
    at_no_status 27, 13
    at_no_state 38, 2
    at_end

move_GAS_GU_STRAIGHT:                   # 1813
    move 0x94840002, 0x80, 0, 0x20010000
      frames 29, 30, 60
      attack 27, 1, 22, 32768, 0, 0x6000F, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 27, sd_motion4e_44
    at_no_status 29, 3
    at_no_status 30, 13
    at_no_state 40, 2
    at_end

move_GAS_SUSO_KI:                       # 1814
    move 0x9C840002, 0x80, 0, 0x20010000
      frames 21, 24, 80
      attack 14, 1, 23, 32768, 0, 0x60014, 6, 1
      blow_kind 0x80000200
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 18, sd_motion4e_44
    at_no_status 21, 3
    at_no_status 24, 13
    at_no_state 41, 2
    at_end

move_GAS_GAT_HIJI:                      # 1815
    move 0x9C840002, 0x80, 0, 0x20010000
      frames 24, 26, 70
      attack 3, 1, 27, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 23, sd_motion4e_44
    at_no_status 24, 3
    at_no_status 26, 13
    at_no_state 36, 2
    at_end

move_GAS_GU_UPPER:                      # 1816
    move 0x94840002, 0x80, 0, 0x20010000
      frames 23, 26, 60
      attack 6, 1, 22, 32768, 0, 0x60014, 6, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 21, sd_motion4e_44
    at_no_status 23, 3
    at_no_status 26, 13
    at_no_state 36, 2
    at_end

move_GAS_GU_HIZA:                       # 1817
    move 0x94840402, 0x80, 0, 0x20010000
      frames 23, 25, 60
      attack 8, 1, 22, 32768, 0, 0x60018, 5, 1
      blow_kind 0xC00
      events
    at_voice 1, 1
    at_effect 20, 0x20003, 9
    at_sound 24, sd_kaiten1_22
    at_no_status 23, 3
    at_no_status 25, 13
    at_no_state 39, 2
    at_flip_mirror 50
    at_end

move_GAS_GU_HIP:                        # 1818
    move 0x9C840002, 0x80, 0, 0x20010000
      frames 25, 28, 70
      attack 34, 1, 22, 32768, 0, 0x60018, 5, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 24, sd_motion4e_44
    at_no_status 25, 3
    at_no_status 28, 13
    at_no_state 38, 2
    at_end

move_GAS_GU_SKICK:                      # 1819
    move 0x95840002, 0x80, 0, 0x20010000
      frames 28, 30, 70
      attack 10, 1, 22, 32768, 0, 0x6000F, 5, 1
      blow_kind 0x28000
      events
    at_voice 1, 0
    at_effect 18, 0x10003, 9
    at_sound 26, sd_kaiten1_22
    at_no_status 28, 3
    at_no_status 30, 13
    at_no_state 39, 2
    at_end

move_CHARI_TEST:                        # 1861
    move 0x84800004, 0, 0
      frames 1, 1, 140
      attack 5, 1, 40, 0, 0, 0xA000F, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 30, 2
    at_weapon 140, 0, 18
    at_end

# Also RAX_GU_TA_ST (1833), MAHLER_GU_TA_ST (1835), PICKY_GU_TA_ST (1837), GRACE_GU_TA_ST (1842),
# JANE_GU_TA_ST (1848), BAN_GU_TA_ST (1853), TKO_GU_TA_ST (1854), TECHNO_GU_TA_ST (2145).
move_SANMAN_GU_TA_ST:                   # 1822
    move 0x40040000, 0, 3
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also GRACE_GU_TA_EN (1828), BAN_GU_TA_EN (1829), TKO_GU_TA_EN (1832), SANMAN_GU_TA_EN (1844),
# MAHLER_GU_TA_EN (1849), PICKY_GU_TA_EN (1850), RAX_GU_TA_EN (1855), TECHNO_GU_TA_EN (2144).
move_JANE_GU_TA_EN:                     # 1825
    move 0x20000000, 3, 0
      stop

# Also PICKY_GU_WALKF (1834), RAX_GU_WALKF (1838), GRACE_GU_WALKF (1847), GRACE_GU_WALKF_EP
# (2981), PICKY_GU_WALKF_EP (2984), RAX_GU_WALKF_EP (2986), SANMAN_GU_WALKF_EP (2989).
move_SANMAN_GU_WALKF:                   # 1826
    move 0x4240000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also JANE_GU_WALKF (1843).
move_MAHLER_GU_WALKF:                   # 1831
    move 0x4240000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also RAX_GU_WALKB (1827), SANMAN_GU_WALKB (1836), GRACE_GU_WALKB (1856), GRACE_GU_WALKB_EP
# (2980), PICKY_GU_WALKB_EP (2983), RAX_GU_WALKB_EP (2985), SANMAN_GU_WALKB_EP (2988).
move_PICKY_GU_WALKB:                    # 1824
    move 0x4340000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TOKIO_GU_WALKB:                    # 2573
    move 0x4340000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TOKIO_GU_WALKF:                    # 2574
    move 0x4240000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also JANE_GU_WALKB (1852).
move_MAHLER_GU_WALKB:                   # 1823
    move 0x4340000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_GRACE_GU_TA:                       # 1830
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_JANE_GU_TA:                        # 1839
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_MAHLER_GU_TA:                      # 1840
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PICKY_GU_TA:                       # 1841
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SANMAN_GU_TA:                      # 1845
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RAX_GU_TA:                         # 1851
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_AK_TA_F_00_R1:                     # 1821
    move 0x24000000, 0x7F, 0x7F
      stop

move_AK_TA_B_00_R1:                     # 1820
    move 0x24000000, 0x7F, 0x7F
      stop

move_MOROTE:                            # 1747
    move 0x84800000, 0, 0, 8
      frames 31, 32, 58
      attack 40, 1, 30, 0, 0, 0xA0017, 5
      events
    at_hand 1, 0, 1, 19
    at_hand 1, 1, 1, 19
    at_voice 5, 2
    at_sound 27, sd_motion4e_44
    at_hand 29, 0, 0, 30
    at_hand 29, 1, 0, 30
    at_hand 50, 0, 1, 55
    at_hand 50, 1, 1, 55
    at_end

move_MAL_B_REVV2_N:                     # 1876
    move 0x87022000, 0, 4
      frames 10, 145, 145
      throw 50, M_MAL_B_REVV2_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_status 95, 16
    at_state 120, 23
    at_end

move_MAL_B_REVV2_Y:                     # 1874
    move 0x85021100, 0, 0x7F
      lands_at 95
      events
    at_face 1, 1
    at_sound 95, sd_Down05_16
    at_end

move_GA_RABBIT_KNEE:                    # 1869
    move 0x8C840002, 0, 0, 0x20010000
      frames 29, 31, 65
      attack 38, 3, 24, 0, 0, 0x20014, 6, 0, 20
      events
    at_voice 1, 0
    at_sound 22, sd_kaiten1_22
    at_no_status 31, 13
    at_no_state 36, 2
    at_sound 51, sd_punchD_2_22
    at_end

move_GA_RABBIT_KNEE_R:                  # 1945
    move 0x8C840802, 0, 0, 0x20010000
      frames 29, 31, 65
      attack 38, 3, 24, 0, 0, 0x20014, 6, 0, 20
      events
    at_voice 1, 0
    at_sound 23, sd_kaiten1_22
    at_no_status 31, 13
    at_no_state 36, 2
    at_sound 51, sd_punchD_2_22
    at_end

# Also GITA_EP (2855).
move_GITA:                              # 1868
    move 0x84800000, 0, 0
      frames 28, 31, 62
      attack 5, 1, 35, 0, 0, 6, 10
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 4, 1, 18
    at_trail 18, 10, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 25, sd_kaiten1_22
    at_voice 26, 0
    at_weapon 62, 0, 18
    at_end

move_GITA2FOX:                          # 1875
    move 0x8C800000, 0x7F, 0
      frames 34, 37, 80
      attack 15, 1, 20, 0, 0, 0x17, 5
      blow_kind 0x440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 21, 0
    at_sound 37, sd_GuitarFill16
    at_sound 100, sd_motion4e_44
    at_end

move_MJ_FOX_01:                         # 1871
    move 0x84800000, 0, 0, 8
      frames 36, 41, 68
      attack 15, 1, 30, 0, 0, 0xA0017, 5
      blow_kind 0x440000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 21, 0
    at_sound 34, sd_kaiten1_22
    # (no end of its own: the head of the next move ends the list)

move_SWING:                             # 1870
    move 0x85800000, 0, 0
      frames 24, 27, 50
      attack 5, 1, 24, 0, -0x4000, 0x2001C, 11
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_voice 16, 0
    at_trail 18, 10, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 20, sd_kaiten1_22
    at_weapon 56, 0, 18
    at_end

move_GUITAR_UPPER:                      # 1873
    move 0x84800000, 0, 0
      frames 36, 39, 80
      attack 5, 1, 35, 0, 0, 0xA0014, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 9, 1, 18
    at_trail 23, 10, 255, 24, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 30, 2
    at_sound 33, sd_kaiten1_22
    at_weapon 80, 0, 18
    at_end

move_GRACE_KICK03:                      # 1866
    move 0x8C800400, 0, 0
      frames 47, 49, 110
      attack 38, 3, 30, 32768, 0, 6, 10
      events
    at_sound 21, sd_kaiten1_22
    at_sound 44, sd_kaiten1_22
    at_turn 49, -0x8000
    at_flip_mirror 49
    at_end

move_GRACE_KICK04:                      # 1863
    move 0x8C800100, 0, 0x7F
      frames 49, 51, 80
      attack 9, 1, 30, 32768, 0, 0x2000A
      choice 1, 51, M_GRACE_KICK04_HIT
      choice 2, 51, M_GRACE_KICK04_HIT
      events
    at_sound 23, sd_kaiten1_22
    at_sound 46, sd_kaiten1_22
    at_sound 52, sd_Khit6_22
    at_effect 52, 5, 9
    at_lie_down 52
    at_end

move_GRACE_KICK04_HIT:                  # 1877
    move 0x8D000400, 0x7F, 0
      frames 1, 70, 70
      events
    at_sound 35, sd_Khit6_22
    at_flip_mirror 35
    at_end

move_GRACE_KICK05:                      # 1864
    move 0x8C800000, 0, 0
      frames 37, 39, 90
      attack 10, 1, 30, 32768, 0, 0x20008
      events
    at_sound 22, sd_kaiten1_22
    at_sound 37, sd_kaiten1_22
    at_sound 46, sd_Khit6_22
    at_end

move_GRACE_KICK06:                      # 1865
    move 0x8C800000, 0, 0
      frames 38, 40, 85
      attack 9, 1, 30, 32768, 0, 6, 10
      events
    at_end

move_GAS_GU_BINTA:                      # 1881
    move 0x95840002, 0x80, 0, 0x20010000
      frames 25, 28, 64
      attack 5, 1, 26, 32768, 0, 0x2001E, 9, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 0
    at_hand 19, 1, 0, 24
    at_sound 24, sd_motion4e_44
    at_no_status 25, 3
    at_no_status 29, 13
    at_no_state 41, 2
    at_hand 42, 0, 1, 52
    at_hand 42, 1, 1, 52
    at_end

move_MAHLER_OPEN_POSE_A:                # 1887
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_MAHLER_OPEN_POSE_B:                # 1888
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 85, sd_motion4e_44
    at_end

move_BAHN_WIN_POSE_A:                   # 1882
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 190, 15
    at_end

move_BAHN_WIN_POSE_B:                   # 1802
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 114, 0, 2, 122
    at_hand 114, 1, 2, 122
    at_voice 120, 9
    at_end

move_BAHN_WIN_POSE_C:                   # 1883
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 128, 10
    at_end

move_BM_WIN_POSE_B:                     # 1884
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_JANE_WIN_POSE_A:                   # 1885
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 58, sd_Khit6_22
    at_sound 60, sd_motion4e_44
    at_face 60, 3
    at_face 80, 0
    at_end

# Also JANE_WIN_POSE_B_EP (2997).
move_JANE_WIN_POSE_B:                   # 1803
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 70, 3
    at_voice 75, 9
    at_face 85, 0
    at_end

move_JANE_WIN_POSE_C:                   # 1886
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 22, 3
    at_voice 25, 9
    at_voice 90, 8
    at_end

move_MAHLER_WIN_POSE_C:                 # 1890
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 5, 8
    at_voice 60, 13
    at_voice 215, 10
    at_end

move_RAX_WIN_POSE_A:                    # 1891
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_hand 78, 0, 5, 88
    at_voice 86, 8
    at_hand 97, 0, 2, 107
    at_end

# Also RAX_WIN_POSE_B_GT (2246), B_RAX_WIN_POSE_B_EP (2818), RAX_WIN_POSE_B_EP (2958).
move_RAX_WIN_POSE_B:                    # 1808
    move 0x400000, 0x7F, 0x7F
      weapon_motion 2818
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 77, 12
    at_end

# Also RAX_WIN_POSE_C_EP (2987).
move_RAX_WIN_POSE_C:                    # 1892
    move 0x400000, 0x7F, 0x7F
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 35, sd_kaiten1_22
    at_sound 38, sd_GtrHit01_22
    at_sound 67, sd_kaiten1_22
    at_sound 70, sd_GtrHit01_22
    at_hand 95, 0, 2, 105
    at_sound 105, sd_GuiterFill3_11
    at_sound 160, sd_GuitarFill16
    at_end

move_RENTA_WIN_POSE_A:                  # 1893
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 0, 255, 100, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 1, 255, 100, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 40, sd_kaiten1_22
    at_sound 79, sd_punchD_2_22
    at_trail 120, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 120, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 149, sd_Bigswing2_16
    at_trail 160, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 160, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 178, sd_Bigswing2_16
    at_sound 190, sd_explosion00_16
    at_trail 200, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 200, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 203, sd_Bigswing2_16
    at_sound 216, sd_Bigswing2_16
    at_sound 240, sd_Bigswing2_16
    at_trail 240, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 240, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 250, sd_Bigswing2_16
    at_sound 277, sd_Bigswing2_16
    at_end

move_RENTA_WIN_POSE_B:                  # 1804
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 10, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 40, sd_kaiten1_22
    at_sound 57, sd_punchD_2_22
    at_trail 80, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 80, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 100, sd_Bigswing2_16
    at_trail 120, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 120, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 125, sd_Bigswing2_16
    at_trail 160, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 160, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 167, sd_Bigswing2_16
    at_sound 190, sd_Bigswing2_16
    at_trail 200, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 200, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 210, sd_Bigswing2_16
    at_sound 255, sd_Bigswing2_16
    at_trail 240, 0, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 240, 1, 255, 40, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 270, sd_Thunder2_22
    at_sound 282, sd_Bigswing2_16
    at_end

move_SANMAN_WIN_POSE_A:                 # 1800
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 66, 10
    at_hand 81, 1, 4, 94
    at_end

move_SAN_WIN_POSE_B:                    # 1894
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_effect 5, 0x20003, 9
    at_sound 12, sd_kaiten1_22
    at_voice 40, 2
    at_effect 76, 0x30003, 9
    at_voice 80, 1
    at_voice 100, 1
    at_effect 110, 0x30003, 9
    at_voice 120, 1
    at_voice 142, 1
    at_effect 150, 0x30003, 9
    at_voice 164, 1
    at_voice 186, 1
    at_effect 190, 0x30003, 9
    at_voice 208, 1
    at_voice 230, 1
    at_end

move_SAN_WIN_POSE_C:                    # 1895
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 18, 2
    at_voice 40, 2
    at_voice 65, 2
    at_voice 90, 2
    at_voice 115, 9
    at_end

move_TOKIO_WIN_POSE_A:                  # 1896
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_hand 85, 1, 0, 95
    at_voice 95, 8
    at_hand 150, 1, 1, 170
    at_hand 150, 0, 1, 170
    at_end

move_TOKIO_WIN_POSE_B:                  # 1897
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 71, 10
    at_end

move_TOKIO_WIN_POSE_C:                  # 1797
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 91, 14
    at_end

move_AK_TA_B_00_WALK:                   # 1878
    move 0x5200000, 0x7F, 0x7F
      stop

move_AK_TA_F_00_WALK:                   # 1879
    move 0x5200000, 0x7F, 0x7F
      stop

# Also BACKWALK2 (2174).
move_BACKWALK:                          # 2173
    move 0x24200000, 0x7F, 0x7F
      events
    at_wall_hit 1, 1, M_DMY_TA_DOWN_B, 10
    at_end

move_RUN_BACK:                          # 1880
    move 0x24200000, 0x7F, 0x7F
      events
    at_wall_hit 1, 1, M_DMY_TA_DOWN_B, 10
    at_end

move_D_FACE_N:                          # 1899
    move 0x85002800, 0, 0
      frames 1, 110, 110
      throw 30, M_D_FACE_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 1, 5
    at_state 100, 23
    at_end

move_D_FACE_Y:                          # 1900
    move 0x87021100, 4, 0x7F
      lands_at 49, -0x8000
      events
    at_face 1, 1
    at_sound 50, sd_Down05_16
    at_effect 50, 5, 9
    at_state 100, 23
    at_end

move_DWN_TSUKAMI:                       # 1898
    move 0x84800200, 0, 0
      frames 14, 15, 45
      attack 40, 9, 0, 32768, 0, 7
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_KANI_N:                            # 1911
    move 0x87002800, 0x7F, 0
      frames 1, 100, 100
      throw 30, M_KANI_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 1, 1
    at_state 50, 23
    at_end

move_KANI_Y:                            # 1912
    move 0x87021100, 0, 0x7F
      lands_at 26, -0x4000
      events
    at_face 1, 1
    at_voice 1, 18
    at_sound 26, sd_Down05_16
    at_effect 26, 5, 9
    at_state 50, 23
    at_end

move_SCREW_DDT_N:                       # 1915
    move 0x85022800, 0, 4
      frames 10, 115, 115
      throw 40, M_SCREW_DDT_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 15
    at_status 78, 16
    at_state 85, 23
    at_end

# Also DMY_SCREW_DDT_Y (2760).
move_SCREW_DDT_Y:                       # 1916
    move 0x87021000, 0, 4
      lands_at 78, -0x8000
      events
    at_face 1, 1
    at_sound 78, sd_Down05_16
    at_effect 78, 5, 9
    at_state 85, 23
    at_end

move_GITA2FOX2UPPER:                    # 1902
    move 0x84800000, 0, 0
      frames 19, 23, 60
      attack 5, 1, 35, 0, 0, 0xA0014, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 10, 2
    at_trail 14, 10, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 16, sd_motion4e_44
    at_weapon 40, 0, 18
    at_end

move_GITTAN:                            # 1906
    move 0x84800000, 0, 0
      frames 20, 21, 60
      attack 5, 4, 14, 32768, 0, 0x20007
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 15, 0
    at_sound 17, sd_motion4e_44
    at_weapon 60, 0, 18
    at_end

move_TSUKI:                             # 1917
    move 0x84800000, 0, 0, 0x20000000
      frames 26, 28, 66
      attack 5, 1, 35, 0, 0, 0xA000F, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 21, 0
    at_sound 23, sd_motion4e_44
    at_no_state 30, 2
    at_end

move_GITA_TOE:                          # 1905
    move 0x84800000, 0, 0
      frames 17, 19, 50
      attack 15, 1, 25, 0, 0, 0x2000A, 1
      blow_kind 0x440000
      events
    at_weapon 1, 1, 18
    at_effect 1, 0x10003, 9
    at_voice 8, 0
    at_sound 10, sd_kaiten1_22
    at_weapon 40, 0, 18
    at_end

move_GITA_GITA:                         # 1903
    move 0x85800000, 0x7F, 0
      frames 33, 36, 70
      attack 5, 1, 30, 0, 0, 0x80006, 10
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_trail 20, 10, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 26, 0
    at_sound 30, sd_motion4e_44
    at_weapon 70, 0, 18
    at_end

move_GITA_GITA_CHON:                    # 1904
    move 0x85800000, 0x7F, 0
      frames 21, 23, 61
      attack 5, 2, 10, 0, 0, 3
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_sound 18, sd_kaiten1_22
    at_weapon 57, 0, 18
    at_end

move_GITA2FOX2LK:                       # 1901
    move 0x94800000, 0, 0x80
      frames 19, 22, 54
      attack 14, 2, 20, 0, 0, 0x4020019, 1
      blow_kind 0x80010000
      events
    at_weapon 1, 1, 18
    at_sound 22, sd_kaiten1_22
    at_weapon 50, 0, 18
    at_end

move_GORON:                             # 1907
    move 0x9C800000, 0x80, 0x80
      frames 28, 30, 54
      attack 38, 2, 20, 0, 0, 3
      events
    at_turn_flag 5, 31
    at_voice 20, 4
    at_sound 24, sd_kaiten1_22
    at_end

move_GORON_GORON:                       # 1908
    move 0x9C800000, 0x80, 0x80
      frames 28, 30, 54
      attack 38, 2, 20, 0, 0, 0x2001D, 1
      events
    at_turn_flag 1, 31
    at_voice 20, 4
    at_sound 24, sd_kaiten1_22
    at_end

move_TOE_TOE_ELBO:                      # 1921
    move 0x84800000, 0, 0
      frames 31, 34, 60
      attack 3, 1, 19, 0, 0, 0x30011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 29, sd_motion4e_44
    at_end

move_L_JUMP_GUITER:                     # 1919
    move 0x8C880000, 0, 0
      frames 45, 50, 80
      attack 13, 3, 26, 32768, 0, 0xA0013, 9
      jump 0, 1, 1, 45, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_weapon 1, 1, 18
    at_voice 45, 0
    at_sound 45, sd_motion4e_44
    at_end

move_S_JUMP_GUITER:                     # 1920
    move 0x8C880000, 0, 0
      frames 32, 37, 65
      attack 13, 3, 20, 32768, 0, 0x20006, 10, 0, 19
      jump 0, 1, 1, 32, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_weapon 1, 1, 18
    at_voice 33, 0
    at_sound 33, sd_motion4e_44
    at_end

move_WALK_F:                            # 1939
    move 0x4200000, 0, 1
      stop

move_WALK_B:                            # 1938
    move 0x4300000, 0, 2
      stop

move_CHA_GUSY_GUTA:                     # 1923
    move 0x20040000, 0x83, 3
      next_move 0x7FFC
      stop

# Also CHA_GU_TA_ST (2049).
move_CHA_TA_GU:                         # 1931
    move 0x40040000, 0, 3
      next_move 0x7FFC
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_CHA_GU_TA:                         # 1927
    move 0x20000000, 3, 0
      stop

move_CHA_GU_TA_EN:                      # 2048
    move 0x20000000, 3, 0
      stop

move_CHA_SY_GUSY:                       # 1928
    move 0x50040000, 0x80, 0x83
      next_move 0x7FFB
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_CHA_GUSY_SY:                       # 1924
    move 0x30000000, 0x83, 0x80
      stop

move_CHA_GUTA:                          # 1925
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_CHA_GUSY:                          # 1922
    move 0x10040000, 0x83, 0x83
      next_move 0x7FFF
      stop

move_CHA_TA_KAMAE:                      # 1932
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also CHA_TA_KA_00 (2171).
move_CHA_TA_KA:                         # 2052
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_CHA_SY_KAMAE:                      # 1929
    move 0x10400000, 0x80, 0x80
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_CHA_GU_SY:                         # 2046
    move 0x10040000, 0x83, 0x83
      next_move 0x7FFF
      stop

move_CHA_GU_TA_00:                      # 2047
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_TOKIO_GU_TA:                       # 1936
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_JU_RKI_00:                         # 1942
    move 0x8C880800, 0, 0
      frames 13, 15, 44
      attack 14, 1, 30, 0, 0, 0x20011
      blow_kind 0x80028000
      jump 0, 1, 3, 10, 1.0, 0.0, 1.0
      events
    at_effect 1, 0x20003, 9
    at_sound 10, sd_kaiten1_22
    at_end

move_TEC_SYKI_LDROP:                    # 1946
    move 0x94800100, 0x80, 0x7F
      frames 34, 36, 70
      attack 38, 2, 18, 32768, 0, 0x22
      events
    at_sound 18, sd_kaiten1_22
    at_lie_down 40
    at_down_time 40, 40
    at_sound 56, sd_Khit6_22
    at_end

move_TEC_SY_SKI:                        # 1947
    move 0x94800000, 0x80, 0x80
      frames 23, 27, 65
      attack 38, 2, 14, 32768, 0, 0x22, 0, 0, 22
      blow_kind 0x10000
      events
    at_trail 18, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 20, sd_kaiten1_22
    at_turn 60, -0x8000
    at_end

move_BAHN_OPEN_POSE_A:                  # 1948
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_RAX_OPEN_POSE_A:                   # 1950
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_weapon 1, 1, 10
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 115, sd_kaiten1_22
    at_weapon 126, 0, 18
    at_end

move_RAX_OPEN_POSE_B:                   # 1644
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 114, sd_motion4e_44
    at_end

move_RAX_OPEN_POSE_C:                   # 1951
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_weapon 1, 1, 10
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 15, 0, 5, 25
    at_hand 80, 0, 6, 90
    at_hand 105, 0, 1, 115
    at_sound 136, sd_kaiten1_22
    at_weapon 150, 0, 18
    at_end

move_RENTA_OPEN_POSE_B:                 # 1952
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 30, sd_kaiten1_22
    at_sound 42, sd_kaiten1_22
    at_sound 58, sd_punchD_2_22
    at_sound 130, sd_motion4e_44
    at_end

move_SAN_OPEN_POSE_B:                   # 1953
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 0, 10
    at_sound 35, sd_Armer4e_22
    at_sound 43, sd_Armer4e_22
    at_hand 50, 0, 0, 60
    at_hand 50, 1, 0, 60
    at_voice 68, 17
    at_voice 88, 17
    at_voice 114, 2
    at_end

move_SAN_OPEN_POSE_C:                   # 1954
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_submission01_22
    at_sound 45, sd_submission01_22
    at_voice 98, 5
    at_end

move_TECHNO_OPEN_POSE_C:                # 1955
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_sound 83, sd_Ketsu_00
    at_sound 104, sd_Ketsu_00
    at_hand 140, 1, 1, 150
    at_end

move_JANE_OPEN_POSE_B:                  # 1949
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TOKIO_OPEN_POSE_A:                 # 1956
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 15, sd_motion4e_44
    at_sound 47, sd_motion4e_44
    at_sound 69, sd_motion4e_44
    at_sound 79, sd_motion4e_44
    at_sound 90, sd_kaiten1_22
    at_sound 154, sd_kaiten1_22
    at_end

move_TOKIO_OPEN_POSE_B:                 # 1957
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 28, 1, 2, 33
    at_hand 28, 0, 2, 33
    at_sound 32, sd_bakuten1_22
    at_sound 51, sd_punchD_2_22
    at_hand 65, 1, 1, 81
    at_hand 65, 0, 1, 81
    at_end

move_KA_DOWN:                           # 1958
    move 0x8C020000, 0x7F, 0x7F
      next_move 0x7FFF
      frames 1, 12, 52
      jump 0, 2, 52, 52, 1.15, 0.0, 1.0
      stop

move_PUNCH_TEC01:                       # 1959
    move 0x84800000, 0, 0
      frames 11, 12, 24
      attack 5, 0, 12, 0, 0, 0x10000, 0, 0, 13, 15
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_PUNCH_TEC02:                       # 1960
    move 0x84800000, 0x7F, 0
      frames 13, 14, 28
      attack 6, 0, 8, 0, 0, 0x4000000, 0, 0, 14, 16
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_PUNCH_TEC03:                       # 1961
    move 0x84800000, 0, 0
      frames 18, 20, 38
      attack 26, 1, 19, 0, 0, 0x1B, 10, 0, 17
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 15, 0
    at_sound 17, sd_motion4e_44
    at_end

move_PUKI_TEC:                          # 1963
    move 0x84800000, 0, 0
      frames 24, 26, 50
      attack 15, 7, 32, 0, -0x2AAB, 0x40A000E
      blow_kind 0x440000
      events
    at_effect 1, 0x10003, 9
    at_sound 22, sd_kaiten1_22
    at_end

move_PPPK_TEC:                          # 1962
    move 0x84800000, 0, 0
      frames 19, 22, 55
      attack 15, 7, 20, 0, -0x2AAB, 0x402000E
      blow_kind 0x440000
      events
    at_voice 11, 0
    at_trail 15, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_kaiten1_22
    at_end

move_TEC_SY_PU:                         # 1964
    move 0x94800000, 0x80, 0x80
      frames 13, 14, 28
      attack 5, 6, 10, 0, 0, 0x10002, 0, 0, 12, 15, 16
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_LOW_DROP_R:                        # 1966
    move 0x94800900, 0x80, 0x7F
      frames 20, 23, 48
      attack 21, 2, 14, 32768, 0, 0x22
      events
    at_sound 18, sd_kaiten1_22
    at_lie_down 40
    at_down_time 40, 40
    at_sound 43, sd_Khit6_22
    at_end

move_MAHLER_TA_KAMAE_FV2:               # 1967
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SCREW_BUSTER_N:                    # 1969
    move 0x85002800, 0, 0
      frames 10, 257, 257
      throw 55, M_SCREW_BUSTER_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 6
    at_effect 170, 0x80, 9
    at_sound 178, sd_Sonic03_16
    at_voice 213, 7
    at_end

# Also DMY_SCREW_BUSTER_Y (2758).
move_SCREW_BUSTER_Y:                    # 1970
    move 0x85021100, 0, 0x7F
      lands_at 217
      events
    at_face 1, 1
    at_throw_camera 16, 1, 0, 1
    at_sound 217, sd_Down05_16
    at_effect 217, 5, 9
    at_sound 218, sd_explosion_03
    at_end

move_DWN_ATK:                           # 1975
    move 0x8C880200, 0, 0
      frames 45, 47, 106
      attack 5, 4, 30, 32768, 0, 0x20007
      jump 0, 1, 16, 44, 0.79, 0.0, 1.0
      leap -1.5, 0.0, 1.2, 34, 1
      choice 1, 41, M_DAT_GUITAR01_ATK
      events
    at_weapon 1, 1, 18
    at_voice 10, 1
    at_sound 45, sd_Khit6_22
    at_weapon 100, 0, 18
    at_end

move_SINGLE_ACCELL:                     # 1982
    move 0x84800000, 0, 0, 0x20
      frames 61, 66, 90
      attack 14, 2, 20, 0, 0, 0x4020010
      blow_kind 0x10000
      events
    at_turning 1, 0
    at_turning 40, 1
    at_voice 40, 0
    at_sound 59, sd_Sonic03_16
    at_end

move_DOUBL_ACCELL:                      # 1974
    move 0x84800000, 0x7F, 0
      frames 41, 44, 70
      attack 14, 2, 30, 0, 0, 0x4020019
      blow_kind 0x10000
      events
    at_turning 1, 0
    at_turning 30, 1
    at_voice 30, 0
    at_sound 39, sd_Sonic03_16
    at_end

move_TRIPLE_ACCELL:                     # 1985
    move 0x84800000, 0x7F, 0
      frames 41, 44, 70
      attack 14, 2, 45, 0, 0, 0x4020019, 1
      blow_kind 0x10000
      events
    at_turning 1, 0
    at_turning 30, 1
    at_voice 30, 0
    at_sound 39, sd_Sonic03_16
    at_end

move_ACCELL_CANCEL:                     # 1971
    move 0x81000000, 0x7F, 0
      frames 1, 14, 24
      events
    at_turning 1, 0
    at_turning 14, 1
    at_end

move_CR_FLY_N:                          # 1972
    move 0x87002800, 0, 0
      frames 10, 60, 60
      throw 30, M_CR_FLY_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 12, 5
    at_state 20, 23
    at_end

move_CR_FLY_Y:                          # 1973
    move 0x8D021000, 0x80, 4
      lands_at 83
      break_fall 79, 1, 999, 25
      events
    at_face 1, 1
    at_state 20, 23
    at_sound 22, sd_bakuten1_22
    at_wall_hit 68, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 75, 0, M_DMY_TA_DOWN_B, 0
    at_sound 83, sd_Down05_16
    at_effect 83, 5, 9
    at_end

move_WALL_GUITER:                       # 1986
    move 0x8C800000, 0, 0
      frames 57, 60, 90
      attack 5, 1, 35, 0, 0, 0x60013, 9
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_sound 15, sd_punchD_2_22
    at_sound 17, sd_kaiten1_22
    at_sound 30, sd_Net1e_22
    at_voice 30, 2
    at_trail 55, 10, 255, 11, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 55, sd_kaiten1_22
    at_sound 60, sd_Khit6_22
    at_weapon 88, 0, 18
    at_end

move_SUIMEN_GUITER:                     # 1983
    move 0x94800000, 0, 0x80
      frames 98, 103, 130
      attack 5, 2, 45, 0, 0, 0x820019, 1
      blow_kind 0x80A00000
      events
    at_weapon 1, 1, 18
    at_voice 90, 3
    at_sound 95, sd_motion4e_44
    at_weapon 130, 0, 18
    at_end

move_SUIMEN_GUITER_FAST:                # 1984
    move 0x94800000, 0x80, 0x80
      frames 15, 18, 50
      attack 5, 2, 30, 0, 0, 0x20019, 1
      blow_kind 0x80A00000
      events
    at_weapon 1, 1, 18
    at_voice 9, 3
    at_sound 11, sd_kaiten1_22
    at_weapon 50, 0, 18
    at_end

move_HINGIS2:                           # 1976
    move 0x84800000, 0, 0
      frames 39, 42, 80
      attack 5, 1, 38, 0, 0, 0xA0018, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 30, 3
    at_sound 37, sd_motion4e_44
    at_weapon 80, 0, 18
    at_end

move_UPPER_HINGIS:                      # 2111
    move 0x85800000, 0x7F, 0
      frames 29, 33, 70
      attack 5, 1, 32, 0, 0, 0xA0018, 5
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_trail 22, 10, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 23, 3
    at_sound 26, sd_kaiten1_22
    at_weapon 70, 0, 18
    at_end

# Also KAGAMI2MK (1978), KAGAMI2MK2LK (1979).
move_KAGAMI:                            # 1977
    move 0x84800000, 0, 0
      events
    at_end

move_KEMI_MID_PU:                       # 1980
    move 0x84800000, 0, 0
      frames 13, 16, 40
      attack 27, 1, 19, 16384, 0, 0x1B, 10
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_voice 11, 0
    at_sound 12, sd_motion4e_44
    at_end

move_KONO_KONO:                         # 1981
    move 0x85800000, 0x7F, 0
      frames 20, 24, 46
      attack 26, 1, 19, 0, 0, 0xA, 1, 0, 25, 27
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_sound 18, sd_motion4e_44
    at_end

move_KEMI_HOMING_K:                     # 2024
    move 0x8C880200, 0, 0
      frames 48, 49, 83
      attack 14, 3, 30, 0, 0, 0xA000F, 5
      jump 0, 10, 16, 47, 1.5, 0.0, 1.0
      leap -1.0, 0.0, 0.6, 40, 1
      blow_kind 0x80440000
      events
    at_voice 1, 1
    at_effect 10, 0x80, 9
    at_sound 47, sd_motion4e_44
    at_end

# Also B_BIKE_RIDE (2030).
move_BIKE_RIDE:                         # 2017
    move 0x80000001, 0, 0x7F
      next_move M_BIKE_KAMAE
      weapon_motion 2030
      events
    at_weapon 1, 1, 18
    at_sound 7, sd_motion4e_44
    at_status 11, 29
    at_sound 32, sd_punchD_2_22
    at_end

# Also B_BIKE_KAMAE (2028).
move_BIKE_KAMAE:                        # 2015
    move 0x400005, 0x7F, 0x7F
      next_move 0x7FFF
      weapon_motion 2028
      events
    at_weapon 1, 1, 18
    at_end

# Also B_BIKE_OFF (2029).
move_BIKE_OFF:                          # 2016
    move 0x80000005, 0x7F, 0
      frames 1, 42, 42
      weapon_motion 2029
      events
    at_weapon 1, 1, 18
    at_no_status 25, 29
    at_sound 25, sd_punchD_2_22
    at_no_status 32, 31
    at_weapon 40, 0, 18
    at_end

move_B_HOP:                             # 1860
    move 0x5200005, 0x7F, 0x7F
      frames 1, 26, 26
      weapon_motion 2032
      events
    at_weapon 1, 1, 18
    at_wheels 11, 30
    at_wheels 11, 25
    at_no_wheels 23, 30
    at_no_wheels 23, 25
    at_end

move_F_HOP:                             # 1859
    move 0x5200005, 0x7F, 0x7F
      frames 1, 26, 26
      weapon_motion 2036
      events
    at_weapon 1, 1, 18
    at_wheels 4, 31
    at_wheels 4, 26
    at_no_wheels 23, 31
    at_no_wheels 23, 26
    at_end

move_JUMP_FAN:                          # 1858
    move 0x8D800005, 0x7F, 0x7F
      frames 29, 33, 60
      weapon_motion 2037
      attack 43, 3, 30, 0, 0, 0xA000E
      events
    at_weapon 1, 1, 18
    at_sound 26, sd_kaiten1_22
    at_sound 48, sd_Khit6_22
    at_end

move_B_JUMP_FAN:                        # 2037
    move 0, 0x7F, 0x7F
      stop

move_BIKE_BDASH:                        # 2013
    move 0x25000005, 0x7F, 0x7F
      frames 1, 36, 36
      weapon_motion 2026
      events
    at_weapon 1, 1, 18
    at_wheels 4, 23
    at_wheels 4, 25
    at_wheels 7, 28
    at_wheels 7, 30
    at_no_wheels 20, 28
    at_wheels 20, 29
    at_no_wheels 25, 30
    at_no_wheels 20, 25
    at_end

move_BIKE_FDASH:                        # 2014
    move 0x25000005, 0x7F, 0x7F
      frames 1, 32, 32
      weapon_motion 2027
      events
    at_weapon 1, 1, 18
    at_wheels 4, 28
    at_wheels 4, 23
    at_wheels 4, 31
    at_wheels 4, 26
    at_no_wheels 28, 31
    at_no_wheels 28, 26
    at_end

move_B_SLIDING:                         # 2022
    move 0x85800001, 0x7F, 0, 0x20000000
      frames 20, 30, 68
      weapon_motion 2034
      attack 43, 2, 25, 32768, 0, 0x2001D, 1
      events
    at_weapon 1, 1, 18
    at_sound 18, sd_Friction1_11
    at_no_state 31, 2
    at_end

move_CHARRY_SAMMER:                     # 2023
    move 0x8D800000, 0, 0
      frames 36, 40, 70
      weapon_motion 2035
      attack 15, 1, 41, 0, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_status 10, 31
    at_status 10, 29
    at_trail 30, 4, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 30, sd_Sonic03_16
    at_no_status 61, 29
    at_sound 62, sd_punchD_2_22
    at_no_status 62, 31
    at_end

move_THIRTY_SIXTY_01:                   # 2025
    move 0x85800005, 0x7F, 0x7F
      frames 17, 23, 44
      weapon_motion 2038
      attack 43, 2, 15, 32768, 0, 0x20019
      events
    at_weapon 1, 1, 18
    at_sound 14, sd_kaiten1_22
    at_end

move_B_RUN:                             # 2021
    move 0x2520000D, 0x7F, 0x7F
      next_move M_B_RUN
      weapon_motion 2033
      events
    at_weapon 1, 1, 18
    at_wheels 1, 28
    at_wheels 1, 23
    at_wheels 1, 31
    at_wheels 1, 26
    at_end

move_B_HIKI_AO:                         # 2018
    move 0x81800205, 0x7F, 0x7F
      frames 17, 20, 43
      weapon_motion 2031
      attack 43, 4, 14, 0, 0, 0x20020
      events
    at_weapon 1, 1, 18
    at_end

move_B_HIKI_AO_YA:                      # 2019
    move 0x83028800, 4, 4
      events
    at_face 1, 1
    at_effect 1, 5, 9
    at_end

move_B_HIKI_UTSU_YA:                    # 2020
    move 0x83028900, 0x7F, 0x7F
      events
    at_face 1, 1
    at_end

# Also B_BIKE_FDASH (2027), B_B_HIKI_AO (2031), B_B_HOP (2032), B_B_RUN (2033), B_B_SLIDING
# (2034), B_CHARRY_SAMMER (2035), B_F_HOP (2036), B_THIRTY_SIXTY_01 (2038), B_CHARRY_SAMMER2_ANC
# (2187).
move_B_BIKE_BDASH:                      # 2026
    move 0x35000000, 0x7F, 0x7F
      stop

# Also HANY_GUSY_GUTA (1991), PICKY_GUSY_GUTA (1995), RAX_GUSY_GUTA (1999), SANMAN_GUSY_GUTA
# (2003), TOKIO_GUSY_GUTA (2009), JANE_GUSY_GUTA (2119), MAHLER_GUSY_GUTA (2126), TECHNO_GUSY_GUTA
# (2141), BAN_GUSY_GUTA (2158).
move_GRACE_GUSY_GUTA:                   # 1987
    move 0x20040000, 0x83, 3
      next_move 0x7FFC
      stop

# Also GRACE_GUTA_GUSY (1988), HANY_GUTA_GUSY (1992), PICKY_GUTA_GUSY (1996), RAX_GUTA_GUSY
# (2000), SANMAN_GUTA_GUSY (2004), TOKIO_GUTA_GUSY (2010), JANE_GUTA_GUSY (2120), MAHLER_GUTA_GUSY
# (2127), TECHNO_GUTA_GUSY (2142), BAN_GUTA_GUSY (2159).
move_CHA_GUTA_GUSY:                     # 1926
    move 0x30040000, 3, 0x83
      next_move 0x7FFB
      stop

# Also GRACE_KASY_KATA (1989), HANY_KASY_KATA (1993), PICKY_KASY_KATA (1997), RAX_KASY_KATA
# (2001), SANMAN_KASY_KATA (2006), TOKIO_KASY_KATA (2011), CHA_KASY_KATA (2050), JANE_KASY_KATA
# (2121), MAHLER_KASY_KATA (2128), TECHNO_KASY_KATA (2148), BAN_KASY_KATA (2160).
move_CHA_SY_TA:                         # 1930
    move 0x20000000, 0x80, 0
      stop

# Also GRACE_KATA_KASY (1990), HANY_KATA_KASY (1994), PICKY_KATA_KASY (1998), RAX_KATA_KASY
# (2002), SANMAN_KATA_KASY (2007), TOKIO_KATA_KASY (2012), CHA_KATA_KASY (2051), JANE_KATA_KASY
# (2122), MAHLER_KATA_KASY (2129), BAN_KATA_KASY (2161), TECHNO_KATA_KASY (2172).
move_CHA_TA_SY:                         # 1933
    move 0x30000000, 0, 0x80
      stop

move_HONEY_OPEN_POSE_C:                 # 2057
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PICKY_OPEN_POSE_A_01:              # 2068
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_B_PICKY_OPEN_POSE_A_01:            # 2154
    move 0, 0x7F, 0x7F
      stop

move_PICKY_OPEN_POSE_A_02:              # 2069
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_PICKY_OPEN_POSE_C:                 # 2070
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 2, 1, 4
    at_weapon 65, 1, 18
    at_hand 65, 1, 2, 75
    at_sound 106, sd_kaiten1_22
    at_weapon 136, 0, 18
    at_hand 136, 1, 1, 146
    at_end

move_TECHNO_OPEN_POSE_A:                # 2074
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 40, 10
    at_voice 77, 10
    at_voice 124, 8
    at_end

move_HONEY_WIN_POSE_A:                  # 2058
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 50, 0, 2, 60
    at_hand 50, 1, 2, 60
    at_voice 70, 8
    at_end

move_HONEY_WIN_POSE_B:                  # 1798
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 4
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 127, 0, 4, 137
    at_face 138, 3
    at_voice 140, 10
    at_face 140, 4
    at_end

move_HONEY_WIN_POSE_C:                  # 2059
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 2
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 80, 0, 0, 90
    at_hand 80, 1, 0, 90
    at_face 100, 0
    at_end

move_TECHNO_WIN_POSE_C:                 # 2075
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 28, 10
    at_sound 41, sd_punchD_2_22
    at_voice 62, 10
    at_sound 78, sd_punchD_2_22
    at_voice 115, 12
    at_end

move_BAHN_OPEN_POSE_C:                  # 2114
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TECHNO_WIN_POSE_A:                 # 2149
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 20, 0x13
    at_voice 138, 8
    at_end

# Also AIRPLANE_KICK (2039).
move_GUITAR_GUARD:                      # 1909
    move 0x84800005, 0x7F, 0
      frames 13, 18, 60
      weapon_motion 2076
      attack 38, 1, 30, 0, 0, 0x2000E
      events
    at_weapon 1, 1, 18
    at_sound 11, sd_kaiten1_22
    at_no_status 39, 29
    at_no_status 39, 31
    at_sound 39, sd_punchD_2_22
    at_end

move_B_AIRPLANE_KICK:                   # 2076
    move 0, 0x7F, 0x7F
      stop

move_BACK_RIDE_LK:                      # 2040
    move 0x84800005, 0x7F, 0
      frames 21, 27, 65
      weapon_motion 2077
      attack 14, 2, 20, 0, 0, 0x4020019, 1
      blow_kind 0x80010000
      events
    at_weapon 1, 1, 18
    at_sound 15, sd_Sonic03_16
    at_sound 56, sd_punchD_2_22
    at_no_status 63, 29
    at_no_status 63, 31
    at_sound 63, sd_punchD_2_22
    at_end

move_B_BACK_RIDE_LK:                    # 2077
    move 0, 0x7F, 0x7F
      stop

move_BACK_TURN_RIDE:                    # 2041
    move 0x84040007, 0x7F, 0x7F
      frames 1, 17, 80
      weapon_motion 2078
      events
    at_weapon 1, 1, 18
    at_sound 10, sd_motion4e_44
    at_sound 16, sd_punchD_2_22
    at_wheels 18, 25
    at_no_wheels 51, 25
    at_sound 72, sd_punchD_2_22
    at_end

move_B_BACK_TURN_RIDE:                  # 2078
    move 0, 0x7F, 0x7F
      stop

move_B_L_JUMP:                          # 2043
    move 0xD080005, 0x7F, 0x7F
      frames 1, 48, 48
      jump 0, 7, 40, 41, 1.02, 0.0, 1.0
      weapon_motion 2079
      events
    at_weapon 1, 1, 18
    at_sound 8, sd_kaiten1_22
    at_sound 42, sd_punchD_2_22
    at_end

move_B_B_L_JUMP:                        # 2079
    move 0, 0x7F, 0x7F
      stop

move_B_S_JUMP:                          # 2044
    move 0xD080005, 0x7F, 0x7F
      frames 1, 28, 28
      jump 0, 8, 18, 21, 1.2, 0.0, 1.0
      weapon_motion 2080
      events
    at_weapon 1, 1, 18
    at_sound 9, sd_kaiten1_22
    at_sound 22, sd_punchD_2_22
    at_end

move_B_B_S_JUMP:                        # 2080
    move 0, 0x7F, 0x7F
      stop

move_B_TURN:                            # 2045
    move 0x86000005, 0x7F, 0x7F
      frames 1, 4, 22
      weapon_motion 2081
      events
    at_weapon 1, 1, 18
    at_end

move_B_B_TURN:                          # 2081
    move 0, 0x7F, 0x7F
      stop

move_C_BRIDGE_N:                        # 2053
    move 0x87002800, 0x7F, 0
      frames 10, 158, 158
      throw 40, M_C_BRIDGE_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_voice 76, 1
    at_end

move_C_BRIDGE_Y:                        # 2054
    move 0x87021100, 0x7F, 0x7F
      lands_at 77, -0x8000
      events
    at_face 1, 1
    at_sound 32, sd_bakuten1_22
    at_part_effect 77, 1
    at_sound 77, sd_submission01_22
    at_hurt 132, 20
    at_sound 132, sd_Down05_16
    at_effect 132, 5, 9
    at_end

move_HIRA_OYO:                          # 1910
    move 0x94800000, 0x7F, 0x80
      frames 18, 22, 66
      attack 40, 2, 20, 0, 0, 3, 1, 0, 0, 20
      events
    at_hand 1, 0, 2, 12
    at_hand 1, 1, 2, 12
    at_voice 10, 1
    at_sound 16, sd_motion4e_44
    at_hand 40, 0, 1, 52
    at_hand 40, 1, 1, 52
    at_end

move_HIRA_OYO_OYO:                      # 2055
    move 0x94800000, 0x7F, 0x80
      frames 18, 22, 66
      attack 40, 2, 20, 0, 0, 0x2001D, 1
      events
    at_hand 1, 0, 2, 12
    at_hand 1, 1, 2, 12
    at_voice 10, 1
    at_sound 16, sd_motion4e_44
    at_hand 40, 0, 1, 52
    at_hand 40, 1, 1, 52
    at_end

move_JG2G_UPPER:                        # 2060
    move 0x8C880000, 0, 0
      frames 29, 33, 65
      attack 13, 1, 30, 0, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_voice 25, 0
    at_sound 27, sd_motion4e_44
    at_end

move_L_JUMP_G:                          # 2061
    move 0x8C880000, 0, 0
      frames 52, 55, 90
      attack 13, 3, 32, 32768, 0, 0xA0013, 9
      jump 0, 1, 1, 51, 1.0, 0.0, 1.0
      events
    at_hand 1, 0, 1, 22
    at_hand 1, 1, 1, 22
    at_weapon 1, 1, 18
    at_voice 51, 0
    at_sound 51, sd_motion4e_44
    at_end

move_NE_BANZAI:                         # 2062
    move 0x84800000, 0, 0, 0x20000000
      frames 26, 29, 50
      attack 40, 1, 20, 0, 0, 0x10020014, 6, 0, 22
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 1
    at_sound 24, sd_motion4e_44
    at_no_state 40, 2
    at_end

move_BAN_BANZAI:                        # 2042
    move 0x84800000, 0, 0
      frames 40, 42, 65
      attack 40, 1, 30, 0, 0, 0x2000F, 5
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 30, 1
    at_sound 36, sd_motion4e_44
    at_end

move_NE_MATA:                           # 2063
    move 0x96800004, 0x7F, 0x7F
      frames 20, 25, 46
      attack 38, 2, 15, 0, 0, 0x4020019, 1, 0, 26
      blow_kind 0x10000
      next_move M_NE_POSE
      events
    at_voice 10, 0
    at_sound 17, sd_kaiten1_22
    at_end

move_NE_REV_LK:                         # 2064
    move 0x94800000, 0x7F, 0
      frames 19, 21, 44
      attack 15, 2, 10, 16384, -0x8000, 0x4000003
      blow_kind 0x10000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 17, sd_kaiten1_22
    at_no_status 30, 3
    at_turn 30, -0x8000
    at_end

move_NE_REV_LKLK:                       # 2065
    move 0x96800000, 0x7F, 0
      frames 18, 20, 42
      attack 14, 2, 14, 0, -0x8000, 0x4000003
      blow_kind 0x80010000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 16, sd_kaiten1_22
    at_no_status 30, 3
    at_end

move_NE_REV_MP:                         # 2066
    move 0x84800000, 0x7F, 0x7F
      frames 15, 17, 65535
      attack 27, 1, 5, 32768, 0, 0xA
      next_move M_NE_REV_MP2
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 13, sd_motion4e_44
    at_end

move_NE_REV_MP2:                        # 2083
    move 0x86800000, 0x7F, 0
      frames 3, 7, 30
      attack 26, 1, 15, 0, 0, 0x20014, 6
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 1
    at_sound 2, sd_motion4e_44
    at_end

move_NE_REV_MP3:                        # 2084
    move 0x84800000, 0x7F, 0
      frames 22, 26, 52
      attack 26, 1, 25, 0, 0, 0x20014, 12
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 1
    at_sound 22, sd_motion4e_44
    at_turn 42, -0x8000
    at_end

move_NE_REV_MPMP:                       # 2067
    move 0x8C800000, 0x7F, 0
      frames 10, 22, 55
      attack 40, 3, 15, 0, 0, 0x2000E
      events
    at_voice 1, 1
    at_sound 8, sd_motion4e_44
    at_sound 15, sd_motion4e_44
    at_sound 40, sd_Khit6_22
    at_turn 40, -0x8000
    at_end

move_ROLLER:                            # 2073
    move 0x94800001, 0x7F, 0
      frames 21, 24, 58
      weapon_motion 2082
      attack 43, 5, 20, 0, 0x4000, 0x2001D, 1
      events
    at_weapon 1, 1, 18
    at_sound 19, sd_kaiten1_22
    at_no_status 33, 3
    at_no_status 56, 31
    at_weapon 58, 0, 18
    at_end

move_B_ROLLER:                          # 2082
    move 0, 0x7F, 0x7F
      stop

move_CHARRY_SAMMER2:                    # 2087
    move 0x8D800005, 0x7F, 0
      frames 16, 20, 60
      weapon_motion 2099
      attack 15, 1, 30, 32768, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_trail 10, 4, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 10, sd_Sonic03_16
    at_no_status 42, 29
    at_no_status 42, 31
    at_sound 42, sd_punchD_2_22
    at_end

move_B_CHARRY_SAMMER2:                  # 2099
    move 0xA5000000, 0x7F, 0x7F
      stop

move_TA_SKI_FAST_00_FAR:                # 2098
    move 0x84800000, 0, 0, 0x20000000
      frames 15, 20, 60
      attack 15, 7, 30, 0, 0x38E3, 0x3000E
      blow_kind 0x2000
      events
    at_trail 1, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 11, 2
    at_sound 13, sd_Sonic03_16
    at_no_state 40, 2
    at_end

move_ST_BANZAI:                         # 2097
    move 0x84800000, 0x80, 0
      frames 14, 18, 40
      attack 40, 1, 15, 0, 0, 0x2000A, 1, 0, 22
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_KEMI_DAT_PUNCH:                    # 2091
    move 0x84800200, 0, 0
      frames 15, 18, 70
      attack 13, 4, 20, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 18, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 13, sd_motion4e_44
    at_no_status 20, 22
    at_end

move_ROLL_DDT_N:                        # 2095
    move 0x85022900, 0, 0x7F
      frames 10, 79, 79
      throw 40, M_ROLL_DDT_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 40, sd_bakuten1_22
    at_lie_down 70
    at_status 70, 16
    at_end

# Also DMY_ROLL_DDT_Y (2752).
move_ROLL_DDT_Y:                        # 2096
    move 0x85021000, 0, 4
      lands_at 54
      events
    at_face 1, 1
    at_sound 54, sd_Down05_16
    at_effect 54, 5, 9
    at_state 70, 23
    at_end

move_BRAIN_BOM_N:                       # 2085
    move 0x85002800, 0, 0
      frames 10, 160, 160
      throw 50, M_BRAIN_BOM_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_sound 100, sd_kaiten1_22
    at_state 133, 23
    at_end

# Also DMY_BRAIN_BOM_Y (2704).
move_BRAIN_BOM_Y:                       # 2086
    move 0x85021000, 0, 4
      lands_at 104
      events
    at_face 1, 1
    at_throw_camera 16, 27, 0, 1
    at_sound 104, sd_Down05_16
    at_effect 104, 5, 9
    at_state 133, 23
    at_end

move_DWN_ATK_FAILED:                    # 2090
    move 0x8C880200, 0, 0
      frames 45, 47, 190
      attack 5, 4, 30, 32768, 0, 0x20007
      jump 0, 1, 16, 44, 0.79, 0.0, 1.0
      leap -1.5, 0.0, 1.2, 34, 1
      choice 1, 48, M_DWN_ATK_SUCCESS
      events
    at_weapon 1, 1, 18
    at_voice 10, 1
    at_sound 45, sd_Khit6_22
    at_no_status 50, 22
    at_weapon 190, 0, 18
    at_end

move_DWN_ATK_SUCCESS:                   # 1872
    move 0x84000200, 0x7F, 0
      frames 0, 47, 47
      events
    at_weapon 1, 1, 18
    at_turning 1, 0
    at_face 1, 0
    at_no_status 40, 22
    at_weapon 41, 0, 18
    at_end

move_NE_DKICK:                          # 2109
    move 0x8C800000, 0x7F, 0
      frames 22, 29, 50
      attack 21, 3, 30, 0, 0, 0xE0017, 5
      events
    at_voice 18, 3
    at_sound 20, sd_kaiten1_22
    at_end

move_CHA_PUNCH_00:                      # 2105
    move 0x80800000, 0, 0
      frames 8, 10, 24
      attack 5, 0, 12, 0, 0, 0x10000, 0, 0, 14, 16
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 7, sd_motion4e_44
    at_end

move_CHA_PUNCH_10:                      # 2106
    move 0x85800000, 0x7F, 0
      frames 14, 16, 30
      attack 5, 0, 12, 0, 0, 0x10000, 0, 0, 14
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_CHA_PUNCH_20:                      # 2107
    move 0x85800400, 0x7F, 0
      frames 15, 18, 42
      attack 26, 1, 12, 16384, 0x31C7, 0x50004
      blow_kind 0x80A00000
      events
    at_sound 13, sd_motion4e_44
    at_flip_mirror 40
    at_end

move_CHA_PPPK:                          # 2104
    move 0x84800000, 0x7F, 0
      frames 16, 19, 49
      attack 7, 1, 18, 0, 0, 0x60018, 5, 1, 18
      blow_kind 0x80000C00
      events
    at_voice 11, 15
    at_sound 14, sd_kaiten1_22
    at_end

move_SUPYA_STRAIGHT:                    # 2110
    move 0x84800400, 0, 0, 0x20000000
      frames 28, 30, 55
      attack 5, 1, 30, 0, 0, 0xA000F, 5, 0, 29
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 1, 16
    at_sound 9, sd_motion4e_44
    at_trail 10, 1, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 19, sd_motion4e_44
    at_sound 27, sd_motion4e_44
    at_no_state 32, 2
    at_flip_mirror 40
    at_end

move_DAAASH_KICK:                       # 2108
    move 0x8D800000, 0, 0
      frames 16, 20, 50
      attack 38, 3, 26, 0, 0, 0xA0017, 5
      events
    at_voice 5, 1
    at_sound 16, sd_kaiten1_22
    at_sound 39, sd_punchD_2_22
    at_end

move_KOTENAGE_N:                        # 2124
    move 0x87002000, 0, 0
      frames 10, 94, 94
      throw 40, M_KOTENAGE_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_state 49, 23
    at_hand 60, 0, 1, 80
    at_hand 60, 1, 1, 80
    at_end

# Also DMY_KOTENAGE_Y (2738).
move_KOTENAGE_Y:                        # 2125
    move 0x87021800, 0, 4
      lands_at 48, -0x8000
      events
    at_face 1, 1
    at_sound 32, sd_kaiten1_22
    at_effect 48, 5, 9
    at_sound 48, sd_Down05_16
    at_state 49, 23
    at_end

move_TECHNO_KABE_NAGE_N:                # 2146
    move 0x87002000, 0, 0
      frames 10, 106, 106
      throw 0, M_TECHNO_KABE_NAGE_Y, -0x4000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 4
    at_sound 55, sd_kaiten1_22
    at_sound 59, sd_Khit1_22
    at_state 64, 23
    at_sound 71, sd_punchD_2_22
    at_hand 70, 0, 1, 90
    at_hand 70, 1, 1, 90
    at_end

move_TECHNO_KABE_NAGE_Y:                # 2147
    move 0x87001800, 0, 0
      frames 6, 127, 127
      lands_at 58, -0x4000
      mash 65, 112, 699, 32
      events
    at_face 1, 1
    at_face 64, 0
    at_state 64, 23
    at_wall_hit 64, 1, M_DMY_TA_DOWN_B, 40
    at_wall_hit 100, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_JU_KI_START02:                     # 2123
    move 0x8C880000, 0, 0
      frames 16, 20, 76
      attack 10, 3, 24, 32768, -0x8000, 0x20001, 6, 1, 5
      jump 0, 17, 56, 57, 1.02, 0.0, 1.0
      events
    at_voice 11, 0
    at_sound 13, sd_kaiten1_22
    at_end

move_D_GU_SY_00:                        # 2115
    move 0x10040000, 0x83, 0x83
      frames 1, 4, 40
      next_move 0x7FFF
      stop

move_TECHNO_GU_TA:                      # 2143
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_AIRPLANE_N:                        # 2112
    move 0x85002800, 0, 0
      frames 10, 210, 210
      throw 55, M_AIRPLANE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 10, 13
    at_voice 66, 15
    at_voice 155, 5
    at_state 164, 23
    at_hand 200, 0, 2, 210
    at_hand 200, 1, 2, 210
    at_end

move_AIRPLANE_Y:                        # 2113
    move 0x87021000, 0, 4
      lands_at 197, -0x8000
      break_fall 193, 1, 999, 50
      events
    at_throw_camera 16, 2, 0, 1
    at_sound 38, sd_kaiten1_22
    at_state 164, 23
    at_effect 197, 5, 9
    at_sound 197, sd_Down05_16
    at_end

move_HIP_BOMB_N:                        # 2117
    move 0x85002800, 0, 0
      frames 10, 68, 90
      throw 25, M_HIP_BOMB_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 10, 0x1000
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 10, 13
    at_voice 40, 5
    at_state 64, 23
    at_end

move_HIP_BOMB_Y:                        # 2118
    move 0x87021100, 0, 0x7F
      lands_at 67, -0x8000
      events
    at_sound 50, sd_bakuten1_22
    at_state 64, 23
    at_effect 67, 5, 9
    at_sound 67, sd_Down05_16
    at_hand 68, 0, 2, 80
    at_hand 68, 1, 2, 80
    at_part_effect 68, 13
    at_status 71, 24
    at_no_status 128, 24
    at_sound 128, sd_Down05_16
    at_lie_down 128
    at_end

move_MUE_GAI_P:                         # 2130
    move 0x84800000, 0, 0
      frames 12, 13, 44
      attack 4, 0, 20, 0, 0, 0x20015
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_MUE_LOWKICK:                       # 2131
    move 0x94800000, 0x80, 0x80
      frames 13, 14, 50
      attack 10, 2, 15, 0, 0, 0x4000003, 0, 0, 0, 15
      blow_kind 0x10000
      events
    at_sound 10, sd_kaiten1_22
    at_end

move_MUE_LOW_HI:                        # 2132
    move 0x85800000, 0x7F, 0
      frames 17, 20, 44
      attack 14, 7, 20, 0, 0, 0x20014, 6
      blow_kind 0x80440000
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_MUE_MAEK:                          # 2133
    move 0x84800000, 0, 0
      frames 20, 22, 46
      attack 10, 7, 25, 16384, 0, 0xA0004, 0, 0, 27
      blow_kind 0x28000
      events
    at_sound 17, sd_kaiten1_22
    at_end

move_MUE_TEE_SOOK:                      # 2134
    move 0x84800000, 0, 0
      frames 12, 13, 33
      attack 4, 1, 12, 0, 0, 0x40008, 0, 0, 17
      blow_kind 0x84000
      events
    at_sound 10, sd_motion4e_44
    at_end

move_MUE_TEE_TEE:                       # 2135
    move 0x85800000, 0x7F, 0
      frames 17, 18, 38
      attack 3, 0, 12, 0, 0, 0x4000000, 0, 0, 14, 14
      blow_kind 0x80A00000
      events
    at_sound 15, sd_motion4e_44
    at_end

move_MUE_TEE_TEE_HIZA:                  # 2136
    move 0x8D800000, 0x7F, 0
      frames 18, 19, 60
      attack 8, 1, 22, 0, 0, 0x20014, 6
      blow_kind 0xC00
      events
    at_voice 10, 1
    at_sound 15, sd_kaiten1_22
    at_end

# Also B_TEE_TEE_DROP (2282).
move_TEE_TEE_DROP:                      # 2272
    move 0x8D800000, 0x7F, 0x7F
      frames 27, 29, 57
      attack 38, 7, 30, 0, 0, 0xA0017, 5
      weapon_motion 2282
      events
    at_weapon 1, 1, 18
    at_status 17, 31
    at_status 17, 29
    at_sound 25, sd_kaiten1_22
    at_end

# Also B_TEE_TEE_DROP_R (2444).
move_TEE_TEE_DROP_R:                    # 2419
    move 0x8D800000, 0x7F, 0x7F
      frames 27, 29, 57
      attack 38, 7, 30, 0, 0, 0xA0017, 5
      weapon_motion 2444
      events
    at_weapon 1, 1, 18
    at_status 17, 31
    at_status 17, 29
    at_sound 25, sd_kaiten1_22
    at_turn 30, -0x8000
    at_end

move_TURN_BOM_N:                        # 2150
    move 0x85002800, 0, 0
      frames 10, 125, 125
      throw 45, M_TURN_BOM_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 10, 4
    at_sound 40, sd_kaiten1_22
    at_state 111, 23
    at_end

# Also DMY_TURN_BOM_Y (2786).
move_TURN_BOM_Y:                        # 2151
    move 0x85021100, 0, 0x7F
      lands_at 92
      events
    at_sound 92, sd_Down05_16
    at_effect 92, 5, 9
    at_state 111, 23
    at_end

move_V_ROMERO_A_N:                      # 2152
    move 0x85002800, 0, 0
      frames 10, 74, 99
      throw 20, M_V_ROMERO_A_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 16, 4
    at_sound 31, sd_bakuten1_22
    at_sound 64, sd_punchD_2_22
    at_state 85, 23
    at_hand 85, 0, 1, 95
    at_hand 85, 1, 1, 95
    at_end

move_V_ROMERO_A_Y:                      # 2153
    move 0x85001000, 0, 0
      lands_at 73
      choice 3, 74, M_V_ROMERO_AD_58_Y
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_face 1, 1
    at_sound 71, sd_submission01_8
    at_part_effect 72, 3
    at_state 85, 23
    at_status 89, 24
    at_face 99, 0
    at_end

move_NE_REV_MP_02:                      # 2137
    move 0x8D800000, 0x7F, 0
      frames 20, 30, 65
      attack 40, 3, 15, 0, -0x8000, 0x2000E, 8
      events
    at_effect 10, 0x40, 9
    at_sound 17, sd_kaiten1_22
    at_voice 22, 1
    at_turn 40, -0x8000
    at_sound 45, sd_Khit6_22
    at_end

move_NE_REV_MP_03:                      # 2138
    move 0x8D800000, 0x7F, 0
      frames 10, 19, 56
      attack 40, 3, 15, 0, 0, 0x2000E, 8
      events
    at_effect 1, 0x40, 9
    at_voice 1, 1
    at_sound 8, sd_motion4e_44
    at_turn 29, -0x8000
    at_sound 36, sd_Khit6_22
    at_end

move_NE_REV_MP_04:                      # 2139
    move 0x8D800000, 0x7F, 0
      frames 10, 19, 56
      attack 40, 3, 15, 0, 0, 0x2000E, 6
      events
    at_effect 1, 0x80, 9
    at_voice 1, 1
    at_sound 8, sd_motion4e_44
    at_turn 28, -0x8000
    at_sound 36, sd_Khit6_22
    at_end

move_NE_REV_MP_05:                      # 2140
    move 0x8D800000, 0x7F, 0
      frames 6, 21, 56
      attack 40, 3, 15, 0, -0x38E3, 0x20017, 5
      events
    at_effect 1, 0x80, 9
    at_voice 1, 3
    at_sound 1, sd_motion4e_44
    at_sound 18, sd_motion4e_44
    at_turn 22, -0x8000
    at_sound 36, sd_Khit6_22
    at_end

move_AK_GU_TA:                          # 2157
    move 0x40000, 3, 3
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_MUE_REV_ELBO:                      # 2163
    move 0x86800000, 0, 0
      frames 11, 12, 41
      attack 4, 1, 12, 0, -0x8000, 8
      blow_kind 0x84000
      events
    at_sound 9, sd_motion4e_44
    at_end

move_MUE_REV_HIZA:                      # 2164
    move 0x84800000, 0, 0
      frames 16, 17, 41
      attack 8, 1, 15, 0, -0x8000, 0xA
      blow_kind 0xC00
      events
    at_voice 10, 1
    at_sound 13, sd_kaiten1_22
    at_turn 40, -0x8000
    at_end

move_MUE_REV_HIZA_HIZA:                 # 2165
    move 0x8F800000, 0x7F, 0
      frames 14, 16, 56
      attack 7, 3, 20, 0, -0x8000, 0x10020014, 6
      blow_kind 0x80000C00
      events
    at_voice 11, 3
    at_sound 12, sd_kaiten1_22
    at_end

move_MUE_RP:                            # 2166
    move 0x84800000, 0, 0
      frames 9, 10, 34
      attack 5, 0, 8, 16384, 0, 0
      blow_kind 0x80A00000
      events
    at_sound 7, sd_motion4e_44
    at_end

move_MUE_RPLF:                          # 2167
    move 0x85800000, 0x7F, 0
      frames 16, 19, 43
      attack 6, 1, 10, 16384, 0, 0x10004
      blow_kind 0xA00000
      events
    at_sound 14, sd_motion4e_44
    at_end

move_MUE_RPLFRU:                        # 2168
    move 0x85800000, 0x7F, 0
      frames 18, 21, 44
      attack 5, 1, 20, 16384, 0, 0xA, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_MUE_RPLFRUKA:                      # 2169
    move 0x85800000, 0x7F, 0
      frames 27, 30, 55
      attack 15, 1, 25, 16384, 0, 0x80006, 10
      blow_kind 0x440000
      events
    at_voice 20, 3
    at_trail 21, 4, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 23, sd_Bigswing1_16
    at_end

move_MUE_RPLF_CANCEL:                   # 2170
    move 0x87000000, 0x7F, 0
      frames 1, 14, 20
      stop

move_DI_MUE_RPLF:                       # 2162
    move 0x85800000, 0x7F, 0
      frames 16, 19, 43
      attack 6, 1, 10, 0, 0, 0x10004
      blow_kind 0xA00000
      events
    at_sound 14, sd_motion4e_44
    at_end

move_TOKIO_KABE_NIGE01:                 # 1937
    move 0x8D880010, 0, 0
      frames 87, 93, 124
      attack 38, 3, 20, 0, 0, 0x20006, 10
      events
    at_turn_flag 1, 31
    at_sound 9, sd_Net1e_22
    at_effect 10, 0x30003, 30
    at_sound 20, sd_kaiten1_22
    at_voice 32, 4
    at_sound 39, sd_bakuten1_22
    at_turn 94, -0x4000
    at_sound 94, sd_Khit6_22
    at_effect 94, 5, 9
    at_end

move_SANMAN_KABE_NIGE01:                # 2005
    move 0x8D080010, 0, 0
      frames 10, 84, 84
      events
    at_effect 1, 0x30003, 30
    at_sound 20, sd_kaiten1_22
    at_voice 32, 0
    at_turn 50, -0x4000
    at_end

# Also B_CHARRY_TOMOE (2188).
move_CHARRY_TOMOE_N:                    # 2176
    move 0x87022900, 0, 0x7F
      frames 10, 200, 200
      throw 50, M_CHARRY_TOMOE_Y, -0x8000, 0, 10
      weapon_motion 2188
      answer M_DMY_TOMOE_03_SK_Y, 15, 10, 0x1000
      events
    at_weapon 1, 1, 18
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_wheels 65, 28
    at_wheels 65, 23
    at_wheels 65, 31
    at_wheels 65, 26
    at_voice 65, 16
    at_voice 80, 5
    at_voice 100, 5
    at_voice 124, 5
    at_sound 126, sd_kaiten1_22
    at_state 130, 23
    at_voice 150, 17
    at_no_wheels 150, 31
    at_no_wheels 150, 26
    at_lie_down 190
    at_status 190, 16
    at_end

move_CHARRY_TOMOE_Y:                    # 2177
    move 0x85021000, 0, 4
      lands_at 161
      break_fall 157, 1, 999, 45
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_throw_camera 16, 24, 109, 1
    at_state 130, 23
    at_wall_hit 130, 1, M_DMY_TA_DOWN_B, 60
    at_wall_hit 152, 0, M_DMY_TA_DOWN_B, 0
    at_sound 161, sd_Down05_16
    at_effect 161, 5, 9
    at_end

# Also B_L_B_JUMP (2190).
move_L_B_JUMP:                          # 2180
    move 0xD080005, 0x7F, 0x7F
      frames 1, 16, 48
      weapon_motion 2190
      events
    at_weapon 1, 1, 18
    at_sound 8, sd_kaiten1_22
    at_sound 42, sd_punchD_2_22
    at_end

# Also B_L_F_JUMP (2191).
move_L_F_JUMP:                          # 2181
    move 0xD080005, 0x7F, 0x7F
      frames 1, 16, 48
      weapon_motion 2191
      events
    at_weapon 1, 1, 18
    at_sound 9, sd_kaiten1_22
    at_sound 42, sd_punchD_2_22
    at_end

# Also B_SPIRING_BIKE (2192).
move_SPIRING_BIKE:                      # 2185
    move 0x8C800005, 0x7F, 0
      frames 46, 50, 101
      weapon_motion 2192
      attack 43, 1, 30, 0, 0, 0xA0013, 9
      events
    at_weapon 1, 1, 18
    at_sound 18, sd_kaiten1_22
    at_sound 32, sd_punchD_2_22
    at_no_status 32, 29
    at_sound 43, sd_kaiten1_22
    at_no_status 90, 31
    at_end

# Also B_SUPERMAN (2193).
move_SUPERMAN:                          # 2186
    move 0x8C800000, 0, 0x7F, 8
      frames 36, 40, 70
      weapon_motion 2193
      attack 43, 1, 30, 0, 0, 0xA0017, 5
      events
    at_weapon 1, 1, 18
    at_wheels 36, 28
    at_wheels 36, 23
    at_wheels 36, 31
    at_wheels 36, 26
    at_sound 36, sd_kaiten1_22
    at_status 36, 29
    at_end

move_EMI_KO2:                           # 2178
    move 0x84800000, 0, 0, 8
      frames 42, 47, 75
      attack 40, 1, 30, 32768, 0, 0xA0017, 5, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 1, 0, 255, 50, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 1, 255, 50, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 10, sd_motion4e_44
    at_voice 20, 12
    at_sound 21, sd_motion4e_44
    at_sound 31, sd_motion4e_44
    at_sound 42, sd_kaiten1_22
    at_sound 70, sd_punchD_2_22
    at_end

move_SENTONE:                           # 2182
    move 0x8C880200, 0, 0x7F
      frames 55, 58, 65535
      next_move M_SENTONE_FAILED
      attack 34, 4, 30, 32768, 0, 0x20007
      jump 0, 20, 54, 55, 0.79, 0.0, 1.0
      leap -1.0, 0.0, 1.2, 34, 1
      choice 1, 58, M_SENTONE_SU_EP
      events
    at_voice 10, 1
    at_sound 58, sd_Down05_16
    at_end

move_SENTONE_FAILED:                    # 2183
    move 0x85000000, 0x7F, 0
      frames 1, 35, 35
      events
    at_face 1, 1
    at_face 34, 0
    at_end

move_SENTONE_SUCCESS:                   # 2184
    move 0x84080200, 0x7F, 0
      frames 1, 15, 15
      events
    at_face 1, 0
    at_end

move_SENTONE_SU_EP:                     # 2861
    move 0x85000200, 0x7F, 0
      frames 20, 52, 52
      events
    at_sound 20, sd_bakuten1_22
    at_no_status 30, 22
    at_end

move_CHARRY_SAMMER2_ANC:                # 2175
    move 0x8D800000, 0, 0x7F
      frames 36, 40, 70
      weapon_motion 2187
      attack 15, 1, 50, 0, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_status 7, 29
    at_status 7, 31
    at_trail 30, 4, 255, 14, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 30, sd_Sonic03_16
    at_sound 60, sd_punchD_2_22
    at_end

move_JNE_PPDK:                          # 2195
    move 0x94800000, 0x80, 0x80
      frames 21, 22, 52
      attack 15, 2, 15, 0, 0, 3
      blow_kind 0x10000
      cancel 16, 8, 8
      events
    at_sound 17, sd_kaiten1_22
    at_end

move_JNE_SY_PUKI:                       # 2196
    move 0x94800000, 0x80, 0x80
      frames 21, 22, 49
      attack 15, 2, 15, 0, 0, 3
      blow_kind 0x10000
      events
    at_sound 17, sd_kaiten1_22
    at_end

move_HAZUSI_AIR:                        # 2198
    move 0x8C800000, 0, 0, 1
      frames 13, 16, 40
      attack 41, 1, 40, 24576, 0, 0x80017, 5
      jump 0, 15, 27, 28, 1.2, 0.0, 1.0
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 1
    at_face 11, 3
    at_sound 12, sd_kaiten1_22
    at_hand 13, 0, 0, 29
    at_hand 13, 1, 0, 29
    at_sound 15, sd_Armer1e_22
    at_sound 15, sd_Armer3e_22
    at_sound 15, sd_Armer4e_22
    at_state 15, 6
    at_unused 15, 38
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_end

move_DMY_HAZUSI_AIR:                    # 2797
    move 0x8C800000, 0, 0, 1
      frames 13, 16, 40
      attack 41, 1, 40, 24576, -0x8000, 0x80017, 5
      jump 0, 15, 27, 28, 1.2, 0.0, 1.0
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 1
    at_face 11, 3
    at_sound 12, sd_kaiten1_22
    at_hand 13, 0, 0, 29
    at_hand 13, 1, 0, 29
    at_sound 15, sd_Armer1e_22
    at_sound 15, sd_Armer3e_22
    at_sound 15, sd_Armer4e_22
    at_state 15, 6
    at_unused 15, 38
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_end

move_DW_KAMAE_FM:                       # 2199
    move 0x85428000, 4, 4
      next_move 0x7FFF
      events
    at_hand 1, 0, 1, 2
    at_hand 1, 1, 1, 2
    at_end

move_NIGHTS_SLIDER:                     # 2225
    move 0x84800000, 0x7F, 0x7F
      frames 21, 23, 65535
      attack 35, 5, 10, 32768, 0, 0x1D, 0, 0, 0, 13
      next_move M_NIGHTS_SLIDER2
      events
    at_effect 9, 0x11, 9
    at_voice 14, 3
    at_sound 17, sd_kaiten1_22
    at_sound 19, sd_Friction3_16
    at_end

move_NIGHTS_SLIDER2:                    # 2452
    move 0x84800000, 0x7F, 0, 0x20000000
      frames 10, 23, 50
      attack 21, 3, 12, 0, 0, 0x60014, 1
      events
    at_status 4, 4
    at_sound 7, sd_kaiten1_22
    at_no_state 30, 2
    at_sound 32, sd_punchD_2_22
    at_end

move_HIP_BOMGS_N:                       # 2213
    move 0x87002000, 0x7F, 0
      frames 10, 168, 168
      throw 30, M_HIP_BOMGS_Y, -0x8000, 0, 10
      answer M_HIP_BOMGS_Y_SK, 11, 7, 0x40003000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 10, sd_motion4e_44
    at_voice 70, 1
    at_state 123, 23
    at_end

move_HIP_BOMGS_Y:                       # 2214
    move 0x85021000, 0x7F, 4
      lands_at 102
      events
    at_face 1, 1
    at_sound 74, sd_bakuten1_22
    at_sound 102, sd_Down05_16
    at_effect 102, 5, 9
    at_state 123, 23
    at_end

move_L_FLANKEN_N:                       # 2217
    move 0x85002800, 0, 0x7F
      frames 10, 105, 105
      throw 40, M_L_FLANKEN_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_turn 60, -0x4000
    at_state 80, 23
    at_end

move_DMY_L_FLANKEN_N:                   # 2949
    move 0x85002800, 0, 0x7F
      frames 10, 105, 105
      throw 40, M_L_FLANKEN_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_turn 60, -0x4000
    at_state 80, 23
    at_end

move_L_FLANKEN_Y:                       # 2218
    move 0x85021100, 0, 0x7F
      lands_at 55
      events
    at_face 1, 1
    at_sound 46, sd_bakuten1_22
    at_sound 55, sd_Down05_16
    at_effect 55, 5, 9
    at_turn 60, -0x8000
    at_state 80, 23
    at_end

move_R_FLANKEN_N:                       # 2230
    move 0x85002000, 0, 0
      frames 10, 98, 98
      throw 45, M_R_FLANKEN_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_turn 60, 0x4000
    at_state 74, 23
    at_end

move_DMY_R_FLANKEN_N:                   # 2948
    move 0x85002000, 0, 0
      frames 10, 98, 98
      throw 45, M_R_FLANKEN_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 5
    at_turn 60, 0x4000
    at_state 74, 23
    at_end

move_R_FLANKEN_Y:                       # 2231
    move 0x85021000, 0, 0x7F
      lands_at 49
      events
    at_face 1, 1
    at_sound 40, sd_bakuten1_22
    at_sound 49, sd_Down05_16
    at_effect 49, 5, 9
    at_state 74, 23
    at_end

move_L_SUIHEY_N:                        # 2219
    move 0x85002000, 0, 0
      frames 10, 110, 110
      throw 25, M_L_SUIHEY_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 7
    at_hand 20, 1, 0, 25
    at_state 43, 23
    at_turn 60, -0x4000
    at_hand 80, 0, 1, 96
    at_hand 80, 1, 1, 96
    at_end

move_DMY_L_SUIHEY_N:                    # 2951
    move 0x85002000, 0, 0
      frames 10, 110, 110
      throw 25, M_L_SUIHEY_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 7
    at_hand 20, 1, 0, 25
    at_state 43, 23
    at_turn 60, -0x4000
    at_hand 80, 0, 1, 96
    at_hand 80, 1, 1, 96
    at_end

move_L_SUIHEY_Y:                        # 2220
    move 0x85021000, 0, 0x7F
      lands_at 64
      break_fall 60, 1, 999, 20
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 26, sd_motion4e_44
    at_sound 28, sd_Phit4_22
    at_hurt 28, 15
    at_sound 28, sd_hit07
    at_state 43, 23
    at_turn 60, 0x4000
    at_sound 64, sd_Down05_16
    at_effect 64, 5, 9
    at_end

move_R_WIND_BRK_N:                      # 2232
    move 0x85002000, 0, 0
      frames 10, 109, 109
      throw 45, M_R_WIND_BRK_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 7
    at_turn 60, 0x4000
    at_state 100, 23
    at_end

move_DMY_R_WIND_BRK_N:                  # 2957
    move 0x85002000, 0, 0
      frames 10, 109, 109
      throw 45, M_R_WIND_BRK_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 7
    at_turn 60, 0x4000
    at_state 100, 23
    at_end

move_R_WIND_BRK_Y:                      # 2233
    move 0x85021000, 0, 0x7F
      lands_at 72
      events
    at_face 1, 1
    at_sound 20, sd_bakuten1_22
    at_sound 72, sd_Khit1_22
    at_effect 72, 5, 9
    at_sound 73, sd_submission01_8
    at_part_effect 73, 1
    at_state 100, 23
    at_sound 102, sd_Down05_16
    at_end

# No number leads here. The same record as BM_WIN_POSE_A and BM_WIN_POSE_B, and as no other move: the
# head that the winners' poses and the poses of the demo have, the face and the hands, no voice.
unused_BM_WIN_POSE_alt:
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

# Also V_ROMERO_AD_58_Y (2241).
move_V_ROMERO_AD_58_N:                  # 2240
    move 0x87020100, 0x7F, 0x7F
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_sound 44, sd_Down05_16
    at_effect 44, 5, 9
    at_status 44, 16
    at_end

move_V_ROMERO_B_58_N:                   # 2242
    move 0x85002000, 0x7F, 0
      frames 10, 85, 133
      throw 35, M_V_ROMERO_B_58_Y, 0, 0, 10
      answer M_V_ROMERO_B_SK_Y, 11, 8, 0x40004000
      events
    at_voice 12, 5
    at_voice 79, 6
    at_state 100, 23
    at_end

move_V_ROMERO_B_58_Y:                   # 2243
    move 0x87021100, 0x7F, 0x7F
      lands_at 84, -0x8000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_sound 30, sd_Sonic03_16
    at_sound 84, sd_Down05_16
    at_effect 84, 5, 9
    at_state 100, 23
    at_end

move_V_ROMERO_C_140_N:                  # 2244
    move 0x87002000, 0x7F, 0
      frames 10, 111, 111
      throw 20, M_V_ROMERO_C_140_Y, -0x8000, 0, 10
      answer M_V_ROMERO_C_SK_Y, 14, 7, 0x40003000
      events
    at_voice 25, 7
    at_state 80, 23
    at_end

move_V_ROMERO_C_140_Y:                  # 2245
    move 0x87021100, 0x7F, 0x7F
      lands_at 52, -0x8000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_sound 42, sd_bakuten1_22
    at_sound 52, sd_Down05_16
    at_effect 52, 5, 9
    at_state 80, 23
    at_end

move_NAGASHI:                           # 2224
    move 0x80000000, 0, 0
      frames 45, 90, 100
      events
    at_hand 1, 1, 4, 10
    at_weapon 12, 1, 18
    at_weapon 95, 0, 18
    at_end

move_BALLADE:                           # 2202
    move 0x80000000, 0x7F, 0x7F
      frames 1, 1, 180
      events
    at_hand 1, 1, 4, 10
    at_weapon 1, 1, 18
    at_recover 10, 5
    at_recover 30, 5
    at_recover 50, 5
    at_recover 70, 10
    at_recover 90, 10
    at_recover 110, 15
    at_recover 130, 15
    at_recover 150, 15
    at_recover 170, 15
    at_recover 180, 15
    at_end

move_FOX_FOX:                           # 2258
    move 0x85800000, 0x7F, 0
      frames 16, 19, 40
      attack 43, 1, 20, 16384, 0, 4
      events
    at_weapon 1, 1, 18
    at_sound 13, sd_kaiten1_22
    at_weapon 40, 0, 18
    at_end

move_FOX_FOX_FOX:                       # 2259
    move 0x85800000, 0x7F, 0
      frames 27, 30, 56
      attack 43, 1, 20, 0, 0, 0x20004, 0, 0, 20
      events
    at_weapon 1, 1, 18
    at_sound 24, sd_kaiten1_22
    at_weapon 50, 0, 18
    at_end

move_FO_FO:                             # 2260
    move 0x85800000, 0, 0
      frames 11, 13, 33
      attack 5, 0, 12, 16384, 0, 0x4000000, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 2, 10
    at_sound 9, sd_motion4e_44
    at_hand 20, 1, 1, 30
    at_end

move_FO_FO_URA:                         # 2261
    move 0x85800000, 0x7F, 0
      frames 19, 20, 40
      attack 3, 0, 14, 32768, 0, 0x10000, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 2, 10
    at_sound 17, sd_motion4e_44
    at_hand 30, 1, 1, 40
    at_end

move_FO_FO_URA_LK:                      # 2262
    move 0x95800000, 0x7F, 0x80
      frames 20, 24, 57
      attack 14, 2, 25, 32768, -0x31C7, 0x20019
      blow_kind 0x1000
      events
    at_hand 1, 1, 1, 10
    at_voice 3, 2
    at_sound 19, sd_Sonic03_16
    at_end

move_FO_FO_URA_UP:                      # 2263
    move 0x85800000, 0x7F, 0
      frames 17, 21, 50
      attack 6, 1, 20, 0, 0, 0x20014, 6
      blow_kind 0xA00000
      events
    at_voice 1, 7
    at_sound 15, sd_motion4e_44
    at_end

move_MUE_WILD_FOOK:                     # 2268
    move 0x84800000, 0, 0
      frames 18, 20, 50
      attack 6, 1, 20, 16384, 0x1C71, 0x13, 9
      blow_kind 0xA00000
      events
    at_sound 16, sd_motion4e_44
    at_end

move_MUE_WILD_FOOK_LK:                  # 2269
    move 0x95800000, 0x7F, 0x80
      frames 20, 24, 57
      attack 14, 2, 25, 0, -0x31C7, 0x20019
      blow_kind 0x1000
      events
    at_voice 3, 2
    at_sound 19, sd_Sonic03_16
    at_end

move_L_SIHO_N:                          # 2266
    move 0x85002800, 0, 0x7F
      frames 10, 82, 82
      throw 40, M_L_SIHO_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 5, sd_kaiten1_22
    at_voice 10, 5
    at_state 54, 23
    at_turn 60, 0x2000
    at_end

move_DMY_L_SIHO_N:                      # 2953
    move 0x85002800, 0, 0x7F
      frames 10, 82, 82
      throw 40, M_L_SIHO_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 5, sd_kaiten1_22
    at_voice 10, 5
    at_state 54, 23
    at_turn 60, 0x2000
    at_end

move_L_SIHO_Y:                          # 2267
    move 0x85021000, 0, 0x7F
      lands_at 54
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_effect 35, 0x30003, 9
    at_sound 40, sd_bakuten1_22
    at_sound 54, sd_Down05_16
    at_effect 54, 5, 9
    at_state 54, 23
    at_turn 60, 0x2000
    at_end

# Also B_SAMMER_RIDE (2281).
move_SAMMER_RIDE:                       # 2271
    move 0x8D800000, 0, 0x7F
      frames 15, 19, 44
      attack 15, 1, 23, 0, 0, 0x20014, 6, 0, 22
      weapon_motion 2281
      events
    at_weapon 1, 1, 18
    at_sound 10, sd_Sonic03_16
    at_status 10, 31
    at_trail 10, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_status 36, 29
    at_end

# Also B_CHARRY_TOJO_2 (2100).
move_CHARRY_TOJO_2:                     # 2088
    move 0x80000000, 0x7F, 0
      weapon_motion 2100
      next_move 0x7FFE
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 1, 16
    at_voice 40, 17
    at_sound 116, sd_punchD_2_22
    at_end

# Also B_TOJO_02 (2283), TOJO_02_EP (2817), B_TOJO_02_EP (2819).
move_TOJO_02:                           # 2273
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      weapon_motion 2819
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 1, sd_charie_ride01
    at_sound 22, sd_charie_ride01
    at_sound 60, sd_charie_ride01
    at_sound 82, sd_charie_ride01
    at_sound 110, sd_charie_ride01
    at_sound 132, sd_charie_ride01
    at_end

# Also B_TOJO_03 (2284).
move_TOJO_03:                           # 2274
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      weapon_motion 2284
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_wheels 30, 31
    at_wheels 30, 26
    at_voice 30, 16
    at_voice 140, 17
    at_no_wheels 150, 31
    at_no_wheels 150, 26
    at_end

# Also B_CHARRY_WIN (2101).
move_CHARRY_WIN:                        # 2089
    move 0x400000, 0x7F, 0x7F
      weapon_motion 2101
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 1, sd_charie_ride01
    at_end

# Also B_WIN_02 (2285).
move_WIN_02:                            # 2279
    move 0x400000, 0x7F, 0x7F
      weapon_motion 2285
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 1, sd_charie_ride01
    at_voice 5, 11
    at_voice 110, 2
    at_sound 110, sd_Sonic03_16
    at_sound 126, sd_bicycle00_22
    at_sound 174, sd_kaiten1_22
    at_sound 209, sd_bicycle00_22
    at_part_effect 209, 3
    at_voice 210, 5
    at_end

# Also B_WIN_03 (2286).
move_WIN_03:                            # 2280
    move 0x400000, 0x7F, 0x7F
      weapon_motion 2286
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 5, 10
    at_wheels 43, 26
    at_voice 43, 16
    at_voice 116, 17
    at_no_wheels 116, 26
    at_voice 140, 8
    at_wheels 152, 25
    at_voice 152, 16
    at_voice 204, 17
    at_no_wheels 204, 25
    at_end

move_WAL_FLANKEN_N:                     # 2277
    move 0x85002000, 0, 0
      frames 10, 169, 169
      throw 30, M_WAL_FLANKEN_Y, 0, 13, 29
      answer M_DMY_TOMOE_03_SK_Y, 10, 7, 2
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 3
    at_throw_camera 11, 8, 0, 1
    at_sound 13, sd_kaiten1_22
    at_unused 29, 36
    at_sound 29, sd_Net1e_22
    at_hand 95, 0, 2, 117
    at_hand 95, 1, 2, 117
    at_voice 113, 5
    at_sound 122, sd_punchD_2_22
    at_sound 122, sd_bakuten1_22
    at_sound 132, sd_punchD_2_22
    at_state 140, 23
    at_hand 156, 0, 1, 165
    at_hand 156, 1, 1, 165
    at_end

move_WAL_FLANKEN_Y:                     # 2278
    move 0x87021800, 0, 4
      lands_at 140, -0x8000
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 41, sd_motion4e_44
    at_sound 43, sd_Khit1_22
    at_part_effect 43, 3
    at_hurt 43, 5
    at_sound 52, sd_motion4e_44
    at_sound 54, sd_Khit1_22
    at_part_effect 54, 3
    at_hurt 54, 5
    at_sound 63, sd_motion4e_44
    at_sound 65, sd_Khit1_22
    at_part_effect 65, 3
    at_hurt 65, 5
    at_sound 74, sd_motion4e_44
    at_sound 76, sd_Khit1_22
    at_part_effect 76, 3
    at_hurt 76, 5
    at_state 140, 23
    at_sound 140, sd_Down05_16
    at_effect 140, 5, 9
    at_end

move_ASHI_TORI_N:                       # 2254
    move 0x87002800, 0, 0
      frames 10, 109, 109
      throw 40, M_ASHI_TORI_Y, -0x4000, 0, 10
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 5
    at_state 49, 23
    at_end

move_ASHI_TORI_Y:                       # 2255
    move 0x85021000, 0, 4
      lands_at 49
      events
    at_face 1, 1
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 49, sd_Down05_16
    at_effect 49, 5, 9
    at_state 49, 23
    at_end

move_TOM_FB_03_SK_N:                    # 2275
    move 0x87001800, 0x7F, 0
      frames 1, 77, 77
      lands_at 40, -0x8000
      events
    at_voice 1, 21
    at_state 25, 23
    at_end

move_TOM_FB_03_SK_Y:                    # 2276
    move 0x85002400, 0x7F, 0
      frames 1, 77, 77
      throw 0, 18659, 0, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_voice 10, 20
    at_state 25, 23
    at_flip_mirror 70
    at_end

move_CHA_UPPER:                         # 2247
    move 0x85800000, 0x7F, 0
      frames 18, 21, 44
      attack 5, 1, 20, 16384, 0, 0x2000A, 1, 0, 20
      blow_kind 0x80A00000
      events
    at_sound 16, sd_kaiten1_22
    at_end

move_KABE_KARA_ATK:                     # 2248
    move 0x8C880000, 0x7F, 0, 0x400000
      frames 25, 30, 58
      attack 34, 3, 30, 0, 0, 0x20013
      jump 0, 0, 1, 25, 0.79, 0.0, 1.0
      leap -1.0, 0.0, 1.2, 24, 1
      events
    at_turn 8, -0x8000
    at_trail 8, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 8, 4, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 16, 0
    at_end

move_DMY_TA_DOWN_B_R:                   # 2249
    move 0x8C020100, 0, 0x7F
      jump 0, 2, 68, 68, 0.1, 0.0, 1.0
      break_fall 6, 1, 10
      events
    at_face 1, 1
    at_effect 69, 5, 9
    at_end

move_PP_TKO:                            # 2250
    move 0x85800000, 0x7F, 0
      frames 15, 16, 40
      attack 3, 1, 13, 32768, 0, 0x10011, 0, 0, 22, 12
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 0
    at_sound 13, sd_motion4e_44
    at_end

move_SKO_STR2:                          # 2253
    move 0x8D800000, 0, 0, 8
      frames 28, 33, 70
      attack 38, 3, 30, 0, 0, 0x20017, 5
      events
    at_voice 20, 1
    at_sound 26, sd_kaiten1_22
    at_sound 45, sd_punchD_2_22
    at_end

move_SKO_DKICK:                         # 2252
    move 0x8D800000, 0, 0, 8
      frames 28, 33, 63
      attack 38, 3, 30, 0, 0, 0xA0017, 5
      events
    at_voice 20, 1
    at_sound 26, sd_kaiten1_22
    at_sound 45, sd_punchD_2_22
    at_end

move_SKO_BOAD_ATK:                      # 2251
    move 0x81800000, 0, 0, 8
      frames 36, 38, 66
      attack 5, 1, 30, 0, 0, 0xA0018, 5
      events
    at_hand 1, 0, 1, 5
    at_hand 1, 1, 1, 5
    at_weapon 5, 1, 18
    at_voice 26, 3
    at_sound 28, sd_motion4e_44
    at_weapon 65, 0, 18
    at_end

move_CHA_HIZA:                          # 2287
    move 0x8D800000, 0, 0
      frames 14, 16, 46
      attack 8, 1, 23, 0, 0, 0x2000A, 1
      blow_kind 0xC00
      events
    at_voice 6, 1
    at_sound 12, sd_kaiten1_22
    at_end

move_CHA_HIZA_S:                        # 2288
    move 0x84800000, 0, 0
      frames 12, 14, 40
      attack 8, 1, 10, 0, 0, 0x4000A, 0, 0, 17
      blow_kind 0xC00
      events
    at_sound 6, sd_kaiten1_22
    at_end

move_CHA_KK:                            # 2289
    move 0x85800000, 0x7F, 0
      frames 17, 20, 45
      attack 14, 7, 18, 0, 0, 0x20014, 6
      blow_kind 0x80440000
      events
    at_sound 15, sd_kaiten1_22
    at_end

move_MAH_PP:                            # 2295
    move 0x81800000, 0, 0
      frames 15, 17, 43
      attack 27, 1, 10, 0, 0, 0x11, 0, 0, 0, 14
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 11, 2
    at_sound 13, sd_motion4e_44
    at_end

move_COMBO_PILE_N:                      # 2292
    move 0x85002000, 0x7F, 0
      frames 10, 130, 130
      throw 30, M_COMBO_PILE_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x20000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 50, sd_kaiten1_22
    at_sound 75, sd_motion4e_44
    at_hand 110, 0, 1, 152
    at_hand 110, 1, 1, 152
    at_state 110, 23
    at_end

move_COMBO_PILE_Y:                      # 2293
    move 0x87021800, 0x7F, 4
      lands_at 79, -0x8000
      events
    at_face 1, 1
    at_sound 79, sd_Down05_16
    at_effect 79, 5, 9
    at_state 110, 23
    at_end

move_COMBO_JAS_N:                       # 2290
    move 0x87002000, 0x7F, 0
      frames 1, 214, 214
      throw 30, M_COMBO_JAS_Y, -0x8000, 0, 10
      events
    at_voice 1, 5
    at_sound 88, sd_kaiten1_22
    at_sound 108, sd_kaiten1_22
    at_sound 128, sd_kaiten1_22
    at_sound 144, sd_kaiten1_22
    at_state 163, 23
    at_end

move_COMBO_JAS_Y:                       # 2291
    move 0x85021800, 0x7F, 4
      lands_at 192
      break_fall 188, 1, 999, 25
      events
    at_face 1, 1
    at_trail 70, 0, 255, 80, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 70, 1, 255, 80, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 70, 8, 255, 80, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_state 163, 23
    at_wall_hit 164, 1, M_DMY_TA_DOWN_B, 35
    at_wall_hit 191, 0, M_DMY_TA_DOWN_B, 0
    at_sound 192, sd_Down05_16
    at_effect 192, 5, 9
    at_end

move_GAT_SRR_STR:                       # 2294
    move 0x85800000, 0, 0, 0x20000000
      frames 22, 23, 52
      attack 26, 7, 24, 0, 0, 0xA0017, 5, 1, 28
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_trail 5, 1, 255, 21, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_Bigswing1_16
    at_no_state 26, 2
    at_end

move_BM_MD_KICK:                        # 2298
    move 0x84840000, 0, 0x80, 0x10000
      frames 19, 21, 50
      attack 14, 1, 25, 16384, 0, 0x80004, 0, 1
      blow_kind 0x80020000
      events
    at_sound 22, sd_kaiten1_22
    at_no_status 22, 13
    at_end

move_BM_MDLOW_KI:                       # 2297
    move 0x94800000, 0x80, 0x80
      frames 23, 24, 46
      attack 15, 2, 15, 16384, 0, 3, 0, 1, 30, 32
      blow_kind 0x10000
      events
    at_sound 21, sd_kaiten1_22
    at_end

move_PK:                                # 2299
    move 0x85800000, 0, 0
      frames 13, 15, 40
      attack 15, 7, 20, 32768, -0x71D, 0x4000001, 0, 0, 23
      cancel 11, 6, 6
      blow_kind 0x440000
      events
    at_sound 10, sd_kaiten1_22
    at_end

move_BAHN_SY_KI:                        # 2296
    move 0x94800000, 0x80, 0x80
      frames 17, 18, 44
      attack 15, 2, 15, 16384, 0, 3
      blow_kind 0x10000
      cancel 10, 1, 1
      events
    at_sound 13, sd_kaiten1_22
    at_end

move_PICKY_OPEN_POSE_B:                 # 2320
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      weapon_motion 2350
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 112, sd_punchD_2_22
    at_sound 116, sd_motion4e_44
    at_hand 140, 1, 2, 150
    at_weapon 144, 1, 18
    at_weapon 158, 0, 18
    at_hand 170, 1, 1, 180
    at_end

move_B_PICKY_OPEN_POSE_B:               # 2350
    move 0, 0x7F, 0x7F
      stop

move_HONEY_OPEN_POSE_A:                 # 2056
    move 0x400000, 0x7F, 0, 0x8000000
      next_move 0x7FFE
      events
    at_face 1, 0
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 4, 10
    at_hand 75, 1, 0, 85
    at_sound 97, sd_kaiten1_22
    at_sound 143, sd_punchD_2_22
    at_hand 175, 0, 1, 190
    at_hand 175, 1, 1, 190
    at_end

move_PICKY_WIN_POSE_A:                  # 2071
    move 0x400000, 0x7F, 0x7F, 0x8000000
      weapon_motion 2155
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 25, 4
    at_voice 80, 1
    at_voice 120, 8
    at_end

move_B_PICKY_WIN_POSE_A:                # 2155
    move 0, 0x7F, 0x7F
      stop

move_PICKY_WIN_POSE_B:                  # 1805
    move 0x400000, 0x7F, 0x7F, 0x8000000
      weapon_motion 2156
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 71, 0
    at_voice 153, 9
    at_end

move_B_PICKY_WIN_POSE_B:                # 2156
    move 0, 0x7F, 0x7F
      stop

move_PICKY_WIN_POSE_C:                  # 2072
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 42, 1, 2, 52
    at_hand 80, 1, 1, 90
    at_hand 141, 1, 4, 157
    at_voice 175, 17
    at_end

# Also MAHLER_WIN_POSE_A_EP (2969).
move_MAHLER_WIN_POSE_A:                 # 1889
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 30, 9
    at_end

move_MAHLER_WIN_POSE_B:                 # 1807
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 10
    at_end

move_MAHLER_WIN_POSE_E:                 # 2223
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 75, sd_bakuten1_22
    at_sound 106, sd_punchD_2_22
    at_voice 120, 12
    at_end

move_PICKY_KABE_NIGE01:                 # 1846
    move 0x8D080000, 0, 0
      frames 20, 29, 94
      events
    at_turn_flag 1, 31
    at_effect 4, 0x30003, 30
    at_weapon 6, 1, 18
    at_sound 9, sd_Net1e_22
    at_sound 20, sd_kaiten1_22
    at_voice 40, 4
    at_weapon 79, 0, 18
    at_turn 79, -0x4000
    at_sound 79, sd_Khit6_22
    at_effect 79, 5, 9
    at_end

move_PICKY_KABE_NIGE02:                 # 2226
    move 0x8D880000, 0x7F, 0
      frames 42, 46, 83
      attack 5, 3, 25, 32768, 0, 0x20006, 10
      events
    at_turn_flag 1, 31
    at_weapon 1, 1, 18
    at_voice 15, 1
    at_trail 33, 10, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_turn 37, -0x8000
    at_no_turn_flag 37, 31
    at_sound 37, sd_kaiten1_22
    at_sound 55, sd_Khit6_22
    at_weapon 76, 0, 18
    at_end

# Also PICKY_KABE_NIGE03_EP (2970).
move_PICKY_KABE_NIGE03:                 # 2270
    move 0x8D880400, 0x7F, 0
      frames 60, 65, 115
      attack 5, 2, 25, 32768, 0, 0x20019
      events
    at_weapon 1, 1, 18
    at_voice 30, 2
    at_turn 40, -0x4000
    at_sound 51, sd_Khit6_22
    at_trail 54, 10, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 57, sd_kaiten1_22
    at_flip_mirror 70
    at_weapon 98, 0, 18
    at_end

move_PICKY_KABE_NIGE_F:                 # 2319
    move 0x8D080000, 0x7F, 0
      frames 10, 35, 35
      events
    at_weapon 1, 1, 18
    at_sound 24, sd_punchD_2_22
    at_weapon 25, 0, 18
    at_end

move_JANE_KABE_NIGE01:                  # 1935
    move 0x8D080400, 0, 0
      frames 20, 30, 100
      events
    at_hand 1, 0, 2, 8
    at_hand 1, 1, 2, 8
    at_turn_flag 1, 31
    at_sound 9, sd_Net1e_22
    at_effect 10, 0x30003, 30
    at_sound 20, sd_kaiten1_22
    at_voice 30, 4
    at_sound 35, sd_kaiten1_22
    at_hand 56, 0, 1, 66
    at_hand 56, 1, 1, 66
    at_turn 73, -0x4000
    at_sound 73, sd_Khit6_22
    at_effect 73, 5, 9
    at_flip_mirror 73
    at_end

move_JANE_KABE_NIGE02:                  # 2313
    move 0x8D880000, 0x7F, 0
      frames 24, 33, 85
      attack 3, 3, 20, 32768, 0, 0x2001F, 5
      events
    at_turn_flag 1, 31
    at_turn 1, 0x2000
    at_voice 15, 0
    at_sound 22, sd_kaiten1_22
    at_sound 32, sd_punchD_2_22
    at_end

move_JANE_KABE_NIGE_F:                  # 2314
    move 0x8D080400, 0x7F, 0
      frames 10, 35, 35
      events
    at_flip_mirror 27
    at_sound 28, sd_punchD_2_22
    at_end

move_GRACE_KABE_NIGE01:                 # 1862
    move 0x8D080000, 0, 0
      frames 20, 27, 105
      events
    at_turn_flag 1, 31
    at_effect 1, 0x30003, 30
    at_sound 7, sd_Net1e_22
    at_sound 23, sd_kaiten1_22
    at_voice 42, 0
    at_sound 70, sd_kaiten1_22
    at_turn 89, -0x4000
    at_sound 89, sd_Khit6_22
    at_effect 89, 5, 9
    at_end

move_GRACE_KABE_NIGE02:                 # 2264
    move 0x8D880400, 0x7F, 0
      frames 36, 40, 122
      attack 21, 3, 25, 32768, -0x8000, 0x20001
      events
    at_turn_flag 1, 31
    at_sound 5, sd_bakuten1_22
    at_voice 15, 1
    at_no_turn_flag 25, 31
    at_turn 25, -0x8000
    at_trail 28, 5, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 31, sd_kaiten1_22
    at_status 34, 31
    at_flip_mirror 60
    at_sound 60, sd_Khit6_22
    at_effect 60, 5, 9
    at_no_status 90, 31
    at_sound 91, sd_punchD_2_22
    at_end

# Also GRACE_KABE_NIGE03_EP (2966).
move_GRACE_KABE_NIGE03:                 # 2265
    move 0x8D880000, 0x7F, 0
      frames 40, 45, 112
      attack 15, 2, 25, 32768, -0x8000, 0x20019
      events
    at_voice 25, 1
    at_sound 37, sd_kaiten1_22
    at_status 38, 31
    at_trail 39, 4, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_turn 40, -0x4000
    at_sound 40, sd_Khit6_22
    at_no_status 80, 31
    at_end

move_GRACE_KABE_NIGE_F:                 # 2309
    move 0x8D080000, 0x7F, 0
      frames 10, 35, 35
      events
    at_sound 24, sd_punchD_2_22
    at_end

move_HONEY_KABE_NIGE01:                 # 1934
    move 0x8D080000, 0, 0
      frames 29, 32, 120
      events
    at_turn_flag 1, 31
    at_effect 5, 0x30003, 30
    at_sound 10, sd_kaiten1_22
    at_sound 29, sd_Net1e_22
    at_voice 40, 0
    at_sound 40, sd_bakuten1_22
    at_turn 83, -0x4000
    at_sound 83, sd_Khit6_22
    at_effect 83, 5, 9
    at_end

move_HONEY_KABE_NIGE02:                 # 2311
    move 0x8D880000, 0x7F, 0
      frames 39, 45, 78
      attack 3, 3, 20, 32768, 0, 0x20004
      events
    at_hand 1, 1, 0, 16
    at_turn_flag 1, 31
    at_sound 5, sd_kaiten1_22
    at_voice 15, 1
    at_no_turn_flag 20, 31
    at_turn 20, -0x4000
    at_trail 32, 1, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 36, sd_kaiten1_22
    at_sound 39, sd_punchD_2_22
    at_hand 60, 1, 1, 76
    at_end

move_HONEY_KABE_NIGE_F:                 # 2312
    move 0x8D080000, 0x7F, 0
      frames 10, 35, 35
      events
    at_sound 1, sd_Net1e_22
    at_sound 20, sd_kaiten1_22
    at_sound 28, sd_punchD_2_22
    at_end

move_TECHNO_KABE_NIGE01:                # 2008
    move 0x8D080000, 0, 0
      frames 22, 31, 107
      events
    at_turn_flag 1, 31
    at_effect 1, 0x30003, 30
    at_sound 5, sd_kaiten1_22
    at_sound 21, sd_Net1e_22
    at_voice 32, 4
    at_sound 64, sd_kaiten1_22
    at_turn 79, -0x4000
    at_sound 79, sd_Khit6_22
    at_effect 79, 5, 9
    at_sound 106, sd_punchD_2_22
    at_end

move_TECHNO_KABE_NIGE02:                # 2346
    move 0x8D880000, 0x7F, 0
      frames 34, 40, 115
      attack 21, 3, 25, 32768, 0, 0x20014, 6
      events
    at_turn 1, -0x4000
    at_sound 5, sd_bakuten1_22
    at_voice 15, 1
    at_trail 25, 4, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 25, 5, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 31, sd_kaiten1_22
    at_status 34, 31
    at_sound 52, sd_Khit6_22
    at_effect 52, 5, 9
    at_no_status 85, 31
    at_sound 85, sd_punchD_2_22
    at_turn 85, -0x4000
    at_end

move_TECHNO_KABE_NIGE_F:                # 2347
    move 0x8D080000, 0x7F, 0
      frames 10, 35, 35
      events
    at_sound 30, sd_punchD_2_22
    at_end

move_SLIDING02_N:                       # 2327
    move 0x85002000, 0x7F, 0
      frames 10, 115, 115
      throw 30, M_SLIDING02_Y, 0, 0, 10
      events
    at_hand 10, 1, 2, 26
    at_hand 10, 0, 2, 26
    at_voice 20, 7
    at_sound 39, sd_kaiten1_22
    at_state 43, 23
    at_hand 70, 1, 1, 86
    at_hand 70, 0, 1, 86
    at_sound 74, sd_punchD_2_22
    at_end

move_SLIDING02_Y:                       # 2328
    move 0x87021800, 0x7F, 4
      lands_at 81, -0x67D2
      break_fall 77, 1, 999, 25
      events
    at_face 1, 1
    at_state 43, 23
    at_effect 81, 5, 9
    at_sound 81, sd_Down05_16
    at_end

move_PACHIKI_KABE_N:                    # 2398
    move 0x87002C00, 0, 0
      frames 10, 114, 114
      throw 55, M_PACHIKI_KABE_Y, -0x8000, 56, 67
      answer M_DMY_TOMOE_03_SK_Y, 15, 7, 0x2000
      events
    at_hand 1, 1, 2, 14
    at_hand 1, 0, 2, 14
    at_voice 10, 5
    at_hand 11, 0, 1, 44
    at_hand 11, 1, 1, 44
    at_sound 55, sd_Bigswing1_16
    at_state 66, 23
    at_flip_mirror 66
    at_end

move_PACHIKI_KABE_Y:                    # 2399
    move 0x85021000, 0, 4
      lands_at 56
      choice 3, 60, M_TA_DOWN_BETA2
      events
    at_face 1, 1
    at_sound 56, sd_submission01_22
    at_sound 56, sd_Khit1_22
    at_part_effect 57, 3
    at_unused 65, 36
    at_sound 65, sd_Net1e_22
    at_state 66, 23
    at_sound 84, sd_Down05_16
    at_effect 84, 5, 9
    at_end

move_L_MAKI_NAGE_N:                     # 2317
    move 0x85002800, 0, 0x7F
      frames 10, 122, 122
      throw 40, M_L_MAKI_NAGE_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 23, sd_kaiten1_22
    at_sound 30, sd_Sonic03_16
    at_turn 60, -0x8000
    at_voice 80, 7
    at_sound 90, sd_bakuten1_22
    at_state 100, 23
    at_end

move_DMY_L_MAKI_NAGE_N:                 # 2956
    move 0x85002800, 0, 0x7F
      frames 10, 122, 122
      throw 40, M_L_MAKI_NAGE_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 23, sd_kaiten1_22
    at_sound 30, sd_Sonic03_16
    at_turn 60, -0x8000
    at_voice 80, 7
    at_sound 90, sd_bakuten1_22
    at_state 100, 23
    at_end

move_L_MAKI_NAGE_Y:                     # 2318
    move 0x85021100, 0, 0x7F
      lands_at 100
      events
    at_face 1, 1
    at_state 100, 23
    at_sound 100, sd_Down05_16
    at_effect 100, 5, 9
    at_end

move_R_MAKI_NAGE_N:                     # 2325
    move 0x85002800, 0, 0
      frames 10, 122, 122
      throw 45, M_R_MAKI_NAGE_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 23, sd_kaiten1_22
    at_sound 30, sd_Sonic03_16
    at_voice 80, 7
    at_sound 90, sd_bakuten1_22
    at_state 100, 23
    at_end

move_DMY_R_MAKI_NAGE_N:                 # 2955
    move 0x85002800, 0, 0
      frames 10, 122, 122
      throw 45, M_R_MAKI_NAGE_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 23, sd_kaiten1_22
    at_sound 30, sd_Sonic03_16
    at_voice 80, 7
    at_sound 90, sd_bakuten1_22
    at_state 100, 23
    at_end

move_R_MAKI_NAGE_Y:                     # 2326
    move 0x85021000, 0, 0x7F
      lands_at 100
      events
    at_face 1, 1
    at_turn 60, -0x8000
    at_status 60, 23
    at_sound 100, sd_Down05_16
    at_effect 100, 5, 9
    at_state 100, 23
    at_end

move_L_BODY_N:                          # 2315
    move 0x85002800, 0, 0
      frames 10, 140, 140
      throw 40, M_L_BODY_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 10, sd_kaiten1_22
    at_sound 66, sd_bakuten1_22
    at_state 73, 23
    at_end

move_L_BODY_Y:                          # 2316
    move 0x87021000, 0, 4
      lands_at 72, -0x4000
      events
    at_face 1, 1
    at_sound 72, sd_Down05_16
    at_effect 72, 5, 9
    at_state 73, 23
    at_end

move_R_BODY_N:                          # 2321
    move 0x85002800, 0, 0
      frames 10, 140, 140
      throw 45, M_R_BODY_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 10, sd_kaiten1_22
    at_sound 68, sd_bakuten1_22
    at_state 74, 23
    at_end

move_R_BODY_Y:                          # 2322
    move 0x87021100, 0, 0x7F
      lands_at 73, 0x4000
      events
    at_face 1, 1
    at_sound 73, sd_Down05_16
    at_effect 73, 5, 9
    at_state 74, 23
    at_end

move_R_KAKAE_N:                         # 2323
    move 0x85022800, 0, 0x7F
      frames 10, 82, 82
      throw 45, M_R_KAKAE_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 44, sd_bakuten1_22
    at_turn 60, 0x4000
    at_lie_down 72
    at_status 72, 16
    at_state 72, 23
    at_end

move_DMY_R_KAKAE_N:                     # 2950
    move 0x85022800, 0, 0x7F
      frames 10, 82, 82
      throw 45, M_R_KAKAE_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 44, sd_bakuten1_22
    at_turn 60, 0x4000
    at_lie_down 72
    at_status 72, 16
    at_state 72, 23
    at_end

move_R_KAKAE_Y:                         # 2324
    move 0x85021100, 0, 0x7F
      lands_at 51
      events
    at_face 1, 1
    at_part_effect 51, 3
    at_sound 51, sd_Khit1_22
    at_sound 51, sd_Down05_16
    at_effect 51, 5, 9
    at_turn 60, -0x4000
    at_state 72, 23
    at_end

move_L_LLL_N:                           # 2395
    move 0x85002800, 0, 0x7F
      frames 10, 92, 92
      throw 40, M_L_LLL_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 30, sd_bakuten1_22
    at_turn 60, 0x4000
    at_state 66, 23
    at_end

move_DMY_L_LLL_N:                       # 2954
    move 0x85002800, 0, 0x7F
      frames 10, 92, 92
      throw 40, M_L_LLL_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 30, sd_bakuten1_22
    at_turn 60, 0x4000
    at_state 66, 23
    at_end

move_L_LLL_Y:                           # 2396
    move 0x85021000, 0, 0x7F
      lands_at 59
      events
    at_face 1, 1
    at_sound 59, sd_Down05_16
    at_effect 59, 5, 9
    at_state 66, 23
    at_turn 60, 0x4000
    at_end

move_URANAGE_N:                         # 2348
    move 0x87002000, 0, 0
      frames 10, 116, 116
      throw 40, M_URANAGE_Y, 0x6000, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 54, sd_bakuten1_22
    at_state 93, 23
    at_end

move_URANAGE_Y:                         # 2349
    move 0x87021800, 0, 4
      lands_at 66, 0x6000
      events
    at_face 1, 1
    at_sound 66, sd_Down05_16
    at_effect 66, 5, 9
    at_state 93, 23
    at_end

move_EBI_N:                             # 2378
    move 0x8F002800, 0, 0
      frames 10, 176, 176
      throw 40, M_EBI_Y, -0x8000, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 69, sd_kaiten1_22
    at_sound 98, sd_cannon02_16
    at_state 166, 23
    at_end

move_EBI_Y:                             # 2379
    move 0x85021000, 0, 4
      lands_at 94
      events
    at_face 1, 1
    at_sound 94, sd_Down05_16
    at_effect 94, 5, 9
    at_state 166, 23
    at_end

move_R_KUBIKUBI_N:                      # 2403
    move 0x85002800, 0, 0x7F
      frames 10, 80, 80
      throw 45, M_R_KUBIKUBI_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 40, sd_kaiten1_22
    at_state 54, 23
    at_turn 60, -0x4000
    at_end

move_DMY_R_KUBIKUBI_N:                  # 2946
    move 0x85002800, 0, 0x7F
      frames 10, 80, 80
      throw 45, M_R_KUBIKUBI_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 40, sd_kaiten1_22
    at_state 54, 23
    at_turn 60, -0x4000
    at_end

move_R_KUBIKUBI_Y:                      # 2404
    move 0x85021100, 0, 0x7F
      lands_at 52
      events
    at_face 1, 1
    at_sound 52, sd_Down05_16
    at_effect 52, 5, 9
    at_state 54, 23
    at_turn 60, -0x4000
    at_end

move_L_KOKOKO_N:                        # 2393
    move 0x85002800, 0, 0x7F
      frames 10, 115, 115
      throw 40, M_L_KOKOKO_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_turn 60, -0x4000
    at_state 74, 23
    at_end

move_DMY_L_KOKOKO_N:                    # 2945
    move 0x85002800, 0, 0x7F
      frames 10, 115, 115
      throw 40, M_L_KOKOKO_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_turn 60, -0x4000
    at_state 74, 23
    at_end

move_L_KOKOKO_Y:                        # 2394
    move 0x85021000, 0, 0x7F
      lands_at 54
      events
    at_face 1, 1
    at_throw_camera 11, 26, 0, 1
    at_sound 32, sd_kaiten1_22
    at_sound 51, sd_kaiten1_22
    at_sound 54, sd_Khit1_22
    at_sound 54, sd_ArmerBreak01
    at_sound 55, sd_hit07
    at_part_effect 55, 3
    at_effect 54, 5, 9
    at_status 60, 23
    at_turn 60, -0x8000
    at_state 74, 23
    at_sound 86, sd_punchD_2_22
    at_sound 106, sd_Down05_16
    at_end

move_SPIN_KAKATO_02:                    # 2329
    move 0x8F800400, 0x7F, 0
      frames 21, 25, 114
      attack 14, 1, 20, 0, 0, 0x20014, 6
      events
    at_voice 15, 1
    at_sound 18, sd_Sonic03_16
    at_trail 12, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 40, 1, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 40, 0, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_flip_mirror 67
    at_sound 67, sd_punchD_2_22
    at_turn 67, 0x2000
    at_end

move_BUNNAGE_N:                         # 2374
    move 0x87002000, 0, 0
      frames 10, 92, 92
      throw 50, M_BUNNAGE_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x1000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 40, sd_kaiten1_22
    at_state 50, 23
    at_end

# Also DMY_BUNNAGE_Y (2708).
move_BUNNAGE_Y:                         # 2375
    move 0x87021800, 0, 4
      lands_at 52, -0x8000
      events
    at_face 1, 1
    at_state 50, 23
    at_sound 52, sd_Down05_16
    at_effect 52, 5, 9
    at_end

move_R_WAKI_N:                          # 2405
    move 0x85002800, 0, 0x7F
      frames 10, 105, 105
      throw 45, M_R_WAKI_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 35, sd_kaiten1_22
    at_turn 60, -0x4000
    at_state 81, 23
    at_end

move_DMY_R_WAKI_N:                      # 2952
    move 0x85002800, 0, 0x7F
      frames 10, 105, 105
      throw 45, M_R_WAKI_Y, 0, 0, 10
      answer M_CATCH_RR_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 35, sd_kaiten1_22
    at_turn 60, -0x4000
    at_state 81, 23
    at_end

move_R_WAKI_Y:                          # 2406
    move 0x85021000, 0, 0x7F
      lands_at 52
      events
    at_face 1, 1
    at_sound 52, sd_Down05_16
    at_effect 52, 5, 9
    at_turn 60, -0x8000
    at_state 81, 23
    at_end

move_DOWN_LK:                           # 1603
    move 0x84800000, 0, 0
      frames 24, 25, 64
      attack 10, 4, 8, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 1
    at_sound 22, sd_kaiten1_22
    at_turn 50, -0x8000
    at_end

move_DOWN_LKRK:                         # 2205
    move 0x84800000, 0x7F, 0
      frames 27, 29, 67
      attack 9, 4, 5, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 1
    at_sound 28, sd_kaiten1_22
    at_end

move_DOWN_LKRKMS:                       # 2301
    move 0x8D800000, 0x7F, 0
      frames 39, 46, 65
      attack 21, 4, 10, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 14
    at_sound 25, sd_kaiten1_22
    at_trail 34, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 34, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_turn 44, -0x8000
    at_sound 45, sd_punchD_2_22
    at_end

# Also B_HOLD_TA_SY_TA (2434).
move_HOLD_TA_SY_TA:                     # 2310
    move 0x95000005, 0x7F, 0x7F
      frames 1, 50, 50
      weapon_motion 2434
      events
    at_weapon 1, 1, 18
    at_no_status 42, 3
    at_end

# Also B_RIDE_OFF (2440).
move_RIDE_OFF:                          # 2402
    move 0x80000005, 0x7F, 0
      frames 1, 42, 42
      weapon_motion 2440
      events
    at_weapon 1, 1, 18
    at_no_status 25, 29
    at_sound 25, sd_punchD_2_22
    at_no_status 32, 31
    at_weapon 40, 0, 18
    at_end

move_HIZA_KAKU_KABE_N:                  # 2382
    move 0x87002800, 0, 0
      frames 10, 110, 110
      throw 45, M_HIZA_KAKU_KABE_Y, 0x4000, 48, 60
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 30, sd_motion4e_44
    at_sound 49, sd_kaiten1_22
    at_state 90, 23
    at_end

move_HIZA_KAKU_KABE_Y:                  # 2383
    move 0x85021100, 0, 0x7F
      lands_at 60
      events
    at_face 1, 1
    at_sound 51, sd_oshiri
    at_sound 60, sd_Net1e_22
    at_state 90, 23
    at_sound 94, sd_Down05_16
    at_effect 94, 5, 9
    at_end

# Also B_BACK_TRICK (2429).
move_BACK_TRICK:                        # 2300
    move 0x85800005, 0x7F, 0x7F
      frames 27, 31, 60
      weapon_motion 2429
      attack 21, 1, 35, 32768, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_sound 17, sd_punchD_2_22
    at_voice 19, 6
    at_trail 22, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 24, sd_Sonic03_16
    at_end

# Also B_FURIMAWA (2189).
move_FURIMAWA:                          # 2179
    move 0x95800000, 0, 0
      frames 40, 43, 78
      weapon_motion 2189
      attack 43, 1, 30, 0, -0x4000, 0x1002000E
      events
    at_weapon 1, 1, 18
    at_status 10, 31
    at_sound 37, sd_kaiten1_22
    at_no_status 65, 3
    at_no_status 80, 31
    at_end

move_YOKOHIZA_N:                        # 2459
    move 0x87002000, 0, 0
      frames 10, 140, 140
      throw 20, M_YOKOHIZA_Y, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_state 87, 23
    at_hand 100, 1, 1, 116
    at_hand 100, 0, 1, 116
    at_end

move_YOKOHIZA_Y:                        # 2460
    move 0x87021900, 0, 0x7F
      lands_at 126, 0x4000
      break_fall 122, 1, 999, 15
      events
    at_face 1, 1
    at_sound 76, sd_Bigswing1_16
    at_part_effect 80, 1
    at_sound 80, sd_Khit1_22
    at_hurt 80, 25
    at_state 87, 23
    at_wall_hit 95, 1, M_DMY_TA_DOWN_B, 30
    at_wall_hit 113, 0, M_DMY_TA_DOWN_B, 0
    at_sound 126, sd_Down05_16
    at_effect 126, 5, 9
    at_status 140, 16
    at_end

move_SEXY_BRONCO_SP_NA:                 # 1193
    move 0x85002800, 0, 0
      frames 10, 117, 117
      throw 30, M_SEXY_BRONCO_SP_YA, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 6
    at_sound 28, sd_kaiten1_22
    at_sound 69, sd_bakuten1_22
    at_state 80, 23
    at_hand 82, 0, 1, 98
    at_hand 82, 1, 1, 98
    at_end

move_SEXY_BRONCO_SP_YA:                 # 1194
    move 0x8F021000, 0, 4
      lands_at 116
      break_fall 112, 1, 999, 40
      events
    at_face 1, 1
    at_state 80, 23
    at_wall_hit 82, 1, M_DMY_TA_DOWN_B, 50
    at_wall_hit 110, 0, M_DMY_TA_DOWN_B, 0
    at_sound 116, sd_Down05_16
    at_effect 116, 5, 9
    at_status 120, 16
    at_end

move_ARM_DRIVE_N:                       # 2372
    move 0x85002400, 0, 0
      frames 10, 98, 98
      throw 45, M_ARM_DRIVE_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 30, sd_bakuten1_22
    at_sound 56, sd_punchD_2_22
    at_sound 62, sd_bakuten1_22
    at_state 66, 23
    at_flip_mirror 80
    at_hand 80, 1, 1, 96
    at_hand 80, 0, 1, 96
    at_end

# Also DMY_ARM_DRIVE_Y (2690).
move_ARM_DRIVE_Y:                       # 2373
    move 0x85021800, 0, 4
      lands_at 68
      events
    at_face 1, 1
    at_throw_camera 16, 13, 0, 1
    at_sound 68, sd_Down05_16
    at_effect 68, 5, 9
    at_state 66, 23
    at_end

move_DAIDEN_N:                          # 2352
    move 0x84002400, 0, 0
      frames 10, 96, 96
      throw 20, M_DAIDEN_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 10, 0x2000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_flip_mirror 50
    at_state 60, 23
    at_end

move_DAIDEN_Y:                          # 2353
    move 0x8F021800, 0, 4
      lands_at 105, -0x8000
      break_fall 98, 1, 999, 15
      events
    at_face 1, 1
    at_sound 17, sd_kaiten1_22
    at_hurt 23, 15
    at_sound 23, sd_ArmerBreak01
    at_part_effect 23, 1
    at_sound 49, sd_Bigswing1_16
    at_hurt 53, 25
    at_sound 53, sd_hit07
    at_sound 53, sd_Khit1_22
    at_part_effect 53, 1
    at_wall_hit 56, 1, M_DMY_TA_DOWN_B, 20
    at_state 60, 23
    at_wall_hit 86, 0, M_DMY_TA_DOWN_B, 0
    at_effect 105, 5, 9
    at_sound 105, sd_Down05_16
    at_status 120, 16
    at_end

move_CHA_UPPER_KICK:                    # 2351
    move 0x85800000, 0x7F, 0
      frames 27, 30, 55
      attack 15, 1, 25, 16384, 0, 0x10000006, 10
      blow_kind 0x440000
      events
    at_voice 20, 3
    at_trail 21, 4, 255, 18, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 23, sd_Bigswing1_16
    at_end

move_JNE_ST_TOE:                        # 2354
    move 0x84800000, 0x80, 0
      frames 14, 16, 40
      attack 15, 1, 20, 16384, 0, 0xA, 1
      cancel 11, 6, 6
      blow_kind 0x440000
      events
    at_sound 12, sd_kaiten1_22
    at_end

move_JNE_YOKE_KATA:                     # 2357
    move 0x84800400, 0x80, 0, 0x20
      frames 32, 34, 64
      attack 24, 1, 30, 32768, 0, 0x10020014, 6, 0, 15
      events
    at_turning 1, 0
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_turning 27, 1
    at_shake 28, 0.04
    at_voice 29, 0
    at_flip_mirror 30
    at_end

move_PPK:                               # 2358
    move 0x84800000, 0, 0
      frames 21, 23, 46
      attack 14, 7, 16, 0, 0, 0xA000D
      blow_kind 0x80440000
      events
    at_sound 19, sd_kaiten1_22
    at_end

move_JNE_SYPU2:                         # 2356
    move 0x94800000, 0x80, 0x80
      frames 21, 22, 38
      attack 6, 6, 14, 16384, 0, 0x50002, 0, 0, 17
      blow_kind 0x80100000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 19, sd_motion4e_44
    at_end

move_JNE_SYKI2:                         # 2355
    move 0x94800000, 0x80, 0x80
      frames 23, 25, 53
      attack 14, 2, 15, 0, 0, 0x22, 0, 0, 10
      events
    at_voice 10, 0
    at_sound 14, sd_kaiten1_22
    at_end

move_BBLOW_TOR_PU:                      # 2359
    move 0x81800000, 0, 0, 0x20
      frames 52, 54, 80
      attack 27, 1, 30, 0, 0, 0xA0017, 5, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_turning 1, 0
    at_turning 30, 1
    at_trail 30, 0, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 50, sd_motion4e_44
    at_end

move_CAN_TOR_PUNCH_M:                   # 2361
    move 0x81000400, 0x7F, 0
      frames 1, 1, 20
      events
    at_flip_mirror 10
    at_end

move_CAN_TOR_PUNCH:                     # 2360
    move 0x81000000, 0x7F, 0
      frames 1, 1, 20
      events
    at_end

move_MAH_TOR_PUNCH:                     # 2362
    move 0x81800000, 0, 0, 0x20000000
      frames 30, 32, 58
      attack 27, 1, 30, 0, 0, 0xA0017, 5, 1, 30
      blow_kind 0xA00000
      events
    at_trail 1, 0, 255, 34, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 1, 3
    at_sound 28, sd_motion4e_44
    at_no_state 36, 2
    at_end

move_ST_UPPER_DEF:                      # 2366
    move 0x84800000, 0x80, 0
      frames 14, 16, 34
      attack 27, 1, 15, 0, 0, 0xA, 1, 0, 18, 21
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 10
    at_sound 12, sd_motion4e_44
    at_end

move_HNY_SYKI_BIG:                      # 2367
    move 0x94800400, 0, 0x80
      frames 24, 27, 60
      attack 15, 2, 20, 0, 0, 0x4020019, 1
      blow_kind 0x10000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 10
    at_trail 8, 4, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 2
    at_hand 35, 1, 1, 60
    at_flip_mirror 40
    at_end

move_MAE_KERI1:                         # 2369
    move 0x84800000, 0, 0
      frames 17, 19, 46
      attack 15, 1, 25, 0, 0, 0x2000A, 1
      cancel 11, 6, 6
      blow_kind 0x440000
      events
    at_voice 12, 0
    at_sound 16, sd_kaiten1_22
    at_end

move_KI_LOW_YOKO_FAR:                   # 2368
    move 0x94800000, 0x80, 0x80
      frames 18, 20, 49
      attack 14, 2, 20, 0, 0, 0x8000010, 0, 0, 19
      blow_kind 0x80010000
      events
    at_effect 1, 0x20003, 9
    at_voice 14, 0
    at_sound 16, sd_kaiten1_22
    at_end

move_KUMA_LASER:                        # 2370
    move 0x81800000, 0, 0
      frames 23, 25, 60
      attack 5, 1, 20, 0, 0, 0x10020021, 5
      events
    at_voice 17, 3
    at_weapon 22, 1, 18
    at_sound 22, sd_Beam16
    at_effect 22, 0x100, 9
    at_weapon 26, 0, 18
    at_end

move_KUMA_LASER_EP:                     # 2916
    move 0x81800000, 0, 0
      frames 32, 34, 70
      attack 5, 1, 20, 0, 0, 0x20021, 5
      events
    at_voice 13, 3
    at_weapon 32, 1, 18
    at_sound 32, sd_Beam16
    at_sound 32, sd_Murder_01
    at_effect 32, 0x100, 9
    at_weapon 35, 0, 18
    at_end

move_KABE_NIGHTS:                       # 2448
    move 0x8C800000, 0, 0x7F
      frames 40, 47, 65535
      attack 35, 3, 20, 32768, 0, 0x20021, 5
      next_move M_KABE_NIGHTS2
      events
    at_effect 20, 0x80, 9
    at_trail 20, 1, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 20, 0, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 30, 3
    at_end

move_KABE_NIGHTS2:                      # 2449
    move 0x8C800000, 0x7F, 0
      frames 10, 14, 50
      attack 21, 3, 32, 0, 0, 0x20014, 6
      events
    at_trail 1, 4, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 1, 5, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 30, sd_punchD_2_22
    at_end

move_SY_GU_HA00:                        # 2456
    move 0x80004000, 0x80, 0x80
      frames 1, 4, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_face 7, 0
    at_end

move_KABE_MOON:                         # 2455
    move 0x8C880000, 0x7F, 0, 0x400000
      frames 23, 25, 70
      attack 34, 3, 30, 0, 0, 0x20013
      jump 0, 0, 23, 24, 0.79, 0.0, 1.0
      leap -1.0, 0.0, 1.2, 30, 1
      events
    at_trail 8, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 8, 4, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 10, 0
    at_end

move_HIJI_HI:                           # 2454
    move 0x85800000, 0, 0
      frames 24, 25, 44
      attack 5, 0, 24, 0, 0, 0x20021, 0, 0, 20
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 22, sd_motion4e_44
    at_end

move_HAZUSI_A2:                         # 2453
    move 0x84800000, 0, 0
      frames 14, 20, 38
      attack 41, 1, 6, 24576, 0, 0x80014, 6
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 16, 1
    at_face 17, 3
    at_sound 18, sd_kaiten1_22
    at_hand 19, 0, 0, 29
    at_hand 19, 1, 0, 29
    at_sound 20, sd_Armer1e_22
    at_sound 20, sd_Armer3e_22
    at_sound 20, sd_Armer4e_22
    at_state 20, 6
    at_unused 20, 38
    at_hand 30, 0, 1, 38
    at_hand 30, 1, 1, 38
    at_end

move_SPIRING_FURIMAWA:                  # 2414
    move 0x85800001, 0x7F, 0
      frames 41, 46, 90
      weapon_motion 2443
      attack 43, 1, 25, 0, -0x4000, 0x2000E
      events
    at_weapon 1, 1, 18
    at_sound 37, sd_kaiten1_22
    at_no_status 75, 31
    at_end

move_B_SPIRING_FURIMAWA:                # 2443
    move 0, 0x7F, 0x7F
      stop

move_BIKE_ATTACK:                       # 1857
    move 0x85800005, 0x7F, 0x7F
      frames 14, 21, 43
      weapon_motion 2430
      attack 43, 1, 17, 0, 0, 0x80C0008
      events
    at_weapon 1, 1, 18
    at_wheels 10, 26
    at_sound 11, sd_kaiten1_22
    at_no_wheels 23, 26
    at_end

move_B_BIKE_ATTACK:                     # 2430
    move 0, 0x7F, 0x7F
      stop

move_WHELEE_SAMMER:                     # 2425
    move 0x85800005, 0x7F, 0
      frames 57, 59, 110
      weapon_motion 2446
      attack 43, 1, 45, 0, 0, 0xA0014, 6
      events
    at_weapon 1, 1, 18
    at_wheels 1, 26
    at_sound 52, sd_Sonic03_16
    at_no_wheels 60, 26
    at_sound 87, sd_punchD_2_22
    at_no_status 87, 29
    at_no_status 87, 31
    at_end

move_B_WHELEE_SAMMER:                   # 2446
    move 0, 0x7F, 0x7F
      stop

move_WHELEE_SAMMER2:                    # 2426
    move 0x85800005, 0x7F, 0
      frames 13, 15, 66
      weapon_motion 2447
      attack 43, 1, 25, 0, 0, 0x20014, 6
      damage_by_hold 2, 0, 25, 40, 40
      events
    at_weapon 1, 1, 18
    at_sound 8, sd_Sonic03_16
    at_sound 43, sd_punchD_2_22
    at_no_status 43, 29
    at_no_status 43, 31
    at_end

move_B_WHELEE_SAMMER2:                  # 2447
    move 0, 0x7F, 0x7F
      stop

move_FURI_FURIMAWA:                     # 2380
    move 0x85800001, 0x7F, 0
      frames 16, 20, 60
      weapon_motion 2433
      attack 43, 1, 40, 0, -0x4000, 0xA000E
      damage_by_hold 1, 0, 20, 40, 60
      events
    at_weapon 1, 1, 18
    at_sound 14, sd_kaiten1_22
    at_no_status 55, 31
    at_end

move_B_FURI_FURIMAWA:                   # 2433
    move 0, 0x7F, 0x7F
      stop

move_FURIMAWA_WALK:                     # 2302
    move 0x85800001, 0x7F, 0
      frames 93, 96, 145
      weapon_motion 2431
      attack 43, 1, 40, 0, -0x4000, 0x82000E
      events
    at_weapon 1, 1, 18
    at_part_effects 70, 1, 7
    at_sound 90, sd_kaiten1_22
    at_no_status 120, 31
    at_end

move_B_FURIMAWA_WALK:                   # 2431
    move 0, 0x7F, 0x7F
      stop

move_L_HIJI_N:                          # 2390
    move 0x85002800, 0, 0
      frames 10, 96, 96
      throw 40, M_L_HIJI_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50001000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_hand 30, 1, 1, 43
    at_sound 43, sd_kaiten1_22
    at_state 78, 23
    at_end

move_DMY_L_HIJI_N:                      # 2947
    move 0x85002800, 0, 0
      frames 10, 96, 96
      throw 40, M_L_HIJI_Y, 0, 0, 10
      answer M_CATCH_LL_NA, 7, 7, 0x50002000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_hand 30, 1, 1, 43
    at_sound 43, sd_kaiten1_22
    at_state 78, 23
    at_end

move_L_HIJI_Y:                          # 2391
    move 0x85021100, 0, 0x7F
      lands_at 46
      events
    at_face 1, 1
    at_sound 46, sd_ArmerBreak01
    at_part_effect 47, 9
    at_turn 60, -0x6000
    at_state 78, 23
    at_sound 88, sd_Down05_16
    at_effect 88, 5, 9
    at_end

move_SAMMER_RIDEB:                      # 2407
    move 0x8D800005, 0x7F, 0x7F
      frames 34, 38, 77
      weapon_motion 2441
      attack 15, 1, 20, 0, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_sound 16, sd_punchD_2_22
    at_sound 28, sd_Sonic03_16
    at_trail 33, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 58, sd_punchD_2_22
    at_sound 76, sd_punchD_2_22
    at_end

move_B_SAMMER_RIDEB:                    # 2441
    move 0, 0x7F, 0x7F
      stop

move_SAMMER_RIDEC:                      # 2408
    move 0x8D800005, 0x7F, 0
      frames 34, 38, 85
      weapon_motion 2442
      attack 15, 1, 20, 0, 0, 0x20014, 6
      events
    at_weapon 1, 1, 18
    at_sound 16, sd_punchD_2_22
    at_sound 28, sd_Sonic03_16
    at_trail 33, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 64, sd_punchD_2_22
    at_no_status 64, 29
    at_no_status 64, 31
    at_end

move_B_SAMMER_RIDEC:                    # 2442
    move 0, 0x7F, 0x7F
      stop

move_HONEY_SKO:                         # 2548
    move 0x85800400, 0, 0, 8
      frames 34, 37, 77
      attack 13, 1, 30, 0, 0, 0xA000A, 1, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 10, 17
    at_hand 23, 0, 0, 33
    at_hand 23, 1, 0, 33
    at_trail 23, 1, 255, 35, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 23, 3, 255, 35, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 23, 0, 255, 35, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 23, 2, 255, 35, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 28, sd_Sonic03_16
    at_hand 76, 0, 1, 90
    at_hand 76, 1, 1, 90
    at_flip_mirror 80
    at_end

move_HIP_BOMGS_N_SK:                    # 2546
    move 0x85001000, 0x7F, 0
      frames 1, 58, 58
      lands_at 10
      events
    at_voice 1, 21
    at_state 23, 23
    at_end

move_HIP_BOMGS_Y_SK:                    # 2547
    move 0x87002C00, 0x7F, 0
      frames 1, 58, 58
      throw 0, 18930, -0x8000, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 20
    at_state 23, 23
    at_flip_mirror 50
    at_end

move_SORI_COMBO_SK_N:                   # 2555
    move 0x87001800, 0x7F, 0
      frames 1, 60, 60
      lands_at 10, -0x8000
      events
    at_voice 1, 21
    at_state 39, 23
    at_end

move_SORI_COMBO_SK_Y:                   # 2556
    move 0x85002400, 0x7F, 0
      frames 1, 60, 60
      throw 0, 18939, 0, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 0
    at_voice 10, 20
    at_state 39, 23
    at_flip_mirror 50
    at_end

move_V_ROMERO_B_SK_N:                   # 2578
    move 0x85001000, 0x7F, 0
      frames 1, 61, 61
      lands_at 10
      events
    at_voice 1, 21
    at_state 30, 23
    at_end

move_V_ROMERO_B_SK_Y:                   # 2579
    move 0x87002C00, 0x7F, 0
      frames 1, 61, 61
      throw 0, 18962, -0x8000, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 20
    at_state 30, 23
    at_flip_mirror 40
    at_end

move_V_ROMERO_C_SK_N:                   # 2580
    move 0x85001800, 0x7F, 0
      frames 1, 56, 56
      lands_at 10
      events
    at_voice 1, 21
    at_state 35, 23
    at_end

move_V_ROMERO_C_SK_Y:                   # 2581
    move 0x87002400, 0x7F, 0
      frames 1, 56, 56
      throw 0, 18964, -0x8000, 0, 10
      unused15 10
      events
    at_voice 1, 21
    at_face 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 20
    at_sound 15, sd_punchD_2_22
    at_state 35, 23
    at_flip_mirror 40
    at_end

move_HINGIS4:                           # 2545
    move 0x84800000, 0, 0
      frames 39, 42, 90
      attack 5, 1, 40, 0, 0, 0xA0018, 5
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 1, 1, 18
    at_voice 25, 3
    at_trail 33, 10, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 30, 3
    at_sound 36, sd_kaiten1_22
    at_weapon 82, 0, 18
    at_end

move_SKO_ACCELL:                        # 2508
    move 0x8C800000, 0, 0, 8
      frames 38, 43, 70
      attack 14, 1, 30, 0, -0x4000, 0xA001C, 5
      events
    at_voice 30, 0
    at_sound 36, sd_Sonic03_16
    at_end

move_SKO_HIP_ATTACK:                    # 2509
    move 0x8C800000, 0, 0, 8
      frames 30, 34, 62
      attack 34, 1, 20, 0, 0, 0xA0017, 5, 25
      events
    at_hand 1, 0, 1, 12
    at_hand 1, 1, 1, 12
    at_sound 29, sd_motion4e_44
    at_end

move_ATAMA_BM_N:                        # 2507
    move 0x85002000, 0, 0
      frames 6, 95, 95
      throw 0, M_ATAMA_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 6, 5
    at_turn 20, 0x4000
    at_sound 88, sd_motion4e_44
    at_state 95, 23
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_end

move_SY_DSKI_00R:                       # 2511
    move 0x94800800, 0x80, 0x80
      frames 22, 25, 51
      attack 14, 2, 20, 0, 0, 0x30019, 1
      blow_kind 0x80010000
      events
    at_trail 8, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 14, 0
    at_sound 18, sd_kaiten1_22
    at_turn 40, -0x8000
    at_end

move_SKO_JANE_PU:                       # 2510
    move 0x85800000, 0, 0, 8
      frames 30, 32, 60
      attack 26, 1, 30, 0, 0, 0xA0017, 5, 1
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 28, sd_motion4e_44
    at_shake 30, 0.08
    at_end

move_TAIYO_GU_SY_EN:                    # 2332
    move 0x30000000, 0x83, 0x80
      stop

move_TAIYO_GU_SY_ST:                    # 2333
    move 0x50040000, 0x80, 0x83
      next_move 0x7FFB
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TAIYO_GU_TA_EN:                    # 2334
    move 0x20000000, 3, 0
      stop

move_TAIYO_GU_TA_ST:                    # 2335
    move 0x40040000, 0, 3
      next_move M_D_GU_TA
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_TAIYO_SY_GUARD_00:                 # 2557
    move 0x10040000, 0x83, 0x83
      next_move 0x7FFF
      stop

move_TAIYO_SY_KAMAE_00:                 # 2558
    move 0x10400000, 0x80, 0x80
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_end

# Also TAIYO_SY_KAMAE_01 (2339).
move_TAIYO_SY_GUARD_01:                 # 2338
    move 0, 0x7F, 0x7F
      stop

move_TAIYO_TA_GUARD_01:                 # 2340
    move 0x40000, 3, 3
      next_move 0x7FFF
      stop

move_TAIYO_TA_KAMAE_01:                 # 2341
    move 0x4400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_end

move_TAIYO_KATA_KASY:                   # 2337
    move 0x30000000, 0, 0x80
      stop

move_TAIYO_GUTA_GUSY:                   # 2331
    move 0x30040000, 3, 0x83
      next_move 0x7FFB
      stop

move_TAIYO_KASY_KATA:                   # 2336
    move 0x20000000, 0x80, 0
      stop

move_TAIYO_GUSY_GUTA:                   # 2330
    move 0x20040000, 0x83, 3
      next_move 0x7FFC
      stop

move_TAIYO_TOJO_01:                     # 2342
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_kaiten1_22
    at_sound 21, sd_Khit6_22
    at_hand 165, 0, 2, 183
    at_hand 165, 1, 2, 183
    at_end

# Also TAIYO_OP_B_EP (2815).
move_TAIYO_OPEN_POSE_02:                # 2417
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 172, sd_punchD_2_22
    at_end

# Also TAIYO_OP_C_EP (2816).
move_TAIYO_OPEN_POSE_03:                # 2418
    move 0x400000, 0x7F, 0
      next_move 0x7FFE
      events
    at_face 1, 3
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_sound 24, sd_bakuten1_22
    at_sound 48, sd_punchD_2_22
    at_sound 81, sd_bakuten1_22
    at_sound 103, sd_punchD_2_22
    at_end

move_TAIYO_WIN_01:                      # 2343
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 38, 1, 0, 47
    at_voice 50, 9
    at_hand 58, 1, 1, 84
    at_sound 114, sd_Sonic00_11
    at_end

move_TAIYO_WIN_02:                      # 2344
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 38, 1, 0, 47
    at_voice 50, 9
    at_hand 58, 1, 1, 84
    at_sound 114, sd_Sonic00_11
    at_sound 162, sd_Down05_16
    at_effect 162, 5, 9
    at_voice 163, 18
    at_end

move_TAIYO_WIN_03_EP:                   # 2821
    move 0x400000, 0x7F, 0x7F
      events
    at_face 1, 3
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_hand 38, 1, 0, 47
    at_voice 50, 9
    at_hand 58, 1, 1, 84
    at_sound 112, sd_Sonic00_11
    at_sound 132, sd_Net1e_22
    at_voice 134, 18
    at_sound 159, sd_Down05_16
    at_effect 159, 5, 9
    at_voice 196, 10
    at_end

move_TAIYO_KEN:                         # 2415
    move 0x84800000, 0, 0
      frames 72, 74, 110
      attack 40, 1, 45, 0, 0, 0xA0017, 5
      events
    at_hand 1, 0, 0, 30
    at_hand 1, 1, 0, 30
    at_voice 1, 13
    at_part_effects 30, 1, 3
    at_sound 69, sd_kaiten1_22
    at_voice 70, 14
    at_end

move_TAIYO_KEN50:                       # 2416
    move 0x85800000, 0x7F, 0
      frames 23, 25, 55
      attack 40, 1, 40, 0, 0, 0x20017, 5
      damage_by_hold 1, 0, 20, 40, 40
      events
    at_hand 1, 0, 0, 30
    at_hand 1, 1, 0, 30
    at_voice 20, 21
    at_voice 20, 14
    at_sound 20, sd_motion4e_44
    at_end

move_KABE_HEAD_N:                       # 2386
    move 0x87002800, 0, 0
      frames 10, 95, 95
      throw 50, M_KABE_HEAD_Y, -0x8000, 32, 37
      answer M_TOMOE_01_SK_Y, 15, 7, 2
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 31, sd_kaiten1_22
    at_state 86, 23
    at_end

move_KABE_HEAD_Y:                       # 2387
    move 0x85021000, 0, 4
      lands_at 34
      events
    at_face 1, 1
    at_sound 34, sd_ArmerBreak01
    at_part_effect 34, 3
    at_unused 37, 36
    at_sound 37, sd_Net1e_22
    at_sound 40, sd_ArmerBreak01
    at_part_effect 40, 3
    at_unused 44, 36
    at_sound 44, sd_Net1e_22
    at_sound 50, sd_ArmerBreak01
    at_part_effect 50, 3
    at_sound 81, sd_Down05_16
    at_effect 81, 5, 9
    at_state 86, 23
    at_end

move_ASTEKA_KIC_EP:                     # 2802
    move 0x8C800000, 0, 0
      frames 25, 29, 50
      attack 38, 1, 15, 0, 0, 0x40004
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_trail 10, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 10, 4, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 22, sd_kaiten1_22
    at_turn 40, -0x8000
    at_end

move_ASTEKA_DRV_N_EP:                   # 2801
    move 0x85002800, 0x7F, 0
      frames 10, 103, 103
      throw 40, M_ASTEKA_DRV_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 11
    at_voice 40, 4
    at_sound 47, sd_bakuten1_22
    at_sound 56, sd_punchD_2_22
    at_state 80, 23
    at_end

move_ASTEKA_DRV_Y:                      # 2585
    move 0x85021000, 0, 4
      lands_at 59
      events
    at_face 1, 1
    at_sound 59, sd_Down05_16
    at_effect 59, 5, 9
    at_state 80, 23
    at_end

# Also B_BACK_TRICK2 (2616).
move_BACK_TRICK2:                       # 2587
    move 0x85800005, 0x7F, 0x7F
      frames 27, 31, 60
      weapon_motion 2616
      attack 21, 1, 35, 0, 0, 0xA0014, 6
      events
    at_weapon 1, 1, 18
    at_sound 17, sd_punchD_2_22
    at_voice 19, 6
    at_trail 22, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 24, sd_Sonic03_16
    at_sound 53, sd_punchD_2_22
    at_end

# Also B_HOLDING_HAMMER (2617).
move_HOLDING_HAMMER:                    # 2599
    move 0x84800005, 0x7F, 0x7F
      frames 27, 30, 49
      attack 47, 1, 20, 16384, 0, 0xA0006
      weapon_motion 2617
      events
    at_weapon 1, 1, 18
    at_sound 24, sd_kaiten1_22
    at_end

# Also B_RIDE_LP (2618).
move_RIDE_LP:                           # 2606
    move 0x81800005, 0x7F, 0x7F
      frames 12, 15, 24
      attack 46, 0, 12, 16384, 0, 0
      weapon_motion 2618
      events
    at_weapon 1, 1, 18
    at_sound 10, sd_motion4e_44
    at_end

move_G_LEGS_N_EP:                       # 2805
    move 0x87002C00, 0, 0
      frames 10, 118, 118
      throw 47, M_G_LEGS_Y_EP, 0x2000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x20000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_effect 15, 0x11, 9
    at_sound 15, sd_Friction3_16
    at_sound 52, sd_kaiten1_22
    at_flip_mirror 108
    at_state 108, 23
    at_end

# Also DMY_G_LEGS_Y_EP (2884).
move_G_LEGS_Y_EP:                       # 2806
    move 0x87021000, 0, 4
      lands_at 69, -0x8000
      events
    at_face 1, 1
    at_sound 69, sd_Down05_16
    at_effect 69, 5, 9
    at_state 108, 23
    at_end

move_G_TRD_N_EP:                        # 2807
    move 0x87002000, 0, 0
      frames 10, 85, 85
      throw 20, M_G_TRD_Y_EP, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_trail 35, 5, 255, 30, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 46, sd_kaiten1_22
    at_state 57, 23
    at_end

move_G_TRD_Y_EP:                        # 2808
    move 0x8F021800, 0, 4
      lands_at 99, -0x8000
      break_fall 95, 1, 999, 15
      events
    at_face 1, 1
    at_part_effect 53, 1
    at_sound 53, sd_Phit6_16
    at_hurt 53, 20
    at_state 57, 23
    at_wall_hit 75, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 94, 0, M_DMY_TA_DOWN_B, 0
    at_sound 99, sd_Down05_16
    at_effect 99, 5, 9
    at_status 99, 16
    at_end

move_MAR_SY_N:                          # 2811
    move 0x85002000, 0, 0
      frames 10, 192, 192
      throw 25, M_MAR_SY_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_voice 120, 2
    at_hand 100, 1, 1, 115
    at_sound 122, sd_Bigswing2_16
    at_state 132, 23
    at_end

move_MAR_SY_Y:                          # 2812
    move 0x87021800, 0x80, 4
      lands_at 142, -0x8000
      events
    at_face 1, 1
    at_sound 125, sd_Phit6_16
    at_hurt 125, 20
    at_sound 142, sd_Down05_16
    at_effect 142, 9, 9
    at_state 132, 23
    at_end

move_HIZ_HIZ_HAMMER_N:                  # 2384
    move 0x87002800, 0, 0
      frames 10, 140, 140
      throw 10, M_HIZ_HIZ_HAMMER_Y, -0x8000, 20, 24
      answer M_TOMOE_01_SK_Y, 10, 7, 2
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_effect 8, 0x40, 9
    at_sound 8, sd_Sonic03_16
    at_voice 10, 17
    at_sound 22, sd_motion4e_44
    at_sound 34, sd_motion4e_44
    at_sound 40, sd_motion4e_44
    at_sound 51, sd_motion4e_44
    at_effect 58, 0x80, 9
    at_sound 58, sd_Sonic00_11
    at_hand 70, 1, 1, 80
    at_hand 70, 0, 1, 80
    at_trail 80, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 80, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 80, 2
    at_sound 83, sd_kaiten1_22
    at_state 96, 23
    at_sound 102, sd_punchD_2_22
    at_end

move_HIZ_HIZ_HAMMER_Y:                  # 2385
    move 0x87021100, 0, 0x7F
      lands_at 90, -0x8000
      events
    at_face 1, 1
    at_throw_camera 11, 3, 0, 1
    at_sound 24, sd_Khit1_22
    at_part_effect 24, 3
    at_hurt 24, 5
    at_sound 36, sd_Khit1_22
    at_part_effect 36, 3
    at_hurt 36, 5
    at_sound 42, sd_Khit1_22
    at_part_effect 42, 3
    at_hurt 42, 5
    at_sound 53, sd_Khit1_22
    at_part_effect 53, 3
    at_hurt 53, 5
    at_sound 86, sd_Phit6_16
    at_hurt 86, 15
    at_part_effect 86, 3
    at_sound 90, sd_Down05_16
    at_effect 90, 5, 9
    at_state 96, 23
    at_end

move_P_RIDE_N:                          # 2813
    move 0x85002000, 0, 0
      frames 10, 141, 141
      throw 14, M_P_RIDE_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x20000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 35, sd_kaiten1_22
    at_weapon 45, 1, 18
    at_trail 64, 10, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 70, 0
    at_sound 73, sd_kaiten1_22
    at_sound 90, sd_punchD_2_22
    at_state 78, 23
    at_weapon 130, 0, 18
    at_end

move_P_RIDE_Y:                          # 2814
    move 0x87021800, 0, 4
      lands_at 85, -0x8000
      events
    at_face 1, 1
    at_sound 76, sd_Khit1_22
    at_hurt 76, 30
    at_state 78, 23
    at_sound 85, sd_Down05_16
    at_effect 85, 9, 9
    at_status 140, 16
    at_down_time 140, 5
    at_end

move_RAXEL_TORALE_N_EP:                 # 2820
    move 0x85002000, 0, 0
      frames 10, 82, 82
      throw 60, M_RAXEL_TORALE_Y, 0, 0, 10
      answer M_MAL_B_REVV2_N, 30, 15
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_weapon 4, 1, 18
    at_voice 10, 1
    at_trail 26, 10, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 30, sd_kaiten1_22
    at_state 42, 23
    at_weapon 67, 0, 18
    at_end

move_RAXEL_TORALE_Y:                    # 1914
    move 0x87021100, 0, 0x7F
      lands_at 33, -0x8000
      events
    at_face 1, 1
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_sound 33, sd_GuiterFill3_11
    at_part_effect 33, 13
    at_sound 35, sd_Down05_16
    at_effect 35, 5, 9
    at_state 42, 23
    at_end

move_DMY_RAXEL_TORALE_N_EP:             # 2822
    move 0x85002000, 0, 0
      frames 10, 82, 82
      throw 70, M_RAXEL_TORALE_SY_Y, 0, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_weapon 4, 1, 18
    at_voice 10, 1
    at_trail 26, 10, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 30, sd_kaiten1_22
    at_state 42, 23
    at_weapon 67, 0, 18
    at_end

move_RAXEL_TORALE_SY_Y:                 # 2824
    move 0x87021100, 0x80, 0x7F
      lands_at 33, -0x8000
      events
    at_face 1, 1
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_sound 33, sd_GuiterFill3_11
    at_part_effect 33, 13
    at_sound 35, sd_Down05_16
    at_effect 35, 5, 9
    at_state 42, 23
    at_end

move_B_TSUBUSI_N:                       # 2376
    move 0x87002800, 0, 0
      frames 10, 100, 100
      throw 55, M_B_TSUBUSI_Y_EP, -0x8000, 39, 45
      answer M_TOMOE_01_SK_Y, 15, 7, 2
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 7
    at_sound 42, sd_Bigswing2_16
    at_state 88, 23
    at_end

move_B_TSUBUSI_Y_EP:                    # 2823
    move 0x87021100, 0, 0x7F
      lands_at 45, -0x4000
      events
    at_face 1, 1
    at_unused 45, 36
    at_sound 45, sd_Net1e_22
    at_sound 76, sd_Down05_16
    at_effect 76, 5, 9
    at_state 88, 23
    at_end

# Also B_RIDE_B_MK (2438).
move_RIDE_B_MK:                         # 2400
    move 0x84800005, 0x7F, 0x7F
      frames 18, 20, 45
      attack 38, 1, 20, 0, -0x8000, 4
      weapon_motion 2438
      events
    at_weapon 1, 1, 18
    at_sound 15, sd_kaiten1_22
    at_end

# Also B_RIDE_B_MKMK (2439).
move_RIDE_B_MKMK:                       # 2401
    move 0x85800005, 0x7F, 0x7F
      frames 14, 16, 45
      attack 38, 1, 15, 0, -0x8000, 0x20017, 5
      weapon_motion 2439
      events
    at_weapon 1, 1, 18
    at_sound 12, sd_kaiten1_22
    at_end

move_DOWN_LK_EP:                        # 2842
    move 0x84800200, 0, 0
      frames 28, 29, 74
      attack 10, 4, 8, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 13
    at_sound 21, sd_kaiten1_22
    at_no_status 30, 22
    at_turn 50, -0x8000
    at_end

move_DOWN_LKRK_EP:                      # 2841
    move 0x84800000, 0x7F, 0
      frames 32, 33, 67
      attack 9, 4, 5, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 25, 13
    at_status 25, 22
    at_sound 29, sd_kaiten1_22
    at_no_status 34, 22
    at_end

move_DOWN_LKRKMS_EP:                    # 2840
    move 0x8D800000, 0x7F, 0
      frames 45, 50, 74
      attack 21, 4, 10, 32768, 0, 0x20007
      leap -0.5, 0.0, 0.9, 10, 1
      events
    at_voice 20, 14
    at_sound 28, sd_kaiten1_22
    at_trail 30, 5, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 30, 4, 255, 17, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 49, sd_punchD_2_22
    at_turn 50, -0x8000
    at_end

move_SCREW_HEAD2:                       # 2409
    move 0x8D800000, 0x7F, 0
      frames 8, 10, 65
      attack 35, 1, 10, 0, 0, 0x20014, 6
      events
    at_effect 1, 0x80, 9
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_effect 6, 0x40, 9
    at_sound 34, sd_punchD_2_22
    at_end

# Also B_CHA_WALL_N (2582).
move_CHA_WALL_N:                        # 2515
    move 0x87002805, 0x7F, 0x7F
      frames 10, 138, 138
      throw 20, M_CHA_WALL_Y, -0x8000, 9, 20
      weapon_motion 2582
      events
    at_weapon 1, 1, 18
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_wheels 6, 31
    at_wheels 6, 26
    at_voice 6, 16
    at_voice 10, 4
    at_voice 17, 17
    at_no_wheels 17, 31
    at_no_wheels 17, 26
    at_wheels 60, 30
    at_wheels 60, 25
    at_voice 60, 16
    at_effect 70, 0x11, 9
    at_voice 116, 17
    at_no_wheels 116, 30
    at_no_wheels 116, 25
    at_end

move_CHA_WALL_Y:                        # 2516
    move 0x85021000, 0, 4
      lands_at 46
      events
    at_face 1, 1
    at_sound 20, sd_Net1e_22
    at_unused 20, 36
    at_sound 40, sd_bakuten1_22
    at_sound 46, sd_Down05_16
    at_effect 46, 5, 9
    at_hurt 72, 10
    at_part_effect 72, 3
    at_sound 72, sd_Murder_02
    at_hurt 82, 10
    at_sound 82, sd_Murder_01
    at_part_effect 82, 0
    at_hurt 92, 10
    at_sound 92, sd_Murder_02
    at_part_effect 92, 22
    at_end

# Also FURIMAWA_WALK2 (2303), GRACE_COMBO_P3_N (2306), GRACE_COMBO_P3_Y (2307), GRACE_COMBO_P4
# (2308), TAIYO_WIN_03 (2345), B_TSUBUSI_Y (2377), V_ROMERO_02_N (2421), V_ROMERO_02_Y (2422),
# V_ROMERO_KABE_N (2423), V_ROMERO_KABE_Y (2424), B_FURIMAWA_WALK2 (2432), TYOHATU_A (2457),
# BALLADE2 (2514), ISHOKU_FV2AN2 (2549), ISHOKU_FV2ANC (2550), NAGASI (2552), ORA_URI_URI_N
# (2553), ORA_URI_URI_Y (2554), TYOHATU_D (2575), TYOHATU_F (2576), ASTEKA_DRV_N (2584),
# ASTEKA_KIC (2586), G_LEGS_N (2595), G_LEGS_Y (2596), G_TRD_N (2597), G_TRD_Y (2598),
# TOM_FB_04_SK_N (2905), TOM_FB_04_SK_Y (2906).
move_RAXEL_TORALE_N:                    # 1913
    move 0, 0x7F, 0x7F
      stop

# Also B_TURN_RIDE_GRD (2445).
move_TURN_RIDE_GRD:                     # 2420
    move 0x80000000, 0x7F, 0x7F
      weapon_motion 2445
      events
    at_weapon 1, 1, 18
    at_end

move_BOIN_AT_N:                         # 2803
    move 0x85002000, 0, 0
      frames 10, 109, 109
      throw 40, M_BOIN_AT_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_end

move_BOIN_AT_Y:                         # 2804
    move 0x87021800, 0, 4
      lands_at 89, -0x8000
      events
    at_face 1, 1
    at_sound 89, sd_Down05_16
    at_effect 89, 5, 9
    at_end

move_KAKATO_AT_N:                       # 2809
    move 0x85002400, 0, 0
      frames 10, 113, 113
      throw 30, M_KAKATO_AT_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 20, sd_kaiten1_22
    at_trail 50, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 54, sd_kaiten1_22
    at_sound 91, sd_Khit6_22
    at_flip_mirror 100
    at_end

move_KAKATO_AT_Y:                       # 2810
    move 0x87021800, 0, 4
      lands_at 82, -0x8000
      break_fall 72, 1, 999, 25
      events
    at_face 1, 1
    at_sound 57, sd_Khit1_22
    at_hurt 57, 20
    at_part_effect 58, 3
    at_sound 82, sd_Down05_16
    at_effect 82, 5, 9
    at_end

move_GRACE_COMBO_P1:                    # 2304
    move 0x84800400, 0, 0
      frames 23, 26, 66
      attack 14, 2, 12, 0, 0, 0x4020019, 1
      events
    at_sound 20, sd_kaiten1_22
    at_flip_mirror 40
    at_end

move_GRACE_COMBO_P2:                    # 2305
    move 0x8D800400, 0x7F, 0
      frames 30, 33, 100
      attack 14, 0, 15, 0, 0, 1
      events
    at_sound 20, sd_kaiten1_22
    at_sound 27, sd_kaiten1_22
    at_sound 50, sd_punchD_2_22
    at_flip_mirror 50
    at_end

move_GRACE_COMBO_P3:                    # 2381
    move 0x85800400, 0x7F, 0
      frames 56, 61, 79
      attack 14, 1, 0, 32768, 0, 0x20014, 6
      events
    at_trail 40, 5, 255, 20, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 52, sd_kaiten1_22
    at_turn 70, 0x2000
    at_flip_mirror 70
    at_end

# Also CHA_TA_B_00 (2203), GRACE_TA_B_00 (2208), HANY_TA_B_00 (2211), JANE_TA_B_00 (2215),
# MAHLER_TA_B_00 (2221), PICKY_TA_B_00 (2227), RAX_TA_B_00 (2229), SANMAN_TA_B_00 (2234),
# TECHNO_TA_B_00 (2236), TOKIO_TA_B_00 (2238).
move_BAHN_TA_B_00:                      # 2200
    move 0x24100000, 0, 0
      stop

# Also BAHN_TA_F_00 (2201), CHA_TA_F_00 (2204), GRACE_TA_F_00 (2209), HANY_TA_F_00 (2212),
# JANE_TA_F_00 (2216), MAHLER_TA_F_00 (2222), PICKY_TA_F_00 (2228), SANMAN_TA_F_00 (2235),
# TECHNO_TA_F_00 (2237), TOKIO_TA_F_00 (2239).
move_RAX_TA_F_00:                       # 673
    move 0x24000000, 0, 0
      stop

# Also DE_FO_FO_URA_UP (2257), L_POSE_SARAH_VF3 (2551).
move_DE_FO_FO_URA:                      # 2256
    move 0, 0x7F, 0x7F
      stop

move_WIND2SKY_N:                        # 2428
    move 0x8D880200, 0, 0
      frames 90, 92, 152
      attack 20, 4, 30, 32768, 0, 0x20007
      jump 0, 51, 89, 90, 0.8, 0.0, 1.0
      leap -0.5, 0.0, 0.5, 10, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_end

move_WIND2MOON_N:                       # 2427
    move 0x85800000, 0, 0
      frames 10, 147, 147
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_end

move_ORA_N:                             # 2602
    move 0x87002800, 0, 0
      frames 10, 27, 100
      throw 40, M_ORA_Y, -0x8000, 24, 26
      answer M_TOMOE_01_SK_Y, 15, 7, 2
      events
    at_weapon 1, 1, 18
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 2
    at_sound 23, sd_kaiten1_22
    at_state 65, 23
    at_end

move_ORA_Y:                             # 2605
    move 0x87021100, 0, 0x7F
      lands_at 26, -0x8000
      events
    at_face 1, 1
    at_sound 26, sd_GtrHit01_22
    at_unused 28, 36
    at_sound 28, sd_Net1e_22
    at_state 65, 23
    at_sound 75, sd_Down05_16
    at_effect 75, 5, 9
    at_end

move_ORA_SEOI_N:                        # 2603
    move 0x85002C00, 0x7F, 0
      frames 10, 95, 95
      throw 20, M_ORA_SEOI_Y, 0, 1, 2
      events
    at_weapon 1, 1, 18
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 10, 5
    at_sound 45, sd_bakuten1_22
    at_state 52, 23
    at_flip_mirror 53
    at_weapon 88, 0, 18
    at_end

move_ORA_SEOI_Y:                        # 2604
    move 0x85021000, 0x7F, 4
      lands_at 53
      events
    at_face 1, 1
    at_state 52, 23
    at_sound 53, sd_Down05_16
    at_effect 53, 5, 9
    at_end

move_ORA_BAKI_N:                        # 2600
    move 0x87002800, 0x7F, 0
      frames 10, 97, 97
      throw 15, M_ORA_BAKI_Y, -0x8000, 1, 2
      events
    at_weapon 1, 1, 18
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 40, 3
    at_trail 45, 10, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 49, sd_kaiten1_22
    at_state 55, 23
    at_weapon 92, 0, 18
    at_end

move_ORA_BAKI_Y:                        # 2601
    move 0x87021100, 0x7F, 0x7F
      lands_at 55, -0x8000
      events
    at_face 1, 1
    at_sound 52, sd_GuiterFill3_11
    at_part_effect 52, 3
    at_sound 55, sd_Down05_16
    at_effect 55, 5, 9
    at_state 55, 23
    at_end

# Also MOONTWIST_EP (2860).
move_MOONTWIST:                         # 2397
    move 0x8C880100, 0, 0x7F
      frames 43, 49, 79
      attack 41, 3, 30, 0, -0x8000, 0xA0013, 9
      jump 0, 12, 49, 50, 0.1, 0.0, 1.0
      leap -0.5, 0.0, 1.0, 37, 1
      events
    at_voice 8, 3
    at_sound 16, sd_kaiten1_22
    at_turn 40, -0x8000
    at_lie_down 50
    at_sound 50, sd_Down05_16
    at_effect 50, 5, 9
    at_status 50, 16
    at_end

move_SOL_TURN:                          # 2410
    move 0x84000000, 0, 0
      frames 1, 30, 35
      events
    at_sound 15, sd_kaiten1_22
    at_turn 25, -0x8000
    at_end

move_HUMMER_C_N:                        # 2843
    move 0x87002800, 0, 0
      frames 10, 90, 90
      throw 40, M_HUMMER_C_Y, -0x8000, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_hand 14, 1, 1, 20
    at_hand 14, 0, 1, 20
    at_trail 35, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 35, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 40, sd_kaiten1_22
    at_state 70, 23
    at_end

move_HUMMER_C_Y:                        # 2844
    move 0x85001000, 0x80, 0
      frames 10, 100, 100
      lands_at 43
      choice 3, 44, M_TA_DOWN_BETA2
      events
    at_face 1, 1
    at_part_effect 43, 3
    at_sound 43, sd_ArmerBreak01
    at_sound 43, sd_Phit6_16
    at_effect 43, 5, 9
    at_voice 44, 18
    at_state 70, 23
    at_status 90, 24
    at_end

move_HUMMER_D_44_N:                     # 2845
    move 0x87002800, 0, 0
      frames 10, 90, 90
      throw 50, M_HUMMER_D_44_Y, -0x8000, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_hand 14, 1, 1, 20
    at_hand 14, 0, 1, 20
    at_trail 35, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 35, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 40, sd_kaiten1_22
    at_state 70, 23
    at_end

move_HUMMER_D_44_Y:                     # 2846
    move 0x85021000, 0x80, 4
      lands_at 81
      events
    at_face 1, 1
    at_part_effect 43, 3
    at_sound 43, sd_ArmerBreak01
    at_sound 43, sd_Phit6_16
    at_effect 43, 5, 9
    at_state 70, 23
    at_end

move_SYA_NA_DWN_N:                      # 2847
    move 0x85002800, 0, 0
      frames 10, 90, 90
      throw 40, M_SYA_NA_DWN_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 38, sd_motion4e_44
    at_state 75, 23
    at_end

move_SYA_NA_DWN_Y:                      # 2848
    move 0x85021100, 0x80, 0x7F
      lands_at 40
      events
    at_face 1, 1
    at_sound 40, sd_submission01_8
    at_state 75, 23
    at_sound 88, sd_Down05_16
    at_effect 88, 5, 9
    at_end

move_SYA_NA_N:                          # 2849
    move 0x85002800, 0, 0
      frames 10, 80, 80
      throw 40, M_SYA_NA_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 38, sd_motion4e_44
    at_state 70, 23
    at_end

move_SYA_NA_Y:                          # 2850
    move 0x85001000, 0x80, 0
      frames 10, 90, 90
      lands_at 40
      events
    at_face 1, 1
    at_sound 40, sd_submission01_8
    at_state 70, 23
    at_status 80, 24
    at_end

move_SPIDER:                            # 2411
    move 0x8C000000, 0, 0
      frames 10, 65, 115
      events
    at_hand 10, 1, 2, 30
    at_hand 10, 0, 2, 30
    at_sound 33, sd_punchD_2_22
    at_sound 45, sd_kaiten1_22
    at_sound 60, sd_Net1e_22
    at_sound 91, sd_Khit6_22
    at_end

move_SPIDER_DIVE:                       # 2412
    move 0x8D880000, 0x7F, 4
      frames 38, 44, 76
      attack 41, 3, 35, 32768, 0, 0xA0013, 9
      jump 0, 13, 43, 44, 0.1, 0.0, 1.0
      leap -0.5, 0.0, 0.5, 30, 1
      events
    at_sound 15, sd_kaiten1_22
    at_voice 17, 3
    at_lie_down 44
    at_status 44, 16
    at_sound 44, sd_Down05_16
    at_effect 44, 5, 9
    at_end

move_SPIDER_MISSILE:                    # 2413
    move 0x8D880100, 0x7F, 0x7F
      frames 24, 35, 76
      attack 38, 3, 35, 32768, 0, 0xA0017, 5
      jump 0, 10, 45, 46, 0.1, 0.0, 1.0
      leap -0.5, 0.0, 0.5, 35, 1
      events
    at_voice 12, 5
    at_sound 19, sd_kaiten1_22
    at_lie_down 46
    at_status 46, 16
    at_sound 46, sd_Down05_16
    at_effect 46, 5, 9
    at_end

# Also B_L_B_JUMP_KICK (2435).
move_L_B_JUMP_KICK:                     # 2388
    move 0x85800005, 0x7F, 0x7F
      frames 39, 41, 62
      attack 14, 3, 25, 0, 0, 0x20001
      weapon_motion 2435
      events
    at_weapon 1, 1, 18
    at_sound 10, sd_kaiten1_22
    at_trail 27, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 36, sd_kaiten1_22
    at_sound 42, sd_charie_ride01
    at_end

# Also B_L_F_JUMP_KICK (2436).
move_L_F_JUMP_KICK:                     # 2389
    move 0x85800005, 0x7F, 0x7F
      frames 39, 41, 62
      attack 14, 3, 25, 0, 0, 0x20001
      weapon_motion 2436
      events
    at_weapon 1, 1, 18
    at_sound 10, sd_kaiten1_22
    at_trail 27, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 36, sd_kaiten1_22
    at_sound 42, sd_charie_ride01
    at_end

# Also B_L_F_JUMP_KICK_EP (2833).
move_L_F_JUMP_KICK_EP:                  # 2832
    move 0x85000005, 0x7F, 0x7F
      weapon_motion 2833
      events
    at_weapon 1, 1, 18
    at_end

# Also B_L_JUMP_KICK (2437).
move_L_JUMP_KICK:                       # 2392
    move 0x80000005, 0x7F, 0x7F
      weapon_motion 2437
      events
    at_weapon 1, 1, 18
    at_end

move_TOU_SENSIPPO:                      # 2503
    move 0x84800400, 0, 0
      frames 27, 29, 48
      attack 6, 1, 35, 0, 0, 0xA0008
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 5, 0
    at_trail 20, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_motion4e_44
    at_flip_mirror 53
    at_end

move_DMY_TOU_SENSIPPO:                  # 2619
    move 0x84800400, 0, 0
      frames 27, 29, 54
      attack 6, 1, 25, 0, 0, 0x20011
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 5, 0
    at_trail 20, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_motion4e_44
    at_flip_mirror 53
    at_end

# Also DMY_TOU_SENSIPPO_UNDER (2620).
move_TOU_SENSIPPO_UNDER:                # 2504
    move 0x9C800000, 0, 0x80
      frames 27, 29, 56
      attack 26, 2, 21, 0, 0, 0x20010
      blow_kind 0x80100000
      events
    at_voice 5, 1
    at_trail 20, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_motion4e_44
    at_end

# Also DMY_TA_EBI_NAGE (2621).
move_TA_EBI_NAGE:                       # 2501
    move 0x87002400, 0, 0
      frames 20, 249, 249
      throw 68, M_TA_EBI_YARARE, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_flip_mirror 40
    at_sound 153, sd_kaiten1_22
    at_state 240, 23
    at_end

# Also DMY_TA_EBI_YARARE (2622), DMY_KU_TA_EBI_YARARE (2774).
move_TA_EBI_YARARE:                     # 2502
    move 0x87021800, 0, 4
      lands_at 160, 0x71C7
      events
    at_face 1, 1
    at_throw_camera 16, 29, 0, 1
    at_sound 160, sd_Down05_16
    at_effect 160, 5, 9
    at_state 240, 23
    at_end

move_S_KERI:                            # 2500
    move 0x85800400, 0, 0
      frames 25, 30, 56
      attack 14, 5, 30, 0, 0, 0x70019, 1
      blow_kind 0x80001000
      events
    at_status 1, 3
    at_sound 19, sd_Sonic03_16
    at_trail 20, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_no_status 31, 3
    at_flip_mirror 50
    at_end

move_DMY_S_KERI:                        # 2623
    move 0x85800400, 0, 0
      frames 25, 30, 56
      attack 14, 5, 20, 0, 0, 0x30019, 1
      blow_kind 0x80001000
      events
    at_status 1, 3
    at_sound 19, sd_Sonic03_16
    at_trail 20, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_no_status 31, 3
    at_flip_mirror 50
    at_end

move_SUI_SUFA_010_01:                   # 2497
    move 0x84800400, 0, 0
      frames 17, 20, 40
      attack 26, 1, 16, 16384, 0, 8
      blow_kind 0x80A00000
      events
    at_trail 10, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_motion4e_44
    at_flip_mirror 31
    at_end

move_DMY_SUI_SUFA_010_01:               # 2624
    move 0x84800400, 0, 0
      frames 17, 20, 40
      attack 26, 1, 16, 32768, 0, 8, 0, 0, 16
      blow_kind 0x80A00000
      events
    at_trail 10, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_motion4e_44
    at_flip_mirror 31
    at_end

move_SUI_SUFA_010_02:                   # 2498
    move 0x85800000, 0x7F, 0
      frames 19, 21, 40
      attack 27, 1, 19, 16384, 0, 8, 0, 0, 0, 30
      blow_kind 0xA00000
      events
    at_trail 15, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_motion4e_44
    at_end

move_DMY_SUI_SUFA_010_02:               # 2625
    move 0x85800000, 0x7F, 0
      frames 19, 21, 40
      attack 27, 1, 19, 32768, 0, 8, 0, 0, 16
      blow_kind 0xA00000
      events
    at_trail 15, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_motion4e_44
    at_end

move_SUI_SUFA_010_03:                   # 2499
    move 0x84800000, 0x7F, 0
      frames 28, 31, 54
      attack 14, 1, 25, 0, 0, 0xA000E
      blow_kind 0x80028000
      events
    at_voice 10, 1
    at_trail 22, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_kaiten1_22
    at_end

move_DMY_SUI_SUFA_010_03:               # 2626
    move 0x84800000, 0x7F, 0
      frames 28, 31, 54
      attack 14, 1, 25, 0, 0, 0x1002000E
      blow_kind 0x80028000
      events
    at_voice 10, 1
    at_trail 22, 5, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 25, sd_kaiten1_22
    at_end

move_SARAH_HIJI_LL_01:                  # 2495
    move 0x84800000, 0, 0
      frames 11, 12, 34
      attack 3, 1, 12, 16384, 0, 0x10011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_DMY_SARAH_HIJI_LL_01:              # 2627
    move 0x84800000, 0, 0
      frames 11, 12, 34
      attack 3, 1, 12, 0, 0, 0x10011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 9, sd_motion4e_44
    at_end

move_PAI_SY_PUKI01:                     # 2492
    move 0x84800000, 0, 0
      frames 19, 21, 46
      attack 30, 2, 12, 16384, 0, 3
      blow_kind 0x80100000
      events
    at_hand 1, 1, 0, 15
    at_hand 1, 0, 0, 15
    at_sound 17, sd_motion4e_44
    at_end

move_DMY_PAI_SY_PUKI01:                 # 2628
    move 0x84800000, 0, 0
      frames 19, 21, 46
      attack 30, 2, 12, 32768, 0, 3
      blow_kind 0x80100000
      events
    at_hand 1, 1, 0, 15
    at_hand 1, 0, 0, 15
    at_sound 17, sd_motion4e_44
    at_end

move_PAI_SY_PUKI02:                     # 2493
    move 0x85800000, 0x7F, 0
      frames 11, 13, 30
      attack 27, 0, 12, 16384, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 7
    at_hand 1, 1, 1, 7
    at_sound 9, sd_motion4e_44
    at_end

move_DMY_PAI_SY_PUKI02:                 # 2629
    move 0x85800000, 0x7F, 0
      frames 11, 13, 30
      attack 27, 0, 12, 32768, 0, 0x4000000, 0, 0, 17
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 7
    at_hand 1, 1, 1, 7
    at_sound 9, sd_motion4e_44
    at_end

move_PAI_SY_PUKI_03:                    # 2494
    move 0x85800000, 0x7F, 0
      frames 16, 21, 44
      attack 5, 1, 25, 0, 0, 0xA0014, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 13
    at_hand 1, 1, 0, 13
    at_trail 10, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 12, 1
    at_sound 13, sd_kaiten1_22
    at_end

move_DMY_PAI_SY_PUKI_03:                # 2630
    move 0x85800000, 0x7F, 0
      frames 16, 21, 44
      attack 5, 1, 25, 0, 0, 0x20014, 6
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 13
    at_hand 1, 1, 0, 13
    at_trail 10, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 12, 1
    at_sound 13, sd_kaiten1_22
    at_end

# Also DMY_LION_DK (2631).
move_LION_DK:                           # 2489
    move 0x94800400, 0x80, 0x80
      frames 19, 21, 46
      attack 10, 5, 12, 16384, 0, 0x4000003
      blow_kind 0x10000
      events
    at_flip_mirror 30
    at_end

move_LION_DKK:                          # 2490
    move 0x94800000, 0x7F, 0x80
      frames 17, 20, 52
      attack 9, 2, 20, 0, 0, 0x70010
      blow_kind 0x80010000
      events
    at_trail 12, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_end

move_DMY_LION_DKK:                      # 2632
    move 0x94800000, 0x7F, 0x80
      frames 17, 20, 52
      attack 9, 2, 20, 0, 0, 0x30010
      blow_kind 0x80010000
      events
    at_trail 12, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_end

# Also DMY_LION_DKKG (2633).
move_LION_DKKG:                         # 2491
    move 0x84800000, 0x7F, 0
      frames 20, 26, 52
      attack 10, 0, 30, 0, -0x4000, 0x402000E
      blow_kind 0x2000
      events
    at_trail 15, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_kaiten1_22
    at_end

move_KAGE_HIJI_ROLL:                    # 2488
    move 0x84800400, 0, 0
      frames 13, 15, 28
      attack 23, 0, 17, 0, 0, 0x80021
      blow_kind 0xA00000
      events
    at_trail 5, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 8, 3
    at_sound 11, sd_motion4e_44
    at_flip_mirror 30
    at_end

move_DMY_KAGE_HIJI_ROLL:                # 2634
    move 0x84800400, 0, 0
      frames 13, 15, 28
      attack 23, 0, 17, 0, 0, 0x80021
      blow_kind 0xA00000
      events
    at_trail 5, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 8, 3
    at_sound 11, sd_motion4e_44
    at_flip_mirror 30
    at_end

# Also DMY_JEF_NISHI_DA_F (2635).
move_JEF_NISHI_DA_F:                    # 2486
    move 0x85800000, 0x7F, 0
      frames 19, 20, 47
      attack 5, 1, 25, 0, 0, 0x20006, 10
      blow_kind 0x80A00000
      events
    at_trail 12, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_motion4e_44
    at_end

move_JEF_NISHI_DA_N:                    # 2487
    move 0x84800000, 0, 0
      frames 21, 22, 46
      attack 6, 1, 25, 0, 0, 0x80008
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_trail 16, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 19, sd_motion4e_44
    at_end

move_DMY_JEF_NISHI_DA_N:                # 2636
    move 0x84800000, 0, 0
      frames 21, 22, 46
      attack 6, 1, 15, 32768, 0, 8, 0, 0, 20
      blow_kind 0xA00000
      events
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_trail 16, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 19, sd_motion4e_44
    at_end

# Also DMY_JEF_INO_3P_NA (2637).
move_JEF_INO_3P_NA:                     # 2484
    move 0x87002000, 0, 0
      frames 10, 140, 140
      throw 20, M_JEF_INO_3P_YA, 0x1555, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 4
    at_voice 40, 4
    at_voice 78, 2
    at_state 90, 23
    at_end

# Also DMY_JEF_INO_3P_YA (2638).
move_JEF_INO_3P_YA:                     # 2485
    move 0x87021900, 0, 0x7F
      lands_at 99, -0x5C72
      events
    at_face 1, 1
    at_sound 18, sd_motion4e_44
    at_hurt 20, 10
    at_sound 20, sd_Khit1_22
    at_sound 21, sd_hit07
    at_sound 38, sd_motion4e_44
    at_hurt 40, 10
    at_sound 40, sd_Khit1_22
    at_sound 41, sd_hit07
    at_sound 78, sd_motion4e_44
    at_hurt 80, 20
    at_sound 80, sd_Phit6_16
    at_sound 81, sd_ArmerBreak01
    at_sound 99, sd_Down05_16
    at_effect 99, 5, 9
    at_end

move_AI_PU_H_CHOP_01:                   # 2461
    move 0x84800000, 0, 0
      frames 15, 18, 44
      attack 26, 1, 20, 16384, 0, 0x40011
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 12
    at_trail 10, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 13, sd_motion4e_44
    at_end

move_DMY_AI_PU_H_CHOP_01:               # 2639
    move 0x84800000, 0, 0
      frames 15, 18, 44
      attack 26, 1, 20, 32768, 0, 0x11, 0, 0, 24
      blow_kind 0x80A00000
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 1, 12
    at_trail 10, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 13, sd_motion4e_44
    at_end

move_AI_PU_H_CHOP_02:                   # 2462
    move 0x85800000, 0x7F, 0
      frames 23, 24, 52
      attack 26, 1, 20, 0, 0, 0xA0008
      blow_kind 0x80084000
      events
    at_hand 1, 1, 1, 12
    at_hand 1, 0, 1, 10
    at_trail 15, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 0
    at_sound 21, sd_motion4e_44
    at_hand 36, 1, 0, 55
    at_hand 36, 0, 0, 55
    at_end

move_DMY_AI_PU_H_CHOP_02:               # 2640
    move 0x85800000, 0x7F, 0
      frames 23, 24, 52
      attack 26, 1, 20, 0, 0, 8
      blow_kind 0x80084000
      events
    at_hand 1, 1, 1, 12
    at_hand 1, 0, 1, 10
    at_trail 15, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_voice 15, 0
    at_sound 21, sd_motion4e_44
    at_hand 36, 1, 0, 55
    at_hand 36, 0, 0, 55
    at_end

move_AK_TA_PUKI_01:                     # 2465
    move 0x84800400, 0, 0
      frames 15, 17, 48
      attack 31, 1, 25, 16384, 0, 0xA
      blow_kind 0x28000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 5, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 5, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 35
    at_end

move_DMY_AK_TA_PUKI_01:                 # 2641
    move 0x84800400, 0, 0
      frames 15, 17, 48
      attack 31, 1, 25, 0, 0, 0xA, 0, 0, 0, 14
      blow_kind 0x28000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 5, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 5, 4, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_flip_mirror 35
    at_end

# Also AK_COMBO00_YA (2464), DMY_AK_COMBO00_NA (2642), DMY_AK_COMBO00_YA (2643).
move_AK_COMBO00_NA:                     # 2463
    move 0x85800000, 0x7F, 0
      events
    at_end

move_AK_TA_PUKI_02:                     # 2466
    move 0x85800000, 0x7F, 0
      frames 19, 20, 40
      attack 26, 1, 20, 16384, 0, 8
      blow_kind 0x80084000
      events
    at_voice 7, 0
    at_trail 12, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_shake 16, 0.1
    at_sound 17, sd_motion4e_44
    at_end

move_DMY_AK_TA_PUKI_02:                 # 2644
    move 0x85800000, 0x7F, 0
      frames 19, 20, 40
      attack 26, 1, 20, 0, 0, 8
      blow_kind 0x80084000
      events
    at_voice 7, 0
    at_trail 12, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_shake 16, 0.1
    at_sound 17, sd_motion4e_44
    at_end

move_BEAT_NUCKLE_00:                    # 82
    move 0x85800000, 0, 0
      frames 15, 17, 44
      attack 26, 1, 24, 0, 0xAAA, 0x90011
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_end

move_DMY_BEAT_NUCKLE_00:                # 2645
    move 0x85800000, 0, 0
      frames 15, 17, 44
      attack 26, 1, 24, 32768, 0xAAA, 0x10011, 0, 0, 26
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_trail 10, 1, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_end

# Also DMY_BEAT_NUCKLE_01 (2646).
move_BEAT_NUCKLE_01:                    # 83
    move 0x85800400, 0x7F, 0
      frames 20, 22, 38
      attack 27, 0, 12, 16384, 0, 0x1002B
      blow_kind 0xA00000
      events
    at_trail 15, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_kaiten1_22
    at_flip_mirror 28
    at_end

# Also DMY_LAU_PPPBUK (2647).
move_LAU_PPPBUK:                        # 515
    move 0x8C800000, 0, 0
      frames 10, 13, 53
      attack 9, 3, 25, 32768, 0, 0x2000A
      blow_kind 0x80000200
      events
    at_hand 1, 0, 0, 25
    at_hand 1, 1, 0, 25
    at_trail 5, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 7, sd_kaiten1_22
    at_effect 9, 0x20003, 9
    at_sound 22, sd_punchD_2_22
    at_sound 28, sd_Khit6_22
    at_hand 33, 0, 1, 47
    at_hand 33, 1, 1, 47
    at_end

# Also DMY_LAU_SYAJO_L (2648).
move_LAU_SYAJO_L:                       # 533
    move 0x84800000, 0, 0
      frames 13, 16, 38
      attack 6, 1, 20, 0, 0, 0x4000A, 1
      blow_kind 0xA00000
      events
    at_status 1, 3
    at_hand 1, 0, 0, 10
    at_hand 1, 1, 1, 10
    at_trail 8, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_no_status 10, 3
    at_sound 11, sd_motion4e_44
    at_end

move_LAU_SYAJOLL_PU:                    # 531
    move 0x84800000, 0, 0
      frames 8, 9, 22
      attack 5, 0, 12, 0, 0, 0x90000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 8
    at_sound 6, sd_motion4e_44
    at_end

move_DMY_LAU_SYAJOLL_PU:                # 2649
    move 0x84800000, 0, 0
      frames 8, 9, 22
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 0, 8
    at_sound 6, sd_motion4e_44
    at_end

# Also DMY_LAU_SYAJO_PU (2650).
move_LAU_SYAJO_PU:                      # 534
    move 0x84800000, 0x7F, 0
      frames 13, 14, 24
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 8
    at_sound 11, sd_motion4e_44
    at_end

# Also DMY_LAU_SYAKA_LL (2651).
move_LAU_SYAKA_LL:                      # 539
    move 0x84800400, 0, 0
      frames 23, 25, 46
      attack 6, 1, 22, 0, 0, 8, 1
      blow_kind 0xA00000
      events
    at_hand 1, 0, 2, 15
    at_hand 1, 1, 1, 10
    at_trail 15, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 20, sd_motion4e_44
    at_hand 30, 0, 1, 40
    at_flip_mirror 40
    at_end

move_ST_PU_05_M_VF3:                    # 766
    move 0x84800400, 0, 0
      frames 11, 13, 35
      attack 4, 1, 40, 0, 0, 0xA0008
      blow_kind 0x84000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_shake 8, 0.04
    at_sound 8, sd_Bigswing1_16
    at_voice 10, 3
    at_flip_mirror 30
    at_end

move_DMY_ST_PU_05_M_VF3:                # 2652
    move 0x84800400, 0, 0
      frames 11, 13, 35
      attack 4, 1, 20, 0, 0, 8
      blow_kind 0x84000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_shake 8, 0.04
    at_sound 8, sd_Bigswing1_16
    at_voice 10, 3
    at_flip_mirror 30
    at_end

move_TA_HIJI_HIZA_00:                   # 920
    move 0x8C800400, 0x7F, 0
      frames 17, 19, 46
      attack 8, 1, 25, 0, 0, 0xA000A, 1
      blow_kind 0xC00
      events
    at_effect 13, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_voice 14, 0
    at_trail 14, 4, 255, 10, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_flip_mirror 40
    at_sound 47, sd_punchD_2_22
    at_end

move_DMY_TA_HIJI_HIZA_00:               # 2653
    move 0x8C800400, 0x7F, 0
      frames 17, 19, 46
      attack 8, 1, 25, 0, 0, 0x2000A, 1
      blow_kind 0xC00
      events
    at_effect 13, 0x10003, 9
    at_sound 14, sd_kaiten1_22
    at_voice 14, 0
    at_trail 14, 4, 255, 10, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_flip_mirror 40
    at_sound 47, sd_punchD_2_22
    at_end

move_HEAD_ATTACK_1_NG:                  # 2469
    move 0x8C880200, 0, 4, 0x20000000
      frames 60, 62, 109
      attack 17, 4, 25, 0, 0, 0x20007
      jump 0, 12, 18, 60, 0.54, 0.0, 1.0
      leap -0.5, 0.0, 0.9, 40, 1
      choice 1, 51, M_HEAD_ATTACK_1_GD
      events
    at_voice 4, 1
    at_sound 12, sd_kaiten1_22
    at_no_status 63, 22
    at_sound 100, sd_Khit6_22
    at_lie_down 105
    at_status 105, 16
    at_end

move_DMY_HEAD_ATTACK_1_NG:              # 2654
    move 0x8C880200, 0, 4
      frames 60, 62, 109
      attack 17, 4, 25, 0, 0, 0x20007
      jump 0, 12, 18, 60, 0.54, 0.0, 1.0
      leap -0.5, 0.0, 0.9, 40, 1
      choice 1, 51, M_DMY_HEAD_ATTACK_1_GD
      events
    at_voice 4, 1
    at_sound 12, sd_kaiten1_22
    at_no_status 63, 22
    at_sound 100, sd_Khit6_22
    at_lie_down 105
    at_status 105, 16
    at_end

move_HEAD_ATTACK_1_GD:                  # 2468
    move 0xAD080200, 0x7F, 0, 0x20000000
      frames 1, 2, 57
      events
    at_status 1, 22
    at_no_state 10, 2
    at_no_status 34, 22
    at_end

move_DMY_HEAD_ATTACK_1_GD:              # 2655
    move 0xAD080200, 0x7F, 0
      frames 1, 2, 57
      events
    at_status 1, 22
    at_no_status 34, 22
    at_end

move_WOLF_SY_RARI:                      # 2506
    move 0x94800000, 0, 0x80
      frames 18, 22, 54
      attack 26, 2, 20, 0, 0, 0x70019, 1
      blow_kind 0x80100000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 0
    at_trail 13, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_kaiten1_22
    at_end

move_DMY_WOLF_SY_RARI:                  # 2656
    move 0x94800000, 0, 0x80
      frames 18, 22, 54
      attack 26, 2, 20, 0, 0, 0x30019, 1
      blow_kind 0x80100000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 0
    at_trail 13, 1, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 15, sd_kaiten1_22
    at_end

move_JACKY_LITE_KI_01:                  # 2470
    move 0x84800000, 0, 0
      frames 9, 11, 24
      attack 9, 1, 8, 16384, 0, 0x10001, 0, 0, 0, 19
      blow_kind 0x80440000
      events
    at_trail 5, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 6, sd_kaiten1_22
    at_end

move_DMY_JACKY_LITE_KI_01:              # 2657
    move 0x84800000, 0, 0
      frames 9, 11, 24
      attack 9, 1, 8, 16384, 0, 0x10001
      blow_kind 0x80440000
      events
    at_trail 5, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 6, sd_kaiten1_22
    at_end

# Also DMY_JACKY_LITE_KI_02 (2658).
move_JACKY_LITE_KI_02:                  # 2471
    move 0x84800000, 0x7F, 0
      frames 15, 17, 30
      attack 9, 1, 12, 16384, 0, 0x10001
      blow_kind 0x80440000
      events
    at_trail 10, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 12, sd_kaiten1_22
    at_end

move_JACKY_LITE_KI_03:                  # 2472
    move 0x84800000, 0x7F, 0
      frames 13, 15, 34
      attack 9, 1, 12, 16384, 0, 0x10001
      blow_kind 0x80440000
      events
    at_trail 8, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 10, sd_kaiten1_22
    at_end

move_DMY_JACKY_LITE_KI_03:              # 2659
    move 0x84800000, 0x7F, 0
      frames 13, 15, 34
      attack 9, 1, 12, 32768, 0, 0x10001, 0, 0, 18
      blow_kind 0x80440000
      events
    at_trail 8, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 10, sd_kaiten1_22
    at_end

# Also DMY_JACKY_LITE_KI_04 (2660).
move_JACKY_LITE_KI_04:                  # 2473
    move 0x84800000, 0x7F, 0
      frames 17, 19, 42
      attack 9, 0, 25, 16384, 0, 0x10001
      blow_kind 0x80440000
      events
    at_trail 12, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 14, sd_kaiten1_22
    at_end

# Also DMY_JACKY_LITE_KI_05 (2661).
move_JACKY_LITE_KI_05:                  # 385
    move 0x84800000, 0x7F, 0
      frames 22, 25, 52
      attack 9, 0, 35, 0, 0, 0xA0021
      choice 1, 23, M_JACKY_LITE_KI_07
      blow_kind 0x80440000
      events
    at_trail 17, 5, 255, 11, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 19, sd_kaiten1_22
    at_end

# Also DMY_JACKY_LITE_KI_07 (2662).
move_JACKY_LITE_KI_07:                  # 386
    move 0x84000000, 0x7F, 0
      frames 1, 1, 80
      events
    at_sound 1, sd_Thunder1_22
    at_sound 49, sd_Thunder2_22
    at_end

# Also DMY_JACKY_RISE_KI_01 (2663).
move_JACKY_RISE_KI_01:                  # 2476
    move 0x84800400, 0, 0
      frames 12, 13, 32
      attack 8, 1, 12, 16384, 0, 0xA
      blow_kind 0xC00
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_trail 6, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 9, sd_kaiten1_22
    at_flip_mirror 20
    at_end

# Also DMY_JACKY_RISE_KI_02 (2664).
move_JACKY_RISE_KI_02:                  # 2477
    move 0x85800400, 0x7F, 0
      frames 6, 8, 38
      attack 10, 1, 8, 16384, 0, 1
      blow_kind 0x440000
      events
    at_trail 1, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 3, sd_kaiten1_22
    at_flip_mirror 37
    at_end

move_JACKY_RISE_KI_03:                  # 2478
    move 0x85800400, 0x7F, 0
      frames 14, 16, 39
      attack 10, 1, 15, 16384, 0, 8
      blow_kind 0x440000
      events
    at_trail 10, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 11, sd_kaiten1_22
    at_flip_mirror 38
    at_end

move_DMY_JACKY_RISE_KI_03:              # 2665
    move 0x85800400, 0x7F, 0
      frames 14, 16, 39
      attack 10, 1, 15, 32768, 0, 8, 0, 0, 16
      blow_kind 0x440000
      events
    at_trail 10, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 11, sd_kaiten1_22
    at_flip_mirror 38
    at_end

# Also DMY_JACKY_RISE_KI_04 (2666).
move_JACKY_RISE_KI_04:                  # 2479
    move 0x85800000, 0x7F, 0
      frames 16, 17, 58
      attack 10, 0, 25, 16384, -0x2000, 0x4000001
      blow_kind 0x440000
      events
    at_trail 10, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 13, sd_kaiten1_22
    at_end

# Also DMY_JACKY_RISE_KI_05 (2667).
move_JACKY_RISE_KI_05:                  # 2480
    move 0x85800400, 0x7F, 0
      frames 19, 21, 50
      attack 9, 0, 30, 0, 0x2000, 0xA0021
      blow_kind 0x80440000
      choice 1, 22, M_JACKY_RISE_KI_07
      events
    at_trail 13, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_kaiten1_22
    at_flip_mirror 30
    at_end

# Also DMY_JACKY_RISE_KI_05_UNDER (2668).
move_JACKY_RISE_KI_05_UNDER:            # 2481
    move 0x85800000, 0x7F, 0x7F
      frames 20, 21, 50
      attack 14, 2, 20, 0, 0, 0x20019, 1
      blow_kind 0x80010000
      choice 1, 22, M_JACKY_RISE_KI_07_UNDER
      events
    at_trail 14, 5, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 17, sd_kaiten1_22
    at_end

# Also DMY_JACKY_RISE_KI_07 (2669).
move_JACKY_RISE_KI_07:                  # 2482
    move 0x85000000, 0x7F, 0
      frames 1, 2, 105
      events
    at_sound 1, sd_Thunder1_22
    at_sound 49, sd_Thunder2_22
    at_end

# Also DMY_JACKY_RISE_KI_07_UNDER (2670).
move_JACKY_RISE_KI_07_UNDER:            # 2483
    move 0x85000000, 0x7F, 0
      frames 1, 2, 105
      stop

move_JACKY_PU_01_VF3:                   # 387
    move 0x84800000, 0, 0
      frames 10, 12, 22
      attack 5, 0, 12, 16384, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_DMY_JACKY_PU_01_VF3:               # 2671
    move 0x84800000, 0, 0
      frames 10, 12, 22
      attack 5, 0, 12, 0, 0, 0x10000
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 8, sd_motion4e_44
    at_end

move_JACKY_PU_03_VF3:                   # 2475
    move 0x85800000, 0x7F, 0
      frames 8, 10, 26
      attack 6, 0, 12, 16384, 0, 0x4000000
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_DMY_JACKY_PU_03_VF3:               # 2672
    move 0x85800000, 0x7F, 0
      frames 8, 10, 26
      attack 6, 0, 12, 0, 0, 0x4000000, 0, 0, 0, 11
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 6, sd_motion4e_44
    at_end

move_JACKY_PP_HIJI:                     # 2474
    move 0x84800000, 0x7F, 0
      frames 12, 14, 34
      attack 3, 1, 19, 16384, 0, 0x10011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

move_DMY_JACKY_PP_HIJI:                 # 2673
    move 0x84800000, 0x7F, 0
      frames 12, 14, 34
      attack 3, 1, 19, 0, 0, 0x10011
      blow_kind 0x80084000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_sound 10, sd_motion4e_44
    at_end

# Also DMY_HIZAGERI3_N_WA (2674).
move_HIZAGERI3_N_WA:                    # 346
    move 0x85002000, 0, 0
      frames 20, 131, 131
      throw 30, M_HIZAGERI3_VF2_Y_WA, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_effect 22, 0x10003, 9
    at_sound 23, sd_kaiten1_22
    at_effect 26, 0, 9
    at_effect 39, 0x10003, 9
    at_sound 41, sd_kaiten1_22
    at_effect 43, 0, 9
    at_effect 65, 0x10003, 9
    at_sound 67, sd_kaiten1_22
    at_effect 75, 0, 9
    at_state 78, 23
    at_end

# Also DMY_HIZAGERI3_VF2_Y_WA (2675).
move_HIZAGERI3_VF2_Y_WA:                # 347
    move 0x87021800, 0x80, 4
      lands_at 96, -0x8000
      events
    at_face 1, 1
    at_throw_camera 16, 28, 0, 1
    at_hurt 26, 10
    at_part_effect 26, 3
    at_sound 26, sd_Khit1_22
    at_sound 28, sd_ArmerBreak01
    at_hurt 44, 10
    at_part_effect 44, 3
    at_sound 44, sd_Khit1_22
    at_sound 46, sd_ArmerBreak01
    at_hurt 70, 20
    at_part_effect 70, 3
    at_sound 70, sd_Ax16
    at_sound 72, sd_submission01_8
    at_sound 72, sd_hit07
    at_state 78, 23
    at_sound 96, sd_Down05_16
    at_effect 96, 5, 9
    at_end

# Also DMY_TOU_TFK_212_01 (2676).
move_TOU_TFK_212_01:                    # 1110
    move 0x84800000, 0, 0x7F
      frames 16, 18, 65535
      attack 9, 2, 14, 32768, 0x2000, 0x10003
      next_move M_TOU_TFK_212_02
      blow_kind 0x80010000
      events
    at_hand 1, 0, 0, 5
    at_voice 9, 1
    at_effect 13, 0x20003, 9
    at_sound 13, sd_kaiten1_22
    at_end

# Also DMY_TOU_TFK_212_02 (2677).
move_TOU_TFK_212_02:                    # 1111
    move 0x94800000, 0x7F, 0x80
      frames 2, 6, 48
      attack 15, 2, 15, 32768, 0x2000, 0x30003
      blow_kind 0x10000
      events
    at_sound 1, sd_kaiten1_22
    at_effect 1, 0x10003, 9
    at_hand 22, 0, 1, 32
    at_end

move_LAU_D_HAND:                        # 504
    move 0x84800000, 0, 0
      frames 16, 18, 48
      attack 13, 1, 35, 0, 0, 0xA000F, 5, 0, 30
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 11, 2
    at_sound 14, sd_motion4e_44
    at_end

move_DMY_LAU_D_HAND:                    # 2678
    move 0x84800000, 0, 0
      frames 16, 18, 48
      attack 13, 1, 25, 0, 0, 0x2000F, 5
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 11, 2
    at_sound 14, sd_motion4e_44
    at_end

move_AK_WHAND:                          # 2467
    move 0x84800008, 0, 0
      frames 20, 22, 49
      attack 40, 1, 40, 0, -0x31C7, 0xA001C, 11, 21
      events
    at_hand 1, 1, 1, 18
    at_hand 1, 0, 1, 18
    at_voice 15, 0
    at_sound 17, sd_Bigswing1_16
    at_shake 20, 0.1
    at_end

move_DMY_AK_WHAND:                      # 2679
    move 0x84800008, 0, 0
      frames 20, 22, 49
      attack 40, 1, 30, 0, -0x31C7, 0x2001C, 11, 21
      events
    at_hand 1, 1, 1, 18
    at_hand 1, 0, 1, 18
    at_voice 15, 0
    at_sound 17, sd_Bigswing1_16
    at_shake 20, 0.1
    at_end

# Also DMY_TOU_TP_502_03_VF3 (2680).
move_TOU_TP_502_03_VF3:                 # 2505
    move 0x85800400, 0, 0
      frames 12, 16, 48
      attack 6, 1, 30, 0, 0, 0x20014, 6
      blow_kind 0xA00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 5, 3
    at_trail 7, 0, 255, 15, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 10, sd_motion4e_44
    at_flip_mirror 30
    at_end

move_TOU_TP_351_01:                     # 1114
    move 0x94800400, 0x80, 0x80
      frames 18, 20, 46
      attack 10, 5, 12, 16384, 0, 0x4000003
      blow_kind 0x10000
      events
    at_trail 14, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_kaiten1_22
    at_flip_mirror 30
    at_end

move_DMY_TOU_TP_351_01:                 # 2681
    move 0x94800400, 0x80, 0x80
      frames 18, 20, 46
      attack 10, 5, 12, 32768, 0, 0x4000003, 0, 0, 12
      blow_kind 0x10000
      events
    at_trail 14, 4, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 16, sd_kaiten1_22
    at_flip_mirror 30
    at_end

# Also DMY_SARA_FACNEK_MISS (2682).
move_SARA_FACNEK_MISS:                  # 2513
    move 0x84800000, 0, 0
      frames 25, 28, 61
      attack 40, 8, 0, 32768, 0, 0x10000
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_sound 22, sd_kaiten1_22
    at_sound 34, sd_punchD_2_22
    at_end

# Also DMY_SARA_FACNEK_NA (2683).
move_SARA_FACNEK_NA:                    # 714
    move 0x87002400, 0x7F, 0
      frames 10, 120, 120
      throw 60, M_SARA_FACNEK_YA, -0x38E3, 0, 10
      events
    at_voice 1, 5
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_hand 6, 1, 0, 15
    at_sound 6, sd_kaiten1_22
    at_trail 7, 4, 255, 35, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 7, 5, 255, 35, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_state 80, 23
    at_flip_mirror 110
    at_end

# Also DMY_SARA_FACNEK_YA (2684).
move_SARA_FACNEK_YA:                    # 715
    move 0x87021900, 0, 0x7F
      lands_at 49, -0x31C7
      events
    at_face 1, 1
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_sound 49, sd_Down05_16
    at_effect 49, 5, 9
    at_state 80, 23
    at_end

# Also GAS_GAT_HIJI_M4 (2518), GAS_GRA_BINTA_M2 (2519), GAS_GRA_BINTA_M4 (2520), GAS_GU_BINTA_M2
# (2521), GAS_GU_BINTA_M4 (2522), GAS_GU_HIP_M2 (2523), GAS_GU_HIP_M4 (2524), GAS_GU_HIZA_M2
# (2525), GAS_GU_HIZA_M4 (2526), GAS_GU_MDKI_M2 (2527), GAS_GU_MDKI_M4 (2528), GAS_GU_SKICK_M2
# (2529), GAS_GU_SKICK_M4 (2530), GAS_GU_STRAIGHT_M2 (2531), GAS_GU_STRAIGHT_M4 (2532),
# GAS_GU_UPPER_M2 (2533), GAS_GU_UPPER_M4 (2534), GAS_SUSO_KI_M2 (2535), GAS_SUSO_KI_M4 (2536),
# GAT_GRA_BINTA_M2 (2537), GAT_GRA_BINTA_M4 (2538), GAT_SUSO_KI_M2 (2539), GAT_SUSO_KI_M4 (2540),
# GA_RABBIT_KNEE_M2 (2541), GA_RABBIT_KNEE_M4 (2542), GA_RABBIT_KNEE_R_M2 (2543),
# GA_RABBIT_KNEE_R_M4 (2544), TA_GAT_HIJI_M2 (2559), TA_GAT_HIJI_M4 (2560), TA_GU_HIJI_M2 (2561),
# TA_GU_HIJI_M4 (2562), TA_GU_HIP_M2 (2563), TA_GU_HIP_M4 (2564), TA_GU_HIZA_M2 (2565),
# TA_GU_HIZA_M4 (2566), TA_GU_MDKI_M2 (2567), TA_GU_MDKI_M4 (2568), TA_GU_STRAIGHT_M2 (2569),
# TA_GU_STRAIGHT_M4 (2570), TA_GU_UPPER_M2 (2571), TA_GU_UPPER_M4 (2572).
move_GAS_GAT_HIJI_M2:                   # 2517
    move 0, 0x7F, 0x7F
      stop

move_DEMO_TOKIO:                        # 2594
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 1, 0
    at_face 180, 3
    at_end

move_DEMO_BAHN:                         # 2589
    move 0x400000, 0x7F, 0x7F, 0x8000000
      stop

# Also DEMO_HONEY_EP (2979).
move_DEMO_HONEY:                        # 2591
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 4, 10
    at_face 1, 0
    at_hand 270, 1, 1, 290
    at_hand 290, 0, 0, 300
    at_hand 290, 1, 0, 300
    at_end

move_DEMO_BM:                           # 2590
    move 0x400000, 0x7F, 0x7F, 0x8000000
      stop

# Also DEMO_PICKY_EP (2902).
move_DEMO_PICKY:                        # 2593
    move 0x400000, 0x7F, 0x7F, 0x8000000
      weapon_motion 2836
      events
    at_weapon 1, 1, 18
    at_face 1, 3
    at_end

move_DEMO_CHARY:                        # 2825
    move 0x400000, 0x7F, 0x7F
      weapon_motion 2834
      events
    at_weapon 1, 1, 18
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 1, 0
    at_face 150, 3
    at_end

move_DEMO_RAX:                          # 2829
    move 0x400000, 0x7F, 0x7F
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 0
    at_face 270, 3
    at_end

move_DEMO_JANE:                         # 2827
    move 0x400000, 0x7F, 0x7F
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 1, 0
    at_face 70, 4
    at_hand 70, 0, 2, 132
    at_face 140, 0
    at_hand 132, 0, 1, 170
    at_hand 170, 0, 0, 180
    at_hand 170, 1, 0, 180
    at_end

move_DEMO_GRACE:                        # 2826
    move 0x400000, 0x7F, 0x7F
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 1, 0
    at_end

move_DEMO_TECHNO:                       # 2831
    move 0x400000, 0x7F, 0x7F
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 1, 3
    at_end

move_DEMO_SANMAN:                       # 2830
    move 0x400000, 0x7F, 0x7F
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_face 1, 0
    at_face 130, 3
    at_end

# Also DEMO_MAHLER (2828), DEMO_CHARY_B (2834), DEMO_HONEY_B (2835), DEMO_PICKY_B (2836),
# DEMO_RAX_B (2837), DEMO_SANMAN_B (2838), DEMO_TECHNO_B (2839).
move_DEMO_KARN:                         # 2592
    move 0x400000, 0x7F, 0x7F
      stop

# Also DEMO_HELI_A_02 (2799), DEMO_HELI_A_03 (2800), HAN1_HEL (3000), HAN2_HEL (3001),
# ST_ACC_HAR_POSI (3002), ST_ACC_HAR_POSI2 (3003).
move_DEMO_HELI_A_01:                    # 2798
    move 0, 0x7F, 0x7F
      stop

move_J_HIN_N:                           # 2856
    move 0x85002400, 0, 0
      frames 10, 138, 138
      throw 45, M_J_HIN_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 0
    at_voice 30, 3
    at_hand 75, 0, 1, 90
    at_trail 92, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 97, sd_kaiten1_22
    at_flip_mirror 112
    at_state 112, 23
    at_end

# Also DMY_J_HIN_Y (2886).
move_J_HIN_Y:                           # 2857
    move 0x85021800, 0, 4
      lands_at 103
      events
    at_face 1, 1
    at_sound 100, sd_Phit6_16
    at_sound 103, sd_Down05_16
    at_effect 103, 5, 9
    at_state 112, 23
    at_end

move_J_URA_N:                           # 2858
    move 0x85002000, 0, 0
      frames 10, 153, 153
      throw 45, M_J_URA_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x80000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 24, sd_motion4e_44
    at_sound 70, sd_kaiten1_22
    at_state 125, 23
    at_end

# Also DMY_J_URA_Y (2888).
move_J_URA_Y:                           # 2859
    move 0x87021800, 0, 4
      lands_at 94, -0x4000
      events
    at_face 1, 1
    at_sound 94, sd_Down05_16
    at_effect 94, 5, 9
    at_state 125, 23
    at_end

move_NAGASI_EN:                         # 2897
    move 0x85000000, 0x7F, 0x7F
      frames 1, 1, 53
      events
    at_weapon 1, 1, 18
    at_weapon 44, 0, 18
    at_end

move_BALLADE3:                          # 2864
    move 0x80000000, 0, 0
      frames 1, 56, 294
      events
    at_hand 1, 1, 4, 10
    at_hand 1, 0, 2, 10
    at_weapon 12, 1, 18
    at_voice 110, 14
    at_recover 110, 5
    at_recover 130, 5
    at_recover 150, 5
    at_recover 170, 10
    at_recover 190, 10
    at_recover 210, 15
    at_recover 230, 15
    at_recover 250, 15
    at_recover 270, 15
    at_recover 280, 15
    at_weapon 284, 0, 18
    at_end

move_HINGIS4_EP:                        # 2871
    move 0x84800000, 0, 0
      frames 26, 29, 66
      attack 5, 1, 33, 0, 0, 0xA0018, 5
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 4, 1, 18
    at_voice 20, 3
    at_trail 20, 10, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 23, sd_kaiten1_22
    at_weapon 65, 0, 18
    at_end

move_GUITAR_UPPER_EP:                   # 2870
    move 0x84800000, 0, 0
      frames 26, 29, 70
      attack 5, 1, 30, 0, 0, 0xA0014, 6, 0, 27
      blow_kind 0x80A00000
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_weapon 8, 1, 18
    at_trail 13, 10, 255, 24, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 20, 2
    at_sound 23, sd_kaiten1_22
    at_weapon 48, 0, 18
    at_end

move_GRACE_TA_KAMAE_01_EP:              # 2869
    move 0x400000, 0, 0
      next_move 0x7FFF
      events
    at_face 1, 0
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_end

move_SAN_HASAMI_N:                      # 2900
    move 0x85002000, 0, 0
      frames 10, 9999, 9999
      throw 40, M_SAN_HASAMI_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 2
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_state 9999, 23
    at_end

move_SAN_HASAMI_Y:                      # 2901
    move 0x85021800, 0, 4
      lands_at 9999
      events
    at_face 1, 1
    at_sound 9999, sd_Down05_16
    at_effect 9999, 5, 9
    at_state 9999, 23
    at_end

move_BM_OPEN_DATUI:                     # 2965
    move 0x80000000, 0x7F, 0, 0x8000001
      next_move 0x7FFE
      events
    at_face 1, 1
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 1, 10
    at_voice 45, 1
    at_face 46, 3
    at_sound 47, sd_kaiten1_22
    at_hand 48, 0, 0, 52
    at_hand 48, 1, 0, 52
    at_sound 50, sd_Armer1e_22
    at_sound 50, sd_Armer3e_22
    at_sound 50, sd_Armer4e_22
    at_state 50, 6
    at_unused 50, 38
    at_hand 60, 0, 1, 70
    at_hand 60, 1, 1, 70
    at_end

move_TYOHATU_A_EP:                      # 2911
    move 0x80800000, 0, 0, 0x8000000
      frames 65, 66, 110
      attack 6, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 2, 10
    at_voice 70, 16
    at_hand 90, 0, 1, 100
    at_end

move_TYOHATU_B:                         # 2458
    move 0x80800000, 0, 0
      frames 43, 44, 110
      attack 5, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_hand 35, 0, 2, 44
    at_voice 36, 11
    at_hand 80, 0, 1, 100
    at_end

move_TYOHATU_C:                         # 2613
    move 0x84800400, 0, 0
      frames 59, 60, 110
      attack 6, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_hand 40, 0, 2, 60
    at_voice 63, 17
    at_hand 80, 0, 1, 100
    at_flip_mirror 80
    at_end

move_TYOHATU_E:                         # 2862
    move 0x80800000, 0, 0
      frames 60, 61, 110
      attack 13, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_hand 40, 1, 2, 65
    at_hand 40, 0, 2, 65
    at_end

move_TYOHATU_F_EP:                      # 2971
    move 0x80800400, 0, 0
      frames 67, 68, 110
      attack 13, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 42, 17
    at_flip_mirror 70
    at_end

move_TYOHATU_G:                         # 2577
    move 0x80800000, 0, 0
      frames 52, 53, 110
      attack 5, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 42, 8
    at_end

move_TYOHATU_H:                         # 2863
    move 0x80800000, 0, 0
      frames 40, 41, 110
      attack 6, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 35, 6
    at_voice 65, 17
    at_end

move_TYOHATU_I:                         # 2614
    move 0x80800000, 0, 0
      frames 63, 64, 110
      attack 35, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 30, 16
    at_end

move_TYOHATU_J:                         # 2615
    move 0x80800000, 0, 0
      frames 33, 34, 110
      attack 13, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 25, 8
    at_sound 30, sd_Bike22
    at_end

move_TYOHATU_K:                         # 2912
    move 0x80800000, 0, 0
      frames 39, 40, 110
      attack 6, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_sound 30, sd_motion4e_44
    at_voice 30, 16
    at_sound 70, sd_motion4e_44
    at_end

move_TYOHATU_L:                         # 2913
    move 0x80800000, 0, 0, 0x8000000
      frames 65, 66, 110
      attack 6, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_hand 40, 0, 2, 60
    at_voice 45, 8
    at_hand 80, 0, 2, 100
    at_end

move_JANE_POSE1:                        # 2872
    move 0x80800000, 0, 0
      frames 60, 61, 110
      attack 3, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 2, 10
    at_sound 60, sd_Loading00_11
    at_end

move_JANE_POSE2:                        # 2982
    move 0x80800000, 0, 0
      frames 60, 61, 110
      attack 4, 0, 1, 0, 0, 0
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_sound 60, sd_Loading00_11
    at_end

move_TYOHATU_M:                         # 2961
    move 0x84800000, 0, 0
      frames 56, 57, 110
      attack 9, 0, 1, 0, 0, 0
      events
    at_hand 1, 1, 1, 10
    at_hand 1, 0, 1, 10
    at_voice 20, 12
    at_sound 60, sd_kaiten1_22
    at_sound 63, sd_Khit6_22
    at_end

# Also DMY_ATAMA_BM_Y (2692), DMY_ATTA_GU_N (2693), DMY_ATTA_GU_Y2 (2694), DMY_BAN_FURI_N (2697),
# DMY_BAN_FURI_Y2 (2698), DMY_BUTUKE_N (2709), DMY_BUTUKE_Y (2710), DMY_EBI_N (2719), DMY_EBI_Y
# (2720), DMY_HANAGE_N (2725), DMY_HANAGE_Y2 (2726), DMY_J_BRAIN_N (2735), DMY_J_BRAIN_Y (2736),
# DMY_PACHIKI_N (2747), DMY_PACHIKI_Y (2748), DMY_PNUT_CRASH_N (2749), DMY_PNUT_CRASH_Y (2750),
# DMY_SEXY_BRONCO_SP_NA (2761), DMY_SEXY_BRONCO_SP_YA (2762), DMY_TAIOTOSHI_N (2771),
# DMY_TAIOTOSHI_Y (2772), DMY_TA_NG_IP_N (2775), DMY_TA_NG_IP_Y (2776), DMY_TENAG_N (2777),
# DMY_TENAG_Y (2778), DMY_TKO_FURI_N (2779), DMY_TKO_FURI_Y (2780), DMY_TSST_N (2783), DMY_TSST_Y
# (2784), DMY_URANAGE_N (2787), DMY_URANAGE_Y (2788).
move_DMY_ATAMA_BM_N:                    # 2691
    move 0, 0x7F, 0x7F
      stop

move_DMY_KU_BA_02_N:                    # 2877
    move 0x87002800, 0, 0
      frames 20, 109, 109
      throw 20, M_DMY_KU_BA_02_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 40, 23
    at_end

move_DMY_KU_BA_02_Y:                    # 2878
    move 0x8D021000, 0, 4
      lands_at 68
      break_fall 64, 1, 999, 15
      events
    at_hurt 33, 20
    at_sound 33, sd_ArmerBreak01
    at_sound 33, sd_Newhit_01
    at_state 33, 23
    at_wall_hit 34, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 59, 0, M_DMY_TA_DOWN_B, 0
    at_sound 68, sd_Down05_16
    at_effect 68, 5, 9
    at_end

move_DMY_KU_TSST_N:                     # 2879
    move 0x85002000, 0, 0
      frames 20, 64, 64
      throw 30, M_DMY_KU_TSST_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_hand 40, 0, 1, 62
    at_hand 40, 1, 1, 62
    at_end

move_DMY_DAIDEN_N:                      # 2713
    move 0x84002400, 0, 0
      frames 10, 96, 96
      throw 15, M_DMY_DAIDEN_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 1, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_hand 30, 0, 1, 40
    at_hand 30, 1, 1, 40
    at_flip_mirror 50
    at_state 60, 23
    at_end

move_DMY_DAIDEN_Y:                      # 2714
    move 0x8F021800, 0, 4
      lands_at 105, -0x8000
      break_fall 98, 1, 999, 10
      events
    at_face 1, 1
    at_sound 17, sd_kaiten1_22
    at_hurt 23, 10
    at_sound 23, sd_ArmerBreak01
    at_part_effect 23, 1
    at_sound 49, sd_Bigswing1_16
    at_hurt 53, 15
    at_sound 53, sd_hit07
    at_sound 53, sd_Khit1_22
    at_part_effect 53, 1
    at_wall_hit 56, 1, M_DMY_TA_DOWN_B, 15
    at_state 60, 23
    at_wall_hit 86, 0, M_DMY_TA_DOWN_B, 0
    at_effect 105, 5, 9
    at_sound 105, sd_Down05_16
    at_end

move_DMY_SINKU_NAGE:                    # 2763
    move 0x87002000, 0, 0
      frames 10, 95, 95
      throw 35, M_DMY_SINKU_YARARE, 0x2000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 48, 23
    at_end

move_DMY_G_TRD_N_EP:                    # 2881
    move 0x87002000, 0, 0
      frames 10, 85, 85
      throw 15, M_DMY_G_TRD_Y_EP, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_trail 35, 5, 255, 25, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 46, sd_kaiten1_22
    at_state 57, 23
    at_end

move_DMY_G_TRD_Y_EP:                    # 2882
    move 0x8F021800, 0, 4
      lands_at 99, -0x8000
      break_fall 95, 1, 999, 10
      events
    at_face 1, 1
    at_part_effect 53, 1
    at_sound 53, sd_Phit6_16
    at_hurt 53, 20
    at_state 57, 23
    at_wall_hit 75, 1, M_DMY_TA_DOWN_B, 20
    at_wall_hit 94, 0, M_DMY_TA_DOWN_B, 0
    at_sound 99, sd_Down05_16
    at_effect 99, 5, 9
    at_end

move_DMY_G_LEGS_N_EP:                   # 2883
    move 0x87002C00, 0, 0
      frames 10, 118, 118
      throw 37, M_DMY_G_LEGS_Y_EP, 0x2000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_effect 15, 0x11, 9
    at_sound 15, sd_Friction3_16
    at_sound 52, sd_kaiten1_22
    at_flip_mirror 108
    at_state 108, 23
    at_end

move_DMY_SUKUI_N:                       # 2765
    move 0x85002000, 0, 0
      frames 10, 74, 74
      throw 25, M_DMY_SUKUI_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 33, sd_motion4e_44
    at_state 40, 23
    at_hand 70, 0, 1, 92
    at_hand 70, 1, 1, 92
    at_end

move_DMY_SUKUI_Y:                       # 2766
    move 0x87021800, 0, 4
      lands_at 60, -0x8000
      break_fall 56, 1, 999, 20
      events
    at_face 1, 1
    at_state 40, 23
    at_wall_hit 40, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 60, 0, M_DMY_TA_DOWN_B, 0
    at_sound 60, sd_Down05_16
    at_effect 60, 5, 9
    at_end

move_DMY_ARM_BREAK_N:                   # 2687
    move 0x86002000, 0, 0
      frames 10, 131, 131
      throw 40, M_DMY_ARM_BREAK_Y, 0x51C7, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 4
    at_state 90, 23
    at_hand 120, 0, 1, 131
    at_hand 120, 1, 1, 131
    at_end

move_DMY_HIZAKERI_NN:                   # 2727
    move 0x85002000, 0, 0
      frames 10, 41, 70
      throw 20, M_DMY_HIZAKERI_NY, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_voice 10, 5
    at_sound 32, sd_motion4e_44
    at_end

move_DMY_FUS_JU_N:                      # 2723
    move 0x8C082000, 0x7F, 0
      frames 10, 125, 126
      throw 45, M_DMY_FUS_JU_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_effect 3, 0x30003, 9
    at_voice 10, 4
    at_throw_camera 16, 9, 0, 1
    at_effect 39, 0, 9
    at_sound 62, sd_Khit6_22
    at_state 130, 23
    at_hand 113, 1, 1, 125
    at_hand 113, 0, 1, 125
    at_end

move_DMY_J_HIN_N:                       # 2885
    move 0x85002400, 0, 0
      frames 10, 138, 138
      throw 35, M_DMY_J_HIN_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 0
    at_voice 30, 3
    at_hand 75, 0, 1, 90
    at_trail 92, 0, 255, 12, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 97, sd_kaiten1_22
    at_flip_mirror 112
    at_state 112, 23
    at_end

move_DMY_YOKOHIZA_N:                    # 2795
    move 0x87002000, 0, 0
      frames 10, 140, 140
      throw 20, M_DMY_YOKOHIZA_Y, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_state 87, 23
    at_hand 100, 1, 1, 116
    at_hand 100, 0, 1, 116
    at_end

move_DMY_YOKOHIZA_Y:                    # 2796
    move 0x87021900, 0, 0x7F
      lands_at 126, 0x4000
      break_fall 122, 1, 999, 15
      events
    at_face 1, 1
    at_sound 76, sd_Bigswing1_16
    at_part_effect 80, 1
    at_sound 80, sd_Khit1_22
    at_hurt 80, 15
    at_state 87, 23
    at_wall_hit 95, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 113, 0, M_DMY_TA_DOWN_B, 0
    at_sound 126, sd_Down05_16
    at_effect 126, 5, 9
    at_end

move_DMY_ARM_DRIVE_N:                   # 2689
    move 0x85002400, 0, 0
      frames 10, 98, 98
      throw 35, M_DMY_ARM_DRIVE_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 30, sd_bakuten1_22
    at_sound 56, sd_punchD_2_22
    at_sound 62, sd_bakuten1_22
    at_state 66, 23
    at_flip_mirror 80
    at_hand 80, 1, 1, 96
    at_hand 80, 0, 1, 96
    at_end

move_DMY_TOMOENA_N:                     # 2781
    move 0x87002000, 0, 0
      frames 10, 74, 74
      throw 40, M_DMY_TOMOENA_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 14
    at_hand 1, 1, 2, 14
    at_voice 10, 5
    at_hand 30, 0, 1, 44
    at_hand 30, 1, 1, 44
    at_state 41, 23
    at_end

move_DMY_TOMOENA_Y:                     # 2782
    move 0x87021800, 0, 4
      lands_at 59, -0x8000
      break_fall 55, 1, 999, 35
      events
    at_face 1, 1
    at_sound 37, sd_kaiten1_22
    at_state 41, 23
    at_wall_hit 41, 1, M_DMY_TA_DOWN_B, 45
    at_wall_hit 56, 0, M_DMY_TA_DOWN_B, 0
    at_sound 59, sd_Down05_16
    at_effect 59, 5, 9
    at_end

move_DMY_BUNNAGE_N:                     # 2707
    move 0x87002000, 0, 0
      frames 10, 92, 92
      throw 40, M_DMY_BUNNAGE_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 40, sd_kaiten1_22
    at_state 50, 23
    at_end

move_DMY_JUDO_OG_NA:                    # 2733
    move 0x87002000, 0, 0
      frames 20, 99, 99
      throw 35, M_DMY_JUDO_OG_YA, 0x444, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 0, 10
    at_hand 1, 0, 0, 10
    at_sound 10, sd_kaiten1_22
    at_voice 10, 13
    at_effect 24, 0x20003, 9
    at_sound 44, sd_kaiten1_22
    at_effect 48, 0, 9
    at_state 67, 23
    at_end

move_DMY_JAS_IWA_N:                     # 2729
    move 0x87002000, 0, 0
      frames 20, 250, 250
      throw 50, M_JAS_IWA_Y, -0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_effect 50, 0x20, 9
    at_sound 55, sd_kaiten1_22
    at_sound 75, sd_kaiten1_22
    at_effect 90, 0x20, 9
    at_sound 95, sd_kaiten1_22
    at_sound 110, sd_kaiten1_22
    at_sound 119, sd_kaiten1_22
    at_voice 125, 3
    at_sound 134, sd_kaiten1_22
    at_sound 142, sd_kaiten1_22
    at_state 145, 23
    at_hand 150, 0, 1, 172
    at_hand 150, 1, 1, 172
    at_effect 210, 0x20, 9
    at_end

move_DMY_JAS_IWA_Y:                     # 2730
    move 0x87021800, 0, 4
      lands_at 177, 0x4000
      break_fall 173, 1, 999, 45
      events
    at_face 1, 1
    at_hand 1, 0, 0, 22
    at_hand 1, 1, 0, 22
    at_trail 40, 0, 255, 120, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 40, 1, 255, 120, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 40, 8, 255, 120, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_state 145, 23
    at_wall_hit 147, 1, M_DMY_TA_DOWN_B, 55
    at_wall_hit 165, 0, M_DMY_TA_DOWN_B, 0
    at_sound 177, sd_Down05_16
    at_effect 177, 5, 9
    at_end

move_DMY_BACK_BST_N:                    # 2695
    move 0x85002000, 0, 0
      frames 10, 200, 200
      throw 40, M_DMY_BACK_BST_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_voice 10, 5
    at_voice 95, 1
    at_state 151, 23
    at_end

move_DMY_SAN_DIVE_N:                    # 2963
    move 0x87002000, 0, 0
      frames 10, 167, 167
      throw 40, M_DMY_SAN_DIVE_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 7
    at_sound 62, sd_kaiten1_22
    at_sound 75, sd_kaiten1_22
    at_sound 85, sd_kaiten1_22
    at_sound 95, sd_kaiten1_22
    at_state 150, 23
    at_end

move_DMY_SABAORI_N:                     # 2753
    move 0x87002800, 0, 0
      frames 10, 44, 99
      throw 35, M_DMY_SABAORI_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_voice 10, 5
    at_effect 40, 0x20, 9
    at_voice 40, 1
    at_state 90, 23
    at_end

move_DMY_BOWL_N:                        # 2701
    move 0x85002000, 0, 0
      frames 10, 170, 170
      throw 40, M_DMY_BOWL_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_voice 85, 3
    at_sound 104, sd_motion4e_44
    at_state 116, 23
    at_hand 125, 0, 1, 147
    at_hand 125, 1, 1, 147
    at_end

move_DMY_BOWL_Y:                        # 2702
    move 0x87021800, 0, 4
      lands_at 165, -0x8000
      events
    at_face 1, 1
    at_state 116, 23
    at_wall_hit 116, 1, M_DMY_TA_DOWN_B, 40, 0xA02F00
    at_sound 120, sd_kaiten1_22
    at_sound 130, sd_kaiten1_22
    at_sound 140, sd_kaiten1_22
    at_sound 150, sd_kaiten1_22
    at_wall_hit 150, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_DMY_DOSUN_N:                       # 2717
    move 0x87002000, 0, 0
      frames 10, 80, 80
      throw 40, M_DMY_DOSUN_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 8
    at_sound 14, sd_kaiten1_22
    at_throw_camera 16, 6, 0, 1
    at_sound 32, sd_kaiten1_22
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_state 70, 23
    at_end

move_DMY_KUGURI_N:                      # 2739
    move 0x87002000, 0, 0
      frames 10, 24, 56
      throw 0, M_DMY_KUGURI_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_effect 11, 0x11, 9
    at_sound 16, sd_motion4e_44
    at_hand 50, 0, 1, 72
    at_hand 50, 1, 1, 72
    at_end

move_DMY_LF_N:                          # 2741
    move 0x85002000, 0, 0
      frames 10, 44, 52
      throw 0, M_LF_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_voice 10, 5
    at_sound 24, sd_kaiten1_22
    at_sound 40, sd_punchD_2_22
    at_state 40, 23
    at_end

move_DMY_MOFL_N:                        # 2745
    move 0x87002400, 0, 0
      frames 10, 153, 153
      throw 35, M_DMY_MOFL_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 20, sd_kaiten1_22
    at_sound 69, sd_Khit6_22
    at_state 76, 23
    at_flip_mirror 100
    at_hand 125, 0, 1, 152
    at_hand 125, 1, 1, 152
    at_end

move_DMY_MOFL_Y:                        # 2746
    move 0x87021800, 0, 4
      lands_at 86, -0x8000
      events
    at_face 1, 1
    at_sound 70, sd_kaiten1_22
    at_state 76, 23
    at_wall_hit 78, 1, M_DMY_TA_DOWN_B, 40
    at_sound 86, sd_Down05_16
    at_effect 86, 5, 9
    at_wall_hit 88, 0, M_DMY_TA_DOWN_B, 0
    at_end

move_DMY_HO_TURN_N:                     # 2993
    move 0x87002000, 0, 0
      frames 10, 149, 149
      throw 35, M_DMY_HO_TURN_Y, 0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 20, sd_kaiten1_22
    at_sound 56, sd_kaiten1_22
    at_sound 66, sd_kaiten1_22
    at_sound 76, sd_kaiten1_22
    at_sound 86, sd_kaiten1_22
    at_voice 90, 14
    at_state 133, 23
    at_end

move_DMY_SUR_NG_N:                      # 2767
    move 0x85002000, 0, 0
      frames 10, 56, 93
      throw 35, M_DMY_SUR_NG_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 26, sd_kaiten1_22
    at_voice 56, 1
    at_sound 57, sd_punchD_2_22
    at_state 74, 23
    at_hand 90, 0, 1, 96
    at_hand 90, 1, 1, 96
    at_end

move_DMY_SUR_NG_Y:                      # 2768
    move 0x87021800, 0, 4
      lands_at 89, -0x8000
      break_fall 85, 1, 999, 30
      events
    at_face 1, 1
    at_sound 62, sd_Sonic03_16
    at_state 74, 23
    at_wall_hit 74, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 83, 0, M_DMY_TA_DOWN_B, 0
    at_sound 89, sd_Down05_16
    at_effect 89, 5, 9
    at_end

move_DMY_SAKA_HIZA_N:                   # 2755
    move 0x87002800, 0, 0
      frames 10, 120, 120
      throw 35, M_DMY_SAKA_HIZA_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 75, sd_kaiten1_22
    at_state 112, 23
    at_end

move_DMY_P_RIDE_N:                      # 2889
    move 0x85002000, 0, 0
      frames 10, 141, 141
      throw 15, M_DMY_P_RIDE_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 35, sd_kaiten1_22
    at_weapon 45, 1, 18
    at_trail 64, 10, 255, 22, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_voice 70, 0
    at_sound 73, sd_kaiten1_22
    at_sound 90, sd_punchD_2_22
    at_state 78, 23
    at_weapon 130, 0, 18
    at_end

move_DMY_P_RIDE_Y:                      # 2890
    move 0x87021800, 0, 4
      lands_at 85, -0x8000
      events
    at_face 1, 1
    at_sound 76, sd_Khit1_22
    at_hurt 76, 25
    at_state 78, 23
    at_sound 85, sd_Down05_16
    at_effect 85, 9, 9
    at_end

move_DMY_AIRPLANE_N:                    # 2685
    move 0x85002800, 0, 0
      frames 10, 210, 210
      throw 40, M_DMY_AIRPLANE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 10, 13
    at_voice 66, 15
    at_voice 155, 5
    at_state 164, 23
    at_hand 200, 0, 2, 210
    at_hand 200, 1, 2, 210
    at_end

move_DMY_AIRPLANE_Y:                    # 2686
    move 0x87021000, 0, 4
      lands_at 197, -0x8000
      break_fall 193, 1, 999, 35
      events
    at_sound 38, sd_kaiten1_22
    at_state 164, 23
    at_effect 197, 5, 9
    at_sound 197, sd_Down05_16
    at_end

move_DMY_SCREW_DDT_N:                   # 2759
    move 0x85022800, 0, 4
      frames 10, 115, 115
      throw 35, M_DMY_SCREW_DDT_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 15
    at_status 78, 16
    at_state 85, 23
    at_end

move_DMY_KOTENAGE_N:                    # 2737
    move 0x87002000, 0, 0
      frames 10, 94, 94
      throw 35, M_DMY_KOTENAGE_Y, -0x8000, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_state 49, 23
    at_hand 60, 0, 1, 80
    at_hand 60, 1, 1, 80
    at_end

move_DMY_SCREW_BUSTER_N:                # 2757
    move 0x85002800, 0, 0
      frames 10, 257, 257
      throw 45, M_DMY_SCREW_BUSTER_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 10, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 6
    at_effect 170, 0x80, 9
    at_sound 178, sd_Sonic03_16
    at_voice 213, 7
    at_end

move_DMY_CHARRY_TOMOE_N:                # 2711
    move 0x87022900, 0, 0x7F
      frames 10, 200, 200
      throw 45, M_DMY_CHARRY_TOMOE_Y, -0x8000, 0, 10
      weapon_motion 2188
      answer M_DMY_TOMOE_03_SK_Y, 15, 10, 0x8000
      cancel 12, 1, 1
      events
    at_weapon 1, 1, 18
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_wheels 65, 28
    at_wheels 65, 23
    at_wheels 65, 31
    at_wheels 65, 26
    at_voice 65, 16
    at_voice 80, 5
    at_voice 100, 5
    at_voice 124, 5
    at_sound 126, sd_kaiten1_22
    at_state 130, 23
    at_voice 150, 17
    at_no_wheels 150, 31
    at_no_wheels 150, 26
    at_lie_down 190
    at_status 190, 16
    at_end

move_DMY_CHARRY_TOMOE_Y:                # 2712
    move 0x85021000, 0, 4
      lands_at 161
      break_fall 157, 1, 999, 40
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_face 1, 1
    at_throw_camera 16, 24, 109, 1
    at_state 130, 23
    at_wall_hit 130, 1, M_DMY_TA_DOWN_B, 50
    at_wall_hit 152, 0, M_DMY_TA_DOWN_B, 0
    at_sound 161, sd_Down05_16
    at_effect 161, 5, 9
    at_end

move_DMY_ROLL_DDT_N:                    # 2751
    move 0x85022900, 0, 0x7F
      frames 10, 79, 79
      throw 35, M_DMY_ROLL_DDT_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 40, sd_bakuten1_22
    at_lie_down 70
    at_status 70, 16
    at_end

move_DMY_TURN_BOM_N:                    # 2785
    move 0x85002800, 0, 0
      frames 10, 125, 125
      throw 35, M_DMY_TURN_BOM_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 16
    at_hand 1, 1, 2, 16
    at_voice 10, 4
    at_sound 40, sd_kaiten1_22
    at_state 111, 23
    at_end

move_DMY_BRAIN_BOM_N:                   # 2703
    move 0x85002800, 0, 0
      frames 10, 160, 160
      throw 35, M_DMY_BRAIN_BOM_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_sound 100, sd_kaiten1_22
    at_state 133, 23
    at_end

move_DMY_SUR_OLI_N:                     # 2769
    move 0x85002000, 0, 0
      frames 10, 196, 196
      throw 35, M_DMY_SUR_OLI_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 45, sd_kaiten1_22
    at_hand 100, 0, 1, 122
    at_hand 100, 1, 1, 122
    at_state 170, 23
    at_end

move_DMY_LUNER_PRESSURE_N:              # 2743
    move 0x85002000, 0, 0
      frames 10, 160, 160
      throw 45, M_DMY_LUNER_PRESSURE_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 35, sd_kaiten1_22
    at_hand 110, 0, 1, 132
    at_hand 110, 1, 1, 132
    at_state 135, 23
    at_end

move_DMY_J_URA_N:                       # 2887
    move 0x85002000, 0, 0
      frames 10, 153, 153
      throw 35, M_DMY_J_URA_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 24, sd_motion4e_44
    at_sound 70, sd_kaiten1_22
    at_state 125, 23
    at_end

move_DMY_DEATH_F_04_N:                  # 2715
    move 0x85002800, 0, 0
      frames 10, 150, 150
      throw 35, M_DMY_DEATH_F_04_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_sound 86, sd_kaiten1_22
    at_state 142, 23
    at_end

move_DMY_V_BRAIN_N:                     # 2789
    move 0x87022800, 0, 4
      frames 10, 164, 164
      throw 37, M_DMY_V_BRAIN_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 4
    at_status 103, 16
    at_state 103, 23
    at_end

move_DMY_FACE_S_N:                      # 2721
    move 0x85002800, 0, 0
      frames 10, 120, 120
      throw 35, M_DMY_FACE_S_Y, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 5
    at_state 115, 23
    at_end

move_DMY_WHIP_N:                        # 2791
    move 0x87002800, 0, 0
      frames 10, 90, 90
      throw 30, M_DMY_WHIP_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 3
    at_sound 40, sd_bakuten1_22
    at_state 54, 23
    at_end

move_DMY_KU_TA_EBI_NAGE:                # 2773
    move 0x87002400, 0, 0
      frames 20, 249, 249
      throw 45, M_DMY_KU_TA_EBI_YARARE, 0, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_flip_mirror 40
    at_sound 153, sd_kaiten1_22
    at_state 240, 23
    at_end

move_DMY_KU_JEF_INO_3P_NA:              # 2731
    move 0x87002000, 0, 0
      frames 10, 140, 140
      throw 10, M_DMY_KU_JEF_INO_3P_YA, 0x1555, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 1, 10
    at_voice 20, 4
    at_voice 40, 4
    at_voice 78, 2
    at_state 90, 23
    at_end

move_DMY_KU_JEF_INO_3P_YA:              # 2732
    move 0x87021900, 0, 0x7F
      lands_at 99, -0x5C72
      events
    at_face 1, 1
    at_sound 18, sd_motion4e_44
    at_hurt 20, 10
    at_sound 20, sd_Khit1_22
    at_sound 21, sd_hit07
    at_sound 38, sd_motion4e_44
    at_hurt 40, 10
    at_sound 40, sd_Khit1_22
    at_sound 41, sd_hit07
    at_sound 78, sd_motion4e_44
    at_hurt 80, 10
    at_sound 80, sd_Phit6_16
    at_sound 81, sd_ArmerBreak01
    at_sound 99, sd_Down05_16
    at_effect 99, 5, 9
    at_end

move_DMY_KU_BRA_N:                      # 2893
    move 0x85022000, 0, 4
      frames 10, 143, 143
      throw 40, M_DMY_KU_BRA_Y, 0, 0, 10
      answer M_DMY_TOMOE_02_SK_Y, 15, 15, 0x4000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_sound 48, sd_motion4e_44
    at_sound 108, sd_motion4e_44
    at_state 117, 23
    at_lie_down 117
    at_status 117, 16
    at_hand 130, 0, 1, 143
    at_hand 130, 1, 1, 143
    at_end

move_DMY_BM_NAGE_N:                     # 2699
    move 0x85002800, 0, 0
      frames 10, 160, 160
      throw 20, M_DMY_BM_NAGE_Y, 0, 0, 10
      answer M_DMY_TOMOE_03_SK_Y, 15, 15, 0x8000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 10, 5
    at_hand 92, 0, 1, 104
    at_hand 92, 1, 1, 104
    at_sound 138, sd_kaiten1_22
    at_end

move_DMY_BM_NAGE_Y:                     # 2700
    move 0x85021000, 0, 4
      lands_at 142
      events
    at_face 1, 1
    at_sound 80, sd_submission01_22
    at_part_effect 80, 3
    at_hurt 90, 25
    at_sound 142, sd_Down05_16
    at_effect 142, 5, 9
    at_end

move_DMY_KU_WIND_BRK_N:                 # 2895
    move 0x87002800, 0, 0
      frames 10, 109, 109
      throw 40, M_DMY_KU_WIND_BRK_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x2000
      cancel 12, 1, 1
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 10, 1
    at_state 100, 23
    at_end

# Also DEMO_CHARY_HS (2920), DEMO_GRACE_H (2921), DEMO_HELI_B (2922), DEMO_JANE_H (2923),
# DEMO_MAHLER_HS (2924), DEMO_PICKY_H (2925), DEMO_RAX_H (2926), DEMO_TECH_H01 (2927),
# DEMO_TECH_H02 (2928), DEMO_TECH_H03 (2929), DEMO_TECH_H04 (2930), DEMO_TECH_H05 (2931),
# DEMO_TECH_H06 (2932), DEMO_TECH_H07 (2933), DEMO_TECH_H08 (2934), DEMO_TOKIO_H (2935).
move_DEMO_BAHN_H:                       # 2919
    move 0, 0x7F, 0x7F
      stop

move_SY_LF_N:                           # 2939
    move 0x85002000, 0, 0
      frames 10, 60, 60
      throw 40, M_SY_LF_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_state 9999, 23
    at_end

move_SY_LF_Y:                           # 2940
    move 0x85001800, 0x80, 0
      lands_at 9999
      events
    at_face 1, 1
    at_sound 9999, sd_Down05_16
    at_effect 9999, 5, 9
    at_state 9999, 23
    at_end

move_SUIMEN_GUITER_EP:                  # 2938
    move 0x94800000, 0x80, 0x80
      frames 28, 31, 65
      attack 5, 2, 23, 0, 0, 0x20019, 1
      blow_kind 0x80A00000
      events
    at_weapon 1, 1, 18
    at_voice 9, 3
    at_sound 24, sd_kaiten1_22
    at_weapon 49, 0, 18
    at_end

move_GR_SY_NA:                          # 2936
    move 0x85002C00, 0, 0
      frames 10, 110, 110
      throw 40, M_GR_SY_YA, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_trail 25, 4, 255, 43, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_trail 25, 5, 255, 43, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
    at_sound 26, sd_kaiten1_22
    at_sound 58, sd_kaiten1_22
    at_state 62, 23
    at_sound 66, sd_Khit6_22
    at_flip_mirror 66
    at_end

move_GR_SY_YA:                          # 2937
    move 0x87021000, 0x80, 4
      lands_at 89, -0x8000
      break_fall 85, 1, 999, 35
      events
    at_face 1, 1
    at_sound 61, sd_Khit1_22
    at_state 62, 23
    at_wall_hit 64, 1, M_DMY_TA_DOWN_B, 45
    at_effect 66, 0x30003, 9
    at_wall_hit 80, 0, M_DMY_TA_DOWN_B, 0
    at_effect 89, 5, 9
    at_sound 89, sd_Down05_16
    at_status 95, 16
    at_end

move_SY_LFNAGE_N:                       # 2959
    move 0x85002400, 0, 0
      frames 10, 98, 98
      throw 40, M_SY_LFNAGE_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_sound 18, sd_motion4e_44
    at_sound 55, sd_bakuten1_22
    at_state 60, 23
    at_flip_mirror 70
    at_sound 75, sd_punchD_2_22
    at_end

move_SY_LFNAGE_Y:                       # 2960
    move 0x8D021900, 0x80, 0x7F
      lands_at 74
      break_fall 70, 1, 999, 35
      events
    at_face 1, 1
    at_state 60, 23
    at_wall_hit 61, 1, M_DMY_TA_DOWN_B, 45
    at_wall_hit 69, 0, M_DMY_TA_DOWN_B, 0
    at_sound 74, sd_Down05_16
    at_effect 74, 9, 9
    at_end

move_SAN_DIVE_N:                        # 2898
    move 0x87002000, 0, 0
      frames 10, 167, 167
      throw 45, M_SAN_DIVE_Y, -0x8000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x20000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 7
    at_sound 62, sd_kaiten1_22
    at_sound 75, sd_kaiten1_22
    at_sound 85, sd_kaiten1_22
    at_sound 95, sd_kaiten1_22
    at_state 150, 23
    at_end

# Also DMY_SAN_DIVE_Y (2964).
move_SAN_DIVE_Y:                        # 2899
    move 0x87021900, 0, 0x7F
      lands_at 108, 0x4000
      events
    at_face 1, 1
    at_sound 108, sd_Down05_16
    at_effect 108, 5, 9
    at_state 150, 23
    at_end

move_RAX_GUT_N:                         # 2903
    move 0x87002000, 0, 0
      frames 10, 160, 160
      throw 50, M_RAX_GUT_Y, 0x6000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x1000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 4
    at_weapon 49, 1, 18
    at_trail 50, 10, 255, 47, 0.0, 0.0, 0.0, 0.0, 0.8, 0.2
    at_sound 52, sd_kaiten1_22
    at_sound 93, sd_kaiten1_22
    at_state 130, 23
    at_weapon 160, 0, 18
    at_end

move_RAX_GUT_Y:                         # 2904
    move 0x87021900, 0, 0x7F
      lands_at 97, 0x2000
      events
    at_face 1, 1
    at_sound 97, sd_GtrHit01_22
    at_sound 97, sd_Down05_16
    at_effect 97, 5, 9
    at_sound 98, sd_submission01_8
    at_state 130, 23
    at_sound 148, sd_Down05_16
    at_end

move_TOM_NAGE2_06_N:                    # 2909
    move 0x87002800, 0x7F, 0
      frames 10, 154, 154
      throw 20, M_TOM_NAGE2_06_Y, -0x8000, 0, 10
      events
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 15, 7
    at_state 68, 23
    at_hand 115, 0, 1, 125
    at_hand 115, 1, 1, 125
    at_end

move_TOM_NAGE2_06_Y:                    # 2910
    move 0x8F021000, 4, 0x7F
      lands_at 114, -0x6000
      break_fall 110, 1, 999, 15
      events
    at_face 1, 1
    at_sound 60, sd_Khit1_22
    at_sound 60, sd_cannon02_16
    at_hurt 60, 15
    at_part_effect 60, 1
    at_state 68, 23
    at_wall_hit 69, 1, M_DMY_TA_DOWN_B, 25
    at_wall_hit 83, 0, M_DMY_TA_DOWN_B, 0
    at_sound 114, sd_Down05_16
    at_effect 114, 5, 9
    at_status 115, 16
    at_end

move_TOM_FB_05_N:                       # 2907
    move 0x85002000, 0x7F, 0
      frames 10, 225, 225
      throw 20, M_TOM_FB_05_Y, 0, 0, 10
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 1, 3
    at_voice 110, 7
    at_sound 143, sd_kaiten1_22
    at_state 210, 23
    at_end

move_TOM_FB_05_Y:                       # 2908
    move 0x85021900, 4, 0x7F
      lands_at 163
      events
    at_face 1, 1
    at_sound 46, sd_ArmerBreak01
    at_part_effect 46, 3
    at_hurt 46, 15
    at_sound 161, sd_kaiten1_22
    at_sound 163, sd_Down05_16
    at_effect 163, 5, 9
    at_state 210, 23
    at_end

move_HO_TURN_N:                         # 2967
    move 0x87002000, 0, 0
      frames 10, 149, 149
      throw 45, M_HO_TURN_Y, 0x4000, 0, 10
      answer M_TOMOE_01_SK_Y, 15, 15, 0x20000
      events
    at_hand 1, 1, 2, 10
    at_hand 1, 0, 2, 10
    at_voice 10, 5
    at_sound 20, sd_kaiten1_22
    at_sound 56, sd_kaiten1_22
    at_sound 66, sd_kaiten1_22
    at_sound 76, sd_kaiten1_22
    at_sound 86, sd_kaiten1_22
    at_voice 90, 14
    at_state 133, 23
    at_end

# Also DMY_HO_TURN_Y (2994).
move_HO_TURN_Y:                         # 2968
    move 0x87021900, 0, 0x7F
      lands_at 95, -0x8000
      events
    at_face 1, 1
    at_sound 95, sd_Khit1_22
    at_part_effect 95, 9
    at_sound 95, sd_Down05_16
    at_effect 95, 5, 9
    at_sound 96, sd_submission01_22
    at_state 133, 23
    at_end

move_SETUNA_N:                          # 2991
    move 0x85002000, 0, 0
      frames 10, 200, 200
      throw 50, M_SETUNA_Y, 0, 0, 10
      answer M_HIP_BOMGS_Y_SK, 50, 7, 0x40003000
      events
    at_hand 1, 0, 2, 22
    at_hand 1, 1, 2, 22
    at_voice 30, 5
    at_sound 86, sd_motion4e_44
    at_state 176, 23
    at_hand 196, 0, 1, 200
    at_hand 196, 1, 1, 200
    at_end

move_SETUNA_Y:                          # 2992
    move 0x85021100, 0, 0x7F
      lands_at 126
      events
    at_face 1, 1
    at_sound 126, sd_Down05_16
    at_sound 172, sd_Down05_16
    at_effect 172, 5, 9
    at_state 176, 23
    at_end

move_BAHN_WIN_POSE_D:                   # 2996
    move 0x400000, 0x7F, 0x7F, 0x8000000
      events
    at_face 1, 0
    at_hand 1, 0, 2, 10
    at_hand 1, 1, 2, 10
    at_voice 145, 11
    at_end

# The motions every fighter needs, by what they are for; fighters that share a body share a list.
# 0 and 1 are the stances, standing and crouching, 2 to 11 the ways between the two, 12 to 26 the
# guard, 27 to 36 steps and turns, 37 to 44 walking, 45 to 51 running, 52 to 56 jumps, rolls,
# 57 and 58 lying, 59 to 82 getting up, 83 to 96 breaking a fall, 97 to 102 reaching for a throw, 103 to 105 the
# poses before a fight, 106 to 109 those of the winner. 112 of the 121 places are in use.

# The moves of GRACE by what they are for.
entry   grace_moves
    .2byte  M_GRACE_TA_KAMAE_01_EP, M_D_SY_KAMAE, M_GRACE_KASY_KATA, M_GRA_SY_TA_WALKFS             # 0
    .2byte  M_GRA_SY_TA_WALKBS, M_GRACE_KATA_KASY, M_GRA_TA_SY_WALKFS, M_GRA_TA_SY_WALKBS           # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_GRACE_GUSY_GUTA                        # 16
    .2byte  M_GRACE_GUTA_GUSY, M_GU_TA_SY, M_GRACE_GU_TA_ST, M_GRACE_GU_TA                          # 20
    .2byte  M_GRACE_GU_WALKF_EP, M_GRACE_GU_WALKB_EP, M_GRACE_GU_TA_EN, M_AK_TA_F_00_WALK           # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_GRA_TA_WALKFS, M_GRA_TA_WALKF, M_GRA_TA_WALKBS                          # 36
    .2byte  M_GRA_TA_WALKBS, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                            # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP                                         # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_FM, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_GRACE_OPEN_POSE_A                          # 100
    .2byte  M_GRACE_OPEN_POSE_B, M_GRACE_OPEN_POSE_C, M_GRACE_WIN_POSE_A, M_GRACE_WIN_POSE_B        # 104
    .2byte  M_GRACE_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                      # 108
    .space  18

# The moves of CHARLIE by what they are for.
entry   charlie_moves
    .2byte  M_CHA_TA_KA_00, M_D_SY_KAMAE, M_CHA_KASY_KATA, M_CHA_SY_TA_WALKFS_EP                    # 0
    .2byte  M_CHA_SY_TA_WALKBS_EP, M_CHA_KATA_KASY, M_CHA_TA_SY_WALKFS_EP, M_CHA_TA_SY_WALKBS_EP    # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_CHA_GUSY_GUTA                          # 16
    .2byte  M_CHA_GUTA_GUSY, M_GU_TA_SY, M_CHA_GU_TA_ST, M_CHA_GU_TA_00                             # 20
    .2byte  M_BAN_TA_GUARD_F, M_BAN_TA_GUARD_B, M_CHA_GU_TA_EN, M_AK_TA_F_00_WALK                   # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_PYK_TA_WALKFS_2, M_PYK_TA_WALKF_2, M_AK_TA_WALK_BS                      # 36
    .2byte  M_PYK_TA_WALKB_2, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                           # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP                                         # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_CHARRY_TOJO_2                              # 100
    .2byte  M_TOJO_02_EP, M_TOJO_03, M_CHARRY_WIN, M_WIN_02                                         # 104
    .2byte  M_WIN_03, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                                # 108
    .2byte  M_BIKE_KAMAE, M_F_HOP, M_B_HOP, M_BIKE_FDASH                                            # 112
    .2byte  M_BIKE_BDASH, M_B_RUN, M_B_L_JUMP, M_B_S_JUMP                                           # 116
    .2byte  M_B_TURN                                                                                # 120
    .space  0

# The moves of BAHN and KUMA by what they are for.
entry   bahn_moves
    .2byte  M_AK_TA_KAMAE_FV2, M_D_SY_KAMAE, M_BAN_KASY_KATA, M_D_SY_TA_WALKFS                      # 0
    .2byte  M_D_SY_TA_WALKBS, M_BAN_KATA_KASY, M_D_TA_SY_WALKFS, M_D_TA_SY_WALKBS                   # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_BAN_GUSY_GUTA                          # 16
    .2byte  M_BAN_GUTA_GUSY, M_GU_TA_SY, M_BAN_GU_TA_ST, M_AK_GU_TA                                 # 20
    .2byte  M_BAN_TA_GUARD_F, M_BAN_TA_GUARD_B, M_BAN_GU_TA_EN, M_AK_TA_F_00_WALK                   # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_AK_WALKFS_04, M_AK_WALKF_04, M_AK_TA_WALK_BS                            # 36
    .2byte  M_AK_TA_WALK_B, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                             # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_JUMP_S, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                   # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR, M_RISE_LEFT_BR, M_RISE_RIGHT_F                           # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR2, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                   # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_BAHN_OPEN_POSE_A                           # 100
    .2byte  M_BAHN_OPEN_POSE_B, M_BAHN_OPEN_POSE_C, M_BAHN_WIN_POSE_A, M_BAHN_WIN_POSE_B            # 104
    .2byte  M_BAHN_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                       # 108
    .space  18

# The moves of RAXEL by what they are for.
entry   raxel_moves
    .2byte  M_RAX_TA_KAMAE_01, M_D_SY_KAMAE, M_RAX_KASY_KATA, M_RAX_SY_TA_WALKFS                    # 0
    .2byte  M_RAX_SY_TA_WALKBS, M_RAX_KATA_KASY, M_RAX_TA_SY_WALKFS, M_RAX_TA_SY_WALKBS             # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_RAX_GUSY_GUTA                          # 16
    .2byte  M_RAX_GUTA_GUSY, M_GU_TA_SY, M_RAX_GU_TA_ST, M_RAX_GU_TA                                # 20
    .2byte  M_RAX_GU_WALKF_EP, M_RAX_GU_WALKB_EP, M_RAX_GU_TA_EN, M_AK_TA_F_00_WALK                 # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_RAX_TA_WALKFS_2, M_RAX_TA_WALKF_2, M_RAX_TA_WALKBS_2                    # 36
    .2byte  M_RAX_TA_WALKBS_2, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                          # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_RAX_OPEN_POSE_A                            # 100
    .2byte  M_RAX_OPEN_POSE_B, M_RAX_OPEN_POSE_C, M_RAX_WIN_POSE_A, M_RAX_WIN_POSE_B_EP             # 104
    .2byte  M_RAX_WIN_POSE_C_EP, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                     # 108
    .space  18

# The moves of TOKIO by what they are for.
entry   tokio_moves
    .2byte  M_TOKIO_TA_KAMAE_01, M_D_SY_KAMAE, M_TOKIO_KASY_KATA, M_TO_SY_TA_WALKFS                 # 0
    .2byte  M_TO_SY_TA_WALKBS, M_TOKIO_KATA_KASY, M_TO_TA_SY_WALKFS, M_TO_TA_SY_WALKBS              # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_TOKIO_GUSY_GUTA                        # 16
    .2byte  M_TOKIO_GUTA_GUSY, M_GU_TA_SY, M_TKO_GU_TA_ST, M_TOKIO_GU_TA                            # 20
    .2byte  M_TKO_GU_WALKF, M_TKO_GU_WALKB, M_TKO_GU_TA_EN, M_AK_TA_F_00_WALK                       # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_TO_TA_WALKFS, M_TO_TA_WALKF, M_TO_TA_WALKBS                             # 36
    .2byte  M_TO_TA_WALKBS, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                             # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_TOKIO_OPEN_POSE_A                          # 100
    .2byte  M_TOKIO_OPEN_POSE_B, M_TOKIO_OPEN_POSE_C, M_TOKIO_WIN_POSE_A, M_TOKIO_WIN_POSE_B        # 104
    .2byte  M_TOKIO_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                      # 108
    .space  18

# The moves of EMI by what they are for.
entry   emi_moves
    .2byte  M_TECHNO_TA_KAMAE_01, M_D_SY_KAMAE, M_TECHNO_KASY_KATA, M_HANY_SY_TA_WALKFS             # 0
    .2byte  M_HANY_SY_TA_WALKBS, M_TECHNO_KATA_KASY, M_HANY_TA_SY_WALKFS, M_HANY_TA_SY_WALKBS       # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_TECHNO_GUSY_GUTA                       # 16
    .2byte  M_TECHNO_GUTA_GUSY, M_GU_TA_SY, M_TECHNO_GU_TA_ST, M_TECHNO_GU_TA                       # 20
    .2byte  M_HNY_GU_TA_WALKF, M_HNY_GU_TA_WALKB, M_TECHNO_GU_TA_EN, M_AK_TA_F_00_WALK              # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_HANY_TA_WALKFS, M_HANY_TA_WALKF, M_HANY_TA_WALKBS                       # 36
    .2byte  M_HANY_TA_WALKBS, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                           # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP                                         # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_FM, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_TECHNO_OPEN_POSE_A                         # 100
    .2byte  M_TECHNO_OPEN_POSE_B, M_TECHNO_OPEN_POSE_C, M_TECHNO_WIN_POSE_A, M_TECHNO_WIN_POSE_B    # 104
    .2byte  M_TECHNO_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                     # 108
    .2byte  M_NE_POSE, M_NE_FWALK, M_NE_BWALK, M_NE_FWALK                                           # 112
    .2byte  M_NE_BWALK, 0, 0, 0                                                                     # 116
    .2byte  M_NE_TURN                                                                               # 120
    .space  0

# The moves of JANE by what they are for.
entry   jane_moves
    .2byte  M_JANE_TA_KAMAE_01, M_D_SY_KAMAE, M_JANE_KASY_KATA, M_DOMI_SY_TA_WALKFS                 # 0
    .2byte  M_DOMI_SY_TA_WALKBS, M_JANE_KATA_KASY, M_DOMI_TA_SY_WALKFS, M_DOMI_TA_SY_WALKBS         # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_JANE_GUSY_GUTA                         # 16
    .2byte  M_JANE_GUTA_GUSY, M_GU_TA_SY, M_JANE_GU_TA_ST, M_JANE_GU_TA                             # 20
    .2byte  M_JANE_GU_WALKF, M_JANE_GU_WALKB, M_JANE_GU_TA_EN, M_AK_TA_F_00_WALK                    # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_AK_WALKFS_04, M_AK_WALKF_04, M_DOMI_TA_WALKBS                           # 36
    .2byte  M_DOMI_TA_WALKBS, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                           # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_JANE_OPEN_POSE_A                           # 100
    .2byte  M_JANE_OPEN_POSE_B, M_JANE_OPEN_POSE_C, M_JANE_WIN_POSE_A, M_JANE_WIN_POSE_B_EP         # 104
    .2byte  M_JANE_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                       # 108
    .space  18

# The moves of HONEY by what they are for.
entry   honey_moves
    .2byte  M_HANY_TA_KAMAE, M_D_SY_KAMAE, M_HANY_KASY_KATA, M_HANY_SY_TA_WALKFS                    # 0
    .2byte  M_HANY_SY_TA_WALKBS, M_HANY_KATA_KASY, M_HANY_TA_SY_WALKFS, M_HANY_TA_SY_WALKBS         # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_HANY_GUSY_GUTA                         # 16
    .2byte  M_HANY_GUTA_GUSY, M_GU_TA_SY, M_HANY_GU_TA_ST, M_HANY_GU_TA                             # 20
    .2byte  M_HNY_GU_TA_WALKF, M_HNY_GU_TA_WALKB, M_HANY_GU_TA_EN, M_AK_TA_F_00_WALK                # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_HANY_TA_WALKFS, M_HANY_TA_WALKF, M_HANY_TA_WALKBS                       # 36
    .2byte  M_HANY_TA_WALKBS, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                           # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP                                         # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_FM, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_HONEY_OPEN_POSE_A                          # 100
    .2byte  M_HONEY_OPEN_POSE_B, M_HONEY_OPEN_POSE_C, M_HONEY_WIN_POSE_A, M_HONEY_WIN_POSE_B        # 104
    .2byte  M_HONEY_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_HANY_GU_SY                      # 108
    .space  18

# The moves of PICKY by what they are for.
entry   picky_moves
    .2byte  M_PICKY_TA_KAMAE_01, M_D_SY_KAMAE, M_PICKY_KASY_KATA, M_PYK_SY_TA_WALKFS_EP             # 0
    .2byte  M_PYK_SY_TA_WALKBS_EP, M_PICKY_KATA_KASY, M_PYK_TA_SY_WALKFS_EP, M_PYK_TA_SY_WALKBS_EP  # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_PICKY_GUSY_GUTA                        # 16
    .2byte  M_PICKY_GUTA_GUSY, M_GU_TA_SY, M_PICKY_GU_TA_ST, M_PICKY_GU_TA                          # 20
    .2byte  M_PICKY_GU_WALKF_EP, M_PICKY_GU_WALKB_EP, M_PICKY_GU_TA_EN, M_AK_TA_F_00_WALK           # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_PYK_TA_WALKFS_2, M_PYK_TA_WALKF_2, M_PYK_TA_WALKBS_2                    # 36
    .2byte  M_PYK_TA_WALKB_2, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                           # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP                                         # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_PICKY_OPEN_POSE_A                          # 100
    .2byte  M_PICKY_OPEN_POSE_B, M_PICKY_OPEN_POSE_C, M_PICKY_WIN_POSE_A, M_PICKY_WIN_POSE_B        # 104
    .2byte  M_PICKY_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                      # 108
    .space  18

# The moves of MAHLER by what they are for.
entry   mahler_moves
    .2byte  M_MAHLER_TA_KAMAE_FV2, M_D_SY_KAMAE, M_MAHLER_KASY_KATA, M_D_SY_TA_WALKFS               # 0
    .2byte  M_D_SY_TA_WALKBS, M_MAHLER_KATA_KASY, M_D_TA_SY_WALKFS, M_D_TA_SY_WALKBS                # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_MAHLER_GUSY_GUTA                       # 16
    .2byte  M_MAHLER_GUTA_GUSY, M_GU_TA_SY, M_MAHLER_GU_TA_ST, M_MAHLER_GU_TA                       # 20
    .2byte  M_MAHLER_GU_WALKF, M_MAHLER_GU_WALKB, M_MAHLER_GU_TA_EN, M_AK_TA_F_00_WALK              # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_AK_WALKFS_04, M_AK_WALKF_04, M_AK_TA_WALK_BS                            # 36
    .2byte  M_AK_TA_WALK_B, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                             # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START2, M_RUN_TWO2, M_RUN_TWO2                                     # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_MAHLER_OPEN_POSE_A                         # 100
    .2byte  M_MAHLER_OPEN_POSE_B, M_MAHLER_OPEN_POSE_C, M_MAHLER_WIN_POSE_A_EP, M_MAHLER_WIN_POSE_B # 104
    .2byte  M_MAHLER_WIN_POSE_E, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                     # 108
    .space  18

# The moves of BM by what they are for.
entry   bm_moves
    .2byte  M_MAHLER_TA_KAMAE_FV2, M_D_SY_KAMAE, M_MAHLER_KASY_KATA, M_D_SY_TA_WALKFS               # 0
    .2byte  M_D_SY_TA_WALKBS, M_MAHLER_KATA_KASY, M_D_TA_SY_WALKFS, M_D_TA_SY_WALKBS                # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_MAHLER_GUSY_GUTA                       # 16
    .2byte  M_MAHLER_GUTA_GUSY, M_GU_TA_SY, M_MAHLER_GU_TA_ST, M_MAHLER_GU_TA                       # 20
    .2byte  M_MAHLER_GU_WALKF, M_MAHLER_GU_WALKB, M_MAHLER_GU_TA_EN, M_AK_TA_F_00_WALK              # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_AK_WALKFS_04, M_AK_WALKF_04, M_AK_TA_WALK_BS                            # 36
    .2byte  M_AK_TA_WALK_B, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                             # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_BM_OPEN_POSE_A                             # 100
    .2byte  M_BM_OPEN_POSE_A, M_BM_OPEN_POSE_A, M_BM_WIN_POSE_A, M_BM_WIN_POSE_B                    # 104
    .2byte  M_BM_WIN02, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                              # 108
    .space  18

# The moves of SANMAN by what they are for.
entry   sanman_moves
    .2byte  M_SANMAN_TA_KAMAE_01, M_D_SY_KAMAE, M_SANMAN_KASY_KATA, M_D_SY_TA_WALKFS                # 0
    .2byte  M_D_SY_TA_WALKBS, M_SANMAN_KATA_KASY, M_D_TA_SY_WALKFS, M_D_TA_SY_WALKBS                # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_D_GU_TA_MOV_ST, M_D_GU_TA_MOV, M_D_GU_SY_ST, M_D_GU_SY_00                             # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_SANMAN_GUSY_GUTA                       # 16
    .2byte  M_SANMAN_GUTA_GUSY, M_GU_TA_SY, M_SANMAN_GU_TA_ST, M_SANMAN_GU_TA                       # 20
    .2byte  M_SANMAN_GU_WALKF_EP, M_SANMAN_GU_WALKB_EP, M_SANMAN_GU_TA_EN, M_AK_TA_F_00_WALK        # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_D_ROT_R                              # 32
    .2byte  M_D_SY_ROT_R, M_D_TA_WALKFS, M_D_TA_WALKF, M_D_TA_WALKBS                                # 36
    .2byte  M_D_TA_WALKBS, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                              # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_JUMP_S, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                   # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_SAN_OPEN_POSE_A                            # 100
    .2byte  M_SAN_OPEN_POSE_B, M_SAN_OPEN_POSE_C, M_SANMAN_WIN_POSE_A, M_SAN_WIN_POSE_B             # 104
    .2byte  M_SAN_WIN_POSE_C, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                        # 108
    .space  18

# The moves of KUHN by what they are for.
entry   kuhn_moves
    .2byte  M_AK_TA_KAMAE_FV2, M_D_SY_KAMAE, M_D_SY_TA, M_D_SY_TA_WALKFS                            # 0
    .2byte  M_D_SY_TA_WALKBS, M_D_TA_SY, M_D_TA_SY_WALKFS, M_D_TA_SY_WALKBS                         # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_D_GU_SY_ST, M_D_GU_SY_00                           # 12
    .2byte  M_D_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_D_GU_SY_TA                             # 16
    .2byte  M_D_GU_TA_SY, M_GU_TA_SY, M_GU_TA_ST, M_GU_TA_00                                        # 20
    .2byte  M_BAN_TA_GUARD_F, M_BAN_TA_GUARD_B, M_GU_TA_EN, M_AK_TA_F_00_WALK                       # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_AK_WALKFS_04, M_AK_WALKF_04, M_AK_TA_WALK_BS                            # 36
    .2byte  M_AK_TA_WALK_B, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                             # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_FP_DE                                      # 100
    .2byte  M_RENTA_OPEN_POSE_A_EP, M_RENTA_OPEN_POSE_B, M_RENTA_WIN_POSE_A, M_VIC_POSE_00_VF3      # 104
    .2byte  M_RENTA_WIN_POSE_B, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_D_GU_SY_00                      # 108
    .space  18

# The moves of DELSOL by what they are for.
entry   delsol_moves
    .2byte  M_TAIYO_TA_KAMAE_01, M_TAIYO_SY_KAMAE_00, M_TAIYO_KASY_KATA, M_D_SY_TA_WALKFS           # 0
    .2byte  M_D_SY_TA_WALKBS, M_TAIYO_KATA_KASY, M_D_TA_SY_WALKFS, M_D_TA_SY_WALKBS                 # 4
    .2byte  M_D_SY_TA_WFC, M_D_SY_TA_WBC, M_D_TA_SY_WFC, M_D_TA_SY_WBC                              # 8
    .2byte  M_GU_TA_MOV_00_ST, M_GU_TA_MOV_00, M_TAIYO_GU_SY_ST, M_TAIYO_SY_GUARD_00                # 12
    .2byte  M_TAIYO_GU_SY_EN, M_D_GU_SY_MOV_ST, M_D_GU_SY_MOV, M_TAIYO_GUSY_GUTA                    # 16
    .2byte  M_TAIYO_GUTA_GUSY, M_GU_TA_SY, M_TAIYO_GU_TA_ST, M_TAIYO_TA_GUARD_01                    # 20
    .2byte  M_BAN_TA_GUARD_F, M_BAN_TA_GUARD_B, M_TAIYO_GU_TA_EN, M_AK_TA_F_00_WALK                 # 24
    .2byte  M_AK_TA_F_00, M_AK_TA_B_00_WALK, M_AK_TA_B_00, M_SY_WALK_F01                            # 28
    .2byte  M_SY_WALK_B01, M_AK_TA_F_00_R1, M_AK_TA_B_00_R1, M_TA_ROT_R                             # 32
    .2byte  M_D_SY_ROT_R, M_AK_WALKFS_04, M_AK_WALKF_04, M_AK_TA_WALK_BS                            # 36
    .2byte  M_AK_TA_WALK_B, M_D_SY_WALKFS, M_D_SY_WALKFS, M_D_SY_WALKBS                             # 40
    .2byte  M_D_SY_WALKBS, M_RUN_START, M_RUN_TWO, M_RUN_TWO                                        # 44
    .2byte  M_BACKWALK, M_BACKWALK2, M_BACKWALK2, M_EX_STEP2                                        # 48
    .2byte  M_TA_JUMP_NEW, M_TA_JUMP, M_TA_JUMP, M_TA_JUMP_S                                        # 52
    .2byte  M_TA_BROLL, M_DW_KAMAE_01, M_DW_KAMAE_R, M_RISE_SY_F                                    # 56
    .2byte  M_RISE_SY_B, M_RISE_SY_FR, M_RISE_SY_BR, M_RISE_LEFT_F                                  # 60
    .2byte  M_RISE_LEFT_B, M_RISE_LEFT_FR2, M_RISE_LEFT_BR, M_RISE_RIGHT_F                          # 64
    .2byte  M_RISE_RIGHT_B, M_RISE_RIGHT_FR, M_RISE_RIGHT_BR, M_RISE_ZENTEN_SY_F                    # 68
    .2byte  M_RISE_ZENTEN_SY_B, M_RISE_FRONT_FR, M_RISE_FRONT_BR, M_RISE_KOUTEN_SY_F                # 72
    .2byte  M_RISE_KOUTEN_SY_B, M_RISE_BACK_FR, M_RISE_BACK_BR, M_RISE_HS_F                         # 76
    .2byte  M_RISE_HS_B, M_RISE_HS_F, M_RISE_HS_B, M_UKEMI_BROLL                                    # 80
    .2byte  M_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_DMY_UKEMI_BROLL, M_UKEMI_GROUND_F                   # 84
    .2byte  M_UKEMI_GROUND_F, M_UKEMI_GROUND_B, M_UKEMI_GROUND_L, M_UKEMI_GROUND_R                  # 88
    .2byte  M_UKEMI_GROUND_BR, M_UKEMI_GROUND_FR, M_UKEMI_GROUND_BR, M_UKEMI_GROUND_LR              # 92
    .2byte  M_UKEMI_GROUND_RR, M_CATCH_NA, M_CATCH_OFF_NA, M_CATCH_FF_NA                            # 96
    .2byte  M_CATCH_BK_NA, M_CATCH_R_NA, M_CATCH_L_NA, M_TAIYO_TOJO_01                              # 100
    .2byte  M_TAIYO_OP_B_EP, M_TAIYO_OP_C_EP, M_TAIYO_WIN_03_EP, M_TAIYO_WIN_02                     # 104
    .2byte  M_TAIYO_WIN_01, M_BAHN_WIN_POSE_D, M_AK_TA_KAMAE, M_TAIYO_SY_GUARD_00                   # 108
    .space  18

# Used by attack_hit_table_lookup.
entry   attack_hit_tables
    .4byte  attack_hit_table_0, attack_hit_table_1, attack_hit_table_2, attack_hit_table_3
    .4byte  attack_hit_table_4, attack_hit_table_5, attack_hit_table_6, attack_hit_table_7
    .4byte  attack_hit_table_8, attack_hit_table_9, attack_hit_table_10, attack_hit_table_11
    .4byte  attack_hit_table_12, attack_hit_table_13, attack_hit_table_14, attack_hit_table_15
    .4byte  attack_hit_table_16, attack_hit_table_17, attack_hit_table_18, attack_hit_table_19
    .4byte  attack_hit_table_20, attack_hit_table_21, attack_hit_table_22, attack_hit_table_23
    .4byte  attack_hit_table_24, attack_hit_table_25, attack_hit_table_26, attack_hit_table_27
    .4byte  attack_hit_table_28, attack_hit_table_29, attack_hit_table_30, attack_hit_table_31
    .4byte  attack_hit_table_32, attack_hit_table_33, attack_hit_table_34, attack_hit_table_0
    .4byte  attack_hit_table_0, attack_hit_table_0, attack_hit_table_0, attack_hit_table_0
    .4byte  attack_hit_table_0, attack_hit_table_0, attack_hit_table_0, attack_hit_table_0

entry   attack_hit_table_0
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  370, 372, 372, 370, 370, 372, 372, 370
    .4byte  371, 373, 373, 371, 371, 373, 373, 371
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_1
    .4byte  302, 303, 303, 302, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  1271, 1270, 369, 368, 1271, 1270, 369, 368
    .4byte  1271, 1270, 369, 368, 1271, 1270, 369, 368
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_2
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  381, 381, 381, 381, 378, 380, 380, 378
    .4byte  382, 382, 382, 382, 378, 380, 380, 378
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_3
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  377, 379, 1308, 1308, 378, 380, 380, 378
    .4byte  377, 379, 1308, 1308, 378, 380, 380, 378
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_4
    .4byte  294, 294, 294, 294, 294, 294, 294, 294
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  1266, 1265, 1291, 1291, 1266, 1265, 1291, 1291
    .4byte  1266, 1265, 1291, 1291, 1266, 1265, 1291, 1291
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_5
    .4byte  294, 294, 294, 294, 294, 294, 294, 294
    .4byte  1169, 1169, 2854, 2854, 1169, 1169, 2854, 2854
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  149, 149, 1291, 1291, 149, 149, 1291, 1291
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_6
    .4byte  294, 294, 294, 294, 294, 294, 294, 294
    .4byte  1169, 1169, 2854, 2854, 1169, 1169, 2854, 2854
    .4byte  570, 570, 1289, 1289, 570, 570, 1289, 1289
    .4byte  150, 150, 1290, 1290, 150, 150, 1290, 1290
    .4byte  197, 197, 0x20496, 0x20496, 197, 197, 0x20496, 0x20496
    .4byte  1237, 1237, 876, 876, 876, 876, 876, 876
    .4byte  1237, 1237, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_7
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  370, 372, 372, 370, 370, 372, 372, 370
    .4byte  371, 373, 373, 371, 371, 373, 373, 371
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 243, 243, 244, 244
    .4byte  876, 876, 876, 876, 243, 243, 244, 244

entry   attack_hit_table_8
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  0x204D4, 0x204D4, 876, 876, 0x204D4, 0x204D4, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_9
    .4byte  293, 293, 293, 293, 2197, 2197, 2197, 2197
    .4byte  1168, 1168, 2854, 2854, 1168, 1168, 2854, 2854
    .4byte  370, 372, 372, 370, 370, 372, 372, 370
    .4byte  371, 373, 373, 371, 371, 373, 373, 371
    .4byte  197, 197, 876, 876, 197, 197, 876, 876
    .4byte  876, 876, 876, 876, 197, 197, 876, 876
    .4byte  197, 197, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_10
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  1168, 1168, 2854, 2854, 1168, 1168, 2854, 2854
    .4byte  1168, 1168, 2854, 2851, 1168, 1168, 2854, 2851
    .4byte  1168, 1168, 2851, 2851, 1168, 1168, 2851, 2851
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_11
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  1168, 1168, 2854, 2854, 1168, 1168, 2854, 2854
    .4byte  1168, 1168, 2854, 2851, 1168, 1168, 2854, 2851
    .4byte  1168, 1168, 2851, 2851, 1168, 1168, 2851, 2851
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_12
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  1269, 1269, 2851, 2851, 1269, 1269, 2851, 2851
    .4byte  1269, 1269, 2851, 2851, 1269, 1269, 2851, 2851
    .4byte  1269, 1269, 2851, 2851, 1269, 1269, 2851, 2851
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_13
    .4byte  295, 295, 295, 295, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  368, 369, 369, 368, 368, 369, 369, 368
    .4byte  368, 369, 369, 368, 368, 369, 369, 368
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_14
    .4byte  1328, 1327, 303, 302, 2197, 2197, 2197, 2197
    .4byte  1325, 1326, 2854, 2854, 1325, 1326, 2854, 2854
    .4byte  1271, 1270, 369, 368, 1271, 1270, 369, 368
    .4byte  1271, 1270, 369, 368, 1271, 1270, 369, 368
    .4byte  199, 200, 200, 199, 199, 200, 200, 199
    .4byte  199, 200, 200, 199, 199, 200, 200, 199
    .4byte  199, 200, 200, 199, 876, 876, 876, 876

entry   attack_hit_table_15
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  2851, 2851, 2851, 2851, 2851, 2851, 2851, 2851
    .4byte  2851, 2851, 2851, 2851, 2851, 2851, 2851, 2851
    .4byte  2851, 2851, 2851, 2851, 2851, 2851, 2851, 2851
    .4byte  877, 877, 876, 876, 877, 877, 876, 876
    .4byte  877, 877, 876, 876, 877, 877, 876, 876
    .4byte  877, 877, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_16
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  377, 379, 1308, 1308, 378, 380, 379, 377
    .4byte  377, 379, 1308, 1308, 378, 380, 379, 377
    .4byte  882, 883, 883, 882, 882, 883, 883, 882
    .4byte  876, 876, 876, 876, 882, 883, 883, 882
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_17
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 1169, 1169, 2854, 2854
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  1169, 1169, 1291, 1291, 149, 149, 1291, 1291
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_18
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  1169, 1169, 2851, 2851, 1169, 1169, 2851, 2851
    .4byte  149, 149, 2851, 2851, 149, 149, 2851, 2851
    .4byte  149, 149, 2851, 2851, 149, 149, 2851, 2851
    .4byte  877, 877, 876, 876, 877, 877, 876, 876
    .4byte  877, 877, 876, 876, 877, 877, 876, 876
    .4byte  877, 877, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_19
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  150, 150, 2851, 2851, 150, 150, 2851, 2851
    .4byte  150, 150, 2851, 2851, 150, 150, 2851, 2851
    .4byte  150, 150, 2851, 2851, 150, 150, 2851, 2851
    .2byte  2, 1174, 2, 1174, 2, 1182, 2, 1182, 2, 1174, 2, 1174
    .2byte  2, 1182, 2, 1182
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_20
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  1168, 1168, 1168, 1168, 1168, 1168, 1168, 1168
    .4byte  1168, 1168, 1168, 1168, 1168, 1168, 1168, 1168
    .4byte  1168, 1168, 1168, 1168, 1168, 1168, 1168, 1168
    .4byte  789, 789, 1329, 1329, 789, 789, 1329, 1329
    .4byte  876, 876, 876, 876, 789, 789, 1329, 1329
    .4byte  1330, 1330, 1331, 1331, 876, 876, 876, 876

entry   attack_hit_table_21
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2854, 2854, 2854, 2854
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .2byte  2, 1182, 2, 1182, 2, 1174, 2, 1174, 2, 1182, 2, 1182
    .2byte  2, 1174, 2, 1174
    .4byte  1237, 1237, 876, 876, 258, 258, 876, 876
    .4byte  1237, 1237, 876, 876, 243, 243, 244, 244

entry   attack_hit_table_22
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  2851, 2851, 2851, 2851, 2851, 2851, 2851, 2851
    .4byte  2851, 2851, 2851, 2851, 2851, 2851, 2851, 2851
    .4byte  2851, 2851, 2851, 2851, 2851, 2851, 2851, 2851
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_23
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  1334, 1334, 2851, 2851, 1334, 1334, 2851, 2851
    .4byte  1168, 1168, 2851, 2851, 1168, 1168, 2851, 2851
    .4byte  1168, 1168, 2851, 2851, 1168, 1168, 2851, 2851
    .4byte  258, 258, 876, 876, 258, 258, 876, 876
    .4byte  876, 876, 876, 876, 258, 258, 876, 876
    .4byte  258, 258, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_24
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  1169, 1169, 2851, 2851, 1169, 1169, 2851, 2851
    .4byte  1169, 1169, 2851, 2851, 1169, 1169, 2851, 2851
    .4byte  1169, 1169, 2851, 2851, 1169, 1169, 2851, 2851
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 258, 258, 876, 876
    .4byte  258, 258, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_25
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  377, 379, 1308, 1308, 378, 380, 379, 377
    .4byte  377, 379, 1308, 1308, 378, 380, 379, 377
    .4byte  1199, 1197, 1197, 1199, 1199, 1197, 1197, 1199
    .4byte  882, 883, 883, 882, 1199, 1197, 1197, 1199
    .4byte  882, 883, 883, 882, 876, 876, 876, 876

entry   attack_hit_table_26
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  25, 25, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  370, 372, 1144, 1144, 370, 372, 840, 840
    .4byte  371, 373, 1144, 1144, 371, 373, 840, 840
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_27
    .4byte  293, 293, 293, 293, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  1170, 1170, 841, 841, 1170, 1170, 841, 841
    .4byte  1170, 1170, 1145, 1145, 1170, 1170, 1145, 1145
    .4byte  197, 197, 876, 876, 197, 197, 876, 876
    .4byte  1237, 1237, 876, 876, 197, 197, 876, 876
    .4byte  197, 197, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_28
    .4byte  1328, 1327, 303, 302, 2197, 2197, 2197, 2197
    .4byte  1325, 1326, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  1266, 1265, 1291, 1291, 1266, 1265, 1291, 1291
    .4byte  1266, 1265, 1291, 1291, 1266, 1265, 1291, 1291
    .4byte  1416, 1417, 1417, 1416, 1416, 1417, 1417, 1416
    .4byte  1416, 1417, 1417, 1416, 1416, 1417, 1417, 1416
    .4byte  1416, 1417, 1417, 1416, 876, 876, 876, 876

entry   attack_hit_table_29
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  377, 379, 1308, 1308, 378, 380, 379, 377
    .4byte  377, 379, 1308, 1308, 378, 380, 379, 377
    .4byte  1371, 1371, 1372, 1372, 1371, 1371, 1372, 1372
    .4byte  876, 876, 876, 876, 1371, 1371, 1372, 1372
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_30
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .2byte  2, 1426, 2, 1426, 2, 2583, 2, 2583, 2, 1426, 2, 1426
    .2byte  2, 2583, 2, 2583
    .4byte  1237, 1237, 876, 876, 876, 876, 876, 876
    .4byte  1237, 1237, 876, 876, 243, 243, 244, 244

entry   attack_hit_table_31
    .4byte  292, 292, 292, 292, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .4byte  1169, 1169, 1291, 1291, 1169, 1169, 1291, 1291
    .2byte  2, 1426, 2, 1426, 2, 2583, 2, 2583, 2, 1426, 2, 1426
    .2byte  2, 2583, 2, 2583
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_32
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  370, 372, 372, 370, 370, 372, 372, 370
    .4byte  371, 373, 373, 371, 371, 373, 373, 371
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 2019, 2019, 2020, 2020

entry   attack_hit_table_33
    .4byte  306, 306, 306, 306, 2197, 2197, 2197, 2197
    .4byte  150, 150, 2851, 2851, 2456, 2456, 2456, 2456
    .4byte  150, 150, 2851, 2851, 150, 150, 2851, 2851
    .4byte  150, 150, 2851, 2851, 150, 150, 2851, 2851
    .2byte  2, 2371, 2, 2371, 2, 2583, 2, 2583, 2, 2371, 2, 2371
    .2byte  2, 2583, 2, 2583
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
    .4byte  876, 876, 876, 876, 876, 876, 876, 876

entry   attack_hit_table_34
    .4byte  307, 306, 306, 307, 2197, 2197, 2197, 2197
    .4byte  2854, 2854, 2854, 2854, 2456, 2456, 2456, 2456
    .4byte  570, 570, 1289, 1289, 570, 570, 1289, 1289
    .4byte  150, 150, 1290, 1290, 150, 150, 1290, 1290
    .4byte  1371, 1371, 1372, 1372, 1371, 1371, 1372, 1372
    .4byte  876, 876, 876, 876, 1371, 1371, 1372, 1372
    .4byte  876, 876, 876, 876, 876, 876, 876, 876
