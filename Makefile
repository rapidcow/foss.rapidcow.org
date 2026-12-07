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
	IFS= read -r b < MY/var/target && \
	IFS= read -r p < MY/var/opt/webrick/port && \
	${A:Q}/view -p "$${p}" -- "$${b}"
