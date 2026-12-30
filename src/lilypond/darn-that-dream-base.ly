% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Darn That Dream" subtitle = "Base, 72 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key g \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A1" b'4^\markup { \concat { "G" "maj7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "B" "7" } } b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4^\markup { \concat { "E" "m7" "/" "D" } } b'4^\markup { \concat { "A" "7" "/" "C" \raise #0.7 \fontsize #-3 \sharp } } b'4^\markup { \concat { "C" "m6" } } |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "F" "7" } } b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4^\markup { \concat { "E" "7" } } b'4^\markup { \concat { "A" "m7" } } b'4^\markup { \concat { "D" "7" } } | \break
  \section \sectionLabel "A2" b'4^\markup { \concat { "G" "maj7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "B" "7" } } b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4^\markup { \concat { "E" "m7" "/" "D" } } b'4^\markup { \concat { "A" "7" "/" "C" \raise #0.7 \fontsize #-3 \sharp } } b'4^\markup { \concat { "C" "m6" } } |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "F" "7" } } b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "G" "6" } } b'4 b'4^\markup { \concat { "F" "m7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "C" "m7" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 | \break
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "C" "m7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4^\markup { \concat { "D" "7" } } b'4^\markup { \concat { "G" "m7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 | \break
  \section \sectionLabel "A3" b'4^\markup { \concat { "G" "maj7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "B" "7" } } b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4^\markup { \concat { "E" "m7" "/" "D" } } b'4^\markup { \concat { "A" "7" "/" "C" \raise #0.7 \fontsize #-3 \sharp } } b'4^\markup { \concat { "C" "m6" } } |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "F" "7" } } b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "G" "6" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 72 s1 \repeat unfold 2 { s1*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <g,\6 fs\4 b\3>2 <bf,\6 af\4 df'\3>4 <ef\5 g\4 df'\3>4 <a,\6 g\4 c'\3>2 <b,\6 a\4 ds'\3>2 <e\5 g\4 d'\3>4 <e\5 g\4 d'\3>4 <a,\6 g\4 cs'\3>4 <c\6 a\4 ef'\3>4 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>2 <f\5 a\4 ef'\3>2 <b,\6 a\4 d'\3>2 <bf,\6 af\4 df'\3>2 <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 <b,\6 a\4 d'\3>4 <e\5 gs\4 d'\3>4 <a,\6 g\4 c'\3>4 <d\5 fs\4 c'\3>4 <g,\6 fs\4 b\3>2 <bf,\6 af\4 df'\3>4 <ef\5 g\4 df'\3>4 <a,\6 g\4 c'\3>2 <b,\6 a\4 ds'\3>2 <e\5 g\4 d'\3>4 <e\5 g\4 d'\3>4 <a,\6 g\4 cs'\3>4 <c\6 a\4 ef'\3>4 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>2 <f\5 a\4 ef'\3>2 <b,\6 a\4 d'\3>2 <bf,\6 af\4 df'\3>2 <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 <g,\6 e\4 b\3>2 <f,\6 ef\4 af\3>4 <bf,\6 af\4 d'\3>4 <ef\5 g\4 d'\3>2 <c\6 bf\4 ef'\3>2 <f\5 af\4 ef'\3>2 <bf,\6 af\4 d'\3>2 <g\5 bf\4 f'\3>2 <fs\5 a\4 e'\3>2 <f\5 af\4 ef'\3>2 <bf,\6 af\4 d'\3>2 <ef\5 g\4 d'\3>2 <c\6 bf\4 ef'\3>2 <a,\6 g\4 c'\3 ef'\2>4 <d\5 fs\4 c'\3>4 <g,\6 f\4 bf\3>2 <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 <ef\5 g\4 df'\3>2 <d\5 fs\4 c'\3>2 <g,\6 fs\4 b\3>2 <bf,\6 af\4 df'\3>4 <ef\5 g\4 df'\3>4 <a,\6 g\4 c'\3>2 <b,\6 a\4 ds'\3>2 <e\5 g\4 d'\3>4 <e\5 g\4 d'\3>4 <a,\6 g\4 cs'\3>4 <c\6 a\4 ef'\3>4 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>2 <f\5 a\4 ef'\3>2 <b,\6 a\4 d'\3>2 <bf,\6 af\4 df'\3>2 <a,\6 g\4 c'\3>2 <d\5 fs\4 c'\3>2 <g,\6 e\4 b\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { g,2 bf,,4 ef,4 a,,2 b,,2 e,4 d,4 df,4 c,4 b,,2 e,2 a,,2 f,2 b,,2 bf,,2 a,,2 d,2 b,,4 e,4 a,,4 d,4 g,2 bf,,4 ef,4 a,,2 b,,2 e,4 d,4 df,4 c,4 b,,2 e,2 a,,2 f,2 b,,2 bf,,2 a,,2 d,2 g,2 f,4 bf,,4 ef,2 c,2 f,2 bf,,2 g,2 gf,2 f,2 bf,,2 ef,2 c,2 a,,4 d,4 g,2 a,,2 d,2 ef,2 d,2 g,2 bf,,4 ef,4 a,,2 b,,2 e,4 d,4 df,4 c,4 b,,2 e,2 a,,2 f,2 b,,2 bf,,2 a,,2 d,2 g,2 d2 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 } } }
 >> \midi { } }
