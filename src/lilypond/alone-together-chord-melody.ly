% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Alone Together" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 522\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 d'\3 e'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 e'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\4 bf\3 d'\2 a'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <ef\6 c'\4 g'\3 a'\2>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\6 c'\4 fs'\3 a'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta \break
  <d'\4 a'\3 b'\2 e''\1>1^\markup { \concat { "B" "m7" } } <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" } } <g\6 e'\4 bf'\3 c''\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <f\5 c'\4 e'\3 a'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <g\5 d'\4 e'\3 a'\2>1^\markup { \concat { "E" "m7" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <d\5 a\4 cs'\3 fs'\2>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 cs'\3 fs'\2>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  \section \sectionLabel "A" <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 d'\3 e'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <a,\6 f\4 c'\3 e'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\4 bf\3 d'\2 a'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <ef\6 c'\4 g'\3 a'\2>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <d\6 c'\4 fs'\3 a'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 bf\4 f'\3 a'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\5 f'\3 bf'\2 d''\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <d'\4 a'\3 b'\2 e''\1>1^\markup { \concat { "B" "m7" } } <b,\6 gs\4 d'\3 e'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" } } <g\6 e'\4 bf'\3 c''\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <f\5 c'\4 e'\3 a'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <g\5 d'\4 e'\3 a'\2>1^\markup { \concat { "E" "m7" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 cs'\3 fs'\2>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 cs'\3 fs'\2>1^\markup { \concat { "D" "maj7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <a\4 ef'\3 g'\2 c''\1>1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <a\4 d'\3 fs'\2 c''\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta \break
  <g\4 df'\3 f'\2 bf'\1>1^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta
  <g\4 c'\3 e'\2 bf'\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <f\4 c'\3 e'\2 a'\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <e\4 bf\3 d'\2 g'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\4 a\3 cs'\2 g'\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A′" <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 g\4 d'\3 e'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 g\4 cs'\3 e'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <a,\6 f\4 c'\3 e'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\4 bf\3 d'\2 a'\1>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <d'\4 af'\3 bf'\2 f''\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } <a\5 g'\3 cs''\2 f''\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <a\5 f'\3 c''\2 d''\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <b\4 e'\3 gs'\2 d''\1>1^\markup { \concat { "E" "7" } } r1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #11
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
