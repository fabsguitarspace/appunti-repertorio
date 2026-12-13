% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "My Funny Valentine" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 438\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" ef'1\2^\markup { \concat { "C" "m7" } } |
  f'1\1^\markup { \concat { "G" "7" "/" "B" } } |
  ef'1\2^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  ef'1\2^\markup { \concat { "C" "m6" "/" "A" } } | \break
  c'1\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  ef'1\3^\markup { \concat { "F" "m7" } } |
  f'1\2^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  f'1\1^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" ef'1\2^\markup { \concat { "C" "m7" } } |
  f'1\1^\markup { \concat { "G" "7" "/" "B" } } |
  ef'1\2^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  ef'1\2^\markup { \concat { "C" "m6" "/" "A" } } | \break
  c'2\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } bf2\3^\markup { \concat { "G" "m7" } } |
  af1\3^\markup { \concat { "F" "m7" } } |
  af1\4^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  af2\4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } af2\4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } af2\4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } af2\4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } af2\4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } | \break
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b2\3^\markup { \concat { "G" "7" } } |
  bf2\3^\markup { \concat { "C" "m7" } } g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2\3^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b2\3^\markup { \concat { "G" "7" } } | \break
  \section \sectionLabel "A" bf1\3^\markup { \concat { "C" "m7" } } |
  b1\3^\markup { \concat { "G" "7" "/" "B" } } |
  bf1\3^\markup { \concat { "C" "m7" } } |
  a1\3^\markup { \concat { "C" "m6" } } | \break
  g1\4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2\3^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b2\3^\markup { \concat { "G" "7" } } |
  bf2\3^\markup { \concat { "C" "m7" } } a2\3^\markup { \concat { "F" "7" } } |
  af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } g2\4^\markup { \concat { "A" "7" } } | \break
  g2\4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } bf2\3^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } |
  af2\3^\markup { \concat { "F" "m7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } af2\4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b2\3^\markup { \concat { "G" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\5 ef\4 bf\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 ef\4 bf\3>1 |
  <c\5 ef\4 a\3>1 | \break
  <af,\6 g\4 c'\3>1 |
  <f\5 af\4 ef'\3>1 |
  <d\5 af\4 c'\3 f'\2>1 |
  <g,\6 f\4 b\3>1 | \break
  \section \sectionLabel "A" <c\5 ef\4 bf\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 ef\4 bf\3>1 |
  <c\5 ef\4 a\3>1 | \break
  <af,\6 g\4 c'\3>2 <g,\6 f\4 bf\3>2 |
  <f,\6 ef\4 af\3>1 |
  <f\5 cf'\4 ef'\3 af'\2>1 |
  <f\5 af\4 ef'\3>2 <bf,\6 af\4 d'\3>2 | \break
  \section \sectionLabel "B" <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 |
  <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 |
  <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 |
  <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 | \break
  <ef\5 g\4 d'\3>2 <g,\6 f\4 b\3>2 |
  <c\5 ef\4 bf\3>2 <ef\5 g\4 df'\3>2 |
  <af,\6 g\4 c'\3>1 |
  <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 | \break
  \section \sectionLabel "A" <c\5 ef\4 bf\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 ef\4 bf\3>1 |
  <c\5 ef\4 a\3>1 | \break
  <af,\6 g\4 c'\3>1 |
  <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 |
  <c\5 ef\4 bf\3>2 <f,\6 ef\4 a\3>2 |
  <bf,\6 af\4 df'\3>2 <a,\6 g\4 cs'\3>2 | \break
  <af,\6 g\4 c'\3>2 <gf,\6 ff\4 bf\3>2 |
  <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 |
  <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 |
  <ef\5 g\4 d'\3>2 <g,\6 f\4 b\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \minor \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 50 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
