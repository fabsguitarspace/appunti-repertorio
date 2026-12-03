% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Solar" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 186\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" ef'1\3^\markup { \concat { "C" "m6" } } |
  ef'1\3^\markup { \concat { "C" "m6" } } |
  f'1\3^\markup { \concat { "G" "m7" } } |
  e'1\3^\markup { \concat { "C" "7" } } | \break
  e'1\3^\markup { \concat { "F" "maj7" } } |
  e'1\3^\markup { \concat { "F" "maj7" } } |
  ef'1\3^\markup { \concat { "F" "m7" } } |
  d'1\3^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  d'1\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  df'2\3^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } c'2\3^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } |
  c'1\3^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } |
  c'2\3^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b2\3^\markup { \concat { "G" "7" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <c\6 a\4 ef'\3>1 |
  <c\6 a\4 ef'\3>1 |
  <g\5 bf\4 f'\3>1 |
  <c\6 bf\4 e'\3>1 | \break
  <f\5 a\4 e'\3>1 |
  <f\5 a\4 e'\3>1 |
  <f\5 af\4 ef'\3>1 |
  <bf,\6 af\4 d'\3>1 | \break
  <ef\5 g\4 d'\3>1 |
  <ef\5 gf\4 df'\3>2 <af,\6 gf\4 c'\3>2 |
  <df\5 f\4 c'\3>1 |
  <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \minor \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 70 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
