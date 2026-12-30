% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Softly, as in a Morning Sunrise" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A1" <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <d\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <c\5 bf\3 ef'\2 g'\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\4 af\3 c'\2 g'\1>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3 ef'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\4 af\3 c'\2 g'\1>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A2" <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <d\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <c\5 bf\3 ef'\2 g'\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\4 af\3 c'\2 g'\1>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3 ef'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <c\5 f\4 af\3 ef'\2>1^\markup { \concat { "F" "m7" } } <bf,\5 af\3 d'\2 g'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <ef\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <ef\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g\4 c'\3 e'\2 bf'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 e'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <af\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <a\4 ef'\3 fs'\2 c''\1>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } \bar "|" \nuovaBattuta
  <af\5 f'\3 c''\2 d''\1>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 b'\2 ef''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A3" <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <d\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <c\5 bf\3 ef'\2 g'\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\4 af\3 c'\2 g'\1>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3 ef'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 af\3 c'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } r1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
