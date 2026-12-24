SRC      = glue.md
ODT      = glue.odt
PDF      = glue.pdf
REF_ODT  = reference.odt   # Optional: your custom US Letter template

.PHONY: all odt pdf clean

all: odt pdf

odt: $(SRC)
	pandoc $(SRC) \
		$(if $(wildcard $(REF_ODT)),--reference-doc=$(REF_ODT),) \
		-f markdown-tex_math_dollars \
		-o $(ODT)

pdf: odt
	libreoffice --headless --convert-to pdf $(ODT)

clean:
	rm -f $(ODT) $(PDF)