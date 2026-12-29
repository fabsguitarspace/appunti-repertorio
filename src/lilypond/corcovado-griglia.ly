% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Corcovado (Quiet Nights of Quiet Stars)" subtitle = "Forma e sigle" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 222\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key c \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "dim7" } } b'4 b'4^\markup { \concat { "F" "maj7" } } b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "dim7" } } b'4 b'4^\markup { \concat { "F" "maj7" } } b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
