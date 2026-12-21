/* FUNC 0x73FF0 0x88 */
extern short heli_main_rotor, D_29290A, heli_tail_rotor, D_29290C;
extern int *D_274DB4[];
extern void object_draw(int *);

/* Moves and draws the moving objects of the stage. */
void stage_draw_objects(void)
{
    int i;
    int *p;

    heli_main_rotor += D_29290A;
    heli_tail_rotor += D_29290C;
    for (i = 0; i < 8; i++) {
        p = D_274DB4[i];
        if (*p != 0)
            object_draw(p);
    }
}
