%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\language "english"

\include "global-variables.ily"

%%% Positions and shapes %%%

slurShapeA = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.3) (0 . 0.3))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0 . 0.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0 . 0.5) (0 . 0) (0 . 0) (0 . 0.5)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . -1) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeF = \shape #'((0 . 2) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((1.5 . 2) (1.5 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0.1) (0 . 0.1) (-0.2 . 0.2))
                        ((0.25 . 0.75) (0.25 . 0.75) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((-0.5 . -3) (0 . 2) (0 . -1) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . -1) (0 . 0) (0 . 1.5) (0 . -1.5)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 1) (0 . 1.5) (0 . 0.25)) \etc
slurShapeL = \shape #'(
                        ((1 . 0) (0.5 . 0) (0.5 . 0.5) (0.5 . 0.5))
                        ((0 . -0.5) (0 . 0) (0 . 1) (0 . 1))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . -0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1.5))
                      ) \etc
slurShapeN = \shape #'((0 . 3) (0 . 2) (0 . 13) (0 . 2)) \etc
slurShapeO = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeP = \shape #'((0 . 0) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeQ = \shape #'((0 . -1) (0 . 0) (0 . 0.5) (0 . -1)) \etc
slurShapeR = \shape #'((0 . 0) (0 . 0) (2 . 8.5) (10 . 2.5)) \etc
slurShapeS = \shape #'((0 . 0) (0 . 0) (-0.2 . 0) (-0.2 . 0.2)) \etc
slurShapeT = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0 . 0) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeU = \shape #'((0 . 0) (0 . 0) (8 . 0) (8 . -6)) \etc

tieShapeA = \shape #'((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0)) \etc
tieShapeB = \shape #'((0 . 0) (0 . 0.2) (0.5 . 0.2) (0.5 . 0)) \etc
tieShapeC = \shape #'((-0.8 . 0) (-0.8 . 0) (-0.8 . 0) (-0.8 . 0)) \etc
tieShapeD = \shape #'((0 . 0.5) (0 . 0.5) (0 . 0.6) (0 . 0.5)) \etc

beamPositionsA = \once \override Beam.positions = #'(-6 . -6.5)
beamPositionsB = \once \override Beam.positions = #'(-5.5 . -6)
beamPositionsC = \once \override Beam.positions = #'(-6 . -6.5)
beamPositionsD = \once \override Beam.positions = #'(-5.5 . -6)

moveNoteA = \once \override NoteColumn.force-hshift = #-0.5
moveNoteB = \once \override NoteColumn.force-hshift = #0

rotateHairpinA = \once \override Hairpin.rotation = #'(-6 2 0)
rotateHairpinB = \once \override Hairpin.rotation = #'(-6 2 0)

positioningDone = \once \override TieColumn.positioning-done = ##t

%%% Music %%%

global = {
  \time 3/4
  \key a \major
}

