% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "On Green Dolphin Street" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  f'1\3^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } |
  f'1\3^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } | \break
  e'1\3^\markup { \concat { "F" "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } |
  ds'1\3^\markup { \concat { "E" "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } |
  d'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  d'2\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } e'2\3^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "B" ef'1\3^\markup { \concat { "F" "m7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  df'2\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } df'2\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  cf'1\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  cf'1\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  bf1\3^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  af2\3^\markup { \concat { "F" "m7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "A" g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  bf1\4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } |
  bf1\4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } | \break
  a1\4^\markup { \concat { "F" "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } |
  gs1\4^\markup { \concat { "E" "maj7" "/" "E" \raise #0.7 \fontsize #-3 \flat } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } bf2\4^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "C" af1\4^\markup { \concat { "F" "m7" } } |
  c'2\3^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b2\3^\markup { \concat { "G" "7" } } |
  bf2\3^\markup { \concat { "C" "m7" } } bf2\3^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  c'2\3^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } c'2\3^\markup { \concat { "D" "7" } } | \break
  bf2\3^\markup { \concat { "G" "m7" } } bf2\3^\markup { \concat { "C" "7" } } |
  af2\3^\markup { \concat { "F" "m7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  af2\4^\markup { \concat { "F" "m7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <ef\5 g\4 d'\3>1 |
  <ef\5 g\4 d'\3>1 |
  <gf\5 bf\4 f'\3>1 |
  <gf\5 bf\4 f'\3>1 | \break
  <f\5 a\4 e'\3>1 |
  <e\5 gs\4 ds'\3>1 |
  <ef\5 g\4 d'\3>1 |
  <ef\5 g\4 d'\3>2 <c\6 bf\4 e'\3>2 | \break
  \section \sectionLabel "B" <f\5 af\4 ef'\3>1 |
  <bf,\6 af\4 d'\3>1 |
  <ef\5 g\4 d'\3>1 |
  <bf,\6 af\4 df'\3>2 <ef\5 g\4 df'\3>2 | \break
  <af,\6 gf\4 cf'\3>1 |
  <df\5 f\4 cf'\3>1 |
  <gf,\6 f\4 bf\3>1 |
  <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 | \break
  \section \sectionLabel "A" <ef\5 g\4 d'\3>1 |
  <ef\5 g\4 d'\3>1 |
  <gf\5 bf\4 f'\3>1 |
  <gf\5 bf\4 f'\3>1 | \break
  <f\5 a\4 e'\3>1 |
  <e\5 gs\4 ds'\3>1 |
  <ef\5 g\4 d'\3>1 |
  <ef\5 g\4 d'\3>2 <c\6 bf\4 e'\3>2 | \break
  \section \sectionLabel "C" <f\5 af\4 ef'\3>1 |
  <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 |
  <c\5 ef\4 bf\3>2 <c\5 ef\4 bf\3>2 |
  <a,\6 g\4 c'\3 ef'\2>2 <d\5 fs\4 c'\3>2 | \break
  <g,\6 f\4 bf\3>2 <c\5 e\4 bf\3>2 |
  <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 |
  <ef\5 g\4 d'\3>1 |
  <f\5 af\4 ef'\3>2 <bf,\6 af\4 d'\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key ef \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 96 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
