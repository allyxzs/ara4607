CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4607-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4607 demo
grafico:
	./bin/ara4607 grafico assets/grafico.svg
serve:
	./bin/ara4607 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4607 demo
	./bin/ara4607 grafico /tmp/ara4607-grafico.svg
	diff assets/grafico.svg /tmp/ara4607-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4607-bin
clean:
	rm -f bin/ara4607-bin
