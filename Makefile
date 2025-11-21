## This is rcCode for individual-based sims related to emergent heterogeneity
## We should write a new, more-efficient simulator, I think
## But for now, we are borrowing outputs from epiExplore

current: target
-include target.mk
Ignore = target.mk

vim_session:
	bash -cl "vmt"

## -include makestuff/perl.def

######################################################################

Sources += $(wildcard *.R)

autopipeR = defined

rcHist.Rout: rcHist.R slow/IBM_for_v1_pars.rda

######################################################################

## Cribbed files

Sources += $(wildcard slow/*)

slowtarget/%: ../../epiExplore/slow/%
	$(copy)

######################################################################

### Makestuff

Sources += Makefile

Ignore += makestuff
msrepo = https://github.com/dushoff

## ln -s ../makestuff . ## Do this first if you want a linked makestuff
Makefile: makestuff/00.stamp
makestuff/%.stamp: | makestuff
	- $(RM) makestuff/*.stamp
	cd makestuff && $(MAKE) pull
	touch $@
makestuff:
	git clone --depth 1 $(msrepo)/makestuff

-include makestuff/os.mk

-include makestuff/pipeR.mk
-include makestuff/slowtarget.mk

-include makestuff/git.mk
-include makestuff/visual.mk
