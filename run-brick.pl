#!/usr/bin/perl
use strict;
use warnings;

system('pack', 'build', 'brick/brick.ipkg') == 0 or exit 1;

exec 'brick/build/exec/brick' or die "$!\n";
