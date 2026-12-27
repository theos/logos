package Logos::Generator::MobileSubstrate::Function;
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
			return "({ MSImageRef _logos_img = MSGetImageByName(\"$lib\"); _logos_img ? MSFindSymbol(_logos_img, \"$sym\") : NULL; })";
		}
		return "MSFindSymbol(NULL, ".$function->name.")";
	}
	return $self->SUPER::_initExpression($function);
}

sub initializers {
	my $self = shift;
	my $function = shift;

	my $return = "";
	$return .= "void * ".$self->variable($function)." = ".$self->_initExpression($function).";";
	$return .= " MSHookFunction((void *)".$self->variable($function);
	$return .= ", (void *)&".$self->newFunctionName($function);
	$return .= ", (void **)&".$self->originalFunctionName($function);
	$return .= ");";

	return $return;
}

1;
