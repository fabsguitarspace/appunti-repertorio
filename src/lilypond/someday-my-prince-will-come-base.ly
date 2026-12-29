% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Some Day My Prince Will Come" subtitle = "Base, 144 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key bf \major \time 3/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "D" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "7" } } b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "D" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "7" } } b'4 b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "7" } } b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "D" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "G" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "7" } } b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "F" "m7" } } b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 |
  b'4^\markup { \concat { "E" "dim7" } } b'4 b'4 | \break
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" "/" "F" } } b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" "/" "F" } } b'4 b'4^\markup { \concat { "F" "7" } } |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \time 3/4 \tempo 4 = 144 s2. \repeat unfold 2 { s2.*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r2. \pp \repeat unfold 2 { \absolute { <bf,\6 a\4 d'\3>2. <d\5 as\4 c'\3 fs'\2>2. <ef\5 g\4 d'\3>2. <g,\6 f\4 b\3 ds'\2>2. <c\5 ef\4 bf\3>2. <g,\6 f\4 b\3 ds'\2>2. <c\5 e\4 bf\3>2. <f,\6 ef\4 a\3>2. <d\5 f\4 c'\3>2. <cs\5 g\4 bf\3 e'\2>2. <c\5 ef\4 bf\3>2. <f,\6 ef\4 a\3>2. <d\5 f\4 c'\3>2. <cs\5 g\4 bf\3 e'\2>2. <c\5 ef\4 bf\3>2. <f,\6 ef\4 a\3>2. <bf,\6 a\4 d'\3>2. <d\5 as\4 c'\3 fs'\2>2. <ef\5 g\4 d'\3>2. <g,\6 f\4 b\3 ds'\2>2. <c\5 ef\4 bf\3>2. <g,\6 f\4 b\3 ds'\2>2. <c\5 e\4 bf\3>2. <f,\6 ef\4 a\3>2. <f,\6 ef\4 af\3>2. <bf,\6 af\4 d'\3>2. <ef\5 g\4 c'\3>2. <e\5 bf\4 df'\3 g'\2>2. <bf,\6 g\4 d'\3>2. <c\6 bf\4 ef'\3>2 <f\5 a\4 ef'\3>4 <bf,\6 g\4 d'\3>2. <bf,\6 g\4 d'\3>2. } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r2. \mf \repeat unfold 2 { \absolute { bf,,4 f,4 df,4 d,4 bf,4 e,4 ef,4 bf,4 gf,4 g,4 ef4 df,4 c,4 g,4 gf,4 g,4 ef4 df,4 c,4 g,4 e,4 f,4 c4 ef,4 d,4 a,4 d,4 df,4 g,4 df,4 c,4 g,4 e,4 f,4 c4 ef,4 d,4 a,4 d,4 df,4 g,4 df,4 c,4 g,4 e,4 f,4 c4 b,,4 bf,,4 f,4 df,4 d,4 bf,4 e,4 ef,4 bf,4 gf,4 g,4 ef4 df,4 c,4 g,4 gf,4 g,4 ef4 df,4 c,4 g,4 e,4 f,4 c4 gf,4 f,4 c4 b,,4 bf,,4 f,4 d,4 ef,4 bf,4 f,4 e,4 bf,4 e,4 f,4 c4 gf,4 f,4 gf,4 f,4 bf,,4 f,4 b,,4 bf,,4 f,4 b,,4 } } }
  \new DrumStaff { \drummode { hh4\p hh hh } \repeat unfold 2 { \drummode { cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 } } }
 >> \midi { } }
