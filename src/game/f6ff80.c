/* FUNC 0x6FF80 0xD4 */
typedef struct {
    char pad[0x264];
    int f264;
    int f268;
    int f26c;
    int f270;
} Rec;

typedef struct {
    int a;
    int b;
} Cnt;

typedef struct {
    unsigned char a;
    unsigned char b;
} Flg;

extern unsigned int D_58FD4C;
extern unsigned char D_58FD98;
extern Rec D_11F024;
extern unsigned char D_58145A;
extern Cnt D_58FD84;
extern Flg D_58FDB1;

void F_6FF80(void)
{
    Rec *r;

    if (D_58FD4C & 0xC00)
        return;
    r = &D_11F024;
    r->f264++;
    if (D_58FD98 <= 3)
        return;
    if (D_58FD4C & 0x3000000) {
        switch (D_58145A) {
        case 1:
        case 2:
            r->f268++;
            break;
        case 3:
            r->f26c++;
            break;
        }
        if (D_58FDB1.a != 0)
            D_58FD84.a++;
        if (D_58FDB1.b != 0)
            D_58FD84.b++;
    } else {
        r->f270++;
    }
}
