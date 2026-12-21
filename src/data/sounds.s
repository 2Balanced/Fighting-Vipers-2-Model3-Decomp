/* RODATA 0xEC020 */
# Sounds and voices
#
# The 631 sounds in the order of the sound test, then the voices and noises of each fighter and the
# lists the game picks from.

    .include "asm.inc"
    .include "sound.inc"

    .section .rodata

# Used by sound_test_step, snd_test_select_entry, win_snd_test, draw_sound_test.
entry   test_sounds
    .4byte  sd_ALL_SOUND_OFF, sd_BGM_OFF, sd_SE_OFF, sd_PAUSE, sd_BGM_VOLUME
    .4byte  sd_FADE_OUT, sd_DSPCC_DEF, sd_DSPCC_ON, sd_CV_OFF, sd_CV_OFF_2P
    .4byte  sd_Choose, sd_Western, sd_NightCall, sd_Ravin, sd_LSD
    .4byte  sd_Inspire, sd_NonstopBass, sd_Beginning, sd_Continue, sd_GameOver
    .4byte  sd_BrainCreanser, sd_Deeper, sd_TripBack, sd_3rdSignal, sd_UnderTheSun
    .4byte  sd_Ending, sd_GoodNoise, sd_TheNextPhase, sd_UFOdiner, sd_PorkerFace
    .4byte  sd_GRA_0_BASE, sd_GRA_0, sd_GRA_7, sd_GRA_8, sd_GRA_00
    .4byte  sd_GRA_01, sd_GRA_02, sd_GRA_04, sd_GRA_08, sd_GRA_10
    .4byte  sd_GRA_13, sd_GRA_26, sd_GRA_SU, sd_GRA_W01, sd_GRA_W06
    .4byte  sd_GRA_YAH, sd_GRA_YEAH00, sd_GRA_0_2P_BASE, sd_GRA_0_2P, sd_GRA_7_2P
    .4byte  sd_GRA_8_2P, sd_GRA_00_2P, sd_GRA_01_2P, sd_GRA_02_2P, sd_GRA_04_2P
    .4byte  sd_GRA_08_2P, sd_GRA_10_2P, sd_GRA_13_2P, sd_GRA_26_2P, sd_GRA_SU_2P
    .4byte  sd_GRA_W01_2P, sd_GRA_W06_2P, sd_GRA_YAH_2P, sd_GRA_YEAH00_2P, sd_PKY_5_BASE
    .4byte  sd_PKY_5, sd_PKY_00, sd_PKY_03, sd_PKY_05, sd_PKY_06
    .4byte  sd_PKY_16, sd_PKY_19, sd_PKY_26, sd_PKY_WIN01, sd_PKY_WIN02
    .4byte  sd_PKY_W02, sd_PKY_W03, sd_PKY_W04, sd_PKY_W05, sd_PKY_W06
    .4byte  sd_PKY_5_2P_BASE, sd_PKY_5_2P, sd_PKY_00_2P, sd_PKY_03_2P, sd_PKY_05_2P
    .4byte  sd_PKY_06_2P, sd_PKY_16_2P, sd_PKY_19_2P, sd_PKY_26_2P, sd_PKY_WIN01_2P
    .4byte  sd_PKY_WIN02_2P, sd_PKY_W02_2P, sd_PKY_W03_2P, sd_PKY_W04_2P, sd_PKY_W05_2P
    .4byte  sd_PKY_W06_2P, sd_JAN_0_BASE, sd_JAN_0, sd_JAN_3, sd_JAN_6
    .4byte  sd_JAN_7, sd_JAN_8, sd_JAN_9A, sd_JAN_9B, sd_JAN_A
    .4byte  sd_JAN_BA, sd_JAN_C, sd_JAN_D, sd_JAN_I, sd_JAN_TE
    .4byte  sd_JAN_0_2P_BASE, sd_JAN_0_2P, sd_JAN_3_2P, sd_JAN_6_2P, sd_JAN_7_2P
    .4byte  sd_JAN_8_2P, sd_JAN_9A_2P, sd_JAN_9B_2P, sd_JAN_A_2P, sd_JAN_BA_2P
    .4byte  sd_JAN_C_2P, sd_JAN_D_2P, sd_JAN_I_2P, sd_JAN_TE_2P, sd_RAX_8_BASE
    .4byte  sd_RAX_8, sd_RAX_04, sd_RAX_06, sd_RAX_07, sd_RAX_10
    .4byte  sd_RAX_14, sd_RAX_20, sd_RAX_24, sd_RAX_T00, sd_RAX_T02
    .4byte  sd_RAX_W01, sd_RAX_W02, sd_RAX_W05, sd_RAX_W06, sd_RAX_W09
    .4byte  sd_RAX_W12, sd_RAX_W13, sd_RAX_BA, sd_RAX_8_2P_BASE, sd_RAX_8_2P
    .4byte  sd_RAX_04_2P, sd_RAX_06_2P, sd_RAX_07_2P, sd_RAX_10_2P, sd_RAX_14_2P
    .4byte  sd_RAX_20_2P, sd_RAX_24_2P, sd_RAX_T00_2P, sd_RAX_T02_2P, sd_RAX_W01_2P
    .4byte  sd_RAX_W02_2P, sd_RAX_W05_2P, sd_RAX_W06_2P, sd_RAX_W09_2P, sd_RAX_W12_2P
    .4byte  sd_RAX_W13_2P, sd_RAX_BA_2P, sd_SAN_00_BASE, sd_SAN_00, sd_SAN_01
    .4byte  sd_SAN_03, sd_SAN_06, sd_SAN_07, sd_SAN_11, sd_SAN_14
    .4byte  sd_SAN_20, sd_SAN_21, sd_SAN_23, sd_SAN_ENG, sd_SAN_T00
    .4byte  sd_SAN_T01, sd_SAN_T02, sd_SAN_T03, sd_SAN_WIN00, sd_SAN_WIN01
    .4byte  sd_SAN_WIN03, sd_SAN_00_2P_BASE, sd_SAN_00_2P, sd_SAN_01_2P, sd_SAN_03_2P
    .4byte  sd_SAN_06_2P, sd_SAN_07_2P, sd_SAN_11_2P, sd_SAN_14_2P, sd_SAN_20_2P
    .4byte  sd_SAN_21_2P, sd_SAN_23_2P, sd_SAN_ENG_2P, sd_SAN_T00_2P, sd_SAN_T01_2P
    .4byte  sd_SAN_T02_2P, sd_SAN_T03_2P, sd_SAN_WIN00_2P, sd_SAN_WIN01_2P, sd_SAN_WIN03_2P
    .4byte  sd_BM_1_BASE, sd_BM_1, sd_BM_2, sd_BM_3, sd_BM_4
    .4byte  sd_BM_5, sd_BM_6, sd_BM_7, sd_BM_8, sd_BM_1_2P_BASE
    .4byte  sd_BM_1_2P, sd_BM_2_2P, sd_BM_3_2P, sd_BM_4_2P, sd_BM_5_2P
    .4byte  sd_BM_6_2P, sd_BM_7_2P, sd_BM_8_2P, sd_MAH_00_BASE, sd_MAH_00
    .4byte  sd_MAH_01, sd_MAH_03, sd_MAH_04, sd_MAH_05, sd_MAH_06
    .4byte  sd_MAH_09, sd_MAH_12, sd_MAH_13, sd_MAH_19, sd_MAH_22
    .4byte  sd_MAH_23, sd_MAH_25, sd_MAH_26, sd_MAH_27, sd_MAH_28
    .4byte  sd_MAH_00_2P_BASE, sd_MAH_00_2P, sd_MAH_01_2P, sd_MAH_03_2P, sd_MAH_04_2P
    .4byte  sd_MAH_05_2P, sd_MAH_06_2P, sd_MAH_09_2P, sd_MAH_12_2P, sd_MAH_13_2P
    .4byte  sd_MAH_19_2P, sd_MAH_22_2P, sd_MAH_23_2P, sd_MAH_25_2P, sd_MAH_26_2P
    .4byte  sd_MAH_27_2P, sd_MAH_28_2P, sd_CHA_00_BASE, sd_CHA_00, sd_CHA_01
    .4byte  sd_CHA_02, sd_CHA_03, sd_CHA_04, sd_CHA_05, sd_CHA_08
    .4byte  sd_CHA_09, sd_CHA_0A, sd_CHA_0B, sd_CHA_0C, sd_CHA_0D
    .4byte  sd_CHA_10, sd_CHA_11, sd_CHA_12, sd_CHA_13, sd_CHA_14
    .4byte  sd_CHA_15, sd_CHA_16, sd_CHA_B, sd_CHA_B_OFF, sd_CHA_B1
    .4byte  sd_CHA_B1_OFF, sd_CHA_00_2P_BASE, sd_CHA_00_2P, sd_CHA_01_2P, sd_CHA_02_2P
    .4byte  sd_CHA_03_2P, sd_CHA_04_2P, sd_CHA_05_2P, sd_CHA_08_2P, sd_CHA_09_2P
    .4byte  sd_CHA_0A_2P, sd_CHA_0B_2P, sd_CHA_0C_2P, sd_CHA_0D_2P, sd_CHA_10_2P
    .4byte  sd_CHA_11_2P, sd_CHA_12_2P, sd_CHA_13_2P, sd_CHA_14_2P, sd_CHA_15_2P
    .4byte  sd_CHA_16_2P, sd_CHA_B_2P, sd_CHA_B_OFF_2P, sd_CHA_B1_2P, sd_CHA_B1_OFF_2P
    .4byte  sd_Tittle, sd_tittle_2, sd_Select, sd_Round, sd_01
    .4byte  sd_02, sd_03, sd_04, sd_05, sd_06
    .4byte  sd_07, sd_08, sd_09, sd_10, sd_actionbigine
    .4byte  sd_Go, sd_KO, sd_Draw2, sd_Gameover, sd_Perfect
    .4byte  sd_Great, sd_OK, sd_Wins, sd_Youlose, sd_TimeIsUp
    .4byte  sd_TimeOver, sd_hit_03, sd_hit07, sd_hit09_22, sd_Khit1_22
    .4byte  sd_Khit6_22, sd_Phit4_22, sd_Phit6_16, sd_Slap_22, sd_Newhit_01
    .4byte  sd_summer_03, sd_submission01_22, sd_submission01_8, sd_Specialhit4e_22, sd_Specialhit2e_22
    .4byte  sd_bicycle00_22, sd_stab_01, sd_Murder_01, sd_Murder_02, sd_KuhnHit_22
    .4byte  sd_KuhnHit2_22, sd_Scrape00_22, sd_BahnWall00_22, sd_oshiri, sd_oshiri2
    .4byte  sd_Beam16, sd_Ax16, sd_punchD_2_22, sd_Panel_11, sd_Armer1e_22
    .4byte  sd_Armer3e_22, sd_Armer4e_22, sd_bakuten1_22, sd_Glass1e_22, sd_kaiten1_22
    .4byte  sd_motion4e_44, sd_Net1e_22, sd_Net2e_22, sd_WallBreak1e_22, sd_ArmerBreak01
    .4byte  sd_FenceFall00, sd_Fire_16k, sd_Fire_16k_off, sd_Harrier00_off16, sd_Harrier01_pass16
    .4byte  sd_volcano00_16k, sd_volcano00_16k_off, sd_explosion00_16, sd_explosion01_16, sd_Down05_16
    .4byte  sd_cannon02_16, sd_Water00_16, sd_Bigswing1_16, sd_Bigswing2_16, sd_FallinMagma_16
    .4byte  sd_ChainFall00_16, sd_explosion_03, sd_WoodFall00_16, sd_WoodFall01_16, sd_Harrier_Idling16
    .4byte  sd_Harrier_Idling16_off, sd_Heli_16, sd_Heli_16_off, sd_sign_16, sd_select_16
    .4byte  sd_Loading00_11, sd_Ketsu_00, sd_Sonic00_11, sd_Sonic02_11, sd_Sonic03_16
    .4byte  sd_WhiteOut_01, sd_Friction1_11, sd_Friction3_16, sd_BigFall_16, sd_charie_ride01
    .4byte  sd_WaterFall00_22, sd_WaterFall00_22_off, sd_Gusts01, sd_Gusts01_off, sd_TruckRoll22
    .4byte  sd_scream22, sd_Satellite_22k, sd_Space01_22k, sd_Space01_22k_off, sd_MountainExplo22
    .4byte  sd_MountainExplo2_22, sd_TRex02, sd_Musium1_22, sd_Musium2_16, sd_Thunder1_22
    .4byte  sd_Thunder2_22, sd_Strike_16, sd_Bike22, sd_GuitarFill16, sd_GuitarFill1_11
    .4byte  sd_GuiterFill3_11, sd_GtrHit01_22, sd_GtrHit02_22, sd_Bowling22, sd_Bowling22_off
    .4byte  sd_SEGAlogo_22, sd_JglWin1_22, sd_TKO_01_BASE, sd_TKO_01, sd_TKO_02
    .4byte  sd_TKO_05, sd_TKO_06, sd_TKO_07, sd_TKO_09, sd_TKO_13
    .4byte  sd_TKO_14, sd_TKO_17, sd_TKO_W00, sd_TKO_W02, sd_TKO_W04
    .4byte  sd_TKO_W05, sd_TKO_W09, sd_TKO_W10, sd_TKO_D5S01, sd_TKO_D5S02
    .4byte  sd_TKO_D5S03, sd_TKO_D5S04, sd_TKO_D5S05, sd_TKO_01_2P_BASE, sd_TKO_01_2P
    .4byte  sd_TKO_02_2P, sd_TKO_05_2P, sd_TKO_06_2P, sd_TKO_07_2P, sd_TKO_09_2P
    .4byte  sd_TKO_13_2P, sd_TKO_14_2P, sd_TKO_17_2P, sd_TKO_W00_2P, sd_TKO_W02_2P
    .4byte  sd_TKO_W04_2P, sd_TKO_W05_2P, sd_TKO_W09_2P, sd_TKO_W10_2P, sd_TKO_D5S01_2P
    .4byte  sd_TKO_D5S02_2P, sd_TKO_D5S03_2P, sd_TKO_D5S04_2P, sd_TKO_D5S05_2P, sd_HNY_00_BASE
    .4byte  sd_HNY_00, sd_HNY_02, sd_HNY_03, sd_HNY_04, sd_HNY_07
    .4byte  sd_HNY_08, sd_HNY_12, sd_HNY_13, sd_HNY_14, sd_HNY_15
    .4byte  sd_HNY_17, sd_HNY_DAM16, sd_HNY_L00, sd_HNY_L01, sd_HNY_W00
    .4byte  sd_HNY_W01, sd_HNY_W03, sd_HNY_00_2P_BASE, sd_HNY_00_2P, sd_HNY_02_2P
    .4byte  sd_HNY_03_2P, sd_HNY_04_2P, sd_HNY_07_2P, sd_HNY_08_2P, sd_HNY_10
    .4byte  sd_HNY_13_2P, sd_HNY_14_2P, sd_HNY_15_2P, sd_HNY_17_2P, sd_HNY_DAM16_2P
    .4byte  sd_HNY_L00_2P, sd_HNY_L01_2P, sd_HNY_W00_2P, sd_HNY_W01_2P, sd_HNY_W03_2P
    .4byte  sd_BAH_8_BASE, sd_BAH_8, sd_BAH_00, sd_BAH_01, sd_BAH_04
    .4byte  sd_BAH_07, sd_BAH_10, sd_BAH_17, sd_BAH_W07, sd_BAH_W16
    .4byte  sd_BAH_W17, sd_BAH_W20, sd_BAH_W26, sd_BAH_W27, sd_BAH_W29
    .4byte  sd_BAH_W30, sd_BAH_W31, sd_BAH_8_2P_BASE, sd_BAH_8_2P, sd_BAH_00_2P
    .4byte  sd_BAH_01_2P, sd_BAH_04_2P, sd_BAH_07_2P, sd_BAH_10_2P, sd_BAH_17_2P
    .4byte  sd_BAH_W07_2P, sd_BAH_W16_2P, sd_BAH_W17_2P, sd_BAH_W20_2P, sd_BAH_W26_2P
    .4byte  sd_BAH_W27_2P, sd_BAH_W29_2P, sd_BAH_W30_2P, sd_BAH_W31_2P, sd_EMI_00_BASE
    .4byte  sd_EMI_00, sd_EMI_01, sd_EMI_02, sd_EMI_09, sd_EMI_0A
    .4byte  sd_EMI_0B, sd_EMI_0C, sd_EMI_0D, sd_EMI_0E, sd_EMI_10
    .4byte  sd_EMI_11, sd_EMI_13, sd_EMI_14, sd_EMI_17, sd_EMI_18
    .4byte  sd_EMI_1A, sd_EMI_1D, sd_EMI_1E, sd_EMI_20, sd_EMI_21
    .4byte  sd_EMI_24, sd_EMI_25, sd_EMI_26, sd_EMI_27, sd_EMI_28
    .4byte  sd_EMI_00_2P_BASE, sd_EMI_00_2P, sd_EMI_01_2P, sd_EMI_02_2P, sd_EMI_09_2P
    .4byte  sd_EMI_0A_2P, sd_EMI_0C_2P, sd_EMI_0B_2P, sd_EMI_0D_2P, sd_EMI_0E_2P
    .4byte  sd_EMI_10_2P, sd_EMI_11_2P, sd_EMI_13_2P, sd_EMI_14_2P, sd_EMI_17_2P
    .4byte  sd_EMI_18_2P, sd_EMI_1A_2P, sd_EMI_1D_2P, sd_EMI_1E_2P, sd_EMI_20_2P
    .4byte  sd_EMI_21_2P, sd_EMI_24_2P, sd_EMI_25_2P, sd_EMI_26_2P, sd_EMI_27_2P
    .4byte  sd_EMI_28_2P, sd_DEL_03_BASE, sd_DEL_03, sd_DEL_04, sd_DEL_05
    .4byte  sd_DEL_06, sd_DEL_H, sd_DEL_M, sd_DEL_L, sd_DEL_SUN00
    .4byte  sd_DEL_SUN01, sd_DEL_C01, sd_DEL_HE, sd_DEL_L00, sd_DEL_WIN00
    .4byte  sd_DEL_WIN01, sd_DEL_T, sd_DEL_W00, sd_DEL_W01, sd_DEL_W02
    .4byte  sd_DEL_W03, sd_DEL_03_2P_BASE, sd_DEL_03_2P, sd_DEL_04_2P, sd_DEL_05_2P
    .4byte  sd_DEL_06_2P, sd_DEL_H_2P, sd_DEL_M_2P, sd_DEL_L_2P, sd_DEL_SUN00_2P
    .4byte  sd_DEL_SUN01_2P, sd_DEL_C01_2P, sd_DEL_HE_2P, sd_DEL_L00_2P, sd_DEL_WIN00_2P
    .4byte  sd_DEL_WIN01_2P, sd_DEL_T_2P, sd_DEL_W00_2P, sd_DEL_W01_2P, sd_DEL_W02_2P
    .4byte  sd_DEL_W03_2P

