Bdir=	.
.PHONY: docs clean dev

docs:
	./bootstrap -qB ${Bdir}
	(cd ${Bdir} && redo docs/all)

clean:
	./bootstrap -qB ${Bdir}
	redo clean

dev: docs
	cd -- ${Bdir} && \
	IFS= read -r A < MY/var/A && \
	IFS= read -r b < MY/var/target && \
	IFS= read -r ruby < MY/var/bin/ruby && \
	IFS= read -r p < MY/opt/webrick/port && \
	$${ruby} "$${A}/view" -p "$${p}" -- "$${b}"
