% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Black Orpheus (Manhã de Carnaval)" subtitle = "Accompagnamento con shell" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
comp = \absolute { \time 4/4
  \sectionLabel "A" <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <b,\6 a\4 d'\3 f'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } |
  <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <b,\6 a\4 d'\3 f'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } | \break
  <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" } } <g,\6 f\4 b\3>2^\markup { \concat { "G" "7" } } |
  <c\5 e\4 b\3>1^\markup { \concat { "C" "maj7" } } |
  <cs\5 g\4 bf\3 e'\2>1^\markup { \concat { "C" \raise #0.7 \fontsize #-3 \sharp "dim7" } } | \break
  \section \sectionLabel "B" <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <g,\6 f\4 b\3>1^\markup { \concat { "G" "7" } } |
  <c\5 e\4 a\3>1^\markup { \concat { "C" "6" } } |
  <f,\6 e\4 a\3>1^\markup { \concat { "F" "maj7" } } | \break
  <b,\5 f\4 a\3 d'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  <e\5 gs\4 d'\3>1^\markup { \concat { "E" "7" } } |
  <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <b,\6 a\4 d'\3 f'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } | \break
  \section \sectionLabel "A" <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <b,\6 a\4 d'\3 f'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } |
  <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <b,\6 a\4 d'\3 f'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } | \break
  <e\5 bf\4 d'\3 g'\2>1^\markup { \concat { "E" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  <a,\6 g\4 cs'\3>1^\markup { \concat { "A" "7" } } |
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } |
  <d\5 f\4 c'\3>1^\markup { \concat { "D" "m7" } } | \break
  \section \sectionLabel "C" <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" } } <d\5 f\4 c'\3>2^\markup { \concat { "D" "m7" "/" "C" } } |
  <b,\5 f\4 a\3 d'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } |
  <a,\6 g\4 c'\3>2^\markup { \concat { "A" "m7" } } <a,\6 g\4 c'\3>2^\markup { \concat { "A" "m7" "/" "G" } } |
  <f\5 a\4 e'\3>1^\markup { \concat { "F" "maj7" } } | \break
  <b,\6 a\4 d'\3 f'\2>1^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } |
  <e\5 gs\4 d'\3>1^\markup { \concat { "E" "7" } } |
  <a,\6 g\4 c'\3>1^\markup { \concat { "A" "m7" } } |
  <b,\6 a\4 d'\3 f'\2>2^\markup { \concat { "B" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <e\5 gs\4 d'\3>2^\markup { \concat { "E" "7" } } | \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key a \minor \comp }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \comp }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
\score { \new Staff { \set Staff.midiInstrument = "acoustic grand" \tempo 4 = 70 c'''4\p c''' c''' c''' \mf \comp } \midi { } }
