# UIU CSE Exam Paper Template (Circuit / Image-Based)

A LaTeX template for typesetting UIU CSE sample question papers for
EEE-related courses required in the CSE curriculum (e.g. Electrical
Circuits), built around a small set of custom macros so questions
stay consistent and easy to edit without touching raw LaTeX
formatting each time.

Unlike the companion `uiu-cse-exam-paper-v1-mid` and
`uiu-cse-exam-paper-v1-final` templates, this one is **not split into
two separate packages**. Real EEE-related mid and final papers differ
mainly in total marks and header wording, not layout — so this single
template covers both, and a faculty member switches between Mid and
Final manually before compiling (see "Switching between Mid and
Final" below).

## Compiler

This template is built and tested against **Tectonic**. Other engines
(pdflatex, xelatex) have not been officially verified.

## Note on loading exam-macros.sty

`main.tex` loads the macro file with:
```latex
\input{preamble/exam-macros.sty}
```
Do **not** change this to `\usepackage{preamble/exam-macros}` —
package-name resolution does not work reliably across subfolders in
this build environment and will fail to compile.

## Folder structure

```
.
├── main.tex                 # Document shell — header call, \input list
├── sample.pdf
├── preamble/
│   └── exam-macros.sty      # All custom macros (do not edit unless changing style)
├── assests/
│   ├── uiu_logo.png         # University logo
│   ├── figure1.png
│   ├── figure2.png
│   ├── figure3.png
│   ├── figure4a.png
│   └── figure4b.png
└── questions/
    ├── question1.tex
    ├── question2.tex
    ├── question3.tex
    └── question4.tex
```

All images — logo and question figures alike — live together in
`assests/`, since `\graphicspath{{assests/}}` resolves any filename
passed to `\includegraphics`/`\QuestionFigure` against this one
folder.

## Header fields

The exam header is set by a single `\ExamHeader` call near the top of
`main.tex`:

```latex
\ExamHeader{Dept. of Computer Science \& Engineering (CSE)}{Final/Mid, Trimester: [Trimester year]}{CSE 113 / EEE 2113}{Electrical Circuits}{40}{2 Hours}
```

The six arguments, in order:

1. Department line
2. Exam title / trimester — currently a placeholder, `Final/Mid,
   Trimester: [Trimester year]`; see "Switching between Mid and
   Final" below for how to fill this in
3. Course code
4. Course title
5. Total marks
6. Duration

## Switching between Mid and Final

This template ships with a placeholder header and Final-style total
marks (40). Before compiling a real paper, a faculty member needs to
manually pick Mid or Final and update three things:

**1. Exam title text.** In the second argument of `\ExamHeader`,
replace `Final/Mid, Trimester: [Trimester year]` with one of:
```latex
Final Exam, Trimester: Spring 2026
```
or
```latex
Mid Exam, Trimester: Spring 2026
```

**2. Total marks.** In the fifth argument of `\ExamHeader`:
- **Final** — leave as `40` (the current default).
- **Mid** — change to `30`.

**3. Per-question mark distribution.** The four shipped questions
default to **10 marks each (40 total)**, matching Final. For Mid,
rebalance the marks across `questions/question1.tex`–`question4.tex`
so they total 30. Two things need updating per question when you do:

- The `\QuestionHeader{...}{N}` call's second argument (the marks
  shown next to the question title).
- The bracketed sub-mark breakdown inside the matching
  `\QuestionBody{...}{[..]}{...}` call, so the sub-parts still sum to
  the new per-question total.

For example, one way to scale Question 1 down from 10 to 8 marks:

```latex
\QuestionHeader{Question 1: Answer all the questions.}{8}
\QuestionBody{...}{[6+2]}{CO3}
```

There's no single "correct" 30-mark split — how marks are
redistributed across sub-parts is a judgment call left to the faculty
member setting the paper, based on which parts matter more for that
particular exam.

## How to edit a question

Open the relevant file in `questions/` and edit the content directly.
Each question is built from three macro calls, in order:

```latex
\QuestionHeader{Question N: ...}{marks}
\QuestionBody{stem text}{[sub-mark breakdown]}{CO tag}
\QuestionFigure{figureN.png}{Caption}
```