# Used by snd_test_select_entry, draw_sound_test.
entry   test_sound_names
    .4byte  D_106018, D_106029, D_106034, D_10603E, D_106047, D_106055
    .4byte  D_106061, D_10606E, D_10607A, D_106084, D_106091, D_10609B
    .4byte  D_1060A6, D_1060B3, D_1060BC, D_1060C3, D_1060CE, D_1060DD
    .4byte  D_1060EA, D_1060F6, D_106102, D_106113, D_10611D, D_106129
    .4byte  D_106136, D_106145, D_10614F, D_10615C, D_10616C, D_106178
    .4byte  D_106186, D_106194, D_10619D, D_1061A6, D_1061AF, D_1061B9
    .4byte  D_1061C3, D_1061CD, D_1061D7, D_1061E1, D_1061EB, D_1061F5
    .4byte  D_1061FF, D_106209, D_106214, D_10621F, D_10622A, D_106238
    .4byte  D_106249, D_106255, D_106261, D_10626D, D_10627A, D_106287
    .4byte  D_106294, D_1062A1, D_1062AE, D_1062BB, D_1062C8, D_1062D5
    .4byte  D_1062E2, D_1062F0, D_1062FE, D_10630C, D_10631D, D_10632B
    .4byte  D_106334, D_10633E, D_106348, D_106352, D_10635C, D_106366
    .4byte  D_106370, D_10637A, D_106387, D_106394, D_10639F, D_1063AA
    .4byte  D_1063B5, D_1063C0, D_1063CB, D_1063DC, D_1063E8, D_1063F5
    .4byte  D_106402, D_10640F, D_10641C, D_106429, D_106436, D_106443
    .4byte  D_106453, D_106463, D_106471, D_10647F, D_10648D, D_10649B
    .4byte  D_1064A9, D_1064B7, D_1064C0, D_1064C9, D_1064D2, D_1064DB
    .4byte  D_1064E4, D_1064EE, D_1064F8, D_106501, D_10650B, D_106514
    .4byte  D_10651D, D_106526, D_106530, D_106541, D_10654D, D_106559
    .4byte  D_106565, D_106571, D_10657D, D_10658A, D_106597, D_1065A3
    .4byte  D_1065B0, D_1065BC, D_1065C8, D_1065D4, D_1065E1, D_1065EF
    .4byte  D_1065F8, D_106602, D_10660C, D_106616, D_106620, D_10662A
    .4byte  D_106634, D_10663E, D_106649, D_106654, D_10665F, D_10666A
    .4byte  D_106675, D_106680, D_10668B, D_106696, D_1066A1, D_1066AB
    .4byte  D_1066BC, D_1066C8, D_1066D5, D_1066E2, D_1066EF, D_1066FC
    .4byte  D_106709, D_106716, D_106723, D_106731, D_10673F, D_10674D
    .4byte  D_10675B, D_106769, D_106777, D_106785, D_106793, D_1067A1
    .4byte  D_1067AE, D_1067BD, D_1067C7, D_1067D1, D_1067DB, D_1067E5
    .4byte  D_1067EF, D_1067F9, D_106803, D_10680D, D_106817, D_106821
    .4byte  D_10682C, D_106837, D_106842, D_10684D, D_106858, D_106865
    .4byte  D_106872, D_10687F, D_106891, D_10689E, D_1068AB, D_1068B8
    .4byte  D_1068C5, D_1068D2, D_1068DF, D_1068EC, D_1068F9, D_106906
    .4byte  D_106913, D_106921, D_10692F, D_10693D, D_10694B, D_106959
    .4byte  D_106969, D_106979, D_106989, D_106996, D_10699E, D_1069A6
    .4byte  D_1069AE, D_1069B6, D_1069BE, D_1069C6, D_1069CE, D_1069D6
    .4byte  D_1069E6, D_1069F1, D_1069FC, D_106A07, D_106A12, D_106A1D
    .4byte  D_106A28, D_106A33, D_106A3E, D_106A4D, D_106A57, D_106A61
    .4byte  D_106A6B, D_106A75, D_106A7F, D_106A89, D_106A93, D_106A9D
    .4byte  D_106AA7, D_106AB1, D_106ABB, D_106AC5, D_106ACF, D_106AD9
    .4byte  D_106AE3, D_106AED, D_106AFF, D_106B0C, D_106B19, D_106B26
    .4byte  D_106B33, D_106B40, D_106B4D, D_106B5A, D_106B67, D_106B74
    .4byte  D_106B81, D_106B8E, D_106B9B, D_106BA8, D_106BB5, D_106BC2
    .4byte  D_106BCF, D_106BDE, D_106BE8, D_106BF2, D_106BFC, D_106C06
    .4byte  D_106C10, D_106C1A, D_106C24, D_106C2E, D_106C38, D_106C42
    .4byte  D_106C4C, D_106C56, D_106C60, D_106C6A, D_106C74, D_106C7E
    .4byte  D_106C88, D_106C92, D_106C9C, D_106CA5, D_106CB2, D_106CBC
    .4byte  D_106CCA, D_106CDC, D_106CE9, D_106CF6, D_106D03, D_106D10
    .4byte  D_106D1D, D_106D2A, D_106D37, D_106D44, D_106D51, D_106D5E
    .4byte  D_106D6B, D_106D78, D_106D85, D_106D92, D_106D9F, D_106DAC
    .4byte  D_106DB9, D_106DC6, D_106DD3, D_106DDF, D_106DEF, D_106DFC
    .4byte  D_106E0D, D_106E17, D_106E23, D_106E2D, D_106E36, D_106E3C
    .4byte  D_106E42, D_106E48, D_106E4E, D_106E54, D_106E5A, D_106E60
    .4byte  D_106E66, D_106E6C, D_106E72, D_106E82, D_106E88, D_106E8E
    .4byte  D_106E97, D_106EA3, D_106EAE, D_106EB7, D_106EBD, D_106EC5
    .4byte  D_106ED0, D_106EDC, D_106EE8, D_106EF2, D_106EFB, D_106F07
    .4byte  D_106F13, D_106F1F, D_106F2B, D_106F37, D_106F42, D_106F4F
    .4byte  D_106F5C, D_106F6F, D_106F81, D_106F94, D_106FA7, D_106FB7
    .4byte  D_106FC2, D_106FCF, D_106FDC, D_106FEA, D_106FF9, D_107008
    .4byte  D_107019, D_107023, D_10702E, D_107038, D_107040, D_10704F
    .4byte  D_10705B, D_107069, D_107077, D_107085, D_107094, D_1070A2
    .4byte  D_1070B0, D_1070BF, D_1070CB, D_1070D7, D_1070E9, D_1070F9
    .4byte  D_107108, D_107114, D_107124, D_107137, D_10714B, D_10715C
    .4byte  D_107171, D_107183, D_107195, D_1071A2, D_1071B1, D_1071BF
    .4byte  D_1071CF, D_1071DF, D_1071F1, D_107203, D_107213, D_107224
    .4byte  D_107235, D_107249, D_107261, D_10726C, D_10727B, D_107286
    .4byte  D_107293, D_1072A3, D_1072AF, D_1072BD, D_1072CB, D_1072D9
    .4byte  D_1072E8, D_1072F8, D_107308, D_107316, D_107327, D_107339
    .4byte  D_10734F, D_10735A, D_107369, D_107378, D_107384, D_107395
    .4byte  D_1073A4, D_1073B7, D_1073CA, D_1073DF, D_1073E9, D_1073F7
    .4byte  D_107405, D_107414, D_107423, D_107430, D_10743A, D_10744A
    .4byte  D_10745C, D_10746E, D_10747D, D_10748C, D_107499, D_1074AA
    .4byte  D_1074B9, D_1074C7, D_1074D6, D_1074E0, D_1074EA, D_1074F4
    .4byte  D_1074FE, D_107508, D_107512, D_10751C, D_107526, D_107530
    .4byte  D_10753B, D_107546, D_107551, D_10755C, D_107567, D_107572
    .4byte  D_10757F, D_10758C, D_107599, D_1075A6, D_1075B3, D_1075C5
    .4byte  D_1075D2, D_1075DF, D_1075EC, D_1075F9, D_107606, D_107613
    .4byte  D_107620, D_10762D, D_10763A, D_107648, D_107656, D_107664
    .4byte  D_107672, D_107680, D_10768E, D_10769E, D_1076AE, D_1076BE
    .4byte  D_1076CE, D_1076DE, D_1076ED, D_1076F7, D_107701, D_10770B
    .4byte  D_107715, D_10771F, D_107729, D_107733, D_10773D, D_107747
    .4byte  D_107751, D_10775B, D_107768, D_107773, D_10777E, D_107789
    .4byte  D_107794, D_10779F, D_1077B1, D_1077BE, D_1077CB, D_1077D8
    .4byte  D_1077E5, D_1077F2, D_1077FF, D_107809, D_107816, D_107823
    .4byte  D_107830, D_10783D, D_10784D, D_10785B, D_107869, D_107877
    .4byte  D_107885, D_107893, D_1078A1, D_1078AA, D_1078B4, D_1078BE
    .4byte  D_1078C8, D_1078D2, D_1078DC, D_1078E6, D_1078F1, D_1078FC
    .4byte  D_107907, D_107912, D_10791D, D_107928, D_107933, D_10793E
    .4byte  D_107949, D_10795A, D_107966, D_107973, D_107980, D_10798D
    .4byte  D_10799A, D_1079A7, D_1079B4, D_1079C2, D_1079D0, D_1079DE
    .4byte  D_1079EC, D_1079FA, D_107A08, D_107A16, D_107A24, D_107A32
    .4byte  D_107A41, D_107A4B, D_107A55, D_107A5F, D_107A69, D_107A73
    .4byte  D_107A7D, D_107A87, D_107A91, D_107A9B, D_107AA5, D_107AAF
    .4byte  D_107AB9, D_107AC3, D_107ACD, D_107AD7, D_107AE1, D_107AEB
    .4byte  D_107AF5, D_107AFF, D_107B09, D_107B13, D_107B1D, D_107B27
    .4byte  D_107B31, D_107B3B, D_107B4D, D_107B5A, D_107B67, D_107B74
    .4byte  D_107B81, D_107B8E, D_107B9B, D_107BA8, D_107BB5, D_107BC2
    .4byte  D_107BCF, D_107BDC, D_107BE9, D_107BF6, D_107C03, D_107C10
    .4byte  D_107C1D, D_107C2A, D_107C37, D_107C44, D_107C51, D_107C5E
    .4byte  D_107C6B, D_107C78, D_107C85, D_107C92, D_107CA1, D_107CAB
    .4byte  D_107CB5, D_107CBF, D_107CC9, D_107CD2, D_107CDB, D_107CE4
    .4byte  D_107CF1, D_107CFE, D_107D09, D_107D13, D_107D1E, D_107D2B
    .4byte  D_107D38, D_107D41, D_107D4C, D_107D57, D_107D62, D_107D6D
    .4byte  D_107D7F, D_107D8C, D_107D99, D_107DA6, D_107DB3, D_107DBF
    .4byte  D_107DCB, D_107DD7, D_107DE7, D_107DF7, D_107E05, D_107E12
    .4byte  D_107E20, D_107E30, D_107E40, D_107E4C, D_107E5A, D_107E68
    .4byte  D_107E76

