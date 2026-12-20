/* FUNC 0x73614 0x40 */
#include "player.h"
#include "scene.h"

extern void player_load_textures(int, Player *);

/* Film: loads the fighter of the scene after this one. */
void demo_load_fighter(Scene *s, Player *d)
{
    if (s->end != -1) {
        d->chara = s->next;
        d->color = 0;
        player_load_textures((unsigned char)d->no, d);
    }
}