Keep this order — `\QuestionBody` and `\QuestionFigure` are laid out
assuming they follow directly after `\QuestionHeader`.

## How to add a new question (Question 5) and render it

The template ships with four questions (`question1.tex`–`question4.tex`).
To add a fifth:

**1. Create the new question file.** Inside the `questions/` folder,
create a new file named `question5.tex`.

- **In Overleaf:** right-click the `questions` folder in the file
  panel → **New File** → type `question5.tex` → Enter.
- **In a desktop editor** (TeXstudio, VS Code, etc.): use
  **File → New File**, then **Save As** into the `questions/` folder
  with the name `question5.tex`.
- **From a terminal**, if you prefer: `touch questions/question5.tex`.

**2. Write the question using the three macros:**

```latex
\QuestionHeader{Question 5: Answer all the questions.}{10}
\QuestionBody{
For the circuit shown in Figure~5 answer:
\begin{enumerate}
\item First part.
\item Second part.
\end{enumerate}}{[5+5]}{CO4}
\QuestionFigure{figure5.png}{Figure 5}
```

Add the image file itself (`figure5.png`) into `assests/` alongside
the existing figures.

**3. Add it to `main.tex`.** Insert a new `\input` line at the bottom:

```latex
\input{questions/question1}
\input{questions/question2}
\input{questions/question3}
\input{questions/question4}
\input{questions/question5}
```

**4. Update the total marks.** Add Question 5's marks to the
`\ExamHeader` total-marks argument (fifth argument) — e.g. if the
paper was at 40 and Question 5 is worth 10, change it to 50, or
rebalance the other questions down to keep the paper at 40/30
depending on Mid or Final.

**5. Compile.** From the template's root folder:

```bash
tectonic main.tex
```

or, if working locally with a full TeX Live install instead of
Tectonic:

```bash
pdflatex main.tex
pdflatex main.tex   # run twice for page numbers/references
```

This produces `main.pdf`. Open it and check that Question 5 appears
after Question 4, with its header, marks, and figure displayed the
same way as Questions 1–4.

## How to remove or reorder questions

Comment out or reorder the `\input{...}` lines near the bottom of
`main.tex`. Because each question's number is written directly into
its own `\QuestionHeader{Question N: ...}` text (not auto-generated),
reordering or removing a question does **not** renumber the others
automatically — after reordering, go through the affected
`questions/*.tex` files and update the `Question N` text and any
`Figure N` references by hand so numbering stays sequential.

## Replacing the sample figures with real content

The five images shipped in `assests/` (`figure1.png`, `figure2.png`,
`figure3.png`, `figure4a.png`, `figure4b.png`) are **placeholders** —
each one just renders a gray "Sample Image" box, not an actual
circuit diagram. Before this template can be used for a real paper,
every sample figure needs to be replaced with the real diagram it's
meant to represent.

**1. Prepare the real diagram** as an image file (PNG or PDF — see
"How to replace a figure with a PDF instead of a PNG" below for the
PDF case).

**2. Replace the file in `assests/`,** keeping the same filename as
the placeholder it replaces (e.g. your real Question 1 circuit
diagram should be saved as `figure1.png`, overwriting the sample).
Keeping filenames unchanged means you don't need to touch the
`\QuestionFigure{...}` calls in the `questions/*.tex` files at all —
only the image content changes.

**3. Recompile and check the figure** renders at a reasonable size
and stays legible — hand-drawn or scanned circuit diagrams sometimes
need the `\QuestionFigure[width]{...}` optional argument adjusted
(e.g. `[0.6]` instead of the default `0.5`) if the real diagram is
more detailed than the placeholder box was.

**4. Update the caption** if needed — the second argument to
`\QuestionFigure` (e.g. `Sample Title`, `Figure 2`) is just placeholder
caption text in the shipped questions and should be replaced with a
real, descriptive caption once the actual diagram is in place.

This step applies to every question that includes a
`\QuestionFigure` call — none of the shipped questions have real
diagrams yet, so all five images need replacing before publishing,
not just the ones a faculty member happens to edit.

## How to replace a figure with a PDF instead of a PNG