# Used by apply_attack_hit.
entry   hit_sound_lists
    .4byte  D_ED418, D_ED418, D_ED450, D_ED434, D_ED43C, D_ED444
    .4byte  D_ED428, D_ED458, D_ED400, D_ED408

entry   D_ED400
    .4byte  sd_Murder_01, 0

entry   D_ED408
    .4byte  sd_summer_03, sd_Murder_01, sd_Murder_02, 0

entry   D_ED418
    .4byte  sd_Specialhit4e_22, sd_Specialhit2e_22, sd_Khit1_22, 0

entry   D_ED428
    .4byte  sd_Phit6_16, sd_oshiri, 0

entry   D_ED434
    .4byte  sd_Ax16, 0

entry   D_ED43C
    .4byte  sd_Newhit_01, 0

entry   D_ED444
    .4byte  sd_Newhit_01, sd_oshiri2, 0

entry   D_ED450
    .4byte  sd_Slap_22, 0

entry   D_ED458
    .4byte  sd_Khit1_22, 0

# Used by play_char_sound_noted, play_char_sound.
entry   char_sounds
    .4byte  sd_Down05_16, sd_ChainFall00_16, sd_Khit6_22, sd_Khit6_22, sd_punchD_2_22
    .4byte  sd_punchD_2_22, 0, 0

