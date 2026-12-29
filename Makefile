CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5911-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5911 demo
grafico:
	./bin/ara5911 grafico assets/grafico.svg
serve:
	./bin/ara5911 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5911 demo
	./bin/ara5911 grafico /tmp/ara5911-grafico.svg
	diff assets/grafico.svg /tmp/ara5911-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5911-bin
clean:
	rm -f bin/ara5911-bin
