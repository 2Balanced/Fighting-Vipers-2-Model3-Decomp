/* FUNC 0x52B08 0x1EC */
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

/* Tells every bone where its matrix goes: set n of the fighter's 28 matrices. */
void skeleton_set_matrices(Node *p, int n)
{
    p->mtx = 0;
    p[1].mtx = g->mtx[n][0];
    p[2].mtx = 0;
    p[3].mtx = 0;
    p[4].mtx = 0;
    p[5].mtx = g->mtx[n][1];
    p[6].mtx = g->mtx[n][2];
    p[7].mtx = 0;
    p[8].mtx = 0;
    p[9].mtx = 0;
    p[10].mtx = g->mtx[n][3];
    p[11].mtx = g->mtx[n][8];
    p[12].mtx = 0;
    p[13].mtx = 0;
    p[14].mtx = 0;
    p[15].mtx = 0;
    p[16].mtx = 0;
    p[17].mtx = g->mtx[n][11];
    p[18].mtx = g->mtx[n][26];
    p[19].mtx = g->mtx[n][27];
    p[20].mtx = g->mtx[n][10];
    p[21].mtx = 0;
    p[22].mtx = 0;
    p[23].mtx = 0;
    p[24].mtx = 0;
    p[25].mtx = g->mtx[n][9];
    p[26].mtx = g->mtx[n][4];
    p[27].mtx = 0;
    p[28].mtx = 0;
    p[29].mtx = 0;
    p[30].mtx = 0;
    p[31].mtx = 0;
    p[32].mtx = g->mtx[n][7];
    p[33].mtx = g->mtx[n][24];
    p[34].mtx = g->mtx[n][25];
    p[35].mtx = g->mtx[n][6];
    p[36].mtx = 0;
    p[37].mtx = 0;
    p[38].mtx = 0;
    p[39].mtx = 0;
    p[40].mtx = g->mtx[n][5];
    p[41].mtx = g->mtx[n][12];
    p[42].mtx = 0;
    p[43].mtx = 0;
    p[44].mtx = 0;
    p[45].mtx = g->mtx[n][19];
    p[46].mtx = 0;
    p[47].mtx = 0;
    p[48].mtx = 0;
    p[49].mtx = 0;
    p[50].mtx = g->mtx[n][22];
    p[51].mtx = g->mtx[n][23];
    p[52].mtx = g->mtx[n][21];
    p[53].mtx = g->mtx[n][20];
    p[54].mtx = g->mtx[n][14];
    p[55].mtx = 0;
    p[56].mtx = 0;
    p[57].mtx = 0;
    p[58].mtx = 0;
    p[59].mtx = g->mtx[n][17];
    p[60].mtx = g->mtx[n][18];
    p[61].mtx = g->mtx[n][16];
    p[62].mtx = g->mtx[n][15];
    p[63].mtx = g->mtx[n][13];
}
