/* FUNC 0x59380 0x64 */
#include "cloth.h"

/* One weather (wind_settings in src/asm/stage.s). */
typedef struct {
    float air_reg;                      /* 0x0 */
    float cycle, bias, ratio;           /* 0x4 */
    float cycle2, bias2, ratio2;        /* 0x10 */
    unsigned short xang, yang;          /* 0x1C */
} WindSettings;                         /* 0x20 */

extern WindSettings wind_settings[];
extern Wind *osage_ptr;

/* Sets the wind block from entry i of a table. The entry is indexed again for each field: with a pointer to
   it the index would be computed first. */
void set_wind(int i)
{
    WindSettings *t = wind_settings;
    Wind *d = osage_ptr;

    d->air_reg = t[i & 0xFF].air_reg;
    d->cycle = t[i & 0xFF].cycle;
    d->bias = t[i & 0xFF].bias;
    d->ratio = t[i & 0xFF].ratio;
    d->cycle2 = t[i & 0xFF].cycle2;
    d->bias2 = t[i & 0xFF].bias2;
    d->ratio2 = t[i & 0xFF].ratio2;
    d->xang = t[i & 0xFF].xang;
    d->yang = t[i & 0xFF].yang;
}
