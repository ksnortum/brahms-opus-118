%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"

\include "includes/header-paper.ily"
\include "includes/title-page.ily"
\include "includes/intermezzo-op118-no1-parts.ily"
\include "includes/intermezzo-op118-no2-parts.ily"
\include "includes/ballade-op118-no3-parts.ily"
\include "includes/intermezzo-op118-no4-parts.ily"
\include "includes/romanze-op118-no5-parts.ily"
\include "includes/intermezzo-op118-no6-parts.ily"

% Title page

\titlePage

% Table of contents

\bookpart {
  \header {
    title = ##f
    subtitle = ##f
    composer = ##f
    arranger = ##f
    copyright = ##f
    tagline = ##f
  }
  \markuplist \table-of-contents
}

% PDFs

\tocItem \markup "No. 1, Intermezzo, Allegro non assai, ma molto appassionato" 
\intermezzoOneNotes
\pageBreak

\tocItem \markup "No. 2, Intermezzo, Andante teneramente"
\intermezzoTwoNotes
\pageBreak

\tocItem \markup "No. 3, Ballade, Allegro energico"
\balladeThreeNotes
\pageBreak

\tocItem \markup "No. 4, Intermezzo, Allegretto un poco agitato"
\intermezzoFourNotes
\pageBreak

\tocItem \markup "No. 5, Romanze, Andante"
\romanzeFiveNotes
\pageBreak

\tocItem \markup "No. 6, Intermezzo, Andante, largo e mesto"
\intermezzoSixNotes
\pageBreak

% Midi

\intermezzoOneMidi
\intermezzoTwoMidi
\balladeThreeMidi
\intermezzoFourMidi
\romanzeFiveMidi
\intermezzoSixMidi
