/* FUNC 0x3DD5C 0x88 */
/* sprintf: formats through F_3E9F0 (vsprintf) */
#include <stdarg.h>

extern int F_3E9F0(char *, const char *, va_list);

int F_3DD5C(char *buf, const char *fmt, ...)
{
    va_list ap;
    int n;

    va_start(ap, fmt);
    n = F_3E9F0(buf, fmt, ap);
    va_end(ap);
    return n;
}
