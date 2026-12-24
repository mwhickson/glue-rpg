SRC      = glue.md
ODT      = glue.odt
PDF      = glue.pdf
FILTER   = pagebreak.lua
REF_ODT  = reference.odt   # Optional: your custom US Letter template

.PHONY: all odt pdf clean

all: odt pdf

odt: $(SRC) $(FILTER)
	pandoc $(SRC) \
		--lua-filter=$(FILTER) \
		$(if $(wildcard $(REF_ODT)),--reference-doc=$(REF_ODT),) \
		-o $(ODT)

pdf: odt
	libreoffice --headless --convert-to pdf $(ODT)

clean:
	rm -f $(ODT) $(PDF)