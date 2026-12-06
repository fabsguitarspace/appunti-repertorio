% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Song for My Father" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 312\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" af'1\2^\markup { \concat { "F" "m7" } } |
  af'1\2^\markup { \concat { "F" "m7" } } |
  g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  f'1\2^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } |
  ef'1\2^\markup { \concat { "F" "m7" } } |
  ef'1\2^\markup { \concat { "F" "m7" } } | \break
  \section \sectionLabel "A" ef'1\2^\markup { \concat { "F" "m7" } } |
  ef'1\2^\markup { \concat { "F" "m7" } } |
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  cf'1\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  bf1\3^\markup { \concat { "C" "7" } } |
  af1\3^\markup { \concat { "F" "m7" } } |
  af1\3^\markup { \concat { "F" "m7" } } | \break
  \section \sectionLabel "B" g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  af1\4^\markup { \concat { "F" "m7" } } |
  af1\4^\markup { \concat { "F" "m7" } } | \break
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } cf'2\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  bf1\3^\markup { \concat { "C" "7" } } |
  af1\3^\markup { \concat { "F" "m7" } } |
  af1\3^\markup { \concat { "F" "m7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <f\5 af\4 ef'\3>1 |
  <f\5 af\4 ef'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 | \break
  <df\5 f\4 cf'\3>1 |
  <c\5 e\4 bf\3>1 |
  <f,\6 ef\4 af\3>1 |
  <f,\6 ef\4 af\3>1 | \break
  \section \sectionLabel "A" <f,\6 ef\4 af\3>1 |
  <f,\6 ef\4 af\3>1 |
  <ef\5 g\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 | \break
  <df\5 f\4 cf'\3>1 |
  <c\5 e\4 bf\3>1 |
  <f,\6 ef\4 af\3>1 |
  <f,\6 ef\4 af\3>1 | \break
  \section \sectionLabel "B" <ef\5 g\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <f\5 af\4 ef'\3>1 |
  <f\5 af\4 ef'\3>1 | \break
  <ef\5 g\4 df'\3>2 <df\5 f\4 cf'\3>2 |
  <c\5 e\4 bf\3>1 |
  <f,\6 ef\4 af\3>1 |
  <f,\6 ef\4 af\3>1 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key f \minor \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #6
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 60 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
