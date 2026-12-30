% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Desafinado" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 774\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A1" <f,\6 e\4 a\3 c'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <c\5 f\4 a\3 e'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 df'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\4 bf\3 c'\2 f'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <a\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 c'\3 ef'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\5 cs'\3 g'\2 bf'\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 fs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 c'\3 ef'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 b\3 f'\2 af'\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <d\5 b\3 f'\2 af'\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <bf,\6 gf\4 df'\3 f'\2>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 bf\3 df'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A2" <f,\6 e\4 a\3 c'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <c\5 f\4 a\3 e'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 df'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\4 bf\3 c'\2 f'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <a\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 c'\3 ef'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\5 df'\4 f'\3 bf'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <c\6 a\4 e'\3 g'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <f\5 a\4 d'\3 g'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 gs\4 d'\3 g'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 gs\4 cs'\3 e'\2>1^\markup { \concat { "A" "maj7" } } \bar "|" \nuovaBattuta
  <bf,\6 aff\4 df'\3 e'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 b\3 e'\2>1^\markup { \concat { "B" "m7" } } \bar "|" \nuovaBattuta
  <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <a,\6 gs\4 cs'\3 e'\2>1^\markup { \concat { "A" "maj7" } } \bar "|" \nuovaBattuta
  <bf,\6 aff\4 df'\3 e'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 b\3 e'\2>1^\markup { \concat { "B" "m7" } } \bar "|" \nuovaBattuta
  <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 gs\4 cs'\3 e'\2>1^\markup { \concat { "A" "maj7" } } \bar "|" \nuovaBattuta
  <a\4 e'\3 fs'\2 b'\1>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta
  <b,\6 a\4 d'\3 e'\2>1^\markup { \concat { "B" "m7" } } \bar "|" \nuovaBattuta
  <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <c\6 b\4 e'\3 g'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <cs\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 d'\3 g'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <g\5 d'\4 f'\3 bf'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <bf\5 ef'\4 gf'\3 c''\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <f,\6 e\4 a\3 c'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <c\5 f\4 a\3 e'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 df'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\4 bf\3 c'\2 f'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c'\4 ef'\3 g'\2 d''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 bf'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <g\5 f'\3 bf'\2 c''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\5 df'\4 f'\3 bf'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 e'\3 a'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 g'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta \break
  <b,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 af\3 df'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <ef\5 df'\3 g'\2 c''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <b,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "G" "m7" } } <g,\6 e\4 bf\3 ds'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\5 a\3 d'\2 g'\1>1^\markup { \concat { "F" "6" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key f \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #17
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