# Used by win_cv_test, event_voice, event_voice_if.
entry   cry_sounds
    .4byte  sd_GRA_10, sd_BAH_00, sd_RAX_06, sd_TKO_17, sd_SAN_07
    .4byte  sd_JAN_3, sd_HNY_03, sd_PKY_26, sd_MAH_09, 0
    .4byte  sd_CHA_00, sd_EMI_0A, 0, 0, sd_DEL_H
    .4byte  0, sd_GRA_02, sd_BAH_07, sd_RAX_20, sd_TKO_07
    .4byte  sd_SAN_06, sd_JAN_0, sd_HNY_03, sd_PKY_03, sd_MAH_00
    .4byte  0, sd_CHA_09, sd_EMI_00, 0, 0
    .4byte  sd_DEL_M, 0, sd_GRA_26, sd_BAH_10, sd_RAX_T00
    .4byte  sd_TKO_14, sd_SAN_00, sd_JAN_7, sd_HNY_17, sd_PKY_W02
    .4byte  sd_MAH_06, 0, sd_CHA_05, sd_EMI_09, 0
    .4byte  0, sd_DEL_L, 0, sd_GRA_13, sd_BAH_8
    .4byte  sd_RAX_14, sd_TKO_01, sd_SAN_01, sd_JAN_A, sd_HNY_08
    .4byte  sd_PKY_W02, sd_MAH_06, 0, sd_CHA_08, sd_EMI_0C
    .4byte  0, 0, sd_DEL_03, 0, sd_GRA_YAH
    .4byte  sd_BAH_W16, sd_RAX_07, sd_TKO_02, sd_SAN_T02, sd_JAN_7
    .4byte  sd_HNY_04, sd_PKY_06, sd_MAH_19, 0, sd_CHA_03
    .4byte  sd_EMI_01, 0, 0, sd_DEL_T, 0
    .4byte  sd_GRA_YEAH00, sd_BAH_W26, sd_RAX_T02, sd_TKO_05, sd_SAN_T03
    .4byte  sd_JAN_8, sd_HNY_00, sd_PKY_06, sd_MAH_12, 0
    .4byte  sd_CHA_04, sd_EMI_02, 0, 0, sd_DEL_W02
    .4byte  0, sd_GRA_04, sd_BAH_W20, sd_RAX_04, sd_TKO_06
    .4byte  sd_SAN_T00, sd_JAN_9B, sd_HNY_02, sd_PKY_16, sd_MAH_01
    .4byte  0, sd_CHA_02, sd_EMI_17, 0, 0
    .4byte  sd_DEL_W01, 0, sd_GRA_04, sd_BAH_01, sd_RAX_10
    .4byte  sd_TKO_13, sd_SAN_T01, sd_JAN_BA, sd_HNY_07, sd_PKY_W03
    .4byte  0, 0, sd_CHA_16, sd_EMI_18, 0
    .4byte  0, sd_DEL_W00, 0, sd_GRA_SU, sd_BAH_W27
    .4byte  sd_RAX_W12, sd_TKO_W04, sd_SAN_WIN00, sd_JAN_C, sd_HNY_L01
    .4byte  sd_PKY_WIN01, sd_MAH_23, sd_BM_7, sd_CHA_0D, sd_EMI_21
    .4byte  0, 0, sd_DEL_L00, 0, sd_GRA_W01
    .4byte  sd_BAH_10, sd_RAX_W13, sd_TKO_W05, sd_SAN_WIN01, sd_JAN_BA
    .4byte  sd_HNY_W00, sd_PKY_WIN02, sd_MAH_25, 0, sd_CHA_10
    .4byte  sd_EMI_24, 0, 0, sd_DEL_WIN00, 0
    .4byte  0, sd_BAH_W30, sd_RAX_W05, sd_TKO_W09, sd_SAN_WIN03
    .4byte  0, sd_HNY_W01, sd_PKY_W05, sd_MAH_26, 0
    .4byte  sd_CHA_13, sd_EMI_26, 0, 0, sd_DEL_WIN01
    .4byte  0, 0, sd_BAH_W29, sd_RAX_W02, sd_TKO_W10
    .4byte  0, 0, 0, 0, sd_MAH_27
    .4byte  0, sd_CHA_14, sd_EMI_27, 0, 0
    .4byte  sd_DEL_W03, 0, 0, 0, sd_RAX_W06
    .4byte  sd_TKO_D5S02, 0, 0, sd_HNY_W03, 0
    .4byte  sd_MAH_28, 0, sd_CHA_15, sd_EMI_11, 0
    .4byte  0, 0, 0, sd_GRA_01, sd_BAH_07
    .4byte  sd_RAX_W01, sd_TKO_W02, sd_SAN_ENG, 0, sd_HNY_07
    .4byte  0, 0, 0, sd_CHA_01, sd_EMI_0E
    .4byte  0, 0, sd_DEL_SUN00, 0, sd_GRA_00
    .4byte  0, sd_RAX_BA, sd_TKO_D5S01, sd_SAN_21, 0
    .4byte  sd_HNY_12, sd_PKY_00, sd_MAH_03, 0, sd_CHA_0A
    .4byte  sd_EMI_0D, 0, 0, sd_DEL_SUN01, 0
    .4byte  0, sd_BAH_W17, sd_RAX_T00, sd_TKO_W05, sd_SAN_11
    .4byte  0, sd_HNY_15, sd_PKY_W03, 0, 0
    .4byte  sd_CHA_0B, sd_EMI_13, 0, 0, sd_DEL_C01
    .4byte  0, 0, sd_BAH_W07, 0, sd_TKO_W00
    .4byte  sd_SAN_14, 0, sd_HNY_07, sd_PKY_W04, sd_MAH_13
    .4byte  0, sd_CHA_B, sd_EMI_1A, 0, 0
    .4byte  sd_DEL_06, 0, sd_GRA_W06, 0, 0
    .4byte  sd_TKO_D5S05, sd_SAN_03, sd_JAN_TE, sd_HNY_L00, sd_PKY_W06
    .4byte  sd_MAH_22, 0, sd_CHA_B_OFF, sd_EMI_0B, 0
    .4byte  0, sd_DEL_04, 0, sd_GRA_08, sd_BAH_04
    .4byte  sd_RAX_24, sd_TKO_09, sd_SAN_20, 0, sd_HNY_DAM16
    .4byte  sd_PKY_05, sd_MAH_23, 0, sd_CHA_0C, sd_EMI_14
    .4byte  0, 0, sd_DEL_05, 0, 0
    .4byte  0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0
    .4byte  sd_EMI_1E, 0, 0, 0, 0
    .4byte  sd_GRA_10, sd_BAH_W20, sd_RAX_14, sd_TKO_02, sd_SAN_11
    .4byte  sd_JAN_9B, sd_HNY_00, sd_PKY_03, sd_MAH_06, sd_BM_7
    .4byte  sd_CHA_01, sd_EMI_0D, 0, 0, sd_DEL_W01
    .4byte  0

