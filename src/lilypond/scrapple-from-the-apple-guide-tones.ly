% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Scrapple from the Apple" subtitle = "Guide tones: terze e settime" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
guide = \absolute { \time 4/4
  \sectionLabel "A" bf1\3^\markup { \concat { "G" "m7" } } |
  bf1\3^\markup { \concat { "C" "7" } } |
  bf1\3^\markup { \concat { "G" "m7" } } |
  bf1\3^\markup { \concat { "C" "7" } } | \break
  a1\3^\markup { \concat { "F" "maj7" } } |
  g2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } af2\4^\markup { \concat { "B" "dim7" } } |
  a2\4^\markup { \concat { "F" "6" "/" "C" } } bf2\4^\markup { \concat { "C" "7" } } |
  c'2\4^\markup { \concat { "A" "m7" } } c'2\4^\markup { \concat { "D" "7" } } | \break
  \section \sectionLabel "A" bf1\4^\markup { \concat { "G" "m7" } } |
  bf1\4^\markup { \concat { "C" "7" } } |
  bf1\4^\markup { \concat { "G" "m7" } } |
  bf1\4^\markup { \concat { "C" "7" } } | \break
  a1\4^\markup { \concat { "F" "maj7" } } |
  g2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } af2\4^\markup { \concat { "B" "dim7" } } |
  a2\4^\markup { \concat { "F" "6" "/" "C" } } bf2\4^\markup { \concat { "C" "7" } } |
  a1\4^\markup { \concat { "F" "6" } } | \break
  \section \sectionLabel "B" g1\4^\markup { \concat { "A" "7" } } |
  g1\4^\markup { \concat { "A" "7" } } |
  c'1\3^\markup { \concat { "D" "7" } } |
  c'1\3^\markup { \concat { "D" "7" } } | \break
  b1\3^\markup { \concat { "G" "7" } } |
  b1\3^\markup { \concat { "G" "7" } } |
  bf1\3^\markup { \concat { "C" "7" } } |
  bf1\3^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "A" bf1\3^\markup { \concat { "G" "m7" } } |
  bf1\3^\markup { \concat { "C" "7" } } |
  bf1\3^\markup { \concat { "G" "m7" } } |
  bf1\3^\markup { \concat { "C" "7" } } | \break
  a1\3^\markup { \concat { "F" "maj7" } } |
  g2\4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } af2\4^\markup { \concat { "B" "dim7" } } |
  a2\4^\markup { \concat { "F" "6" "/" "C" } } bf2\4^\markup { \concat { "C" "7" } } |
  a1\4^\markup { \concat { "F" "6" } } | \bar "|." }
comp = \absolute { \time 4/4
  \sectionLabel "A" <g,\6 f\4 bf\3>1 |
  <c\5 e\4 bf\3>1 |
  <g,\6 f\4 bf\3>1 |
  <c\5 e\4 bf\3>1 | \break
  <f,\6 e\4 a\3>1 |
  <bf,\6 g\4 d'\3>2 <b,\6 af\4 d'\3 f'\2>2 |
  <f\5 a\4 d'\3>2 <c\6 bf\4 e'\3>2 |
  <a\5 c'\4 g'\3>2 <d\6 c'\4 fs'\3>2 | \break
  \section \sectionLabel "A" <g\5 bf\4 f'\3>1 |
  <c\6 bf\4 e'\3>1 |
  <g\5 bf\4 f'\3>1 |
  <c\6 bf\4 e'\3>1 | \break
  <f\5 a\4 e'\3>1 |
  <bf,\6 g\4 d'\3>2 <b,\6 af\4 d'\3 f'\2>2 |
  <f\5 a\4 d'\3>2 <c\6 bf\4 e'\3>2 |
  <f\5 a\4 d'\3>1 | \break
  \section \sectionLabel "B" <a,\6 g\4 cs'\3>1 |
  <a,\6 g\4 cs'\3>1 |
  <d\5 fs\4 c'\3>1 |
  <d\5 fs\4 c'\3>1 | \break
  <g,\6 f\4 b\3>1 |
  <g,\6 f\4 b\3>1 |
  <c\5 e\4 bf\3>1 |
  <c\5 e\4 bf\3>1 | \break
  \section \sectionLabel "A" <g,\6 f\4 bf\3>1 |
  <c\5 e\4 bf\3>1 |
  <g,\6 f\4 bf\3>1 |
  <c\5 e\4 bf\3>1 | \break
  <f,\6 e\4 a\3>1 |
  <bf,\6 g\4 d'\3>2 <b,\6 af\4 d'\3 f'\2>2 |
  <f\5 a\4 d'\3>2 <c\6 bf\4 e'\3>2 |
  <f\5 a\4 d'\3>1 | }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key f \major \guide }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \guide }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { <<
  \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 80 c'''4\p c''' c''' c''' \mf \guide }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \comp }
 >> \midi { } }
