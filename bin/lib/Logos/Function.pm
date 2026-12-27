package Logos::Function;
use strict;

sub new {
	my $proto = shift;
	my $function = ref($proto) || $proto;
	my $self = {};
	$self->{NAME} = undef;
	$self->{EXPR} = undef;
	$self->{RETVAL} = undef;
	$self->{ARGS} = [];
	$self->{GROUP} = undef;
	$self->{IS_LOOKUP} = 0;
	$self->{LIBRARY} = undef;
	$self->{SYMBOL} = undef;
	bless($self, $function);
	return $self;
}

##################### #
# Setters and Getters #
# #####################
sub name {
	my $self = shift;
	if(@_) {
		$self->{NAME} = shift;
		if(defined($self->{NAME}) && $self->{NAME} =~ /^"(.*)"$/) {
			$self->{IS_LOOKUP} = 1;
			my $raw = $1;
			if($raw =~ /^(.*):([^:]+)$/) {
				$self->{LIBRARY} = $1;
				$self->{SYMBOL} = $2;
			} else {
				$self->{LIBRARY} = undef;
				$self->{SYMBOL} = $raw;
			}
		} else {
			$self->{IS_LOOKUP} = 0;
			$self->{LIBRARY} = undef;
			$self->{SYMBOL} = undef;
		}
	}
	return $self->{NAME};
}

sub isLookup {
	my $self = shift;
	return $self->{IS_LOOKUP};
}

sub library {
	my $self = shift;
	return $self->{LIBRARY};
}

sub symbol {
	my $self = shift;
	return $self->{SYMBOL};
}

sub expression {
	my $self = shift;
	if(@_) {
		$self->{EXPR} = shift;
	}
	return $self->{EXPR};
}

sub retval {
	my $self = shift;
	if(@_) { $self->{RETVAL} = shift; }
	return $self->{RETVAL};
}

sub args {
	my $self = shift;
	return $self->{ARGS};
}

sub group {
	my $self = shift;
	if(@_) { $self->{GROUP} = shift; }
	return $self->{GROUP};
}

##### #
# END #
# #####

sub addArg {
	my $self = shift;
	my $arg = shift;
	push(@{$self->{ARGS}}, $arg);
}

1;
