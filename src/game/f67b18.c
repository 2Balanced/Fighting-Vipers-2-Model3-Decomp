/* FUNC 0x67B18 0x68 */
extern unsigned int texture_offset;

/* Where the textures of the next model lie: a and b are added in steps of 32 texels, c is the half
   of the memory; -1 leaves one out. */
void model_set_texture_offset(int a, int b, int c)
{
    if (a != -1)
        texture_offset |= (a & 0x7E) << 7;
    if (b != -1)
        texture_offset |= b & 0x7F;
    if (c != -1)
        texture_offset |= (c & 1) << 14;
    texture_offset |= 0x8000;
}