rightHandUpper = \relative {
  \voiceOne 
  \partial 4 cs''8( b) |
  <fs d'>2 cs'8( b) |
  a'2\arpeggio a,8.-\slurShapeA \(( b16) |
  b8.( e16) e4 d |
  <cs, a'>4 <b gs'>4\) cs'8( b) |
  <a d>2 cs8( b) |
  a'2 cs,8.-\slurShapeB \(( ds16) |
  ds8.( e16) e4 <a,, ds fs> |
  <a ds a'>4 <gs e' gs>4\) cs'8( b) |
  
  \barNumberCheck 9
  <fs d'>2 cs'8( b) |
  a'2\arpeggio <fs, a>8.-\slurShapeC \(( <f b>16) |
  q8.( <e e'>16) q4 <fs d'>\) |
  <cs a'>4( <b gs'>) cs'8( b) |
  <a d>2 cs8( b) |
  \oneVoice <a b fs' a>2 \voiceOne <gs cs>8.-\slurShapeD \(( <fs b ds>16) |
  q8.( <e bs' e>16) <e e'>4 <a, ds>8( a')\) |
  <a, ds a'>4( <gs e' gs>) \after 8. \! e'4(^\< |
  
  \barNumberCheck 17
  fs4^\> e)\! \after 8. \! e4(^\< |
  fs4^\> e)\! 
  << 
    { e-\slurShapeE ( | b'4  } 
    \new Voice { \hideNoteHead e,4^~ | \hideNoteHead e } 
  >>
  a^\< gs~\! |
  <gs b>4^\> e)\! \after 8. \! a4(^\< |
  b4^\> a)\! a( |
  c4 a) \oneVoice <c, fs! a>( |
  fs'! c4. a8 |
  gs2 fs8 e) |
  
  \barNumberCheck 25
  \voiceOne gs2(^\legato a4 |
  as2 gs8 fs |
  b2^\cresc bs4 |
  cs2^\< b!8 a~ |
  <a d>4. cs4 b8) |
  \oneVoice <fs a'>2\arpeggio^\f <a, e' a>4 |
  \voiceOne gs'4( fs) e8( d |
  cs4 b) a' |
  
  \barNumberCheck 33
  g4( f) e8(^\calando d |
  c4 b) \osp #'(0 . -0.5) gs''!8( a |
  <d, fs!>2) \osp #'(0 . -1.5) gs8( a |
  b,2) b8.( cs16) |
  cs8.( d!16) d8( cs d gs,) |
  <d gs>4( <cs a'>) a'(^\<^\crescAnimato |
  b4^\> a)\! a(^\< |
  b4^\> a)\! a( |
  
  \barNumberCheck 41
  d4->) cs4.( b8) |
  gs4( a) a( |
  b4 a) a( |
  b4 a) \oneVoice <d, fs a>( |
  fs'4->) d4.(^\rit b8 |
  \voiceOne gs4 a) <gs, e'>4->~^\piuLento |
  e'2 <gs, e'>4->~ |
  e'2 \oneVoice cs'4-\slurShapeH (~ |
  \section
  
  \repeat volta 2 {
    \barNumberCheck 49
    cs8^\aTempo fs e4 d |
    cs4 b8 d gs fs |
    b,4 a8 cs fs e |
    a,8 gs e' d b gs) |
    <a cs>8( a' gs4 fs) |
    \voiceOne e4( a,8 cs e d |
    cs4 fs,8 gs a fs |
    es4 gs4._\ritSpanner cs8)-\slurShapeL (-\tieShapeB ~\stopRit |
  }
  
  \barNumberCheck 57
  cs8^\piuLento fs \oneVoice <es, as es'>4 <ds as' ds> |
  <cs as' cs>4 <fs as fs'> <es as es'> |
  <ds as' ds>4 <cs as' cs> <c gf' bf c>~ |
  <f a c>4 
  << 
    { \voiceOne \moveNoteA cs'2-\tieShapeD ~ | } 
    \new Voice { \voiceThree \moveNoteB cs,!8 es as gs! | } 
  >>
  cs8)-\slurShapeM ( fs \oneVoice <es, as es'>4 <ds a' ds> |
  <cs gs' cs>4 <fs gs bs fs'> <es gs cs es> |
  <ds gs b! ds>4 \voiceOne cs'2~ |
  cs4) cs4.\fermata r8 |
  
  \barNumberCheck 65
  r4 cs(^\p fs |
  e4 d) r |
  d4( cs) r |
  cs4( b) r |
  \osp #'(0 . -1) cs8( cs' b a gs fs |
  e4) a,8( cs e d |
  cs4) fs,8( as cs b) |
  a!8-\slurShapeU ( fs d bs cs es,) |
  
  \barNumberCheck 73
  \oneVoice r4 \tuplet 3/2 4 { r8 a( cs  fs a cs }
  <e, e'>4 <d d'>) r |
  s2. |
  \voiceOne cs'4.-\offset Y-offset #0.8 \fermata b8 cs[(^\aTempo b]) |
  <fs d'>2 cs'8( b) |
  \oneVoice <fs a'>2\arpeggio <b gs'>8.( <a fs'>16) |
  q8.( <gs f'>16)  q8( <a e'> <fs! d'> <d b'>) |
  <cs a'>4( <b gs'>) \voiceOne cs'8( b) |
  
  \barNumberCheck 81
  <a d>2 cs8( b) |
  b'4.( a8[ gs8. fs16)] |
  <ds fs>8.( e16) <bs e>8[( cs]) <e, cs'>( <ds fs>) |
  <a ds a'>4( <gs e' gs>) \voiceOne e'(^\<^\espress |
  fs4^\> e)\! e(^\< |
  fs4^\> e)\! 
  << 
    { e4-\slurShapeT ( | b'^\<  } 
    \new Voice { \hideNoteHead d,4^~ | \hideNoteHead d } 
  >>
  a'4 gs_~\! |
  <gs b>4^\> e)\! a(^\< |
  
  \barNumberCheck 89
  b4^\> a)\! a( |
  c4 a) \oneVoice <c, fs! a>( |
  fs'!4 c4. a8 |
  gs2 fs8 e) |
  \voiceOne gs2(^\legato a4 |
  as2 gs8 fs |
  b2 bs4 |
  cs2 b8^\< a~ |
  
  \barNumberCheck 97
  <a d>4. cs4 b8)\! |
  \oneVoice <fs a'>2^\f \arpeggio <a, e' a>4 |
  \voiceOne gs'4( fs) e8( d |
  cs4 b) <a e' a> |
  g'4( f)^\calando e8( d |
  c4 b) gs''!8( a |
  <d, fs!>2) \osp #'( 0 . -1.5) gs8( a |
  b,2) b8.( cs16) |
  
  \barNumberCheck 105
  cs8.( d16) d8( cs d gs,) |
  <d gs>4( <cs a'>) a'(^\<^\crescAnimato |
  b4^\> a)\! a(^\< |
  b4^\> a)\! a( |
  d4->) cs4.( b8) |
  gs4( a) a( |
  b4 a) a( |
  b4 a) <d, fs a>( |
  
  \barNumberCheck 113
  \oneVoice fs'4->) d4.(^\rit b8 |
  \voiceOne gs4 a) <gs, e'>4->~^\piuLento |
  e'2 <gs, e'>4~ |
  e'2\fermata
  \bar "|."
}

