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
    .4byte  sd_all_sound_off_text, sd_bgm_off_text, sd_se_off_text, sd_pause_text, sd_bgm_volume_text
    .4byte  sd_fade_out_text, sd_dspcc_def_text, sd_dspcc_on_text, sd_cv_off_text, sd_cv_off_2p_text
    .4byte  sd_choose_text, sd_western_text, sd_nightcall_text, sd_ravin_text, sd_lsd_text
    .4byte  sd_inspire_text, sd_nonstopbass_text, sd_beginning_text, sd_continue_text, sd_gameover_text
    .4byte  sd_braincreanser_text, sd_deeper_text, sd_tripback_text, sd_3rdsignal_text
    .4byte  sd_underthesun_text, sd_ending_text, sd_goodnoise_text, sd_thenextphase_text
    .4byte  sd_ufodiner_text, sd_porkerface_text, sd_gra_0_base_text, sd_gra_0_text, sd_gra_7_text
    .4byte  sd_gra_8_text, sd_gra_00_text, sd_gra_01_text, sd_gra_02_text, sd_gra_04_text
    .4byte  sd_gra_08_text, sd_gra_10_text, sd_gra_13_text, sd_gra_26_text, sd_gra_su_text
    .4byte  sd_gra_w01_text, sd_gra_w06_text, sd_gra_yah_text, sd_gra_yeah00_text, sd_gra_0_2p_base_text
    .4byte  sd_gra_0_2p_text, sd_gra_7_2p_text, sd_gra_8_2p_text, sd_gra_00_2p_text, sd_gra_01_2p_text
    .4byte  sd_gra_02_2p_text, sd_gra_04_2p_text, sd_gra_08_2p_text, sd_gra_10_2p_text
    .4byte  sd_gra_13_2p_text, sd_gra_26_2p_text, sd_gra_su_2p_text, sd_gra_w01_2p_text
    .4byte  sd_gra_w06_2p_text, sd_gra_yah_2p_text, sd_gra_yeah00_2p_text, sd_pky_5_base_text
    .4byte  sd_pky_5_text, sd_pky_00_text, sd_pky_03_text, sd_pky_05_text, sd_pky_06_text
    .4byte  sd_pky_16_text, sd_pky_19_text, sd_pky_26_text, sd_pky_win01_text, sd_pky_win02_text
    .4byte  sd_pky_w02_text, sd_pky_w03_text, sd_pky_w04_text, sd_pky_w05_text, sd_pky_w06_text
    .4byte  sd_pky_5_2p_base_text, sd_pky_5_2p_text, sd_pky_00_2p_text, sd_pky_03_2p_text
    .4byte  sd_pky_05_2p_text, sd_pky_06_2p_text, sd_pky_16_2p_text, sd_pky_19_2p_text
    .4byte  sd_pky_26_2p_text, sd_pky_win01_2p_text, sd_pky_win02_2p_text, sd_pky_w02_2p_text
    .4byte  sd_pky_w03_2p_text, sd_pky_w04_2p_text, sd_pky_w05_2p_text, sd_pky_w06_2p_text
    .4byte  sd_jan_0_base_text, sd_jan_0_text, sd_jan_3_text, sd_jan_6_text, sd_jan_7_text
    .4byte  sd_jan_8_text, sd_jan_9a_text, sd_jan_9b_text, sd_jan_a_text, sd_jan_ba_text, sd_jan_c_text
    .4byte  sd_jan_d_text, sd_jan_i_text, sd_jan_te_text, sd_jan_0_2p_base_text, sd_jan_0_2p_text
    .4byte  sd_jan_3_2p_text, sd_jan_6_2p_text, sd_jan_7_2p_text, sd_jan_8_2p_text, sd_jan_9a_2p_text
    .4byte  sd_jan_9b_2p_text, sd_jan_a_2p_text, sd_jan_ba_2p_text, sd_jan_c_2p_text, sd_jan_d_2p_text
    .4byte  sd_jan_i_2p_text, sd_jan_te_2p_text, sd_rax_8_base_text, sd_rax_8_text, sd_rax_04_text
    .4byte  sd_rax_06_text, sd_rax_07_text, sd_rax_10_text, sd_rax_14_text, sd_rax_20_text
    .4byte  sd_rax_24_text, sd_rax_t00_text, sd_rax_t02_text, sd_rax_w01_text, sd_rax_w02_text
    .4byte  sd_rax_w05_text, sd_rax_w06_text, sd_rax_w09_text, sd_rax_w12_text, sd_rax_w13_text
    .4byte  sd_rax_ba_text, sd_rax_8_2p_base_text, sd_rax_8_2p_text, sd_rax_04_2p_text
    .4byte  sd_rax_06_2p_text, sd_rax_07_2p_text, sd_rax_10_2p_text, sd_rax_14_2p_text
    .4byte  sd_rax_20_2p_text, sd_rax_24_2p_text, sd_rax_t00_2p_text, sd_rax_t02_2p_text
    .4byte  sd_rax_w01_2p_text, sd_rax_w02_2p_text, sd_rax_w05_2p_text, sd_rax_w06_2p_text
    .4byte  sd_rax_w09_2p_text, sd_rax_w12_2p_text, sd_rax_w13_2p_text, sd_rax_ba_2p_text
    .4byte  sd_san_00_base_text, sd_san_00_text, sd_san_01_text, sd_san_03_text, sd_san_06_text
    .4byte  sd_san_07_text, sd_san_11_text, sd_san_14_text, sd_san_20_text, sd_san_21_text
    .4byte  sd_san_23_text, sd_san_eng_text, sd_san_t00_text, sd_san_t01_text, sd_san_t02_text
    .4byte  sd_san_t03_text, sd_san_win00_text, sd_san_win01_text, sd_san_win03_text
    .4byte  sd_san_00_2p_base_text, sd_san_00_2p_text, sd_san_01_2p_text, sd_san_03_2p_text
    .4byte  sd_san_06_2p_text, sd_san_07_2p_text, sd_san_11_2p_text, sd_san_14_2p_text
    .4byte  sd_san_20_2p_text, sd_san_21_2p_text, sd_san_23_2p_text, sd_san_eng_2p_text
    .4byte  sd_san_t00_2p_text, sd_san_t01_2p_text, sd_san_t02_2p_text, sd_san_t03_2p_text
    .4byte  sd_san_win00_2p_text, sd_san_win01_2p_text, sd_san_win03_2p_text, sd_bm_1_base_text
    .4byte  sd_bm_1_text, sd_bm_2_text, sd_bm_3_text, sd_bm_4_text, sd_bm_5_text, sd_bm_6_text
    .4byte  sd_bm_7_text, sd_bm_8_text, sd_bm_1_2p_base_text, sd_bm_1_2p_text, sd_bm_2_2p_text
    .4byte  sd_bm_3_2p_text, sd_bm_4_2p_text, sd_bm_5_2p_text, sd_bm_6_2p_text, sd_bm_7_2p_text
    .4byte  sd_bm_8_2p_text, sd_mah_00_base_text, sd_mah_00_text, sd_mah_01_text, sd_mah_03_text
    .4byte  sd_mah_04_text, sd_mah_05_text, sd_mah_06_text, sd_mah_09_text, sd_mah_12_text
    .4byte  sd_mah_13_text, sd_mah_19_text, sd_mah_22_text, sd_mah_23_text, sd_mah_25_text
    .4byte  sd_mah_26_text, sd_mah_27_text, sd_mah_28_text, sd_mah_00_2p_base_text, sd_mah_00_2p_text
    .4byte  sd_mah_01_2p_text, sd_mah_03_2p_text, sd_mah_04_2p_text, sd_mah_05_2p_text
    .4byte  sd_mah_06_2p_text, sd_mah_09_2p_text, sd_mah_12_2p_text, sd_mah_13_2p_text
    .4byte  sd_mah_19_2p_text, sd_mah_22_2p_text, sd_mah_23_2p_text, sd_mah_25_2p_text
    .4byte  sd_mah_26_2p_text, sd_mah_27_2p_text, sd_mah_28_2p_text, sd_cha_00_base_text, sd_cha_00_text
    .4byte  sd_cha_01_text, sd_cha_02_text, sd_cha_03_text, sd_cha_04_text, sd_cha_05_text
    .4byte  sd_cha_08_text, sd_cha_09_text, sd_cha_0a_text, sd_cha_0b_text, sd_cha_0c_text
    .4byte  sd_cha_0d_text, sd_cha_10_text, sd_cha_11_text, sd_cha_12_text, sd_cha_13_text
    .4byte  sd_cha_14_text, sd_cha_15_text, sd_cha_16_text, sd_cha_b_text, sd_cha_b_off_text
    .4byte  sd_cha_b1_text, sd_cha_b1_off_text, sd_cha_00_2p_base_text, sd_cha_00_2p_text
    .4byte  sd_cha_01_2p_text, sd_cha_02_2p_text, sd_cha_03_2p_text, sd_cha_04_2p_text
    .4byte  sd_cha_05_2p_text, sd_cha_08_2p_text, sd_cha_09_2p_text, sd_cha_0a_2p_text
    .4byte  sd_cha_0b_2p_text, sd_cha_0c_2p_text, sd_cha_0d_2p_text, sd_cha_10_2p_text
    .4byte  sd_cha_11_2p_text, sd_cha_12_2p_text, sd_cha_13_2p_text, sd_cha_14_2p_text
    .4byte  sd_cha_15_2p_text, sd_cha_16_2p_text, sd_cha_b_2p_text, sd_cha_b_off_2p_text
    .4byte  sd_cha_b1_2p_text, sd_cha_b1_off_2p_text, sd_tittle_text, sd_tittle_2_text, sd_select_text
    .4byte  sd_round_text, sd_01_text, sd_02_text, sd_03_text, sd_04_text, sd_05_text, sd_06_text
    .4byte  sd_07_text, sd_08_text, sd_09_text, sd_10_text, sd_actionbigine_text, sd_go_text, sd_ko_text
    .4byte  sd_draw2_text, sd_gameover_text_2, sd_perfect_text, sd_great_text, sd_ok_text, sd_wins_text
    .4byte  sd_youlose_text, sd_timeisup_text, sd_timeover_text, sd_hit_03_text, sd_hit07_text
    .4byte  sd_hit09_22_text, sd_khit1_22_text, sd_khit6_22_text, sd_phit4_22_text, sd_phit6_16_text
    .4byte  sd_slap_22_text, sd_newhit_01_text, sd_summer_03_text, sd_submission01_22_text
    .4byte  sd_submission01_8_text, sd_specialhit4e_22_text, sd_specialhit2e_22_text
    .4byte  sd_bicycle00_22_text, sd_stab_01_text, sd_murder_01_text, sd_murder_02_text
    .4byte  sd_kuhnhit_22_text, sd_kuhnhit2_22_text, sd_scrape00_22_text, sd_bahnwall00_22_text
    .4byte  sd_oshiri_text, sd_oshiri2_text, sd_beam16_text, sd_ax16_text, sd_punchd_2_22_text
    .4byte  sd_panel_11_text, sd_armer1e_22_text, sd_armer3e_22_text, sd_armer4e_22_text
    .4byte  sd_bakuten1_22_text, sd_glass1e_22_text, sd_kaiten1_22_text, sd_motion4e_44_text
    .4byte  sd_net1e_22_text, sd_net2e_22_text, sd_wallbreak1e_22_text, sd_armerbreak01_text
    .4byte  sd_fencefall00_text, sd_fire_16k_text, sd_fire_16k_off_text, sd_harrier00_off16_text
    .4byte  sd_harrier01_pass16_text, sd_volcano00_16k_text, sd_volcano00_16k_off_text
    .4byte  sd_explosion00_16_text, sd_explosion01_16_text, sd_down05_16_text, sd_cannon02_16_text
    .4byte  sd_water00_16_text, sd_bigswing1_16_text, sd_bigswing2_16_text, sd_fallinmagma_16_text
    .4byte  sd_chainfall00_16_text, sd_explosion_03_text, sd_woodfall00_16_text, sd_woodfall01_16_text
    .4byte  sd_harrier_idling16_text, sd_harrier_idling16_off_text, sd_heli_16_text, sd_heli_16_off_text
    .4byte  sd_sign_16_text, sd_select_16_text, sd_loading00_11_text, sd_ketsu_00_text
    .4byte  sd_sonic00_11_text, sd_sonic02_11_text, sd_sonic03_16_text, sd_whiteout_01_text
    .4byte  sd_friction1_11_text, sd_friction3_16_text, sd_bigfall_16_text, sd_charie_ride01_text
    .4byte  sd_waterfall00_22_text, sd_waterfall00_22_off_text, sd_gusts01_text, sd_gusts01_off_text
    .4byte  sd_truckroll22_text, sd_scream22_text, sd_satellite_22k_text, sd_space01_22k_text
    .4byte  sd_space01_22k_off_text, sd_mountainexplo22_text, sd_mountainexplo2_22_text, sd_trex02_text
    .4byte  sd_musium1_22_text, sd_musium2_16_text, sd_thunder1_22_text, sd_thunder2_22_text
    .4byte  sd_strike_16_text, sd_bike22_text, sd_guitarfill16_text, sd_guitarfill1_11_text
    .4byte  sd_guiterfill3_11_text, sd_gtrhit01_22_text, sd_gtrhit02_22_text, sd_bowling22_text
    .4byte  sd_bowling22_off_text, sd_segalogo_22_text, sd_jglwin1_22_text, sd_tko_01_base_text
    .4byte  sd_tko_01_text, sd_tko_02_text, sd_tko_05_text, sd_tko_06_text, sd_tko_07_text
    .4byte  sd_tko_09_text, sd_tko_13_text, sd_tko_14_text, sd_tko_17_text, sd_tko_w00_text
    .4byte  sd_tko_w02_text, sd_tko_w04_text, sd_tko_w05_text, sd_tko_w09_text, sd_tko_w10_text
    .4byte  sd_tko_d5s01_text, sd_tko_d5s02_text, sd_tko_d5s03_text, sd_tko_d5s04_text
    .4byte  sd_tko_d5s05_text, sd_tko_01_2p_base_text, sd_tko_01_2p_text, sd_tko_02_2p_text
    .4byte  sd_tko_05_2p_text, sd_tko_06_2p_text, sd_tko_07_2p_text, sd_tko_09_2p_text
    .4byte  sd_tko_13_2p_text, sd_tko_14_2p_text, sd_tko_17_2p_text, sd_tko_w00_2p_text
    .4byte  sd_tko_w02_2p_text, sd_tko_w04_2p_text, sd_tko_w05_2p_text, sd_tko_w09_2p_text
    .4byte  sd_tko_w10_2p_text, sd_tko_d5s01_2p_text, sd_tko_d5s02_2p_text, sd_tko_d5s03_2p_text
    .4byte  sd_tko_d5s04_2p_text, sd_tko_d5s05_2p_text, sd_hny_00_base_text, sd_hny_00_text
    .4byte  sd_hny_02_text, sd_hny_03_text, sd_hny_04_text, sd_hny_07_text, sd_hny_08_text
    .4byte  sd_hny_12_text, sd_hny_13_text, sd_hny_14_text, sd_hny_15_text, sd_hny_17_text
    .4byte  sd_hny_dam16_text, sd_hny_l00_text, sd_hny_l01_text, sd_hny_w00_text, sd_hny_w01_text
    .4byte  sd_hny_w03_text, sd_hny_00_2p_base_text, sd_hny_00_2p_text, sd_hny_02_2p_text
    .4byte  sd_hny_03_2p_text, sd_hny_04_2p_text, sd_hny_07_2p_text, sd_hny_08_2p_text, sd_hny_10_text
    .4byte  sd_hny_13_2p_text, sd_hny_14_2p_text, sd_hny_15_2p_text, sd_hny_17_2p_text
    .4byte  sd_hny_dam16_2p_text, sd_hny_l00_2p_text, sd_hny_l01_2p_text, sd_hny_w00_2p_text
    .4byte  sd_hny_w01_2p_text, sd_hny_w03_2p_text, sd_bah_8_base_text, sd_bah_8_text, sd_bah_00_text
    .4byte  sd_bah_01_text, sd_bah_04_text, sd_bah_07_text, sd_bah_10_text, sd_bah_17_text
    .4byte  sd_bah_w07_text, sd_bah_w16_text, sd_bah_w17_text, sd_bah_w20_text, sd_bah_w26_text
    .4byte  sd_bah_w27_text, sd_bah_w29_text, sd_bah_w30_text, sd_bah_w31_text, sd_bah_8_2p_base_text
    .4byte  sd_bah_8_2p_text, sd_bah_00_2p_text, sd_bah_01_2p_text, sd_bah_04_2p_text, sd_bah_07_2p_text
    .4byte  sd_bah_10_2p_text, sd_bah_17_2p_text, sd_bah_w07_2p_text, sd_bah_w16_2p_text
    .4byte  sd_bah_w17_2p_text, sd_bah_w20_2p_text, sd_bah_w26_2p_text, sd_bah_w27_2p_text
    .4byte  sd_bah_w29_2p_text, sd_bah_w30_2p_text, sd_bah_w31_2p_text, sd_emi_00_base_text
    .4byte  sd_emi_00_text, sd_emi_01_text, sd_emi_02_text, sd_emi_09_text, sd_emi_0a_text
    .4byte  sd_emi_0b_text, sd_emi_0c_text, sd_emi_0d_text, sd_emi_0e_text, sd_emi_10_text
    .4byte  sd_emi_11_text, sd_emi_13_text, sd_emi_14_text, sd_emi_17_text, sd_emi_18_text
    .4byte  sd_emi_1a_text, sd_emi_1d_text, sd_emi_1e_text, sd_emi_20_text, sd_emi_21_text
    .4byte  sd_emi_24_text, sd_emi_25_text, sd_emi_26_text, sd_emi_27_text, sd_emi_28_text
    .4byte  sd_emi_00_2p_base_text, sd_emi_00_2p_text, sd_emi_01_2p_text, sd_emi_02_2p_text
    .4byte  sd_emi_09_2p_text, sd_emi_0a_2p_text, sd_emi_0c_2p_text, sd_emi_0b_2p_text
    .4byte  sd_emi_0d_2p_text, sd_emi_0e_2p_text, sd_emi_10_2p_text, sd_emi_11_2p_text
    .4byte  sd_emi_13_2p_text, sd_emi_14_2p_text, sd_emi_17_2p_text, sd_emi_18_2p_text
    .4byte  sd_emi_1a_2p_text, sd_emi_1d_2p_text, sd_emi_1e_2p_text, sd_emi_20_2p_text
    .4byte  sd_emi_21_2p_text, sd_emi_24_2p_text, sd_emi_25_2p_text, sd_emi_26_2p_text
    .4byte  sd_emi_27_2p_text, sd_emi_28_2p_text, sd_del_03_base_text, sd_del_03_text, sd_del_04_text
    .4byte  sd_del_05_text, sd_del_06_text, sd_del_h_text, sd_del_m_text, sd_del_l_text
    .4byte  sd_del_sun00_text, sd_del_sun01_text, sd_del_c01_text, sd_del_he_text, sd_del_l00_text
    .4byte  sd_del_win00_text, sd_del_win01_text, sd_del_t_text, sd_del_w00_text, sd_del_w01_text
    .4byte  sd_del_w02_text, sd_del_w03_text, sd_del_03_2p_base_text, sd_del_03_2p_text
    .4byte  sd_del_04_2p_text, sd_del_05_2p_text, sd_del_06_2p_text, sd_del_h_2p_text, sd_del_m_2p_text
    .4byte  sd_del_l_2p_text, sd_del_sun00_2p_text, sd_del_sun01_2p_text, sd_del_c01_2p_text
    .4byte  sd_del_he_2p_text, sd_del_l00_2p_text, sd_del_win00_2p_text, sd_del_win01_2p_text
    .4byte  sd_del_t_2p_text, sd_del_w00_2p_text, sd_del_w01_2p_text, sd_del_w02_2p_text
    .4byte  sd_del_w03_2p_text

# Used by apply_attack_hit.
entry   hit_sound_lists
    .4byte  hit_sounds_0, hit_sounds_0, hit_sounds_2, hit_sounds_3, hit_sounds_4, hit_sounds_5
    .4byte  hit_sounds_6, hit_sounds_7, hit_sounds_8, hit_sounds_9

entry   hit_sounds_8
    .4byte  sd_Murder_01, 0

entry   hit_sounds_9
    .4byte  sd_summer_03, sd_Murder_01, sd_Murder_02, 0

entry   hit_sounds_0
    .4byte  sd_Specialhit4e_22, sd_Specialhit2e_22, sd_Khit1_22, 0

entry   hit_sounds_6
    .4byte  sd_Phit6_16, sd_oshiri, 0

entry   hit_sounds_3
    .4byte  sd_Ax16, 0

entry   hit_sounds_4
    .4byte  sd_Newhit_01, 0

entry   hit_sounds_5
    .4byte  sd_Newhit_01, sd_oshiri2, 0

entry   hit_sounds_2
    .4byte  sd_Slap_22, 0

entry   hit_sounds_7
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

entry   unused_12345678
    .4byte  0x12345678
