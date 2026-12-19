/* FUNC 0x45D00 0x6C */
typedef struct {
    char pad[0xE80];
    void *f0E80;                    /* 0xE80 */
    void *f0E84;                    /* 0xE84 */
} G;

register G *g14 asm("r14");
register G *g15 asm("r15");

extern void *F_45D6C(void *, void *);
extern void *F_45EA0(void *, void *);
extern void F_45B14(void);
extern void F_4601C(void *, void *);

void F_45D00(void)
{
    g14->f0E80 = F_45D6C(g14, g15);
    g15->f0E80 = F_45D6C(g15, g14);
    g14->f0E84 = F_45EA0(g14, g15);
    g15->f0E84 = F_45EA0(g15, g14);
    F_45B14();
    F_4601C(g14->f0E84, g15->f0E84);
}
