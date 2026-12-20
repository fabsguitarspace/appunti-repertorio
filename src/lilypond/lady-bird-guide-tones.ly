% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Lady Bird" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" e'1\2^\markup { \concat { "C" "maj7" } } |
  e'1\2^\markup { \concat { "C" "maj7" } } |
  ef'1\2^\markup { \concat { "F" "m7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  e'1\3^\markup { \concat { "C" "maj7" } } |
  e'1\3^\markup { \concat { "C" "maj7" } } |
  df'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" c'1\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'1\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'1\3^\markup { \concat { "A" "m7" } } |
  c'1\3^\markup { \concat { "D" "7" } } | \break
  c'1\3^\markup { \concat { "D" "m7" } } |
  b1\3^\markup { \concat { "G" "7" } } |
  b2\3^\markup { \concat { "C" "maj7" } } d'2\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } c'2\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 b\3>1 |
  <c\5 e\4 b\3>1 |
  <f,\6 ef\4 af\3>1 |
  <bf,\6 af\4 d'\3>1 | \break
  <c\6 b\4 e'\3>1 |
  <c\6 b\4 e'\3>1 |
  <bf,\6 af\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 | \break
  \section \sectionLabel "B" <af,\6 g\4 c'\3>1 |
  <af,\6 g\4 c'\3>1 |
  <a,\6 g\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 | \break
  <d\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 b\3>2 <ef\5 g\4 d'\3>2 |
  <af,\6 g\4 c'\3>2 <df\5 f\4 c'\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 72 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
