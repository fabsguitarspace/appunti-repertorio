% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "All of You" subtitle = "Base, 108 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key ef \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" \raise #0.7 \fontsize #-3 \flat "5" "/" "D" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "D" "7" } } b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 108 s1 \repeat unfold 2 { s1*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <af,\6 f\4 cf'\3>1 <ef\5 g\4 d'\3>1 <f\5 cf'\4 ef'\3 af'\2>1 <bf,\6 af\4 d'\3>1 <af,\6 f\4 cf'\3>1 <ef\5 g\4 d'\3>1 <af,\6 gf\4 cf'\3>1 <df\5 f\4 cf'\3>1 <g,\6 f\4 bf\3>1 <gf,\6 fff\4 bff\3 dff'\2>1 <f,\6 ef\4 af\3>1 <bf,\6 af\4 d'\3>1 <ef\5 g\4 d'\3>2 <d\5 fs\4 c'\3>2 <g,\6 f\4 bf\3 df'\2>2 <c\5 e\4 bf\3>2 <f,\6 ef\4 af\3>1 <bf,\6 af\4 d'\3>1 <af,\6 f\4 cf'\3>1 <ef\5 g\4 d'\3>1 <f\5 cf'\4 ef'\3 af'\2>1 <bf,\6 af\4 d'\3>1 <af,\6 f\4 cf'\3>1 <ef\5 g\4 d'\3>1 <g,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <af,\6 g\4 c'\3>1 <a,\6 g\4 c'\3 ef'\2>2 <d\5 fs\4 c'\3>2 <g,\6 f\4 bf\3>2 <d\5 fs\4 c'\3>2 <c\5 e\4 bf\3>1 <f,\6 ef\4 af\3>2 <c\5 e\4 bf\3>2 <f,\6 ef\4 af\3>2 <bf,\6 af\4 d'\3>2 <ef\5 g\4 c'\3>1 <f\5 af\4 ef'\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { af,2 ef2 ef,2 bf,2 f,2 b,2 bf,,2 f,2 af,2 ef2 ef,2 bf,2 af,2 ef2 df,2 af,2 g,2 d2 gf,2 c2 f,2 c2 bf,,2 f,2 ef,2 d,2 df,2 c,2 f,2 c2 bf,,2 f,2 af,2 ef2 ef,2 bf,2 f,2 b,2 bf,,2 f,2 af,2 ef2 ef,2 bf,2 g,2 d2 c,2 g,2 af,2 ef2 a,,2 d,2 g,2 d,2 c,2 g,2 f,2 c,2 f,2 bf,,2 ef,2 bf,2 f,2 c2 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 } } }
 >> \midi { } }
