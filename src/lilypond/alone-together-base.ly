% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Alone Together" subtitle = "Base, 126 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 258\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key d \minor \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \break
  b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 |
  \section \sectionLabel "A" b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 | \break
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \break
  \section \sectionLabel "A′" b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #11
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 126 s1 \repeat unfold 2 { s1*44 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <d\5 f\4 c'\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <a,\6 g\4 c'\3 ef'\2>2 <d\5 fs\4 c'\3>2 <g,\6 f\4 bf\3>1 <g,\6 f\4 bf\3>1 <b,\6 a\4 d'\3>2 <e\5 gs\4 d'\3>2 <g\5 bf\4 f'\3>2 <c\6 bf\4 e'\3>2 <f\5 a\4 e'\3>1 <e\5 g\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 fs\4 cs'\3>1 <d\5 fs\4 cs'\3>1 <d\5 f\4 c'\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <a,\6 g\4 c'\3 ef'\2>2 <d\5 fs\4 c'\3>2 <g,\6 f\4 bf\3>1 <g,\6 f\4 bf\3>1 <b,\6 a\4 d'\3>2 <e\5 gs\4 d'\3>2 <g\5 bf\4 f'\3>2 <c\6 bf\4 e'\3>2 <f\5 a\4 e'\3>1 <e\5 g\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 fs\4 cs'\3>1 <d\5 fs\4 cs'\3>1 <a,\6 g\4 c'\3 ef'\2>1 <d\5 fs\4 c'\3>1 <g,\6 f\4 bf\3>1 <g,\6 f\4 bf\3>1 <g,\6 f\4 bf\3 df'\2>1 <c\5 e\4 bf\3>1 <f,\6 e\4 a\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <e\5 bf\4 d'\3 g'\2>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <bf,\6 af\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>1 <e\5 gs\4 d'\3>2 <a,\6 g\4 cs'\3>2 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 bf,,4 a,,4 df,4 d,4 gf,4 g,4 bf,4 d4 af,4 g,4 bf,4 d4 c,4 b,,4 ef,4 e,4 gf,4 g,4 df,4 c,4 e,4 f,4 a,4 c4 f,4 e,4 bf,,4 a,,4 df,4 d,4 gf,4 a,4 ef,4 d,4 gf,4 a,4 ef,4 d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 bf,,4 a,,4 df,4 d,4 gf,4 g,4 bf,4 d4 af,4 g,4 bf,4 d4 c,4 b,,4 ef,4 e,4 gf,4 g,4 df,4 c,4 e,4 f,4 a,4 c4 f,4 e,4 bf,,4 a,,4 df,4 d,4 gf,4 a,4 ef,4 d,4 gf,4 a,4 bf,,4 a,,4 c,4 ef,4 df,4 d,4 gf,4 a,4 gf,4 g,4 bf,4 d4 af,4 g,4 bf,4 d4 af,4 g,4 bf,4 df4 df,4 c,4 e,4 g,4 e,4 f,4 a,4 c4 f,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 b,,4 bf,,4 bf,,4 a,,4 df,4 d,4 f,4 a,4 ef,4 e,4 bf,,4 a,,4 df,4 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } } } }
 >> \midi { } }
