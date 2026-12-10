% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Black Orpheus (Manhã de Carnaval)" subtitle = "Base, 140 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key a \minor \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "G" "7" } } b'4 |
  b'4^\markup { \concat { "C" "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "G" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "6" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \break
  b'4^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "C" b'4^\markup { \concat { "D" "m7" } } b'4 b'4^\markup { \concat { "D" "m7" "/" "C" } } b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4^\markup { \concat { "A" "m7" "/" "G" } } b'4 |
  b'4^\markup { \concat { "F" "maj7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "E" "7" } } b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 140 s1 \repeat unfold 2 { s1*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <a,\6 g\4 c'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>1 <d\5 f\4 c'\3>2 <g,\6 f\4 b\3>2 <c\5 e\4 b\3>1 <cs\5 g\4 bf\3 e'\2>1 <d\5 f\4 c'\3>1 <g,\6 f\4 b\3>1 <c\5 e\4 a\3>1 <f,\6 e\4 a\3>1 <b,\5 f\4 a\3 d'\2>1 <e\5 gs\4 d'\3>1 <a,\6 g\4 c'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 <e\5 bf\4 d'\3 g'\2>1 <a,\6 g\4 cs'\3>1 <d\5 f\4 c'\3>1 <d\5 f\4 c'\3>1 <d\5 f\4 c'\3>2 <d\5 f\4 c'\3>2 <b,\5 f\4 a\3 d'\2>2 <e\5 gs\4 d'\3>2 <a,\6 g\4 c'\3>2 <a,\6 g\4 c'\3>2 <f\5 a\4 e'\3>1 <b,\6 a\4 d'\3 f'\2>1 <e\5 gs\4 d'\3>1 <a,\6 g\4 c'\3>1 <b,\6 a\4 d'\3 f'\2>2 <e\5 gs\4 d'\3>2 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { a,,4. e,8 e,4. b,,8 b,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. b,,8 b,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. d,8 d,4. g,8 g,4. c,8 c,4. g,,8 g,,4. df,8 df,4. g,,8 g,,4. d,8 d,4. a,,8 a,,4. g,8 g,4. d,8 d,4. c,8 c,4. g,,8 g,,4. f,8 f,4. c,8 c,4. b,,8 b,,4. f,8 f,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. e,8 e,4. b,,8 b,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. b,,8 b,,4. e,8 e,4. a,,8 a,,4. e,8 e,4. b,,8 b,,4. e,8 e,4. e,8 e,4. bf,,8 bf,,4. a,,8 a,,4. e,8 e,4. d,8 d,4. a,,8 a,,4. d,8 d,4. a,,8 a,,4. d,8 d,4. c,8 c,4. b,,8 b,,4. e,8 e,4. a,,8 a,,4. g,8 g,4. f,8 f,4. c,8 c,4. b,,8 b,,4. f,8 f,4. e,8 e,4. b,,8 b,,4. a,,8 a,,4. e,8 e,4. b,,8 b,,4. e,8 e,4. a,,8 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> <hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd> } } }
 >> \midi { } }
