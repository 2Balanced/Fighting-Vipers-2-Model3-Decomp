/* FUNC 0x71098 0x84 */
typedef struct {
    char pad[0x3C];
    unsigned char b3c;     /* 0x3C */
} S_11F024;

extern S_11F024 D_11F024;
extern unsigned char D_4836FF[];
extern int D_580E28;

/* Fills D_4836FF[0..26]: 1 for entries 0 and 13-26, 0 for the rest; entry 4
   is 0 only while D_11F024.b3c is set and D_580E28 is a multiple of 8. */
void F_71098(void)
{
    int i;
    unsigned char *p = D_4836FF;

    for (i = 0; i <= 26; i++, p++) {
        switch (i) {
        case 0:
        case 13: case 14: case 15: case 16: case 17: case 18: case 19:
        case 20: case 21: case 22: case 23: case 24: case 25: case 26:
            *p = 1;
            break;
        case 4:
            if (D_11F024.b3c != 0 && (D_580E28 & 7) == 0)
                *p = 0;
            else
                *p = 1;
            break;
        default:
            *p = 0;
            break;
        }
    }
}
