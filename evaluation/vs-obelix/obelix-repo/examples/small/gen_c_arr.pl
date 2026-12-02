#!/usr/bin/perl
use strict;
use warnings;

sub generate_random_array_definition {
    my ($type, $name, $len, $max) = @_;
    my $arr_def = "$type $name\[$len] = {";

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
    generate_random_array_definition("int", "int_rand_arr_10", 10,  $max),
    generate_random_array_definition("int", "int_rand_arr_100", 100, $max),
    generate_random_array_definition("int", "int_rand_arr_200", 200, $max),
    generate_random_array_definition("int", "int_rand_arr_400", 400, $max),
    generate_random_array_definition("int", "int_rand_arr_800", 800, $max),

    generate_random_array_definition("int", "int_rand_arr_1000", 1000, $max),
    generate_random_array_definition("int", "int_rand_arr_2000", 2000, $max),
    generate_random_array_definition("int", "int_rand_arr_4000", 4000, $max),
    generate_random_array_definition("int", "int_rand_arr_8000", 8000, $max),

    generate_random_array_definition("int", "int_rand_arr_10000", 10000, $max),
    generate_random_array_definition("int", "int_rand_arr_20000", 20000, $max),
    generate_random_array_definition("int", "int_rand_arr_40000", 40000, $max),
    generate_random_array_definition("int", "int_rand_arr_80000", 80000, $max),

    generate_random_array_definition("int", "int_rand_arr_100000", 100000, $max),
    generate_random_array_definition("int", "int_rand_arr_200000", 200000, $max),
    generate_random_array_definition("int", "int_rand_arr_400000", 400000, $max),
    generate_random_array_definition("int", "int_rand_arr_800000", 800000, $max),


    generate_random_array_definition("int", "int_rand_arr_10_a", 10,  $max),
    generate_random_array_definition("int", "int_rand_arr_100_a", 100, $max),
    generate_random_array_definition("int", "int_rand_arr_200_a", 200, $max),
    generate_random_array_definition("int", "int_rand_arr_400_a", 400, $max),
    generate_random_array_definition("int", "int_rand_arr_800_a", 800, $max),
    generate_random_array_definition("int", "int_rand_arr_1600_a", 1600, $max),
    generate_random_array_definition("int", "int_rand_arr_1000_a", 1000, $max),
    generate_random_array_definition("int", "int_rand_arr_2000_a", 2000, $max),
    generate_random_array_definition("int", "int_rand_arr_4000_a", 4000, $max),
    generate_random_array_definition("int", "int_rand_arr_8000_a", 8000, $max),
    generate_random_array_definition("int", "int_rand_arr_10000_a", 10000, $max),
    generate_random_array_definition("int", "int_rand_arr_20000_a", 20000, $max),
    generate_random_array_definition("int", "int_rand_arr_40000_a", 40000, $max),
    generate_random_array_definition("int", "int_rand_arr_80000_a", 80000, $max),
    generate_random_array_definition("int", "int_rand_arr_100000_a", 100000, $max),

    generate_random_array_definition("int", "int_rand_arr_10_b", 10,  $max),
    generate_random_array_definition("int", "int_rand_arr_100_b", 100, $max),
    generate_random_array_definition("int", "int_rand_arr_200_b", 200, $max),
    generate_random_array_definition("int", "int_rand_arr_400_b", 400, $max),
    generate_random_array_definition("int", "int_rand_arr_800_b", 800, $max),
    generate_random_array_definition("int", "int_rand_arr_1600_b", 1600, $max),
    generate_random_array_definition("int", "int_rand_arr_1000_b", 1000, $max),
    generate_random_array_definition("int", "int_rand_arr_2000_b", 2000, $max),
    generate_random_array_definition("int", "int_rand_arr_4000_b", 4000, $max),
    generate_random_array_definition("int", "int_rand_arr_8000_b", 8000, $max),
    generate_random_array_definition("int", "int_rand_arr_10000_b", 10000, $max),
    generate_random_array_definition("int", "int_rand_arr_20000_b", 20000, $max),
    generate_random_array_definition("int", "int_rand_arr_40000_b", 40000, $max),
    generate_random_array_definition("int", "int_rand_arr_80000_b", 80000, $max),
    generate_random_array_definition("int", "int_rand_arr_100000_b", 100000, $max),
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