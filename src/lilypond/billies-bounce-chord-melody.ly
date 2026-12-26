% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Billie’s Bounce" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 ef'\3 a'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <f\6 d'\4 af'\3 bf'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <f\6 d'\4 af'\3 bf'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <f\6 ef'\4 a'\3 c''\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <a\5 g'\3 c''\2 e''\1>1^\markup { \concat { "A" "m7" } } <d\5 a\4 c'\3 fs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <bf\4 f'\3 g'\2 d''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e'\4 bf'\3 c''\2 f''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <a\5 e'\4 g'\3 c''\2>1^\markup { \concat { "A" "m7" } } <a,\6 fs\4 c'\3 f'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 bf\3 f'\2>1^\markup { \concat { "G" "m7" } } <e\4 bf\3 c'\2 f'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key f \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
