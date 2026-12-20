/* RODATA 0xA15E0 */
/* DATA 0x274948 */
/* Keeping the fighters apart and inside the arena

   The debug windows COLI_SUB and COLI_MOVE show most of these values. Their names there: OVER
   CTR and OVER RATIO, HANG HEIGHT and HANG WIDTH (where a flying fighter hangs on top of a
   wall), MAX 0 to 2, REMAIN CTR. The texts say what coli_set_direction found when it worked
   out the direction in which the two push each other: too close together (NOCALC LIM), one of
   them on the ground (NOCALC GRD), a throw (NAGE) or a jump (JUMP). */

int D_274948 = 15;

float D_27494C = 1.08;

float D_274950 = 0.3;

float D_274954 = 0.3;

float D_274958 = 5.0;

float D_27495C = 5.0;

float D_274960 = 5.0;

int D_274964 = 0;

char *D_274968 = "NOT CALC";

char *D_27496C = "NOCALC LIM";

char *D_274970 = "NOCALC GRD";

char *D_274974 = "NOCALC ATK";

char *D_274978 = "NAGE";

char *D_27497C = "REVISE";

char *D_274980 = "RIGHT_ANG";

char *D_274984 = "JUMP";

char *D_274988 = "ILLIGAL";

char *D_27498C = "DIFF";

char *D_274990 = "-----------";