# Used by win_cv_test, event_voice, event_voice_if.
entry   cry_sounds_asia
    .4byte  sd_GRA_10, sd_BAH_07, sd_RAX_06, sd_TKO_17, sd_SAN_07
    .4byte  sd_JAN_3, sd_HNY_07, sd_PKY_26, sd_MAH_09, 0
    .4byte  sd_CHA_00, sd_EMI_0A, 0, 0, sd_DEL_03
    .4byte  0, sd_GRA_02, sd_BAH_07, sd_RAX_20, sd_TKO_07
    .4byte  sd_SAN_06, sd_JAN_0, sd_HNY_07, sd_PKY_03, sd_MAH_00
    .4byte  0, sd_CHA_09, sd_EMI_0A, 0, 0
    .4byte  sd_DEL_03, 0, sd_GRA_26, sd_BAH_07, sd_RAX_T00
    .4byte  sd_TKO_17, sd_SAN_00, sd_JAN_7, sd_HNY_17, sd_PKY_W02
    .4byte  sd_MAH_06, 0, sd_CHA_05, sd_EMI_09, 0
    .4byte  0, sd_DEL_03, 0, sd_GRA_13, sd_BAH_07
    .4byte  sd_RAX_14, sd_TKO_01, sd_SAN_01, sd_JAN_A, sd_HNY_08
    .4byte  sd_PKY_W02, sd_MAH_06, 0, sd_CHA_08, sd_EMI_0C
    .4byte  0, 0, sd_DEL_03, 0, sd_GRA_YAH
    .4byte  sd_BAH_07, sd_RAX_07, sd_TKO_02, sd_SAN_T02, sd_JAN_7
    .4byte  sd_HNY_07, sd_PKY_06, sd_MAH_19, 0, sd_CHA_03
    .4byte  sd_EMI_0A, 0, 0, sd_DEL_03, 0
    .4byte  sd_GRA_YEAH00, sd_BAH_07, sd_RAX_T02, sd_TKO_17, sd_SAN_T03
    .4byte  sd_JAN_8, sd_HNY_07, sd_PKY_06, sd_MAH_12, 0
    .4byte  sd_CHA_04, sd_EMI_0A, 0, 0, sd_DEL_03
    .4byte  0, sd_GRA_04, sd_BAH_07, sd_RAX_04, sd_TKO_06
    .4byte  sd_SAN_T00, sd_JAN_9B, sd_HNY_07, sd_PKY_16, sd_MAH_01
    .4byte  0, sd_CHA_02, sd_EMI_0A, 0, 0
    .4byte  sd_DEL_03, 0, sd_GRA_04, sd_BAH_07, sd_RAX_10
    .4byte  sd_TKO_13, sd_SAN_T01, sd_JAN_BA, sd_HNY_07, sd_PKY_W03
    .4byte  0, 0, sd_CHA_16, sd_EMI_18, 0
    .4byte  0, sd_DEL_03, 0, sd_GRA_SU, 0
    .4byte  sd_RAX_W12, 0, sd_SAN_WIN00, sd_JAN_C, sd_HNY_L01
    .4byte  sd_PKY_WIN01, sd_MAH_23, sd_BM_7, sd_CHA_0D, 0
    .4byte  0, 0, sd_DEL_L00, 0, sd_GRA_W01
    .4byte  0, sd_RAX_W13, 0, sd_SAN_WIN01, sd_JAN_BA
    .4byte  0, sd_PKY_WIN02, sd_MAH_25, 0, sd_CHA_10
    .4byte  sd_EMI_24, 0, 0, 0, 0
    .4byte  0, 0, sd_RAX_W05, 0, sd_SAN_WIN03
    .4byte  0, 0, sd_PKY_W05, sd_MAH_26, 0
    .4byte  sd_CHA_13, sd_EMI_26, 0, 0, sd_DEL_WIN01
    .4byte  0, 0, 0, sd_RAX_W02, 0
    .4byte  0, 0, 0, 0, sd_MAH_27
    .4byte  0, sd_CHA_14, sd_EMI_14, 0, 0
    .4byte  0, 0, 0, 0, sd_RAX_W06
    .4byte  0, 0, 0, 0, 0
    .4byte  sd_MAH_28, 0, sd_CHA_15, sd_EMI_0A, 0
    .4byte  0, 0, 0, sd_GRA_01, sd_BAH_07
    .4byte  sd_RAX_W01, sd_TKO_17, sd_SAN_ENG, 0, sd_HNY_07
    .4byte  0, 0, 0, sd_CHA_01, sd_EMI_0E
    .4byte  0, 0, sd_DEL_03, 0, sd_GRA_00
    .4byte  0, sd_RAX_BA, sd_TKO_17, sd_SAN_21, 0
    .4byte  sd_HNY_12, sd_PKY_00, sd_MAH_03, 0, sd_CHA_0A
    .4byte  sd_EMI_0A, 0, 0, sd_DEL_03, 0
    .4byte  0, sd_BAH_07, sd_RAX_T00, sd_TKO_17, sd_SAN_11
    .4byte  0, sd_HNY_07, sd_PKY_W03, 0, 0
    .4byte  sd_CHA_0B, sd_EMI_0A, 0, 0, 0
    .4byte  0, 0, 0, 0, 0
    .4byte  sd_SAN_14, 0, sd_HNY_07, sd_PKY_W04, sd_MAH_13
    .4byte  0, sd_CHA_B, sd_EMI_0A, 0, 0
    .4byte  sd_DEL_06, 0, sd_GRA_W06, 0, 0
    .4byte  sd_TKO_17, sd_SAN_03, sd_JAN_TE, sd_HNY_L00, sd_PKY_W06
    .4byte  sd_MAH_22, 0, sd_CHA_B_OFF, sd_EMI_0A, 0
    .4byte  0, sd_DEL_04, 0, sd_GRA_08, sd_BAH_04
    .4byte  sd_RAX_24, sd_TKO_09, sd_SAN_20, 0, sd_HNY_DAM16
    .4byte  sd_PKY_05, sd_MAH_23, 0, sd_CHA_0C, sd_EMI_14
    .4byte  0, 0, sd_DEL_05, 0, 0
    .4byte  0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0
    .4byte  0, 0, 0, 0, 0
    .4byte  sd_GRA_10, sd_BAH_07, sd_RAX_14, sd_TKO_02, sd_SAN_11
    .4byte  sd_JAN_9B, sd_HNY_00, sd_PKY_03, sd_MAH_06, sd_BM_7
    .4byte  sd_CHA_01, sd_EMI_0A, 0, 0, sd_DEL_03
    .4byte  0

