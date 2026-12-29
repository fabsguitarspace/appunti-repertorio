% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Some Day My Prince Will Come" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 3/4
  \sectionLabel "A" d'2.\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2.\3^\markup { \concat { "D" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  d'2.\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  b2.\3^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  bf2.\3^\markup { \concat { "C" "m7" } } |
  b2.\3^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  bf2.\3^\markup { \concat { "C" "7" } } |
  a2.\3^\markup { \concat { "F" "7" } } | \break
  \section \sectionLabel "B" c'2.\3^\markup { \concat { "D" "m7" } } |
  bf2.\3^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  bf2.\3^\markup { \concat { "C" "m7" } } |
  a2.\3^\markup { \concat { "F" "7" } } | \break
  c'2.\3^\markup { \concat { "D" "m7" } } |
  bf2.\3^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } |
  bf2.\3^\markup { \concat { "C" "m7" } } |
  a2.\3^\markup { \concat { "F" "7" } } | \break
  \section \sectionLabel "A" a2.\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2.\3^\markup { \concat { "D" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  d'2.\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  b2.\3^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  bf2.\3^\markup { \concat { "C" "m7" } } |
  b2.\3^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } |
  bf2.\3^\markup { \concat { "C" "7" } } |
  a2.\3^\markup { \concat { "F" "7" } } | \break
  \section \sectionLabel "C" af2.\3^\markup { \concat { "F" "m7" } } |
  af2.\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g2.\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } |
  g2.\4^\markup { \concat { "E" "dim7" } } | \break
  g2.\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } |
  bf2\4^\markup { \concat { "C" "m7" "/" "F" } } a4\4^\markup { \concat { "F" "7" } } |
  g2.\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } |
  g2.\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } | \bar "|." }
comp = \absolute { \time 3/4
  \sectionLabel "A" <bf,\6 a\4 d'\3>2. |
  <d\5 as\4 c'\3 fs'\2>2. |
  <ef\5 g\4 d'\3>2. |
  <g,\6 f\4 b\3 ds'\2>2. | \break
  <c\5 ef\4 bf\3>2. |
  <g,\6 f\4 b\3 ds'\2>2. |
  <c\5 e\4 bf\3>2. |
  <f,\6 ef\4 a\3>2. | \break
  \section \sectionLabel "B" <d\5 f\4 c'\3>2. |
  <cs\5 g\4 bf\3 e'\2>2. |
  <c\5 ef\4 bf\3>2. |
  <f,\6 ef\4 a\3>2. | \break
  <d\5 f\4 c'\3>2. |
  <cs\5 g\4 bf\3 e'\2>2. |
  <c\5 ef\4 bf\3>2. |
  <f,\6 ef\4 a\3>2. | \break
  \section \sectionLabel "A" <bf,\6 a\4 d'\3>2. |
  <d\5 as\4 c'\3 fs'\2>2. |
  <ef\5 g\4 d'\3>2. |
  <g,\6 f\4 b\3 ds'\2>2. | \break
  <c\5 ef\4 bf\3>2. |
  <g,\6 f\4 b\3 ds'\2>2. |
  <c\5 e\4 bf\3>2. |
  <f,\6 ef\4 a\3>2. | \break
  \section \sectionLabel "C" <f,\6 ef\4 af\3>2. |
  <bf,\6 af\4 d'\3>2. |
  <ef\5 g\4 c'\3>2. |
  <e\5 bf\4 df'\3 g'\2>2. | \break
  <bf,\6 g\4 d'\3>2. |
  <c\6 bf\4 ef'\3>2 <f\5 a\4 ef'\3>4 |
  <bf,\6 g\4 d'\3>2. |
  <bf,\6 g\4 d'\3>2. | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key bf \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 84 c'''4\p c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r2. \pp \comp }
 >> \midi { } }
