#!/usr/bin/perl -w
use strict;


my $in  =shift;
my $out =shift;


open(R,$in) || die "reading failed ..\n";
open(W, ">".$out) || die "writing  failed ..\n";


my @tm=();
my $i=0;


while(<R>)
  { chomp $_;
    @tm=split(/\t/,$_);
    for $i(3..scalar(@tm)-1) {printf W "%s\t%s\t%s\t%s\n",$tm[0],$tm[1],$tm[2],$tm[$i];}
  }
close(R);
close(W);
