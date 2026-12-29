% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Corcovado (Quiet Nights of Quiet Stars)" subtitle = "Base, 132 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 222\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key c \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "dim7" } } b'4 b'4^\markup { \concat { "F" "maj7" } } b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" "/" "A" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "dim7" } } b'4 b'4^\markup { \concat { "F" "maj7" } } b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "F" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 132 s1 \repeat unfold 2 { s1*36 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <d\5 fs\4 c'\3>1 <d\5 fs\4 c'\3>1 <af,\6 gff\4 cf'\3 eff'\2>1 <af,\6 gff\4 cf'\3 eff'\2>1 <g,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <f\5 cf'\4 eff'\3 af'\2>2 <f\5 a\4 e'\3>2 <f\5 a\4 e'\3>1 <f\5 af\4 ef'\3>1 <bf,\6 af\4 d'\3>1 <e\5 g\4 d'\3>1 <a,\6 g\4 cs'\3 es'\2>1 <d\5 fs\4 c'\3>1 <d\5 fs\4 c'\3>1 <d\5 f\4 c'\3>1 <af,\6 gff\4 cf'\3 eff'\2>1 <d\5 fs\4 c'\3>1 <d\5 fs\4 c'\3>1 <af,\6 gff\4 cf'\3 eff'\2>1 <af,\6 gff\4 cf'\3 eff'\2>1 <g,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <f\5 cf'\4 eff'\3 af'\2>2 <f\5 a\4 e'\3>2 <f\5 a\4 e'\3>1 <f\5 af\4 ef'\3>1 <bf,\6 af\4 d'\3>1 <e\5 g\4 d'\3>1 <a,\6 g\4 c'\3>1 <d\5 f\4 c'\3>1 <g,\6 f\4 b\3>1 <e\5 g\4 d'\3>1 <a,\6 g\4 cs'\3 es'\2>1 <d\5 f\4 c'\3>1 <g,\6 f\4 b\3>1 <c\5 e\4 a\3>1 <a,\6 g\4 cs'\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { a,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. af,8 af,4. d,8 d,4. af,8 af,4. d,8 d,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. f,8 f,4. f,8 f,4. f,8 f,4. c,8 c,4. f,8 f,4. c,8 c,4. bf,,8 bf,,4. f,8 f,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. f,8 f,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. af,8 af,4. d,8 d,4. a,,8 a,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. af,8 af,4. d,8 d,4. af,8 af,4. d,8 d,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. f,8 f,4. f,8 f,4. f,8 f,4. c,8 c,4. f,8 f,4. c,8 c,4. bf,,8 bf,,4. f,8 f,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. f,8 f,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. a,,8 a,,4. e,8 e,4. a,,8 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> } } }
 >> \midi { } }
