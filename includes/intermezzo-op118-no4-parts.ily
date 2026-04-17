%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\language "english"

\include "global-variables.ily"
\include "spline-sandwitch.ily"

%%% Positions and shapes %%%

slurShapeA = \shape #'((0 . 0) (0 . -0.25) (0 . 0.5) (0 . 1)) \etc
slurShapeB = \shape #'((0 . 1.75) (0 . -2) (0 . -1) (0 . 1)) \etc
slurShapeC = \shape #'(
                        ((0 . 1.25) (0 . 0) (0 . 0) (0 . 0.75))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 2))
                        ((0 . -1) (0 . -2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 3) (0 . 0) (0 . -1) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0.25) (0 . 0) (-2 . 0) (0 . 2))
                        ((0 . 1) (0 . 2) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeH = \shape #'((0.25 . 0.5) (0 . 0.5) (0 . 1) (0.5 . 1)) \etc
slurShapeI = \shape #'((0.25 . 0) (0 . 0) (0 . 0.25) (0.25 . 0.5)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeK = \shape #'(
                        ((0.25 . -0.5) (0 . -1.5) (0 . -2.5) (-0.25 . -4))
                        ((0 . 2) (0 . 1.5) (0 . 1) (0 . 0))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 1) (0 . 0) (0 . -1.5))
                      ) \etc
slurShapeM = \shape #'((0 . -2) (-1 . -5.5) (0 . 0) (0 . -2)) \etc
slurShapeN = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (-0.25 . 2.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'((0 . 0) (2 . -0.5) (0 . 7) (0 . 2.5)) \etc
slurShapeP = \shape #'((0 . 0) (2 . -0.5) (0 . 7) (0 . 2.5)) \etc
slurShapeQ = \shape #'((0 . 0) (2 . -0.5) (0 . 7) (0 . 2.5)) \etc
slurShapeR = \shape #'((-0.75 . -1.25) (0 . 1) (0 . 0) (0 . -2.5)) \etc
slurShapeS = \shape #'((0 . 0) (0 . 0) (0 . -0.5) (0 . 2)) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                     ) \etc
tieShapeB = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                     ) \etc

moveAccidentalA = \once \override Accidental.X-offset = #-1

moveBracketA = \once \override Score.Arpeggio.extra-offset = #'(0.6 . 0)

moveNoteA = \once \override NoteColumn.force-hshift = #0.25

moveRestA = \once \override Rest.extra-offset = #'(0 . 1)

beamPositionsA = \once \override Beam.positions = #'(4 . 4)

%%% Music %%%

global = {
  \time 2/4
  \key f \minor
}

