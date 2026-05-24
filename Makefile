.PHONY: help validate-docs validate-xml validate-links validate-snippets \
        validate-diagrams render-html render-pdf render-diagrams clean

DITA_MAP     := dita/maps/runbook.ditamap
OUT_HTML     := out/html5
OUT_PDF      := out/pdf
DIAGRAM_SRC  := diagrams/source
DIAGRAM_PNG  := diagrams/png

help:
	@echo "Solo SaaS Operations Runbook — build targets"
	@echo ""
	@echo "  make validate-docs      Run all validation checks"
	@echo "  make validate-xml       Check DITA XML well-formedness (requires xmllint)"
	@echo "  make validate-links     Check all cross-reference hrefs resolve"
	@echo "  make validate-snippets  Lint shell snippets in DITA codeblocks (requires shellcheck)"
	@echo "  make validate-diagrams  Verify every .mmds has a rendered .png"
	@echo "  make render-html        Render DITA to HTML5 (requires DITA-OT 4.x)"
	@echo "  make render-pdf         Render DITA to PDF (requires DITA-OT 4.x + PDF2 plugin)"
	@echo "  make render-diagrams    Regenerate all PNGs from Mermaid sources (requires mmdc)"
	@echo "  make clean              Remove generated output"

# ---------- Validation ---------------------------------------------------

validate-docs: validate-xml validate-links validate-snippets validate-diagrams
	@echo ""
	@echo "All validation checks passed."

validate-xml:
	@echo "=== Validating DITA XML well-formedness ==="
	@find dita -name '*.dita' -o -name '*.ditamap' | sort | while read f; do \
	  xmllint --noout "$$f" 2>&1 && echo "OK: $$f" || { echo "FAIL: $$f"; exit 1; }; \
	done
	@echo "XML validation complete. Topics: $$(find dita -name '*.dita' | wc -l | tr -d ' ')"

validate-links:
	@echo "=== Validating internal cross-references ==="
	python3 scripts/validate-links.py

validate-snippets:
	@echo "=== Linting shell snippets ==="
	@bash scripts/validate-snippets.sh

validate-diagrams:
	@echo "=== Checking diagram source/PNG parity ==="
	@missing=0; \
	for src in $(DIAGRAM_SRC)/*.mmds; do \
	  base=$$(basename "$$src" .mmds); \
	  if [ ! -f "$(DIAGRAM_PNG)/$$base.png" ]; then \
	    echo "MISSING PNG: $$src"; missing=$$((missing + 1)); \
	  fi; \
	done; \
	if [ $$missing -gt 0 ]; then \
	  echo "$$missing PNGs missing. Run: make render-diagrams"; exit 1; \
	fi; \
	echo "All $$(ls $(DIAGRAM_SRC)/*.mmds | wc -l | tr -d ' ') .mmds files have PNGs."

# ---------- Rendering ----------------------------------------------------

render-html:
	@echo "=== Rendering HTML5 output ==="
	@command -v dita >/dev/null 2>&1 || { echo "ERROR: DITA-OT not found. Install from https://www.dita-ot.org/"; exit 1; }
	dita --input=$(DITA_MAP) --format=html5 --output=$(OUT_HTML)
	@echo "HTML5 output: $(OUT_HTML)"

render-pdf:
	@echo "=== Rendering PDF output ==="
	@command -v dita >/dev/null 2>&1 || { echo "ERROR: DITA-OT not found. Install from https://www.dita-ot.org/"; exit 1; }
	dita --input=$(DITA_MAP) --format=pdf2 --output=$(OUT_PDF)
	@echo "PDF output: $(OUT_PDF)"

render-diagrams:
	@echo "=== Regenerating Mermaid PNGs ==="
	@command -v mmdc >/dev/null 2>&1 || { echo "ERROR: mmdc not found. Run: npm install -g @mermaid-js/mermaid-cli"; exit 1; }
	@for src in $(DIAGRAM_SRC)/*.mmds; do \
	  base=$$(basename "$$src" .mmds); \
	  echo "Rendering: $$base"; \
	  mmdc -i "$$src" -o "$(DIAGRAM_PNG)/$$base.png" --quiet; \
	done
	@echo "Rendered $$(ls $(DIAGRAM_SRC)/*.mmds | wc -l | tr -d ' ') diagrams."

# ---------- Clean --------------------------------------------------------

clean:
	rm -rf out/
