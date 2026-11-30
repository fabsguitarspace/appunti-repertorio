% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Take the “A” Train" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" e'1\2^\markup { \concat { "C" "6" } } |
  e'1\2^\markup { \concat { "C" "6" } } |
  fs'1\2^\markup { \concat { "D" "7" } } |
  fs'1\2^\markup { \concat { "D" "7" } } | \break
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\1^\markup { \concat { "G" "7" } } |
  e'1\2^\markup { \concat { "C" "6" } } |
  f'2\2^\markup { \concat { "D" "m7" } } f'2\1^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" e'1\2^\markup { \concat { "C" "6" } } |
  e'1\2^\markup { \concat { "C" "6" } } |
  fs'1\2^\markup { \concat { "D" "7" } } |
  fs'1\2^\markup { \concat { "D" "7" } } | \break
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\1^\markup { \concat { "G" "7" } } |
  e'1\2^\markup { \concat { "C" "6" } } |
  f'2\1^\markup { \concat { "G" "m7" } } e'2\2^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "B" e'1\2^\markup { \concat { "F" "maj7" } } |
  e'1\2^\markup { \concat { "F" "maj7" } } |
  e'1\2^\markup { \concat { "F" "maj7" } } |
  e'1\2^\markup { \concat { "F" "maj7" } } | \break
  fs'1\2^\markup { \concat { "D" "7" } } |
  fs'1\2^\markup { \concat { "D" "7" } } |
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\1^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" e'1\2^\markup { \concat { "C" "6" } } |
  e'1\2^\markup { \concat { "C" "6" } } |
  fs'1\2^\markup { \concat { "D" "7" } } |
  fs'1\2^\markup { \concat { "D" "7" } } | \break
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\1^\markup { \concat { "G" "7" } } |
  e'1\2^\markup { \concat { "C" "6" } } |
  f'2\2^\markup { \concat { "D" "m7" } } f'2\1^\markup { \concat { "G" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 a\3>1 |
  <c\5 e\4 a\3>1 |
  <d\5 fs\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 | \break
  <d\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 a\3>1 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 | \break
  \section \sectionLabel "A" <c\5 e\4 a\3>1 |
  <c\5 e\4 a\3>1 |
  <d\5 fs\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 | \break
  <d\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 a\3>1 |
  <g,\6 f\4 bf\3>2 <c\5 e\4 bf\3>2 | \break
  \section \sectionLabel "B" <f,\6 e\4 a\3>1 |
  <f,\6 e\4 a\3>1 |
  <f,\6 e\4 a\3>1 |
  <f,\6 e\4 a\3>1 | \break
  <d\5 fs\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 |
  <d\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 | \break
  \section \sectionLabel "A" <c\5 e\4 a\3>1 |
  <c\5 e\4 a\3>1 |
  <d\5 fs\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 | \break
  <d\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 a\3>1 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 70 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
