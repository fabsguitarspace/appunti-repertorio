% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Just Friends" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <g\4 c'\3 e'\2 b'\1>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <g\4 c'\3 e'\2 b'\1>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <f\6 df'\4 af'\3 b'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 g'\3 b'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <c\6 a\4 e'\3 g'\2>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 fs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <c\6 a\4 e'\3 fs'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 a\4 ds'\3 fs'\2>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <b,\6 g\4 d'\3 e'\2>1^\markup { \concat { "E" "m7" } } \bar "|" \nuovaBattuta \break
  <cs'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <e\6 cs'\4 g'\3 b'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <e\6 c'\4 g'\3 b'\2>1^\markup { \concat { "A" "m7" } } <d\6 c'\4 fs'\3 a'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <g\5 d'\4 f'\3 b'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <e\6 c'\4 g'\3 b'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <e\6 c'\4 g'\3 b'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  <c\5 g\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 ef'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <f\6 df'\4 af'\3 b'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 g'\3 b'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <c\6 a\4 e'\3 g'\2>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 fs'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <fs\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <fs\4 b\3 ds'\2 a'\1>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <e\4 b\3 d'\2 g'\1>1^\markup { \concat { "E" "m7" } } \bar "|" \nuovaBattuta \break
  <cs'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 e''\1>1^\markup { \concat { "A" "m7" } } <d\6 c'\4 fs'\3 b'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 e'\3 g'\2>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 g'\2>1^\markup { \concat { "D" "m7" } } r1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key g \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
