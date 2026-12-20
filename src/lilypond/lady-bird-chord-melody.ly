% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Lady Bird" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <c\6 b\4 e'\3 g'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <c\6 b\4 e'\3 g'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 af'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <c\6 b\4 e'\3 g'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <c\6 b\4 e'\3 g'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <f\5 df'\3 af'\2 c''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <ef\5 df'\3 g'\2 c''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <e\5 c'\3 g'\2 b'\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 fs'\2 b'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <a\4 d'\3 f'\2 c''\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 e'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\5 b\3 e'\2 g'\1>1^\markup { \concat { "C" "maj7" } } <ef\4 bf\3 d'\2 g'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } <f\4 c'\3 df'\2 g'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
