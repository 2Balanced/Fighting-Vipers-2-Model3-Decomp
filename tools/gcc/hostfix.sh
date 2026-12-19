#!/bin/bash
# Make an old GCC source tree build on a modern Linux host.
#   hostfix.sh <gcc-dir> [i386|x86_64]   (dir holding toplev.c, obstack.h, config/)
#
# i386 (default): the compiler is built as a 32-bit program (tools/gcc/i386env.sh),
#   like the 32-bit hosts of the 1990s; the host config is left as shipped.
# x86_64: long and pointers declared 64-bit, HOST_WIDE_INT kept a 32-bit int.
#   NOT usable for float code: CONST_DOUBLE assumes HOST_WIDE_INT is as wide
#   as an rtx slot, so float constants come out as garbage.
set -e
G="$1"
HOSTBITS="${2:-i386}"
cd "$G"

# 1. obstack.h: cast-as-lvalue increments (removed from C compilers in 2004).
perl -0pi -e '
  s/\*\(\(void \*\*\)__o->next_free\)\+\+ = \(\(void \*\)datum\);/{ *(void **)__o->next_free = (void *)(datum); __o->next_free += sizeof (void *); }/g;
  s/\*\(\(int \*\)__o->next_free\)\+\+ = \(\(int\)datum\);/{ *(int *)__o->next_free = (int)(datum); __o->next_free += sizeof (int); }/g;
  s/\(\*\(\((void|char) \*\*\)\s*\(h\)->next_free\)\+\+ = \((void|char) \*\)\s*aptr\)/((h)->next_free += sizeof (void *), *(void **)((h)->next_free - sizeof (void *)) = (void *)(aptr))/g;
  s/\(\*\(\(int \*\)\s*\(h\)->next_free\)\+\+ = \(int\)\s*aint\)/((h)->next_free += sizeof (int), *(int *)((h)->next_free - sizeof (int)) = (int)(aint))/g;
' obstack.h
if grep -n 'next_free)++ = (' obstack.h | grep -v '(h)->next_free)++ = achar\|(h)->next_free)++ = 0\|next_free)++ = (datum)'; then
  echo "hostfix: obstack.h still has lvalue casts" >&2; exit 1
fi
[ -f ../include/obstack.h ] && cp obstack.h ../include/obstack.h.gccdir-fixed || true

# 2. Host sizes (x86_64 only): 64-bit long and pointers, HOST_WIDE_INT kept 32-bit.
if [ "$HOSTBITS" = x86_64 ]; then
  XM=config/i386/xm-i386.h
  perl -pi -e 's/^#define HOST_BITS_PER_LONG 32$/#define HOST_BITS_PER_LONG 64\n#define HOST_BITS_PER_WIDE_INT 32\n#define HOST_WIDE_INT int/' "$XM"
  grep -q 'HOST_WIDE_INT int' "$XM" || { echo "hostfix: $XM not patched" >&2; exit 1; }
fi

# 3. Declarations the old sources leave implicit (pointer returns would be
#    truncated to int on a 64-bit host).  A 32-bit host needs none.
if [ "$HOSTBITS" != x86_64 ]; then
  echo "/* hostfix.sh: 32-bit host, no extra declarations needed.  */" > hostdecl.h
  echo "hostfix: done in $G"
  exit 0
fi
cat > hostdecl.h <<'EOF'
/* Added by hostfix.sh: prototypes for libc functions the 1990s sources call
   without declaring.  Included first in every host compile.  */
#include <stddef.h>
extern char *getenv (const char *);
extern char *strerror (int);
extern char *index (const char *, int);
extern char *rindex (const char *, int);
extern char *strchr (const char *, int);
extern char *strrchr (const char *, int);
extern char *strstr (const char *, const char *);
extern char *strcpy (char *, const char *);
extern char *strncpy (char *, const char *, size_t);
extern char *strcat (char *, const char *);
extern char *getcwd (char *, size_t);
extern char *ctime ();
extern char *mktemp (char *);
extern char *sbrk ();
extern char *getpwd ();
/* GCC-internal functions some files call before any declaration; they return
   pointers, which an implicit int declaration truncates on a 64-bit host.  */
struct rtx_def;
union tree_node;
extern struct rtx_def *emit ();
extern struct rtx_def *emit_line_note ();
extern struct rtx_def *expand_expr ();
extern struct rtx_def *label_rtx ();
extern struct rtx_def *remove_death ();
extern struct rtx_def *replace_regs ();
extern union tree_node *reorder_blocks ();
extern char *bc_xstrdup ();
EOF
echo "hostfix: done in $G"
