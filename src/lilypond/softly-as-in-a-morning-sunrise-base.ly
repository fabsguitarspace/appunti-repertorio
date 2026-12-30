% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Softly, as in a Morning Sunrise" subtitle = "Base, 160 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key c \minor \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A1" b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  \section \sectionLabel "A2" b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A3" b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 160 s1 \repeat unfold 2 { s1*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 <ef\5 g\4 d'\3>1 <ef\5 g\4 d'\3>1 <c\6 bf\4 e'\3>1 <c\6 bf\4 e'\3>1 <f\5 af\4 ef'\3>1 <fs\5 c'\4 ef'\3 a'\2>1 <d\6 c'\4 f'\3 af'\2>1 <g\5 b\4 f'\3>1 <c\6 bf\4 ef'\3>1 <d\6 c'\4 f'\3 af'\2>2 <g\5 b\4 f'\3>2 <c\6 bf\4 ef'\3>1 <d\6 c'\4 f'\3 af'\2>2 <g\5 b\4 f'\3>2 <c\6 bf\4 ef'\3>1 <d\6 c'\4 f'\3 af'\2>2 <g\5 b\4 f'\3>2 <c\6 bf\4 ef'\3>1 <d\6 c'\4 f'\3 af'\2>2 <g\5 b\4 f'\3>2 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 e,4 f,4 b,,4 bf,,4 d,4 ef,4 g,4 bf,4 e,4 ef,4 g,4 bf,4 df,4 c,4 e,4 g,4 df,4 c,4 e,4 g,4 e,4 f,4 af,4 c4 g,4 gf,4 a,4 c4 ef,4 d,4 f,4 af,4 gf,4 g,4 b,4 d4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } } } }
 >> \midi { } }
