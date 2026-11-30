% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Take the “A” Train" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } | \break
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } | \break
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <g,\6 f\4 bf\3>2^\markup { \concat { "G" "m7" } } <c\5 e\4 bf\3>2^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "B" <f,\6 e\4 a\3>1^\markup { \concat { "F" "maj7" } } |
  <f,\6 e\4 a\3>1^\markup { \concat { "F" "maj7" } } |
  <f,\6 e\4 a\3>1^\markup { \concat { "F" "maj7" } } |
  <f,\6 e\4 a\3>1^\markup { \concat { "F" "maj7" } } | \break
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } | \break
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 70 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
