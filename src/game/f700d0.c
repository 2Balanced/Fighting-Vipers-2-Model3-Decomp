/* FUNC 0x700D0 0x88 */
typedef struct {
    char pad[0x440];
    int counts1[32];    /* 0x440 */
    int counts2[32];    /* 0x4c0 */
} DataType;

extern unsigned int D_58140C, D_5813F0;
extern DataType D_11F024;

void F_700D0(void)
{
    unsigned char i;
    unsigned int value;
    unsigned int limit = D_58140C;
    int flag = (D_5813F0 & 8) != 0;

    for (i = 0, value = 0x780; i <= 0x20; i++, value += 0x780) {
        if (value >= limit || i == 0x1f) {
            D_11F024.counts2[i]++;
            if (flag) D_11F024.counts1[i]++;
            i = 0x20;
        }
    }
}
