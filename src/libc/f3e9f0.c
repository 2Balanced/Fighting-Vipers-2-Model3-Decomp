/*
 * Copyright (c) 1988 Regents of the University of California.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms are permitted
 * provided that the above copyright notice and this paragraph are
 * duplicated in all such forms and that any documentation,
 * advertising materials, and other materials related to such
 * distribution and use acknowledge that the software was developed
 * by the University of California, Berkeley.  The name of the
 * University may not be used to endorse or promote products derived
 * from this software without specific prior written permission.
 * THIS SOFTWARE IS PROVIDED ``AS IS'' AND WITHOUT ANY EXPRESS OR
 * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
 * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
 */
/* Follows _doprnt(), here as vsprintf() in Berkeley's doprnt.c (5.35, 6/27/88, 4.3BSD-Tahoe), which the notice
   above covers. Written to match the game's machine code. */
/* FUNC 0x3E9F0 0xC0C */
/* RODATA 0xA1398 */
/* vsprintf(): _doprnt() with the output going to a string.  Returns the number
   of characters. */
#include <stdarg.h>

#define MAXEXP 308
#define MAXFRACT 39
#define DEFPREC 6
#define BUF (MAXEXP + MAXFRACT + 1)

#define LONGINT 1
#define LONGDBL 2
#define SHORTINT 4
#define ALT 8
#define LADJUST 0x10
#define ZEROPAD 0x20
#define HEXPREFIX 0x40

#define isdigit_(c) ((unsigned)((c) - '0') <= 9)
#define isascii_(c) (!((c) & 0x80))
#define PUTC(c) (cnt++, *s++ = (c))

register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern int F_3DD2C(const char *);                       /* strlen */
extern char *F_3DDE4(char *, unsigned char, int);       /* memchr */
extern int F_3DEF0(double, int, int, char *, unsigned char, char *, char *); /* cvt */

