% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Blue in Green" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "Ciclo" <g,\6 f\4 bf\3>1^\markup { \concat { "G" "m7" } } |
  <a,\6 g\4 cs'\3>1^\markup { \concat { "A" "7" } } |
  <d\5 f\4 c'\3>2.^\markup { \concat { "D" "m7" } } <df\5 f\4 cf'\3>4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <c\5 ef\4 bf\3>2^\markup { \concat { "C" "m7" } } <f,\6 ef\4 a\3>2^\markup { \concat { "F" "7" } } | \break
  <bf,\6 a\4 d'\3>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  <a,\6 g\4 cs'\3>1^\markup { \concat { "A" "7" } } |
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <e\5 bs\4 d'\3 gs'\2>1^\markup { \concat { "E" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  <a\5 c'\4 g'\3>1^\markup { \concat { "A" "m7" } } |
  <d\6 c'\4 f'\3>1^\markup { \concat { "D" "m7" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \minor \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 48 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
