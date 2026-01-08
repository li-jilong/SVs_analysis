#!/usr/bin/perl -w
use strict;
my $vcf  = shift;
my $fr  = shift;
my @tm=();

open(R,$vcf) || die "Reading $vcf failed ..\n";
open(W,">".$fr) || die "Writing $vcf failed ..\n";
while(<R>)
     { chomp $_;
       if($_ =~ /^\#\#/){next;}
       if($_ =~ /^\#CHROM/) 
         { 
           printf W "%s\t%s\t%s\n", "chr","start","end"; next;
          }
       @tm = split(/\t/, $_);
       if($tm[2] =~ /^INV/ || $tm[2] =~ /^DUP/ || $tm[2] =~ /^DEL/ || $tm[2] =~ /^INS/) 
       {my @tn = split(/;/, $tm[7]);
       	my @tk = split(/=/, $tn[3]);
       	printf W "%s\t%s\t%s\n", $tm[0],$tm[1],$tk[1]; next;
       	}
       	
       if(($tm[2] =~ /^Manta/))
       {my @tn = split(/;/, $tm[7]);
       	my @tk = split(/=/, $tn[6]);
       	printf W "%s\t%s\t%s\n", $tm[0],$tm[1],$tk[1]; next;
       	}
      }
                                             
close(R);
close(W);
       
