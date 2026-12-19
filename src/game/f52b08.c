/* FUNC 0x52B08 0x1EC */
typedef struct {
    char pad0[0x74];
    float *m;                      /* 0x74 */
    char pad78[0xA4 - 0x78];
} Node;                            /* 0xA4 */

typedef struct {
    Node node[64];
} Skel;

typedef struct {
    char pad0[0x6338];
    float m6338[2][28][12];        /* 0x6338 */
} Player;

register Player *g asm("r14");

void F_52B08(Skel *p, int n)
{
    p->node[0].m = 0;
    p->node[1].m = g->m6338[n][0];
    p->node[2].m = 0;
    p->node[3].m = 0;
    p->node[4].m = 0;
    p->node[5].m = g->m6338[n][1];
    p->node[6].m = g->m6338[n][2];
    p->node[7].m = 0;
    p->node[8].m = 0;
    p->node[9].m = 0;
    p->node[10].m = g->m6338[n][3];
    p->node[11].m = g->m6338[n][8];
    p->node[12].m = 0;
    p->node[13].m = 0;
    p->node[14].m = 0;
    p->node[15].m = 0;
    p->node[16].m = 0;
    p->node[17].m = g->m6338[n][11];
    p->node[18].m = g->m6338[n][26];
    p->node[19].m = g->m6338[n][27];
    p->node[20].m = g->m6338[n][10];
    p->node[21].m = 0;
    p->node[22].m = 0;
    p->node[23].m = 0;
    p->node[24].m = 0;
    p->node[25].m = g->m6338[n][9];
    p->node[26].m = g->m6338[n][4];
    p->node[27].m = 0;
    p->node[28].m = 0;
    p->node[29].m = 0;
    p->node[30].m = 0;
    p->node[31].m = 0;
    p->node[32].m = g->m6338[n][7];
    p->node[33].m = g->m6338[n][24];
    p->node[34].m = g->m6338[n][25];
    p->node[35].m = g->m6338[n][6];
    p->node[36].m = 0;
    p->node[37].m = 0;
    p->node[38].m = 0;
    p->node[39].m = 0;
    p->node[40].m = g->m6338[n][5];
    p->node[41].m = g->m6338[n][12];
    p->node[42].m = 0;
    p->node[43].m = 0;
    p->node[44].m = 0;
    p->node[45].m = g->m6338[n][19];
    p->node[46].m = 0;
    p->node[47].m = 0;
    p->node[48].m = 0;
    p->node[49].m = 0;
    p->node[50].m = g->m6338[n][22];
    p->node[51].m = g->m6338[n][23];
    p->node[52].m = g->m6338[n][21];
    p->node[53].m = g->m6338[n][20];
    p->node[54].m = g->m6338[n][14];
    p->node[55].m = 0;
    p->node[56].m = 0;
    p->node[57].m = 0;
    p->node[58].m = 0;
    p->node[59].m = g->m6338[n][17];
    p->node[60].m = g->m6338[n][18];
    p->node[61].m = g->m6338[n][16];
    p->node[62].m = g->m6338[n][15];
    p->node[63].m = g->m6338[n][13];
}
