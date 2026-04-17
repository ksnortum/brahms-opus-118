%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\language "english"

\include "global-variables.ily"

%%% Positions and shapes %%%

slurShapeA = \shape #'((0 . 0.2) (0 . 0.2) (0 . 0) (0 . -2.5)) \etc
slurShapeB = \shape #'((0 . 0.2) (0 . 0.2) (0 . 0) (-0.5 . -3.5)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . -1)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . -1.5)) \etc
slurShapeE = \shape #'(
                        ((0 . 0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((-1 . 2.5) (-1 . 2) (0 . 2) (0 . 1.5)) \etc
slurShapeG = \shape #'((-0.5 . -0.5) (0 . 0) (0 . 0) (-0.5 . -3.5)) \etc
slurShapeH = \shape #'((-0.2 . -0.4) (0 . 0.2) (0 . 0) (-0.7 . -2.5)) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . -5)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (-0.4 . 0.25) (0 . 0.75) (0 . 1))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((-1 . -0.5) (-0.75 . 0) (0 . -0.1) (0 . 0.2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeL = \shape #'((-1 . 3) (-0.5 . 2.5) (0.5 . 1.5) (0 . 0)) \etc
slurShapeM = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeN = \shape #'((0 . 1.5) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeO = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . -2.5))
                      ) \etc
slurShapeQ = \shape #'((0 . -1) (0 . 0.5) (0 . 0.5) (-0.5 . -2.5)) \etc
slurShapeR = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (-0.5 . -3.5)) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . -2.5))
                      ) \etc
slurShapeT = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0.5) (-0.5 . -3)) \etc
slurShapeU = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0.5) (-0.5 . -3)) \etc
slurShapeV = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0.5 . 1) (0.5 . 1) (0 . 1) (0 . 1))
                      ) \etc
slurShapeW = \shape #'(
                        ((-0.2 . -0.5) (0 . -0.1) (0 . -0.1) (0 . 0.5))
                        ((0 . 0) (0 . 1) (0 . 1) (0 . 0))
                      ) \etc
slurShapeX = \shape #'((0 . -0.5) (0 . 1) (0 . 1) (-0.5 . -3)) \etc
slurShapeY = \shape #'((0 . 0.5) (0 . -1) (0 . -1) (-0.5 . -3)) \etc
slurShapeZ = \shape #'(
                        ((0 . -0.2) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeAA = \shape #'((0 . 0) (1.5 . 0) (0 . -6) (1.5 . -3)) \etc
slurShapeAB = \shape #'((0 . 0) (1.5 . 0) (0 . -6) (1.5 . -2.5)) \etc
slurShapeAC = \shape #'((0 . -5) (4 . -2) (0 . -12) (0.5 . -4.5)) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0 . 0.5) (0 . 0.5) (0 . 0.5) (0 . 0.5))
                     ) \etc

beamPositionsA = \once \override Beam.positions = #'(-6 . -6.5)
beamPositionsB = \once \override Beam.positions = #'(-5 . -5.5)
beamPositionsC = \once \override Beam.positions = #'(-5.5 . -6)
beamPositionsD = \once \override Beam.positions = #'(-6 . -6.5)
beamPositionsE = \once \override Beam.positions = #'(-6 . -6.5)
beamPositionsF = \once \override Beam.positions = #'(-6 . -6.5)
beamPositionsG = \once \override Beam.positions = #'(-7 . -7.5)
beamPositionsH = \once \override Beam.positions = #'(5 . 6.5)
beamPositionsI = \once \override Beam.positions = #'(-6 . -7)

moveNoteA = \once \override NoteColumn.force-hshift = -0.8
moveNoteB = \once \override NoteColumn.force-hshift = -1.6
moveNoteC = \once \override NoteColumn.force-hshift = -1.6

moveDotA = \once \override Dots.extra-offset = #'(-0.3 . 0.2)
moveDotB = \once \override Dots.extra-offset = #'(-0.3 . 1)

%%% Music %%%

global = {
  \time 2/2
  \key g \minor
  \set Staff.printKeyCancellation = ##f
  \set Staff.extraNatural = ##f
}

