#!/bin/bash
# Undo GCC changes that are dated after the window the FV2 compiler comes from
# (1996-02-13 .. 1996-05-10, see RESEARCH.md / work/hist_*.json). Applied on top
# of sega_281.sh.   window_281.sh <gcc-dir>
#   loop.c   fbdc6da816 1996-05-10: biv elimination with givs disabled "to avoid
#            potential overflows" -> re-enable all cases (2.7.2 behaviour).
#   toplev.c 2a9fb5489f 1997-03-26: reload_cse_regs (post-reload CSE over hard
#            registers) -> not run.
set -e
cd "$1"

perl -0pi -e '
  my $n = 0;
  s{(^maybe_eliminate_biv_1 .*?^\}\n)}{
    my $f = $1;
    $n += ($f =~ s/\n\s*&& 0\)/)/g);
    $n += ($f =~ s/\n\s*&& \(GET_CODE \(v->add_val\) == SYMBOL_REF\n\s*\|\| GET_CODE \(v->add_val\) == LABEL_REF\n\s*\|\| GET_CODE \(v->add_val\) == CONST\n\s*\|\| \(GET_CODE \(v->add_val\) == REG\n\s*&& REGNO_POINTER_FLAG \(REGNO \(v->add_val\)\)\)\)\)/)/);
    $n += ($f =~ s/&& \(GET_CODE \(v->add_val\) == SYMBOL_REF\n\s*\|\| GET_CODE \(v->add_val\) == LABEL_REF\n\s*\|\| GET_CODE \(v->add_val\) == CONST\n\s*\|\| \(GET_CODE \(v->add_val\) == REG\n\s*&& REGNO_POINTER_FLAG \(REGNO \(v->add_val\)\)\)\)/&& CONSTANT_P (v->add_val)/);
    $f
  }mse or die "maybe_eliminate_biv_1 not found";
  $n == 5 or die "loop.c: expected 5 edits, made $n";
' loop.c

# loop.c 410bd69891 1996-09-22 + 0eb7ad36a1 1996-10-23: combine_givs stopped adding
#        the benefit of a DEST_REG giv's only use -> always add (2.7.2 behaviour).
perl -0pi -e '
  s{\n\t\t/\* If one of these givs is a DEST_REG that was only used\n.*?\n\t\t  \{\n\t\t    g1->benefit \+= g2->benefit;\n\t\t    g1->times_used \+= g2->times_used;\n\t\t  \}\n}{\n\t\tg1->benefit += g2->benefit;\n\t\tg1->times_used += g2->times_used;\n}s or die "combine_givs";
' loop.c

perl -0pi -e 's/(  if \(optimize > 0\)\n)(    reload_cse_regs \(insns\);)/  if (0)\n$2/ or die "reload_cse_regs"' toplev.c
echo "window_281: patched $(pwd)"
