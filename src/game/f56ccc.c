/* FUNC 0x56CCC 0x68 */
extern int D_580D44;
extern void crom_bank(int);
extern void send_model(int);

/* The same as send_models for the window POLYGON_TEST, to the beginning of the polygon memory. */
void send_test_models(short *p)
{
    short v;

    crom_bank(1);
    D_580D44 = 0;
    while ((v = *p++) >= 0)
        send_model(v);
    crom_bank(3);
}
