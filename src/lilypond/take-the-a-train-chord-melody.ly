% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Take the “A” Train" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <e\5 a\4 c'\3 g'\2>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 gs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 gs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 e'\2>1^\markup { \concat { "D" "m7" } } r1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <c\5 a\3 e'\2 g'\1>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 gs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 gs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 e'\2>1^\markup { \concat { "G" "m7" } } r1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <f\5 e'\3 a'\2 c''\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <a,\6 e\5 g\4 f'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta \break
  <a\4 d'\3 fs'\2 c''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 fs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 b\3 f'\2 a'\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <e\5 a\4 c'\3 g'\2>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 gs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 gs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 e'\2>1^\markup { \concat { "D" "m7" } } r1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
