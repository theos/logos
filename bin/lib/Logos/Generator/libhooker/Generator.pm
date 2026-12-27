package Logos::Generator::libhooker::Generator;
use strict;
use parent qw(Logos::Generator::Base::Generator);

sub findPreamble {
	my $self = shift;
	my $aref = shift;
	my @matches = grep(/(#|@)(import|include) (<|)libhooker/, @$aref);
	return $self->SUPER::findPreamble($aref) && @matches > 0;
}

sub preamble {
	my $self = shift;
	my $skipIncludes = shift;
	if ($skipIncludes) {
		return $self->SUPER::preamble();
	} else {
		my @includes = (
			$self->SUPER::preamble(),
			"#import <libhooker/libblackjack.h>",
			"#import <objc/runtime.h>"
		);
		if($main::CONFIG{"hookf_lookup"} && $main::CONFIG{"hookf_lookup"} !~ /^(?:0|false|no|off)$/i) {
			push(@includes, "#import <dlfcn.h>");
		}
		return join("\n", @includes);
	}
}

sub staticDeclarations {
	my $self = shift;
	return join("\n", ($self->SUPER::staticDeclarations(),
		"__asm__(\".linker_option \\\"-lhooker\\\"\");",
		"__asm__(\".linker_option \\\"-lblackjack\\\"\");",
		"" # extra line break for readability
	));
}

1;
