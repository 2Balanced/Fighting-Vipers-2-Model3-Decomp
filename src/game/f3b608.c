/* FUNC 0x3B608 0x24 */
extern void clear_layer_1(void);
extern void clear_layer_3(void);

/* Clears layers 1 and 3. Nothing calls it. */
void clear_layers_1_3(void)
{
    clear_layer_1();
    clear_layer_3();
}