entry   blow_materials
    .byte   0, 3, 3, 3, 3, 1, 1, 2, 2, 2, 2, 2, 2, 3, 2, 2
    .byte   4, 3, 4, 4, 4, 2, 4, 4, 1, 1, 1, 1, 2, 2, 4, 4
    .byte   4, 4, 4, 4, 2, 2, 2, 3, 3, 4, 4, 5, 5, 1, 1, 1
    .byte   2, 2, 2, 2

# The sounds of a blow, four for each material: blocked, weak or strong, and not blocked, weak or
# strong. 1 to 4 are from blow_materials, 5 to 7 the weapons of RAXEL, PICKY and CHARLIE, 8 is for a
# blow at KUHN. Used by get_hit_sound.
entry   blow_sounds
    .4byte  0, 0, 0, 0, sd_Specialhit2e_22
    .4byte  sd_Specialhit2e_22, sd_Khit1_22, sd_Phit6_16, sd_Specialhit2e_22, sd_Specialhit2e_22
    .4byte  sd_Khit1_22, sd_Khit1_22, sd_Specialhit2e_22, sd_Specialhit2e_22, sd_Khit1_22
    .4byte  sd_Khit1_22, sd_Specialhit2e_22, sd_Specialhit2e_22, sd_Khit1_22, sd_Khit1_22
    .4byte  sd_Specialhit2e_22, sd_Specialhit2e_22, sd_GtrHit01_22, sd_GuiterFill3_11
        .4byte  sd_Specialhit2e_22
    .4byte  sd_Specialhit2e_22, sd_Khit1_22, sd_Khit1_22, sd_Specialhit2e_22, sd_Specialhit2e_22
    .4byte  sd_bicycle00_22, sd_bicycle00_22, sd_Specialhit2e_22, sd_Specialhit2e_22, sd_KuhnHit_22
    .4byte  sd_KuhnHit2_22, 0, 0, 0, 0

