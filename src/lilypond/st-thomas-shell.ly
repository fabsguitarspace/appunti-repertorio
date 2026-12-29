% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "St. Thomas" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <e\5 g\4 d'\3>2^\markup { \concat { "E" "m7" } } <a,\6 g\4 cs'\3>2^\markup { \concat { "A" "7" } } |
  <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } | \break
  \section \sectionLabel "A" <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <e\5 g\4 d'\3>2^\markup { \concat { "E" "m7" } } <a,\6 g\4 cs'\3>2^\markup { \concat { "A" "7" } } |
  <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } | \break
  \section \sectionLabel "B" <e\5 bf\4 d'\3 g'\2>2.^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <a,\6 g\4 cs'\3>4^\markup { \concat { "A" "7" } } |
  <a,\6 g\4 cs'\3>1^\markup { \concat { "A" "7" } } |
  <d\5 f\4 c'\3>2.^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3>4^\markup { \concat { "G" "7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "C" <c\5 e\4 a\3>2^\markup { \concat { "C" "6" } } <c\5 e\4 bf\3>2^\markup { \concat { "C" "7" } } |
  <f\5 a\4 d'\3>2^\markup { \concat { "F" "6" } } <fs\5 c'\4 ef'\3 a'\2>2^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  <c\6 a\4 e'\3>2^\markup { \concat { "C" "6" "/" "G" } } <g\5 b\4 f'\3>4^\markup { \concat { "G" "7" } } <c\6 a\4 e'\3>4^\markup { \concat { "C" "6" } } |
  <c\6 a\4 e'\3>1^\markup { \concat { "C" "6" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 112 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
