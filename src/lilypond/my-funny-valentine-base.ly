% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "My Funny Valentine" subtitle = "Base, 60 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 222\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key c \minor \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" "/" "B" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m6" "/" "A" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" "/" "B" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m6" "/" "A" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "G" "m7" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 | \break
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" "/" "B" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m6" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4^\markup { \concat { "F" "7" } } b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 60 s1 \repeat unfold 2 { s1*36 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <c\5 ef\4 bf\3>1 <g,\6 f\4 b\3>1 <c\5 ef\4 bf\3>1 <c\5 ef\4 a\3>1 <af,\6 g\4 c'\3>1 <f\5 af\4 ef'\3>1 <d\5 af\4 c'\3 f'\2>1 <g,\6 f\4 b\3>1 <c\5 ef\4 bf\3>1 <g,\6 f\4 b\3>1 <c\5 ef\4 bf\3>1 <c\5 ef\4 a\3>1 <af,\6 g\4 c'\3>2 <g,\6 f\4 bf\3>2 <f,\6 ef\4 af\3>1 <f\5 cf'\4 ef'\3 af'\2>1 <f\5 af\4 ef'\3>2 <bf,\6 af\4 d'\3>2 <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 <ef\5 g\4 d'\3>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>2 <ef\5 g\4 df'\3>2 <af,\6 g\4 c'\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <g,\6 f\4 b\3>1 <c\5 ef\4 bf\3>1 <c\5 ef\4 a\3>1 <af,\6 g\4 c'\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>2 <f,\6 ef\4 a\3>2 <bf,\6 af\4 df'\3>2 <a,\6 g\4 cs'\3>2 <af,\6 g\4 c'\3>2 <gf,\6 ff\4 bf\3>2 <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 <ef\5 g\4 d'\3>2 <f\5 af\4 ef'\3>2 <ef\5 g\4 d'\3>2 <g,\6 f\4 b\3>2 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { c,2 g,2 b,,2 gf,2 bf,,2 f,2 a,,2 e,2 af,2 ef2 f,2 c2 d,2 af,2 g,2 d2 c,2 g,2 b,,2 gf,2 bf,,2 f,2 a,,2 e,2 af,2 g,2 f,2 c2 f,2 b,2 bf,,2 bf,,2 bf,,2 bf,,2 bf,,2 bf,,2 bf,,2 bf,,2 bf,,2 bf,,2 ef,2 g,2 c,2 ef,2 af,2 ef2 d,2 g,2 c,2 g,2 b,,2 gf,2 c,2 g,2 c,2 g,2 af,2 ef2 d,2 g,2 c,2 f,2 bf,,2 a,,2 af,2 gf,2 f,2 bf,,2 bf,,2 bf,,2 bf,,2 g,2 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 } } }
 >> \midi { } }
