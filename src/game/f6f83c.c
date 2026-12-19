/* FUNC 0x6F83C 0x84 */
typedef struct {
    short days;
    short hours;
    short minutes;
    short seconds;
} Time;

extern Time D_580B7C;

void F_6F83C(unsigned int t)
{
    D_580B7C.days = t / 4924800;
    D_580B7C.hours = (t / 205200) % 24;
    D_580B7C.minutes = (t / 3420) % 60;
    D_580B7C.seconds = (t / 57) % 60;
}
