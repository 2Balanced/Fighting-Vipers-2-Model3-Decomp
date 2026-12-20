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
/* Follows round() in Berkeley's doprnt.c (5.35, 6/27/88, 4.3BSD-Tahoe), which the notice
   above covers. Written to match the game's machine code. */
/* FUNC 0x3E78C 0x1A4 */
/* RODATA 0xA1378 */
extern double modf(double, double *);

/* Rounds the digits written by cvt. A number that comes out as 0 loses its minus sign. */
char *round(double fract, int *exp, char *start, char *end, char ch, char *signp)
{
    double tmp;

    if (fract)
        modf(fract * 10, &tmp);
    else
        tmp = ch - '0';
    if (tmp > 4) {
        for (;; --end) {
            if (*end == '.')
                --end;
            if (++*end <= '9')
                break;
            *end = '0';
            if (end == start) {
                if (exp) {
                    *end = '1';
                    ++*exp;
                } else {
                    *--end = '1';
                    --start;
                }
                break;
            }
        }
    } else if (*signp == '-') {
        for (;; --end) {
            if (*end == '.')
                --end;
            if (*end != '0')
                break;
            if (end == start)
                *signp = 0;
        }
    }
    return start;
}
