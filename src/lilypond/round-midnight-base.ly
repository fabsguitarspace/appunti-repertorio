% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "’Round Midnight" subtitle = "Base, 72 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 204\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key ef \minor \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "A" b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "C" "dim7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4^\markup { \concat { "E" "7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "B" "7" } } b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "C" "dim7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4^\markup { \concat { "E" "7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4^\markup { \concat { "B" "7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 | \break
  \section \sectionLabel "B" b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "B" "7" } } b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "B" "7" } } b'4 |
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "F" "m7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4^\markup { \concat { "F" "7" } } b'4 |
  b'4^\markup { \concat { "D" "7" } } b'4 b'4^\markup { \concat { "C" "7" } } b'4 |
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "F" "m7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  \section \sectionLabel "A" b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" \raise #0.7 \fontsize #-3 \flat } } b'4 |
  b'4^\markup { \concat { "C" "dim7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "B" "m7" } } b'4^\markup { \concat { "E" "7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } | \break
  b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } b'4 b'4^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } b'4^\markup { \concat { "B" "7" } } b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } b'4 |
  b'4^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m6" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 72 s1 \repeat unfold 2 { s1*32 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <ef\5 gf\4 df'\3>4 <ef\5 gf\4 df'\3>4 <ef\5 gf\4 df'\3>2 <c\5 gf\4 bff\3 ef'\2>2 <af,\6 gf\4 cf'\3>4 <df\5 f\4 cf'\3>4 <c\5 gf\4 bf\3 ef'\2>1 <b,\6 a\4 d'\3>4 <e\5 gs\4 d'\3>4 <bf,\6 af\4 df'\3>4 <ef\5 g\4 df'\3>4 <af,\6 gf\4 cf'\3>2 <df\5 f\4 cf'\3>2 <ef\5 gf\4 df'\3>2 <af,\6 gf\4 c'\3>2 <c\5 gf\4 bf\3 ef'\2>2 <b,\5 ds\4 a\3>2 <bf,\6 af\4 d'\3>1 <ef\5 gf\4 df'\3>4 <ef\5 gf\4 df'\3>4 <ef\5 gf\4 df'\3>2 <c\5 gf\4 bff\3 ef'\2>2 <af,\6 gf\4 cf'\3>4 <df\5 f\4 cf'\3>4 <c\5 gf\4 bf\3 ef'\2>1 <b,\6 a\4 d'\3>4 <e\5 gs\4 d'\3>4 <bf,\6 af\4 df'\3>4 <ef\5 g\4 df'\3>4 <af,\6 gf\4 cf'\3>2 <df\5 f\4 cf'\3>2 <ef\5 gf\4 df'\3>2 <af,\6 gf\4 c'\3>2 <c\5 gf\4 bf\3 ef'\2>4 <b,\5 ds\4 a\3>4 <bf,\6 af\4 d'\3>2 <ef\5 gf\4 c'\3>1 <c\5 gf\4 bf\3 ef'\2>2 <b,\5 ds\4 a\3>2 <bf,\6 af\4 d'\3>1 <c\6 bf\4 ef'\3 gf'\2>2 <b,\6 a\4 ds'\3>2 <bf,\6 af\4 d'\3>1 <af,\6 gf\4 cf'\3>2 <f,\6 ef\4 af\3>4 <bf,\6 af\4 d'\3>4 <c\6 bf\4 ef'\3 gf'\2>2 <f\5 a\4 ef'\3>2 <d\6 c'\4 fs'\3>2 <c\6 bf\4 e'\3>2 <af\5 cf'\4 gf'\3>2 <f\6 ef'\4 af'\3>4 <bf\5 d'\4 af'\3>4 <ef\6 df'\4 gf'\3>4 <ef\6 df'\4 gf'\3>4 <ef\6 df'\4 gf'\3>2 <c\6 bff\4 ef'\3 gf'\2>2 <af\5 cf'\4 gf'\3>4 <df\6 cf'\4 f'\3>4 <c\6 bf\4 ef'\3 gf'\2>1 <b,\6 a\4 d'\3>4 <e\5 gs\4 d'\3>4 <bf,\6 af\4 df'\3>4 <ef\5 g\4 df'\3>4 <af,\6 gf\4 cf'\3>2 <df\5 f\4 cf'\3>2 <ef\5 gf\4 df'\3>2 <af,\6 gf\4 c'\3>2 <c\5 gf\4 bf\3 ef'\2>4 <b,\5 ds\4 a\3>4 <bf,\6 af\4 d'\3>2 <ef\5 gf\4 c'\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { ef,4 d,4 df,2 c,2 af,4 df,4 c,2 gf,2 b,,4 e,4 bf,,4 ef,4 af,2 df,2 ef,2 af,2 c,2 b,,2 bf,,2 f,2 ef,4 d,4 df,2 c,2 af,4 df,4 c,2 gf,2 b,,4 e,4 bf,,4 ef,4 af,2 df,2 ef,2 af,2 c,4 b,,4 bf,,2 ef,2 bf,2 c,2 b,,2 bf,,2 f,2 c,2 b,,2 bf,,2 f,2 af,2 f,4 bf,,4 c,2 f,2 d,2 c,2 af,2 f,4 bf,,4 ef,4 d,4 df,2 c,2 af,4 df,4 c,2 gf,2 b,,4 e,4 bf,,4 ef,4 af,2 df,2 ef,2 af,2 c,4 b,,4 bf,,2 ef,2 bf,2 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 } } }
 >> \midi { } }
