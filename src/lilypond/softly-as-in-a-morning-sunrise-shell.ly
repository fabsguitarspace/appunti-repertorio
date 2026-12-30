% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Softly, as in a Morning Sunrise" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "A1" <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } | \break
  <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A2" <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } | \break
  <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <d\5 af\4 c'\3 f'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 ef\4 bf\3>1^\markup { \concat { "C" "m7" } } |
  <f,\6 ef\4 af\3>2^\markup { \concat { "F" "m7" } } <bf,\6 af\4 d'\3>2^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" <ef\5 g\4 d'\3>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <ef\5 g\4 d'\3>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <c\6 bf\4 e'\3>1^\markup { \concat { "C" "7" } } |
  <c\6 bf\4 e'\3>1^\markup { \concat { "C" "7" } } | \break
  <f\5 af\4 ef'\3>1^\markup { \concat { "F" "m7" } } |
  <fs\5 c'\4 ef'\3 a'\2>1^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  <d\6 c'\4 f'\3 af'\2>1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  <g\5 b\4 f'\3>1^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A3" <c\6 bf\4 ef'\3>1^\markup { \concat { "C" "m7" } } |
  <d\6 c'\4 f'\3 af'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g\5 b\4 f'\3>2^\markup { \concat { "G" "7" } } |
  <c\6 bf\4 ef'\3>1^\markup { \concat { "C" "m7" } } |
  <d\6 c'\4 f'\3 af'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g\5 b\4 f'\3>2^\markup { \concat { "G" "7" } } | \break
  <c\6 bf\4 ef'\3>1^\markup { \concat { "C" "m7" } } |
  <d\6 c'\4 f'\3 af'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g\5 b\4 f'\3>2^\markup { \concat { "G" "7" } } |
  <c\6 bf\4 ef'\3>1^\markup { \concat { "C" "m7" } } |
  <d\6 c'\4 f'\3 af'\2>2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <g\5 b\4 f'\3>2^\markup { \concat { "G" "7" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \minor \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 80 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
