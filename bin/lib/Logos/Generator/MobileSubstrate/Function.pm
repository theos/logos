package Logos::Generator::MobileSubstrate::Function;
use strict;
use parent qw(Logos::Generator::Base::Function);

sub _globalLookupExpression {
	my ($self, $sym) = @_;
	return "MSFindSymbol(NULL, \"$sym\")";
}

sub _libraryLookupExpression {
	my ($self, $lib, $sym) = @_;
	return "({ MSImageRef _logos_img = MSGetImageByName(\"$lib\"); _logos_img ? MSFindSymbol(_logos_img, \"$sym\") : NULL; })";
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
