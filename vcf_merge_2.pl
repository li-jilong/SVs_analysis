#!/usr/bin/perl -w

use strict;

my $vcf_std = shift;  # Standard VCF:    A VCF file whose sites are used to screening those in the file vcf_var   
my $vcf_var = shift;  # Varation VCF:    A VCF file whose sites are picked up according the file vcf_std       
my $vcf_com = shift;  # Combinating VCF: A VCF file storing merging data of Standard and Varation VCF    

open(RS,$vcf_std)      ||     die "Cannot open $vcf_std for reading ..";
open(RV,$vcf_var)      ||     die "Cannot open $vcf_var for reading ..";

#Constrcut hash of sites in Varation VCF
my %var_site=();
my @tm_var=();

while(<RV>)
     { if($_ =~ /^\#/){next;}
       @tm_var = split (/\t/,$_);
       $var_site{$tm_var[0]."-".$tm_var[1]} = $_; #将整行数值作为哈希的键值
      }
#pick sites in  Varation VCF according to Standard VCF, and merge them with those in Standard VCF into Combinating VCF  

open(WM,">".$vcf_com)  ||     die "Cannot open $vcf_com for writing ..";
#open(WE,">".$vcf_com."\.extra.info")  ||     die "Cannot writing extra info ..";
my @tm_std=();
while (<RS>)
      { if($_ =~ /^\#/) {print WM $_; 
      	next;}
        @tm_std = split (/\t/,$_);
        if (exists($var_site{$tm_std[0]."-".$tm_std[1]}))
           { print WM $_;
               }
      }
close(RS);
close(RV);
close(WM);
#close(WE);

 