# Used by main_state_step.
entry   round_sounds
    .4byte  sd_01, sd_02, sd_03, sd_04, sd_05
    .4byte  sd_06, sd_07, sd_08, sd_09, sd_10
    .4byte  0

# Used by entry_step.
entry   choose_sounds
    .4byte  sd_GRA_W06, sd_BAH_17, sd_RAX_W09, sd_TKO_W00, sd_SAN_00
    .4byte  sd_JAN_7, sd_HNY_00, sd_PKY_26, sd_MAH_13, sd_BM_2
    .4byte  sd_CHA_00, sd_EMI_10, sd_KuhnHit2_22, sd_KuhnHit_22, sd_DEL_HE
    .4byte  sd_submission01_22

# Used by entry_step.
entry   choose_sounds_2
    .4byte  sd_GRA_YEAH00, sd_BAH_W31, sd_RAX_W02, sd_TKO_17, sd_SAN_23
    .4byte  sd_JAN_BA, sd_HNY_L01, sd_PKY_5, sd_MAH_19, sd_BM_2
    .4byte  sd_CHA_04, sd_EMI_1A, sd_KuhnHit2_22, sd_KuhnHit_22, sd_DEL_HE
    .4byte  sd_submission01_22

# Used by entry_step.
entry   choose_sounds_asia
    .4byte  sd_GRA_W06, sd_BAH_07, sd_RAX_W09, sd_TKO_17, sd_SAN_00
    .4byte  sd_JAN_7, sd_HNY_L01, sd_PKY_26, sd_MAH_13, sd_BM_2
    .4byte  sd_CHA_00, sd_EMI_0A, sd_KuhnHit2_22, sd_KuhnHit_22, sd_DEL_03
    .4byte  sd_submission01_22

entry   D_EE0C0
    .4byte  0x12345678
