% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "C Jam Blues" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" e'1\2^\markup { \concat { "C" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } | \break
  ef'1\2^\markup { \concat { "F" "7" } } |
  ef'1\2^\markup { \concat { "F" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } | \break
  f'1\1^\markup { \concat { "G" "7" } } |
  ef'1\2^\markup { \concat { "F" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } |
  e'1\2^\markup { \concat { "C" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 bf\3>1 |
  <c\5 e\4 bf\3>1 |
  <c\5 e\4 bf\3>1 |
  <c\5 e\4 bf\3>1 | \break
  <f,\6 ef\4 a\3>1 |
  <f,\6 ef\4 a\3>1 |
  <c\5 e\4 bf\3>1 |
  <c\5 e\4 bf\3>1 | \break
  <g,\6 f\4 b\3>1 |
  <f,\6 ef\4 a\3>1 |
  <c\5 e\4 bf\3>1 |
  <c\5 e\4 bf\3>1 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 72 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
