% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "Satin Doll" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 396\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } <d\5 b\3 f'\2 a'\1>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <d\5 c'\3 f'\2 a'\1>1^\markup { \concat { "D" "m7" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" } } <e\5 cs'\3 g'\2 b'\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } <a\5 d'\4 fs'\3 c''\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <ef\6 cf'\4 gf'\3 bf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\6 cf'\4 f'\3 af'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } <b,\6 a\4 ds'\3 g'\2>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } r1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" } } <e\5 cs'\3 g'\2 b'\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } <a\5 d'\4 fs'\3 c''\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <ef\6 cf'\4 gf'\3 bf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\6 cf'\4 f'\3 af'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 b\4 e'\3 g'\2>1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "C" "maj7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" } } <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <bf\4 f'\3 g'\2 c''\1>1^\markup { \concat { "G" "m7" } } <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <f\5 e'\3 a'\2 c''\1>1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "F" "maj7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } <d\6 c'\4 fs'\3 a'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } <d\6 c'\4 fs'\3 a'\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <e\6 cs'\4 g'\3 bf'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <d\6 b\4 f'\3 a'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <d\6 c'\4 f'\3 a'\2>1^\markup { \concat { "D" "m7" } } <d\6 b\4 f'\3 g'\2>1^\markup { \concat { "G" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" } } <e\5 cs'\3 g'\2 b'\1>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta
  <e\5 d'\3 g'\2 b'\1>1^\markup { \concat { "E" "m7" } } <e\6 cs'\4 g'\3 a'\2>1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \break
  <c'\4 g'\3 a'\2 d''\1>1^\markup { \concat { "A" "m7" } } <a\5 d'\4 fs'\3 c''\2>1^\markup { \concat { "D" "7" } } \bar "|" \nuovaBattuta
  <ef\6 cf'\4 gf'\3 bf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\6 cf'\4 f'\3 af'\2>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 e'\3 g'\2>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  r1^\markup { \concat { "A" "7" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key c \major \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #8
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
