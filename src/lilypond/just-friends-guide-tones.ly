% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Just Friends" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" e'1\2^\markup { \concat { "C" "maj7" } } |
  e'1\2^\markup { \concat { "C" "maj7" } } |
  ef'1\2^\markup { \concat { "C" "m7" } } |
  ef'1\2^\markup { \concat { "F" "7" } } | \break
  fs'1\1^\markup { \concat { "G" "maj7" } } |
  fs'1\1^\markup { \concat { "G" "maj7" } } |
  af'1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" g'1\1^\markup { \concat { "A" "m7" } } |
  fs'1\2^\markup { \concat { "D" "7" } } |
  e'2\2^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" \raise #0.7 \fontsize #-3 \flat "5" } } ds'2\2^\markup { \concat { "B" "7" } } |
  d'1\3^\markup { \concat { "E" "m7" } } | \break
  cs'1\3^\markup { \concat { "A" "7" } } |
  cs'1\3^\markup { \concat { "A" "7" } } |
  c'2\3^\markup { \concat { "A" "m7" } } c'2\3^\markup { \concat { "D" "7" } } |
  c'2\3^\markup { \concat { "D" "m7" } } b2\3^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" b1\3^\markup { \concat { "C" "maj7" } } |
  b1\3^\markup { \concat { "C" "maj7" } } |
  bf1\3^\markup { \concat { "C" "m7" } } |
  a1\3^\markup { \concat { "F" "7" } } | \break
  b1\3^\markup { \concat { "G" "maj7" } } |
  b1\3^\markup { \concat { "G" "maj7" } } |
  df'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "C" c'1\3^\markup { \concat { "A" "m7" } } |
  c'1\3^\markup { \concat { "D" "7" } } |
  a2\3^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" \raise #0.7 \fontsize #-3 \flat "5" } } a2\3^\markup { \concat { "B" "7" } } |
  g1\4^\markup { \concat { "E" "m7" } } | \break
  g1\4^\markup { \concat { "A" "7" } } |
  g2\4^\markup { \concat { "A" "m7" } } c'2\3^\markup { \concat { "D" "7" } } |
  b1\3^\markup { \concat { "G" "maj7" } } |
  c'2\3^\markup { \concat { "D" "m7" } } b2\3^\markup { \concat { "G" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 b\3>1 |
  <c\5 e\4 b\3>1 |
  <c\5 ef\4 bf\3>1 |
  <f,\6 ef\4 a\3>1 | \break
  <g,\6 fs\4 b\3>1 |
  <g,\6 fs\4 b\3>1 |
  <bf,\6 af\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 | \break
  \section \sectionLabel "B" <a,\6 g\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 |
  <fs,\6 e\4 a\3 c'\2>2 <b,\5 ds\4 a\3>2 |
  <e\5 g\4 d'\3>1 | \break
  <a,\6 g\4 cs'\3>1 |
  <a,\6 g\4 cs'\3>1 |
  <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 | \break
  \section \sectionLabel "A" <c\5 e\4 b\3>1 |
  <c\5 e\4 b\3>1 |
  <c\5 ef\4 bf\3>1 |
  <f,\6 ef\4 a\3>1 | \break
  <g,\6 fs\4 b\3>1 |
  <g,\6 fs\4 b\3>1 |
  <bf,\6 af\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 | \break
  \section \sectionLabel "C" <a,\6 g\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 |
  <fs,\6 e\4 a\3 c'\2>2 <b,\5 ds\4 a\3>2 |
  <e\5 g\4 d'\3>1 | \break
  <a,\6 g\4 cs'\3>1 |
  <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 |
  <g,\6 fs\4 b\3>1 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key g \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 76 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
