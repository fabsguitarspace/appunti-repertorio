% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Some Day My Prince Will Come" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 3/4
  \sectionLabel "A" <bf,\6 a\4 d'\3>2.^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <d\5 as\4 c'\3 fs'\2>2.^\markup { \concat { "D" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  <ef\5 g\4 d'\3>2.^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <g,\6 f\4 b\3 ds'\2>2.^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  <c\5 ef\4 bf\3>2.^\markup { \concat { "C" "m7" } } |
  <g,\6 f\4 b\3 ds'\2>2.^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  <c\5 e\4 bf\3>2.^\markup { \concat { "C" "7" } } |
  <f,\6 ef\4 a\3>2.^\markup { \concat { "F" "7" } } | \break
  \section \sectionLabel "B" <d\5 f\4 c'\3>2.^\markup { \concat { "D" "m7" } } |
  <cs\5 g\4 bf\3 e'\2>2.^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  <c\5 ef\4 bf\3>2.^\markup { \concat { "C" "m7" } } |
  <f,\6 ef\4 a\3>2.^\markup { \concat { "F" "7" } } | \break
  <d\5 f\4 c'\3>2.^\markup { \concat { "D" "m7" } } |
  <cs\5 g\4 bf\3 e'\2>2.^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  <c\5 ef\4 bf\3>2.^\markup { \concat { "C" "m7" } } |
  <f,\6 ef\4 a\3>2.^\markup { \concat { "F" "7" } } | \break
  \section \sectionLabel "A" <bf,\6 a\4 d'\3>2.^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <d\5 as\4 c'\3 fs'\2>2.^\markup { \concat { "D" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  <ef\5 g\4 d'\3>2.^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <g,\6 f\4 b\3 ds'\2>2.^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  <c\5 ef\4 bf\3>2.^\markup { \concat { "C" "m7" } } |
  <g,\6 f\4 b\3 ds'\2>2.^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  <c\5 e\4 bf\3>2.^\markup { \concat { "C" "7" } } |
  <f,\6 ef\4 a\3>2.^\markup { \concat { "F" "7" } } | \break
  \section \sectionLabel "C" <f,\6 ef\4 af\3>2.^\markup { \concat { "F" "m7" } } |
  <bf,\6 af\4 d'\3>2.^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <ef\5 g\4 c'\3>2.^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } |
  <e\5 bf\4 df'\3 g'\2>2.^\markup { \concat { "E" "dim7" } } | \break
  <bf,\6 g\4 d'\3>2.^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } |
  <c\6 bf\4 ef'\3>2^\markup { \concat { "C" "m7" "/" "F" } } <f\5 a\4 ef'\3>4^\markup { \concat { "F" "7" } } |
  <bf,\6 g\4 d'\3>2.^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } |
  <bf,\6 g\4 d'\3>2.^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key bf \major \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 84 c'''4\p c''' c''' \mf \comp } \midi { } }
