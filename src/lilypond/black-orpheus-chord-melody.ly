% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Black Orpheus (Manhã de Carnaval)" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <a\4 e'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 b\4 d'\3 gs'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 f\4 a\3 e'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <a\4 e'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\5 g\4 b\3 e'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <cs\5 g\4 bf\3 e'\2>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <f\4 c'\3 d'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\5 a\3 e'\2 g'\1>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  <f,\6 e\4 a\3 c'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta \break
  <b,\5 a\3 d'\2 f'\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <gs,\6 d\5 fs\4 b\3>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 f\4 a\3 e'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <a\4 e'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 b\4 d'\3 gs'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 f\4 a\3 e'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <g\4 d'\3 e'\2 bf'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <e\5 a\4 cs'\3 g'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <a,\6 f\4 c'\3 e'\2>1^\markup { \concat { "D" "m7" "/" "C" } } \bar "|" \nuovaBattuta
  <f\5 d'\3 a'\2 b'\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 d'\3 gs'\2 b'\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <b,\6 e\5 g\4 c'\3>1^\markup { \concat { "A" "m7" } } <b,\6 e\5 g\4 c'\3>1^\markup { \concat { "A" "m7" "/" "G" } } \bar "|" \nuovaBattuta
  <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta \break
  <d\5 f\4 a\3 e'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <e\5 c'\3 g'\2 a'\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 b\3 f'\2 a'\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } r1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key a \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
