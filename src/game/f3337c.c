/* FUNC 0x3337C 0x3C */
/* Three parameters: with five, the argument copies are scheduled differently. */
extern void pci_write(int, int, int, int, int, int);

/* Writes a word to the configuration space of a PCI device. Nothing calls it. */
void pci_write_word(int a, int b, int c)
{
    pci_write(b, a, 0, 0, c, 4);
}
