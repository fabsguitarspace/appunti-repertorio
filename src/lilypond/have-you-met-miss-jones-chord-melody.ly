% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Have You Met Miss Jones?" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <fs,\6 ef\4 a\3 c'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <c\5 bf\3 e'\2 a'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\4 c'\3 e'\2 bf'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <fs,\6 ef\4 a\3 c'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <c\5 bf\3 e'\2 a'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 a'\2 d''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <f\5 d'\3 a'\2 c''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <ef\6 cf'\4 gf'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\6 cf'\4 f'\3 af'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <df\6 bf\4 f'\3 af'\2>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <b,\6 g\4 d'\3 e'\2>1^\markup { \concat { "E" "m7" } } <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 fs\4 cs'\3 e'\2>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  <cf'\4 gf'\3 af'\2 df''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <af,\6 f\4 cf'\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <gf\4 df'\3 f'\2 bf'\1>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } <g\4 c'\3 e'\2 bf'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <fs,\6 ef\4 a\3 c'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <c\5 bf\3 e'\2 a'\1>1^\markup { \concat { "C" "7" } } <f\5 d'\3 af'\2 c''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "m7" } } <a\5 fs'\3 c''\2 e''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 e''\1>1^\markup { \concat { "G" "m7" } } <c\6 bf\4 e'\3 a'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\6 a\4 d'\3 f'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "m7" } } r1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key f \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