int F_3E9F0(char *s, const unsigned char *fmt0, va_list ap)
{
    const unsigned char *fmt;
    int cnt, n;
    char *t;
    double d;
    unsigned int u;
    int base, dprec, fieldsz, flags, fpprec, prec, realsz, size, width;
    int sign;
    char softsign;
    char *digs;
    char buf[BUF];

    fmt = fmt0;
    digs = "0123456789abcdef";
    for (cnt = 0;; ++fmt) {
        int ch = *fmt;

        if (ch == 0) {
            *s = 0;
            return cnt;
        }
        if (ch != '%') {
            PUTC(ch);
            continue;
        }
        flags = 0;
        dprec = 0;
        fpprec = 0;
        width = 0;
        prec = -1;
        sign = 0;
    rflag:
        switch (*++fmt) {
        case ' ':
            if (!sign)
                sign = ' ';
            goto rflag;
        case '#':
            flags |= ALT;
            goto rflag;
        case '*':
            if ((width = va_arg(ap, int)) >= 0)
                goto rflag;
            width = -width;
        case '-':
            flags |= LADJUST;
            goto rflag;
        case '+':
            sign = '+';
            goto rflag;
        case '.':
            if (*++fmt == '*')
                n = va_arg(ap, int);
            else {
                n = 0;
                while (isascii_(*fmt) && isdigit_(*fmt))
                    n = *fmt++ - '0' + 10 * n;
                --fmt;
            }
            prec = n < 0 ? -1 : n;
            goto rflag;
        case '0':
            flags |= ZEROPAD;
            goto rflag;
        case '1': case '2': case '3': case '4':
        case '5': case '6': case '7': case '8': case '9':
            n = 0;
            do {
                n = 10 * n + (*fmt - '0');
            } while (isascii_(*++fmt) && isdigit_(*fmt));
            width = n;
            --fmt;
            goto rflag;
        case 'L':
            flags |= LONGDBL;
            goto rflag;
        case 'h':
            flags |= SHORTINT;
            goto rflag;
        case 'l':
            flags |= LONGINT;
            goto rflag;
        case 'c':
            *(t = buf) = va_arg(ap, int);
            size = 1;
            sign = 0;
            goto pforw;
        case '%':
            t = "%";
            size = 1;
            sign = 0;
            goto pforw;
        case 'D':
            flags |= LONGINT;
        case 'd':
        case 'i':
            u = va_arg(ap, int);
            if ((int)u < 0) {
                u = -u;
                sign = '-';
            }
            base = 10;
            goto number;
        case 'e':
        case 'E':
        case 'f':
        case 'g':
        case 'G':
            d = va_arg(ap, double);
            if (prec > MAXFRACT) {
                if (*fmt != 'g' && *fmt != 'G' || flags & ALT)
                    fpprec = prec - MAXFRACT;
                prec = MAXFRACT;
            } else if (prec == -1)
                prec = DEFPREC;
            if (d < 0) {
                softsign = '-';
                d = -d;
            } else
                softsign = 0;
            *buf = 0;
            size = F_3DEF0(d, prec, flags, &softsign, *fmt, buf, buf + sizeof(buf));
            if (softsign)
                sign = '-';
            t = *buf ? buf : buf + 1;
            goto pforw;
        case 'n': {
            void *p = va_arg(ap, void *);

            if (flags & LONGINT)
                *(long *)p = cnt;
            else if (flags & SHORTINT)
                *(short *)p = cnt;
            else
                *(int *)p = cnt;
            break;
        }
        case 'O':
            flags |= LONGINT;
        case 'o':
            u = va_arg(ap, unsigned int);
            base = 8;
            goto nosign;
        case 'b':
            u = va_arg(ap, unsigned int);
            base = 2;
            goto nosign;
        case 'p':
            u = (unsigned int)va_arg(ap, void *);
            base = 16;
            goto nosign;
        case 's':
            if (!(t = va_arg(ap, char *)))
                t = "(null)";
            if (prec >= 0) {
                char *p;

                if ((p = F_3DDE4(t, 0, prec)) != 0) {
                    size = p - t;
                    if (size > prec)
                        size = prec;
                } else
                    size = prec;
            } else
                size = F_3DD2C(t);
            sign = 0;
            goto pforw;
        case 'U':
            flags |= LONGINT;
        case 'u':
            u = va_arg(ap, unsigned int);
            base = 10;
            goto nosign;
        case 'X':
            digs = "0123456789ABCDEF";
        case 'x':
            u = va_arg(ap, unsigned int);
            base = 16;
            if (flags & ALT && u != 0)
                flags |= HEXPREFIX;
        nosign:
            sign = 0;
        number:
            if ((dprec = prec) >= 0)
                flags &= ~ZEROPAD;
            t = buf + BUF;
            if (u != 0 || prec != 0) {
                do {
                    *--t = digs[u % base];
                    u /= base;
                } while (u);
                digs = "0123456789abcdef";
                if (flags & ALT && base == 8 && *t != '0')
                    *--t = '0';
            }
            size = buf + BUF - t;
        pforw:
            fieldsz = size + fpprec;
            if (sign)
                fieldsz++;
            if (flags & HEXPREFIX)
                fieldsz += 2;
            realsz = dprec > fieldsz ? dprec : fieldsz;
            if ((flags & (LADJUST | ZEROPAD)) == 0 && width)
                for (n = realsz; n < width; n++)
                    PUTC(' ');
            if (sign)
                PUTC(sign);
            if (flags & HEXPREFIX) {
                PUTC('0');
                PUTC(*fmt);
            }
            if ((flags & (LADJUST | ZEROPAD)) == ZEROPAD)
                for (n = realsz; n < width; n++)
                    PUTC('0');
            for (n = fieldsz; n < dprec; n++)
                PUTC('0');
            for (n = size; --n >= 0;)
                PUTC(*t++);
            while (--fpprec >= 0)
                PUTC('0');
            if (flags & LADJUST)
                for (n = realsz; n < width; n++)
                    PUTC(' ');
            break;
        case 0:
            *s = 0;
            return cnt;
        default:
            PUTC(*fmt);
        }
    }
}
