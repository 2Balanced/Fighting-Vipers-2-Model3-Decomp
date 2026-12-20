/* FUNC 0x3DD5C 0x88 */
#include <stdarg.h>

extern int vsprintf(char *, const char *, va_list);

/* Writes a formatted text to buf, through vsprintf. */
int sprintf(char *buf, const char *fmt, ...)
{
    va_list ap;
    int n;

    va_start(ap, fmt);
    n = vsprintf(buf, fmt, ap);
    va_end(ap);
    return n;
}
