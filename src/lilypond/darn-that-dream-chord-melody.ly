% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Darn That Dream" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 564\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A1" <g,\6 fs\4 b\3 d'\2>1^\markup { \concat { "G" "maj7" } } <df\5 af\4 bf\3 ef'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "A" "m7" } } <ds\5 a\4 b\3 f'\2>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <e\5 b\4 d'\3 g'\2>1^\markup { \concat { "E" "m7" } } <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" "/" "D" } } <cs\6 b\4 g'\3 gs'\2>1^\markup { \concat { "A" "7" "/" "C" \raise #0.7 \fontsize #-3 \sharp } } <a\4 c'\3 ef'\2 b'\1>1^\markup { \concat { "C" "m6" } } \bar "|" \nuovaBattuta \break
  <b\4 f'\3 a'\2 d''\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <gs\5 d'\4 e'\3 b'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <e\6 c'\4 g'\3 b'\2>1^\markup { \concat { "A" "m7" } } <a\5 ef'\4 f'\3 c''\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <b,\6 a\4 d'\3 fs'\2>1^\markup { \concat { "B" "m7" } } <bf,\6 af\4 df'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta \break
  <a,\6 g\4 c'\3 d'\2>1^\markup { \concat { "A" "m7" } } <d\5 a\4 c'\3 fs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <b,\5 fs\4 a\3 d'\2>1^\markup { \concat { "B" "m7" } } <gs,\6 e\4 b\3 d'\2>1^\markup { \concat { "E" "7" } } <c\5 g\4 a\3 d'\2>1^\markup { \concat { "A" "m7" } } <a,\6 fs\4 c'\3 d'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A2" <g,\6 fs\4 b\3 d'\2>1^\markup { \concat { "G" "maj7" } } <df\5 af\4 bf\3 ef'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "A" "m7" } } <ds\5 a\4 b\3 f'\2>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <e\5 b\4 d'\3 g'\2>1^\markup { \concat { "E" "m7" } } <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" "/" "D" } } <cs\6 b\4 g'\3 gs'\2>1^\markup { \concat { "A" "7" "/" "C" \raise #0.7 \fontsize #-3 \sharp } } <a\4 c'\3 ef'\2 b'\1>1^\markup { \concat { "C" "m6" } } \bar "|" \nuovaBattuta \break
  <b\4 f'\3 a'\2 d''\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <gs\5 d'\4 e'\3 b'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <e\6 c'\4 g'\3 b'\2>1^\markup { \concat { "A" "m7" } } <a\5 ef'\4 f'\3 c''\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <b,\6 a\4 d'\3 fs'\2>1^\markup { \concat { "B" "m7" } } <bf,\6 af\4 df'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta \break
  <a,\6 g\4 c'\3 d'\2>1^\markup { \concat { "A" "m7" } } <d\5 c'\3 fs'\2 b'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <e\5 b\4 d'\3 g'\2>1^\markup { \concat { "G" "6" } } <c\6 af\4 ef'\3 g'\2>1^\markup { \concat { "F" "m7" } } r1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } <c\6 bf\4 ef'\3 f'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 af'\2 c''\1>1^\markup { \concat { "F" "m7" } } <f\6 d'\4 af'\3 bf'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "G" "m7" } } <fs\5 e'\3 a'\2 cs''\1>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta \break
  <f\5 ef'\3 af'\2 bf'\1>1^\markup { \concat { "F" "m7" } } <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } <c\6 bf\4 ef'\3 f'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <c\6 a\4 ef'\3 g'\2>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <fs\5 c'\4 d'\3 a'\2>1^\markup { \concat { "D" "7" } } <g\5 d'\4 f'\3 bf'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } <a,\6 fs\4 c'\3 d'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 df'\3 ef'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } <d\5 c'\3 fs'\2 b'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A3" <g,\6 fs\4 b\3 d'\2>1^\markup { \concat { "G" "maj7" } } <df\5 af\4 bf\3 ef'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <bf,\6 g\4 df'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 e'\2>1^\markup { \concat { "A" "m7" } } <ds\5 a\4 b\3 f'\2>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <e\5 b\4 d'\3 g'\2>1^\markup { \concat { "E" "m7" } } <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" "/" "D" } } <cs\6 b\4 g'\3 gs'\2>1^\markup { \concat { "A" "7" "/" "C" \raise #0.7 \fontsize #-3 \sharp } } <a\4 c'\3 ef'\2 b'\1>1^\markup { \concat { "C" "m6" } } \bar "|" \nuovaBattuta \break
  <b\4 f'\3 a'\2 d''\1>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <gs\5 d'\4 e'\3 b'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <e\6 c'\4 g'\3 b'\2>1^\markup { \concat { "A" "m7" } } <a\5 ef'\4 f'\3 c''\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <b,\6 a\4 d'\3 fs'\2>1^\markup { \concat { "B" "m7" } } <bf,\6 af\4 df'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta \break
  <a,\6 g\4 c'\3 d'\2>1^\markup { \concat { "A" "m7" } } <d\5 c'\3 fs'\2 b'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <e\5 b\4 d'\3 g'\2>1^\markup { \concat { "G" "6" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key g \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #12
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