rightHandUpper = \relative {
  \voiceOne 
  \partial 4 \after 8 \! c''4~^\> |
  c8 r \after 8 \! c4~^\> |
  c8 r \after 8 \! f4~^\> |
  f8 r g,4~ |
  g8 r c4~ |
  c8 r c4-\tieShapeA ~ |
  c8 r g'4~ |
  g8 r c,8( f) |
  ef4 d8( c) |
  
  \barNumberCheck 9
  \tuplet 3/2 { ef8( f ef) } d( c) |
  \tuplet 3/2 { bf!8( c af) } g( f) |
  g4.^\> r8 |
  \after 8. \p r4 \after 8 \! c4-\tieShapeB ~^\> |
  c8 r \after 8 \! c4~^\> |
  c8 r \after 8 \! f4~^\> |
  f8 r g,4~ |
  g8 r \oneVoice \tupletOff \tuplet 3/2 { c8( c, c' } |
  
  \barNumberCheck 17
  df,!8) r \tuplet 3/2 { d'( d, d' } |
  \tupletOn \tuplet 3/2 { ef,8) r ef'-\slurShapeC ( } \tupletOff 
    \tuplet 3/2 { g, g' bf, } |
  \tuplet 3/2 { bf'[ df,! af' c, g' bf,] } |
  <a c>8) r \tuplet 3/2 { f'( f, f' } |
  ef,!8) r \tuplet 3/2 { df'( df, df' } |
  \tuplet 3/2 { 
    c,8) r gf''(  gf, f' f, |
    c'8[ ef, df'  df, g! bf,] |
  }
  af'8) r \tuplet 3/2 { af'8( af, af' } |
  gf,8) r \tuplet 3/2 { ff'( ff, ff' } |
  \tuplet 3/2 { 
    ef,8) r a'-\slurShapeD (  a, gs' gs, |
    ds'8[ fs, e'  e, as cs,] |
  }
  b'8) r \tuplet 3/2 { <fs' a>( ds a } |
  \tuplet 3/2 { 
    fs8) r \osp #'(0 . -3.5) <es' gs>(  <fs a> ds a |
    fs8) r <fs' a>(  <e g!> c <fs,! a> |
    <e g>) r <fs' a>(  <e g> c <fs, a> |
  }
  \undo \omit TupletNumber \tuplet 3/2 4 { 
    <e g>8) r <fs a>(  <e g> bf!) r |
    
    \barNumberCheck 33
    r4 <ef! g>8(  <df! f!> af!) r |
  }
  \tupletOff \tuplet 3/2 { 
    r4 ef'8(  <af, df> f) r |
    r4 c'8(  <af cf> f) \staffDown \voiceTwo c,!8-\slurShapeG ^(\noBeam |
  }
  \undo \omit TupletNumber 
  \tuplet 3/2 4 { <df f>8[ af'] \voiceOne cf  df[ f] \voiceTwo af } |
  \tupletOff \tuplet 3/2 { cf8[ df] \staffUp \voiceOne f  af bf^\< b~\! | }
  \override Hairpin.to-barline = ##f
  \after 8 \! b4~^\> \undo \omit TupletNumber \tuplet 3/2 { b4) c!8~^\< } |
  \after 8 \! c2~^\> |
  c8 r \after 8 \! c4~^\> |
  
  \barNumberCheck 41
  c8 r \after 8 \! f4~^\> |
  f8 r g,4~ |
  g8 r c4~ |
  c8 r c4~ |
  c8 r f,4~ |
  f8 r g4~ |
  g8 r \oneVoice c,4~ |
  c2~ |
  
  \barNumberCheck 49
  c8 r c'4~ |
  c2~ |
  c8 r <ef,! af! c>4~ |
  \bar "||"
  q8 r \clef bass c,4~ |
  c8 r \clef treble <f' af df!>4~ |
  q8 r8 \clef bass bf,,4~ |
  bf8 r \clef treble <af'' df f>4~ |
  q8 r \clef bass ef,,4~ |
    
  \barNumberCheck 57
  ef8 r \clef treble <g''bf ef>4(~ |
  <g bf df>8) r \clef bass af,,4~ |
  af8 r \clef treble <af'' c>4( |
  <gf ef'>8) r \clef bass af,,4~ |
  af8 r \clef treble <f'' af>4^(~ |
  <f df'>8) r \clef bass af,,4~ |
  af8 r \clef treble <df' ff bf>4^(~ |
  <df ff g>8) r \clef bass af,4~ |
  
  \barNumberCheck 65
  af8 r \clef treble <df' g bf>4( |
  ef8) r \clef bass af,,4~ |
  af8 r \clef treble <gs'' b>4(^~ |
  <e b'>8) r \clef bass gs,,4~ |
  gs8 r \clef treble <cs' a'>4(~ |
  <e a>8) r \clef bass fs,,4~ |
  fs8 r \clef treble <e'' cs'>4_(~ |
  \stemUp <a cs>8) r \clef bass b,,4~ |
  
  \barNumberCheck 73
  b8 r \clef treble <ds'\=1( b'-\slurShapeH \=2^(>4 |
  <fs\=1) a\=2)>8 r \clef bass e,,4~ |
  e8 r \clef treble <g'! e' g!>4(~ |
  \moveAccidentalA <c! e g>8) r \clef bass e,,4~ |
  e8 r \clef treble <a' f'!>4(^~ |
  <c f>8) r \clef bass d,,4~ |
  d8 r \clef treble <c'' a'>4(^~ |
  <f a>8) r \clef bass g,,4~ |
  
  \barNumberCheck 81
  g8 r \clef treble <b'-\slurShapeJ \=1( g'-\slurShapeI \=2^(>4 |
  % First beat, source has df, but see left hand
  <d\=1) f\=2)>8 r \clef bass c,,4~ |
  c8 r \clef treble \stemNeutral <g''' c e>4(_~ |
  <bf! e g>8) r \clef bass c,,4~ |
  c8 r \clef treble <f' a c>4(_~ |
  <a c f>8) r \clef bass c,,4~ |
  c8 r \clef treble <f' af! d>4(~ |
  <f af b>8)^\calando r \clef bass c,4~ |
  
  \barNumberCheck 89
  c8 r \clef treble <b' d af'!>4^(~ |
  <b d f>8) r \clef bass c,,4~ |
  c8 r \clef treble <g''' c e>4( |
  <bf! df! g>4) \voiceOne f'8-.( e-.) |
  g4( c,) |
  f4-> df8-.( bf-.) |
  g4 <f d' f>4->~ |
  <d' f>2 |
  
  \barNumberCheck 97
  s4 \oneVoice <af f' af>4->~ |
  \voiceOne <f' af>2 |
  s4 c'4->~ |
  c8 r \clef bass c,,4->~ |
  c8 r \clef treble f'4->~ |
  f8 r \clef bass g,,4->~ |
  g8 r \clef treble c'4->~ |
  c8 r f4->~ |
  
  \barNumberCheck 105
  f8 r c'4~ |
  \oneVoice <f, af c>4 f8\(( bf) |
  \voiceOne af4 g8( f)\) |
  \undo \omit TupletNumber \tuplet 3/2 { af8-\slurShapeB \(( bf af) } g( f) |
  \tuplet 3/2 { <bf, ef>8( f' <af, df>) } <g c>( <f bf>)\) |
  c'4.-\slurShapeL ( r8 |
  r4 f->-\tweak extra-offset #'(-2.25 . -4) ^\f |
  f,4-> f'-> |
  
  \barNumberCheck 113
  f,4-> f'-\insideSlur -> |
  f,4-> f'-\insideSlur ->~ |
  f4) g8( af) |
  f8([ c) f-.( g-.] |
  af8-.[\arpeggio g-.) f( c)] |
  c4-> c,->-\slurShapeN ( |
  r4 f-> |
  f,4-> f'-> |
  
  \barNumberCheck 121
  f,4-> f'-> |
  f,4-> f'-\insideSlur ->~ |
  f4) g8( af |
  f4) e'8( f |
  c4->) \osp #'(0 . -2) b'8( c |
  af,4->) r8 e''-\slurShapeR \((~ |
  \tupletOff \tuplet 3/2 { e8 f) df } bf \moveRestA r |
  bf,8 r \oneVoice \tuplet 3/2 { bf,8\) r r } |
  
  \barNumberCheck 129
  R2 |
  <c a' c>2~ |
  q2 |
  <c' a' c>2~ |
  q2\fermata |
  \bar "|."
}

