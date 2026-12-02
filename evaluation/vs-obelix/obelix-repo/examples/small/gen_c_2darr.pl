#!/usr/bin/perl
use strict;
use warnings;

sub generate_random_2d_array_definition {
    my ($type, $name, $len, $max) = @_;
    my $arr_def = "$type $name\[$len]\[$len] = {";

    my @numbers;
    for my $i (0..$len-1) {
        push @numbers, int(rand($max));
    }
    
    for my $i (0..$#numbers) {
        $arr_def .= "\n       " if ($i < $#numbers && $i % 5 == 0);
        $arr_def .= sprintf("%4d", $numbers[$i]);
        $arr_def .= ", " unless $i == $#numbers;
    }
    
    $arr_def .= "\n};\n";
    return $arr_def;
}

my $name = "rand_arr_defs";
my $filename = "${name}.generated.h";
my $header_guard = uc($filename);
$header_guard =~ s/\./_/g;


my $max = 1000000;
my @arr_defs = (
    generate_random_2d_array_definition("int", "int_rand_arr_10x10", 10, 10, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_15x15", 15, 15, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_20x20", 20, 20, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_25x25", 25, 25, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_30x30", 30, 30, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_35x35", 35, 35, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_40x40", 40, 40, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_45x45", 45, 45, $max),
    generate_random_2d_array_definition("int", "int_rand_arr_50x50", 50, 50, $max),
);

my $file_out = qq{
#ifndef ${header_guard}
#define ${header_guard}

@{arr_defs}

#endif
};

# print $file_out;


open(my $fh, '>', $filename) or die "Cannot open file: $!";
print $fh $file_out;
close $fh;