/* FUNC 0x3B5C0 0x24 */
extern void clear_layer_2(void);
extern void clear_layer_3(void);

/* Clears layers 2 and 3. Nothing calls it. */
void clear_layers_2_3(void)
{
    clear_layer_2();
    clear_layer_3();
}
