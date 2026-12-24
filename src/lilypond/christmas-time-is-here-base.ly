% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Christmas Time Is Here" subtitle = "Base, 90 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key f \major \time 3/4 \omit Accidental
  \improvisationOn \sectionLabel "A1" b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" "/" "C" } } |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 | \break
  \section \sectionLabel "A2" b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" "/" "C" } } |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 |
  b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4^\markup { \concat { "C" "7" } } | \break
  \section \sectionLabel "A3" b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" "/" "C" } } |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \time 3/4 \tempo 4 = 90 s2. \repeat unfold 2 { s2.*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r2. \pp \repeat unfold 2 { \absolute { <f\5 a\4 e'\3>2. <ef\5 g\4 df'\3>2. <f\5 a\4 e'\3>2. <ef\5 g\4 df'\3>2. <b,\6 a\4 d'\3 f'\2>2 <bf,\6 af\4 df'\3>4 <a,\6 g\4 c'\3>2 <af,\6 gf\4 cf'\3>4 <g,\6 f\4 bf\3>2 <g,\6 f\4 bf\3 df'\2>4 <f,\6 e\4 a\3>2. <f,\6 e\4 a\3>2. <ef\5 g\4 df'\3>2. <f\5 a\4 e'\3>2. <ef\5 g\4 df'\3>2. <b,\6 a\4 d'\3 f'\2>2 <bf,\6 af\4 df'\3>4 <a,\6 g\4 c'\3>2 <af,\6 gf\4 cf'\3>4 <g,\6 f\4 bf\3>2 <g,\6 f\4 bf\3 df'\2>4 <f,\6 e\4 a\3>2. <df\5 f\4 c'\3>2. <gf,\6 ff\4 bf\3>2. <df\5 f\4 c'\3>2. <gf,\6 ff\4 bf\3>2. <a,\6 g\4 c'\3>4 <ef\5 g\4 df'\3>2 <d\5 fs\4 c'\3>4 <d\5 fs\4 c'\3>2 <g,\6 f\4 bf\3>2 <df\5 f\4 cf'\3>4 <c\5 e\4 bf\3>2 <c\5 e\4 bf\3>4 <f,\6 e\4 a\3>2. <ef\5 g\4 df'\3>2. <f\5 a\4 e'\3>2. <ef\5 g\4 df'\3>2. <b,\6 a\4 d'\3 f'\2>2 <bf,\6 af\4 df'\3>4 <a,\6 g\4 c'\3>2 <af,\6 gf\4 cf'\3>4 <g,\6 f\4 bf\3>2 <g,\6 f\4 bf\3 df'\2>4 <f,\6 e\4 a\3>2. } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r2. \mf \repeat unfold 2 { \absolute { f,4 c4 e,4 ef,4 bf,4 e,4 f,4 c4 e,4 ef,4 bf,4 c,4 b,,4 b,,4 bf,,4 a,,4 g,4 af,4 g,4 df,4 c,4 f,4 c4 gf,4 f,4 c4 e,4 ef,4 bf,4 e,4 f,4 c4 e,4 ef,4 bf,4 c,4 b,,4 b,,4 bf,,4 a,,4 g,4 af,4 g,4 df,4 c,4 f,4 c4 d,4 df,4 af,4 f,4 gf,4 df4 d,4 df,4 af,4 f,4 gf,4 df4 bf,,4 a,,4 ef,4 ef,4 d,4 d,4 gf,4 g,4 d,4 df,4 c,4 df,4 c,4 f,4 c4 e,4 ef,4 bf,4 e,4 f,4 c4 e,4 ef,4 bf,4 c,4 b,,4 b,,4 bf,,4 a,,4 g,4 af,4 g,4 df,4 c,4 f,4 c4 gf,4 } } }
  \new DrumStaff { \drummode { hh4\p hh hh } \repeat unfold 2 { \drummode { cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 } } }
 >> \midi { } }
