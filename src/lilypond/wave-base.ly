% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Wave" subtitle = "Base, 140 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 258\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key d \major \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "F" "m7" "/" "B" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" "/" "A" \raise #0.7 \fontsize #-3 \flat } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "D" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "dim7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "G" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "m6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" \raise #0.7 \fontsize #-3 \sharp "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4^\markup { \concat { "A" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #11
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 140 s1 \repeat unfold 2 { s1*44 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <d\5 fs\4 cs'\3>1 <bf,\6 aff\4 df'\3 ff'\2>1 <d\5 f\4 c'\3>1 <d\5 fs\4 c'\3>1 <g,\6 fs\4 b\3>1 <g,\6 e\4 bf\3>1 <fs,\6 e\4 as\3>1 <b,\5 ds\4 a\3>1 <e\5 gs\4 d'\3>1 <bf,\6 af\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <d\5 fs\4 cs'\3>1 <bf,\6 aff\4 df'\3 ff'\2>1 <d\5 f\4 c'\3>1 <d\5 fs\4 c'\3>1 <g,\6 fs\4 b\3>1 <g,\6 e\4 bf\3>1 <fs,\6 e\4 as\3>1 <b,\5 ds\4 a\3>1 <e\5 gs\4 d'\3>1 <bf,\6 af\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <g,\6 f\4 bf\3>1 <c\5 e\4 bf\3>1 <a,\6 g\4 c'\3>1 <a,\6 g\4 c'\3>1 <f\5 af\4 ef'\3>1 <bf,\6 af\4 d'\3>1 <g\5 bf\4 f'\3>1 <a\5 cs'\4 g'\3>1 <d\6 cs'\4 fs'\3>1 <bf,\6 aff\4 df'\3 ff'\2>1 <d\5 f\4 c'\3>1 <d\5 fs\4 c'\3>1 <g,\6 fs\4 b\3>1 <g,\6 e\4 bf\3>1 <fs,\6 e\4 as\3>1 <b,\5 ds\4 a\3>1 <e\5 gs\4 d'\3>1 <bf,\6 af\4 d'\3>2 <a,\6 g\4 cs'\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { d,4. a,,8 a,,4. bf,,8 bf,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. gf,8 gf,4. df,8 df,4. b,,8 b,,4. gf,8 gf,4. e,8 e,4. b,,8 b,,4. bf,,8 bf,,4. a,,8 a,,4. d,8 d,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. a,,8 a,,4. bf,,8 bf,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. gf,8 gf,4. df,8 df,4. b,,8 b,,4. gf,8 gf,4. e,8 e,4. b,,8 b,,4. bf,,8 bf,,4. a,,8 a,,4. d,8 d,4. g,8 g,4. d,8 d,4. g,8 g,4. g,8 g,4. d,8 d,4. bf,,8 bf,,4. f,8 f,4. a,,8 a,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. bf,,8 bf,,4. f,8 f,4. af,8 af,4. ef,8 ef,4. g,8 g,4. d,8 d,4. a,,8 a,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. bf,,8 bf,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 d,4. gf,8 gf,4. df,8 df,4. b,,8 b,,4. gf,8 gf,4. e,8 e,4. b,,8 b,,4. bf,,8 bf,,4. a,,8 a,,4. d,8 d,4. g,8 g,4. d,8 d,4. g,8 g,4. d,8 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> } } }
 >> \midi { } }
