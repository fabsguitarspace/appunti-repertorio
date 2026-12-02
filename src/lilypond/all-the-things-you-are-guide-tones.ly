% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "All the Things You Are" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 438\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" af'1\2^\markup { \concat { "F" "m7" } } |
  af'1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g'1\1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } | \break
  f'1\2^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  f'1\1^\markup { \concat { "G" "7" } } |
  e'1\2^\markup { \concat { "C" "maj7" } } |
  e'1\2^\markup { \concat { "C" "maj7" } } | \break
  \section \sectionLabel "A" ef'1\2^\markup { \concat { "C" "m7" } } |
  ef'1\2^\markup { \concat { "F" "m7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } | \break
  c'1\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2\3^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } c'2\3^\markup { \concat { "D" "7" } } |
  b1\3^\markup { \concat { "G" "maj7" } } |
  b2\3^\markup { \concat { "G" "maj7" } } gs2\4^\markup { \concat { "E" "7" } } | \break
  \section \sectionLabel "B" g1\4^\markup { \concat { "A" "m7" } } |
  c'1\3^\markup { \concat { "D" "7" } } |
  b1\3^\markup { \concat { "G" "maj7" } } |
  b1\3^\markup { \concat { "G" "maj7" } } | \break
  a1\3^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  a1\3^\markup { \concat { "B" "7" } } |
  gs1\4^\markup { \concat { "E" "maj7" } } |
  bf1\4^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "A" af1\4^\markup { \concat { "F" "m7" } } |
  af1\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } | \break
  c'1\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  bf1\3^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } |
  bf1\3^\markup { \concat { "C" "m7" } } |
  af1\3^\markup { \concat { "B" "dim7" } } | \break
  af1\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  g1\4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g1\4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  bf2\3^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } bf2\3^\markup { \concat { "C" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <f\5 af\4 ef'\3>1 |
  <bf,\6 af\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <af,\6 g\4 c'\3>1 | \break
  <df\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 b\3>1 |
  <c\5 e\4 b\3>1 | \break
  \section \sectionLabel "A" <c\5 ef\4 bf\3>1 |
  <f,\6 ef\4 af\3>1 |
  <bf,\6 af\4 d'\3>1 |
  <ef\5 g\4 d'\3>1 | \break
  <af,\6 g\4 c'\3>1 |
  <a,\6 g\4 c'\3 ef'\2>2 <d\5 fs\4 c'\3>2 |
  <g,\6 fs\4 b\3>1 |
  <g,\6 fs\4 b\3>2 <e\5 gs\4 d'\3>2 | \break
  \section \sectionLabel "B" <a,\6 g\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 |
  <g,\6 fs\4 b\3>1 |
  <g,\6 fs\4 b\3>1 | \break
  <fs,\6 e\4 a\3 c'\2>1 |
  <b,\5 ds\4 a\3>1 |
  <e\5 gs\4 ds'\3>1 |
  <c\6 bf\4 e'\3>1 | \break
  \section \sectionLabel "A" <f\5 af\4 ef'\3>1 |
  <bf,\6 af\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <af,\6 g\4 c'\3>1 | \break
  <df\5 f\4 c'\3>1 |
  <gf,\6 ff\4 bf\3>1 |
  <c\5 ef\4 bf\3>1 |
  <b,\5 f\4 af\3 d'\2>1 | \break
  <bf,\6 af\4 df'\3>1 |
  <ef\5 g\4 df'\3>1 |
  <af,\6 g\4 c'\3>1 |
  <g,\6 f\4 bf\3 df'\2>2 <c\5 e\4 bf\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key af \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 70 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
