% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Summertime" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 c\5 f\4 a\3>1^\markup { \concat { "D" "m7" } } <fs\4 c'\3 d'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <d\5 bf\3 f'\2 g'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 bf\3 f'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 d'\3 e'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 g'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 bf\3 f'\2 a'\1>1^\markup { \concat { "G" "m7" } } <c\5 bf\3 e'\2 a'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <f,\6 e\4 a\3 c'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <g\4 bf\3 d'\2 a'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 g\4 cs'\3 f'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 bf\3 d'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
