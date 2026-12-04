% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Body and Soul" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <bf,\6 gf\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <d\5 af\4 bf\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <gf\4 df'\3 ef'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 c'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <df\5 c'\3 f'\2 af'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } <gf\4 df'\3 ff'\2 bf'\1>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c'\4 f'\3 af'\2 ef''\1>1^\markup { \concat { "F" "m7" } } <g\5 df'\4 e'\3 bf'\2>1^\markup { \concat { "E" "dim7" } } \bar "|" \nuovaBattuta \break
  <gf\5 ef'\3 bf'\2 df''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 f\4 af\3 df'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\6 c'\4 gf'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 bf\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "6" } } r1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <bf,\6 gf\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <d\5 af\4 bf\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <gf\4 df'\3 ef'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 c'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <df\5 c'\3 f'\2 af'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } <gf\4 df'\3 ff'\2 bf'\1>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c'\4 f'\3 af'\2 ef''\1>1^\markup { \concat { "F" "m7" } } <g\5 df'\4 e'\3 bf'\2>1^\markup { \concat { "E" "dim7" } } \bar "|" \nuovaBattuta \break
  <gf\5 ef'\3 bf'\2 df''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 f\4 af\3 df'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\6 c'\4 gf'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 bf\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "6" } } r1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <b,\5 fs\4 a\3 d'\2>1^\markup { \concat { "D" "maj7" } } <g\4 d'\3 e'\2 a'\1>1^\markup { \concat { "E" "m7" } } \bar "|" \nuovaBattuta
  <b\4 fs'\3 a'\2 d''\1>1^\markup { \concat { "D" "6" "/" "F" \raise #0.7 \fontsize #-3 \sharp } } <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <b,\6 g\4 d'\3 fs'\2>1^\markup { \concat { "E" "m7" } } <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <fs,\6 cs\5 e\4 a\3>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta \break
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <d\5 b\3 f'\2 a'\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 b'\2 e''\1>1^\markup { \concat { "C" "maj7" } } <dff'\4 gf'\3 bff'\2 d''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <a\5 d'\4 f'\3 c''\2>1^\markup { \concat { "D" "m7" } } <g\5 d'\4 f'\3 b'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <bf,\6 gf\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <d\5 af\4 bf\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <gf\4 df'\3 ef'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 c'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <df\5 c'\3 f'\2 af'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } <gf\4 df'\3 ff'\2 bf'\1>1^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c'\4 f'\3 af'\2 ef''\1>1^\markup { \concat { "F" "m7" } } <g\5 df'\4 e'\3 bf'\2>1^\markup { \concat { "E" "dim7" } } \bar "|" \nuovaBattuta \break
  <gf\5 ef'\3 bf'\2 df''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 f\4 af\3 df'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\6 c'\4 gf'\3 af'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <af,\6 f\4 bf\3 df'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "6" } } r1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key df \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
