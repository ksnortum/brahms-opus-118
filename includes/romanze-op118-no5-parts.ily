%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\language "english"

\include "global-variables.ily"

#(expect-warning-times 2 "stealing the entirety" )
#(expect-warning-times 2 "cyclic dependency" )

%%% Positions and shapes %%%

slurShapeA = \shape #'(
                        ((0 . 2.25) (0 . 2) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0 . 2.75) (0 . -1) (0 . -1) (0 . 2.5)) \etc
slurShapeC = \shape #'((0 . -2) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeD = \shape #'((0 . 2) (0 . 0) (0 . 0) (0 . 1.5)) \etc
slurShapeE = \shape #'((0 . 2) (0 . -1) (0 . 1) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((-1 . 3) (-1 . 3.2) (0 . 3.2) (0 . 3))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.25 . -1)) \etc
slurShapeH = \shape #'((-0.5 . 2) (1 . 2) (0 . -6) (0 . -4.5)) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0 . 2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . -1.5) (0 . 0) (0 . 0)) \etc
slurShapeK = \shape #'((0 . 2) (0 . 0) (0 . 0) (0 . 2)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeM = \shape #'((-6 . -1) (-6 . 3) (0 . 1) (0 . 0)) \etc
slurShapeN = \shape #'((-6 . 0) (-6 . 3) (0 . 1) (0 . 0)) \etc

tieShapeA = \shape #'((0 . 0) (0 . -0.2) (0 . -0.2) (0 . 0)) \etc
tieShapeB = \shape #'((1 . 0.5) (1 . 0.5) (0 . 0.5) (0 . 0.5)) \etc

moveNoteA = \once \override NoteColumn.force-hshift = #-0.5
moveNoteB = \once \override NoteColumn.force-hshift = #-0.5
moveNoteC = \once \override NoteColumn.force-hshift = #-0.5

%%% Music %%%

global = {
  \time 6/4
  \key f \major
  \set Staff.printKeyCancellation = ##f
}

