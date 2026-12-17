XSLT = xsltproc
XML  = ifs.xml
XSL  = ifs.xsl

# Couleurs choisies pour correspondre plus ou moins aux exemples

validate:
	xmllint --noout --schema ifs.xsd $(XML) && echo "Document valide"

st1.svg: # spiral triangle 1
	$(XSLT) --param shape "'triangle'" \
	        --param transformset "'spiral-triangle'" \
	        --param rank 1 \
	        --param fill "'none'" --param stroke "'black'" \
	        $(XSL) $(XML) > $@

st4.svg: # spiral triangle 4
	$(XSLT) --param shape "'triangle'" \
	        --param transformset "'spiral-triangle'" \
	        --param rank 4 \
	        --param fill "'none'" --param stroke "'black'" \
	        $(XSL) $(XML) > $@

ss4.svg: # spiral square 4
	$(XSLT) --param shape "'square'" \
	        --param transformset "'spiral-square'" \
	        --param rank 4 \
	        --param fill "'none'" --param stroke "'black'" \
	        $(XSL) $(XML) > $@

sp4.svg: # spiral pentagon 4
	$(XSLT) --param shape "'pentagon'" \
	        --param transformset "'spiral-pentagon'" \
	        --param rank 4 \
	        --param fill "'none'" --param stroke "'black'" \
	        $(XSL) $(XML) > $@

spt1.svg: # sierpinski triangle 1
	$(XSLT) --param shape "'triangle'" \
	        --param transformset "'sierpinski-triangle'" \
	        --param rank 1 \
	        --param fill "'blue'" --param stroke "'none'" \
	        $(XSL) $(XML) > $@

spt4.svg: # sierpinski triangle 4
	$(XSLT) --param shape "'triangle'" \
	        --param transformset "'sierpinski-triangle'" \
	        --param rank 4 \
	        --param fill "'blue'" --param stroke "'none'" \
	        $(XSL) $(XML) > $@

spc4.svg: # sierpinski carpet 4
	$(XSLT) --param shape "'square'" \
	        --param transformset "'sierpinski-carpet'" \
	        --param rank 4 \
	        --param fill "'blue'" --param stroke "'none'" \
	        $(XSL) $(XML) > $@

spp1.svg: # sp pentagon 1
	$(XSLT) --param shape "'pentagon'" \
	        --param transformset "'sierpinski-pentagon'" \
	        --param rank 1 \
	        --param fill "'blue'" --param stroke "'none'" \
	        $(XSL) $(XML) > $@

spp4.svg: # sp pentagon 4
	$(XSLT) --param shape "'pentagon'" \
	        --param transformset "'sierpinski-pentagon'" \
	        --param rank 4 \
	        --param fill "'blue'" --param stroke "'none'" \
	        $(XSL) $(XML) > $@

composed.svg: # composed example
	$(XSLT) --param shape          "'pentagon'" \
	        --param transformset   "'sierpinski-pentagon-id'" \
	        --param rank           4 \
	        --param transformset2  "'spiral-pentagon'" \
	        --param rank2          4 \
	        --param fill           "'white'" \
	        --param stroke         "'black'" \
	        --param stroke-width   0.3 \
	        $(XSL) $(XML) > $@

spirals: st1.svg st4.svg ss4.svg sp4.svg

sierpinski: spt1.svg spt4.svg spc4.svg spp1.svg spp4.svg

all: validate spirals sierpinski composed.svg

clean:
	rm -f *.svg