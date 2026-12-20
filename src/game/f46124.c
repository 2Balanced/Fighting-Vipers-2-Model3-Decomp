/* FUNC 0x46124 0x40 */
typedef struct {
    char pad[0x70];
    unsigned int flags;    /* 0x70 */
} Obj;

register Obj *r15 asm("r15");
register Obj *r14 asm("r14");
extern Obj *D_7511C;
extern Obj *D_75120;
extern void apply_attack_hit(void);
extern void F_680A0(void);

void F_46124(void)
{
    r15 = D_7511C;
    r14 = D_75120;
    if (!(r15->flags & 0x400)) {
        apply_attack_hit();
        F_680A0();
    }
}