rightHandUpper = \relative {
  \voiceOne 
  \partial 4 b'4\rest |
  <c f>4( <c e>2 <a d>4 <a c>2 |
  <d, f bf>2 <f bf>4 <f a>2 <d g>4) |
  <a f'>2-\slurShapeA \( <g e'>4 <a f'>2 <c c'>4 |
  <a' c>4( <f a>) <e a>( e) <g, e'>( <e bf' c>)\) |
  <c'' f>4( <c e>2 <a d>4 < a c>2 |
  <f bf>2 q4 <f a>2 <e a>4) |
  <f a>2\( <e g>4 <d f>2 e8 d |
  cs4( e) e( a) a( c!)\) |
  
  \barNumberCheck 9
  \voiceThree <a a'>4( <g g'> a' <f, f'> <e e'> f') |
  \voiceOne <d, d'>4-\slurShapeB \(( <f f'> <e e'>8 <d d'>)
    <f f'>4( <c c'>) <bf bf'>\) |
  <a a'>( <d d'> <c c'>8 <bf bf'>)  <a a'>4( <d d'> <e e'>8 <g g'>) |
  <a c>4-\slurShapeD \(( <f a>) <e a>(  e) <g, e'>( <bf c>)\) |
  <c' f>4-\slurShapeE ( <c e>2 <a d>4 <a c>2*3/4 \hideNoteHead f8) |
  <f bf>2( q4 <d bf'>2 <cs a'>4) |
  <d a'>2( <g, g'>4 <f d' f>2 e'8\ritSpanner d) |
  d4\(( f) <c f>( a') \after 8 \stopRit <cs, e a>~ <e a cs>8\)\fermata 
    a-\slurShapeF (\noBeam |
  
  \barNumberCheck 17
  \bar "||"
  \key d \major
  \time 2/2
  \oneVoice a'8 fs e fs  \stemDown d a g a) |
  \voiceOne b4.( g8)  a( b a d) |
  b4.( g8)  a( b a fs') |
  \groupSixteenths.22
  gs,2-\slurShapeM (-\insideSlur \trill \oneVoice \acciaccatura { fs8*1/2 }
    gs16 a b cs  d e fs gs) |
  <fs, d' a'>8(\arpeggio fs' e fs  \stemDown d a g! a) |
  \voiceOne b4.( g8)  a( b a d) |
  g,4.( e8)  d( e d fs) |
  gs,8-\slurShapeG ( cs b e  d a' gs4)\trill |
  
  \barNumberCheck 25
  \oneVoice \tuplet 3/2 4 { a8([ cs e]  fs e fs) } \tupletOff \stemDown
    \tuplet 3/2 { d8( cs b  a g a) } |
  \voiceOne \tuplet 3/2 { 
    b4.(~ b4 g8)  a( b a b cs d) |
    b4.(~ b4 g8)  a( b a cs d fs) |
  }
  gs,2-\slurShapeN (-\insideSlur \trill \oneVoice \acciaccatura { fs8*1/2 }
    gs16 a b cs  d e fs gs) |
  \voiceOne a4 a, d d, |
  \tuplet 3/2 { 
    b'8[ e,_._( g_.)]  cs, e_._( g_.)  d( a' fs  b a d) |
    g,8[ cs,_._( e_.)]  b cs_._( e_.)  a,( e' d g fs a) |
    gs,8( cs b  e d a'
  }
  \afterGrace 15/16 gs2\trill { fs16 gs) } |
  
  \barNumberCheck 33
  \oneVoice a16( b cs d  e fs e fs)  d( cs b a  g! a g a) |
  \voiceOne b4.( g8)  a16( b a b  a b cs d) |
  b4.( g8)  a16( b a b  cs d e fs) |
  \set tieWaitForNote = ##t
  \oneVoice \grace { b,16~ e_~ } \afterGrace 15/16 <b e gs>1(\trill
    { fs'16 gs) } |
  \grace { fs,16-\slurShapeI \(^( d' } a'4) \grace { g,!16^( cs } e4) 
    \grace { d,16^( a' } d4) \grace { a,16^( cs } a'4) |
  \grace { g,16^( b } b'4) \grace { e,,16^( d' } g4) \grace { a,16^( d } a'4)
    \grace { a,16^( d a' } d4) |
  \grace { cs,16^( g' } e'4) \grace { g,,16^( cs e } a4) \grace { a,16^( d a' }
    d4) \grace { a16^( d a' } d4)\) |
  \clef bass \moveNoteA c,,1 |
  
  \barNumberCheck 41
  \clef treble g'1 |
  \moveNoteB g'1 |
  \moveNoteC d'1 |
  \oneVoice d,,2(\startTrillSpan \tupletOn \tuplet 10/8 { 
    \voiceFour d16[\stopTrillSpan e d cs d fs d \voiceDown a 
    fs-\tweak Y-offset #6.5 ^\md d]) 
  } |
  \bar "||"
  \time 6/4
  \staffUp \oneVoice r2. \clef bass <fs d'>4( <e cs'>2) |
  r2. \voiceOne <d' f>4( <cs e>2) |
  s1. |
  \bar "||"
  \key f \major
  \clef treble <c' f>4( <c e>2 <a d>4 <a c>2 |
  
  \barNumberCheck 49
  <f bf>2 q4 <f a>2 < d g>4) |
  \osp #'(-1 . -0.5) <f, a f'>2( <g e'>4 <f a f'>2 <c' c'>4*1/2
    \hideNoteHead g'8) |
  <a c>4-\slurShapeK \(( <f a>) <e a>( e) <g, e'>( <e bf' c>)\) |
  \oneVoice <a' c f a>4 \voiceOne <g g'>8( <a a'> <c c'> <a a'>  <g g'> <f f'>)
    <e e'>( <f f'> <a a'> <f f'>) |
  <e e'>8( <d d'> <g g'> <f f'>) q( <e e'>) \oneVoice <bf' d bf'>4( <a ds a'>
    <g bf e g>) |
  \voiceOne <f f'>4( <c c'>) <d d'>8( <e e'>  <f f'>4 <c c'>) <bf d bf'>8(
    <g e' g>) |
  <a a'>4(\ritSpanner <c c'>) \osp #'(0 . -2) <ef ef'>( <d d'>2 f4*1/2
    \hideNoteHead bf8) |
  f4( a) a( c) \oneVoice \after 4. \stopRit <c a' c>2 |
  
  \barNumberCheck 57
  <f_~ a-\tieShapeB _~ f'~>2. \tieShapeDone q |
  \bar "|."
}

rightHandLower = \relative {
  \voiceFour 
  \partial 4 c'4( |
  << 
    { 
      a'4) g( a) f e( f) |
      d4 f e8 d f4 c bf |
    } 
    \new Voice { 
      \voiceFour s2 \hideNoteHeads a'4^~ a s f^~ |
      f4 f^~ f s2. |
    } 
  >>
  a,4 d c8 bf  a4 d e8 g |
  c,2 c c |
  << 
    { 
      a'4 g8 a c a  f4 e8 f a f |
      e8 d f4 e8 d  f4 c cs |
    } 
    \new Voice {
      \voiceFour s2 s8 \hideNoteHeads a'^~  a4 s s8 f^~ |
      f4 f^~ f s2. |
    } 
  >>
  d4 a bf8 c!  d4 a <gs b>8 e~ |
  <e a cs>2 <a cs e> <c e a> |
  
  \barNumberCheck 9
  << 
    { f'4 e8 c a4  d c8 a f4 | } 
    \new Voice { \voiceOne s4 e'2 s4 c2 | } 
  >>
  c4 bf bf a2 g4 |
  g4 f e g f c' |
  c,2 c c |
  << 
    { 
      a'4 g8 a c a  f4 e8 f a f |
      e8 d f4 e8 d  g4 f e |
    } 
    \new Voice {
      \voiceFour s2 s8 \hideNoteHeads a~ a4 s4. f8~ |
      f4 f~ f8 d~  d2 s4 |
    } 
  >>
  d4 a b8 cs  d4 a << { \voiceThree bf4 } \\ { g8( e) } >> |
  a2 a s |
  
  \barNumberCheck 17
  \key d \major
  \time 2/2
  s1 |
  g'8( e d e)  d4.( fs8) |
  g8( e d e)  d4.( d'8) |
  \set tieWaitForNote = ##t 
  \oneVoice \stemDown \grace { b,16~ e_~ } <b e>2 s |
  s1 |
  \voiceFour g'8( e d e)  d4.( fs8) |
  e8( cs b cs) a2 |
  s2 d |
  
  \barNumberCheck 25
  s1 |
  \tupletOff \tuplet 3/2 { 
    b'8( g fs e d e)  d4.(~ d4 fs8) |
    b8( g fs e d e)  d4.(~ d4 a'8) |
  }
  \oneVoice \stemDown \grace { b,16~ e_~ } <b e>2 s |
  \tupletOn \tuplet 3/2 4 { a''8[ cs,-.( e-.)]  a, fs'-.->( cs-.) }
    \tupletOff \tuplet 3/2 { d8[ fs,-.( a-.)]  d, cs'-.->( fs,-.) } |
  b4 cs, d2 |
  g4 b, a2 |
  s1 |
  
  \barNumberCheck 33
  s1
  \voiceFour g'16 fs e d  e d e d~  d4..( fs16) |
  g16 fs e d  e d e d~  d4. r8 |
  s1*4 |
  \clef bass fs,2(\startTrillSpan 
    \acciaccatura { \stemUp e8*1/2\stopTrillSpan } \stemDown fs16 g a b
    cs d e fs) |
  
  \barNumberCheck 41
  \clef treble b,2-\slurShapeJ (\startTrillSpan 
    \acciaccatura { \stemUp a8*1/2\stopTrillSpan } b16 c d e  fs g a b) |
  \stemDown cs!2(\startTrillSpan \acciaccatura { \stemUp b8*1/2\stopTrillSpan }
    \stemDown cs16 d e fs  g a b cs) |
  fs,2(\startTrillSpan \tupletOn 
    \tuplet 10/8 { fs16[\stopTrillSpan g fs e fs a fs d a fs)] } |
  s1 |
  \time 6/4
  s1. |
  s2. \clef bass a, |
  \oneVoice r2. \clef treble \afterGrace 15/16 c2._(\trill { b!16 c } |
  \key f \major
  << 
    { 
      \voiceFour a'4) g( a) f e( f) |
      
      \barNumberCheck 49
      d4 f e8 d  f4 c bf |
    } 
    \new Voice {
      \voiceFour s2 \hideNoteHeads a'4^~ a s f^~ |
      
      \barNumberCheck 49
      f4 f^~ f s2. |
    } 
  >>
  a,4 d c8 bf  a4 d e8 g |
  c,2 c c |
  s4 e'2 d4 c2 |
  bf4 d c s2. |
  a2 bf4 a2 s4 |
  <f a>2 g8 a  bf4 f <f, d'>8( <g bf>) |
  <a f'>2 q s |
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
  \partial 4 c4( |
  a'4) g( a) f e( f) |
  d4( f e8 d f4 c bf) |
  a4( d c8 bf  a4 d) e8( g) |
  c,2 c c( |
  a'4) g8( a c a)  f4 e8( f a f) |
  << 
    { e8( d <d f>4 e8 d  f4 c cs) | } 
    \new Voice { \voiceTwo s8 \hideNoteHeads d~ d4 s s2. | } 
  >>
  \osp #'(2.5 . 0) d4( a bf8 c!  d4 a gs8 e) |
  a2 a a |
  
  \barNumberCheck 9
  <f c'>8_( f') c2  <d, a'>8_( d') a2 |
  bf8( f' d' bf f bf,)  c( f a f d bf) |
  d8( a4 d8 e d)  d( a4 f'8 g\arpeggio e) |
  s2 a,8([ c a' e)] << 
    { c,( g' e' c) | a'4 } 
    \new Voice { \voiceTwo s4. \hideNoteHeads c,8~ | c4 } 
  >>
  g'8( a c a)  f4 e8( f a f) |
  << 
    { e8( d f4 e8 d  g4 f e) | } 
    \new Voice { \voiceTwo s8 \hideNoteHeads d~ d4 s s2. | } 
  >>
  d4( a) b8( cs  d4 a) g8( e) |
  a2 a2 <a a'>4. s8 |
  
  \barNumberCheck 17
  \key d \major
  \time 2/2
  s1*7 |
  e'2 s |
  
  \barNumberCheck 25
  s1*7 |
  \tupletOff \tuplet 3/2 { e4.-\slurShapeH (  s8 \voiceUp d'8*2)~ } d2 |
  
  \barNumberCheck 33
  \voiceDown
  s1*8 |
  
  \barNumberCheck 41
  s1*4 |
  \time 6/4
  \afterGrace 15/16 a,2.(\trill { gs16 a)_( } a2.) |
  \afterGrace 15/16 a2.(-\trillBelow \trill ^\trillFlat { gs16 a)_( } a2.) |
  \afterGrace 15/16 a'2.(-\trillBelow \trill ^\trillFlat { gs16 a)_( } a2.)~ |
  \key f \major
  a4 g( a) f e( f) |
  
  \barNumberCheck 49
  d4( f e8 d  f4 c bf) |
  a4( d c8 bf  a4 d) e8( g) |
  c,2->-\slurShapeL ( c-> c->) |
  a'4 g8( a c a  g f) e( f a f) |
  e8( d g f) f( e) s2. |
  s2. s2 <d f>8( <c e>) |
  f2 g8( a  bf4 f) d8( bf) |
}

leftHandLower = \relative {
  \voiceTwo 
  \partial 4 r4 |
  f,4 c'2 d4 a2 |
  bf2 bf4 f2 g4 |
  d2 <g e'>4 d2 c4 |
  f2 a c-\tieShapeA ~ |
  <f, c'>4  <c' e>2 d4 <a c>2 |
  bf2 bf4 f2 a4 |
  d,2 g4 d2 e4 |
  a,1. |
  
  \barNumberCheck 9
  s4 c'8^( e c' a)  s4 a,8^( c a' f) |
  bf,2~ bf8 bf f2 g4 |
  d2 g4 d2 c4\arpeggio |
  \oneVoice f8-\slurShapeC ( c' c' a) \voiceTwo a,2 c, |
  <f c'>4 <c' e>2 d4 <a c>2 |
  bf2*1/2 d4 bf g2 a4 |
  f2 e4 d2 d4 |
  d2 f a4.\fermata \oneVoice r8 |
  
  \barNumberCheck 17
  \key d \major
  \time 2/2
  \oneVoice \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . -1) d,4.( b'8 e4. b8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \voiceTwo d,4.^( b'8 e4. b'8) |
  
  \barNumberCheck 25
  \oneVoice <d, cs'>4.( a'8 <d, fs>4. a8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . -1) d,4.( b'8 e4. b8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \voiceTwo d,4.^( b'8 e4. b'8) |
  
  \barNumberCheck 33
  \oneVoice <d, cs'>4.( a'8 <d, fs>4. a8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( b'8 e4. b8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . 0) d,4.( a'8 fs'4. a,8) |
  \osp #'(-1 . -1) d,4.( a'8 d4. a8) |
  
  \barNumberCheck 41
  \osp #'(-1 . 0) d,4.( g8 d'4. g,8) |
  \osp #'(-1 . -0.5) d4.( a'8 e'4. a,8) |
  d,4.( a'8 fs'4) r |
  d,4.( a'8 d4) r |
  \time 6/4 
  \voiceTwo d,1. |
  d1. |
  d'2.( c)~ |
  \key f \major
  <f, c'>4 <c' e>2 d4 <a c>2 |
  
  \barNumberCheck 49
  <bf d>2 bf4 f2 g4 |
  d2 <g e'>4 d2 c4 |
  f2 a c |
  <f, c'>4 <c' e>2 <d a'>4 <a c>2 |
  <bf f'>4 <bf d> <a c> \oneVoice <g d' bf'>( <c ds a'> <c e bf' c>) |
  <f, c' a'>2 <f c' g'>4 <f c' a'>2 \voiceTwo f4 |
  <f c'>2\> <f ef'>4 <bf d>2 bf,4\! |
  \oneVoice <f f'>2 <f' c' f> <f c' a'>4-.(\arpeggio f,-.) |
  
  \barNumberCheck 57
  <c'' f a c>2.~ q |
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
  \override DynamicTextSpanner.style = #'none
  \partial 4 s4^\espressivoMU -\tag midi \p |
  s1.*2 |
  s2. s2\< s8 s\! |
  s2-\tweak Y-offset #-1 \> s4 s\! s2 |
  s4 s8\< s\! s\> s\!  s4 s8\< s\! s\> s\! |
  s1. |
  s2.-\tweak Y-offset #-2 \< s4 s\! s-\tweak Y-offset #-2 \ritSpanner |
  s1-\tweak Y-offset #-3 \> s4 s\!\stopRit |
  
  \barNumberCheck 9
  s2\p\< s8 s\! s2.^\piuEspressivo |
  s1. |
  s2 s4\< s2 s8 s\! |
  s2\> s1\! |
  s1.^\pDolce |
  s2.\< s2\> s4\! |
  s1.\dim |
  s1-\tweak Y-offset #-1 \> s4 s\! |
  
  \barNumberCheck 17
  \time 2/2
  s1-\tweak X-offset #-1 ^\moltoPEDolce |
  s1*6 |
  s2 s8\< s\! s\> s\! |
  
  \barNumberCheck 25
  s1^\pDolce |
  s1*6 |
  s4. s8\< s4.\> s8\! |
  
  \barNumberCheck 33
  s1^\pLeggiero |
  s1*2 |
  s4.\< s8\! s4.\> s8\! |
  s1\pp |
  s1*2 |
  s1\dim |
  
  \barNumberCheck 41
  s1*4 |
  \time 6/4
  s2.-\tweak Y-offset #-1 \pp s2-\tweak Y-offset #-1 \> s4\! |
  s4 s-\tweak extra-offset #'(0 . -1) \dim s1 |
  s1. |
  s2\p s1^\espressivoMU |
  
  \barNumberCheck 49
  s1-\tweak Y-offset #-0.75 \< s4 s\! |
  s1.*2 |
  s4 s^\piuEspressivo s s2. |
  s2.-\tweak Y-offset #-1 \< s\! |
  s1 s2\dim |
  s1. |
  s2\p s1\> |
  
  \barNumberCheck 57
  s2. s2.\! |
}

tempi = {
  \set Score.tempoHideNote = ##t
  \tempo "Andante" 4 = 76
  \partial 4 s4 |
  s1.*6 |
  s2. s2 \tempo 4 = 69 s4 |
  \tempo 4 = 66 s2 \tempo 4 = 63 s \tempo 4 = 60 s |
  
  \barNumberCheck 9
  \tempo 4 = 76
  s1.*6 |
  s2. s2 \tempo 4 = 69 s4 |
  \tempo 4 = 66 s2 \tempo 4 = 63 s \tempo 4 = 60 s4 \tempo 4 = 30 s8
    \tempo 4 = 76 s |
  
  \barNumberCheck 17
  \time 2/2
  \tempo "Allegretto grazioso" 2 = 56
  s1*24 |
  
  \barNumberCheck 41
  s1*4 |
  \time 6/4
  \tempo \markup {
    \concat {
      (
      \smaller \general-align #Y #DOWN \note { 4 } #UP
      " = "
      \smaller \general-align #Y #DOWN \note { 2 } #UP
      )
    }
  }
  s1.*3 |
  \tempo "Tempo I" 4 = 76
  s1. |
  
  \barNumberCheck 49
  s1.*6 |
  \tempo 4 = 72 s2. \tempo 4 = 69 s |
  \tempo 4 = 66 s2. \tempo 4 = 63 s |
  
  \barNumberCheck 57
  \tempo 4 = 60 s1. |
}

pedal = {
  \partial 4 s4 |
  s1.*16 |
  
  \barNumberCheck 17
  \time 2/2
  s1\sd |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s1-\tag layout \sd -\tag midi \sud |
  s1-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2..-\tweak Y-offset #-1.5 -\tag layout \sd -\tag midi \sud s8\su |
  
  \barNumberCheck 25
  s2\sd s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s1-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2..-\tweak Y-offset #-1.5 -\tag layout \sd -\tag midi \sud s8\su |
  
  \barNumberCheck 33
  s2\sd s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s1-\tag layout \sd -\tag midi \sud |
  s4.\sd s8\su s4.\sd s8\su |
  s2\sd s-\tag layout \sd -\tag midi \sud |
  s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
  s2..-\tag layout \sd -\tag midi \sud s8\su |
  
  \barNumberCheck 41
  s2..\sd s8\su |
  s2..\sd s8\su |
  s1\sd |
  s1-\tag layout \sd -\tag midi \sud |
  \time 6/4
  s1.\su |
  s1.*3 |
  
  \barNumberCheck 49
  s1.*7 |
  s1.\sd |
}

forceBreaks = {
  % page 1
  s4 s1.*3 \break
  s1.*4 \break
  s1.*3 \break
  s1.*3 \break
  s1.*3 \pageBreak
  
  % page 2
  s1*4 \break
  s1*5 \break
  s1*4 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 3
  \grace { s8 } s1*4 \break
  s1*3 s1.*2 \break
  s1.*4 \break
  s1.*3 \break
}

romanzeFiveNotes =
\score {
  \header {
    title = "Romanze"
    composer = "Johannes Brahms"
    opus = "Opus 118, No.5"
  }
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \with {
      \consists Span_arpeggio_engraver
      connectArpeggios = ##t
    }\leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

romanzeFiveMidi =
\book {
  \bookOutputName "romanze-op118-no5"
  \score {
    \keepWithTag midi
    \articulate <<
      \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
      \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
    >>
    \midi {}
  }
}