Every figure is inserted via `\QuestionFigure{filename}{caption}`,
which passes `filename` straight through to `\includegraphics`. Both
pdfLaTeX and Tectonic accept PDF figures the same way they accept PNG
ones, so switching a figure to a vector PDF only needs the filename
updated — no macro changes.

**1. Add the PDF file** into `assests/`, e.g. `figure1.pdf`.

**2. Update the `\QuestionFigure` call** in the matching
`questions/questionN.tex` file to reference the new filename:

```latex
\QuestionFigure{figure1.pdf}{Sample Title}
```

**3. Remove or rename the old PNG** once the PDF is in place. Because
`\QuestionFigure` always receives the filename with its extension
explicitly written out, having both `figure1.png` and `figure1.pdf`
sitting in `assests/` at the same time won't cause ambiguity for this
template's own compile — but it's still good practice to remove the
unused file so `assests/` doesn't accumulate stale images over time.

**4. Width scaling still works the same way** — the optional first
argument to `\QuestionFigure` (e.g. `\QuestionFigure[0.45]{...}{...}`,
used for the side-by-side Figure 4a/4b pair) applies identically to
PDF figures, since it's just setting `\includegraphics`'s width
relative to `\textwidth`.

## Marks display convention

- `\QuestionHeader{title}{marks}` — the question's total marks,
  displayed to the right of the title text.
- `\QuestionBody{stem}{[breakdown]}{CO tag}` — the stem text, with the
  sub-mark breakdown (e.g. `[4+3+3]`) and CO tag displayed in their
  own right-aligned columns beside it.
- `\QuestionFigure[width]{file}{caption}` — figure block, centered,
  with an auto-numbered `Figure N: caption` beneath it. Width defaults
  to `0.5\textwidth` if the optional argument is omitted.

Keep the `\QuestionHeader` total and the `\QuestionBody` bracket
breakdown consistent with each other — the macros don't validate that
the bracketed sub-marks actually sum to the header total, so this is
a manual check after any edit (particularly relevant when rebalancing
marks for a Mid paper — see "Switching between Mid and Final" above).

## Macro reference

### `\ExamHeader{dept}{title/trimester}{course code}{course title}{total marks}{duration}`
Full exam header block — university name, logo, department, exam
title, course info, marks/duration line, and the unfair-means
disclaimer, followed by a horizontal rule.
```latex
\ExamHeader{Dept. of Computer Science \& Engineering (CSE)}{Final Exam, Trimester: Spring 2026}{CSE 113 / EEE 2113}{Electrical Circuits}{40}{2 Hours}
```

### `\QuestionHeader{title}{marks}`
Question title row with right-aligned total marks.
```latex
\QuestionHeader{Question 1: Answer all the questions.}{10}
```

### `\QuestionBody{stem}{breakdown}{CO tag}`
Question stem text with right-aligned sub-mark breakdown and CO tag
columns.
```latex
\QuestionBody{Determine the Thevenin equivalent circuit.}{[4+3+3]}{CO3}
```

### `\QuestionFigure[width]{file}{caption}`
Centered figure block with an auto-numbered caption. `width` is
optional, given as a fraction of `\textwidth` (default `0.5`).
```latex
\QuestionFigure[0.45]{figure4a.png}{Figure 4a}
```

## Known limitations / planned additions

- All five shipped figures are placeholder "Sample Image" boxes, not
  real diagrams — see "Replacing the sample figures with real
  content" above; this must be done before the template is usable for
  an actual paper.
- No dedicated Mid/Final toggle macro — switching is a manual edit of
  the `\ExamHeader` title text, total marks, and per-question mark
  distribution (see "Switching between Mid and Final" above).
- No code-listing, output-box, or UML macros (`javafile`,
  `splitcode`, `iotable`, `expectedoutput`, `\umlclass`) — this
  template is image/diagram-based only, unlike the companion mid and
  final templates.
- Figures are static image files (PNG by default, PDF supported — see
  "How to replace a figure with a PDF instead of a PNG"), not
  generated in-document like the other templates' `tikzpicture`-based
  UML diagrams.
- `\QuestionHeader` and `\QuestionBody` marks are not
  cross-validated against each other — keep the header total and the
  bracketed breakdown in sync manually after any edit.