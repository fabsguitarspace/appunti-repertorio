% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Song for My Father" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 312\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <af\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 ef'\3 af'\2>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <af,\6 f\4 cf'\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\5 bf\3 e'\2 g'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <af\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 ef'\3 af'\2>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <af,\6 f\4 cf'\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\5 bf\3 e'\2 g'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <bf,\6 g\4 df'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 df'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 af\4 ef'\3 g'\2>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <c\6 af\4 ef'\3 g'\2>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } <df\5 af\4 cf'\3 f'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <g\4 c'\3 e'\2 bf'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key f \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #6
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
