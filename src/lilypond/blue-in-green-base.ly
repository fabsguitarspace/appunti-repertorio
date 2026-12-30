% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
% soundfont-overlay: sf/PracticeRhythm.sf2
\version "2.26.0"
\language "english"
\header { title = "Blue in Green" subtitle = "Base, 64 BPM, due chorus" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 120\mm ragged-right = ##f ragged-last-bottom = ##t }
\score {
 \new Staff \with { \remove "Clef_engraver" \override TimeSignature.stencil = ##f } \absolute {
  \key d \minor \time 4/4 \omit Accidental
  \improvisationOn \sectionLabel "Ciclo" b'4^\markup { \concat { "G" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } |
  b'4^\markup { \concat { "C" "m7" } } b'4 b'4^\markup { \concat { "F" "7" } } b'4 | \break
  b'4^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "maj7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "A" "7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "E" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } b'4 b'4 b'4 | \break
  b'4^\markup { \concat { "A" "m7" } } b'4 b'4 b'4 |
  b'4^\markup { \concat { "D" "m7" } } b'4 b'4 b'4 | \improvisationOff \bar "|."
 }
 \layout { indent = 0 system-count = #3
  \context { \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 } }
}
\score { <<
  \new Staff { \tempo 4 = 64 s1 \repeat unfold 2 { s1*10 } }
  \new Staff { \set Staff.midiInstrument = "acoustic grand" r1 \pp \repeat unfold 2 { \absolute { <g,\6 f\4 bf\3>1 <a,\6 g\4 cs'\3>1 <d\5 f\4 c'\3>2. <df\5 f\4 cf'\3>4 <c\5 ef\4 bf\3>2 <f,\6 ef\4 a\3>2 <bf,\6 a\4 d'\3>1 <a,\6 g\4 cs'\3>1 <d\5 f\4 c'\3>1 <e\5 bs\4 d'\3 gs'\2>1 <a\5 c'\4 g'\3>1 <d\6 c'\4 f'\3>1 } } }
  \new Staff { \set Staff.midiInstrument = "electric bass (finger)" r1 \mf \repeat unfold 2 { \absolute { g,2 d2 a,,2 e,2 d,2. df,4 c,2 f,2 bf,,2 f,2 a,,2 e,2 d,2 a,2 e,2 c2 a,,2 e,2 d,2 a,2 } } }
  \new DrumStaff { \drummode { hh4\p hh hh hh } \repeat unfold 2 { \drummode { cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 cymr4 <cymr hh>4 } } }
 >> \midi { } }
