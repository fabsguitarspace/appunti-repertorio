% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Summertime" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'2\2^\markup { \concat { "D" "m7" } } fs'2\2^\markup { \concat { "D" "7" } } | \break
  \section \sectionLabel "B" f'1\1^\markup { \concat { "G" "m7" } } |
  f'1\1^\markup { \concat { "G" "m7" } } |
  g'1\2^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  g'1\1^\markup { \concat { "A" "7" } } | \break
  \section \sectionLabel "A" f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'1\2^\markup { \concat { "D" "m7" } } |
  f'2\1^\markup { \concat { "G" "m7" } } e'2\2^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "C" e'1\2^\markup { \concat { "F" "maj7" } } |
  d'2\3^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } cs'2\3^\markup { \concat { "A" "7" } } |
  c'1\3^\markup { \concat { "D" "m7" } } |
  d'2\3^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } cs'2\3^\markup { \concat { "A" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <d\5 f\4 c'\3>1 |
  <d\5 f\4 c'\3>1 |
  <d\5 f\4 c'\3>1 |
  <d\5 f\4 c'\3>2 <d\5 fs\4 c'\3>2 | \break
  \section \sectionLabel "B" <g,\6 f\4 bf\3>1 |
  <g,\6 f\4 bf\3>1 |
  <e\5 bf\4 d'\3 g'\2>1 |
  <a,\6 g\4 cs'\3>1 | \break
  \section \sectionLabel "A" <d\5 f\4 c'\3>1 |
  <d\5 f\4 c'\3>1 |
  <d\5 f\4 c'\3>1 |
  <g,\6 f\4 bf\3>2 <c\5 e\4 bf\3>2 | \break
  \section \sectionLabel "C" <f,\6 e\4 a\3>1 |
  <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 |
  <d\5 f\4 c'\3>1 |
  <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key d \minor \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 60 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
