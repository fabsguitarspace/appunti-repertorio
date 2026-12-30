% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Blue in Green" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "Ciclo" <d'\4 g'\3 bf'\2 f''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\6 cs'\4 g'\3 c''\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <df\6 cf'\4 f'\3 g'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 f'\2>1^\markup { \concat { "C" "m7" } } <f\5 ef'\3 a'\2 d''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 a\4 d'\3 e'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <e\5 cs'\3 g'\2 c''\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 d'\3 g'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 gs'\2 c''\1>1^\markup { \concat { "E" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta \break
  <e\5 c'\3 g'\2 b'\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d'\4 a'\3 c''\2 f''\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
