% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Maiden Voyage" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <a\5 e'\4 g'\3 c''\2>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 a'\2>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <a\5 e'\4 g'\3 c''\2>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <df'\4 af'\3 bf'\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <df'\4 af'\3 bf'\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <df'\4 af'\3 bf'\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <df'\4 af'\3 bf'\2 ef''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta \break
  <gs\5 e'\3 b'\2 ds''\1>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta
  <gs\5 e'\3 b'\2 cs''\1>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta
  <gs\5 e'\3 b'\2 cs''\1>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta
  <cs\6 b\4 e'\3 a'\2>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta
  <a\5 e'\4 g'\3 c''\2>1^\markup { \concat { "A" "m7" "/" "D" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "C" "m7" "/" "F" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
