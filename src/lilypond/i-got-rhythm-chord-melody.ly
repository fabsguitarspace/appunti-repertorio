% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "I Got Rhythm" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <b,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "C" "m7" } } <a\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\5 d'\3 g'\2 c''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <b\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 g'\2>1^\markup { \concat { "C" "m7" } } <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } <df'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "E" "dim7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } <b\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g\5 c'\4 ef'\3 bf'\2>1^\markup { \concat { "C" "m7" } } <a\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <b,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "C" "m7" } } <a\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\5 d'\3 g'\2 c''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <b\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 g'\2>1^\markup { \concat { "C" "m7" } } <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } <df'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "E" "dim7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } <f\5 ef'\3 a'\2 c''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <fs\5 c'\4 e'\3 d''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <fs\5 c'\4 e'\3 d''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <b\4 f'\3 g'\2 d''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <b\4 f'\3 g'\2 d''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <g\6 e'\4 bf'\3 c''\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <g\6 e'\4 bf'\3 c''\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <f\6 ef'\4 a'\3 c''\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\6 ef'\4 a'\3 c''\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <b,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "C" "m7" } } <a\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\5 d'\3 g'\2 c''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <b\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 g'\2>1^\markup { \concat { "C" "m7" } } <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } <df'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "E" "dim7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } <f\5 ef'\3 a'\2 c''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key bf \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
