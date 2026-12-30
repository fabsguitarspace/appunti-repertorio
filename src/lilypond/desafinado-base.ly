% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Desafinado" subtitle = "Base, 136 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 366\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key f \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A1" b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A2" b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  b'4^\markup { \concat { "A" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "A" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "C" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 |
  b'4^\markup { \concat { "F" "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #17
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 136 s1 \repeat unfold 2 { s1*68 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <f\5 a\4 e'\3>1 <f\5 a\4 e'\3>1 <g\5 b\4 f'\3>1 <g\5 b\4 f'\3>1 <g\5 bf\4 f'\3>1 <c\6 bf\4 e'\3>1 <a,\6 g\4 c'\3 ef'\2>1 <d\5 fs\4 c'\3>1 <g,\6 f\4 bf\3>1 <a,\6 g\4 cs'\3>1 <d\5 fs\4 c'\3>1 <d\5 fs\4 c'\3>1 <g,\6 f\4 b\3>1 <g,\6 f\4 b\3>1 <gf,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <f,\6 e\4 a\3>1 <f,\6 e\4 a\3>1 <g,\6 f\4 b\3>1 <g,\6 f\4 b\3>1 <g,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <a,\6 g\4 c'\3 ef'\2>1 <d\5 fs\4 c'\3>1 <g,\6 f\4 bf\3>1 <bf,\6 g\4 df'\3>1 <f\5 a\4 e'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 gs\4 cs'\3>1 <bf,\6 aff\4 df'\3 ff'\2>1 <b,\6 a\4 d'\3>1 <e\5 gs\4 d'\3>1 <a,\6 gs\4 cs'\3>1 <bf,\6 aff\4 df'\3 ff'\2>1 <b,\6 a\4 d'\3>1 <e\5 gs\4 d'\3>1 <a,\6 gs\4 cs'\3>1 <fs\5 a\4 e'\3>1 <b,\6 a\4 d'\3>1 <e\5 gs\4 d'\3>1 <c\6 b\4 e'\3>1 <cs\6 bf\4 e'\3 g'\2>1 <d\6 c'\4 f'\3>1 <g\5 b\4 f'\3>1 <g\5 bf\4 f'\3>1 <ef\6 c'\4 gf'\3>1 <g\5 b\4 f'\3>1 <c\6 bf\4 e'\3>1 <f\5 a\4 e'\3>1 <f\5 a\4 e'\3>1 <g\5 b\4 f'\3>1 <g\5 b\4 f'\3>1 <g\5 bf\4 f'\3>1 <c\6 bf\4 e'\3>1 <a,\6 g\4 c'\3 ef'\2>1 <d\5 fs\4 c'\3>1 <g,\6 f\4 bf\3>1 <bf,\6 g\4 df'\3>1 <f\5 a\4 e'\3>1 <d\6 c'\4 f'\3>1 <g\5 b\4 f'\3>1 <g\5 b\4 f'\3>1 <bf\5 df'\4 af'\3>1 <ef\6 df'\4 g'\3>1 <g\5 b\4 f'\3>1 <g\5 bf\4 f'\3>2 <c\6 bf\4 e'\3>2 <f\5 a\4 d'\3>1 <c\6 bf\4 e'\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { f,4. c,8 c,4. f,8 f,4. c,8 c,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. a,,8 a,,4. ef,8 ef,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. a,,8 a,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. gf,8 gf,4. df,8 df,4. c,8 c,4. g,,8 g,,4. f,8 f,4. c,8 c,4. f,8 f,4. c,8 c,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. a,,8 a,,4. ef,8 ef,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. bf,,8 bf,,4. f,8 f,4. f,8 f,4. c,8 c,4. b,,8 b,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. bf,,8 bf,,4. e,8 e,4. b,,8 b,,4. gf,8 gf,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. e,8 e,4. bf,,8 bf,,4. e,8 e,4. b,,8 b,,4. gf,8 gf,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. e,8 e,4. gf,8 gf,4. df,8 df,4. b,,8 b,,4. gf,8 gf,4. e,8 e,4. b,,8 b,,4. c,8 c,4. g,,8 g,,4. df,8 df,4. g,,8 g,,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. ef,8 ef,4. bf,,8 bf,,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. f,8 f,4. c,8 c,4. f,8 f,4. c,8 c,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. a,,8 a,,4. ef,8 ef,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. bf,,8 bf,,4. f,8 f,4. f,8 f,4. c,8 c,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. bf,,8 bf,,4. f,8 f,4. ef,8 ef,4. bf,,8 bf,,4. g,8 g,4. d,8 d,4. g,8 g,4. c,8 c,4. f,8 f,4. c,8 c,4. c,8 c,4. g,,8 g,,4. f,8 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> } } }
 >> \midi { } }
