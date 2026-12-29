% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "St. Thomas" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" e'1\2^\markup { \concat { "C" "6" } } |
  d'2\3^\markup { \concat { "E" "m7" } } cs'2\3^\markup { \concat { "A" "7" } } |
  c'2\3^\markup { \concat { "D" "m7" } } b2\3^\markup { \concat { "G" "7" } } |
  a1\3^\markup { \concat { "C" "6" } } | \break
  \section \sectionLabel "A" a1\3^\markup { \concat { "C" "6" } } |
  g2\4^\markup { \concat { "E" "m7" } } g2\4^\markup { \concat { "A" "7" } } |
  c'2\3^\markup { \concat { "D" "m7" } } b2\3^\markup { \concat { "G" "7" } } |
  a1\3^\markup { \concat { "C" "6" } } | \break
  \section \sectionLabel "B" g2.\4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } g4\4^\markup { \concat { "A" "7" } } |
  g1\4^\markup { \concat { "A" "7" } } |
  c'2.\3^\markup { \concat { "D" "m7" } } b4\3^\markup { \concat { "G" "7" } } |
  b1\3^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "C" a2\3^\markup { \concat { "C" "6" } } bf2\3^\markup { \concat { "C" "7" } } |
  a2\4^\markup { \concat { "F" "6" } } a2\4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  a2\4^\markup { \concat { "C" "6" "/" "G" } } b4\4^\markup { \concat { "G" "7" } } a4\4^\markup { \concat { "C" "6" } } |
  a1\4^\markup { \concat { "C" "6" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 e\4 a\3>1 |
  <e\5 g\4 d'\3>2 <a,\6 g\4 cs'\3>2 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 |
  <c\5 e\4 a\3>1 | \break
  \section \sectionLabel "A" <c\5 e\4 a\3>1 |
  <e\5 g\4 d'\3>2 <a,\6 g\4 cs'\3>2 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 |
  <c\5 e\4 a\3>1 | \break
  \section \sectionLabel "B" <e\5 bf\4 d'\3 g'\2>2. <a,\6 g\4 cs'\3>4 |
  <a,\6 g\4 cs'\3>1 |
  <d\5 f\4 c'\3>2. <g,\6 f\4 b\3>4 |
  <g,\6 f\4 b\3>1 | \break
  \section \sectionLabel "C" <c\5 e\4 a\3>2 <c\5 e\4 bf\3>2 |
  <f\5 a\4 d'\3>2 <fs\5 c'\4 ef'\3 a'\2>2 |
  <c\6 a\4 e'\3>2 <g\5 b\4 f'\3>4 <c\6 a\4 e'\3>4 |
  <c\6 a\4 e'\3>1 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 112 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
