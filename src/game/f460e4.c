/* FUNC 0x460E4 0x40 */
typedef struct {
    char pad[0x70];
    unsigned int flags;      /* 0x70 */
} S_75120;

typedef struct {
    char pad[0];
} S_7511C;

register S_75120 *r15 asm("r15");
register S_7511C *r14 asm("r14");

extern S_75120 *D_75120;
extern S_7511C *D_7511C;
extern void apply_attack_hit(void);
extern void F_680A0(void);

void F_460E4(void)
{
    r15 = D_75120;
    r14 = D_7511C;
    if (!(r15->flags & 0x400)) {
        apply_attack_hit();
        F_680A0();
    }
}
