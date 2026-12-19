/* FUNC 0x6C230 0xEC */
/* RODATA 0xB26F8 */
typedef struct {
    int a;
    float f;
    float g;
} Rec;

extern unsigned char D_58FD9F;
extern Rec D_75E5C[], D_75FA0[];
extern char D_48324C[], D_483188[];
extern void F_6C31C(int, char *, float, float);
extern void F_6C818(int, char *);

void F_6C230(void)
{
    if (D_75E5C[D_58FD9F].f > 0.1) {
        F_6C31C(6, D_48324C, D_75E5C[D_58FD9F].f, D_75E5C[D_58FD9F].g);
        F_6C818(D_75E5C[D_58FD9F].a, D_48324C);
    }
    if (D_75FA0[D_58FD9F].f > 0.1) {
        F_6C31C(6, D_483188, D_75FA0[D_58FD9F].f, D_75FA0[D_58FD9F].g);
        F_6C818(D_75FA0[D_58FD9F].a, D_483188);
    }
}
