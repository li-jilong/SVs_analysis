#!/usr/bin/perl -w

use strict;

my $in1=shift;
my $in2=shift;
my $out=shift;

open(R1,$in1) || die "Couldn't open $in1 for reading";
open(R2,$in2) || die "Couldn't open $in2 for reading";
open(W,">".$out) || die "Couldn't open $out for writing";

my @sv=<R1>;     #将sv文件一次性读入
close(R1);
shift(@sv);

my @gd=();       
while(<R2>)      #将基因注释文件读入，根据特定字段筛选
	{chomp $_;
    my @ta=split(/\t/,$_);
		my $tab=$ta[2];
		if($tab =~ /three_prime_UTR/)
		{push(@gd, $_);}
			}
close(R2);

foreach(@sv)
	{chomp $_;     #将末尾的换行符去掉
	 my @tm=split(/\t/,$_);
	 my $tnc=$tm[0];
	 my $tnp=$tm[1];
	 #$tnc =~ s/rLc/C/;
	 my $it=0;     #在foreach外部设置变量，否则下面的循环跳出后无法打印变量
	 my $iu=0;
	 my @item=();
	 foreach(@gd)
	 		{my @tk=split(/\t/,$_);
	 			if($tnc eq $tk[0] && $tnp>=$tk[3] && $tnp<=$tk[4]) 
	 			{  $it=$tk[2];
	 			   $iu=$tk[8];
	 			   $iu =~ s/Parent=//; 
	 			   push(@item, $iu);
	 			   next;	
	 			 }	
	 		 }
	if($it eq 0)
	    {printf W "%s\t%s\n", $_, $it;}
	 else
	    {printf W "%s\t%s", $_, $it;
	   	 printf W "\t%s" x @item, @item;
	   	 printf W "\n"}
	}
 
close(W);

