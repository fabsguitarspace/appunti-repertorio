% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Cherokee (Indian Love Song)" subtitle = "Base, 200 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 348\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key bf \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4^\markup { \concat { "D" "m7" } } b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4^\markup { \concat { "D" "m7" } } b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "maj7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "6" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "maj7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 |
  b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4^\markup { \concat { "D" "m7" } } b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4^\markup { \concat { "F" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #16
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 200 s1 \repeat unfold 2 { s1*64 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <bf,\6 a\4 d'\3>1 <bf,\6 a\4 d'\3>2 <f\5 cs'\4 ef'\3 a'\2>2 <f\5 af\4 ef'\3>1 <bf,\6 af\4 d'\3>1 <ef\5 g\4 d'\3>1 <ef\5 g\4 d'\3>1 <af,\6 gf\4 c'\3>1 <af,\6 gf\4 c'\3>1 <bf,\6 g\4 d'\3>1 <bf,\6 g\4 d'\3>2 <d\5 f\4 c'\3>2 <c\5 e\4 bf\3>1 <c\5 e\4 bf\3>1 <c\5 ef\4 bf\3>1 <d\5 af\4 c'\3 f'\2>2 <g,\6 f\4 b\3>2 <c\5 ef\4 bf\3>1 <f,\6 ef\4 a\3 cs'\2>1 <bf,\6 a\4 d'\3>1 <bf,\6 a\4 d'\3>2 <f\5 cs'\4 ef'\3 a'\2>2 <f\5 af\4 ef'\3>1 <bf,\6 af\4 d'\3>1 <ef\5 g\4 d'\3>1 <ef\5 g\4 d'\3>1 <af,\6 gf\4 c'\3>1 <af,\6 gf\4 c'\3>1 <bf,\6 g\4 d'\3>1 <bf,\6 g\4 d'\3>2 <d\5 f\4 c'\3>2 <c\5 e\4 bf\3>1 <c\5 e\4 bf\3>1 <c\5 ef\4 bf\3>1 <f,\6 ef\4 a\3>1 <bf,\6 g\4 d'\3>1 <bf,\6 g\4 d'\3>1 <cs\5 e\4 b\3>1 <fs,\6 e\4 as\3>1 <b,\5 ds\4 as\3>1 <b,\5 ds\4 as\3>1 <b,\6 a\4 d'\3>1 <e\5 gs\4 d'\3>1 <a,\6 gs\4 cs'\3>1 <a,\6 fs\4 cs'\3>1 <a,\6 g\4 c'\3>1 <d\5 fs\4 c'\3>1 <g,\6 fs\4 b\3>1 <g,\6 fs\4 b\3>1 <g,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <c\5 ef\4 bf\3>1 <f,\6 ef\4 a\3 cs'\2>1 <bf,\6 a\4 d'\3>1 <bf,\6 a\4 d'\3>2 <f\5 cs'\4 ef'\3 a'\2>2 <f\5 af\4 ef'\3>1 <bf,\6 af\4 d'\3>1 <ef\5 g\4 d'\3>1 <ef\5 g\4 d'\3>1 <af,\6 gf\4 c'\3>1 <af,\6 gf\4 c'\3>1 <bf,\6 g\4 d'\3>1 <bf,\6 g\4 d'\3>2 <d\5 f\4 c'\3>2 <c\5 e\4 bf\3>1 <c\5 e\4 bf\3>1 <c\5 ef\4 bf\3>1 <f,\6 ef\4 a\3>1 <bf,\6 g\4 d'\3>1 <c\6 bf\4 ef'\3>2 <f\5 cs'\4 ef'\3 a'\2>2 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { bf,,4 d,4 f,4 b,,4 bf,,4 e,4 f,4 gf,4 f,4 af,4 c4 b,,4 bf,,4 d,4 f,4 d,4 ef,4 g,4 bf,4 e,4 ef,4 g,4 bf,4 g,4 af,4 c4 ef4 a,4 af,4 c4 ef4 b,,4 bf,,4 d,4 f,4 b,,4 bf,,4 df,4 d,4 df,4 c,4 e,4 g,4 df,4 c,4 e,4 g,4 df,4 c,4 ef,4 g,4 df,4 d,4 gf,4 g,4 df,4 c,4 ef,4 g,4 e,4 f,4 a,4 df4 b,,4 bf,,4 d,4 f,4 b,,4 bf,,4 e,4 f,4 gf,4 f,4 af,4 c4 b,,4 bf,,4 d,4 f,4 d,4 ef,4 g,4 bf,4 e,4 ef,4 g,4 bf,4 g,4 af,4 c4 ef4 a,4 af,4 c4 ef4 b,,4 bf,,4 d,4 f,4 b,,4 bf,,4 df,4 d,4 df,4 c,4 e,4 g,4 df,4 c,4 e,4 g,4 df,4 c,4 ef,4 g,4 e,4 f,4 a,4 c4 b,,4 bf,,4 d,4 f,4 b,,4 bf,,4 d,4 f,4 c,4 df,4 e,4 af,4 f,4 gf,4 bf,4 df4 c,4 b,,4 ef,4 gf,4 c,4 b,,4 ef,4 gf,4 c,4 b,,4 d,4 gf,4 ef,4 e,4 af,4 b,4 bf,,4 a,,4 df,4 e,4 bf,,4 a,,4 df,4 e,4 bf,,4 a,,4 c,4 e,4 df,4 d,4 gf,4 a,4 gf,4 g,4 b,4 d4 af,4 g,4 b,4 d4 af,4 g,4 bf,4 d4 df,4 c,4 e,4 g,4 df,4 c,4 ef,4 g,4 e,4 f,4 a,4 df4 b,,4 bf,,4 d,4 f,4 b,,4 bf,,4 e,4 f,4 gf,4 f,4 af,4 c4 b,,4 bf,,4 d,4 f,4 d,4 ef,4 g,4 bf,4 e,4 ef,4 g,4 bf,4 g,4 af,4 c4 ef4 a,4 af,4 c4 ef4 b,,4 bf,,4 d,4 f,4 b,,4 bf,,4 df,4 d,4 df,4 c,4 e,4 g,4 df,4 c,4 e,4 g,4 df,4 c,4 ef,4 g,4 e,4 f,4 a,4 c4 b,,4 bf,,4 d,4 f,4 b,,4 c,4 e,4 f,4 b,,4 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } } } }
 >> \midi { } }
