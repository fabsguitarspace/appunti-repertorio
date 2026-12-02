% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Autumn Leaves" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <c'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <c'\4 f'\3 a'\2 ef''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 a'\2 d''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 d''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta \break
  <a\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a\4 d'\3 fs'\2 c''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 bf'\1>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  <e\5 bf\4 d'\3 g'\2>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <c'\4 g'\3 bf'\2 ef''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <c'\4 f'\3 a'\2 ef''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 a'\2 d''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 d''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta \break
  <a\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a\4 d'\3 fs'\2 c''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <e\5 bf\4 d'\3 g'\2>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  <e\5 bf\4 d'\3 fs'\2>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <ef\5 c'\3 g'\2 a'\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 fs'\2 a'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 e'\2 bf'\1>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 e'\2 bf'\1>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta \break
  <g\5 ef'\3 bf'\2 c''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 a'\2 c''\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 a'\2 d''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g\5 ef'\3 bf'\2 d''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <c'\4 g'\3 a'\2 ef''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 fs'\3 a'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "G" "m7" } } <g\5 e'\3 bf'\2 d''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <f\5 ef'\3 af'\2 d''\1>1^\markup { \concat { "F" "m7" } } <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <ef\5 d'\3 g'\2 c''\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 a'\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\5 c'\3 fs'\2 bf'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <e\5 bf\4 d'\3 g'\2>1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "G" "m6" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key g \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
