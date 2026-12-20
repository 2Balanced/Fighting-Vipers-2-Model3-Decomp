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
/* Follows cvt() in Berkeley's doprnt.c (5.35, 6/27/88, 4.3BSD-Tahoe), which the notice
   above covers. Written to match the game's machine code. */
/* FUNC 0x3DEF0 0x89C */
/* RODATA 0xA1330 */
/* cvt(), the number part of %e, %f and %g, with a test for infinity and NaN
   added in front.  Returns the length of the text. */
#define ALT 8                      /* '#' flag */
#define to_char(n) ((n) + '0')

extern int F_3DD2C(const char *);                       /* strlen */
extern char *str_copy(char *, const char *);              /* strcpy */
extern double F_3DE14(double, double *);                /* modf */
extern char *F_3E78C(double, int *, char *, char *, char, char *); /* round */
extern char *F_3E930(char *, int, int);                 /* exponent */

int F_3DEF0(double number, int prec, int flags, char *signp, unsigned char fmtch, char *startp, char *endp)
{
    char *p, *t;
    double fract;
    int dotrim, expcnt, gformat;
    double integer, tmp;
    int hi = *(int *)&number;

    if ((hi & 0x7FF00000) == 0x7FF00000) {
        if ((hi & 0xFFFFF) == 0)
            str_copy(startp, hi < 0 ? "-infinity" : "infinity");
        else if (hi & 0x80000)
            strcpy(startp, "QNaN");
        else
            strcpy(startp, "SNaN");
        return F_3DD2C(startp);
    }
    dotrim = expcnt = gformat = 0;
    fract = F_3DE14(number, &integer);
    t = ++startp;
    for (p = endp - 1; integer; ++expcnt) {
        tmp = F_3DE14(integer / 10, &integer);
        *p-- = to_char((int)((tmp + .01) * 10));
    }
    switch (fmtch) {
    case 'f':
        if (expcnt)
            for (; ++p < endp; *t++ = *p)
                ;
        else
            *t++ = '0';
        if (prec || flags & ALT)
            *t++ = '.';
        if (fract) {
            if (prec)
                do {
                    fract = F_3DE14(fract * 10, &tmp);
                    *t++ = to_char((int)tmp);
                } while (--prec && fract);
            if (fract)
                startp = F_3E78C(fract, (int *)0, startp, t - 1, (char)0, signp);
        }
        for (; prec--; *t++ = '0')
            ;
        break;
    case 'e':
    case 'E':
    eformat:
        if (expcnt) {
            *t++ = *++p;
            if (prec || flags & ALT)
                *t++ = '.';
            for (; prec && ++p < endp; --prec)
                *t++ = *p;
            if (!prec && ++p < endp) {
                fract = 0;
                startp = F_3E78C((double)0, &expcnt, startp, t - 1, *p, signp);
            }
            --expcnt;
        } else if (fract) {
            for (expcnt = -1;; --expcnt) {
                fract = F_3DE14(fract * 10, &tmp);
                if (tmp)
                    break;
            }
            *t++ = to_char((int)tmp);
            if (prec || flags & ALT)
                *t++ = '.';
        } else {
            *t++ = '0';
            if (prec || flags & ALT)
                *t++ = '.';
        }
        if (fract) {
            if (prec)
                do {
                    fract = F_3DE14(fract * 10, &tmp);
                    *t++ = to_char((int)tmp);
                } while (--prec && fract);
            if (fract)
                startp = F_3E78C(fract, &expcnt, startp, t - 1, (char)0, signp);
        }
        for (; prec--; *t++ = '0')
            ;
        if (gformat && !(flags & ALT)) {
            while (t > startp && *--t == '0')
                ;
            if (*t == '.')
                --t;
            ++t;
        }
        t = F_3E930(t, expcnt, fmtch);
        break;
    case 'g':
    case 'G':
        if (!prec)
            ++prec;
        if (expcnt > prec || !expcnt && fract && fract < .0001) {
            --prec;
            fmtch -= 2;
            gformat = 1;
            goto eformat;
        }
        if (expcnt)
            for (; ++p < endp; *t++ = *p, --prec)
                ;
        else
            *t++ = '0';
        if (prec || flags & ALT) {
            dotrim = 1;
            *t++ = '.';
        } else
            dotrim = 0;
        if (fract) {
            if (prec) {
                do {
                    fract = F_3DE14(fract * 10, &tmp);
                    *t++ = to_char((int)tmp);
                } while (!tmp);
                while (--prec && fract) {
                    fract = F_3DE14(fract * 10, &tmp);
                    *t++ = to_char((int)tmp);
                }
            }
            if (fract)
                startp = F_3E78C(fract, (int *)0, startp, t - 1, (char)0, signp);
        }
        if (flags & ALT)
            for (; prec--; *t++ = '0')
                ;
        else if (dotrim) {
            while (t > startp && *--t == '0')
                ;
            if (*t != '.')
                ++t;
        }
    }
    return t - startp;
}
