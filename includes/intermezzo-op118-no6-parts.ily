%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\language "english"

\include "global-variables.ily"

%%% Positions and shapes %%%

slurShapeA = \shape #'((0 . 0) (0 . 1.5) (0 . 0) (0 . -0.4)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 5.5) (0.2 . 5.5) (0 . 5.5) (0 . 5.5))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . 3))
                      ) \etc
slurShapeD = \shape #'(
                        ((-0.7 . -1.5) (-0.7 . -1.5) (0 . -1.5) (0 . -1.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . -3) (0 . 0) (2.5 . 1) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (-1 . -1) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 1.5) (0 . -0.5) (2 . 0) (2 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeI = \shape #'((-0.2 . 0.2) (0 . 0) (0 . -1) (0 . 0)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . -2) (0 . 1)) \etc

beamPositionsA = \once \override Beam.positions = #'(-1 . -1.5)
beamPositionsB = \once \override Beam.positions = #'(4 . 9)

moveNoteA = \once \override NoteColumn.force-hshift = 2
moveNoteB = \once \override NoteColumn.force-hshift = 0.9

moveAccidentalA = \once \override Accidental.X-offset = 1.5

moveTupletNumberA = \once \override TupletNumber.X-offset = 4

rotateHairpinA = \once \override Hairpin.rotation = #'(12 -1 0)
rotateHairpinB = \once \override Hairpin.rotation = #'(12 -1 0)
rotateHairpinC = \once \override Hairpin.rotation = #'(12 -1 0)

%%% Music %%%

global = {
  \time 3/8
  \key ef \minor
}

rightHandUpper = \relative {
  gf''8.( f16 gf ef |
  gf16 f gf ef f gf |
  f4 ef8~ |
  ef4.) |
  gf,8.^( f16 gf ef |
  gf16 f gf ef f gf |
  f4 ef8~ |
  ef4) <gf' bf>8->(~^\p |
  
  \barNumberCheck 9
  q8. <f a>16 <gf bf> <f af> |
  \voiceOne <d f>16 <ef gf> <df f> <b d> <df f> <c ef>) |
  <bf! df!>4( <a c>8) |
  s4.*5 |
  
  \barNumberCheck 17
  \clef bass <f, f'>4.( |
  q4. |
  <f f'~>4. |
  \voiceFour <f f'>8 q4) |
  \clef treble \oneVoice gf''8.( f16 gf ef |
  gf16 f gf ef f gf |
  f4 ef8~ |
  ef4.) |
  
  \barNumberCheck 25
  gf,8.( f16 gf ef |
  gf16 f gf ef f gf |
  f4 ef8~ |
  ef4) \after 16 \! <gf' bf>8(~^\> |
  q8. <f a>16 <gf bf> <f af> |
  \voiceOne <d f>16 <ef gf> <df f> <b d> <df f> <c ef>) |
  <bf! df!>4( <a c>8) |
  s4. |
  
  \barNumberCheck 33
  s4.*4 |
  \clef bass <f, f'>4.-\slurShapeH ( |
  q4. |
  <f_~ f'~>4. |
  \moveNoteB q4.*1/3 \hideNoteHead af4) |
  
  \barNumberCheck 41
  \clef treble \oneVoice <bf df gf bf>8[ r32 <bf bf'>-. <af af'>-. <gf gf'>-.]
    <df' bf' df>16[ r32 <ef ef'>] |
  <f af df f>8[ r32 <f f'>-. <ef ef'>-. <df df'>-.]  <ef c' ef>16[ r32 af] |
  <df, f bf df>16[ r32 <bf g' bf>]  <c a' c>16[ r32 f]  
    <f df' f>16[ r32 <df bf' df>] |
  <c a' c>8. r32 f-.  <bf, bf'>16-.[ r32 f'-.] |
  <bf, df gf bf>8. r32 f'-.  <bf, bf'>16[ r32 f'-.] |
  <bf, ef gf bf>8 r32 <df df'>-. <c c'>-. <bf bf'>-. <c e g c>8^\ten\noBeam |
  r32 <ef! ef'!>-. <df! df'!>-. <c c'>-. <df f bf df>8^\ten\noBeam r32 
    <bf'' bf'>-. <af! af'!>-. <gf! gf'!>-. |
  <f df' f>16[ r32 <gf ef' gf>]  <df bf' df>16[ r32 <f df' f>]  
    <f, a c f>16[ r32 <c' ef a c>] |
  
  \barNumberCheck 49
  <bf df f bf>8^\ten <bf, df gf bf>32-.\noBeam 
    <bf' bf'>-.[ <af af'>-. <gf gf'>-.]  <df' bf' df>16[ r32 <ef ef'>] |
  <f df' f>8^\ten <f,, bf df f>32-.\noBeam <f'' f'>-.[ <ef ef'>-. <df df'>-.]
    \ottava 1 <f bf df f>16[ r32 <g g'>] |
  <a c f a>8^\ten \ottava 0 <ef,,! a c ef!>32-.\noBeam 
    <f'' f'>([ <ef ef'> <df df'>]  <gf gf'> <ef ef'> <c c'!> <a a'!> |
  <gf gf'>32)\noBeam <f f'>([ <ef ef'> <df df'>]  <gf gf'>8.) <ef ef'>16 |
  \voiceOne gf'8. <f, f'>16( <gf gf'> <ef ef'>) |
  <gf gf'>16( <f f'> <gf gf'> <ef ef'> <f f'> <gf gf'>-.) |
  \oneVoice <ef gf bf ef>8^\ten <gf, cf! ef>32-.\noBeam <ef' ef'>-. <df df'>-.
    <cf cf'>  <gf' ef' gf>16[ r32 <af af'>] |
  <bf gf' bf>8^\ten <gf, bf ef gf>32-.\noBeam <bf' bf'>-. <af af'>-. <gf gf'>-.
    <bf ef gf bf>16[ r32 <c c'>] |
  
  \barNumberCheck 57
  <d f bf d>8^\ten <f,, af! d f>32-.\noBeam <bf' bf'>([ <af af'> <gf gf'>]
    <cf! cf'!> <af af'> <f f'> <d! d'!> |
  <cf cf'>32)\noBeam <bf bf'>([ <af af'> <gf gf'>]  <cf cf'>8)^( <c ef a c> |
  <d f bf d>16-.)\noBeam <ef af! c ef>8 <f af d f>16( <gf bf ef gf> <ef ef'>) |
  \voiceOne <gf gf'>16( <f f'> <gf gf'> <ef ef'> <f f'> <gf gf'>) |
  f'4( ef8~ |
  ef4.*5/6 \hideNoteHead ef,16) |
  \oneVoice gf8.-\slurShapeJ ^( f16 gf ef |
  gf16 f gf ef f gf |
  
  \barNumberCheck 65
  f4 ef8~ |
  ef4) <gf' ef'>8(~ |
  q8. <f d'>16 <gf ef'> <ff df'> |
  <d bf'>16 <ef cf'> <df gf> <bf d> <df f!> <cf ef>) |
  \voiceOne <ff af>8.( g16 <cf, af'> <bff gf'> |
  <g ef'>16 <af ff'> <gf cf> <ef g> <ff af> <cf ff>) |
  <gf'! bf>8.( <f! a>16 <gf bf> <g df'!>) |
  <af cf>8( <g bf>16 <af cf> <a ef'> <bf d>) |
  
  \barNumberCheck 73
  d16\noBeam f[( cs]) af'[( e) f]( |
  \moveNoteA \moveAccidentalA cs!16)[ d] \moveTupletNumberA 
    \tuplet 3/2 { bf[\( cf( g)\)] } af8~ |
  af8.\noBeam \clef bass \oneVoice <bf, d>16( <cf ef> <af cf> |
  <gf bf>16 <f af> <ef gf> <d f> <ef gf> <cf af'>) |
  \voiceOne <bf bf'>4.( |
  q4. |
  q4 <af' cf>8~ |
  q8 <c ef>4) |
  
  \barNumberCheck 81
  \clef treble gf''8.( f16 gf ef |
  <gf, gf'>16 <f f'> <gf gf'> <ef ef'> <f f'> <gf gf'>) |
  \oneVoice \stemUp <f af d f>4( <ef gf bf ef>8~ |
  q8 q4) |
  s4. |
  
}

rightHandLower = \relative {
  \voiceFour 
  s4.*8 |
  
  \barNumberCheck 9
  s4. |
  s4 gf'8-\slurShapeD (~ |
  <ef gf>8. <d f>16 <ef gf> <df f> |
  \oneVoice <b d>16 <c ef> <bf df> <gs b> <bf df> <a c> |
  <c ef>8 <bf df>) s |
  \voiceDown <bf'' df>8.-\slurShapeF ([ <a c>16 \voiceUp <bf df> <gf bf>] |
  \voiceOne <f af!>8 <ef gf>) s |
  s4. |
  
  \barNumberCheck 17
  \clef bass \voiceFour df,8. c16 df bf |
  df16 c df bf c df |
  c4( bf8~ |
  \voiceFour <f bf>8) s4 |
  s4.*4 |
  
  \barNumberCheck 25
  s4.*5 |
  s4 gf'8-\slurShapeG (~ |
  <ef gf>8. <d f>16 <ef gf> <df f> |
  \oneVoice <b d>16 <c ef> <bf df> <gs b> <bf df> <a c> |
  
  \barNumberCheck 33
  <c ef>8 <bf df>) s |
  \voiceDown \after 8 \! <bf'' df>8.([\> <a c>16 \voiceUp <bf df> <gf bf>] |
  \voiceOne <f af!>8 <ef gf>) s |
  s4. |
  \clef bass \voiceFour df,8. c16 df bf |
  df16 c df bf c df |
  c4( bf8~ |
  bf8 af4) |
  
  \barNumberCheck 41
  s4.*8 |
  
  \barNumberCheck 49
  s4.*3 |
  s4 s16 \hideNoteHead ef''~ |
  <gf, a c ef>16 q8 <a c ef> bf16 |
  r16 <df ef>8 <c ef> <af! d>16 |
  s4.*2 |
  
  \barNumberCheck 57
  s4.*3 |
  <df ef>16 q8 <bff df> q16 |
  <gf af c>16 q8 q q16~ |
  q16 q8 <c, gf'> <gf c ef>16 |
  s4.*2 |
  
  \barNumberCheck 65
  s4.*4 |
  <bf' df>8( <af cf>16) s8. |
  s4. |
  <bf, ef>8 s4 |
  s4. |
  
  \barNumberCheck 73
  bf'16 cf!8 d! cf16~ |
  cf16 af8 f16 ef8~\noBeam |
  ef8. s |
  s4. |
  \clef bass gf,8. f16 gf ef |
  gf16 f gf ef f gf |
  df4 ef8~ |
  ef8 ef4 |
  
  \barNumberCheck 81
  \clef treble <ef' bf'>8 <af cf!>4 |
  bf16 cf8 <c ef> <bf df>16 |
  s4.*2 |
  \set tieWaitForNote = ##t
  \voiceDown \tupletOff \tuplet 3/2 { 
    s8 \hideNoteHeads bf,,16_~ ef~ gf~ bf_~ \hideNoteHeadsOff s8. |
  }
  <bf, ef gf bf>4. |
}

rightHand = \relative {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \voiceThree 
  s4.*6 |
  \tupletOff \tuplet 6/4 { 
    a,16 s8  bf16 s8  gf16 s8 |
    f32 gf bf gf' bf, gf  ef gf bf gf' bf, gf  df ef gf ef' gf, ef |
  }
  
  \barNumberCheck 9
  s4.*4 |
  \unsetGrouping
  \clef treble <df''' f>8.-\slurShapeE (_\dolce <c e>16 \voiceUp <df f>
    <bf df> |
  \voiceOne <af! c>8 <gf bf>) s |
  \voiceDown <gf bf>8.( <f a>16 \voiceUp <gf bf> <ef gf> |
  \oneVoice <df f>16 <c ef> <bf df> <a c> <bf df> <gf ef'>) |
  
  \barNumberCheck 17
  \voiceDown f,4.( |
  f4. |
  f4.~ |
  <f bf,>8 \oneVoice <bf af'>4) |
  \voiceThree bf'4 s8 |
  s4.*3 |
  
  \barNumberCheck 25
  s4.*2 |
  \tuplet 6/4 { 
    a,16 s8 bf16 s8 gf16 s8 | 
    f32 gf bf gf' bf, gf  ef gf bf gf' bf, gf  df ef gf ef' gf, ef |
  }
  s4.*4 |
  
  \barNumberCheck 33
  \unsetGrouping
  \clef treble \after 8 \! <df''' f>8.(\> <c e>16 \voiceUp <df f> <bf df> |
  \voiceOne <af! c>8 <gf bf>) s |
  \voiceDown \after 8 \! <gf bf>8.(\> <f a>16 \voiceUp <gf bf> <ef gf> |
  \oneVoice <df f>16 <c ef> <bf df> <a c> <bf df> <gf ef'>) |
  \voiceDown \clef bass \voiceThree f,4. |
  f4. |
  f4.~ |
  f4. |
  
  \barNumberCheck 41
  s4.*5 |
  s8 r32 df'-. c-. bf-. s8 |
  r32 ef!-. df!-. c!-. s8 r32 bf'-. af!-. gf!-. |
  s4. |
  
  \barNumberCheck 49
  s4.*8 |
  
  \barNumberCheck 57
  s4.*4 |
  s16 \clef treble f'8.[ ef8]~ |
  \hideNoteHead ef16\noBeam s8. s8 |
  s4.*2 |
  
  \barNumberCheck 65
  s8 bf,16 s gf s |
  f16 s ef s df s |
  s4.*6 |
  
  \barNumberCheck 73
  s4. |
  s4 cf'8 |
  s4.*6 |
  
  \barNumberCheck 81
  gf'8. f16 gf ef |
  gf16 f gf ef f gf |
  s4.*2 |
  \set tieWaitForNote = ##t
  \voiceTwo \tuplet 3/2 { 
    \hideNoteHeads ef,,16~ ef'~ \hideNoteHeadsOff s s4. |
  }
  <ef, ef'>4.\fermata |
}

leftHandLower = \relative {
  r4 r8 |
  r4 r8 |
  r8 \omit TupletBracket \tuplet 6/4 8 { 
    r32 a,,-\tag midi \p -\slurShapeA ( c ef gf a  c\< ef gf a c ef\! |
  }
  \tupletOff \tuplet 6/4 { gf32 ef c a gf ef } c)\noBeam 
    gf'-\slurShapeB (_\perdendosi ef c \tuplet 6/4 { a gf ef c a gf } |
  ef8) r \tuplet 6/4 { r32^\ppp ef'( gf a c f } |
  \tuplet 6/4 { ef32 gf a c a gf } ef16)\noBeam r 
    \tuplet 6/4 { c'32( a gf ef c bf) } |
  \tuplet 6/4 { 
    \voiceTwo a32-\slurShapeC ( ef' gf c gf ef  bf ef gf bf gf ef
      gf, bf ef bf' ef, bf |
    f16 s8  ef16 s8  df16 s16. \hideNoteHead ef32) |
  }
  
  \barNumberCheck 9
  \oneVoice c16(-\tag midi \pp -\ppSempre ef32 gf  c ef gf c  ef16) r |
  r32 ef,,,( ef' gf  c ef gf c ef8) |
  f,,,16( f'32 a  c ef a c  f,16) r |
  r32 f,,( f' a  c ef f,) r  r f,(\noBeam \tupletOn 
    \tuplet 3/2 { f' bf, bf') } |
  \clef treble s8. s16 \clef bass r32 bf(\noBeam \tuplet 3/2 { bf, gf gf') } |
  \clef treble s8. s16 \clef bass r32 gf(\noBeam \tuplet 3/2 { gf, ef ef') } |
  \clef treble s8. s16 \clef bass r32 ef(\noBeam \tuplet 3/2 { ef, c c' } |
  ef32[ gf c ef] gf16) r r8 |
  
  \barNumberCheck 17
  \unsetGrouping
  \voiceTwo df,8. c16 df bf |
  df16 c df bf c df |
  c4 bf8~ |
  \hideNoteHead bf8 s4 |
  \voiceTwo <ef' gf>4 \oneVoice r8 |
  r4 r8 |
  \groupThirtysecondths.38
  \clef treble r8 r32 gf'( bf df  c-\tag midi \pp -\ppSempre bf a af |
  g32 gf ef df \clef bass c bf a af  g gf ef c) |
  
  \barNumberCheck 25
  a,32( a' c ef  a c \clef treble ef a  c ef gf df' |
  c32 a ef df  c a ef df \clef bass c a ef c) |
  \voiceTwo \tupletOff \tuplet 6/4 { 
    a32( ef' gf c gf ef  bf ef gf bf gf ef  gf, bf ef bf' ef, bf |
    f16 s8 ef16 s8 df16 s16. \hideNoteHead ef32) |
  }
  \oneVoice c16(-\tag midi \pp -\semprePp ef32 gf  c ef gf c  ef16) r |
  r32 ef,,,( ef' gf  c ef gf c ef8) |
  f,,,16( f'32 a  c ef a c  f,16) r |
  r32 f,,( f' a  c ef f,) r  r f,(\noBeam \tupletOn 
    \tuplet 3/2 { f' bf, bf') } |
  
  \barNumberCheck 33
  \clef treble s8. s16 \clef bass r32 bf(\noBeam \tuplet 3/2 { bf, gf gf') } |
  \clef treble s8. s16 \clef bass r32 gf(\noBeam \tuplet 3/2 { gf, ef ef') } |
  \clef treble s8. s16 \clef bass r32 ef(\noBeam \tuplet 3/2 { ef, c c' } |
  ef32[ gf c ef] gf16) r r8 |
  \voiceTwo df,8.( c16 df bf |
  df16 c df bf c df |
  c4 bf8~ |
  bf8 af4) |
  
  \barNumberCheck 41
  \groupThirtysecondths.38
  \oneVoice <gf df'>32-. gf'-. <df gf>-. df'-.  <gf, df'>16 r <gf' bf> r |
  <df, af'>32-. df'-. <af df>-. af'-.  <df, af'>16 r <af' c> r |
  <bf,, f'>32-. bf'-. <f bf>-. f'-.  <f, c'>-. f'-. <c f>-. a'-.
    <bf,, f'>-. bf'-. <bf f'>-. g'-. |
  f,,32-. f'-. <f c'>-. f'-.  f16-. r32 f,-.  bf16-.[ r32 f-.] |
  <gf, df'>32-. gf'-. <df gf>-. df'-.  <gf, df'>16-. r32 f-.
    bf16-.[ r32 f-.] |
  <ef, bf'>32-. ef'-. <bf ef>-. bf'-. \voiceTwo <ef, bf'>16 r \oneVoice 
    c,32-. c'-. <c g'>-. c'-. |
  \voiceTwo <g c>16 r \oneVoice f,32-. f'-. <f bf>-. f'-. \voiceTwo 
    <bf, f'>16 r |
  \oneVoice <f df'>32-. f'-. <f bf>-. ef'-.  <f,, bf>-. f'-. <f bf>-. df'-.
    <f,, a c>-. f'-. <f a c>-. f'-. |
  
  \barNumberCheck 49
  <bf, f'>32-. f-. <f bf>-. bf,-.  <gf, df' gf>32\arpeggio \noBeam bf''-.
    af-. gf-. <gf bf df gf>8 |
  <df' af'>32-. af-. <af df>-. df,-.  <bf, f' bf>\arpeggio \noBeam 
    \clef treble f'''-.[ ef-. df-.] <bf df f bf>8 |
  \clef bass <c f>32-. f,-. <c f>-. f,-.  <f, c' f>32\arpeggio \noBeam f'''( 
    ef df  gf ef c! a |
  gf32)\noBeam f( ef df  gf)\noBeam <ef ef'>( <c c'> <a a'>
    <gf gf'> <ef ef'> <c c'!> <a a'!> |
  \override Beam.auto-knee-gap = 1
  <f f'>16)(\noBeam <f'' a c ef>8 \beamPositionsA q16[ <ef,, ef'>
    <ef'' gf bf>)] |
  \revert Beam.auto-knee-gap
  <a,, a'>16(\noBeam <ef'' gf a df>8 <a, ef' gf c> <bf d af' bf>16-.) |
  <ef gf bf>32-. bf-. <bf ef>-. ef,-.  <cf! gf' cf!>\arpeggio \noBeam ef'-.
    df-. cf-. <cf ef gf cf!>8 |
  <gf' df'>32-. df-. <df gf>-. gf,-.  <ef bf' ef>\arpeggio \noBeam bf''-.
    af-. gf-. <ef gf bf ef>8 |
  
  \barNumberCheck 57
  \clef treble <f' bf>32-. bf,-. \clef bass <f bf>-. bf,-.
    <bf, f' bf>\arpeggio \noBeam bf''( af gf  cf! af f d |
  cf32)\noBeam bf( af gf  cf)\noBeam <bf bf'>( <af af'> <gf gf'>
    <f f'> <ef ef'> <df! df'!> <c c'> |
  <bf bf'>32-.)\noBeam af-\slurShapeI \(( af') gf,(  gf') f,( f') ef,(
    ef') gf,( gf') bff,( |
  bff'16)\)\noBeam <ef gf bff df>8( <gf, bff df gf> <ef, ef'>16) |
  <af af'>16\noBeam \clef treble \voiceTwo <gf'' af c>8( q q16~ |
  \oneVoice <gf af c ef>16 \clef bass <ef gf af c>8 <af, ef' af> <af, af'>16) |
  r4 \omit TupletBracket 
    \tuplet 6/4 { r32 \rotateHairpinA a(\pp\< c gf' a c)\! } |
  r8 \tuplet 6/4 { r32 \rotateHairpinB ef,(\< a c gf' a)\! } r8 |
  
  \barNumberCheck 65
  \tuplet 6/4 { r32 \rotateHairpinC a,(\< c gf' a c)\! } \voiceTwo \tupletOff
    \tuplet 6/4 { bf,( ef gf bf gf ef  gf, bf ef bf' ef, bf | }
  \tuplet 6/4 { 
    f32 gf bf gf' bf, gf  ef gf bf gf' bf, gf  df ef gf ef' gf, ef) |
  }
  \oneVoice cf!16( gf'32 cf  ef gf cf ef  gf,16) r |
  r32 ef,( gf cf  ef gf cf ef  gf,16) r |
  ff,16( cf'32 ff  af cf ff af  cf,16) r |
  r32 af,,( cf ff  af cf ff af  cf,16) r |
  bf,16( gf'32 bf  ef gf bf ef,  bf ef ef' ef,) |
  bf,16( bf'32 ef  af cf ef ef,  bf f' f' f,) |
  
  \barNumberCheck 73
  bf,,32_( bf' d f  af! d f f,  bf, af' af' af, |
  bf,32 f' f' f,  bf, d d' d, \voiceTwo cf ef cf' af |
  \oneVoice ef32 cf af' ef  cf af ef' cf  af f f, f' |
  af8) r r |
  \unsetGrouping
  <gf, gf'>8.-\slurShapeK ( <f f'>16 <gf gf'> <ef ef'> |
  <gf gf'>16 <f f'> <gf gf'> <ef ef'> <f f'> <gf gf'> |
  <f f'>4 <ef ef'>8~ |
  q8 <ef' a>4) |
  
  \barNumberCheck 81
  \voiceTwo <ef bf'>8( \after 16 \< <af! cf!>4 |
  <ef bf'>16 <af cf>8 <a c a'> <bf df bf'>16)\! |
  \oneVoice <bf d f af! bf>4( <bf ef gf bf>8~ |
  q8 <bf, ef bf'>4) |
  \set tieWaitForNote = ##t
  \voiceThree \tuplet 3/2 { 
    \beamPositionsB ef,16^(~ ef'~ bf'~ ef~ gf~ bf~ \voiceUp ef~ gf~ bf~ |
  }
  \oneVoice <ef, gf bf ef>4.)\fermata |
  \bar "|."
}

leftHand = \relative {
  \global
  \clef bass
  \groupThirtysecondths.38
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override TextScript.Y-offset = -0.5
  \override Hairpin.to-barline = ##f
  \override DynamicTextSpanner.style = #'none
  s4.-\tag midi \p -\tweak X-offset #-1 -\tweak extra-offset #'(2 . 0)
    ^\dolente -\tweak X-offset #-1 ^\pSottoVoce  |
  s4.*2 |
  s4 \tuplet 6/4 { s8\> s32 s\! } |
  s4.-\tag midi \pp ^\ppUnaCorda |
  s4 \tuplet 6/4 { s8\> s32 s\! } |
  s8 s4-\alterBroken extra-offset #'(() (0 . 1)) \> |
  s8 \tuplet 6/4 { s8 s32 s\! } s8 |
  
  \barNumberCheck 9
  s4. |
  s4 s8-\tweak Y-offset #1 \> |
  s4.\! |
  s4.*3 |
  s8. s16 s8-\tweak Y-offset #-2.5 \dim |
  s4\> s16 s\! |

  \barNumberCheck 17
  s4.\pp |
  s4.*2 |
  s8 s4-\tweak shorten-pair #'(0 . 1) \> |
  s4.\p |
  s4\< s16 s\! |
  s4\> s8\! |
  s4. |
  
  \barNumberCheck 25
  s4.\pp |
  s4. |
  s8 s4\> |
  s4 s8-\tweak X-offset #0.5 \p |
  s4. |
  s4 s16\> s\! |
  s4.*2 |
  
  \barNumberCheck 33
  s4 s8-\tweak Y-offset #-1 \cresc |
  s4. |
  s4 s16-\tweak Y-offset #-2.5 \dim \tuplet 3/2 { s16 s32\> } |
  s4 s16 s\! |
  s4.\pp |
  s4. |
  s4.\> |
  s8 s4\! |
  
  \barNumberCheck 41
  s4.^\pSottoVoce |
  s4.*4 |
  s4 s8\< |
  s8 s16. s32\! s s16.\f |
  s4. |
  
  \barNumberCheck 49
  s4.\f |
  s8 s32 s16.\crescSempre s8 |
  s8 s32 s16.\f s8 |
  s4. |
  s4.\ff |
  s4. |
  s4.^\piuF |
  s4. |
  
  \barNumberCheck 57
  s4. |
  s4 s8\cresc |
  s32 s16.\< s8 s16. s32\! |
  s8.\ff s8\< s16\! |
  s4\sff s16 s\> |
  s4 s16 s\! |
  s4.\p |
  s4.\< |
  
  \barNumberCheck 65
  \tuplet 6/4 { s8 s32 s32\! } s8 s-\tweak Y-offset #-1 \> |
  s4 s8\! |
  s4.*2 |
  s4.-\tweak X-offset #-1 ^\dolce |
  s4. |
  s8. s-\tweak Y-offset #1 \< |
  s4. |
  
  \barNumberCheck 73
  s8 s16\! s8.-\tweak Y-offset #0.5 \f |
  s4 s8\fp\> |
  s8. s16\p s8\dim |
  s4. |
  s4.-\tweak X-offset #0 \pp |
  s4.*3 |
  
  \barNumberCheck 81
  s8.\pp s^\crescMU |
  s4. |
  s4.\sff\> |
  s8 s4\! |
  s4.\p |
}

tempi = {
  \set Score.tempoHideNote = ##t
  \tempo "Andante, largo e mesto" 8 = 56
  s4.*40 |
  
  \barNumberCheck 41
  \tempo 8 = 66
  s4.*16 |
  
  \barNumberCheck 57
  s4.*6 |
  \tempo 8 = 56
  s4.*2 |
  
  \barNumberCheck 65
  s4.*16 |
  
  \barNumberCheck 81
  s4.*4 |
  \tempo "Lento" 8 = 40
  s8 \tempo 8 = 36 s \tempo 8 = 32 s |
  s4. |
}

pedal = {
  s4.*2 |
  s8 \tuplet 6/4 { s32 s-\tweak Y-offset #-3 \sd s8 } s |
  s8 s4\su |
  s4 \tuplet 6/4 { s32 s\sd s8 } |
  s8.-\tag layout \sd -\tag midi \sud s16\su 
    \tuplet 6/4 { s8\sd s32 s-\tweak Y-offset #-1 \su } |
  s4.*2 |
  
  \barNumberCheck 9
  s4-\tweak Y-offset #-3 \sd s16 s\su |
  s32 s16.-\tweak Y-offset #-3 \sd s8 s\su |
  s4. |
  s4 s16 \tuplet 3/2 { s16 s32\sd } |
  s8. s16-\tweak Y-offset #3 \su s \tuplet 3/2 { s16 s32\sd } |
  s8. s16\su s \tuplet 3/2 { s16 s32-\tweak Y-offset #-4 \sd } |
  s8. s16\su s \tuplet 3/2 { s16 s32-\tweak Y-offset #-4 \sd } |
  s8. s\su |
  
  \barNumberCheck 17
  s4.*8 |
  
  \barNumberCheck 25
  s4.\sd |
  s4 s16. s32-\tweak Y-offset #1 \su |
  s4.*2 |
  s4-\tweak Y-offset #-2 \sd s16 s\su |
  s32 s16.\sd s8 s-\tweak Y-offset #3 \su |
  s4. |
  s4 s16 \tuplet 3/2 { s16 s32-\tweak Y-offset #1 \sd } |
  
  \barNumberCheck 33
  s8. s16\su s \tuplet 3/2 { s16 s32-\tweak Y-offset #-2 \sd } |
  s8. s16\su s \tuplet 3/2 { s16 s32-\tweak Y-offset #-3 \sd } |
  s8. s16\su s \tuplet 3/2 { s16 s32-\tweak Y-offset #-3 \sd } |
  s8. s\su |
  s4.*4 |
  
  \barNumberCheck 41
  s4-\tweak Y-offset #-2 \sd s8\su |
  s4\sd s8\su |
  s16.\sd s32\su  s8\sd s16.\sud s32\su |
  s8.-\tweak Y-offset #-1.75 \sd s\su |
  s8.-\tweak Y-offset #-1 \sd s\su |
  s8.-\tweak Y-offset #-2 \sd s16\su s8-\tweak Y-offset #-3.75 \sd |
  s16 s\su s8.-\tweak Y-offset #-1 \sd s16\su |
  s4. |
  
  \barNumberCheck 49
  s8\sd s-\tag layout \sd -\tag midi \sud s\su |
  s8\sd s-\tag layout \sd -\tag midi \sud s\su |
  s8\sd s-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud 
    s-\tweak Y-offset #1 \su |
  s4.*3 |
  s8\sd s-\tag layout \sd -\tag midi \sud s\su |
  s8\sd s-\tag layout \sd -\tag midi \sud s\su |
  
  \barNumberCheck 57
  s8\sd s-\tag layout \sd -\tag midi \sud s\su |
  s4.*2 |
  s4\sd s16 s\su |
  s4.\sd |
  s4. |
  s4 s8-\tweak X-offset #-1.5 \su |
  s4. |
  
  \barNumberCheck 65
  s4.*2 |
  s4-\tweak Y-offset #-1 \sd s16 s\su |
  s32 s16.\sd s8. s16\su |
  s4\sd s16 s\su |
  s32 s16.-\tweak Y-offset #-2 \sd s8. s16\su |
  s4\sd s16. s32\su |
  s4\sd s16.-\tag layout \sd -\tag midi \sud s32\su |
  
  \barNumberCheck 73
  s4.\sd |
  s8 s16. s32\su s8\sd |
  s4 s8\su |
  s4.*5 |
  
  \barNumberCheck 81
  s4.*4 |
  s4.\sd |
}

forceBreaks = {
  % page 1
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\pageBreak
  
  % page 2
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 5 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\pageBreak
  
  % page 3
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 5 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 3 { s4.\noBreak } s4.\pageBreak
  % s4.*4 \break
  % s4.*6 \break
  % s4.*4 \break
  % s4.*4 \pageBreak
  
  % page 4
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 4 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 2 { s4.\noBreak } s4.\pageBreak
  % s4.*4 \break
  % s4.*4 \break
  % s4.*5 \break
  % s4.*3 \pageBreak
  
  % page 5
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 3 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 5 { s4.\noBreak } s4.\break \noPageBreak
  \repeat unfold 5 { s4.\noBreak } s4.\pageBreak
  % s4.*4 \break
  % s4.*4 \break
  % s4.*6 \break
}

intermezzoSixNotes =
\score {
  \header {
    title = "Intermezzo"
    composer = "Johannes Brahms"
    opus = "Opus 118, No.6"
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
  \layout {}
}

\include "articulate.ly"

intermezzoSixMidi =
\book {
  \bookOutputName "intermezzo-op118-no6"
  \score {
    \keepWithTag midi
    \articulate <<
      \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
      \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
    >>
    \midi {}
  }
}
