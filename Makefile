CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4986-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4986 demo
grafico:
	./bin/ara4986 grafico assets/grafico.svg
serve:
	./bin/ara4986 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4986 demo
	./bin/ara4986 grafico /tmp/ara4986-grafico.svg
	diff assets/grafico.svg /tmp/ara4986-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4986-bin
clean:
	rm -f bin/ara4986-bin
