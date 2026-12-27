package Logos::Generator::libhooker::Function;
use strict;
use parent qw(Logos::Generator::Base::Function);

sub _initExpression {
	my $self = shift;
	my $function = shift;
	return $function->expression if $function->expression;
	if($function->name =~ /^"(.*)"$/) {
		my $raw = $1;
		if($raw =~ /^(.*):([^:]+)$/) {
			my ($lib, $sym) = ($1, $2);
			return "({ void *_logos_lib = dlopen(\"$lib\", RTLD_NOLOAD); _logos_lib ? dlsym(_logos_lib, \"$sym\") : NULL; })";
		}
		return "dlsym(RTLD_DEFAULT, ".$function->name.")";
	}
	return $self->SUPER::_initExpression($function);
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
