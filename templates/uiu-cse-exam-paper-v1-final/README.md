# UIU CSE Exam Paper Template

A LaTeX template for typesetting UIU CSE final exam papers, built
around a small set of custom macros so questions stay consistent and
easy to edit without touching raw LaTeX formatting each time.

This is a companion template to `uiu-cse-exam-paper-v1-mid`, but is a
fully independent package — its macro file, question numbering
convention, and layout are their own, adapted to how the real UIU
final exam papers are actually structured (bold `QUESTION N` block
headers with `[marks breakdown]`, rather than the midterm's numbered
`1.`, `2.`, `3.` inline style).

## Compiler

This template is built and tested against **Tectonic**. Other engines
(pdflatex, xelatex) have not been verified.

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
├── main.tex                 # Document shell — header, title block, \input list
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

## How to edit a question

Open the relevant file in `questions/` and edit the content directly.
Keep the `\question{}{}` and `\subquestion{}{}` calls at the top of
each part — the numbering and mark display depend on them.

Unlike the companion mid-term template, `\question` and `\subquestion`
here take the question number and sub-part letter as **explicit
arguments** rather than auto-incrementing (see Macro reference below).
Keep them consistent with the file's position in the paper when you
edit — nothing recalculates them for you.

## How to add a new question (Question 6) and render it

The template ships with five questions (`question1.tex`–`question5.tex`).
To add a sixth:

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

**2. Start it with the question header,** passing `6` explicitly as
the number (this macro does not auto-number):

```latex
\question{6}{2 + 3 = 5 Marks}

a) \hfill [2 Marks]

First part of the question, written as plain prose.

b) \hfill [3 Marks]

Second part of the question, written as plain prose.
```

Or, using `\subquestion` with the letter passed explicitly:

```latex
\question{6}{2 + 3 = 5 Marks}

\subquestion{a}{2}

First part of the question.

\subquestion{b}{3}

Second part of the question.
```

Code, output boxes, and diagrams go in the prose between the header
macros, using `javafile`, `splitcode`, `iotable`, `expectedoutput`, or
`\umlclass` as needed (see Macro reference).

**3. Add it to `main.tex`.** Insert a new `\input` line at the bottom:

```latex
\input{questions/question1}
\input{questions/question2}
\input{questions/question3}
\input{questions/question4}
\input{questions/question5}
\input{questions/question6}
```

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
after Question 5, with its `QUESTION 6` header and `[marks]` bracket
displayed the same way as Questions 1–5.

## How to remove or reorder questions

Comment out or reorder the `\input{...}` lines near the bottom of
`main.tex`. Because `\question`/`\subquestion` take their number and
letter as explicit arguments rather than auto-incrementing, removing
or reordering a question does **not** renumber the others automatically
— after reordering, go through the affected `questions/*.tex` files and
update their `\question{N}{...}`/`\subquestion{letter}{...}` arguments
by hand so the numbering stays sequential.

## Marks display convention

Keep mark values inside the `\question`/`\subquestion` arguments only
— don't hardcode `[X Marks]` text manually elsewhere in the prose.

## CO tagging convention

If tagging Course Outcomes (CO1, CO2, ...), append them after the
marks argument in square brackets in your own section text, e.g.
`\subquestion{a}{4} [CO1]`. This is optional and only used where a
question is explicitly mapped to a course outcome. (The companion
mid-term template does not include this convention — only one of the
four real midterm papers surveyed during that template's planning used
CO tags, so it was left out there rather than built in as unused
surface area.)

## Macro reference

### `\question{number}{marks}`
Top-level question header.
```latex
\question{1}{4 + 6 = 10}
```

### `\subquestion{letter}{marks}`
Sub-part header inside a question.
```latex
\subquestion{a}{4}
```

### `javafile` environment
A titled code box for a Java file.
```latex
\begin{javafile}{Shape.java}
public class Shape { ... }
\end{javafile}
```

### `splitcode` environment
Two-column "given code" vs "complete the code" layout.
```latex
\begin{splitcode}{Given Code}{Complete the Code}
\begin{lstlisting}
// left-hand code
\end{lstlisting}
\splitdivider
\begin{lstlisting}
// right-hand code
\end{lstlisting}
\end{splitcode}
```

### `iotable` environment
Sample Input / Output trace table. Rows follow standard tabular syntax.
```latex
\begin{iotable}
Enter index (0-2): 0 & Result = 10 \\ \hline
\end{iotable}
```

### `expectedoutput` environment
Framed console-output box, prefixed with `>` per the real final exam
papers surveyed during this template's planning.
```latex
\begin{expectedoutput}
> Result: 20
\end{expectedoutput}
```

### `\umlclass{Name}{fields}{methods}{x}{y}`
UML class box for use inside a `tikzpicture`. `x`/`y` are coordinates
in cm.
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

- No GUI/Swing question example or supporting macro yet.
- No multithreading question example yet.
- No page footer / page numbering (`Page X of Y`) yet.
- No dedicated CO-tag macro parameter yet — see convention above for
  the manual workaround.
- `\question`/`\subquestion` numbering and lettering is manual, not
  auto-incrementing — see "How to remove or reorder questions" above.