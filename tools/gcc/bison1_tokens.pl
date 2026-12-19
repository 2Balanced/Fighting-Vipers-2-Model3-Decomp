# perl -0 -p -i bison1_tokens.pl c-parse.h c-parse.c
# Put the token codes of a bison 3 parser back in bison 1.x form: each grammar
# token becomes "#define NAME CODE" instead of a member of enum yytokentype, so
# token names that are also enumerators elsewhere in GCC (RETURN is an rtx_code)
# do not clash, exactly as with the parsers GCC shipped in the 1990s. The codes
# are unchanged; only bison's own YY* entries stay in the enum.
s{(enum yytokentype\s*\{\n)(.*?)(\n\s*\};\n)}{
  my ($h, $b, $t) = ($1, $2, $3);
  my (@keep, @defs);
  for my $l (split /\n/, $b) {
    if ($l =~ /^\s*([A-Za-z_]\w*)\s*=\s*(-?\d+)\s*,?/ && $1 !~ /^YY/) { push @defs, "#define $1 $2" }
    else { push @keep, $l }
  }
  $h . join("\n", @keep) . $t . join("\n", @defs) . "\n"
}gse;
