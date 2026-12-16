# Release Notes

## v1.2.6 - CircuitJS wiring and lamp states

The CircuitJS wiring check traces the JK inputs and twelve LED connections for all sixteen stable states. It checks ten normal transitions and six one-clock recoveries. The separate three-bit study includes its own Python test and editable Typst source.

Two additional breadboard photographs and four simulator captures illustrate the paired outputs. The one-page wiring reference explains the model assumptions and a recovery example. The seminar report and slides remain unchanged.

## v1.2.5 - Digital Concepts and Logic Gates Solution Notes

Released December 8, 2026.

- Added English editions of the student solutions for Chapter 1 (75 items) and Chapter 3 (57 items) as selectable PDFs and editable Typst.
- Verified the answers against the chapter sources in their original order and checked all six rendered pages.
- Reran the roundabout logic verification for the ten normal transitions, six recovery destinations, and sixteen decoder cases.

## v1.2.4 - Number Systems Solution Notes

Released December 8, 2026.

- Added 50 English solution explanations on number systems, binary arithmetic, parity, Hamming codes, and cyclic redundancy checks.

## v1.2.3 - Full Lamp Schedule Verification

Released December 7, 2026.

- Verified the exact A/C and B/D lamp pair for every stable four-bit input, including the six states outside the operating cycle.
- Checked each unused state's documented one-clock recovery destination and added the transition table to the README.
- Repackaged the project source alongside the original public report, slides, and worked examples.

## v1.2.2 - Digital Electronics Worked Examples

Released December 7, 2026.

- Added a two-page worked-example guide covering pulse timing, binary encodings, XOR, voltage margins, and the roundabout decoder. Its editable Typst source is included.
- Rechecked the guide's calculations, rendered both PDF pages, and reran the full counter and decoder logic suite.
- Included the existing public seminar report and slides alongside the new guide and updated source archive.

## v1.2.1 - Public Seminar Report and Slides

Released December 7, 2026.

- Added a 43-page, searchable PDF of the final roundabout-controller report. It preserves the figures, equations, 46 links, and Word pagination.
- Added review copies of the editable Word report and seven-slide PowerPoint deck with both authors credited. The public copies omit institutional student identifiers.
- Updated the report verifier to accept the public Word copy and documented the report formats on the project page.
- Passed the Word report checks and the ten valid transitions, six unused-state recoveries, and sixteen decoder cases.

## v1.2.0 - Final Seminar and Review Package

Release date: August 24, 2026

### Scope

This release updates the public repository to the final seminar design: a ten-state, gate-level roundabout traffic-light controller for paired approaches A/C and B/D.

### Changes

- Replaced the earlier portfolio narrative with concise US English documentation for the final 4-1-4-1 sequence.
- Added the importable CircuitJS source, hosted simulation link, and Windows launcher.
- Added a deterministic Node.js verifier for the valid sequence, unused-state recovery, decoder completeness, and mutually exclusive green phases.
- Added reproducible architecture, state, Karnaugh-map, timing, hero, and motion visuals.
- Added selected original hardware photographs with accurate captions.
- Added the English video narration, figure-generation scripts, and report-QA tools.
- Expanded repository metadata, topics, academic context, reviewer instructions, FAQ, and professional contact links.
- Kept the profile-view counter exclusively in the `lhlizdabezt/lhlizdabezt` profile README.

### Verification

- Logic verification: PASS for all ten valid transitions, all six unused states, and all sixteen decoder inputs.
- Seminar DOCX QA: PASS, 52 of 52 automated checks.
- Visual review: PASS for the hero SVG, all ten GIF states, four engineering figures, CircuitJS preview, and selected hardware photographs.
- Repository hygiene: PASS for tracked-file scope, link targets, UTF-8 text, and GitHub rendering constraints.

### Release artifacts

- Complete seminar submission bundle
- Final seminar report in DOCX format
- Presentation deck in PPTX format
- GitHub-generated source archives

## v1.1.2 - Reviewer Documentation and Visual Safety Pass

Released June 2, 2026.

- Expanded reviewer-facing documentation for the earlier mod-12 portfolio version.
- Added reproducible Node.js checks and explicit coursework boundaries.
- Removed connector drawings from the profile-facing SVG banner.

## v1.1.1 - English GIF Visual Safety

Released June 2, 2026.

- Converted the featured GIF to English and ASCII-safe labels.
- Removed moving connector, dashed, dotted, and scan-line patterns.
- Updated the visual generator to preserve those rendering constraints.

## v1.1.0 - Portfolio Documentation Refresh

Released May 23, 2026.

- Added review links, portfolio context, generated visuals, and local logic-check instructions.
- Packaged the original mod-12 coursework report and demonstration artifacts.

## v1.0.0 - Initial Portfolio Release

Released May 23, 2026.

- Published the first GitHub portfolio package for the roundabout traffic-light controller.
- Included the original CircuitJS model, report, demonstration media, and logic verifier.
