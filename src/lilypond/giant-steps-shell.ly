% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Giant Steps" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "A" <b,\6 as\4 ds'\3>2^\markup { \concat { "B" "maj7" } } <d\6 c'\4 fs'\3>2^\markup { \concat { "D" "7" } } |
  <g\5 b\4 fs'\3>2^\markup { \concat { "G" "maj7" } } <bf\5 d'\4 af'\3>2^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <ef\6 d'\4 g'\3>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <a\5 c'\4 g'\3>2^\markup { \concat { "A" "m7" } } <d\6 c'\4 fs'\3>2^\markup { \concat { "D" "7" } } | \break
  <g\5 b\4 fs'\3>2^\markup { \concat { "G" "maj7" } } <bf\5 d'\4 af'\3>2^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <ef\6 d'\4 g'\3>2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } <fs\5 as\4 e'\3>2^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } |
  <b,\6 as\4 ds'\3>1^\markup { \concat { "B" "maj7" } } |
  <f\5 af\4 ef'\3>2^\markup { \concat { "F" "m7" } } <bf,\6 af\4 d'\3>2^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" <ef\5 g\4 d'\3>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <a,\6 g\4 c'\3>2^\markup { \concat { "A" "m7" } } <d\5 fs\4 c'\3>2^\markup { \concat { "D" "7" } } |
  <g,\6 fs\4 b\3>1^\markup { \concat { "G" "maj7" } } |
  <cs\5 e\4 b\3>2^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } <fs,\6 e\4 as\3>2^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } | \break
  <b,\5 ds\4 as\3>1^\markup { \concat { "B" "maj7" } } |
  <f,\6 ef\4 af\3>2^\markup { \concat { "F" "m7" } } <bf,\6 af\4 d'\3>2^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <ef\5 g\4 d'\3>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <cs\5 e\4 b\3>2^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } <fs,\6 e\4 as\3>2^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key b \major \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 80 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
