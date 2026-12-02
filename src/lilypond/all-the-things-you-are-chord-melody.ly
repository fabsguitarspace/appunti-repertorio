% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "All the Things You Are" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 438\mm ragged-right = ##f ragged-last-bottom = ##t }
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <f\4 c'\3 ef'\2 af'\1>1^\markup { \concat { "F" "m7" } } \bar "|"
  <bf\4 f'\3 af'\2 df''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|"
  <ef\5 bf\4 df'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|"
  <af\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \break
  <df\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|"
  <g\4 d'\3 f'\2 b'\1>1^\markup { \concat { "G" "7" } } \bar "|"
  <c\5 g\4 b\3 e'\2>1^\markup { \concat { "C" "maj7" } } \bar "|"
  <c\5 g\4 b\3 e'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \break
  \section \sectionLabel "A" <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } \bar "|"
  <f\4 c'\3 ef'\2 af'\1>1^\markup { \concat { "F" "m7" } } \bar "|"
  <bf,\5 f\4 af\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|"
  <ef\4 bf\3 d'\2 g'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \break
  <af\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|"
  <a\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a\5 fs'\3 c''\2 d''\1>1^\markup { \concat { "D" "7" } } \bar "|"
  <g\5 d'\4 fs'\3 b'\2>1^\markup { \concat { "G" "maj7" } } \bar "|"
  <g\5 d'\4 fs'\3 b'\2>1^\markup { \concat { "G" "maj7" } } <b\5 gs'\3 d''\2 g''\1>1^\markup { \concat { "E" "7" } } \bar "|" \break
  \section \sectionLabel "B" <a\5 g'\3 c''\2 d''\1>1^\markup { \concat { "A" "m7" } } \bar "|"
  <a\5 d'\4 fs'\3 c''\2>1^\markup { \concat { "D" "7" } } \bar "|"
  <g\5 d'\4 fs'\3 b'\2>1^\markup { \concat { "G" "maj7" } } \bar "|"
  <g\5 d'\4 fs'\3 b'\2>1^\markup { \concat { "G" "maj7" } } \bar "|" \break
  <a\5 c'\4 e'\3 b'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|"
  <ds\6 b\4 fs'\3 a'\2>1^\markup { \concat { "B" "7" } } \bar "|"
  <e\5 b\4 ds'\3 gs'\2>1^\markup { \concat { "E" "maj7" } } \bar "|"
  <c\6 bf\4 e'\3 af'\2>1^\markup { \concat { "C" "7" } } \bar "|" \break
  \section \sectionLabel "A" <f\5 c'\4 ef'\3 af'\2>1^\markup { \concat { "F" "m7" } } \bar "|"
  <bf\4 f'\3 af'\2 df''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|"
  <ef\5 bf\4 df'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|"
  <af\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \break
  <df\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|"
  <bf\4 ff'\3 gf'\2 ef''\1>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|"
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } \bar "|"
  <d\5 af\4 b\3 f'\2>1^\markup { \concat { "B" "dim7" } } \bar "|" \break
  <bf,\5 f\4 af\3 df'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|"
  <bf\5 g'\3 df''\2 ef''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|"
  <ef\6 c'\4 g'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|"
  r1^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } r1^\markup { \concat { "C" "7" } } \bar "|" \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key af \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
