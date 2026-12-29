% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.
\version "2.26.0"
\language "english"
\header { title = "’Round Midnight" subtitle = "Chord melody: un voicing per cambio, nota del tema al canto" tagline = ##f }
\paper { page-breaking = #ly:one-page-breaking line-width = 160\mm paper-height = 564\mm ragged-right = ##f ragged-last-bottom = ##t }
nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) (if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))
cm = \absolute { \cadenzaOn \omit Staff.TimeSignature
  \sectionLabel "A" r1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 df'\3 gf'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" } } <ef\5 bf\4 df'\3 gf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <bff,\6 gf\4 c'\3 ef'\2>1^\markup { \concat { "C" "dim7" } } <ef\5 cf'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\5 cf'\3 f'\2 af'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\5 gf\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta \break
  <fs\4 b\3 d'\2 a'\1>1^\markup { \concat { "B" "m7" } } <e\4 b\3 d'\2 af'\1>1^\markup { \concat { "E" "7" } } <f\4 bf\3 df'\2 af'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\4 bf\3 df'\2 g'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 cf'\3 gf'\2 af'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df'\4 af'\3 cf''\2 f''\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 gf'\3 bf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\6 c'\4 gf'\3 bf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 a\4 ds'\3 f'\2>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 f\4 af\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" r1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <gf\4 df'\3 ef'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" } } <ef\5 bf\4 df'\3 gf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <bff,\6 gf\4 c'\3 ef'\2>1^\markup { \concat { "C" "dim7" } } <ef\5 cf'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\5 cf'\3 f'\2 af'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\5 gf\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta \break
  <fs\4 b\3 d'\2 a'\1>1^\markup { \concat { "B" "m7" } } <e\4 b\3 d'\2 af'\1>1^\markup { \concat { "E" "7" } } <f\4 bf\3 df'\2 af'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\4 bf\3 df'\2 g'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 cf'\3 gf'\2 af'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df'\4 af'\3 cf''\2 f''\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 gf'\3 bf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\6 c'\4 gf'\3 bf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 a\4 ds'\3 f'\2>1^\markup { \concat { "B" "7" } } <bf,\6 af\4 d'\3 ef'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <bf,\6 gf\4 c'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "B" <c\5 bf\3 ef'\2 gf'\1>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\5 a\3 ds'\2 f'\1>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta
  <bf,\5 f\4 af\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\4 bf\3 c'\2 gf'\1>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\5 a\3 ds'\2 f'\1>1^\markup { \concat { "B" "7" } } \bar "|" \nuovaBattuta \break
  <bf,\5 f\4 af\3 d'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <cf'\4 gf'\3 af'\2 df''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <f\5 ef'\3 af'\2 b'\1>1^\markup { \concat { "F" "m7" } } <f\5 d'\3 af'\2 b'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <c\6 a\4 ef'\3 f'\2>1^\markup { \concat { "F" "7" } } \bar "|" \nuovaBattuta \break
  <a\5 fs'\3 c''\2 ef''\1>1^\markup { \concat { "D" "7" } } <g\5 e'\3 bf'\2 df''\1>1^\markup { \concat { "C" "7" } } \bar "|" \nuovaBattuta
  <cf'\4 gf'\3 af'\2 df''\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <f\5 ef'\3 af'\2 b'\1>1^\markup { \concat { "F" "m7" } } <f\5 d'\3 af'\2 b'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  \section \sectionLabel "A" r1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\5 df'\3 gf'\2 bf'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" } } <ef\5 bf\4 df'\3 gf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" "/" "D" \raise #0.7 \fontsize #-3 \flat } } \bar "|" \nuovaBattuta
  <bff,\6 gf\4 c'\3 ef'\2>1^\markup { \concat { "C" "dim7" } } <ef\5 cf'\3 gf'\2 bf'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df\5 cf'\3 f'\2 af'\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <c\5 gf\4 bf\3 ef'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } \bar "|" \nuovaBattuta \break
  <fs\4 b\3 d'\2 a'\1>1^\markup { \concat { "B" "m7" } } <e\4 b\3 d'\2 af'\1>1^\markup { \concat { "E" "7" } } <f\4 bf\3 df'\2 af'\1>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\4 bf\3 df'\2 g'\1>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\5 cf'\3 gf'\2 af'\1>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "m7" } } <df'\4 af'\3 cf''\2 f''\1>1^\markup { \concat { "D" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <ef\6 df'\4 gf'\3 bf'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m7" } } <ef\6 c'\4 gf'\3 bf'\2>1^\markup { \concat { "A" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta \break
  <c\6 bf\4 ef'\3 gf'\2>1^\markup { \concat { "C" "m7" \raise #0.7 \fontsize #-3 \flat "5" } } <b,\6 a\4 ds'\3 f'\2>1^\markup { \concat { "B" "7" } } <bf,\6 af\4 d'\3 ef'\2>1^\markup { \concat { "B" \raise #0.7 \fontsize #-3 \flat "7" } } \bar "|" \nuovaBattuta
  <bf,\6 gf\4 c'\3 ef'\2>1^\markup { \concat { "E" \raise #0.7 \fontsize #-3 \flat "m6" } } \bar "|" \nuovaBattuta \bar "|." }
\score {
 \new StaffGroup <<
  \new Staff { \clef "treble_8" \key ef \minor \cm }
  \new TabStaff { \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \cm }
 >>
 \layout { indent = 0 system-count = #12
  \context { \Voice \override TextScript.staff-padding = #2 }
  \context { \Score \omit StringNumber } }
}
