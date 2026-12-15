% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Giant Steps" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <ds'\4 gs'\3 as'\2 fs''\1>1^\markup { \concat { "B" "maj7" } } <a,\6 fs\4 c'\3 d'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 fs'\2 b'\1>1^\markup { \concat { "G" "maj7" } } <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <e\5 c'\3 g'\2 b'\1>1^\markup { \concat { "A" "m7" } } <d\5 c'\3 fs'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <g\5 fs'\3 b'\2 d''\1>1^\markup { \concat { "G" "maj7" } } <f\6 d'\4 af'\3 bf'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } <fs,\6 e\4 as\3 ds'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta
  <b,\5 as\3 ds'\2 fs'\1>1^\markup { \concat { "B" "maj7" } } \bar "|" \nuovaBattuta
  <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "F" "m7" } } <bf,\5 af\3 d'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <ef\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <e\5 c'\3 g'\2 b'\1>1^\markup { \concat { "A" "m7" } } <d\5 c'\3 fs'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\5 fs'\3 b'\2 d''\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <gs\5 e'\3 b'\2 ds''\1>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } <fs\5 e'\3 as'\2 ds''\1>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta \break
  <ds'\4 gs'\3 as'\2 fs''\1>1^\markup { \concat { "B" "maj7" } } \bar "|" \nuovaBattuta
  <c\6 af\4 ef'\3 g'\2>1^\markup { \concat { "F" "m7" } } <bf\5 af'\3 d''\2 g''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\6 d'\4 g'\3 bf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <e'\4 gs'\3 b'\2 fs''\1>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } r1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key b \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
