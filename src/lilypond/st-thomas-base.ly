% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "St. Thomas" subtitle = "Base, 224 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 132\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key c \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4^\markup { \concat { "A" "7" } } |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4^\markup { \concat { "G" "7" } } |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "C" "6" } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 |
  b'4^\markup { \concat { "F" "6" } } b'4 b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } b'4 |
  b'4^\markup { \concat { "C" "6" "/" "G" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4^\markup { \concat { "C" "6" } } |
  b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #4
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 224 s1 \repeat unfold 2 { s1*16 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <c\5 e\4 a\3>1 <e\5 g\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <c\5 e\4 a\3>1 <c\5 e\4 a\3>1 <e\5 g\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <c\5 e\4 a\3>1 <e\5 bf\4 d'\3 g'\2>2. <a,\6 g\4 cs'\3>4 <a,\6 g\4 cs'\3>1 <d\5 f\4 c'\3>2. <g,\6 f\4 b\3>4 <g,\6 f\4 b\3>1 <c\5 e\4 a\3>2 <c\5 e\4 bf\3>2 <f\5 a\4 d'\3>2 <fs\5 c'\4 ef'\3 a'\2>2 <c\6 a\4 e'\3>2 <g\5 b\4 f'\3>4 <c\6 a\4 e'\3>4 <c\6 a\4 e'\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { c,4. g,8 c,4. g,8 e,2 a,,2 d,2 g,2 c,4. g,8 c,4. g,8 c,4. g,8 c,4. g,8 e,2 a,,2 d,2 g,2 c,4. g,8 c,4. g,8 e,2. a,,4 a,,4. e,8 a,,4. e,8 d,2. g,4 g,4. d8 g,4. d8 c,2 c,2 f,2 gf,2 g,2 g,4 c,4 c,4. g,8 c,4. g,8 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh <bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh } } }
 >> \midi { } }
