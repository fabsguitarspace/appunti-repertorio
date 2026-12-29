% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Cherokee (Indian Love Song)" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 732\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <bf,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <bf,\5 a\3 d'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } <cs\5 a\3 ef'\2 g'\1>1^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 d'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <c\5 gf\4 af\3 d'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <f,\6 gf\4 bf\3 c'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\5 e'\3 bf'\2 d''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <g\5 c'\4 e'\3 bf'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <c\6 bf\4 ef'\3 g'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <d\5 af\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3 d'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f,\6 ef\4 a\3 df'\2>1^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <bf,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <bf,\5 a\3 d'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } <cs\5 a\3 ef'\2 g'\1>1^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 d'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <c\5 gf\4 af\3 d'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <f,\6 gf\4 bf\3 c'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\5 e'\3 bf'\2 d''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <g\5 c'\4 e'\3 bf'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <c\6 bf\4 ef'\3 g'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f,\6 ef\4 a\3 d'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <gs\5 e'\3 b'\2 ef''\1>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } \bar "|" \nuovaBattuta
  <fs\5 e'\3 as'\2 ef''\1>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } \bar "|" \nuovaBattuta
  <fs\5 ds'\3 as'\2 df''\1>1^\markup { \concat { "B" "maj7" } } \bar "|" \nuovaBattuta
  <b,\6 as\4 ds'\3 gf'\2>1^\markup { \concat { "B" "maj7" } } \bar "|" \nuovaBattuta \break
  <fs\5 d'\3 a'\2 df''\1>1^\markup { \concat { "B" "m7" } } \bar "|" \nuovaBattuta
  <b,\6 gs\4 d'\3 gf'\2>1^\markup { \concat { "E" "7" } } \bar "|" \nuovaBattuta
  <a,\6 gs\4 cs'\3 e'\2>1^\markup { \concat { "A" "maj7" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 cs'\3 e'\2>1^\markup { \concat { "A" "6" } } \bar "|" \nuovaBattuta \break
  <e\5 c'\3 g'\2 b'\1>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 fs'\2 b'\1>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\5 b\3 fs'\2 a'\1>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 fs\4 b\3 d'\2>1^\markup { \concat { "G" "maj7" } } \bar "|" \nuovaBattuta \break
  <d\5 bf\3 f'\2 a'\1>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 bf\3 d'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 c'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f,\6 ef\4 a\3 df'\2>1^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <bf,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <bf,\5 a\3 d'\2 f'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } <cs\5 a\3 ef'\2 g'\1>1^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta
  <af\4 ef'\3 f'\2 bf'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 g'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <bf,\6 g\4 d'\3 f'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <g,\6 ef\4 bf\3 d'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } \bar "|" \nuovaBattuta
  <c\5 gf\4 af\3 d'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <f,\6 gf\4 bf\3 c'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g\5 e'\3 bf'\2 d''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <g\5 c'\4 e'\3 bf'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta \break
  <c\6 bf\4 ef'\3 g'\2>1^\markup { \concat { "C" "m7" } } \bar "|" \nuovaBattuta
  <f,\6 ef\4 a\3 d'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 f'\2 bf'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } \bar "|" \nuovaBattuta
  <ef\5 c'\3 g'\2 bf'\1>1^\markup { \concat { "C" "m7" } } <a\4 cs'\3 ef'\2 bf'\1>1^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key bf \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #16
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
