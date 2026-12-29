% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Corcovado (Quiet Nights of Quiet Stars)" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 438\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "A" <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" "/" "A" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" "/" "A" } } |
  <af,\6 gff\4 cf'\3 eff'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } |
  <af,\6 gff\4 cf'\3 eff'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } | \break
  <g,\6 f\4 bf\3>1^\markup { \concat { "G" "m7" } } |
  <c\5 e\4 bf\3>1^\markup { \concat { "C" "7" } } |
  <f\5 cf'\4 eff'\3 af'\2>2^\markup { \concat { "F" "dim7" } } <f\5 a\4 e'\3>2^\markup { \concat { "F" "maj7" } } |
  <f\5 a\4 e'\3>1^\markup { \concat { "F" "maj7" } } | \break
  \section \sectionLabel "B" <f\5 af\4 ef'\3>1^\markup { \concat { "F" "m7" } } |
  <bf,\6 af\4 d'\3>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <e\5 g\4 d'\3>1^\markup { \concat { "E" "m7" } } |
  <a,\6 g\4 cs'\3 es'\2>1^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" } } |
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <af,\6 gff\4 cf'\3 eff'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } | \break
  \section \sectionLabel "A" <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" "/" "A" } } |
  <d\5 fs\4 c'\3>1^\markup { \concat { "D" "7" "/" "A" } } |
  <af,\6 gff\4 cf'\3 eff'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } |
  <af,\6 gff\4 cf'\3 eff'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } | \break
  <g,\6 f\4 bf\3>1^\markup { \concat { "G" "m7" } } |
  <c\5 e\4 bf\3>1^\markup { \concat { "C" "7" } } |
  <f\5 cf'\4 eff'\3 af'\2>2^\markup { \concat { "F" "dim7" } } <f\5 a\4 e'\3>2^\markup { \concat { "F" "maj7" } } |
  <f\5 a\4 e'\3>1^\markup { \concat { "F" "maj7" } } | \break
  \section \sectionLabel "C" <f\5 af\4 ef'\3>1^\markup { \concat { "F" "m7" } } |
  <bf,\6 af\4 d'\3>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } |
  <e\5 g\4 d'\3>1^\markup { \concat { "E" "m7" } } |
  <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } | \break
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } |
  <e\5 g\4 d'\3>1^\markup { \concat { "E" "m7" } } |
  <a,\6 g\4 cs'\3 es'\2>1^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } | \break
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <a,\6 g\4 cs'\3>1^\markup { \concat { "A" "7" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 72 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
