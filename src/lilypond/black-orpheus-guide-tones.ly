% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Black Orpheus (Manhã de Carnaval)" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" c'1\3^\markup { \concat { "A" "m7" } } |
  d'2\3^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } d'2\3^\markup { \concat { "E" "7" } } |
  c'1\3^\markup { \concat { "A" "m7" } } |
  d'2\3^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } d'2\3^\markup { \concat { "E" "7" } } | \break
  c'1\3^\markup { \concat { "A" "m7" } } |
  c'2\3^\markup { \concat { "D" "m7" } } b2\3^\markup { \concat { "G" "7" } } |
  b1\3^\markup { \concat { "C" "maj7" } } |
  bf1\3^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } | \break
  \section \sectionLabel "B" c'1\3^\markup { \concat { "D" "m7" } } |
  b1\3^\markup { \concat { "G" "7" } } |
  a1\3^\markup { \concat { "C" "6" } } |
  a1\3^\markup { \concat { "F" "maj7" } } | \break
  a1\3^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  gs1\4^\markup { \concat { "E" "7" } } |
  g1\4^\markup { \concat { "A" "m7" } } |
  a2\4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } gs2\4^\markup { \concat { "E" "7" } } | \break
  \section \sectionLabel "A" g1\4^\markup { \concat { "A" "m7" } } |
  a2\4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } gs2\4^\markup { \concat { "E" "7" } } |
  g1\4^\markup { \concat { "A" "m7" } } |
  a2\4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } gs2\4^\markup { \concat { "E" "7" } } | \break
  g1\4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  g1\4^\markup { \concat { "A" "7" } } |
  c'1\3^\markup { \concat { "D" "m7" } } |
  c'1\3^\markup { \concat { "D" "m7" } } | \break
  \section \sectionLabel "C" c'2\3^\markup { \concat { "D" "m7" } } c'2\3^\markup { \concat { "D" "m7" "/" "C" } } |
  d'2\2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } d'2\3^\markup { \concat { "E" "7" } } |
  c'2\3^\markup { \concat { "A" "m7" } } c'2\3^\markup { \concat { "A" "m7" "/" "G" } } |
  a1\4^\markup { \concat { "F" "maj7" } } | \break
  a1\4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  gs1\4^\markup { \concat { "E" "7" } } |
  g1\4^\markup { \concat { "A" "m7" } } |
  a2\4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } gs2\4^\markup { \concat { "E" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <a,\6 g\4 c'\3>1 |
  <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 |
  <a,\6 g\4 c'\3>1 |
  <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 | \break
  <a,\6 g\4 c'\3>1 |
  <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 |
  <c\5 e\4 b\3>1 |
  <cs\5 g\4 bf\3 e'\2>1 | \break
  \section \sectionLabel "B" <d\5 f\4 c'\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 a\3>1 |
  <f,\6 e\4 a\3>1 | \break
  <b,\5 f\4 a\3 d'\2>1 |
  <e\5 gs\4 d'\3>1 |
  <a,\6 g\4 c'\3>1 |
  <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 | \break
  \section \sectionLabel "A" <a,\6 g\4 c'\3>1 |
  <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 |
  <a,\6 g\4 c'\3>1 |
  <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 | \break
  <e\5 bf\4 d'\3 g'\2>1 |
  <a,\6 g\4 cs'\3>1 |
  <d\5 f\4 c'\3>1 |
  <d\5 f\4 c'\3>1 | \break
  \section \sectionLabel "C" <d\5 f\4 c'\3>2 <d\5 f\4 c'\3>2 |
  <b,\5 f\4 a\3 d'\2>2 <e\5 gs\4 d'\3>2 |
  <a,\6 g\4 c'\3>2 <a,\6 g\4 c'\3>2 |
  <f\5 a\4 e'\3>1 | \break
  <b,\6 a\4 d'\3 f'\2>1 |
  <e\5 gs\4 d'\3>1 |
  <a,\6 g\4 c'\3>1 |
  <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key a \minor \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 70 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
