# Makefile for IQ Length Normalization Paper
# Paper 18 in RF-QUANTUM-SCYTHE series

MAIN = main_signal_length_normalization
FIGSCRIPT = scripts/gen_figs_signal_length.py

# Standard LaTeX targets
.PHONY: all clean cleanall figs press

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex refs_ensemble_latency_energy.bib data/signal_length_callouts.tex data/signal_length_table.tex figs
	pdflatex -interaction=nonstopmode $(MAIN).tex
	bibtex $(MAIN)
	pdflatex -interaction=nonstopmode $(MAIN).tex
	pdflatex -interaction=nonstopmode $(MAIN).tex
	@echo "✅ Generated $(MAIN).pdf"
	@ls -lh $(MAIN).pdf

# Generate figures and data files
figs: data/signal_length_callouts.tex data/signal_length_table.tex figs/accuracy_vs_length.pdf figs/aliasing_vs_length.pdf

data/signal_length_callouts.tex data/signal_length_table.tex figs/accuracy_vs_length.pdf figs/aliasing_vs_length.pdf: $(FIGSCRIPT)
	python $(FIGSCRIPT)

# Quick compile for draft mode
draft: $(MAIN).tex data/signal_length_callouts.tex data/signal_length_table.tex
	pdflatex -interaction=nonstopmode $(MAIN).tex
	@echo "🚀 Draft generated (no bibliography)"

# Press-ready version (final build)
press: clean all
	@echo "📰 Press-ready $(MAIN).pdf generated"

# Cleanup targets
clean:
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot *.fdb_latexmk *.fls *.synctex.gz

cleanall: clean
	rm -f $(MAIN).pdf
	rm -f data/signal_length_callouts.tex data/signal_length_table.tex
	rm -f figs/accuracy_vs_length.pdf figs/aliasing_vs_length.pdf