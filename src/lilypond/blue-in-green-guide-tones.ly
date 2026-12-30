% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Blue in Green" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "Ciclo" bf1\3^\markup { \concat { "G" "m7" } } |
  g1\4^\markup { \concat { "A" "7" } } |
  c'2.\3^\markup { \concat { "D" "m7" } } cf'4\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  bf2\3^\markup { \concat { "C" "m7" } } a2\3^\markup { \concat { "F" "7" } } | \break
  a1\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g1\4^\markup { \concat { "A" "7" } } |
  c'1\3^\markup { \concat { "D" "m7" } } |
  d'1\3^\markup { \concat { "E" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  c'1\4^\markup { \concat { "A" "m7" } } |
  c'1\4^\markup { \concat { "D" "m7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "Ciclo" <g,\6 f\4 bf\3>1 |
  <a,\6 g\4 cs'\3>1 |
  <d\5 f\4 c'\3>2. <df\5 f\4 cf'\3>4 |
  <c\5 ef\4 bf\3>2 <f,\6 ef\4 a\3>2 | \break
  <bf,\6 a\4 d'\3>1 |
  <a,\6 g\4 cs'\3>1 |
  <d\5 f\4 c'\3>1 |
  <e\5 bs\4 d'\3 gs'\2>1 | \break
  <a\5 c'\4 g'\3>1 |
  <d\6 c'\4 f'\3>1 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \minor \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 48 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
