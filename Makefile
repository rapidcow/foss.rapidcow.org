Bdir=	.
.PHONY:	app clean dev

site:
	./bootstrap -q
	redo site

clean:
	./bootstrap -q
	redo clean

dev: site
	cd -- ${Bdir} && \
	IFS= read -r b < MY/var/target && \
	IFS= read -r p < MY/var/opt/webrick/port && \
	${A:Q}/view -p "$${p}" -- "$${b}"
