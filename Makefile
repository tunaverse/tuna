.PHONY: exe test

# kernel/ builds the program in its own folder, and takes SCHEME and CC.
exe:
	$(MAKE) -C kernel exe NAME=tuna TITLE=Tuna PROGRAM=$(CURDIR)
	mkdir -p build && ln -sfn ../kernel/build/bin build/bin

test: exe
	sh tests/install.sh
	build/bin/tuna --test plugins/*
