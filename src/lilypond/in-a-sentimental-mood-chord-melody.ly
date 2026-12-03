% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "In a Sentimental Mood" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <f'\4 a'\3 c''\2 g''\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <f'\4 a'\3 c''\2 g''\1>1^\markup { \concat { "D" "m7" } } <b\5 a'\3 d''\2 f''\1>1^\markup { \concat { "D" "m6" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } <b\4 e'\3 gs'\2 d''\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <b,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "m7" } } <a,\6 fs\4 c'\3 d'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } <c\5 g\4 bf\3 e'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c\5 a\3 d'\2 g'\1>1^\markup { \concat { "F" "6" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <f'\4 a'\3 c''\2 g''\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <f'\4 a'\3 c''\2 g''\1>1^\markup { \concat { "D" "m7" } } <b\5 a'\3 d''\2 f''\1>1^\markup { \concat { "D" "m6" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } <b\4 e'\3 gs'\2 d''\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <b,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "m7" } } <a,\6 fs\4 c'\3 d'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } <c\5 g\4 bf\3 e'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "F" "6" } } <af,\6 gf\4 c'\3 f'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <af\4 df'\3 f'\2 c''\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } <df'\4 af'\3 bf'\2 ef''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 gf\4 df'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 af\4 c'\3 gf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 bf\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } r1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 c'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <af\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "m7" } } <df'\4 af'\3 bf'\2 ef''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 gf\4 df'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 af\4 c'\3 gf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 e'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\4 bf\3 c'\2 f'\1>1^\markup { \concat { "C" "7" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <f'\4 a'\3 c''\2 g''\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <f'\4 a'\3 c''\2 g''\1>1^\markup { \concat { "D" "m7" } } <b\5 a'\3 d''\2 f''\1>1^\markup { \concat { "D" "m6" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } <b\4 e'\3 gs'\2 d''\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <b,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "m7" } } <a,\6 fs\4 c'\3 d'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } <c\5 g\4 bf\3 e'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "F" "6" } } <a,\6 g\4 cs'\3 f'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \bar "|." }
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
