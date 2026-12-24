SRC      = glue.md
ODT      = glue.odt
HTML     = glue.html
CSS      = style.css
PDF      = glue.pdf
REF_ODT  = reference.odt   # Optional: your custom US Letter template

.PHONY: all odt html pdf clean

all: odt html pdf

odt: $(SRC)
	pandoc $(SRC) \
		$(if $(wildcard $(REF_ODT)),--reference-doc=$(REF_ODT),) \
		-f markdown-tex_math_dollars \
		-o $(ODT)

html: $(SRC)
	pandoc $(SRC) \
		-f markdown-tex_math_dollars \
		-o $(HTML)

pdf: html
# 	libreoffice --headless --convert-to pdf $(ODT)

# 	pandoc $(SRC) \
# 		--pdf-engine=xelatex \
# 		-o $(PDF)

# 	pandoc $(HTML) \
# 		--pdf-engine=weasyprint \
# 		--css=style.css \
# 		-o $(PDF)

	weasyprint $(HTML) $(PDF) -s $(CSS) --encoding utf-8

clean:
	rm -f $(ODT) $(HTML) $(PDF)