rightHandLower = \relative {
  \voiceFour 
  \partial 4 a'8 gs |
  fs8^( d) \voiceDown a^( fs) \voiceUp a'[ gs] |
  fs2\arpeggio fs4 |
  <e gs>4 <e a> fs |
  s2 e4 |
  a8^( d,) \voiceDown a^( fs) \voiceUp <e' a>4 |
  <a b fs'>2 <fs b>4 |
  q4 <e cs'> s |
  s2 a8 gs |
  
  \barNumberCheck 9
  fs8^( d) \voiceDown a^( fs) \voiceUp a'[ gs] |
  fs2\arpeggio a4 |
  gs4 gs8( a) s4 |
  s2 e4 |
  a8^( d,) \voiceDown a^( fs) \voiceUp <e' a>4 |
  s2. |
  s4 bs'8( cs) a,4 |
  s2 <g c>4~ |
  
  \barNumberCheck 17
  q2 <g cs>4~ |
  q2 <gs d'>4~ |
  <d' e>4 q q |
  d2 <c~ f-\tieShapeA ~>4 \positioningDone |
  q2 <c~ ds^~>4 |
  q2 s4 |
  s2.*2 |
  
  \barNumberCheck 25
  \osp #'(1 . 0) gs'8( b, gs \voiceDown e c' a) |
  \voiceUp \beamPositionsA \osp #'(0.5 . 0) as'8( cs,! as \voiceDown e e' cs) |
  \voiceUp \osp #'(1.5 . 0) b'8( d, b \voiceDown e, ds' bs) |
  \voiceUp \beamPositionsB cs'-\slurShapeF ( e, cs \voiceDown e, g' cs,) |
  s4. \voiceUp gs'! |
  s2. |
  <a, b>2 <e a>4 |
  <fs a>2 <a e'>4 |
  
  \barNumberCheck 33
  <a b>2 <e a>4 |
  <f a>2 <a' e'>4(~ |
  a8\< gs\! a\> fs)\! <a e'>4(~ |
  <fs a>8\< gs\! <b, a'>\> fs')\! <e a>4 |
  <e gs>4 <d fs> <d e> |
  s2 <cs fs>4~ |
  fs2 <d fs>4~ |
  q2 
  << 
    { q4~ | \barNumberCheck 41 <fs a>4  } 
    \new Voice { \hideNoteHead a4~ | \hideNoteHead a4 } 
  >>
  <e gs>2 |
  d4 cs <cs fs>~ |
  q2 <d fs>4~ |
  q2 s4 |
  s2. |
  <cs e>2 cs8( b) |
  <fs a d>2 cs'8( b) |
  <a a'>2\arpeggio s4 |
  
  \repeat volta 2 {
    \barNumberCheck 49
    s2.*5 |
    gs'4-.( fs-.) r |
    e4-.( ds-.) r |
    cs4 s2 |
  }
  
  \barNumberCheck 57
  <fs as>4 s2 |
  s2.*2 |
  s4 
  << 
    { cs!4~ <cs es> | } 
    \new Voice { s8 \hideNoteHead es-\tieShapeC ~ \hideNoteHead es4 | } 
  >>
  fs!4 s2 |
  s2. |
  s4 <cs gs' b cs> <cs fs b> |
  <cs fs as>4 <cs es gs>4. s8 |
  
  \barNumberCheck 65
  s2.*8 |
  
  \barNumberCheck 73
  s2. |
  a'2 \tupletOff \tuplet 3/2 { s4 \hideNoteHead a,8~ } |
  a2 \tuplet 3/2 { s4 \hideNoteHead a'8~ } |
  <ds, fs a>2 <d gs>4 |
  fs8^( d) \voiceDown a( fs) \voiceUp a'[ gs] |
  s2.*2 |
  s2 e4 |
  
  \barNumberCheck 81
  a8^( d,) \voiceDown a( fs) \voiceUp <e' a>4 |
  <a b fs'>4 <a b ds> <gs cs>8. <fs ds'>16 |
  <fs b>8. <e bs'>16 e4 s |
  s2 <g, c>4~ |
  q2 <g cs>4~ |
  q2 <gs d'>4( |
  <d' e>4) q q |
  d2 <c~ f-\tieShapeA ~>4 \positioningDone |
  
  \barNumberCheck 89
  q2 <c ds>4~ |
  q2 s4 |
  s2.*2 |
  gs'8( b, gs \voiceDown e c' a) |
  \voiceUp \beamPositionsC as'8( cs,! as \voiceDown e e' cs) |
  \voiceUp b'8( d, b \voiceDown e, ds' bs) |
  \voiceUp \beamPositionsD cs'( e, cs \voiceDown e, g' cs,) |
  
  \barNumberCheck 97
  s4. \voiceUp gs'! |
  s2. |
  <a, b>2 <e a>4 |
  <fs a>2 s4 |
  <a b>2 <e a>4 |
  <f a>2 <a' e'>4(~ |
  a8\< gs\! a\> fs)\! <a e'>4(~ |
  <fs a>8\< gs\! <b, a'>\> fs')\! <e a>4 |
  
  \barNumberCheck 105
  <e gs>4 <d fs> <d e> |
  s2 <cs fs>4~ |
  fs2 <d fs>4~ |
  q2 
  << 
    { q4~ | <fs a>4 } 
    \new Voice { \hideNoteHead a4~ | \hideNoteHead a4 } 
  >> 
  <e gs>2 |
  d4 cs <cs fs>~ |
  q2 <d fs>4~ |
  q2 s4 |
  
  \barNumberCheck 113
  s2. |
  <cs e>2 cs8( b) |
  <fs a d>2 cs'8(^\> b)\! |
  <a a'>2\arpeggio
}