rightHandLower = \relative {
  \voiceFour 
  \partial 4 \tuplet 3/2 { af'8-\slurShapeA ( f af } |
  g8) r \tupletOff \tuplet 3/2 { af8( f af } |
  e8) r \tuplet 3/2 { c'( af c } |
  df8) r \tuplet 3/2 { d,( f d } |
  e8) r \tuplet 3/2 { g( e g } |
  af8) r \tuplet 3/2 { bf( g bf } |
  af8) r \tuplet 3/2 { c( g c } |
  ef8) r c4 |
  a4 a |
  
  \barNumberCheck 9
  g4 g |
  f8 ef d c |
  ef8( d) \tuplet 3/2 { c( e g } |
  \tuplet 3/2 { bf8 g bf  af f af } |
  g8) r \tuplet 3/2 { af( f af } |
  e8) r \tuplet 3/2 { c'( af c } |
  df8) r \tuplet 3/2 { d,( f d } |
  e8) r s4 |
  
  \barNumberCheck 17
  s2*16
  
  \barNumberCheck 33
  s2*2 |
  s4 \tuplet 3/2 { s4 \oneVoice r8 } |
  s2 |
  \tuplet 3/2 { s4 \staffDown \oneVoice r8 } \undo \omit TupletNumber
  \tuplet 3/2 { 
    r4
    % See spline-sandwich.ily
    \once \override Slur.stencil = #slur::stencil-from-anchors
    f,,8 _( 
  } |
  \tupletOff \tuplet 3/2 { 
    \tweak NoteHead.details.anchor #'(-2 . -1) % x, y
    af8 
    \tweak NoteHead.details.anchor #'(-2 . -2.5)
    df f  
    \tweak NoteHead.details.anchor #'(0 . -1.25) 
    af \voiceUp df 
    \tweak NoteHead.details.anchor #'(0 . -5.5)
    f 
  } |
  \tweak Stem.details.anchor #'(0 . -2.5)
  af4~ \tuplet 3/2 { 
    \tweak Stem.details.anchor #'(-1 . -3.5)
    af8 f 
    \tweak Stem.details.anchor #'(0 . -3.5)
    af 
  } |
  \once \override Stem.details.anchor = #'(0 . -2)
  g8) r \tuplet 3/2 { af8( f af } |
  
  \barNumberCheck 41
  e8) r \tuplet 3/2 { c'( af c } |
  df8) r \tuplet 3/2 { d,8( f d } |
  e8) r \tuplet 3/2 { g8( e g } |
  af8) r \tuplet 3/2 { bf8( g bf } |
  af8) r \tuplet 3/2 { af,8( c af } |
  c8) r \tuplet 3/2 { b8( d b } d) r s4 |
  s2 |
  
  \barNumberCheck 49
  s2*40 |
  
  \barNumberCheck 89
  s2*5 |
  s4 f-> |
  df8-.( bf-.) s4 |
  <f d' f>2->~ |
  
  \barNumberCheck 97
  \oneVoice q4 s4 |
  \voiceFour <af f' af>2->~ |
  \oneVoice q4 \voiceFour \tuplet 3/2 { <f'' af>8( c <f af> } |
  <g bf>8) r \clef bass \tuplet 3/2 { <f,, af>( c <f af> } |
  <e g>8) r \clef treble \tuplet 3/2 { <af' c>( f <af c> } |
  <bf df>8) r \clef bass \tuplet 3/2 { <d,, f>( g, <d' f> } |
  e8) r \clef treble \tuplet 3/2 { <e' g bf!>( c <e g bf> } |
  <f a>8) r \tuplet 3/2 { <a c ef!>( f <a c ef> } |
  
  \barNumberCheck 105
  <bf df>8) r \tuplet 3/2 { <f' af!>( c <f af>)~ } |
  \hideNoteHead <f af>4 s |
  s2 |
  s4 c4 |
  s2 |
  af8 g \tuplet 3/2 { f a c } |
  \tuplet 3/2 { 
    ef!8 c ef  d b d |
    ef8 c ef  d b d |
  
    \barNumberCheck 113
    ef c ef  df! bf! df |
    c8 a c  df bf df |
  }
  <f, b>2 |
  g8([ af) f-\slurShapeM ^( \voiceDown c)] |
  \voiceUp f[\arpeggio g af g] |
  f8( c) \undo \omit TupletNumber \tuplet 3/2 { f, a c } |
  \tupletOff \tuplet 3/2 { 
    ef!8 c ef  d b d |
    ef8 c ef  d b d |
    
    \barNumberCheck 121
    ef8 c ef  df! bf! df |
    c8 a c  df bf df |
  }
  <f, b>2 |
  g8-\slurShapeO ( af \voiceDown f4) |
  \voiceUp e'8-\slurShapeP ( f \voiceDown c4->) |
  \voiceUp b'8-\slurShapeQ ( c \voiceDown af,4->) |
  \voiceUp \tupletOff 
  << 
    { 
      \tuplet 3/2 { 
        r8 r e''(~ \voiceThree \beamPositionsA \moveNoteA e f) df |
      }
      s2 |
    } 
    \new Voice { 
      s4 \voiceFour \tupletOff \tuplet 3/2 { s4 fs,8~( } |
      \tuplet 3/2 { fs8 g) \crossStaffBracket df\arpeggio } s4 |
    } 
  >>
  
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
  \partial 4 s4 |
  \after 8 \! c'4.^\> r8 |
  \after 8 \! c4.^\> r8 |
  \after 8 \! f4.^\> r8 |
  g,4. r8 |
  c4. r8 |
  c4. r8 |
  g'4. r8 |
  c,8( f) ef4 |
  
  \barNumberCheck 9
  d8( c) \tuplet 3/2 { ef( f ef) } |
  d8( c) \tuplet 3/2 { bf!( c af) } |
  g8( f) g4~ |
  g8 r r4 |
  \after 8 \! c4.^\> r8 |
  \after 8 \! c4.^\> r8 |
  \after 8 \! f4.^\> r8 |
  g,4. r8 |
  
  \barNumberCheck 17
  s2*7 |
  \tupletOff \tuplet 3/2 { c,8 s4 } s |
  
  \barNumberCheck 25
  s2*8 |
  
  \barNumberCheck 33
  s2*6 |
  s4 c'~ |
  c4. r8 |
  
  \barNumberCheck 41
  \after 8 \! c4.^\> r8 |
  \after 8 \! f4.^\> r8 |
  g,4. r8 |
  c4. r8 |
  c4. r8 |
  f,4. r8 |
  g4. r8 |
  s2 |
  
  \barNumberCheck 49
  s2*8 |
  
  \barNumberCheck 57
  s2 |
  ef'4( df8) s |
  s2*6 |
  
  \barNumberCheck 65
  s2*24 |
  
  \barNumberCheck 89
  s2*3 |
  e4( \voiceUp g) |
  \voiceDown f8-.( e-.) \voiceUp g4-\slurShapeK ^( |
  \voiceDown c,4) s |
  s4 g~ |
  \hideNoteHead g4 s |
  
  \barNumberCheck 97
  s2*3 |
  \clef treble c'4.-> r8 |
  \clef bass c,,4.-> r8 |
  f'4.-> r8 |
  g,,4.-> r8 |
  c'4.-> r8 |
  
  \barNumberCheck 105
  f4.-> s8 |
  s2 |
  f8( \voiceUp bf) af4 |
  g8 \voiceDown f \clef treble \undo \omit TupletNumber 
    \tuplet 3/2 { af( bf af) } |
  \voiceUp g \voiceDown f \tuplet 3/2 { ef( f df) } |
  c8( bf) << { c4 } \\ { a8^( g) } >> |
  f8( a) \tupletOff \tuplet 3/2 { b( d b) } |
  \tuplet 3/2 { 
    c8( ef c)  b( d b) |
    
    \barNumberCheck 113
    c8( ef c)  bf!( df bf) |
    a8( c a)  f( bf f) |
  }
  s2*2 |
  s4 \tuplet 3/2 { f8( c' <e, bf'>) } |
  <c f af>8( <bf e g>) <a c>( <g bf> |
  a4) b( |
  c4 b |
  
  \barNumberCheck 121
  c4 bf! |
  % First beat, source has the natural on the f in the lower voice
  a4 bf) |
  s2*5 |
  \tuplet 3/2 { 
    s4 \crossStaffBracket \moveBracketA fs'8(~\arpeggio  fs g df) |
  }
  
  \barNumberCheck 129
  <c f a>2~ |
  q2 |
  \oneVoice q2~ |
  q2~ |
  \voiceThree q2\fermata |
}

leftHandLower = \relative {
  \partial 4 r4 |
  \voiceTwo \tuplet 3/2 { e8( g e } f) r |
  \tupletOff \tuplet 3/2 { g8( bf g } af) r |
  \tuplet 3/2 { g8( bf g } b) r |
  \tuplet 3/2 { c,8( c' c, } bf'!) r |
  \tuplet 3/2 { f8( af f } e) r |
  \tuplet 3/2 { f8( af f } ef!) r |
  \tuplet 3/2 { af8( c af } a) r |
  f4 fs |
  
  \barNumberCheck 9
  g4 g |
  g4 g |
  g,4 e'8( d |
  c8[ e f d)] |
  \tuplet 3/2 { e8( g e } f) r |
  \tuplet 3/2 { g8( bf g } af) r |
  \tuplet 3/2 { g8( bf g } b) r |
  \tuplet 3/2 { c,8( c' c, } bf'!) r |
  
  \barNumberCheck 17
  \oneVoice \tuplet 3/2 { bf,8( bf' bf, } af'8) r |
  \tuplet 3/2 { 
    bf,8([ g' g, ef' ef, df'!] |
    e,8[ g' f, af' c, e)] |
  }
  \tuplet 3/2 { f,8( f' f, } gf') r |
  \tuplet 3/2 { g,!( g'! g, } af'8) r |
  \tuplet 3/2 { 
    af,!8([ a' af,!  bf' af, af'] |
    gf,8[ af' f,  af ef df']) |
  }
  \voiceTwo \tuplet 3/2 { af8( af' af, } bff') \oneVoice r |
  
  \barNumberCheck 25
  \tuplet 3/2 { bf,!8( bf' bf, } cf') r |
  \tuplet 3/2 { 
    b,8-\slurShapeE ([ b' b,  c'! b, b'] |
    \stemDown a,8[ b' gs,  b fs e']) |
    <b ds>8( fs' b  ds) r <c,! e>8( |
    <b ds>8 fs' b  ds) r \stemNeutral \osp #'(-1 . 0) <b, ds>( |
    <c e> a' <b ds>  <c e>) r \osp #'(-1 . 0) <b, ds>( |
    <c e> g' <b ds>  <c e>8) r <b, ds>-\slurShapeF ( |
  }
  \tuplet 3/2 { <c e>8 bf'!) r } \undo \omit TupletNumber \tupletUp 
    \tuplet 3/2 { r4 <c, e>8( } |
  
  \barNumberCheck 33
  \tupletOff \tuplet 3/2 { <df! f> af'!) r  r4 g,8( } |
  \tuplet 3/2 { 
    <af df>8 f') r  r4 e,8( |
    <f af>8 df') r  r4 s8 |
  }
  s2*2 |
  s4 \oneVoice r8 af_( |
  \voiceTwo \tuplet 3/2 { c!8[ f\< af  c\> af f)]\! }
  \tuplet 3/2 { e8( g e } f) r |
  
  \barNumberCheck 41
  \tuplet 3/2 { g8( bf g } af) r |
  \tuplet 3/2 { g8( bf g } b) r |
  \tuplet 3/2 { c,8( c' c, } bf'!) r |
  \tuplet 3/2 { f8( af f } e) r |
  \tuplet 3/2 { f8( af f } df) r |
  \tuplet 3/2 { d8( af d } g,) r |
  \tuplet 3/2 { c8( f c } e) r |
  \oneVoice c2~ |
  
  \barNumberCheck 49
  c4. r8 |
  c'2~ |
  c4. r8 |
  <ef,! af! c>4. r8 |
  c,4. r8 |
  <f' af df>4. r8 |
  bf,,4. r8 |
  <af'' df f>4. r8 |
  
  \barNumberCheck 57
  ef,,4. r8 |
  \voiceTwo <g'' bf>4. \oneVoice r8 |
  af,,4. r8 |
  <af'' c>4( <gf ef'>8) r |
  af,,4. r8 |
  <f'' af>4(_~ <f df'>8) r |
  af,, 4. r8 |
  <df' ff bf>4(~ <df ff g>8) r |
  
  \barNumberCheck 65
  af,4. r8 |
  <df' g bf>4( ef8) r |
  af,,4. r8 |
  <gs'' b>4_(~ <e b'>8) r |
  gs,,4. r8 |
  <cs' a'>4_(~ <e a>8) r |
  fs,,4. r8 |
  <e'' cs'>4_(~ <a cs>8) r |
  
  \barNumberCheck 73
  b,,4. r8 |
  <ds'\=1_( b'\=2(>4 <fs\=1) a\=2)>8 r |
  e,,4. r8 |
  <g' e'>4(^~ \stemUp <c e>8) r |
  e,,4. r8 |
  <a' f'!>4_(~ \stemNeutral <c f>8) r |
  d,,4. r8 |
  <c'' a'>4_(~ <f a>8) r |
  
  \barNumberCheck 81
  g,,4. r8 |
  <b'\=1_( g'\=2(>4 <d\=1) f\=2)>8 r |
  c,,4. r8 |
  <g''' c e>4(_~ <bf! e g>8) r |
  c,,4. r8 |
  <f' a c>4(_~ <a c f>8) r |
  c,,4. r8 |
  <f' af! d>4(~ <f af b>8) r |
  
  \barNumberCheck 89
  c,4. r8 |
  <b' d af'!>4(~ <b d f>8) r |
  c,,4. r8 |
  \voiceTwo \tuplet 3/2 { e'''8( bf! g)  \oneVoice bf,,( bf' df) } |
  \voiceTwo <g bf df>4 \oneVoice \tuplet 3/2 { af,,!8( af' c) } |
  \voiceTwo af'4 \oneVoice \tuplet 3/2 { bf,,8( bf' df) } |
  bf4 \voiceTwo <b d>~ |
  <b d g>4 \oneVoice b,16( g' b d |
  
  \barNumberCheck 97
  f16 g d' f) <c, f c'>4~ |
  q4 <c,, c'>16(\arpeggio f' af c |
  f16 af c f  af8) r |
  \clef treble \voiceTwo \tuplet 3/2 { <e g>8( c <e g> } <f af>) r |
  \clef bass \tuplet 3/2 { \osp #'(0 . 1) <g,, bf>8( c, <g' bf> } <f af>) r |
  \tuplet 3/2 { <bf' df>8( g <bf df> } <b d>) r |
  \tuplet 3/2 { c,8( c, c' } c,) r |
  \tuplet 3/2 { <f' a>8( c <f a>) } r4 |
  
  \barNumberCheck 105
  \tuplet 3/2 { <bf df>8( g <bf df> } <af! c>8)\noBeam \oneVoice
    <df,,,! df'!> |
  \clef treble <f''' af c>4 \clef bass \tuplet 3/2 { d,,8( bf' d) } |
  \voiceTwo \tuplet 3/2 { f'8( bf, d,) } <df f b>4 |
  c8->( f') \clef treble c4-> |
  \clef bass c,8->( f') c4-> |
  c,4-> c-> |
  f,4 f'( |
  f4 f |
  
  \barNumberCheck 113
  f4 f |
  f4 bf,) |
  \oneVoice \tuplet 3/2 { 
    df,8( af'! df  f af b) |
    c,,8( af' c) \voiceTwo af'( f <c e>) |
  }
  \oneVoice \tuplet 3/2 { c,8( c' e) } \voiceTwo c4 |
  c4 c, |
  f4 f~ |
  f4 f~ |
  
  \barNumberCheck 121
  f4 f~ |
  f4 bf, |
  \oneVoice \tuplet 3/2 { df8( af'! df } f4) |
  \tuplet 3/2 { \osp #'(0 . -2.5) c,8_( af' c } \voiceTwo f4) |
  \oneVoice \tuplet 3/2 { \osp #'(0 . -2.5) af,,8_( af' c } \voiceTwo af'4) |
  \oneVoice \tuplet 3/2 { \osp #'(0 . -2.5) f,,8_( f' af } \voiceTwo f'4) |
  \oneVoice \tuplet 3/2 { bf,,8( df' bf  df') r r } |
  \voiceTwo \tuplet 3/2 { df,,8-\slurShapeS ( bf' bf, } df'8) r |
  
  \barNumberCheck 129
  <f,, f'>2~ |
  q2 |
  s2*2 |
  q2\fermata |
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
  \override Hairpin.to-barline = ##f
  \override DynamicTextSpanner.style = #'none
  \partial 4 s4\p |
  s2*5 |
  s4 s\< |
  s2 |
  s4. s8\! |
  
  \barNumberCheck 9
  s2\f |
  s2*6 |
  s4 \tag layout { s-\tweak Y-offset #-1 ^\piuPEDel } \tag midi { s\p }  |
  
  \barNumberCheck 17
  s2 |
  s4 \tuplet 3/2 { s4\< s8\! } |
  \tuplet 3/2 { s4\> s8\! } s4 |
  s2*2 |
  \tuplet 3/2 { s4\< s8\! s4\> s8\! } |
  s2*2 |
  
  \barNumberCheck 25
  s2 |
  \tuplet 3/2 { s4\< s8\! s4\> s8\! } |
  s2 |
  s8 s4.^\dolce |
  s4 s\pocoCresc |
  s2*2 |
  s4\> \tuplet 3/2 { s s8\! } |
  
  \barNumberCheck 33
  s2\dim |
  s2 |
  s4. s8\pp |
  s2*3 |
  s2-\tweak Y-offset #-7 \p |
  s2 |
  
  \barNumberCheck 41
  s2*6 |
  s4 s-\tweak Y-offset #-1 \dim |
  s2 |
  
  \barNumberCheck 49
  s2*2 |
  s4 s\!-\tag layout ^\ppEDolceSempre -\tag midi \pp |
  s2*3 |
  s4 s8.-\tweak Y-offset #0.5 \< s16\! |
  s8-\tweak Y-offset #0.5 \> s4.\! |
  
  \barNumberCheck 57
  s2*8 |
  
  \barNumberCheck 65
  s2*2 |
  s4 s\dim |
  s2*5 |
  
  \barNumberCheck 73
  s2*2 |
  s4 s\pp |
  s2*5 |
  
  \barNumberCheck 81
  s2*2 |
  s2\< |
  s2\! |
  s2*2 |
  s4 s\dim |
  s4 s\> |
  
  \barNumberCheck 89
  s2 |
  s4 s\! |
  s4 s\f |
  s2*5 |
  
  \barNumberCheck 97
  s2*2 |
  s4 s^\fPiuAgitato |
  s2*5 |
  
  \barNumberCheck 105
  s4 s\sf |
  s4\sf s-\tweak X-offset #-2 ^\fEspressLegato |
  s2*6 |
  
  \barNumberCheck 113
  s4 s\< |
  s4 \tuplet 3/2 { s4 s8\! } |
  s2^\fSempre |
  s2*2 |
  s2-\tweak Y-offset #-2.5 ^\espr |
  s2*2 |
  
  \barNumberCheck 121
  s2\> |
  s4 \tuplet 3/2 { s4 s8\! } |
  s8 s4.\cresc |
  s2 |
  s4 s-\tweak Y-offset #0.25 \< |
  s4. s8\f |
  s2*2 |
  
  \barNumberCheck 129
  s2\fp |
  s2-\tweak Y-offset #-0.5 \> |
  s2 |
  s4 s\! |
  s2-\tweak Y-offset #1 \pp |
}

tempi = {
  \set Score.tempoHideNote = ##t
  \tempo "Allegretto un poco agitato" 4 = 128
  \partial 4 s4 |
}

pedal = {
  \partial 4 s4
  s2*32 |
  
  \barNumberCheck 33
  s2*3 |
  s2\sd |
  s4 \tupletOff \tuplet 3/2 { 
    s4 s8-\tweak Y-offset #1 -\tag layout \sd -\tag midi \sud |
  }
  s4 s8 s\su |
  s2*2 |
  
  \barNumberCheck 41
  s2*8 |
  
  \barNumberCheck 49
  s2*3 |
  s2\sd |
  s2-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud |
  s2-\tag layout ^\pedSimile -\tag midi \su |
  
  \barNumberCheck 57
  s2*32 |
  
  \barNumberCheck 89
  s2*6 |
  s4 s-\tweak Y-offset #2 \sd |
  s2 |
  
  \barNumberCheck 97
  s4 s-\tweak Y-offset #2 -\tag layout \sd -\tag midi \sud |
  s2*2 |
  s4\sud s-\tag layout \sd -\tag midi \sud |
  s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tweak Y-offset #3 -\tag layout ^\pedSimile -\tag midi \su |
  s2*2 |
  
  \barNumberCheck 105
  s2*24 |
  
  \barNumberCheck 129
  s2\sd |
}

forceBreaks = {
  % page 1
  s4 s2*5 \break
  s2*7 \break
  s2*7 \break
  s2*7 \break
  s2*5 \pageBreak
  
  % page 2
  s2*6 \break
  s2*7 \break
  s2*8 \break
  s2*7 \break
  s2*7 \pageBreak
  
  % page 3
  s2*6 \break
  s2*7 \break
  s2*7 \break
  s2*7 \break
  s2*7 \pageBreak
  
  % page 4
  s2*6 \break
  s2*6 \break
  s2*6 \break
  s2*6 \break
}

intermezzoFourNotes =
\score {
  \header {
    title = "Intermezzo"
    composer = "Johannes Brahms"
    opus = "Opus 118, No.4"
  }
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
         (padding . 1))
    connectArpeggios = ##t
  } <<
    \new Staff = "upper" \with {
      \consists Span_arpeggio_engraver
    } \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

intermezzoFourMidi =
\book {
  \bookOutputName "intermezzo-op118-no4"
  \score {
    \keepWithTag midi
    \articulate <<
      \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
      \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
    >>
    \midi {}
  }
}
