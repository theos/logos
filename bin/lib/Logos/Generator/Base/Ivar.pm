package Logos::Generator::Base::Ivar;
use strict;

sub initializers {
	my $self = shift;
	my $ivar = shift;
	my $cgen = Logos::Generator::for($ivar->class);
	my $classvar = $cgen->variable;
	my $name = $ivar->name;
	my $type = $ivar->type;
	return "class_addIvar($classvar, \"$name\", sizeof($type), __builtin_ctz(__alignof__($type)), \@encode($type)); ";
}

1;
