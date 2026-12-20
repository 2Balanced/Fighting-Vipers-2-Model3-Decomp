/* FUNC 0x333B8 0x3C */
extern int pci_read_r3(int, int, int, int, int, int);

/* Reads a word from the configuration space of a PCI device. Nothing calls it. */
int pci_read_word(int a, int b)
{
    return pci_read_r3(b, a, 0, 0, 0, 4);
}
