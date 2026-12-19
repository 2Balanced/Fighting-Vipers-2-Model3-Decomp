#!/bin/bash
# Set up a 32-bit (i386) build environment inside WSL Ubuntu without the
# multilib dev packages: the distro already ships the 32-bit glibc runtime
# (libc6-i386, lib32gcc-s1); only the startup object, one stub header and a
# compiler wrapper are needed.  Creates /root/fv2gcc/i386/{cc32,crt1.o,inc/}.
set -e
I=/root/fv2gcc/i386
mkdir -p "$I/inc/gnu"
: > "$I/inc/gnu/stubs-32.h"

cat > "$I/crt1.S" <<'EOF'
/* Minimal i386 program entry for dynamically linked glibc executables. */
	.text
	.globl	_start
	.type	_start,@function
_start:
	xorl	%ebp, %ebp
	popl	%esi		/* argc */
	movl	%esp, %ecx	/* argv */
	andl	$-16, %esp
	pushl	%eax		/* padding: keep 16-byte alignment at the call */
	pushl	%esp		/* stack_end */
	pushl	%edx		/* rtld_fini from the dynamic loader */
	pushl	$0		/* fini (unused since glibc 2.34) */
	pushl	$0		/* init (unused since glibc 2.34) */
	pushl	%ecx		/* argv */
	pushl	%esi		/* argc */
	pushl	$main
	call	__libc_start_main
	hlt
	.size	_start,.-_start

	/* Tells glibc this program uses the current stdio ABI. */
	.section .rodata
	.globl	_IO_stdin_used
	.type	_IO_stdin_used,@object
	.align	4
_IO_stdin_used:
	.long	0x20001
	.size	_IO_stdin_used,4
	.section .note.GNU-stack,"",@progbits
EOF
gcc -m32 -c "$I/crt1.S" -o "$I/crt1.o"

# __eprintf: called by the assert() in GCC 2.x's own assert.h (old libgcc had it).
cat > "$I/eprintf.c" <<'EOF'
#include <stdio.h>
#include <stdlib.h>
void __eprintf (const char *fmt, const char *expr, unsigned int line, const char *file)
{
  fprintf (stderr, fmt, expr, line, file);
  fflush (stderr);
  abort ();
}
EOF
gcc -m32 -O1 -fno-pie -fno-stack-protector -fcf-protection=none -I"$I/inc" -idirafter /usr/include/x86_64-linux-gnu -c "$I/eprintf.c" -o "$I/eprintf.o"

cat > "$I/cc32" <<'EOF'
#!/bin/bash
# i386 compiler driver: compile with -m32, link against the 32-bit runtime.
I=/root/fv2gcc/i386
CF=(-m32 -fno-pie -fno-stack-protector -fcf-protection=none -msse2 -mfpmath=sse -I"$I/inc" -idirafter /usr/include/x86_64-linux-gnu)
link=1
for a in "$@"; do case "$a" in -c|-E|-S|-M|-MM) link=0;; esac; done
if [ $link = 0 ]; then
  exec gcc "${CF[@]}" "$@"
else
  exec gcc "${CF[@]}" -no-pie -nostdlib "$I/crt1.o" "$@" "$I/eprintf.o" \
    /usr/lib32/libc.so.6 /usr/lib32/libm.so.6 /usr/lib32/libgcc_s.so.1 \
    -Wl,-dynamic-linker,/lib/ld-linux.so.2
fi
EOF
chmod +x "$I/cc32"

# smoke test
cat > "$I/t.c" <<'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int main (int argc, char **argv)
{
  char *p = malloc (64);
  long long a = 1234567890123LL, b = 97;
  strcpy (p, "i386 ok");
  printf ("%s sizeof(long)=%d sizeof(void*)=%d %lld %.17g\n", p,
          (int) sizeof (long), (int) sizeof (void *), a / b, 0.1 * 3);
  fprintf (stderr, "stderr ok\n");
  return 0;
}
EOF
"$I/cc32" -O1 "$I/t.c" -o "$I/t"
file "$I/t" | cut -c1-80
"$I/t"
