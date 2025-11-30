%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in C major"
  opus = "K.117"
  source = "https://ks15.imslp.org/files/imglnks/usimg/f/ff/IMSLP626899-PMLP335878-Sonata_K._117_(as_L._244).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.5) (0 . -1))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . -0.5) (0 . 0.5) (0 . 0) (0 . 0.25))
                        ((-0.25 . 0) (-0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . -0.5) (0 . 0.5) (0 . 0.5) (0 . 0.75))
                        ((-0.25 . 0) (0 . 0) (0 . 0) (0 . 0.25))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.5 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0) (0 . -0.5)) \etc
slurShapeJ = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . -0.25) (0 . -0.25)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -0.5)) \etc
slurShapeM = \shape #'(
                        ((0 . 2.5) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . 2.5))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.25 . 0) (-0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.25 . 0) (-0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.25 . 0) (-0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'((0 . 0) (0 . 0.5) (0 . 0) (0 . -0.5)) \etc
slurShapeR = \shape #'((0 . 0) (0 . 0.5) (0 . 0) (0 . 0.25)) \etc
slurShapeS = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc

%
% Music
%

global = {
  \time 2/2
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r4 g''8( e c4) b-. |
    c2 \afterGrace 7/8 d-\slurShapeA (\trill { c16[ d] } |
    e4) c'8( e, c4-.) b-. |
    a2 \afterGrace 7/8 b2-\slurShapeB (\trill { a16[ b] } |
    c4) g'8( e c4) b-. |
    c2 \afterGrace 7/8 d-\slurShapeC (\trill { c16[ d] } |
    e4) c'8( e, c4-.) b-. |
    a2 \afterGrace 7/8 b2-\slurShapeD (\trill { a16[ b] } |
    
    \barNumberCheck 9
    c8) g'( f\prall e f2~ |
    f8) e( d-\insideSlur \prall c f2~ |
    f8) \osp #'(0 . -1) e( d-\insideSlur \prall c e2~ |
    e8) d8-\slurShapeE ( c-\insideSlur \prall b d2~ |
    d8) c( b\prall a c2) |
    r4 \osp #'(0 . 2.5) d8( b g4) fs-. |
    g2 \osp #'(0.5 . -1) \afterGrace 7/8 a(\trill { g16[ a] } |
    b4) \osp #'(0 . 2.5) g'8( b, g4) fs-. |
    
    \barNumberCheck 17
    e2 \osp #'(0.5 . -1) \afterGrace 7/8 fs(\trill { e16[ fs] } |
    g8) d'-\slurShapeF ( c-\insideSlur \prall b c2~ |
    \stemDown c8) b( a\prall g c2~ |
    c8) b( a\prall g d'2~ |
    d8) b( c4. b8 f'4) 
    \stemUp e,8-\slurShapeH ( e' f, e'  g, e' a, e' |
    b8 e a, e'  g, e' f, e' |
    e,8 e' f, e'  g, e' a, e' |
    
    \barNumberCheck 25
    b8 e a, e'  g, e' f, e' |
    e,8 e' f, e'  g, e' a, e' |
    bf8 e a, e'  g, e' f, e' |
    e,8 e' f, e'  g, e' a, e' |
    bf8 e a, e'  g, e' f, e' |
    e,8[ e' e,]) \stemNeutral d'(~  d e d cs |
    d8) g( f\prall e f2~ |
    f8) e-\slurShapeI ( d-\insideSlur \prall c e2~ |
    
    \barNumberCheck 33
    e8) d-\slurShapeJ ( c-\insideSlur \prall b c2 |
    b8)( b' c, b'  d, b' e, b' |
    f8 b e, b'  d, b' c, b' |
    b,8 b' c, b'  d, b' e, b' |
    f8 b e, b'  d, b' c, b' |
    b,8[ b' c,]) a'(~  a b a gs |
    a8 e cs a) a2\prall |
    % source has parllprall
    a'8( fs d a) a2\prall |
    
    \barNumberCheck 41
    a'8(e cs a) a2\prall |
    a'8( fs d a) a2\prall |
    a'8(e cs a) a2\prall |
    a8( a' b, a'  cs, a' d, a' |
    e8 a fs a  g a e a |
    d8 a fs d) d2\prall |
    d'8( b g d) d2\prall |
    d'8( a fs d) d2\prall |
    
    \barNumberCheck 49
    d'8( b g d) d2\prall |
    a8( a' b, a'  c, a' a, a' |
    b, g' c, g'  d g ef g |
    d8 d' d, d'  ef, d' f, d' |
    d,8 d' d, d'  ef, d' f, d' |
    d,8 d' d, d'  ef, d' f, d' |
    d,8 d' d, d'  ef, c' f, c' |
    d,8 b' d, b'  ef, c' ef, c' |
    
    \barNumberCheck 57
    d,8 b' d, b'  ef, c' ef, c' |
    b8 g d b) g2\prall |
    e'8( c a fs e'2) |
    \osp #'(0 . -2) d8( b g d d'2) |
    \osp #'(0 . -2) c8( a fs d c'2) |
    b8-\slurShapeL ( g d b' d2) |
    e8( c a fs e'2) |
    \osp #'(0 . -2) d8( b g d d'2) |
    
    \barNumberCheck 65
    \osp #'(0 . -2) c8( a fs d c'2) |
    b8( g d b) g2-> |
    b8( b' c, b'  d, b' e, b' |
    fs8 d' g, d' \stemUp a d b d) |
    c,8( c' d, c'  e, c' fs, c' |
    \stemNeutral g8 g' a, g'  b, g' c, g' |
    b,8 b' c, b'  d, b' e, b' |
    d,8 d' e, d'  fs, d' g, d' |
    
    \barNumberCheck 73
    a8 c b a  b a g fs |
    g8 c b a  b g a fs |
    g8 d c d  e c b c |
    d8 b a b  c a g a |
    b8 c d c  b a g fs |
    g8) d( c d  e c b c |
    d8 b a b  c a g a |
    \clef bass b8 c d c  b a g fs |
    
    \barNumberCheck 81
    g8 d b' g \clef treble d' b g' d |
    b'8 g d' b  g' d b d |
    \tag layout { g,1)\prallprall \fermata } \tag midi { g\prall } |
  }
  \repeat volta 2 {
    r4 g'8( ef  d4 c |
    b4) af'8( f  d4 c |
    b4) g'8( ef  d4 c |
    b4) af'8( f  d4 c |
    b4) bf'8(  af g4 f |
    
    \barNumberCheck 89
    e!4) c'8( af  g4 f |
    e4) df'8( bf  g4 f |
    e4) bf'8( af  g4 f |
    e4) df'8( bf  g4 f |
    e8) g( e c bf'2~ |
    bf8) af( g\prall f bf2~ |
    bf8) af-\slurShapeO ( g\prall f af2~ |
    af8) g( f\prall ef g2~ |
    
    \barNumberCheck 97
    g8) f( ef\prall d f2~ |
    f8) \osp #'(0 . -0.5) ef( d-\insideSlur \prall c ef2~ |
    ef8) ef( d-\insideSlur \prall cs d2~ |
    d4) bf'8( a  g f e! d |
    cs4) g'8( f e4 d |
    cs4) bf'8( g  e4 d |
    cs4) a'8( f  e4 d |
    cs4) bf'8( g  e4 d |
    
    \barNumberCheck 105
    cs8) e( cs a g'2~ |
    g8) f-\slurShapeN ( e\prall d g2~ |
    g8) f( e\prall d a'2) |
    bf8( g e cs bf'2) |
    a8( f d a a'2) |
    g8( e cs a g'2) |
    f8( d a f' a2) |
    bf8( g e cs bf'2) |
    
    \barNumberCheck 113
    a8( f d a a'2) |
    g8( e cs a g'2) |
    \osp #'(0 . 2.5) f8( d a f d2) |
    f8( f' g, f'  a, f' bf, f' |
    a,8 a' bf, a' c, a' d, a' |
    c,8 c' d, c'  e, c' f, c' |
    g8 bf a g  f a g f |
    e8) \osp #'(-0.5 . -0.5) g( e c bf'2~ |
    
    \barNumberCheck 121
    bf8) a-\slurShapeP ( g\prall f bf2~ |
    bf8) a( g\prall f ef2~ |
    ef8) d-\slurShapeQ ( c-\insideSlur \prall bf ef2~ |
    ef8) d-\slurShapeR ( c-\insideSlur \prall bf f'2~ |
    f8) e!( d-\insideSlur \prall c f2~ |
    f8) e( d-\insideSlur \prall c bf2~ |
    bf8) a( g-\insideSlur \prall f \once \omit Accidental bf2) |
    a8( a' bf, a'  c, a' d, a' |
    
    \barNumberCheck 129
    c,8 c' d, c'  e, c' f, c') |
    bf,8( bf' c, bf'  d, bf' e, bf' |
    a,8 a' bf, a'  c, a' d, a') |
    g,8( g' g, g'  af, g' bf, g' |
    g,8 g' g, g'  af, g' bf, g' |
    g,8 g' g, g'  af, g' bf, g' |
    g,8 g' g, g'  af, f' af, f' |
    g,8 e' g, e'  af, f' af, f' |
    
    \barNumberCheck 137
    g,8 e' g, e'  af, f' af, f' |
    e8 c g e' g2) |
    a8( f d b! a'2) |
    g8( e c g g'2) |
    f8( d b f f'2) |
    e8( c g e' g2) |
    a8( f c f b2 |
    c8 g e c) c2( |
    
    \barNumberCheck 145
    \stemDown b8 f b d f2 |
    e8 c g e \stemNeutral c2) |
    e8( e' f, e'  \stemUp g, e' a, e' |
    \stemNeutral b8 g' c, g'  d g e g) |
    f,8( f' g, f'  a, f' b, f' |
    c8 a' d, a'  e a f a) |
    c,8( c' d, c'  e, c' f, c' |
    b8 c a b  g a f g |
    
    \barNumberCheck 153
    e8 f g f  e d c b |
    c8) g'( f g  a f e f |
    g8 e d e  f d c d |
    e8 f g f  e d c b |
    c8) g-\slurShapeS ( f g  a f e f |
    g8 e d e  f d c d |
    e8 f g f  e d c b |
    c8 g e' c  g' e c' g |
    
    \barNumberCheck 161
    e'8 c g' e  c' g e g |
    \tag layout { c,1)\prallprall \fermata } \tag midi { c)\prall } |
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1*48 |
    
    \barNumberCheck 49
    s1*7 |
    s4 \clef treble \hideNoteHead \voiceThree b'( c2 |
    
    \barNumberCheck 57
    \hideNoteHead b4) \hideNoteHead b( c2) |
    s1*7 |
    
    \barNumberCheck 65
    s1*16 |
    
    \barNumberCheck 81
    s1*3 |
  }
  \repeat volta 2 {
    \clef bass \oneVoice \osp #'(-2 . -0.5) g,2(\< g'~\! |
    \voiceThree g2 f) |
    \oneVoice \osp #'(-2 . -0.5) g,2(\< g'~\! |
    \voiceThree g2 f) |
    s1 |
    
    \barNumberCheck 89
    \clef treble c2-\slurShapeM (\< c'~\! |
    c2 bf) |
    \osp #'(-1 . -1) c,2(\< c'~\! |
    c2 bf) |
    s1*4 |
    
    \barNumberCheck 97
    s1*4 |
    \osp #'(-0.5 . 1) a,2(\< a'~\! |
    a2 g) |
    \osp #'(-0.5 . 1) a,2(\< a'~\! |
    a2 g) |
    
    \barNumberCheck 105
    s1*24 |
    
    \barNumberCheck 129
    s1*6 |
    c,4( e f2) |
    c4( e f2) |
    
    \barNumberCheck 137
    c4( e f2) |
    s1*7 |
    
    \barNumberCheck 145
    s1*16 |
    
    \barNumberCheck 161
    s1*2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    s1 |
    \clef treble r4 e'( f g |
    c,2) r |
    r4 f( d g |
    c,2) r |
    r4 e( f g |
    c,2) r |
    r4 f( g g, |
    
    \barNumberCheck 9
    c2) r8 d'( b g |
    c2) r8 d( b g |
    c2) r8 c( a fs |
    b2) r8 b( g e |
    a2) r8 a( fs d |
    g2) r |
    \clef bass r4 e( c d |
    g,2) r |
    
    \barNumberCheck 17
    r4 c( d d, |
    g2) \clef treble r8 a'( fs d |
    g2) r8 a( fs d |
    g2~ g8) f!-\slurShapeG ( e d |
    e4. a8 d,4. g8 |
    c,4)( d e f |
    g4 f e d |
    c4 d e f |
    
    \barNumberCheck 25
    g4 f e d |
    cs4 d e f |
    g4 f e d |
    cs4 d e f |
    g4 f e d |
    cs4 d e a, |
    d2) r8 d'( b g |
    c2) r8 c( a fs |
    
    \barNumberCheck 33
    b2) r8 b_( a b |
    g4 a b c |
    d4 c b a |
    gs4 a b c |
    d4 c b a |
    gs4 a b e, |
    a2~ a8) g!( fs e |
    fs2~ fs8) fs-\slurShapeK ( e d |
    
    \barNumberCheck 41
    cs2~ cs8)\noBeam \clef bass b( a g |
    fs2~ fs8) fs'( e d |
    cs2~ cs8)\noBeam \clef treble g'8( fs e |
    fs4 g a b |
    cs4 d e cs |
    d2~ d8) c!( b a |
    b2~ b8) b( a g |
    fs2~ fs8) e( d c |
    
    \barNumberCheck 49
    b2~ b8) b'_( a g |
    fs4 g a fs |
    g4 a b c |
    b4) b( c f,! |
    g4 b c f, |
    g4 b c f, |
    g4 b af f |
    <g b>) q_( \voiceTwo af f |
    
    \barNumberCheck 57
    \oneVoice <g b>) q_( \voiceTwo af f |
    \oneVoice g2~ g8) fs_( e d |
    \clef bass c2~ c8) c( a fs) |
    b,,2 r8 b''( g e) |
    a,,2 r8 a''( fs d) |
    g,,2 r8 d'''( b g) |
    c,,2 r8 c''( a fs) |
    b,,2 r8 b''( g e) |
    
    \barNumberCheck 65
    a,,2 r8 a''( fs d) |
    g,,2 r |
    g''4-. a-. b-. c-. |
    d4-. e-. fs-. g-. |
    a,4-. b-. c-. d-. |
    e4-. fs-. g-. a-. |
    \clef treble g4-. a-. b-. c-. |
    b4-. c-. d-. e-. |
    
    \barNumberCheck 73
    fs4-. fs( g-.) d-. |
    e4-. c-. d-. d,-. |
    g2( c4-.) r |
    b4-. r a-. r |
    g4-. c,-. d-. \clef bass d,-. |
    g2( c4-.) r |
    b4-. r a-. r |
    g4( c,-.) d-. d,-. |
    
    \barNumberCheck 81
    g2 r |
    R1 |
    R1\fermata |
  }
  \repeat volta 2 {
    s1 |
    \voiceTwo af'1 |
    s1 |
    af1 |
    \oneVoice g2 r |
    
    \barNumberCheck 89
    \clef treble s1 |
    \voiceTwo df'1 |
    s1 |
    df1 |
    \oneVoice c2 r8 g''( e c |
    f2) r8 g( e c |
    f2) r8 f( d bf |
    ef2) r8 ef( c a! |
    
    \barNumberCheck 97
    d2) r8 d( b! g |
    c2) r8 c( a f |
    bf2~ bf8) c( bf a |
    g2) r |
    s1 |
    \voiceTwo bf,1 |
    s1 |
    bf1 |
    
    \barNumberCheck 105
    \oneVoice a2 r8 e''( cs a |
    d2) r8 e( cs a |
    d2) \clef bass r8 a( f d) |
    g,,2 r8 g''( e cs) |
    f,,2 r8 f''( d b!) |
    e,,2 r8 e''( cs a) |
    d,,2 r8 a'''( f d) |
    g,,2 r8 g''( e cs) |
    
    \barNumberCheck 113
    f,,2 r8 f''( d b!) |
    e,,2 r8 e''( cs a) |
    d,,2 r |
    \clef treble d''4-. e-. f-. g-. |
    f4-. g-. a-. bf-. |
    a4-. bf-. c-. d-. |
    \osp #'(0 . 2.5) e4( c d bf |
    c,2) r8 g''( e c |
    
    \barNumberCheck 121
    f2) r8 g( e c |
    f2) r8 \osp #'(0 . -1) c( a f |
    bf2) r8 \osp #'(0 . -1) c( a f |
    bf2) r8 d( b! g |
    c2) r8 d( b g |
    c2) r8 g( e c |
    f2) r8 g( e c |
    f4-.) g-. a-. bf-. |
    
    \barNumberCheck 129
    a4-. bf-. c-. d-. |
    g,4-. a-. bf-. c-. |
    f,4-. g-. a-. bf-. |
    c,4( e f) bf,-. |
    c4( e f) bf,-. |
    c4( e f) bf,-. |
    s2 \voiceTwo df4( bf) |
    s2 df4( bf) |
    
    \barNumberCheck 137
    s2 df4( bf) |
    \oneVoice c2 \clef bass r8 g'( e c) |
    f,,2 r8 f''( d b!) |
    e,,2 r8 e''( c a) |
    d,,2 r8 d''( b g) |
    c,,2 r8 g'''( e c) |
    f,,2 r8 f''( d b) |
    e,,2 r8 e''( c a) |
    
    \barNumberCheck 145
    d,,2 r8 d''( b g) |
    c,,2 r |
    \clef treble c''4-. d-. e-. f-. |
    g4-. a-. b-. c-. |
    d,4-. e-. f-. g-. |
    a4-. b-. c-. d-. |
    e,4-. f-. g-. a-. |
    g4-. f-. e-. d-. |
    
    \barNumberCheck 153
    c4( e f) g,-. |
    c2 f'4-. r |
    e4-. r d-. r |
    c4-. f,( g) g,-. |
    c2( f4-.) r |
    e4-. r d-. r |
    c4-. \clef bass f,( g) g,-. |
    c,2 r |
    
    \barNumberCheck 161
    R1 |
    R1\fermata |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\mf |
    s1*3 |
    s4 s2.\p |
    s1*3 |
    
    \barNumberCheck 9
    s8 s2..\mf |
    s8 s2..\p |
    s1 |
    s1\cresc |
    s1 |
    s1\mf |
    s1*2 |
    
    \barNumberCheck 17
    s1*2 |
    s8 s2..\p |
    s1\cresc |
    s1 |
    s2..\p\< s8\! |
    s2..\> s8\! |
    s2..\< s8\! |
    
    \barNumberCheck 25
    s2..\> s8\! |
    s2..\< s8\! |
    s2..\> s8\! |
    s2..\< s8\! |
    s2..\> s8\! |
    s4. s8\mf s2 |
    s1 |
    s8 s2..\p |
    
    \barNumberCheck 33
    s8 s2..\mf |
    s8 s2.\p\< s8\! |
    s2..\> s8\! |
    s2..\< s8\! |
    s2..\> s8\! |
    s4. s8\mf\< s4. s8\! |
    s1\f |
    s1 |
    
    \barNumberCheck 41
    s1*3 |
    s2\p s\cresc |
    s1 |
    s1\f |
    s1*2 |
    
    \barNumberCheck 49
    s1 |
    s8 s2..\p |
    s2..\< s8\! |
    s8 s2..\p |
    s1\cresc |
    s1*3 |
    
    \barNumberCheck 57
    s1 |
    s2\f s8 s4.\p |
    s1 |
    s1\cresc |
    s1 |
    s2\mf s\p |
    s1 |
    s1\cresc |
    
    \barNumberCheck 65
    s1 |
    s1\mf |
    s1\p |
    s2..-\tweak Y-offset #2 \< s8\! |
    s1\p |
    s2..-\tweak Y-offset #2 \< s8\! |
    s1\p |
    s1\cresc |
    
    \barNumberCheck 73
    s2\mf s\cresc |
    s1 |
    s1\f |
    s1*5 |
    
    \barNumberCheck 81
    s1*3 |
  }
  \repeat volta 2 {
    s1-\tweak Y-offset #-5 \p |
    s1*4 |
    
    \barNumberCheck 89
    s1 * 4 |
    s8 s2..\mf |
    s8 s2..\p |
    s1*2 |
    
    \barNumberCheck 97
    s1*8
    
    \barNumberCheck 105
    s8 s2..\mf |
    s8 s2..\p |
    s1 |
    s2\f s\p |
    s1 |
    s1\cresc |
    s1 |
    s2\f s\p |
    
    \barNumberCheck 113
    s1 |
    s1\cresc |
    s1\f |
    s1\p |
    s2..\< s8\! |
    s2\p s\cresc |
    s1 |
    s2\f s8 s4.\p |
    
    \barNumberCheck 121
    s1 |
    s8 s4.\mf s8 s4.\p |
    s1*3 |
    s8 s4.\mf s8 s4.\p |
    s1*2 |
    
    \barNumberCheck 129
    s2..\< s8\! |
    s1\p |
    s1 |
    s1-\tweak Y-offset #-1 \cresc |
    s1*2 |
    s2\< \tag layout { s\sf } \tag midi { s8\ff s4.\mf } |
    s2 \tag layout { s\sf } \tag midi { s8\ff s4.\mf } |
    
    \barNumberCheck 137
    s2 \tag layout { s\sf } \tag midi { s8\ff s4.\mf } |
    s1\f |
    s2\f s8 s4.-\tweak Y-offset #1 \p |
    s1 |
    s1\cresc |
    s1 |
    s1\f |
    s1 |
    
    \barNumberCheck 145
    s1*2 |
    s1\p |
    s2..\< s8\! |
    s1\p |
    s2..\< s8\! |
    s2\p s\cresc |
    s1 |
    
    \barNumberCheck 153
    s1 |
    s1\f |
    s1*6 |
    
    \barNumberCheck 161
    s1*2 |
  }
}

pedal = {
  \repeat volta 2 {
    s1*56 |
    
    \barNumberCheck 57
    s1*2 |
    s1\sd |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    
    \barNumberCheck 65
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    s1-\tweak Y-offset #3 \su |
    s1*5 |
    
    \barNumberCheck 73
    s1*8 |
    
    \barNumberCheck 81
    s1\sd |
    s1 |
    \tag layout { s2. s4\su } 
      \tag midi { s2..... s64\su } |
  }
  \repeat volta 2 {
    s1*5 |
    
    \barNumberCheck 89
    s1*16 |
    
    \barNumberCheck 105
    s1*3 |
    s1\sd |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    
    \barNumberCheck 113
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    s1\su |
    s1*4 |
    
    \barNumberCheck 121
    s1*16 |
    
    \barNumberCheck 137
    s1*2 |
    s1\sd |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    
    \barNumberCheck 145
    \tag layout { s1\sd } \tag midi { s1\sud } |
    \tag layout { s1\sd } \tag midi { s1\sud } |
    s1\su |
    s1*5 |
    
    \barNumberCheck 153
    s1*7 |
    s1\sd |
    
    \barNumberCheck 161
    s1 |
    \tag layout { s2. s4-\tweak Y-offset #2 \su } 
      \tag midi { s2..... s64\su } |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 104
    s1*80 |
    
    \barNumberCheck 81
    s1 |
    \set Score.tempoHideNote = ##t
    \tempo 2 = 96 s2 \tempo 2 = 88 s |
    s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 104
    s1*5 |
    
    \barNumberCheck 89
    s1*72 |
    
    \barNumberCheck 161
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 2 = 96 s2 \tempo 2 = 88 s |
          s1 |
        }
        {
          \tempo 2 = 92 s2 \tempo 2 = 80 s |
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
  s1*6 \pageBreak
  
  % page 3
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*5 \pageBreak
  
  % page 4
  s1*6 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 5
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