rightHandUpper = \relative {
  \voiceOne 
  \partial 4 s4 |
  g''2.-> f!8-. ef!-. |
  d2.-> c8-. d-. |
  bf4. c8 a4. bf8 |
  g2-> a-> |
  \oneVoice d,2.-> <g bf e>8-. <a c fs>-. |
  \voiceOne g'2.-> f!8-. e-. |
  f2. ef!8-. d-. |
  ef4. c8 d4. bf8 |
  
  \barNumberCheck 9
  c2-> a-> |
  g2.->^\rit s4 |
  bf2. g8-.-\slurShapeB \(( af-.) |
  bf2.*2/3 \hideNoteHead f4\) bf8-\slurShapeC ( c |
  c2.*2/3 \hideNoteHead g4) bf8-\slurShapeD ( c |
  c2.*2/3 \hideNoteHead af4) ef'8-\slurShapeE \(( d!) |
  d4. c8 c4. bf8 |
  bf4. af8 af4.\) g8-\slurShapeG \(-\slurShapeF ( |
  
  \barNumberCheck 17
  bf2.*2/3) \hideNoteHead f4\) \osp #'(0 . -3) g8( af |
  bf2.*2/3 \hideNoteHead g4) c8-\slurShapeH \(( df) |
  df2.*2/3 \hideNoteHead af4\) c8\(( df) |
  df2 d |
  f4. ef4 d cs8\) |
  \oneVoice r8 \voiceOne d4.->~ d8 <g, bf d e>4-> <a! c fs>8-> |
  g'2.-> f!8-. ef!-. |
  d2.-> c8-. d-. |
  
  \barNumberCheck 25
  bf4.-> c8 a4.-> bf8 |
  g2-> a-> |
  d,2-> \oneVoice r8 <fs d' fs>-. <g e' g>-. <a fs' a>-. |
  \voiceOne bf'2. cs,4 |
  f2. b,4 |
  ef4. c8 d4. bf8 |
  c2-> a-> |
  g1->~ |
  
  \barNumberCheck 33
  g1 |
  g1->~ |
  g1 |
  g1->~ |
  g1~ |
  << 
    { 
      g1~ |
      g1 | 
    } 
    \new Voice {
      s2. \voiceThree g,4_~ |
      \moveNoteA g1 |
    } 
  >>
  s1 |
  \section
  
  \barNumberCheck 41
  \key b \major
  \oneVoice <ds' b'>4.( <e gs>8 <ds b'>4. <e cs'>8 |
  <fs ds'>4. <gs b>8 <fs ds'>4. <cs' e>8 |
  <ds fs>4. <b ds>8 <as cs>4. <b ds>8 |
  <ds, b'>4. <fs as>8 <es gs>4.) \slurUp <es ds'!>8-\slurShapeK ^\(-\slurShapeJ (-\tieShapeA ~ |
  <es cs'>4.) <es fs>8-\slurShapeL (~ <es cs'>4.) <ds cs'>8(~ |
  <ds b'>4.) <ds es>8-\slurShapeL (~ <ds b'>4.) <css b'>8 |
  \voiceOne as'4. cs!8 b2~ |
  b8 ds cs b  cs4. fs,8\) |
  
  \barNumberCheck 49
  \oneVoice \osp #'(2.5 . 0) <ds b'>4.( <e gs>8 <ds b'>4. <e cs'>8 |
  <fs ds'>4. <gs b>8 <fs ds'>4. <cs' e>8) |
  \voiceOne <ds fs>1~ |
  q2. <gs, bs>8( <es css'> |
  \moveDotA \moveNoteB \after 2 ^\< ds'2.^\espress cs!8 b! |
  \moveDotB \moveNoteC as2. gs8 as |
  fs2 gs^\> |
  es2) r8\! fs8[( \slashedGrace { as } gs fs]) |
  
  \barNumberCheck 57
  \oneVoice <ds b'>4.( <e gs>8 <ds b'>4. <e cs'>8 |
  <fs ds'>4. <gs b>8 <fs ds'>4. <cs' e>8 |
  <ds fs>4. <b ds>8 <as cs>4. <b ds>8 |
  <ds, b'>4. <fs as>8 <es gs>4.) \slurUp <es ds'!>8-\slurShapeK ^\(-\slurShapeJ (~ |
  <es cs'>4.) <es fs>8-\slurShapeL (~ <es cs'>4.) <ds cs'>8(~ |
  <ds b'>4.) <ds es>8-\slurShapeL (~ <ds b'>4.) <css b'>8 |
  \voiceOne as'4. cs!8 b2~ |
  b8 ds cs b  cs4. fs,8\) |
  
  \barNumberCheck 65
  \oneVoice \osp #'(2.5 . 0) <ds b'>4.( <e gs>8 <ds b'>4. <e cs'>8 |
  <fs ds'>4. <gs b>8 <fs ds'>4. <cs' e>8) |
  <ds fs>2(~ q8 <b ds> <a cs> <b ds>) |
  <gs b>2~ q8 <b d>( <cs, as'!> <d b'> |
  <cs e!>4.) <b e>8( <as cs'>4.)\arpeggio \osp #'(2.5 . 3) q8^( |
  \voiceOne ds4.) \osp #'(3 . 2.5) ds8( b'4.)\arpeggio b8( |
  cs,4)^\rit \osp #'(2.5 . 2.5) gs'( fs2) |
  r8 cs'( as fs cs'4)\fermata \oneVoice <d, g b>8^.\slurShapeP ^\(^(-\tweak X-offset #-2 ^\pocoSosten <d a' c>^.) |
  \section
  
  \barNumberCheck 73
  \key g \minor
  \voiceOne d'2.*2/3-\insideSlur -> \hideNoteHead a4\) b8-\slurShapeQ ( c |
  d2.*2/3-\insideSlur -> \hideNoteHead af4) c8-\slurShapeR (^\pocoAPocoAccel d |
  ef2.*2/3-\insideSlur -> \hideNoteHead bf4) c8-.( d-.) |
  ef4-> e2 fs4-> |
  g2.->^\aTempo f!8-. ef!-. |
  d2.-> c8-. d-. |
  bf4. c8 a4. bf8 |
  g2-> a-> |
  
  \barNumberCheck 81
  d,2.-> e'8-. fs-. |
  g2.-> f!8-. e!-. |
  f2.-> ef!8-. d-. |
  ef4. c8 d4. bf8 |
  c2-> a-> |
  g2.^\rit <bf, ef g>8-.\(( <bf f' af>-.) |
  bf'2.*2/3-> \hideNoteHead f4\) g8-.-\slurShapeS \(( af-.) |
  bf2.*2/3-\insideSlur -> \hideNoteHead f4\) bf8-\slurShapeT ( c |
  
  \barNumberCheck 89
  c2.*2/3-\insideSlur -> \hideNoteHead g4) bf8-\slurShapeU ( c |
  c2.*2/3-\insideSlur -> \hideNoteHead af4) ef'8\(( d) |
  d4. c8 c4. bf8 |
  bf4. af8 af4.\) g8-\slurShapeW \(-\slurShapeV ( |
  bf2.*2/3->) \hideNoteHead f4\) g8-\slurShapeX ( af |
  bf2.*2/3-\insideSlur -> \hideNoteHead g4) c8-\slurShapeY \(( df) |
  df2.*2/3-> \hideNoteHead af4\) c8-\slurShapeZ \(( df) |
  df2-> d-> |
  
  \barNumberCheck 97
  f4.-\insideSlur -> ef4 d cs8\) |
  \oneVoice r8 \voiceOne d4.->~ d8 <g, bf d e>4-> <a c fs>8-> |
  g'2.-> f!8-. ef!-. |
  d2.-> c8-. d-. |
  bf4.-> c8-. a4.-> bf8-. |
  g2-> a-> |
  d,2-> \oneVoice r8 <fs d' fs>-. <g e' g>-. <a fs' a>-. |
  \voiceOne bf'2. cs,4 |
  
  \barNumberCheck 105
  f2.-> b,4 |
  ef4. c8 d4. bf8 |
  c2-> a-> |
  g1->~ |
  g1~ |
  g1~ |
  g1~ |
  g2. \oneVoice r4 |
  
  \barNumberCheck 113
  s2. bf,4~ |
  <bf g'>4.( <c ef>8 <bf g'>4. <c a'>8 |
  <d bf'>4. <ef g>8 <d bf'>4. <a' c>8 |
  \voiceOne <bf d>1~ |
  q2.)
  \fine
}

