/* FUNC 0x333B8 0x3C */
extern int pci_read_r3(int, int, int, int, int, int);

int F_333B8(int a, int b)
{
    return pci_read_r3(b, a, 0, 0, 0, 4);
}
