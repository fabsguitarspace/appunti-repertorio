% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Corcovado (Quiet Nights of Quiet Stars)" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 438\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <a,\6 fs\4 c'\3 e'\2>1^\markup { \concat { "D" "7" "/" "A" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 c'\3 e'\2>1^\markup { \concat { "D" "7" "/" "A" } } \bar "|" \nuovaBattuta
  <eff\5 gff\4 cf'\3 e'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <eff\5 gff\4 cf'\3 e'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta \break
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 bf\3 d'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <eff\5 af\4 cf'\3 e'\2>1^\markup { \concat { "F" "dim7" } } <f,\6 e\4 a\3 d'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <f,\6 e\4 a\3 d'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <c\5 af\3 ef'\2 g'\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\5 af\3 d'\2 g'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <b,\6 g\4 d'\3 f'\2>1^\markup { \concat { "E" "m7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 cs'\3 f'\2>1^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta \break
  <a,\6 fs\4 c'\3 e'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 c'\3 e'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\5 a\4 c'\3 f'\2>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <cf\6 af\4 eff'\3 f'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <a,\6 fs\4 c'\3 e'\2>1^\markup { \concat { "D" "7" "/" "A" } } \bar "|" \nuovaBattuta
  <a,\6 fs\4 c'\3 e'\2>1^\markup { \concat { "D" "7" "/" "A" } } \bar "|" \nuovaBattuta
  <eff\5 gff\4 cf'\3 e'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta
  <eff\5 gff\4 cf'\3 e'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "dim7" } } \bar "|" \nuovaBattuta \break
  <g,\6 f\4 bf\3 d'\2>1^\markup { \concat { "G" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 bf\3 d'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <eff\5 af\4 cf'\3 e'\2>1^\markup { \concat { "F" "dim7" } } <f,\6 e\4 a\3 d'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  <f,\6 e\4 a\3 d'\2>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "C" <af\4 ef'\3 f'\2 c''\1>1^\markup { \concat { "F" "m7" } } \bar "|" \nuovaBattuta
  <bf,\6 af\4 d'\3 e'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <g\4 d'\3 e'\2 b'\1>1^\markup { \concat { "E" "m7" } } \bar "|" \nuovaBattuta
  <a,\6 g\4 c'\3 d'\2>1^\markup { \concat { "A" "m7" } } \bar "|" \nuovaBattuta \break
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 c'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <e\4 b\3 d'\2 g'\1>1^\markup { \concat { "E" "m7" } } \bar "|" \nuovaBattuta
  <es\4 a\3 cs'\2 g'\1>1^\markup { \concat { "A" "7" \raise #0.7 \fontsize #-3 \sharp "5" } } \bar "|" \nuovaBattuta \break
  <f\4 c'\3 d'\2 a'\1>1^\markup { \concat { "D" "m7" } } \bar "|" \nuovaBattuta
  <g,\6 f\4 b\3 c'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <g,\6 e\4 a\3 c'\2>1^\markup { \concat { "C" "6" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #9
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