rightHandLower = \relative {
  \voiceFour 
  \partial 4 <g' bf e>8-. <a c fs>-. |
  <bf d g>8-. <g bf d>-. \voiceDown <d, g bf>-. <g bf d>-. \voiceUp <g' bf d>4-> <a c>8 <g bf> |
  <fs a d>8-. <d fs a>-. \voiceDown <d, fs a>-. <fs a d>-. \voiceUp <d' fs a>4-> <e g>8 <fs! a> |
  \addStaccato {
    <g bf>8 <bf, ef! g> \voiceDown <ef, g> \voiceUp <c' ef>  <f! a> <a, d f> \voiceDown <d, f> \voiceUp <bf' d> |
    <ef g>8 <g, c ef> \voiceDown <c, ef> <ef g> \voiceUp <cs' e a> <a cs e> \voiceDown <a, cs e> <cs e a> |
  }
  s1 |
  \voiceUp <bf'' d g>8-. <g bf d>-. \voiceDown <d, g bf>-. <g bf d>-. \voiceUp <g' bf d>4-> <a c>8-. <g bf>-. |
  <a c f>8-. <f a c>-. \voiceDown <c, f a>-. < f a c>-. \voiceUp <f' a c>4-> <g b>8 <f b> |
  \addStaccato {
    <g c>8 <ef g c> \voiceDown <ef, g> \voiceUp <ef' a>  <f a> <d f a> \voiceDown <f, a> \voiceUp <d' g> |
      
    \barNumberCheck 9
    <ef g c>8 <c ef g> \voiceDown <c, ef> <ef g> \voiceUp <d' fs a> < a d fs> \voiceDown <d, fs> <fs a> |
  }
  \voiceUp \beamPositionsA <b d g>8-. <g b d>-. \voiceDown <d g b>-.\> <g b d>-. \voiceUp <b d f!>4^\ten\! \voiceOne <bf ef g>8-.-\slurShapeA \(( < bf f' af>-.) |
  \voiceFour <ef g bf>8 <bf ef g> \voiceDown <ef, g bf> <f af d> \voiceUp <af d f>4\) <bf ef>8 <bf f'> |
  <ef g bf>8 <bf ef g> \voiceDown <ef, g bf> <g bf df> \voiceUp <bf df f>4 <c e>8 q |
  <f af c>8 <c f af> \voiceDown <f, af c> <g bf e> \voiceUp <bf e g>4 <c e>8 q |
  \beamPositionsB <f af c>8 <c f af> \voiceDown <f, af c> <af c f> \voiceUp <c ef! af>4 <af' c>8 <f af> |
  <f af>8 <ef g> \voiceDown <g, bf> \voiceUp <ef' g>~  q <d f> \voiceDown <f, af> \voiceUp <d' f>~ |
  q8 <c ef> \voiceDown <ef, g> \voiceUp <c' ef>~  q <bf d> \voiceDown <bf, f'> \voiceUp <bf' d> |
  
  \barNumberCheck 17
  r8 \beamPositionsC <bf ef g> \voiceDown <ef, g bf> <f af d> \voiceUp <af d f>4 <bf ef>8 < bf f'> |
  <ef g bf>8 <bf ef g> \voiceDown <df, g bf> <g bf df> \voiceUp <bf f' g>4 <e g bf>8 q |
  <f af df>8 <df f af> \voiceDown <df, f af> <f af df> \voiceUp <df' f af>4 <ef bff'>8 <df af'> |
  <f af df>8 <df f af> \voiceDown <df, f> <f af> \voiceUp <f' af d> <d f af> \voiceDown <bf, f'> <f' af> |
  \voiceUp <af' d>8 <f af d>4 <g bf ef> <ef bf'> q8 |
  s8 <d g bf>8-. \voiceDown <bf, d g>-. <d g bf>-. s2 |
  \voiceUp <bf'' d g>8-. <g bf d>-. \voiceDown <d, g bf>-. <g bf d>-. \voiceUp <g' bf d>4-> <a c>8 < g bf> |
  <fs a d>8-. <d fs a>-. \voiceDown <d, fs a>-. <fs a d>-. \voiceUp <d' fs a>4-> <e g>8 <fs! a> |
  
  \barNumberCheck 25
  \addStaccato {
    g8 <bf, ef! g> \voiceDown <ef, g> \voiceUp <c' ef>  f! <a, d f> \voiceDown <d, f> \voiceUp <bf' d> |
    <ef g>8 <g, c ef> \voiceDown <c, ef> <ef g> \voiceUp <cs' e a> <a cs e> \voiceDown <a, cs e> <cs e a> |
  }
  s1 |
  \voiceUp <d'' g bf>8-. <bf d g>-. \voiceDown <g, bf d>-. <bf d g>-. \voiceUp <bf' d g>4-> <a f'! a>8-. <g e' g>-. |
  <a d f>8-. <f a d>-. \voiceDown <d, f a>-. <f a d>-. \voiceUp <f' a d>4-> <g ef'! g>8-. <f d' f>-. |
  \addStaccato {
    <g c>8 <ef g c> \voiceDown <ef, g> \voiceUp <ef' a>  <f a> <d f a> \voiceDown <f, a> \voiceUp <d' g> |
    <ef g c>8 <c ef g> \voiceDown <c, ef> <ef g> \voiceUp <d' fs a> <a d fs> \voiceDown <d, fs> <fs a> |
  }
  \voiceUp \beamPositionsD <b d g>8-. <g b d>-. \voiceDown <d g b>-. <g b d>-. \voiceUp <b d f!>2->~ |
  
  \barNumberCheck 33
  q8 <g c ef>-. \voiceDown <g, c ef>-. <c ef g>-. \voiceUp <a' c ef fs>2-> |
  \beamPositionsD <b d g>8-. <g b d>-. \voiceDown <d g b>-. <g b d>-. \voiceUp <b d f!>2->~ |
  q8 <g c ef>-. \voiceDown <g, c ef>-. <c ef g>-. \voiceUp <a' c ef fs>2-> |
  <b d g>8-. <g b d>-. \voiceDown <d g b>-. <g b d>-. \voiceUp <b d f!>2->~ |
  q8 <b d>-. \voiceDown <d, g b>-. <g b d>-. \voiceUp \osp #'(1 . 0) <d' f>2(~ |
  q8 d g, d'  f d g, d') |
  s1*2 |
  
  \barNumberCheck 41
  \key b \major
  s1*5 |
  s2.. \hideNoteHead css8~ |
  css8 es ds4~  ds8 fs es ds |
  es2 e |
  
  \barNumberCheck 49
  s1*4 |
  <fs as ds>8^( ds \voiceDown <as, ds fs> as') \voiceUp <ds fs as>4 <es gs>8 <ds fs> |
  <css es as>8^( as \voiceDown <as, css> es') \voiceUp <as css es>4 <bs ds>8 <css! es> |
  <ds fs>8^( b! \voiceDown <b, ds> fs') \voiceUp <b ds gs>^( gs \voiceDown <es, b'> ds') |
  \voiceUp <css' es>8^( as \voiceDown <as, css> es') \voiceUp <as e'>2 |
  
  \barNumberCheck 57
  s1*5 |
  s2.. \hideNoteHead css8~ |
  css8 es ds4~  ds8 fs es ds |
  es2 e |
  
  \barNumberCheck 65
  s1*5 |
  cs4( b8 as)  gs4.\arpeggio gs8 |
  b4( as)  r8 e'( cs as) |
  e'2~ e4 s |
  
  \barNumberCheck 73
  \key g \minor
  <g b d>8 <d g b> \voiceDown <g, b d> <a c fs> \voiceUp <c fs a>4 <d g>8 <d a'> |
  <g b d>8 <d g b> \voiceDown <g, b d> <b d f> \voiceUp <d f! af>4 <ef af>8 <ef bf'> |
  <af c ef>8 <ef af c> \voiceDown <af, c ef> <bf df g> \voiceUp <df g bf>4 <ef af>8 <ef bf'> |
  <af c>8-. <ef af c>-. <g bf e>-. <e g c>-.  <e g bf>-. <e g>-. <a c>4 |
  <bf d g>8-. <g bf d>-. \voiceDown <d, g bf>-. <g bf d>-. \voiceUp <g' bf d>4-> <a c>8 <g bf> |
  <fs a d>8-. <d fs a>-. \voiceDown <d, fs a>-. <fs a d>-. \voiceUp <d' fs a>4-> <e g>8 <fs a> |
  \addStaccato {
    <g bf>8 <bf, ef! g> \voiceDown <ef, g> \voiceUp <c' ef>  <f! a> <a, d f> \voiceDown <d, f> \voiceUp <bf' d> |
    <ef g>8 <g, c ef> \voiceDown <c, ef> <ef g> \voiceUp <cs' e a> <a cs e> \voiceDown <a, cs e> <cs e a> |
  }
  
  \barNumberCheck 81
  s2. \voiceUp <g'' bf>8 <a c> |
  <bf d g>8-. <g bf d>-. \voiceDown <d, g bf>-. <g bf d>-. \voiceUp <g' bf d>4-> <a c>8 <g bf> |
  <a c f>8-. <f a c>-. \voiceDown <c, f a>-. <f a c>-. \voiceUp <f' a c>4-> <g b>8 <f b> |
  \addStaccato {
    <g c>8 <ef g c> \voiceDown <ef, g> \voiceUp <ef' a>  <f a> <d f a> \voiceDown <f, a> \voiceUp <d' g> |
    <ef g c>8 <c ef g> \voiceDown <c, ef> <ef g> \voiceUp <d' fs a> <a d fs> \voiceDown <d, fs> <fs a> |
  }
  \voiceUp \beamPositionsE <b d g>8-. <g b d>-. \voiceDown <d g b>-. <g b d>-. \voiceUp <b d f!>4^\ten s |
  <ef g bf>8 <bf ef g> \voiceDown <ef, g bf> <f af d> \voiceUp <af d f>4 <bf ef>8 <bf f'> |
  <ef g bf>8 <bf ef g> \voiceDown <ef, g bf> <g bf df> \voiceUp <bf df f>4 <c e>8 q |
  
  \barNumberCheck 89
  <f af c>8 <c f af> \voiceDown <f, af c> <g bf e> \voiceUp <bf e g>4 <c e>8 q |
  <f af c>8 <c f af> \voiceDown <f, af c> <af c f> \voiceUp <c ef! af>4 <af' c>8 <f af> |
  <f af>8 <ef g> \voiceDown <g, bf> \voiceUp <ef' g>->~  q <d f> \voiceDown <f, af> \voiceUp <d' f>->~ |
  q8 <c ef> \voiceDown <ef, g> \voiceUp <c' ef>->~  q <bf d> \voiceDown <bf, f'> \voiceUp <bf' d>-> |
  r8 \beamPositionsF <bf ef g> \voiceDown <ef, g bf> <f af d> \voiceUp <af d f>4 <bf ef>8 <bf f'> |
  <ef g bf>8 <bf ef g> \voiceDown <df, g bf> <g bf df> \voiceUp <bf f' g>4 <e g bf>8 q |
  <f af df>8 <df f af> \voiceDown <df, f af> <f af df> \voiceUp <df' f af>4 <ef! bff'>8 <df af'> |
  <f af df>8 <df f af> \voiceDown <df, f> <f af> \voiceUp <f' af d> <d f af> \voiceDown <bf, f'> <f' af> |
  
  \barNumberCheck 97
  \voiceUp <af' d>8 <f af d>4 <g bf> <ef bf'> q8 |
  s8 <d g bf>-. \voiceDown <bf, d g>-. <d g bf>-. s2 |
  \voiceUp <bf'' d g>8-. <g bf d>-. \voiceDown <d, g bf>-. <g bf d>-. \voiceUp <g' bf d>4-> <a c>8 <g bf> |
  <fs a d>8-. <d fs a>-. \voiceDown <d, fs a>-. <fs a d>-. \voiceUp <d' fs a>4-> <e g>8 <fs a> |
  \addStaccato {
    <g bf>8 <bf, ef! g> \voiceDown <ef, g> \voiceUp <c' ef>  <f! a> <a, d f> \voiceDown <d, f> \voiceUp <bf' d> |
    <ef g>8 <g, c ef> \voiceDown <c, ef> <ef g> \voiceUp <cs' e a> <a cs e> \voiceDown <a, cs e> <cs e a> |
  }
  s1 |
  \voiceUp <d'' g bf>8-. <bf d g>-. \voiceDown <g, bf d>-. <bf d g>-. \voiceUp <bf' d g>4-> <a f'! a>8-. <g e' g>-. |
  
  \barNumberCheck 105
  <a d f>8-. <f a d>-. \voiceDown <d, f a>-. <f a d>-. \voiceUp <f' a d>4-> <g ef'! g>8-. <f d' f>-. |
  \addStaccato {
    <g c>8 <ef g c> \voiceDown <ef, g> \voiceUp <ef' a>  <f a> <d f a> \voiceDown <f, a> \voiceUp <d' g> |
    <ef g c>8 <c ef g> \voiceDown <c, ef> <ef g> \voiceUp <d' fs a> <a d fs> \voiceDown <d, fs> <fs a> |
  }
  \voiceUp \beamPositionsI <bf d g>-. <g bf d>-. \voiceDown <bf, d g>-. <d g bf>-. \voiceUp <g bf ef>2~ |
  \beamPositionsG q8 <g bf d>-. \voiceDown <bf, d g>-. <d g bf>-. \voiceUp \beamPositionsG <g bf f'>-. <g bf ef> \voiceDown <bf, ef g>-. <ef g bf>-. |
  \voiceUp <g bf d>2. r4 |
  s2. r4 |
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
  s1*4 |
  <fs a d>8-. <d fs a>-. s2. |
  s1*3 |
  
  \barNumberCheck 9
  s1*16 |
  
  \barNumberCheck 25
  s1*2 |
  <fs a d>8-. <d fs a>-. s2. |
  s1*5 |
  
  \barNumberCheck 33
  s1*6 |
  \voiceUp f'4.-\slurShapeI ^( d8 f4. d8 |
  \voiceDown f,4. d8 f4. d8) |
  
  \barNumberCheck 41
  \key b \major
  s4. e8 s2 |
  s4. e8 s2 |
  s4. ds8 s2 |
  s4. d8 s2 |
  s1*4 |
  
  \barNumberCheck 49
  s4. e8 s2 |
  s4. e8 s2 |
  s1 |
  \voiceUp as'!8[-\slurShapeN ( fs \voiceDown ds as!  fs ds as! as,!]) |
  s1*4 |
  
  \barNumberCheck 57
  s4. e''8 s2 |
  s4. e8 s2 |
  s4. ds8 s2 |
  s4. d8 s2 |
  s1*4 |
  
  \barNumberCheck 65
  s4. e8 s2 |
  s4. e8 s2 |
  s1*5 |
  b8 fs' cs' as  fs4\fermata s |
  
  \barNumberCheck 73
  s1*3 |
  s4 <g bf c>4. <bf c>8 s4 |
  s1*4 |
  
  \barNumberCheck 81
  <fs a d>8-. <d fs a>-. s2. |
  s1*7 |
  
  \barNumberCheck 89
  s1*8 |
  
  \barNumberCheck 97
  s1*6 |
  <fs a d>8-. <d fs a>-. s2. |
  s1 |
  
  \barNumberCheck 105
  s1*5 |
  s2. g,8-\slurShapeAA ( bf |
  \voiceUp <g') bf ef>2. \voiceDown g,8-\slurShapeAB ( bf |
  \voiceUp <g') bf d>2. \voiceDown g,8( bf |
  
  \barNumberCheck 113
  f'8[ ef g, bf ef g \voiceUp bf ef)] |
  s1*2 |
  \voiceDown \stemDown g,,8-\slurShapeAC ( d' g d' \voiceUp g2~ |
  g2.)
}

leftHandLower = \relative {
  \partial 4 <d, d'>4 |
  \addStaccato {
    <g, g'> s r <c c'> |
    % First beat, source does not have a staccato
    <d d'> s r <bf bf'> |
    <ef ef'>4 s8 <a, a'>  <d d'>4 s8 <g, g'> |
    <c c'>4 s <a a'> s |
    \voiceTwo <d, d'>4 \oneVoice \stemDown <d' a'>8 <a' d>  <d fs!> <fs a>
  }
  <d a' c>4-> |
  \addStaccato {
    \stemNeutral <g,, g'>4 s r <c c'> |
    <f, f'>4 s r <g g'> |
    <c c'> s8 <f f'>  <bf, bf'>4 s8 <ef ef'> |
    
    \barNumberCheck 9
    <a, a'>4 s <d, d'> s |
  }
  <g g'>4-. s r q |
  q2 r4 q |
  q2 r4 <c, c'> |
  <f f'>2 r4 q |
  q2 r4 <bf bf'> |
  \stemDown <ef ef'>4 s8 \stemUp <af, af'>  \stemDown <d d'>4 s8 \stemUp <g, g'> |
  \stemDown <c c'>4 s8 \stemUp <f, f'> \stemDown <bf bf'>4 s8 r |
  
  \barNumberCheck 17
  \stemNeutral <ef, ef'>2 r4 q |
  <df df'>2 r4 <c c'> |
  <f f'>2 r4 <gf gf'> |
  <f f'>4 s <bf bf'> s |
  <ef, ef'>4_( <ef'' bf'> <g,, g'> <bf' ef g>) |
  <d,, d'>4-. s <d'' bf' d>-> <d a'! c>-> |
  \addStaccato {
    <g,, g'>4 s r <c c'> |
    <d d'>4 s r <bf bf'> |
    
    \barNumberCheck 25
    <ef ef'>4 s8 <a, a'>  <d d'>4 s8 <g, g'> |
    <c c'>4 s <a a'> s |
  }
  \voiceTwo <d, d'>4 \oneVoice \stemDown <d' a'>8-. <a' d>-.  <a d fs!>-. <d fs a>-. <d a' c!>4-> |
  \addStaccato {
    \stemNeutral <g,, g'>4 s r <a a'> |
    <d d'>4 s r <g, g'> |
    <c c'>4 s8 <f f'>  <bf, bf'>4 s8 <ef ef'> |
  }
  <a, a'>4 s <d, d'> s |
  <g g'>4 s r2 |
  
  \barNumberCheck 33
  <g g'>4 s r2 |
  <g g'>4 s r2 |
  g4 s r2 |
  g4 s r2 |
  g4 s r2 |
  b8( g' d' g,  b, g' d' g,) |
  b,8( g' d' g,  b, g' d' g,) |
  \voiceTwo b,8( g' b g  b, g' b g) |
  \section
  
  \barNumberCheck 41
  \key b \major
  \slurUp b,8( fs' b e  b' fs b, fs) |
  b,8( fs' b e  b' fs b, fs) |
  b,8( fs' b ds  b' fss b, fss) |
  b,8( gs' b d  b' cs, b cs,) |
  \oneVoice as8( fs' as cs  b,fs' b fs' |
  gs,8 es' gs b  as, es' gs as |
  \stemDown fs,8 ds' fs as  gs, ds' fs b) |
  cs,8( gs' b ds  fs,, fs' as fs') |
  
  \barNumberCheck 49
  \voiceTwo \slurUp b,,,8-\slurShapeM ( fs' b e  b' fs b, fs) |
  b,8-\slurShapeM ( fs' b e  b' fs b, fs) |
  \voiceThree \beamPositionsH b,8[( b' ds a') \voiceUp a'( fs \voiceDown ds ds,]) |
  as,!4 s2. |
  \oneVoice ds4 s r gs, |
  as4 s r <fs fs'> |
  <b b'>4 s <es, es'> s |
  as4 s <fs' cs' fs>2 |
  
  \barNumberCheck 57
  \voiceTwo \slurUp b,8-\slurShapeM ( fs' b e  b' fs b, fs) |
  b,8-\slurShapeM ( fs' b e  b' fs b, fs) |
  b,8-\slurShapeO ( fs' b ds  b' fss b, fss) |
  b,8( gs' b d  b' cs, b cs,) |
  \oneVoice as8( fs' as cs  b,fs' b fs' |
  gs,8 es' gs b  as, es' gs as |
  \stemDown fs,8 ds' fs as  gs, ds' fs b) |
  cs,8( gs' b ds  fs,, fs' as fs') |
  
  \barNumberCheck 65
  \voiceTwo b,,,8^( fs' b e  b' fs b, fs) |
  b,8^( fs' b e  b' fs b, fs) |
  \oneVoice b,8( b' ds a')  a'( fs ds b) |
  \stemDown e,,8( b' e) d'(  b gs es es,) |
  \stemNeutral fs8( e'! as gs  fs e fss, ds') |
  gs,8( ds' gs fs!  e cs e, es) |
  fs8( cs' e!) r  fs,( cs' e) r |
  \voiceTwo b2~ b4 \oneVoice <b, b'> |
  \section
  
  \barNumberCheck 73
  \key g \minor
  q2 r4 q |
  q2 r4 <c c'> |
  q2 r4 <c, c'>-\tweak X-offset #-2.5 -\tweak Y-offset #-5 \f |
  <c' c'>4 \voiceTwo c'2 <d a'! c>8^. <d, d'>^. |
  \addStaccato {
    \oneVoice <g, g'>4 s r <c c'> |
    <d d'>4 s r <bf bf'> |
    <ef ef'>4 s8 <a, a'>  <d d'>4 s8 <g, g'> |
    <c c'>4 s <a a'> s |
  }
  
  \barNumberCheck 81
  \voiceTwo <d, d'>4 \oneVoice <d' a'>8-. <a' d>-.  <d fs!>-. <fs a> <d a' c!>4-> |
  \addStaccato {
    \oneVoice <g,, g'>4 s r <c c'> |
    <f, f'>4 s r <g g'> |
    <c c'>4 s8 <f f'>  <bf, bf'>4 s8 <ef ef'> |
    <a, a'>4 s <d, d'> s |
  }
  <g g'>4 s r-\tweak X-offset #1.5 -\tweak Y-offset #-3 \p <g g'> |
  q2 r4 q |
  q2 r4 <c, c'> |
  
  \barNumberCheck 89
  <f f'>2 r4 q |
  q2 r4 <bf bf'> |
  <ef ef'>4 s8 <af, af'>  <d d'>4 s8 <g, g'> |
  <c c'>4 s8 <f, f'>  <bf bf'>4 s8 r |
  <ef, ef'>2 r4 q |
  <df df'>2 r4 <c c'> |
  <f f'>2 r4 <gf gf'> |
  <f f'>4 s <bf bf'> s |
  
  \barNumberCheck 97
  \osp #'(-0.5 . 0) <ef, ef'>4( <ef'' bf'> <g,, g'> <bf' ef g>) |
  <d,, d'>4 s <d'' bf' d>-> <d a' c>-> |
  \addStaccato {
    <g,, g'>4 s r <c c'> |
    <d d'> s r <bf bf'> |
    <ef ef'> s8 <a, a'>  <d d'>4 s8 <g, g'> |
    <c c'>4 s <a a'> s |
  }
  \voiceTwo <d, d'>-. \oneVoice <d' a'>8-. <a' d>-. <a d fs!>-. <d fs a>-. <d a' c!>4-> |
  \addStaccato {
    \oneVoice <g,, g'>4 s r <a a'> |
    
    \barNumberCheck 105
    <d d'>4 s r <g, g'> |
    <c c'>4 s8 <f f'>  <bf, bf'>4 s8 <ef ef'> |
    <a, a'>4 s <d, d'> s |
    <g g'>4 s2. |
    g4 s2. |
  }
  r2 g4 s |
  r2 g4 s |
  r2 g4 s |
  
  \barNumberCheck 113
  s4 \voiceTwo g'2.~ |
  \oneVoice \stemDown g8( d' g c, \stemUp g2)~ |
  \stemDown g8( d' g c, \stemNeutral g2)~ |
  \hideNoteHead g8 s2.. |
  r8 d'8( g, d g,)\fermata r\fermata
  \fine
}

leftHand = \relative {
  \global
  \clef bass 
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override TextScript.Y-offset = -0.5
  \partial 4 s4\f |
  s1*8 |
  
  \barNumberCheck 9
  s1 |
  s2. s4\p |
  s1*3 |
  % s2. s4\espressivo |
  s2 s4\< s8\> s\! |
  s4. s8-\tweak shorten-pair #'(0.5 . 0) -\tweak Y-offset #1.5 \> s4\! s16 s8-\tweak Y-offset #1 \> s16\! |
  s4. s8-\tweak shorten-pair #'(0.5 . 0) -\tweak Y-offset #0.5 \> s4\! s16 s8\> s16\! |
  
  \barNumberCheck 17
  s1 |
  \override DynamicTextSpanner.style = #'none
  s2. s4-\tweak Y-offset #-1 \pocoCresc |
  s1*2 |
  s1\cresc |
  s8\sf s s2-\tweak Y-offset #1.5 \< s8 s\! |
  s1\f |
  s1 |
  
  \barNumberCheck 25
  s1*2 |
  s4 s2\< s8 s\! |
  s1*5 |
  
  \barNumberCheck 33
  s1*2 |
  s4 s2-\tweak extra-offset #'(0 . 2.7) \> s8 s\! |
  s2\p s\dim |
  s1 |
  s1-\tweak Y-offset #-1.5 ^\dimMolto |
  s1-\tweak Y-offset #1 \> |
  s2. s4\! |
  
  \barNumberCheck 41
  s1^\ppUnaCorda |
  s1*5 |
  s4 s2\< s8 s\! |
  s2\> s\! |
  
  \barNumberCheck 49
  s1 |
  s2 s4.\< s8\! |
  s4-\tweak Y-offset #2 \> s8\! s-\tweak Y-offset #2.5 \< s4. s8\! |
  s4 s-\tweak Y-offset #2.8 \> s2\! |
  s1*3 |
  s2 s^\dolce |
  
  \barNumberCheck 57
  s1\pp |
  s1*5 |
  s4 s2\< s8 s\! |
  s2\> s\! |
  
  \barNumberCheck 65
  s1^\sempreP |
  s4. s8\< s4. s8\! |
  s4\> s2.\! |
  s2 s^\dolce |
  s1*2 |
  s1-\tweak Y-offset #-1 \dim |
  s2. s4\p |
  
  \barNumberCheck 73
  s1 |
  s2 s\cresc |
  s2 s\f |
  s1 |
  s1\f |
  s1*3 |
  
  \barNumberCheck 81
  s1*5 |
  s4 s2-\tweak extra-offset #'(0 . -0.7) \> s4-\tweak Y-offset #-1 \p |
  s1*2 |
  
  \barNumberCheck 89
  s1 |
  s2 s4\< s8\> s\! |
  s1*3 |
  s2. s4-\tweak Y-offset #-1 \pocoCresc |
  s1*2 |
  
  \barNumberCheck 97
  s1\cresc |
  s8-\tweak Y-offset #-2 \sf s8-\tweak shorten-pair #'(1 . 0) -\tweak Y-offset #1.5 \< s2 s8 s\! |
  s1-\tweak Y-offset #-2 \f |
  s1*3 |
  s4 s2\< s8 s\! |
  s1 |
  
  \barNumberCheck 105
  s1*3 |
  s2-\tweak extra-offset #'(0 . -0.3) \ff s\sf |
  s1 |
  s2 s-\tweak Y-offset #1 \p |
  s1*2 |
  
  \barNumberCheck 113
  s1 |
  s1-\tweak Y-offset #-1 ^\unaCordaMU |
  s1 |
  s4.\> s8\! s2 |
}

tempi = {
  \set Score.tempoHideNote = ##t
  \tempo "Allegro energico" 2 = 88
  \partial 4 s4
  s1*8 |
  
  \barNumberCheck 9
  s1 |
  \tempo 2 = 80 s2 \tempo 2 = 72 s4 \tempo 2 = 88 s |
  s1*6 |
  
  \barNumberCheck 17
  s1*16 |
  
  \barNumberCheck 33
  s1*6 |
  \tempo 2 = 80
  s1 |
  \tempo 2 = 72
  s1 |
  
  \barNumberCheck 41
  s1*7 |
  \tempo 2 = 66 s2 \tempo 2 = 60 s |
  
  \barNumberCheck 49
  \tempo 2 = 72
  s1*7 |
  \tempo 2 = 66 s2 \tempo 2 = 60 s |
  
  \barNumberCheck 57
  \tempo 2 = 72
  s1*7 |
  \tempo 2 = 66 s2 \tempo 2 = 60 s |
  
  \barNumberCheck 65
  \tempo 2 = 72
  s1*6 |
  \tempo 2 = 66
  s1 |
  \tempo 2 = 60 s2 \tempo 2 = 40 s4 \tempo 2 = 60 s |
  
  \barNumberCheck 73
  s1 |
  \tempo 2 = 66
  s1 |
  \tempo 2 = 72
  s1 |
  \tempo 2 = 80
  s1 |
  \tempo 2 = 88
  s1*4 |
  
  \barNumberCheck 81
  s1*5 |
  \tempo 2 = 80 s2 \tempo 2 = 72 s4 \tempo 2 = 88 s |
  s1*2 |
  
  \barNumberCheck 89
  s1*16 |
  
  \barNumberCheck 105
  s1*5 |
  \tempo 2 = 80
  s1*3 |
  
  \barNumberCheck 113
  s1 |
  \tempo 2 = 72 
  s1*2 |
  \tempo 2 = 66
  s1 |
  \tempo 2 = 60 s2 \tempo 2 = 10 s4
}

pedal = {
  \partial 4 s4 |
  s1*8 |
  
  \barNumberCheck 9
  s1*2 |
  s1\sd |
  s2.-\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #-1 \su |
  s2\sd s\su |
  s2.\sd s4-\tweak Y-offset #1 \su |
  s1*2 |
  
  \barNumberCheck 17
  s2\sd s\su |
  s2.-\tweak Y-offset #-1 \sd s4-\tweak Y-offset #-1 \su |
  s2.\sd s4\su |
  s1*5 |
  
  \barNumberCheck 25
  s1*7 |
  s2.\sd s4\su |
  
  \barNumberCheck 33
  s2.\sd s4\su |
  s2.\sd s4\su |
  s2.\sd s4-\tweak Y-offset #2 \su |
  s1-\tweak Y-offset #-2 \sd |
  s2. s4\su |
  s1*3 |
  
  \barNumberCheck 41
  s1^\colPed
  s1*7 |
  
  \barNumberCheck 49
  s1*32 |
  
  \barNumberCheck 81
  s1*5 |
  s2. s4\sd |
  s2-\tag layout \sd -\tag midi \sud s4\su s\sd |
  % Third and fourth beat, source does not have pedal marks
  s2-\tag layout \sd -\tag midi \sud s4\su s\sd |
  
  \barNumberCheck 89
  s2-\tag layout \sd -\tag midi \sud s4\su s\sd |
  s2.-\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #2 \su |
  s1*2 |
  s2\sd s\su |
  s2.-\tweak Y-offset #-1 \sd s4-\tweak Y-offset #-1 \su |
  s2.\sd s4\su |
  s1 |
  
  \barNumberCheck 97
  s1*8 |
  
  \barNumberCheck 105
  s1*3 |
  s2-\tweak Y-offset #-2 \sd s\su |
  s1 |
  s1\sd |
  s1-\tag layout \sd -\tag midi \sud |
  s1-\tag layout \sd -\tag midi \sud |
  
  \barNumberCheck 113
  s1\su |
  s1*2 |
  s1^\senzaPed |
}

forceBreaks = {
  % page 1
  s4 s1*4 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*6 \break
  s1*5 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 3
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 4
  s1*4 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 5
  s1*4 \break
  s1*5 \break
  s1*5 \break
  s1*6 \break
}

balladeThreeNotes =
\score {
  \header {
    title = "Ballade"
    composer = "Johannes Brahms"
    opus = "Opus 118, No.3"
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
      connectArpeggios = ##t
    }  
  }
}

\include "articulate.ly"

balladeThreeMidi =
\book {
  \bookOutputName "ballade-op118-no3"
  \score {
    \keepWithTag midi
    \articulate <<
      \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
      \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
    >>
    \midi {}
  }
}
