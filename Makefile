CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3831-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3831 demo
grafico:
	./bin/ara3831 grafico assets/grafico.svg
serve:
	./bin/ara3831 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3831 demo
	./bin/ara3831 grafico /tmp/ara3831-grafico.svg
	diff assets/grafico.svg /tmp/ara3831-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3831-bin
clean:
	rm -f bin/ara3831-bin
