#!/usr/bin/perl -w

my $fre = shift;
my $out = shift;

my $mis_num=1;

my @tm=();
my @tn=();

my ($i, $j);

open(R, $fre) || die "reading $fre failed ..\n";

my $headline = <R>;
chomp $headline; 
@tm = split(/\t/, $headline);
my @pop_name = qw(N1  R1);
my %pop_fr = ();
my %pop_pos = ();
for $i(5..scalar(@tm)-1) {$pop_pos{$tm[$i]} = $i;}
$i=0;

open(W ,">".$out) || die " writing failed ..\n";
printf W "%s\t%s", 'chr','pos';
for $i(0){ printf W "\t%s-%s-fst", $pop_name[$i*2], $pop_name[$i*2+1];}
print W "\n";                  

while(<R>)
     { foreach(@pop_name){@{$pop_fr{$_}}=();}
       chomp $_;
       @tm=split(/\t/, $_);
       printf W "%s\t%s", $tm[0],$tm[1];
       foreach(@pop_name){ push(@{$pop_fr{$_}},$tm[$pop_pos{$_}]);}
       my %k =();
       my @dxy=();
       my @fst=(); 
       foreach(@pop_name){ $k{$_}  = cal_k($mis_num,\@{$pop_fr{$_}});}
          
           my ($p1,$p2);
           for $i(0) { $p1 = $pop_name[$i*2];
                          $p2 = $pop_name[$i*2+1];
           	          if($k{$p1} <0 || $k{$p2} <0)
           	             {$fst[$i]=-1.0;}
           	          else   
           	              { $dxy[$i]=cal_dxy(\@{$pop_fr{$p1}},\@{$pop_fr{$p2}});
           	                if($dxy[$i]==0){ $fst[$i]=0;}
           	                else           { $fst[$i]=(2*$dxy[$i]-$k{$p1}-$k{$p2})/(2*$dxy[$i]); 
           	                               if($fst[$i]<0) {$fst[$i]=0;}
           	                               }
           	               }
           	         }     
            for $i(0){printf W "\t%10.5f", $fst[$i];}
            print W "\n";
         }                            
       

sub  cal_k  
       { my ($mnm,$fr) = @_;
         my $k = 0;
         my @sfr = ();
         foreach (@$fr)
                 { @sfr=split(/:/,$_);
                   my $an=scalar(@sfr);
                   my ($i,$j);
                   my $mch=0;
                   for $i(0..$an-2) { for $j($i+1..$an-1) { $mch += $sfr[$i] * $sfr[$j]; } }
                   my $sun=0;
                   foreach(@sfr) { $sun +=$_;}
                   if($sun<$mnm){ $k=-1; }
                   else         { $k=2*$mch/($sun*($sun-1));}
                  }
         return $k;
         }         


sub cal_dxy 
      { my ($p1, $p2) = @_;
        my $dxy = 0;
        my @sfr1 = ();
	my @sfr2 = ();
	my ($i, $j);
	my $sn=scalar(@$p1);
	for $i(0..$sn-1)
	      { @sfr1=split(/:/,$p1->[$i]);               
                @sfr2=split(/:/,$p2->[$i]);
                my $mch=0;
                my $an=scalar(@sfr1);
                my $am1=0;
                my $am2=0;
                foreach(@sfr1){$am1 += $_;}
                foreach(@sfr2){$am2 += $_;}
                my $am=$am1*$am2;
                for $i(0..$an-1)
                      {for $j(0..$an-1)
                             { if($i==$j){next;}
                               else      {$mch += $sfr1[$i]*$sfr2[$j];}
                             }
                      }
                if($am>0){$dxy += $mch/$am;}
               }
        return $dxy;
       }             
                             


# calcute theta-W 
sub cal_theta 
      { my ($ss, $sn, $ln) = @_;   # $ss: number of segregating sites  $sn: sample size  $ln: sequence length 
        my $a1=0;
        my $i=0;
        my $theta=0;
        if($ss>0 && $sn>0)
          {    for $i(1..$sn-1) {$a1 += 1/$i;}
               $theta = $ss/$a1/$ln;
          }     
        return $theta;
       }

# calcute tajima-D 
sub cal_tajimaD
     {  my ($k, $ss, $sn) = @_;
        my ($a1, $b1, $c1, $e1) = (0, 0, 0, 0);
        my ($a2, $b2, $c2, $e2) = (0, 0, 0, 0);
        my ($i, $j);
        my $td=0;
        if($ss>1 && $sn>0)
          { for $i(1..$sn-1) {$a1 += 1/$i;}
            $b1 = ($sn+1)/(3*($sn-1));
            $c1 = $b1-1/$a1;
            $e1 = $c1/$a1;
            for $i(1..$sn-1) {$a2 += 1/($i*$i);}
            $b2 = 2*($sn*$sn+$sn+3)/(9*$sn*($sn-1));
            $c2 = $b2-($sn+2)/($a1*$sn)+$a2/($a1*$a1);
            $e2 = $c2/($a1*$a1+$a2);
            $td=($k-$ss/$a1)/sqrt($e1*$ss+$e2*$ss*($ss-1));
           }
        return $td;
      }         
        
        
       

     

       
                           
        
      
       