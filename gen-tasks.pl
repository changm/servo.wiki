#!/usr/bin/perl
use strict;
use warnings;
my $VISIBLEEDGE = 'arrowhead=open,arrowtail=open,penwidth=0.7,arrowsize=0.5,color="#757575"';
my $INVISIBLEEDGE = 'penwidth=0,arrowhead=none,arrowtail=none';

open SUP, '>', "tasks-sup.dot" or die $!;
open COMM, '>', "tasks-comm.dot" or die $!;
while (<>) {
    my ($sup, $comm) = ($_, $_);
    $sup =~ s/%COMMEDGE%/$INVISIBLEEDGE/g;
    $comm =~ s/%COMMEDGE%/$VISIBLEEDGE/g;
    $sup =~ s/%SUPEDGE%/$VISIBLEEDGE,style=dashed/g;
    $comm =~ s/%SUPEDGE%/$INVISIBLEEDGE/g;
    print SUP $sup;
    print COMM $comm;
}

