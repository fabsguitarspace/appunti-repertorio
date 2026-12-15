% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "My Funny Valentine" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 438\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" "/" "B" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 a\3 d'\2>1^\markup { \concat { "C" "m6" "/" "A" } } \bar "|" \nuovaBattuta \break
  <bf,\6 ef\5 g\4 c'\3>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <f\5 af\4 c'\3 g'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" "/" "B" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <ef\4 a\3 c'\2 f'\1>1^\markup { \concat { "C" "m6" "/" "A" } } \bar "|" \nuovaBattuta \break
  <af,\6 g\4 c'\3 ef'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } <d\5 g\4 bf\3 f'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 af'\2 d''\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <f\5 cf'\4 ef'\3 af'\2>1^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 ef'\3 af'\2>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <ef\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <ef\5 d'\3 g'\2 c''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta \break
  <bf\4 ef'\3 g'\2 d''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } <g,\6 f\4 b\3 ef'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } <bf,\6 g\4 df'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" "/" "B" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <ef\4 a\3 c'\2 f'\1>1^\markup { \concat { "C" "m6" } } \bar "|" \nuovaBattuta \break
  <af\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <af\5 f'\3 c''\2 d''\1>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g\5 f'\3 b'\2 d''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "C" "m7" } } <c'\4 f'\3 a'\2 ef''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <df'\4 af'\3 bf'\2 ef''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <cs'\4 g'\3 a'\2 ef''\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <af,\6 g\4 c'\3 ef'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } <bf,\6 af\4 ff'\3 f'\2>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 af\4 ef'\3 f'\2>1^\markup { \concat { "F" "m7" } } <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 c'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } r1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
