/* FUNC 0x62144 0x6C */
typedef struct {
    char pad[4];
    void (*fn)(void);   /* 0x4 */
} Obj;

register Obj *cur asm("r12");
register void *g14 asm("r14");
register void *g15 asm("r15");

extern void *D_7511C, *D_75120;
extern void F_6221C(void);
extern void F_62390(void);

void F_62144(void)
{
    register void *s14 asm("r28") = g14;
    register void *s15 asm("r29") = g15;

    g14 = D_7511C;
    g15 = D_75120;
    F_6221C();
    cur->fn = F_62390;
    g14 = s14;
    g15 = s15;
}
