% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "All of You" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <ef\5 cf'\3 f'\2 af'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 b'\1>1^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <f\5 bf\4 d'\3 af'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <f\5 cf'\4 ef'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 gf'\2 b'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <df\5 cf'\3 f'\2 bf'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <gf\5 fff'\3 bff'\2 c''\1>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 af'\2 c''\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\5 f\4 af\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <ef\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } <d\5 c'\3 fs'\2 bf'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 df'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" "/" "D" \raise #0.7 \fontsize #-3 \flat } } <g\5 e'\3 bf'\2 df''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <af\5 ef'\4 f'\3 bf'\2>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 d\5 af\4 c'\3>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <ef\5 cf'\3 f'\2 af'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 b'\1>1^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <f\5 bf\4 d'\3 af'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <f\5 cf'\4 ef'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 c'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\4 c'\3 e'\2 bf'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <c'\4 g'\3 af'\2 d''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <c'\4 ef'\3 g'\2 d''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a\5 fs'\3 c''\2 ef''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 g'\2>1^\markup { \concat { "G" "m7" } } <d\6 c'\4 fs'\3 g'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <f\5 c'\4 ef'\3 af'\2>1^\markup { \concat { "F" "m7" } } <g\5 c'\4 e'\3 bf'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 af'\2 c''\1>1^\markup { \concat { "F" "m7" } } <bf,\5 f\4 af\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key ef \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
