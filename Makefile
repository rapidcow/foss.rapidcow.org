Bdir=	.
.PHONY: docs clean dev

docs:
	./bootstrap -q
	redo docs

clean:
	./bootstrap -q
	redo clean

dev: docs
	cd -- ${Bdir} && \
	IFS= read -r A < MY/var/A && \
	IFS= read -r b < MY/var/target && \
	IFS= read -r p < MY/opt/webrick/port && \
	$${A}/view -p "$${p}" -- "$${b}"
