/* FUNC 0x636FC 0x58 */
typedef struct {
    char pad[0xAC];
    unsigned char field_AC;
} Obj;

register Obj *cur asm("r12");

extern int F_6475C(int);
extern int F_62F50(int, int);

int F_636FC(int arg)
{
    int result = arg;
    if (arg & 0x100000) {
        int val = F_6475C(arg);
        unsigned int a = (unsigned char)(val & 0xFF);
        unsigned int b = cur->field_AC;
        if (a < b) {
            result = F_62F50(arg, 12);
        }
    }
    return result;
}
