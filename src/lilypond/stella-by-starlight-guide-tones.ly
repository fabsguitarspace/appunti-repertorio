% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Stella by Starlight" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" g'1\2^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  g'1\1^\markup { \concat { "A" "7" } } |
  bf'1\1^\markup { \concat { "C" "m7" } } |
  a'1\2^\markup { \concat { "F" "7" } } | \break
  af'1\2^\markup { \concat { "F" "m7" } } |
  af'1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  g'1\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  gf'1\1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" a'1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  g'2\2^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } g'2\1^\markup { \concat { "A" "7" } } |
  f'1\2^\markup { \concat { "D" "m7" } } |
  af'2\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } g'2\2^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  a'1\2^\markup { \concat { "F" "maj7" } } |
  bf'2\2^\markup { \concat { "G" "m7" } } bf'2\1^\markup { \concat { "C" "7" } } |
  c''1\1^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  c''1\1^\markup { \concat { "D" "7" } } | \break
  \section \sectionLabel "C" b'1\1^\markup { \concat { "G" "7" } } |
  b'1\1^\markup { \concat { "G" "7" } } |
  bf'1\1^\markup { \concat { "C" "m7" } } |
  bf'1\1^\markup { \concat { "C" "m7" } } | \break
  c''1\1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } |
  c''1\1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } |
  d''1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  d''1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } | \break
  \section \sectionLabel "D" d''1\1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  cs''1\1^\markup { \concat { "A" "7" } } |
  c''1\1^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  b'1\1^\markup { \concat { "G" "7" } } | \break
  bf'1\1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  a'1\1^\markup { \concat { "F" "7" } } |
  a'1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  a'1\1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <e\5 bf\4 d'\3 g'\2>1 |
  <a,\6 g\4 cs'\3>1 |
  <c\6 bf\4 ef'\3>1 |
  <f\5 a\4 ef'\3>1 | \break
  <f\5 af\4 ef'\3>1 |
  <bf,\6 af\4 d'\3>1 |
  <ef\5 g\4 d'\3>1 |
  <af,\6 gf\4 c'\3>1 | \break
  \section \sectionLabel "B" <bf,\6 a\4 d'\3>1 |
  <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 |
  <d\5 f\4 c'\3>1 |
  <bf,\6 af\4 df'\3>2 <ef\5 g\4 df'\3>2 | \break
  <f\5 a\4 e'\3>1 |
  <g\5 bf\4 f'\3>2 <c\6 bf\4 e'\3>2 |
  <a,\6 g\4 c'\3 ef'\2>1 |
  <d\5 fs\4 c'\3>1 | \break
  \section \sectionLabel "C" <g,\6 f\4 b\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 ef\4 bf\3>1 |
  <c\5 ef\4 bf\3>1 | \break
  <af,\6 gf\4 c'\3>1 |
  <af,\6 gf\4 c'\3>1 |
  <bf,\6 a\4 d'\3>1 |
  <bf,\6 a\4 d'\3>1 | \break
  \section \sectionLabel "D" <e\5 bf\4 d'\3 g'\2>1 |
  <a,\6 g\4 cs'\3>1 |
  <d\5 af\4 c'\3 f'\2>1 |
  <g,\6 f\4 b\3>1 | \break
  <c\5 gf\4 bf\3 ef'\2>1 |
  <f,\6 ef\4 a\3>1 |
  <bf,\6 a\4 d'\3>1 |
  <bf,\6 a\4 d'\3>1 | }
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
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 50 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
