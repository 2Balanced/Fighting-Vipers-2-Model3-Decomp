/* FUNC 0x3B62C 0x2C */
extern void clear_text_layer(void);
extern void clear_layer_1(void);
extern void clear_layer_2(void);
extern void clear_layer_3(void);

/* Clears all four layers. Nothing calls it. */
void clear_all_layers(void)
{
    clear_text_layer();
    clear_layer_1();
    clear_layer_2();
    clear_layer_3();
}
