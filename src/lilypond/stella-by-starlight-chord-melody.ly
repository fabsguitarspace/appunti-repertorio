% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Stella by Starlight" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <g\4 bf\3 d'\2 a'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 f'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <c\6 af\4 ef'\3 g'\2>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <g,\6 d\5 f\4 bf\3>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <f,\6 c\5 gf\4 bf\3>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <bf,\6 a\4 d'\3 ef'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 bf\3 d'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <cs\5 g\4 a\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <f\4 c'\3 d'\2 g'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 df'\3 f'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <bf,\6 g\4 df'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <a\4 e'\3 f'\2 bf'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 g'\2>1^\markup { \concat { "G" "m7" } } <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <c'\4 ef'\3 g'\2 d''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a\4 d'\3 fs'\2 c''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <g\5 f'\3 b'\2 ef''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 b'\2 ef''\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <ef'\4 bf'\3 c''\2 f''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <ef'\4 bf'\3 c''\2 f''\1>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta \break
  <af\5 gf'\3 c''\2 d''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <af\5 gf'\3 c''\2 d''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <f\6 d'\4 a'\3 c''\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <f\6 d'\4 a'\3 c''\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "D" <g\5 bf\4 d'\3 a'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <d\5 g\4 b\3 f'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta \break
  <c\5 bf\3 ef'\2 gf'\1>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <c\5 a\3 ef'\2 gf'\1>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 a\3 d'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <bf,\5 a\3 d'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key bf \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
