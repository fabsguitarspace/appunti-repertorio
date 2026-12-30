% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Straight, No Chaser" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "Blues" d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'2.\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } df'4\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  df'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  ef'1\3^\markup { \concat { "F" "7" } } |
  ef'1\3^\markup { \concat { "F" "7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "Blues" <bf,\6 af\4 d'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <bf,\6 af\4 d'\3>1 |
  <bf,\6 af\4 d'\3>2. <ef\5 g\4 df'\3>4 | \break
  <ef\5 g\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <bf,\6 af\4 d'\3>1 |
  <bf,\6 af\4 d'\3>1 | \break
  <f\5 a\4 ef'\3>1 |
  <f\5 a\4 ef'\3>1 |
  <bf,\6 af\4 d'\3>1 |
  <bf,\6 af\4 d'\3>1 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key bf \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 80 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
