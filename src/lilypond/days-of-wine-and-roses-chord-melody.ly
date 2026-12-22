% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Days of Wine and Roses" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <g\4 df'\3 ef'\2 a'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <a\5 d'\4 fs'\3 c''\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 af'\3 a'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 df'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <c\5 a\3 e'\2 g'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <f\4 c'\3 d'\2 g'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" "/" "F" } } \bar "|" \nuovaBattuta
  <g\5 bf\4 d'\3 a'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 c'\3 f'\2 g'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 e'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <d\5 bf\3 f'\2 g'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <c\5 bf\3 e'\2 g'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <g\4 df'\3 ef'\2 a'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <a\5 d'\4 fs'\3 c''\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 af'\3 a'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 df'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <c\5 a\3 e'\2 g'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d'\4 f'\3 a'\2 e''\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <df'\4 g'\3 bf'\2 e''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta \break
  <a\5 e'\4 g'\3 c''\2>1^\markup { \concat { "A" "m7" } } <d\6 c'\4 fs'\3 g'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } <c\6 bf\4 e'\3 a'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\6 a\4 d'\3 f'\2>1^\markup { \concat { "F" "maj7" } } <a,\6 fs\4 c'\3 f'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 bf\3 f'\2>1^\markup { \concat { "G" "m7" } } <e\4 bf\3 c'\2 f'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \bar "|." }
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
