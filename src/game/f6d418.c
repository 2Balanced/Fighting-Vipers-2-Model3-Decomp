/* FUNC 0x6D418 0x18 */
typedef struct {
    char pad[0x32];
    unsigned char flag;   /* 0x32 */
} D_120520_T;

extern D_120520_T D_120520;

void F_6D418(void)
{
    D_120520.flag ^= 1;
}
