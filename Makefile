CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6092-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6092 demo
grafico:
	./bin/ara6092 grafico assets/grafico.svg
serve:
	./bin/ara6092 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6092 demo
	./bin/ara6092 grafico /tmp/ara6092-grafico.svg
	diff assets/grafico.svg /tmp/ara6092-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6092-bin
clean:
	rm -f bin/ara6092-bin
