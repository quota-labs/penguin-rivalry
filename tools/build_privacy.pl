#!/usr/bin/perl
# build_privacy.pl
# Arma web/privacidad/index.html a partir de los textos legales del juego
# (legal/terms_es.txt, terms_pt.txt, terms_en.txt), así la web y el juego
# dicen siempre lo mismo. Correrlo cada vez que cambien los términos:
#   perl web/tools/build_privacy.pl
use strict;
use warnings;
use utf8;
use open qw(:std :encoding(UTF-8));
use FindBin;

my $root = "$FindBin::Bin/../..";
my %titles = (
  es => "Términos y privacidad · Penguin Rivalry",
  pt => "Termos e privacidade · Penguin Rivalry",
  en => "Terms and privacy · Penguin Rivalry",
);

sub esc {
  my $s = shift;
  $s =~ s/&/&amp;/g; $s =~ s/</&lt;/g; $s =~ s/>/&gt;/g;
  $s =~ s/([\w.+-]+\@[\w-]+(?:\.[\w-]+)+)/<a href="mailto:$1">$1<\/a>/g;
  return $s;
}

my $sections = "";
for my $lang (qw(es pt en)) {
  # En español la web usa la versión formal (sin voseo ni tuteo): terms_es_web.txt
  my $file = $lang eq "es" ? "terms_es_web" : "terms_$lang";
  open(my $fh, "<", "$root/legal/$file.txt") or die "No encuentro $file.txt";
  my @lines = <$fh>;
  close $fh;
  chomp @lines;
  s/\r$// for @lines;
  my $html = "";
  my $in_list = 0;
  my $title = shift @lines;
  my $version = shift @lines;
  $html .= "      <h1>" . esc($title) . "</h1>\n      <p class=\"muted\">" . esc($version) . "</p>\n";
  for my $l (@lines) {
    if ($l =~ /^•\s*(.*)$/) {
      if (!$in_list) { $html .= "      <ul>\n"; $in_list = 1; }
      $html .= "        <li>" . esc($1) . "</li>\n";
      next;
    }
    if ($in_list) { $html .= "      </ul>\n"; $in_list = 0; }
    next if $l =~ /^\s*$/;
    if ($l =~ /^\d+\.\s+\S/ && $l eq uc($l)) {
      $html .= "      <h2>" . esc($l) . "</h2>\n";
    } else {
      $html .= "      <p>" . esc($l) . "</p>\n";
    }
  }
  $html .= "      </ul>\n" if $in_list;
  my $on = $lang eq "es" ? " class=\"on\"" : "";
  $sections .= "  <section data-lang=\"$lang\"$on>\n    <div class=\"card\">\n$html    </div>\n  </section>\n\n";
}

my $page = <<"HTML";
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$titles{es}</title>
  <meta name="title-es" content="$titles{es}">
  <meta name="title-pt" content="$titles{pt}">
  <meta name="title-en" content="$titles{en}">
  <!-- GENERADO por web/tools/build_privacy.pl desde legal/terms_*.txt (no editar a mano). -->
  <link rel="icon" href="../assets/icon.png">
  <link rel="stylesheet" href="../assets/style.css">
  <script src="../assets/lang.js"></script>
</head>
<body>
<main>
  <div class="langs">
    <button data-set="es">ES</button><button data-set="pt">PT</button><button data-set="en">EN</button>
  </div>
  <a class="brand" href="../">
    <img src="../assets/icon.png" alt="Penguin Rivalry">
    <div class="name">PENGUIN <span>RIVALRY</span></div>
  </a>

$sections  <footer>© 2026 Quota Labs · <a href="mailto:quotalabs\@gmail.com">quotalabs\@gmail.com</a></footer>
</main>
</body>
</html>
HTML

open(my $out, ">", "$root/web/privacidad/index.html") or die;
print $out $page;
close $out;
print "ok -> web/privacidad/index.html\n";
