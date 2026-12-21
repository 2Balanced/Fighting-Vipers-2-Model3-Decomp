/* RODATA 0xA15E0 */
/* DATA 0x274948 */
/* Keeping the fighters apart and inside the arena

   The debug windows COLI_SUB and COLI_MOVE show most of these values. Their names there: OVER
   CTR and OVER RATIO, HANG HEIGHT and HANG WIDTH (where a flying fighter hangs on top of a
   wall), MAX 0 to 2, REMAIN CTR. The texts say what coli_set_direction found when it worked
   out the direction in which the two push each other: too close together (NOCALC LIM), one of
   them guards (NOCALC GRD), a throw (NAGE) or a jump (JUMP). */

int coli_over_ctr = 15;

float coli_over_ratio = 1.08;

float hang_height = 0.3;

float hang_width = 0.3;

float max_distance_0 = 5.0;

float max_distance_1 = 5.0;

float max_distance_2 = 5.0;

int remain_ctr = 0;

char *dir_not_calc = "NOT CALC";

char *dir_nocalc_lim = "NOCALC LIM";

char *dir_nocalc_grd = "NOCALC GRD";

char *dir_nocalc_atk = "NOCALC ATK";

char *dir_nage = "NAGE";

char *dir_revise = "REVISE";

char *dir_right_ang = "RIGHT_ANG";

char *dir_jump = "JUMP";

char *dir_illigal = "ILLIGAL";

char *dir_diff = "DIFF";

char *dir_none = "-----------";
