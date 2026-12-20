/* RODATA 0xA2390 */
/* DATA 0x274D14 */
/* Names of the 32 parts of a fighter

   These are the parts that are drawn, each with a model of its own; the skeleton has more bones
   than that. After the names D_274D94, the records of the two players. */

typedef struct {
    char pad[0x14];
    int count;                      /* 0x14 */
    char pad2[0x2378 - 0x18];
    void *a;                        /* 0x2378 */
    void *b;                        /* 0x237C */
} Obj;

extern Obj D_700500[];
extern Obj D_707500[];

char *D_274D14[] = {
    "MUNE_1", "MUNE_2", "KAO", "KATA_R_1", "KATA_R_2", "UDE_R_1", "UDE_R_2", "TE_R",
    "KATA_L_1", "KATA_L_2", "UDE_L_1", "UDE_L_2", "TE_L", "KOSI", "MOMO_R_1", "MOMO_R_2",
    "MOMO_R_3", "HIZA_R_1", "HIZA_R_2", "ASI_R", "TOE_R", "MOMO_L_1", "MOMO_L_2", "MOMO_L_3",
    "HIZA_L_1", "HIZA_L_2", "ASI_L", "TOE_L", "BUKI_R", "BUKI2_R", "BUKI_L", "BUKI2_L",
};

Obj *D_274D94[] = {D_700500, D_707500};