rightHand = \relative {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \voiceThree 
  \partial 4 s4 |
  s2.*3 |
  s4 e8( fs) g4 |
  s2.*2 |
  s2 b,4 |
  \osp #'(-0.5 . 0) e,8( b'4 e8~ e4) |
  
  \barNumberCheck 9
  s2.*3 |
  s4 e8( fs) g4 |
  s2.*2 |
  b,8( gs') fs[( a]) b,( fs') |
  e,8_( b' e b) e,8[( g] |
  
  \barNumberCheck 17
  c8[ e c g]) e[( g |
  cs!8 e cs g]) <e b'>( e' |
  gs!4 a b |
  a,8 e' gs e) a,8[( c |
  f8 a f c]) f,[( c' |
  ds8 a' ds, c]) ds,( c' |
  \stemDown a'8 ds, a' c fs c |
  a8 c a e c a) |
  
  \barNumberCheck 25
  s2.*4 |
  \voiceUp a''8-\slurShapeG ( d, \voiceDown a e, e' gs!) |
  s2 a,4~ |
  a8 a4 a8~ a4~ |
  a8 a4 a8~ a4~ |
  
  \barNumberCheck 33
  a8 a4 a8~ a4~ |
  a8 a4 a8 s4 |
  s2.*3 |
  a8( e' a gs) fs[( a |
  cs8 a fs e]) d[( fs |
  a8 fs d cs]) b[( d |
    
  \barNumberCheck 41
  fs a]) e[( gs b d]) |
  a,4 s fs |
  s2 d4 |
  s2 b4 |
  s2.*2 |
  s2 e8 d' |
  s2. |
  
  \repeat volta 2 {
    \barNumberCheck 49
    \hideNoteHead fs,4-\slurShapeI ( cs'' fs |
    e4-. d-.) r |
    d4-.( cs-.) r |
    cs4-.( b-.) s |
    r4 cs a' |
    s2.*3 |
  }
  
  \barNumberCheck 57
  s2.*7 |
  s2 s8 \voiceUp cs,8-\slurShapeN (~ |
  
  \barNumberCheck 65
  cs8 fs \voiceDown e!4 d! |
  cs4) b8-\slurShapeO ( \voiceUp d a' gs |
  \voiceDown b,4) a8( \voiceUp cs gs' fs) |
  \voiceDown a,8-\slurShapeP ( gs \voiceUp e' d b gs) |
  \voiceDown r4 cs8 \voiceUp cs' b a |
  gs4 fs r |
  e4 d r |
  cs4 a gs |
  
  \barNumberCheck 73
  \voiceDown <b, gs'>4 <a fs'>4 s |
  s4 \omit TupletBracket \tuplet 3/2 4 { r8 fs-\slurShapeQ ([ a  d fs \voiceUp a] } |
  \voiceThree d4 cs) s |
  s2.*3 |
  \voiceDown <fs, a>8[( <gs b>]) q8( <a cs>) s4 |
  s4 e8( fs) g4 |
  
  \barNumberCheck 81
  s2.*2 |
  b,8( e) e[( fs]) fs( a) |
  e,8( b' e b) e,[( g |
  c8 e c g]) e[( g |
  cs8 e cs g]) <e b'>8( e' |
  gs!4 a b |
  a,8 e' gs e) a,[( c |
  
  \barNumberCheck 89
  f8 a f c])  f,( c' |
  ds8[ a' ds, c]) s4 |
  s2.*6 |
  
  \barNumberCheck 97
  \voiceUp a''8( d, \voiceDown a e, e' gs!) |
  s2 a,4~ |
  a8 a4 a8~ a4~ |
  a8 a4 a8~ a4~ |
  a8 a4 a8~ a4~ |
  a8 a4 a8 s4 |
  s2.*2 |
  
  \barNumberCheck 105
  s2. |
  a8( e' a gs) fs[( a |
  cs8 a fs e]) d[( fs |
  a8 fs d cs]) b[( d |
  fs8 a]) e[( gs b d]) |
  a,4 s fs |
  s2 d4 |
  s2 b4 |
  
  \barNumberCheck 113
  s2.*2 |
  s2 e4 |
  s2
}

leftHandLower = \relative {
  \partial 4 <a, e'>4 |
  a,4 s <a' d> |
  a,8^( d') a^( fs) d[( d']) |
  <d e gs>8( b') <cs, e>[( a']) b,,( d') |
  e,8( e') \voiceTwo e4 e |
  \oneVoice fs,4 s e |
  ds8( b') <ds fs>[( b']) <a, b>( a') |
  \stemDown <gs, b>8( gs') <a, fs'>[( a']) \voiceTwo b,( fs') |
  e,2 a4 |
  
  \barNumberCheck 9
  \oneVoice a,4 s <a' d> |
  a,8^( d') a^( fs) d[( d']) |
  <d f gs>8( b') <cs, e b'>[( a']) \osp #'(0 . 0.5) b,,( d') |
  \osp #'(0 . 0.5) e,8( e') e4 e |
  fs,4 s e |
  ds8( b') <ds fs>[( b']) <a, b>( a') |
  \voiceTwo gs,4 a b |
  e,2 e4~ |
  
  \barNumberCheck 17
  e2 e4~ |
  e2 s4 |
  gs'8 e a e b' e, |
  a,2 a4~ |
  a2 f4~ |
  f2 ds4 |
  s2.*2 |
  
  \barNumberCheck 25
  \oneVoice e4 s2 |
  e4 s2 |
  e4 s2 |
  e4 s2 |
  fs4 s2 |
  d8( fs' <d a'> <fs d'>) \voiceTwo cs,[( b] |
  d2) \osp #'(0 . 0.5) cs8( b |
  d2) \osp #'(0 . 0.5) cs8( b |
  
  \barNumberCheck 33
  d2) \osp #'(0 . 0.5) c8( b |
  d2) \oneVoice <cs'! e a e'>4 |
  <d, a'>4 <d' fs>8( a') \voiceTwo <cs, e a e'>4 |
  \oneVoice <ds, b'>4 <ds' fs>8( a') e,[( e']) |
  <e gs>( cs') <b, fs'>[( b'] <e,, b'> e') |
  \voiceTwo a,2 a4~ |
  a2 a4~ |
  a2 a4~ |
  
  \barNumberCheck 41
  a4 a2 |
  a8[^( e' a gs,]) \osp #'(1.5 . 0) fs[^( cs' |
  a'8 cs, fs, e]) \osp #'(2 . 0) d[^( a' |
  fs'8 a, d, cs]) \osp #'(3.5 . 0) b[^( b' |
  d8 fs a d fs d]) |
  e,,8^( cs' e a) \oneVoice e,,4 |
  e8( e' a d) \voiceTwo e,4 |
  \oneVoice <a, cs'>2\arpeggio r4 |
  \section
  
  \repeat volta 2 {
    \barNumberCheck 49
    \voiceTwo \tuplet 3/2 { fs'8 cs' a' } \tupletOff \tuplet 3/2 { cs8[ a fs  fs' a, fs] } |
    \tuplet 3/2 { 
      e'8([\> a, fs]\!  d'[ a fs  b, fs' a]) |
      d8([\> a fs]\!  cs'[ a fs  cs e a]) |
      cs8([ fs, d]  b'[ fs gs, cs es b']) ||
      fs,^([ a' fs]  cs' a fs  a' a, fs]) |
      \oneVoice \stemDown d,8[-\slurShapeJ ( a' d  fs a d,])  fs,[( d' a']) |
      gs,8[( e' gs])  gs,[( ds' fs bs fs ds]) |
      cs,8-\slurShapeK ([ gs' cs es gs b!]
    }
    es8) r |
  }
  
  \barNumberCheck 57
  \stemNeutral <fs,, cs' as'>4_( <cs' as' cs>_\legato <fs as fs'> |
  <es as es'>4 <ds as' ds> <cs as' cs> |
  <fs as fs'>4 <es as es'> <ef gf bf ef> |
  <f a c>4 <as, es' as> <cs! es b'!>) |
  <fs, cs' as'>4_( <cs' as' cs> <fs a fs'> |
  <es gs es'>4 <ds gs ds'> <cs gs' cs> |
  <fs gs b! fs'>4 <es gs b es> <ds fs ds'> |
  <cs fs cs'>4 <cs es gs b>4.)\fermata r8_\treCordeMU |
  
  \barNumberCheck 65
  \stemDown \tupletOn \tuplet 3/2 4 { fs,8( cs' a'!) \voiceTwo e'( a, fs)  d'( a fs) } |
  \tupletOff \tuplet 3/2 { 
    cs'8( a fs)  \osp #'(1.5 . 0) b( fs b,  b, b' d) |
    b'8( fs cs)  \osp #'(1.5 . 0) a'( fs a,  a, a' cs) |
  }
  <b d>4 \tuplet 3/2 { gs8( b' fs)  cs,( es' cs) } |
  \tuplet 3/2 { 
    fs,8( cs' a'  cs a fs  a fs cs) |
    d,8^( a' d  fs a d,  fs as d,) |
    b,8^( fs' b  d fs b,  d g b,) |
    cs,8( cs' a  fs' cs cs,)  es'( b cs,) |
  }
  
  \barNumberCheck 73
  fs2 \oneVoice r4 |
  <fs' a>4 s2 |
  e,4~ \tuplet 3/2 { \stemDown e8 e'-\slurShapeR ( a  \stemUp cs \voiceUp e a) } |
  \staffDown \oneVoice e,2~ _\fermata < a, e'>4 |
  a,4 s <a' d> |
  a,8( d') a( fs) d[( d']) |
  \voiceTwo d4 cs \oneVoice b,8( d') |
  e,8( e') \voiceTwo e4 e |
  
  \barNumberCheck 81
  \oneVoice fs,4 s e |
  <ds b'>8( ds') <fs, b>[-\slurShapeS ( fs']) \osp #'(-0.5 . 0) <a, b>( b') |
  \voiceTwo gs,4 a b |
  e,2 e4~ |
  e2 e4~ |
  e2 s4 |
  gs'8 e a e b' e, |
  a,2 a4~ |
  
  \barNumberCheck 89
  a2 f4~ |
  f2 \oneVoice ds8( c' |
  a'8 ds, a' c fs c |
  a8 c a e c a) |
  e4 s2 |
  e4 s2 |
  e4 s2 |
  e4-\tweak Y-offset #-3.5 \< s4. s8 |
  
  \barNumberCheck 97
  fs4 \after 4. \! s2 |
  \voiceTwo d8^(\< fs' <d a'> <fs d'>)\! cs,[( b] |
  d2) \osp #'(0 . 0.5) cs8( b |
  d2) \osp #'(0 . 0.5) cs8( b |
  d2) \osp #'(0 . 0.5) c8( b |
  d2) \oneVoice <cs'! e a e'>4 |
  <d, a'>4 <d' fs>8( a') <cs, e a e'>4 |
  <ds, b'>4 <ds' fs>8( a') e,[( e']) |
  
  \barNumberCheck 105
  <e gs>( cs') <b, fs'>[( b']) <e,, b'>( e') |
  \voiceTwo a,2 a4~ |
  a2 a4~ |
  a2 a4~ |
  a4 a2 |
  a8^( e' a gs,) \osp #'(2 . 0) fs[^( cs' |
  a'8 cs, fs, e]) \osp #'(2.5 . 0) d[^( a' |
  fs'8 a, d, cs]) \osp #'(3.5 . 0) b[^( b' |
  
  \barNumberCheck 113
  d8 fs a d fs d]) |
  e,,8^( cs' e a) \oneVoice e,,4 |
  e8( e' a d) \voiceTwo e,[( d'] |
  \oneVoice <a, cs'>2)\arpeggio _\fermata
}

leftHand = \relative {
  \global
  \clef bass 
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override TextSpanner.Y-offset = #0
  \override DynamicTextSpanner.style = #'none
  \partial 4 s4\p |
  s2. |
  s2 s4\< |
  s8 s\! s2\> |
  s2\! s4-\tweak X-offset #-1.5 -\tag layout ^\pDol -\tag midi \p |
  s2 s4\< |
  s2\! s4\< |
  s4\! s2\> |
  s4 s\! s-\tweak Y-offset #0.25 \pp |
  
  \barNumberCheck 9
  s2. |
  s2 s4\< |
  s8. s16\! s4 s\> |
  s4 s\! s-\tweak X-offset #-1 ^\dolce |
  s2 s4\< |
  s2\! s4\< |
  s8. s16\! s4 s32 s8..\> |
  s2\! s4-\tweak Y-offset #-2 \p |
  
  \barNumberCheck 17
  s2.*5 |
  s16 s8.\cresc s2 |
  s2.*2 |
  
  \barNumberCheck 25
  s2.-\tag layout \! -\tag midi \f |
  s2.*4 |
  s2 s4-\tweak X-offset #-3 ^\espress |
  s2. |
  s4. s\p\dim |
  
  \barNumberCheck 33
  s4. s\> |
  s4 s\! s^\dolce |
  s2. |
  s2 s4\< |
  s2 s8 s\! |
  s2.*3 |
  
  \barNumberCheck 41
  s2.*2 |
  s2 s4-\tweak Y-offset #1 \< |
  s2 s8 s\! |
  s2 s8 \rotateHairpinA s\> |
  s4. s8\! s4\p |
  s2. |
  s2 s4-\tweak Y-offset #1.5 \p |
  
  \repeat volta 2 {
    \barNumberCheck 49
    s2.*4 |
    s4\< s4\> s\! |
    s2. |
    s2 s4-\tweak Y-offset #-3 \> |
    s4 s2\! |
  }
  
  \barNumberCheck 57
  s2.^\ppUnaCorda |
  s2.*2 |
  % \override DynamicTextSpanner.style = #'dashed-line
  \revert DynamicTextSpanner.style
  s2^\ritSpanner s8 s\stopRit |
  s2.\pp |
  s2. |
  s2.^\ritSpanner
  s4 s4.\stopRit s8-\tweak Y-offset #-2.5 ^\espressWO |
  
  \barNumberCheck 65
  \override DynamicTextSpanner.style = #'none
  s2 s4-\tweak Y-offset #3 \cresc |
  s2.*3 |
  s2.\f |
  s2.*3 |
  
  \barNumberCheck 73
  s4 \tuplet 3/2 { s8 s4\> s4 s8\! } |
  s8\p s^\ritSpanner s2 |
  s2 s8 s\stopRit |
  \override DynamicLineSpanner.Y-offset = #1
  s2-\tweak Y-offset #0 ^\dolce s4\pp |
  s2. |
  s2 s4-\tag layout \rf -\tag midi \f |
  s2. |
  s4.\> s8\! s4-\tweak Y-offset #0.5 ^\dolceWO |
  
  \barNumberCheck 81
  s2. |
  s4 s2\< |
  s4 s4.\> s8\! |
  s2.*5 |
  
  \barNumberCheck 89
  s2. |
  s2.\cresc |
  s2.*4 |
  \revert DynamicTextSpanner.style
  s2.-\tweak Y-offset #-2 \cresc |
  s2. |
  
  \barNumberCheck 97
  s2. |
  s4.\! s^\espress |
  s2. |
  \override DynamicTextSpanner.style = #'none
  s4. s-\tweak Y-offset #1 \p-\tweak Y-offset #1.5 \dim |
  s4. s\> |
  s4 s\! s-\tweak X-offset #-1 -\tweak Y-offset #2.5 ^\dolce |
  s2. |
  s2 s4-\tweak Y-offset #2 \< |
  
  \barNumberCheck 105  
  s2 s8 s\! |
  s2.*5 |
  s2.-\tweak Y-offset #1 \< |
  s2 s8 s\! |
  
  \barNumberCheck 113
  s2 s8 \rotateHairpinB s\> |
  s4. s8\! s4\p |
  s2. |
  s2
}

tempi = {
  \set Score.tempoHideNote = ##t
  \tempo "Andante teneramente" 4 = 80
  \partial 4 s4 |
  s2.*40 |
  
  \barNumberCheck 41
  s2.*4 |
  s4 \tempo 4 = 76 s \tempo 4 = 72 s | % rit 2nd beat
  \tempo 4 = 69 s4 \tempo 4 = 66 s \tempo 4 = 63 s | % piu lento 3rd beat
  s2.*2 |
  
  \repeat volta 2 {
    \barNumberCheck 49
    % a tempo
    \tempo 4 = 80
    s2.*7 |
    s4 \tempo 4 = 72 s \tempo 4 = 66 s | % rit 2nd beat
  }
  
  \barNumberCheck 57
  % Piu Lento
  \tempo 4 = 60
  s2.*3 |
  \tempo 4 = 56 s4 \tempo 4 = 52 s \tempo 4 = 48 s | % rit
  \tempo 4 = 60
  s2.*2 | % atempo
  \tempo 4 = 56 s4 \tempo 4 = 52 s \tempo 4 = 48 s | % rit
  s4 \tempo 4 = 40 s4. \tempo 4 = 80 s8 | % 2nd beat, fermata
  
  \barNumberCheck 65
  \tempo "Tempo I"
  s2.*8 |
  
  \barNumberCheck 73
  s2. |
  \tempo 4 = 76 s4 \tempo 4 = 72 s \tempo 4 = 69 s | % rit
  \tempo 4 = 66 s4 \tempo 4 = 63 s \tempo 4 = 60 s |
  \tempo 4 = 40 s4. \tempo 4 = 80 s | % fermata, a tempo
  s2.*4 |
  
  \barNumberCheck 81
  s2.*32 |
  
  \barNumberCheck 113
  s4 \tempo 4 = 76 s \tempo 4 = 72 s | % rit 2nd beat
  \tempo 4 = 69 s4 \tempo 4 = 66 s \tempo 4 = 63 s | % piu lento 3rd beat
  s2 \tempo 4 = 56 s4 |
  \tempo 4 = 30 s2 % fermata
}

pedal = {
  \partial 4 s4\sd |
  s2.-\tweak Y-offset #-2 -\tag layout \sd -\tag midi \sud |
  s2-\tweak Y-offset #-2 -\tag layout \sd -\tag midi \sud s8 s\su |
  s2. |
  s2 s4\sd |
  s2-\tag layout \sd -\tag midi \sud s4-\tag layout \sd -\tag midi \sud |
  s2-\tweak Y-offset #-1.5 -\tag layout \sd -\tag midi \sud s8 s\su |
  s2. |
  s2 s4^\pedSimile |
  
  \barNumberCheck 9
  s2.*8 |
  
  \barNumberCheck 17
  s2.*5 |
  s2 s4\sd |
  s2. |
  s4. s-\tweak Y-offset #2 \su |
  
  \barNumberCheck 25
  s2\sd s4-\tag layout \sd -\tag midi \sud |
  s2.-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s4-\tag layout \sd -\tag midi \sud |
  s2.-\tag layout \sd -\tag midi \sud |
  s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tweak Y-offset #-2.5 -\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #-3 \su |
  s2.*2 |
  
  \barNumberCheck 33
  s2.*16 |
  
  \repeat volta 2 { 
    \barNumberCheck 49
    s2.*8 |
  }
  
  \barNumberCheck 57
  s2.*16 |
  
  \barNumberCheck 73
  s2.*3 |
  s2 s4\sd |
  s2.-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s4\su |
  s2. |
  s2 s4\sd |
  
  \barNumberCheck 81
  s2-\tag layout \sd -\tag midi \sud s4\su |
  s2\sd s8 s\su |
  s2.*6 |
  
  \barNumberCheck 89
  s2. |
  s2 s4\sd |
  s2. |
  s4. s\su |
  s2\sd s4-\tag layout \sd -\tag midi \sud |
  s2.-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s4-\tag layout \sd -\tag midi \sud |
  s2.-\tweak Y-offset #-1.5 -\tag layout \sd -\tag midi \sud |
  
  \barNumberCheck 97
  s4.-\tweak Y-offset #-2 -\tag layout \sd -\tag midi \sud s-\tweak Y-offset #-2 -\tag layout \sd -\tag midi \sud |
  s2-\tweak Y-offset #-3 -\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #-3 \su |
  
}

forceBreaks = {
  % page 1
  s4 s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  \staffStaffSpacing #135 #13
  s2.*6 \pageBreak
  
  % page 2
  s2.*6 \break
  s2.*5 \break
  s2.*7 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 3
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*6 \break
  s2.*7 \pageBreak
  
  % page 4
  s2.*6 \break
  \staffStaffSpacing #35 #13
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
}

intermezzoTwoNotes =
\score {
  \header {
    title = "Intermezzo"
    composer = "Johannes Brahms"
    opus = "Opus 118, No.2"
  }
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Score
      \consists Span_arpeggio_engraver
      connectArpeggios = ##t
    }  
  }
}

\include "articulate.ly"

intermezzoTwoMidi =
\book {
  \bookOutputName "intermezzo-op118-no2"
  \score {
    \keepWithTag midi
    \articulate <<
      \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
      \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
    >>
    \midi {}
  }
}
