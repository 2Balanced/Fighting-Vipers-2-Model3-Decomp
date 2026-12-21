/* RODATA 0xA1ED0 */
/* DATA 0x274A90 */
/* Names for the debug windows: fighters, bones, settings

   The list of fighters is older than the game: EMI is still called TECHNO, and the place of the
   first KUHN is held by DURAL. "hara" is the belly, "mune" the chest, "kubi" the neck, "kao"
   the face, "kata" the shoulder, "ude" the arm, "te" the hand, "kosi" the hips, "momo" the
   thigh, "sune" the shin, "asi" the foot, "buki" a weapon; l and r are left and right. */

char *chara_names[] = {
    "GRACE ", "BAHN  ", "RAXEL ", "TOKIO ", "SANMAN", "JANE  ", "HONEY ", "PICKY ", "MAHLER",
    "BM    ", "CHARLI", "TECHNO", "DURAL ", "KUHN  ", "DELSOL", "***   ",
};

char *bone_names[] = {
    "n_hara", "c_hara", "c_mune", "mune", "l_mune", "k_mune", "k_kubi", "c_kubi", "kubi",
    "l_kubi", "k_kao", "k_waki_l", "c_kata_l", "kata_l", "ude_l", "l_te_l", "n_te_l", "k_te_l",
    "k_buki_l", "n_buki_l", "STUDE_L", "n_kata_l", "c_arm_l", "arm_l", "l_arm_l", "STN_KATA_L",
    "k_waki_r", "c_kata_r", "kata_r", "ude_r", "l_te_r", "n_te_r", "k_te_r", "k_buki_r",
    "n_buki_r", "STN_UDE_R", "n_kata_r", "c_arm_r", "arm_r", "l_arm_r", "STN_KATA_R", "STDOU",
    "c_kosi", "kosi", "l_kosi", "k_hip_l", "c_momo_l", "momo_l", "sune_l", "l_asi_l",
    "k_asi_l", "k_toe_l", "STN_SUNE_L", "STN_MOMO_L", "k_hip_r", "c_momo_r", "momo_r",
    "sune_r", "l_asi_r", "k_asi_r", "k_toe_r", "STN_SUNE_R", "STN_MOMO_R", "STN_KOSI",
};

char *weapon_bone_names[] = {"N_k_buki_r", "N_n_buki_r"};

char *unit_names[] = {
    "hara", "mune", "kubi", "kao", "waki_r", "kata_r", "ude_r", "te_r", "waki_l", "kata_l",
    "ude_l", "te_l", "dou", "kosi", "hip_r", "momo_r", "sune_r", "asi_r", "toe_r", "hip_l",
    "momo_l", "sune_l", "asi_l", "toe_l", "buki_r", "buki_l", "buki2_r", "buki2_l",
};

char *mirror_bone_names[] = {
    "n_hara", "c_hara", "c_mune", "mune", "k_mune", "k_kubi", "kubi", "k_kao", "c_kosi",
    "k_buki", "n_buki",
};

/* The names of the parts on the right side. */
char *mirror_angle_pair_names[] = {
    "k_waki_r", "c_kata_r", "kata_r", "ude_r", "k_te_r", "k_buki_r", "n_buki_r", "c_momo_r",
    "momo_r", "k_hip_r", "sune_r", "k_asi_r", "k_toe_r",
};

char *mirror_place_pair_names[] = {"n_hara", "c_hara", "l_mune", "l_kubi", "l_te_r", "k_buki_r", "l_asi_r"};

char *x_rot_words[] = {"Nothng", "Negative", "Neg&0x8000", "const ZERO"};

char *mirror_sign_names[] = {"Nothng", "Neg X", "Neg Y", "Neg XY", "Neg Z", "Neg XZ", "Neg YZ", "Neg XYZ"};

char *mot_test_mode_names[] = {"ONCE", "REPEAT", "SETP", "SLOW", "BEFORE"};

char *mot_test_sync_names[] = {"NO SYNC", "SYNC", "REV SYNC"};
