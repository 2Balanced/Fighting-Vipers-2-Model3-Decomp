/* FUNC 0x678AC 0x114 */
extern int D_5810C0, D_5810C4, D_5810C8, D_5810CC, D_5810D0, D_5810D4, D_5810D8;
extern int D_5810DC, D_5810E0, D_5810E4, D_5810E8;
extern float D_5810EC, D_5810F0, D_5810F4, D_5810F8;

/* The priority of the next node, 0 to 3. */
void view_set_priority(int x)
{
    D_5810C4 = x;
    D_5810C0 |= 0x20000000;
}

void F_678C8(int x)
{
    D_5810CC = x;
    D_5810C0 |= 0x20000000;
}

void F_678E4(int x)
{
    D_5810C8 = x;
    D_5810C0 |= 0x20000000;
}

void F_67900(int x)
{
    D_5810D0 = x;
    D_5810C0 |= 0x20000000;
}

void F_6791C(int x)
{
    D_5810D4 = x;
    D_5810C0 |= 0x20000000;
}

/* The part of the screen the next node draws to. Nothing calls it. */
void view_set_window(float a, float b, float c, float d)
{
    D_5810EC = a;
    D_5810F0 = b;
    D_5810F4 = c;
    D_5810F8 = d;
    D_5810C0 |= 3;
}

/* The angle of view of the next node. Nothing calls it. */
void view_set_angle(int x)
{
    D_5810D8 = x;
    D_5810C0 |= 0x10000000;
    D_5810C0 &= ~0x40000000;
}

/* The angle of view of the next node, by the angles of the four edges. Nothing calls it. */
void view_set_edge_angles(int a, int b, int c, int d)
{
    D_5810E0 = a;
    D_5810DC = b;
    D_5810E8 = c;
    D_5810E4 = d;
    D_5810C0 |= 0x50000000;
}
