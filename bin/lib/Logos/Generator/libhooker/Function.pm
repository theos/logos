package Logos::Generator::libhooker::Function;
use strict;
use parent qw(Logos::Generator::Base::Function);

sub _globalLookupExpression {
	my ($self, $sym) = @_;
	return "dlsym(RTLD_DEFAULT, \"$sym\")";
}

sub _libraryLookupExpression {
	my ($self, $lib, $sym) = @_;
	return "({ void *_logos_lib = dlopen(\"$lib\", RTLD_NOLOAD); _logos_lib ? dlsym(_logos_lib, \"$sym\") : NULL; })";
}

sub initializers {
	my $self = shift;
	my $function = shift;

	my $return = "";
	$return .= "{".$self->_initExpression($function);
	$return .= ", (void *)&".$self->newFunctionName($function);
	$return .= ", (void **)&".$self->originalFunctionName($function);
	$return .= "}";

	return $return;
}

1;
