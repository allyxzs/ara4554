CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4554-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4554 demo
grafico:
	./bin/ara4554 grafico assets/grafico.svg
serve:
	./bin/ara4554 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4554 demo
	./bin/ara4554 grafico /tmp/ara4554-grafico.svg
	diff assets/grafico.svg /tmp/ara4554-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4554-bin
clean:
	rm -f bin/ara4554-bin
