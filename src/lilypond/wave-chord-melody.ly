% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Wave" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 522\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <d\5 cs'\3 fs'\2 a'\1>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  <ff\5 bf\4 df'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 fs'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <e'\4 bf'\3 d''\2 g''\1>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  <cs\6 as\4 e'\3 fs'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta
  <ds'\4 a'\3 b'\2 fs''\1>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta \break
  <b\5 gs'\3 d''\2 fs''\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <bf\5 af'\3 d''\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } <cs\6 a\4 e'\3 g'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <g\4 d'\3 f'\2 b'\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <d\5 cs'\3 fs'\2 a'\1>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  <ff\5 bf\4 df'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 fs'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <e'\4 bf'\3 d''\2 g''\1>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  <cs\6 as\4 e'\3 fs'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta
  <ds'\4 a'\3 b'\2 fs''\1>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta \break
  <b\5 gs'\3 d''\2 fs''\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <bf\5 af'\3 d''\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } <cs\6 a\4 e'\3 g'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <bf\4 f'\3 g'\2 d''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <a\4 e'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <a\4 e'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta \break
  <f\5 ef'\3 af'\2 c''\1>1^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" "/" "A" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <e\5 cs'\3 g'\2 bf'\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <d\5 cs'\3 fs'\2 a'\1>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  <ff\5 bf\4 df'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 fs'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <e'\4 bf'\3 d''\2 g''\1>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  <cs\6 as\4 e'\3 fs'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta
  <ds'\4 a'\3 b'\2 fs''\1>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta \break
  <b\5 gs'\3 d''\2 fs''\1>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <bf\5 af'\3 d''\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } <cs\6 a\4 e'\3 g'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 d'\2>1^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #11
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
