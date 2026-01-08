#!/usr/bin/perl -w

use strict;

my $in=shift;
my $out=shift;

open(R,$in) || die "Couldn't open $in for reading";
open(W,"> $out") || die "Couldn't open $out for writing";

my @sv_type=qw(chr01 chr02 chr03 chr04 chr05 chr06 chr07 chr08 chr09 chr10 chr11 chr12);

my %sv_sum=();

foreach (@sv_type)
	{ $sv_sum {$_} = 0; }

while(<R>)
   { if($_ =~ /^\#/){next;}
     else { my %ftn=();
            my @tm=split(/\t/,$_);
                 $sv_sum{$tm[0]}++;                                                   	              	             
           } 
    }
foreach (@sv_type) {printf W "%s\t%d\n", $_,$sv_sum{$_};} 


close(R);
close(W);

