%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in A major"
  opus = "K.113"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/e/e0/IMSLP626895-PMLP304748-Sonata_K._113_(as_L._345).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 2.5) (0 . 1.25) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -0.5) (0 . 1))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 2.5) (0.25 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . 1))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (-0.25 . 0) (-0.25 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeM = \shape #'(
                        ((0 . -0.25) (0 . -0.25) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0.25 . 0.25) (0 . 1.5) (0 . 2.5))
                      ) \etc
slurShapeN = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0) (0 . 0)) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (-0.25 . 0) (-0.25 . 0))
                        ((0.25 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0.25 . 0) (0 . 0.5) (0 . 1.25))
                      ) \etc
slurShapeQ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -2) (0 . 3))
                      ) \etc
slurShapeR = \shape #'(
                        ((0 . -2.5) (0 . -1.5) (0 . 0) (0 . -0.25))
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 2.5) (0.25 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeT = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . 1)) \etc
slurShapeU = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0.25)) \etc

%
% Music
%

global = {
  \time 2/2
  \key a \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r4 cs''8( a <cs e>4-.) <d fs>-. |
    <cs e>4-. cs,-. d-. e-. |
    a,4-. cs'8( a <cs a'>4-.) <d b'>-. |
    <cs a'>4 cs,-. d-. e-. |
    a,4-. cs'8( a  e' cs a <d fs> |
    <cs e>4) cs,-. d-. e-. |
    a,4-. cs'8( a  a' cs, d b' |
    <cs, a'>4) cs,-. d-. e-. |
    
    \barNumberCheck 9
    a,8-. e'( cs a  fs' d gs e |
    a8 e cs a  fs' d gs e |
    a8 e cs a) \voiceOne a'4( b |
    cs4) r a-\slurShapeA ( b |
    cs8 e cs a) \oneVoice fs'( d gs e |
    a8 e cs a  fs' d gs e |
    a4) s2. |
    \voiceOne r4 a2( b4) |
    
    \barNumberCheck 17
    \oneVoice a8-.( cs, b a)  a'-.( b, a gs) |
    a'8-.( cs, b a)  a'-.( b, a gs |
    a4-.) <cs e>2( <b d>4 |
    <a cs>4) b2( a4 |
    gs8) b( gs e  cs' a ds b |
    e8 b gs e  cs' a ds b |
    e4-.) <b gs'>2( <a fs'>4 |
    <gs e'>4-.) <b gs'>2( <a fs'>4) |
    
    \barNumberCheck 25
    e'8-.( gs, fs e)  e'-.( fs, e ds) |
    e'8-.( gs, fs e)  e'-.( fs, e ds) |
    % third beat, c-natural according to the urtext
    e8( e' f, d'!  e, c' d, b' |
    e,8 c' d, b'  c, a' b, gs' |
    a4-.) <gs b>-\slurShapeB ( <a c> <b d> |
    <c e> <gs f'> <a e'> <b d>) |
    s4 \voiceOne a'-.^\ms s g-. |
    s4 f-. s e-. |
    
    \barNumberCheck 33
    s4 d-. s c-. |
    s4 b-. s a-. |
    s1 |
    s4 \oneVoice b2( a4 |
    gs8) e( gs b  e b gs' e |
    b'4-.) b2-\slurShapeD ( a4~ |
    a8 gs fs e  gs fs e ds |
    e8 gs fs e  ds cs b a |
    
    \barNumberCheck 41
    gs8 a b a  gs fs e ds |
    \hideNoteHead e8) s \voiceOne b''4( c) s |
    s4 b( c) s |
    s4 c( b) s |
    s4 c( b) s |
    s4 a( g) s |
    s4 a( g) s |
    s4 a( g) s |
    
    \barNumberCheck 49
    s4 b-. s c-. |
    s4 b-. s a-. |
    s4 g-. s fs-. |
    s4 e-. s ds-. |
    \oneVoice b8^( a g fs  g e a fs |
    g8 e fs ds \hideNoteHead e) s \voiceOne b''4-. |
    s4 c-. s b-. |
    s4 a-. s g-. |
    
    \barNumberCheck 57
    s4 fs-. s e-. |
    s1*2 |
    s4 b'-. s2 |
    s4 b-. s2 |
    s4 b-. s2 |
    s1 |
    s4 b-. s2 |
    
    \barNumberCheck 65
    s4 b-. s2 |
    s4 b-. s2 |
    s1 |
    \oneVoice e,,8 \clef bass b( cs a  gs e' fs, ds' |
    e8 b gs e) \tag layout { e2\prallprall } \tag midi { e\prall } |
  }
  \repeat volta 2 {
    \clef treble r8 e'_( fs e  gs e a e |
    b'8 e, gs e  a e b' e, |
    cs'8 e, gs e  a e b' e, |
    
    \barNumberCheck 73
    cs'8 e, gs e  a e b' e, |
    \stemDown cs'8) a-\slurShapeH ( b a  cs a d a |
    e'8 a, cs a  d a e' a, |
    fs'8 a, cs a  d a e' a, |
    fs'8 a, cs a  d a e' a, |
    \hideNoteHead fs'8) s \voiceOne a4-. s2 |
    s4 a-. s2 |
    s4 a-. s2 |
    
    \barNumberCheck 81
    s4 b-. s2 |
    s4 b-. s2 |
    s1 |
    \oneVoice a,8 a'-\slurShapeK ( gs a  b d, c b |
    c8 f e d  \stemDown c b a gs |
    a8) a'-\slurShapeL ( gs a  b d, c b |
    \stemNeutral c8 a' b, g'  a, f' g, e' |
    f,8 d' e, c'  d, b' c, a' |
    
    \barNumberCheck 89
    b8 a gs! fs e4-.) e'->-\slurShapeM (~ |
    e8 d c b  a4-.) a'->-\slurShapeN (~ |
    a8 g f e  d4-.) b'4->(~ |
    b8 a gs! fs!  e4.) gs8-\slurShapeO ( |
    a8 b c d  c b a gs |
    a8 f e d  \stemDown c b a gs |
    a8 b c d  c b a gs |
    \hideNoteHead a8) s \voiceOne c'4-. s b-. |
    
    \barNumberCheck 97
    s4 a-. s g-. |
    s4 f-. s e-. |
    s4 d-. s c-. |
    s4 b-. s a-. |
    s1*2 |
    s4 c'4-. s b-. |
    s4 a-. s g-. |
    
    \barNumberCheck 105
    s4 f-. s e-. |
    s4 d-. s c-. |
    s4 b-. s a-. |
    s1*2 |
    s4 a'-. s2 |
    s4 a-. s2 |
    s4 a-. s2 |
    
    \barNumberCheck 113
    s1 |
    s4 a-. s2 |
    s4 a-. s2 |
    s4 a-. s2 |
    s1 |
    \oneVoice a,8 e-\slurShapeT ( fs d  cs a' b, gs' |
    a8 e cs a  b d e gs |
    a8 e cs a  b d e gs |
    
    \barNumberCheck 121
    a8 e cs a  b d e gs) |
    \tag layout { \grace { gs4-\slurShapeU ^( } <cs, e a)>1\arpeggio }
      \tag midi { \grace { s4 } <cs e gs>4 a'2. } |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*8 |
    
    \barNumberCheck 9
    s1*2 |
    s2 \voiceFour fs'8( d gs e |
    a8 e cs a)  fs' d gs e |
    a4 s2. |
    s1 |
    s4 e'2( d4 |
    cs2 d) |
    
    \barNumberCheck 17
    s1*8 |
    
    \barNumberCheck 25
    s1*6 |
    c8( a e c'  b g e b' |
    a8 f d a'  g e c g' |
    
    \barNumberCheck 33
    f8 d b f'  e c a e' |
    d8 b gs! d'  c e a, c |
    \oneVoice b) e,_( gs b  e b gs' e |
    e'4-.) s2. |
    s1*4 |
    
    \barNumberCheck 41
    s1 |
    \voiceFour e,8^. g( fs g  b a g fs |
    g8) g-\slurShapeE ( fs g  b a g fs |
    g8 fs g a  b f a gs |
    a8 e a c  b f e d |
    a'8 ds, e a  g e fs! ds |
    <e g>8 b <fs' a> c  <e g> b <ds fs> b |
    <e g>8 b <fs' a> c  <e g> b <ds fs> b |
    
    \barNumberCheck 49
    <e g>) b'( g e  c' a e c' |
    b8 g e b'  a fs ds a' |
    g8 e c a' b fs d! fs |
    b8 e, c a'  b fs ds b) |
    s1 |
    s2 e8 b'( g e |
    c'8 a e c'  b g e b' |
    a8 fs ds a'  g e c g' |
    
    \barNumberCheck 57
    fs8 d! b fs'  e c a e' |
    \oneVoice ds8 b ds fs  b a g fs |
    g8 e a fs  g e fs ds |
    \voiceFour e8) b( gs'! e  fs ds a' fs |
    gs8 e b' e,  fs ds a' fs |
    gs8 e b' e,  fs ds a' fs |
    \oneVoice gs8 a b a  gs fs e ds |
    \voiceFour e8 b gs' e  fs ds a' fs |
    
    \barNumberCheck 65
    gs8 e b' e,  fs ds a' fs |
    gs8 e b' e,  fs ds a' fs |
    \oneVoice gs8 a b a  gs fs e ds |
    \hideNoteHead e8) s2.. |
    s1 |
  }
  \repeat volta 2 {
    s1*3 |
    
    \barNumberCheck 73
    s1*5 |
    \voiceFour fs'8 a,-\slurShapeJ ( d a  e' a, g' a, |
    fs'8 a, d a  e' a, g' a, |
    fs'8 a, e' a,  ds b a' b, |
    
    \barNumberCheck 81
    gs'! b, e b  fs' b, a' b, |
    gs' b, e b  fs' b, a' b, |
    gs' f e d!  c b a gs |
    \hideNoteHead a8) s2.. |
    s1*4 |
    
    \barNumberCheck 89
    s1*7 |
    a8 e( c' a  b g e b' |
    
    \barNumberCheck 97
    a8 f d a'  g e c g' |
    f8 d b f'  e c a e' |
    d8 b g d'  c a f c' |
    e8 b g b  e a, f d' |
    \oneVoice e8 b gs! b  e4-.) gs-. |
    \stemDown a8( b c d  c b a gs |
    \voiceFour a8) e-\slurShapeQ ( c' a  b g e b' |
    a8 f d a'  g e c g' |
    
    \barNumberCheck 105
    f8 d b f'  e c a e' |
    d8 b g d'  c a f c' |
    e8 b g b  e a, f d' |
    \oneVoice e8 b gs! b  e4-.) gs-. |
    \stemDown a8( b c d  c b a gs |
    \voiceFour a8) e( cs'! e,  b' e, d' e, |
    cs'8 e, a e  b' e, d' e, |
    cs'8 e, a e  b' e, d' e, |
    
    \barNumberCheck 113
    cs'8 d e d  cs b a gs |
    a8) e( cs' e,  b' e, d' e, |
    cs'8 e, a e  b' e, d' e, |
    cs'8 e, a e  b' e, d' e, |
    cs'8 d e d  cs b a gs |
    \hideNoteHead a8) s2.. |
    s1*2 |
    
    \barNumberCheck 121
    s1*2 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R1 |
    r4 <cs, cs'>-. <d d'>-. <e e'>-. |
    <a, a'>4 r r2 |
    r4 <cs cs'>-. <d d'>-. <e e'>-. |
    <a, a'>4 r r2 |
    r4 <cs cs'>-. <d d'>-. <e e'>-. |
    <a, a'>4 r r2 |
    r4 <cs cs'>-. <d d'>-. <e e'>-. |
    
    \barNumberCheck 9
    <a, a'>4 r r2 |
    <a a'>4 r r2 |
    <a a'>4 r r2 |
    <a a'>4 r r2 |
    <a a'>4 r r2 |
    <a a'>4 r r2 |
    \clef treble r8 e'''( cs a  fs' d gs e |
    a8 e cs a  fs' d gs e |
    
    \barNumberCheck 17
    a4-.) cs,( d e |
    a4-.) cs,( d e) |
    \clef bass r8 e,( cs a  fs' d gs e |
    a8 e b' e, cs' e, ds' e, |
    e'4-.) e,( a fs |
    gs4 e a fs |
    gs8) b( gs e  cs' a ds b |
    e8 b gs e  cs' a ds b |
    
    \barNumberCheck 25
    e4-.) gs,( a b |
    e4-.) gs,( a b |
    e,4-.) r r2 |
    R1 |
    r8 f4-\slurShapeC ( d'8  e, c' d, b' |
    c,8 a' d, b'  c, a' b, gs' |
    a,4) s g'-. s |
    f4-. s e-. s |
    
    \barNumberCheck 33
    d4-. s c-. s |
    b4-. s a-. s |
    e4-. r r2 |
    r8 b''( gs e  cs' a ds b |
    e8-.) r r4 r2 |
    \clef treble r8 b'( gs e  cs' a ds b |
    e4-.) gs,_( a b |
    e,8-.) e'( ds cs  b a gs fs |
    
    \barNumberCheck 41
    e4-.) \clef bass a,( b b, |
    e4) s2 ds4( |
    e4) s2 ds4( |
    e4) s2 d!4-\slurShapeF ( |
    c4) s2 \osp #'(0 . 2) d4( |
    c4) s2 \osp #'(2 . 0) b4( |
    e4) s2 \osp #'(2 . 0) b4( |
    e4) s2 \osp #'(1 . 0) b4( |
    
    \barNumberCheck 49
    e4-.) s a-. s |
    g4-. s fs-. s |
    e4-. s d!-. s |
    c4-. s b-. s |
    << 
      { \voiceThree r4 b'2( a4 | \hideNoteHead b) } 
      \new Voice { \voiceTwo r4 ds,( e a | b) } 
    >>
    \oneVoice b,-. g'-. s |
    a4-. s g-. s |
    fs4-. s e-. s |
    
    \barNumberCheck 57
    d4-. s c-. s |
    b4-. \osp #'(2 . 0) b2( ds4 |
    e4 a b) b,-. |
    e4-. s \osp #'(2 . 0) b2->( |
    e4-.) s b,2->( |
    e4-.) s b2->( |
    e4-.) a'( b b, |
    e4-.) s b2->-\slurShapeG ( |
    
    \barNumberCheck 65
    e4-.) s b,2->( |
    e4-.) s b2->( |
    e4-.) a'( b b, |
    e4-.) a,( b b,) |
    e2-> r |
  }
  \repeat volta 2 {
    e4 r r2 |
    e'4-. <e d'!> <e cs'>-. <e b'>-. |
    <e a>4-. <e d'> <e cs'>-. <e b'>-. |
    
    \barNumberCheck 73
    <e a>4-. <e d'> <e cs'>-. <e b'>-. |
    <a, a'>4 r r2 |
    a'4-. <a g'>-. <a fs'>-. <a e'>-. |
    <a d>4-. <a g'>-. <a fs'>-. <a e'>-. |
    <a d>4-. <a g'>-. <a fs'>-. <a e'>-. |
    d4-. s a,2->( |
    d4-.) s a2->-\slurShapeI ( |
    d4-.) s \osp #'(2 . 0) b2->( |
    
    \barNumberCheck 81
    e4-.) s \osp #'(2 . 0) b2->( |
    e4-.) s \osp #'(2 . 0) b2->( |
    e4-.) r r r8 e'( |
    f4 d gs e |
    a4-.) d,2( e4 |
    f4 d gs e |
    a4-.) e( f c |
    d4 a f a |
    
    \barNumberCheck 89
    e4-.) e'4.->( d8 c b |
    a4-.) \clef treble a'4.->( g8 f e |
    d4-.) \osp #'(0 . 2.5) d'4.->( c8 b a |
    e4-.) \osp #'(0 . 2.5) e'4.->( d8 c b |
    a4-.) d,_( e \clef bass e, |
    a,4-.) a'2-\slurShapeP ( e4 |
    f4 d e e, |
    a4-.) s g'-. s |
    
    \barNumberCheck 97
    f4-. s e-. s |
    d4-. s c-. s |
    b4-. s a-. s |
    g4-. s f-. s |
    e4-. e'4.->_( d8 c b |
    c4 d e e, |
    a4-.) s g'-. s |
    f4-. s e-. s |
    
    \barNumberCheck 105
    d4-. s c-. s |
    b4-. s a-. s |
    g4-. s f-. s |
    e4-. e'4.->-\slurShapeR _( d8 c b |
    c4 d e e, |
    a4-.) s e2->( |
    a4-.) s e2->( |
    a4-.) s e2->( |
    
    \barNumberCheck 113
    a4-.) \osp #'(0 . 2) d( e e, |
    a4-.) s e2->( |
    a4-.) s e2->( |
    a4-.) s e2->( |
    a4-.) d-\slurShapeS ( e e, |
    a4-.) d4( e) e,-. |
    a2 r |
    a2 r |
    
    \barNumberCheck 121
    a2 r |
    <a cs e a>1\arpeggio |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4 s2.\f |
    s1*7 |
    
    \barNumberCheck 9
    s8 s2..\p |
    s1 |
    s1-\tweak Y-offset #-1 \cresc |
    s1 |
    s1\mf\cresc |
    s1 |
    s1\f |
    s1 |
    
    \barNumberCheck 17
    s1*4 |
    s8 s2..\p |
    s1 |
    s1\cresc |
    s1 |
    
    \barNumberCheck 25
    s1*2 |
    s2\f s-\tweak Y-offset #-1 \dim |
    s1 |
    s1\p |
    s1\cresc |
    s1-\tweak Y-offset #-2 \f |
    s1 |
    
    \barNumberCheck 33
    s1*2 |
    s8 s2..-\tweak Y-offset #-3 \p |
    s1\cresc |
    s1 |
    s1\f |
    s1*2 |
    
    \barNumberCheck 41
    s1 |
    s1\mf |
    s1*6 |
    
    \barNumberCheck 49
    s1\f |
    s1*4 |
    s2 s8 s4.\p |
    s1*2 |
    
    \barNumberCheck 57
    s1*7 |
    s1\f |
    
    \barNumberCheck 65
    s1*5
  }
  \repeat volta 2 {
    s1\p |
    s1*2 |
    
    \barNumberCheck 73
    s1 |
    s1\mf |
    s1*3 |
    s1\f |
    s1*2 |
    
    \barNumberCheck 81
    s1*6 |
    s8 s2..\dim |
    s1 | 
    
    \barNumberCheck 89
    s1\p\cresc |
    s1*3 |
    s1\f |
    s1*3 |
    
    \barNumberCheck 97
    s1*6 |
    s1\p |
    s1 |
    
    \barNumberCheck 105
    s1*8 |
    
    \barNumberCheck 113
    s1 |
    s1\f |
    s1*6 |
    
    \barNumberCheck 121
    s1^\rall |
    s1 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegrissimo" 2 = 120
    s1*64 |
    
    \barNumberCheck 65
    s1*4 |
    \set Score.tempoHideNote = ##t
    \tempo 2 = 112 s4 \tempo 2 = 104 s \tempo 2 = 96 s2 |
  }
  \repeat volta 2 {
    \tempo 2 = 120
    s1*3 |
    
    \barNumberCheck 73
    s1*48 |
    
    \barNumberCheck 121
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 2 = 112 s2 \tempo 2 = 104 s |
          \tempo 2 = 88 s1 |
        }
        {
          \tempo 2 = 108 s2 \tempo 2 = 92 s |
          \tempo 2 = 72 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 3
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 4
  s1*5 \break
  s1*5 \break
  s1*4 \break
  s1*4 \break
  s1*5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
