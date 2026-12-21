/* FUNC 0x5038C 0x24 */
/* DATA 0x274A60 */
extern char mirror_bones[];

int mirror_info_unit = 0;
void *mirror_info_line = mirror_bones;

/* The window MIRROR_INFO shows an entry of the bones in the middle. */
void mirror_info_step(void)
{
    mirror_info_line = mirror_bones + mirror_info_unit * 16;
}
