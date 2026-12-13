% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Giant Steps" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 228\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" ds'2\3^\markup { \concat { "B" "maj7" } } c'2\4^\markup { \concat { "D" "7" } } |
  b2\4^\markup { \concat { "G" "maj7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g2\4^\markup { \concat { "A" "m7" } } c'2\4^\markup { \concat { "D" "7" } } | \break
  b2\4^\markup { \concat { "G" "maj7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g2\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } as2\4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } |
  as1\4^\markup { \concat { "B" "maj7" } } |
  af2\4^\markup { \concat { "F" "m7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g2\4^\markup { \concat { "A" "m7" } } c'2\3^\markup { \concat { "D" "7" } } |
  b1\3^\markup { \concat { "G" "maj7" } } |
  b2\3^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } as2\3^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } | \break
  as1\3^\markup { \concat { "B" "maj7" } } |
  af2\3^\markup { \concat { "F" "m7" } } af2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  b2\3^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } as2\3^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <b,\6 as\4 ds'\3>2 <d\6 c'\4 fs'\3>2 |
  <g\5 b\4 fs'\3>2 <bf\5 d'\4 af'\3>2 |
  <ef\6 d'\4 g'\3>1 |
  <a\5 c'\4 g'\3>2 <d\6 c'\4 fs'\3>2 | \break
  <g\5 b\4 fs'\3>2 <bf\5 d'\4 af'\3>2 |
  <ef\6 d'\4 g'\3>2 <fs\5 as\4 e'\3>2 |
  <b,\6 as\4 ds'\3>1 |
  <f\5 af\4 ef'\3>2 <bf,\6 af\4 d'\3>2 | \break
  \section \sectionLabel "B" <ef\5 g\4 d'\3>1 |
  <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 |
  <g,\6 fs\4 b\3>1 |
  <cs\5 e\4 b\3>2 <fs,\6 e\4 as\3>2 | \break
  <b,\5 ds\4 as\3>1 |
  <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 |
  <ef\5 g\4 d'\3>1 |
  <cs\5 e\4 b\3>2 <fs,\6 e\4 as\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key b \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 80 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
