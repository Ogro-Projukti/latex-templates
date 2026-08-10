# UIU CSE Midterm Exam Paper Template

A LaTeX template for typesetting UIU CSE midterm exam papers, built
around a small set of custom macros so questions stay consistent and
easy to edit without touching raw LaTeX formatting each time.

This is a companion template to `uiu-cse-exam-paper-v1-final`, but is
a fully independent package — its macro file, question numbering
convention, and layout are their own, adapted to how the real UIU
midterm papers are actually structured (numbered `1.`, `2.`, `3.`
questions with `(a)`, `(b)`, `(c)` sub-parts, rather than the final
exam's bold `QUESTION N` block headers).

## Compiler

This template is built and tested against **Tectonic**. Other engines
(pdflatex, xelatex) have not been verified, though it was developed
and checked locally with pdfTeX during authoring and compiled clean.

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
├── main.tex                 # Document shell — header fields, \input list
├── sample.pdf
├── preamble/
│   └── exam-macros.sty      # All custom macros (do not edit unless changing style)
├── assests/
│   └── uiu_logo.png         # University logo
└── questions/
    ├── question1.tex
    ├── question2.tex
    ├── question3.tex
    ├── question4.tex
    └── question5.tex
```

## Header fields

Near the top of `main.tex`, edit these per term — everything else in
the file (question numbering, marks layout, disclaimer text) stays
fixed:

```latex
\examcourse{CSE 1115: Object Oriented Programming}
\examterm{Mid: Spring 2026}
\exammarks{30}
\examtime{1 hour 30 minutes}
\examinstructions{Answer all five questions. The numbers on the right of the questions denote their marks.}
```

If you add a sixth question (see below), remember to update
`\examinstructions` from "five questions" to "six questions."

## How to edit a question

Open the relevant file in `questions/` and edit the content directly.
Each question starts with a `\question{marks}{stem}` call — keep this
at the top of the file so the numbering and mark display stay correct.

## How to add a new question (Question 6) and render it

The template ships with five questions (`question1.tex`–`question5.tex`,
30 marks total), matching the real midterm papers' convention. To add
a sixth question:

**1. Create the new question file.** Inside the `questions/` folder,
create a new file named `question6.tex`.

- **In Overleaf:** right-click the `questions` folder in the file
  panel → **New File** → type `question6.tex` → Enter.
- **In a desktop editor** (TeXstudio, VS Code, etc.): use
  **File → New File**, then **Save As** into the `questions/` folder
  with the name `question6.tex`.
- **From a terminal**, if you prefer: `touch questions/question6.tex`.

The file just needs to exist and be empty at this point — content goes
in next.

**2. Write the question using the macros.** At minimum it needs a
`\question{marks}{stem}` call. A minimal example:

```latex
\question{5}{Consider the following code and answer the parts below.}

\begin{javafile}{Example.java}
\begin{lstlisting}
class Example {
    // your code here
}
\end{lstlisting}
\end{javafile}

\subquestion{2}{First part of the question.}
\subquestion{3}{Second part of the question.}
```

If the question has more than one `\subquestion`/`\subpart`, pass the
mark breakdown as the first argument to `\question` instead of just
the total, so it displays like the real papers do — e.g.
`\question{2 + 3 = 5}{...}` instead of `\question{5}{...}`. A
single-part question (no sub-parts) just gets its plain total, e.g.
`\question{5}{...}`.

**3. Add it to `main.tex`.** Insert a new `\input` line after the
existing five, and update the total marks and instructions line:

```latex
\input{questions/question1}
\input{questions/question2}
\input{questions/question3}
\input{questions/question4}
\input{questions/question5}
\input{questions/question6}
```

```latex
\exammarks{35}  % 30 + Question 6's marks
\examinstructions{Answer all six questions. The numbers on the right of the questions denote their marks.}
```

(Adjust `\exammarks` to whatever the new total actually is — if
Question 6 is worth 5 marks and the original five totaled 30, the new
total is 35.)

**4. Compile.** From the template's root folder:

```bash
tectonic main.tex
```

or, if working locally with a full TeX Live install instead of
Tectonic:

```bash
pdflatex main.tex
pdflatex main.tex   # run twice if page numbers/references need it
```

This produces `main.pdf`. Open it and check that Question 6 appears
after Question 5, numbered `6.`, with its marks trailing at the end of
its last line — the same layout as Questions 1–5.

**5. Update `meta.json`** if the change is meant to ship as a new
version of the template — bump `version`, update `lastUpdated`, and
adjust `description` if Question 6 introduces a macro or feature
(e.g. `iotable`) that the rest of the template doesn't currently use.

## How to remove or reorder questions

Comment out or reorder the `\input{...}` lines near the bottom of
`main.tex`. Remember that `\question` auto-numbers sequentially based
on how many times it has been called, in order — so removing or
reordering `\input` lines automatically renumbers the questions
correctly; you do not need to manually change `1.`, `2.`, `3.` inside
the individual question files.

## Marks display convention

Marks are shown trailing the end of the question/sub-part's last line
of text (via `\hfill`), not in a separate reserved column — this
matches the real papers and avoids the large empty gap a fixed-width
column produces when the stem text is short.

- `\question{marks}{stem}` — for a question with only one part, pass
  the plain total: `\question{6}{...}`. For a question with multiple
  `\subquestion`/`\subpart` calls, pass the breakdown so it reads like
  the real papers: `\question{3 + 3 = 6}{...}`.
- `\subquestion{marks}{stem}` — starts a new `(a)`, `(b)`, `(c)`
  labelled block; the letter auto-increments and resets with each new
  `\question`.
- `\subpart{marks}{stem}` — for sub-parts that continue in running
  prose instead of starting a new block, e.g. a single paragraph
  listing `(a) ... (b) ... (c) ...` inline (see `question5.tex` for a
  working example).

No CO-tag convention is used in this template (unlike the final exam
template's optional `[CO1]` tags) — only one of the four real midterm
papers surveyed during planning used CO tags, so it was left out
rather than built in as unused surface area.

## Macro reference

### `\question{marks}{stem}`
Numbered question header — prints `N. <stem>` with `(marks)` trailing
the last line of text.

### `\subquestion{marks}{stem}`
Lettered sub-part — prints `(a) <stem>` with `(marks)` trailing the
last line, auto-incrementing per question.

### `\subpart{marks}{stem}`
Inline lettered marker for sub-parts that read as continuous prose
rather than separate blocks — prints `(a) stem (marks)` in place,
without starting a new paragraph.

### `javafile` environment
A titled code box for a single Java file.
```latex
\begin{javafile}{Shape.java}
\begin{lstlisting}
public class Shape { ... }
\end{lstlisting}
\end{javafile}
```

### `splitcode` environment
Two-column "given file / complete file" layout, with `\splitdivider`
switching from the left listing to the right one.
```latex
\begin{splitcode}{Given.java}{Main.java}
\begin{lstlisting}
// left-hand code
\end{lstlisting}
\splitdivider
\begin{lstlisting}
// right-hand code
\end{lstlisting}
\end{splitcode}
```

### `plainoutput` environment
Boxed console-output block, no `>` prompt prefix — matches the
convention used across the real midterm papers surveyed (unlike the
final exam template's arrow-prefixed `expectedoutput` box, which is
also still available in this template's macro file for compatibility
but not used in the shipped questions).
```latex
\begin{plainoutput}
Result: 42\\
Done.
\end{plainoutput}
```
Use `\\` for line breaks inside `plainoutput` — plain newlines in the
source collapse into a single paragraph.

### `iotable` environment
Sample Input / Output trace table, carried over from the final exam
template's macro set. Not used in the current five shipped questions,
but available if a future question needs it.
```latex
\begin{iotable}
Input here & Output here \\ \hline
\end{iotable}
```

### `\umlclass{Name}{fields}{methods}{x}{y}`
UML class box for use inside a `tikzpicture`. `x`/`y` are coordinates
in cm. Keep field/method text short — the box has a fixed width
(`text width=4.2cm`), and long constructor signatures will wrap
awkwardly if not abbreviated (see `question4.tex`, which uses
`Appliance(...)` rather than spelling out the full parameter list
inside the box).
```latex
\begin{tikzpicture}
  \umlclass{Product}
           {- name : String\\ - price : double}
           {+ getPrice() : double}
           {0}{0}
\end{tikzpicture}
```
Connect two boxes with an inheritance arrow:
```latex
\draw[inherits] (Subclass) -- (Superclass);
```

## Known limitations / planned additions

- No CO-tag macro or convention (see "Marks display convention" above).
- `iotable` is defined but unused by the current question set.
- No page footer / page numbering beyond the bare centered page number.
- `preview.png`/`assests/uiu_logo.png` currently uses a placeholder
  logo generated during development — replace with the real UIU crest
  before publishing.~~~~