/* FUNC 0x567AC 0x68 */
extern int polygon_ram_next;
extern void crom_bank(int);
extern void send_model(int);

/* Sends the models of a list, ended by a negative number, to the graphics board, behind the first
   0x10000 words. The loaded value is the call's argument (it is loaded into r3), which is why the
   pointer steps apart from the load instead of with lhau. */
void send_models(short *p)
{
    short v;

    crom_bank(1);
    polygon_ram_next = 0x10000;
    while ((v = *p++) >= 0)
        send_model(v);
    crom_bank(3);
}
