/* FUNC 0x39224 0x9C */
extern void store_motion_names(void);
extern void F_3F5FC(void);
extern void F_3F68C(int, int);

typedef struct {
    char pad[0x24];
    short field_0x24;
    char pad2[0x2d - 0x26];
    unsigned char field_0x2d;
    unsigned char field_0x2e;
    unsigned char field_0x2f;
} Obj;

extern unsigned int D_11F020;
extern Obj *D_79F58[];

void F_39224(void)
{
    int i;

    store_motion_names();
    F_3F5FC();
    F_3F68C(0x14, 1);
    for (i = 0; i < D_11F020; i++) {
        D_79F58[i]->field_0x2f = 0;
        D_79F58[i]->field_0x24 = i;
    }
    D_79F58[0]->field_0x2e = 2;
    D_79F58[0]->field_0x2f = 1;
    D_79F58[0]->field_0x2d = 1;
}
