%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

#(expect-warning-times 68 "stealing the entirety")

\header { 
  title = "Sonata in D major"
  opus = "K.118"
  source = "https://s9.imslp.org/files/imglnks/usimg/4/44/IMSLP626900-PMLP335891-Sonata_K._118_(as_L._122).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1) (0 . 2) (0 . 0) (0 . -0.5)) \etc
slurShapeB = \shape #'((0 . 0.5) (0 . 1) (0 . 1) (0 . -0.5)) \etc
slurShapeC = \shape #'(
                        ((0 . 1) (0 . 3.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . 1)) \etc
slurShapeE = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 1) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 0) (0 . -1))
                      ) \etc
slurShapeF = \shape #'((0.5 . 0.25) (0.5 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1.5))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -1) (0 . 1) (0 . 1))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 1) (12 . 1) (12 . 0)) \etc
slurShapeJ = \shape #'((-1 . 0) (-1 . -0.25) (0 . -0.25) (0 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.25))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . -3) (0 . -4))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 1) (0 . 3) (0 . 2) (0 . 2))
                        ((0 . 1) (0 . 1) (0 . 1) (0 . -0.5))
                      ) \etc
slurShapeN = \shape #'((0 . 1) (0 . 2) (0 . 1) (0 . 0)) \etc
slurShapeO = \shape #'(
                        ((1 . -0.5) (1 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0)) \etc
slurShapeQ = \shape #'((0 . -1) (0 . 1.5) (0 . -1) (0 . -0.5)) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (-0.25 . 0.25) (-0.25 . 0.25))
                        ((0.25 . 0.25) (0.25 . 0.25) (0 . 0) (0 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . -1) (0 . 1.5) (0 . -1) (0 . 0))
                        ((0 . 1.5) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeT = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeU = \shape #'((0 . -1) (0 . 1.5) (0 . -1) (0 . -0.5)) \etc

%
% Music
%

global = {
  \time 2/2
  \key d \major
  \beamQuarterNotes.22
}

rightHandUpper = \relative { 
  r4 d'' a'2-\slurShapeP (~ |
  \repeat volta 2 {
    a4 fs) \tuplet 3/2 { e8( d cs } \tupletOff \tuplet 3/2 { b8 a g } |
    fs4-.) a'-. \tuplet 3/2 { \osp #'(0 . 2.5) g8( fs e  d cs b } |
    a4-.) \tupletOn \tuplet 3/2 { d'8\( a d, } \grace { e16( } e4.)\trill
      d16 e |
    fs4-.\) \tupletOff \tuplet 3/2 { a8( d, a) } \grace { b16( }
      \afterGrace 7/8 b4)-\slurShapeA \(\trill { a16[ b] } \grace { cs16( }
      \afterGrace 7/8 cs4)\trill { b16[ cs] } |
    \grace { d16( } \afterGrace 7/8 d4)\trill { cs16[ d] } \grace { e16( }
      \afterGrace 7/8 e4)\trill { d16[ e] } \grace { fs16( } \afterGrace 7/8
      fs4)\trill { e16[ fs] } \grace { g16( } \afterGrace 7/8 g4)\trill 
      { fs16[ g] } |
    \grace { a16( } \afterGrace 7/8 a4)\trill { g16[ a] } b8-.\) cs-.  d16( cs
      b a  g fs e d |
    e16 a g fs  e d cs b) \grace { a16( } \afterGrace 7/8 a2)-\slurShapeB \(
      \trill { g16[ a] } |
    
    \barNumberCheck 9
    \grace { b16( } \afterGrace 7/8 b4)\trill { a16[ b] } \grace { cs16( }
      \afterGrace 7/8 cs4)\trill { b16[ cs] } \grace { d16( } \afterGrace 7/8
      d4)\trill { cs16[ d] } \grace { e16( } \afterGrace 7/8 e4)\trill 
      { d16[ e] } |
    \grace { fs16( } \afterGrace 7/8 fs4)\trill { e16[ fs] } \grace { g16( }
      \afterGrace 7/8 g4)\trill { fs16[ g] } \grace { a16( } \afterGrace 7/8
      a4)\trill { g16[ a] } b8-.\) cs-. |
    d16\( cs b a  g fs e d  \grace { e16( } e4.)\trill d16 e |
    d4\) r r \tupletOn \tuplet 3/2 { bf8( a g } |
    \tupletOff \tuplet 3/2 { f8 e d) } \tag layout { d4\prallprall }
      \tag midi { d\prall } r \tuplet 3/2 { bf'8( a g } |
    \tuplet 3/2 { f8 e d) } \tag layout { d4\prallprall } \tag midi { d\prall }
      r \tuplet 3/2 { c'8( bf a } |
    \tuplet 3/2 { bf a g) } \tag layout { g4\prallprall } \tag midi { g\prall }
      r \tuplet 3/2 { c8( bf a } |
    \tuplet 3/2 { bf a g) } \tag layout { g4\prallprall } \tag midi { g\prall }
      r \tuplet 3/2 { d'8-\slurShapeR ( c b } |
    
    \barNumberCheck 17
    \tuplet 3/2 { c8 b a) } \tag layout { a4\prallprall } \tag midi { a\prall }
      r \tuplet 3/2 { d8( c b } |
    \tuplet 3/2 { c8 b a) } \tag layout { a4\prallprall } \tag midi { a\prall }
      s \voiceOne b'-.^\ms |
    s4 a-. s2 |
    s4 a-.^\md s b-. |
    s4 a-. s2 |
    s4 \oneVoice \appoggiatura { c,16[^\md d] } e4 \appoggiatura { e16 } d4(
      \tuplet 3/2 { c8 b a } |
    b4-.) \tuplet 3/2 { c8( d e } b4-.) \tuplet 3/2 { c8( d e } |
    b4-.) \grace { e,16( } \afterGrace 7/8 e4)-\slurShapeC \(-\trillBelow
      \trill ^\trillSharp { ds16[ e] } \grace { fs16( } \afterGrace 7/8 
      fs4)-\trillBelow \trill ^\trillSharp { e16[ fs] } \grace { gs16( }
      \afterGrace 7/8 gs4)\trill { fs16[ gs] } |
    
    \barNumberCheck 25
    \grace { a16( } \afterGrace 7/8 a4)\trill { gs16[ a] } \grace { b16( }
      \afterGrace 7/8 b4)\trill { a16[ b] } \grace { cs16( } \afterGrace 7/8
      cs4)\trill { b16[ cs] } \grace { d16( } \afterGrace 7/8 d4)\trill 
      { cs16[ d] } |
    \grace { e16( } \afterGrace 7/8 e4)\trill { d16[( e] } fs8-.)\) gs-.
      a16-\slurShapeD \( gs fs e  d cs b a |
    b16 e d cs  b a gs fs \grace { e( } \afterGrace 7/8 e2)\)-\slurShapeE \(
      \trill { ds16[ e] } |
    % source: 1st beat, f-sharp does not have a sharp over the trill
    \afterGrace 7/8 fs4-\trillBelow-\insideSlur \trill ^\trillSharp 
      { e16[ fs] } \grace { gs16( } \afterGrace 7/8 gs4)\trill { fs16[ gs] }
      \grace { a16( } \afterGrace 7/8 a4)\trill { gs16[ a] } \grace { b16( }
      \afterGrace 7/8 b4)\trill { a16[ b] } |
    \grace { cs16( } \afterGrace 7/8 cs4)\trill { b16[ cs] } \grace { d16( }
      \afterGrace 7/8 d4)\trill { cs16[ d] } \grace { e16( } \afterGrace 7/8
      e4)\trill { d16[( e] } fs8-.)\) gs-. |
    % third beat, trill according to an urtext
    a16( gs fs e  d cs b a) \appoggiatura { cs16 } b4.-\slurShapeF _(\trill
      a16 b |
    a4-.) \voiceOne a'-.^\ms s2 |
    s4 a-. s2 |
    
    \barNumberCheck 33
    s4 a-. s2 |
    s1*2 |
    \alternative {
      { s4 \oneVoice d,-. a'2-\slurShapeI \laissezVibrer | }
      {  
        \set Score.voltaSpannerDuration = #(ly:make-moment 4/4)
        \repeat volta 2 {
          a,,4-.-\slurShapeJ \repeatTie \appoggiatura { f''16[ g] }
            a4-\slurShapeK ( \tuplet 3/2 { g8 f e  d cs d } |
          \tag layout { cs2.)\prallprall } \tag midi { cs)\prall } cs4( |
          d4) \appoggiatura { d16[ e] } f4( e) \tuplet 3/2 { 
            \acciaccatura { e8 } d( cs d } |
          e4) \tuplet 3/2 { f8( e f  g f e  d cs d } |
          
          \barNumberCheck 41
          \tuplet 3/2 { e8 f g f g a  g f e  d cs d } |
          \tuplet 3/2 { \hideNoteHead cs8) s4 } \voiceOne a'-.^\ms s bf-. |
          s4 a-. s cs-. |
          s4 a-.^\md s g-. |
          s4 f-. s e-. |
          s4 d-. s cs-. |
          s4 \oneVoice \appoggiatura { f16[ g] } a4( \tuplet 3/2 { g8 f e
            d cs d } |
          \tag layout { cs4)\prallprall } \tag midi { cs)\prall }
            \appoggiatura { fs!16[ g] } a4( \tuplet 3/2 { fs8 e d  c bf a } |
          
          \barNumberCheck 49
          \tag layout { bf4)\prallprall ^\trillNatural } \tag midi { bf\prall }
            \appoggiatura { e16[ f] } g4( \tuplet 3/2 { e8 d c
            bf\prall a bf } |
          \tuplet 3/2 { 
            a8 bf a) bf(\prall ^\trillNatural a bf  a bf a)  bf(\prall a bf |
            a8 b! cs!)  d(\prall cs d  cs d cs)  d(\prall cs d |
            cs8 d e)  f(\prall e f  e f e)  f(\prall e f |
            e8 d e  f e f  g f e  d cs d |
            \hideNoteHead cs8) s4
          }
          \voiceOne a'4-.^\ms d-. s |
          s4 a-. d-. s |
          s4 a-.^\md d-. s |
          
          \barNumberCheck 57
          s4 a-. d-. s |
          s4 \oneVoice \grace { fs,,16( } \afterGrace 7/8 fs4)-\slurShapeM \(
            \trill { e16[ fs] } \grace { g16( } \afterGrace 7/8 g4)\trill 
            { fs16[ g] } \grace { a16( } \afterGrace 7/8 a4)\trill 
            { g16[ a] } |
          \grace { b16( } \afterGrace 7/8 b4)\trill { a16[ b] }
            \grace { cs16( } \afterGrace 7/8 cs4)\trill { b16[ cs] }
            \grace { d16( } \afterGrace 7/8 d4)\trill { cs16[ d] }
            \grace { e16( } \afterGrace 7/8 e4)\trill { d16[ e] } |
          \grace { fs16( } \afterGrace 7/8 fs4)\trill { e16[ fs] }
            \grace { g16( } \afterGrace 7/8 g4)\trill { fs16[ g] }
            \grace { a16( } \afterGrace 7/8 a4)\trill { g16[ a] } b8-.\) cs-. |
          d16\( cs b a  g fs e d  e a g fs  e d cs b |
          \grace { a16( } \afterGrace 7/8 a2)\)-\slurShapeN \( { g16[ a] }
            \grace { b16( } \afterGrace 7/8 b4)\trill { a16[ b] }
            \grace { cs16( } \afterGrace 7/8 cs4)\trill { b16[ cs] } |
          \grace { d16( } \afterGrace 7/8 d4)\trill { cs16[ d] }
            \grace { e16( } \afterGrace 7/8 e4)\trill { d16[ e] }
            \grace { fs16( } \afterGrace 7/8 fs4)\trill { e16[ fs] }
            \grace { g16( } \afterGrace 7/8 g4)\trill { fs16[ g] } |
          \grace { a16( } \afterGrace 7/8 a4)\trill { g16[ a] } b8-.\) cs-.
            d16( cs b a  g fs e d) |
          
          \barNumberCheck 65
          \appoggiatura { fs16 } e4.(\trill d16 e  d4) \voiceOne d'-.^\ms |
          s2. d4-.^\md |
          s2. d4-.^\ms |
          s1*3 |
        }
      }
    }
  }
}

rightHandLower = \relative {
  s1 |
  \repeat volta 2 {
    s1*7 |
    
    \barNumberCheck 9
    s1*8 |
    
    \barNumberCheck 17
    s1 |
    s2 \voiceFour \tupletOff \tuplet 3/2 { fs''!8( d cs!  b cs d } |
    \tuplet 3/2 { e8 cs b  a b cs  b d cs  b a gs } |
    \oneVoice a4-.) \voiceFour \tuplet 3/2 { cs,8(_\ms e a  d, fs b
      d, fs b } |
    \tuplet 3/2 { cs,8 e a  cs, e a  d, fs a  e gs b } |
    \oneVoice a,4-.) s2. |
    s1*2 |
    
    \barNumberCheck 25
    s1*6 |
    s4 \voiceFour \tuplet 3/2 { cs'8-\slurShapeH ( a e  d' a e  b' gs e } |
    \tuplet 3/2 { cs'8 a e  cs e a  d, fs a e gs b } |
    
    \barNumberCheck 33
    a,4-.) \tuplet 3/2 { 
      cs'8( a e  d' a e  b' gs e |
      \oneVoice cs' d e  fs e d  cs d b  a b gs |
      a8 gs fs  e fs d  cs d b  a b gs |
    }
    \alternative {
      { a4-.) s2. | }
      {  
        \repeat volta 2 {
          s1*4 |
          
          \barNumberCheck 41
          s1 |
          \tuplet 3/2 { 
            \voiceFour cs'8( a e'  cs a e'  bf g e'   cs g e' |
            d8 a f'  d a f'  e a, g'  e a, g' |
            f8 e d)  d,-\slurShapeL ^(-\offset Y-offset #-3.5 _\ms f a
              bf, d a'  bf, d g |
            a,8 d f  a, d f  g, cs e  g, cs e |
          }
          s1 |
          \voiceDown d,4)^\ms s2. |
          s1 |
          
          \barNumberCheck 49
          s1*5 |
          \tuplet 3/2 { 
            \voiceUp cs''8( a e'  cs a e'  fs d a  g' e a, |
            fs'8 d a  e' cs a  fs' d a  g'e a, |
            fs'8 d a) \osp #'(0.5 . 1) cs,(_\ms e a  d, fs a  a, e' a |
            
            \barNumberCheck 57
            d,8 fs a  cs, e a  d, fs a  a, e' a |
          } 
          d,4) s2. |
          s1*6 |
          
          \barNumberCheck 65
          s2. \tuplet 3/2 { fs'8( d a } |
          \tuplet 3/2 { g'8 d a  e' cs a  fs' d a) } s4 |
          s2. \tuplet 3/2 { fs'8-\slurShapeO ^(_\md d a } |
          \tuplet 3/2 { 
            \oneVoice g'8 d a  e' cs a  fs' g a  b a g |
            fs8 g e  d e cs  d cs b  a b g |
            fs8 g e  d e cs
          }
          d4) r |
        }
      }
    }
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
  r2 \clef treble r4 a-. |
  \repeat volta 2 {
    \osp #'(0 . -2.5) d4_( d') \tuplet 3/2 { cs8( b a } \tupletOff
      \tuplet 3/2 { g8 fs e } |
    d4-.) fs'-. \tuplet 3/2 { e8( d cs  b a g } |
    fs4-.) fs-. g( a |
    d,4-.) d-.  g,8( e' a, fs' |
    b,8 g' cs, a'  d, b' e, cs' |
    fs,8 d' g,-.) a-.  b4( g |
    \clef bass a,2) r4 fs8-\slurShapeQ ( d' |
    
    \barNumberCheck 9
    g,8 e' a, fs' \clef treble b,8 g' cs, a' |
    d, b' e, cs'  fs,8 d' g,-.) a-. |
    b4( g a \clef bass a,  |
    d,4) \clef treble <g'' bf>->( <f a> <cs e g> |
    <d f a>4) <g bf>->( <f a> <cs e g> |
    <d f a>4) <a' c>->( <g bf> <ef fs a> |
    <d g bf>4) <a' c>->( <g bf> <ef fs! a> |
    <d g bf>4) <b' d>->( <a c> <f gs b> |
    
    \barNumberCheck 17
    <e a c>4) <b' d>->( <a c> <f gs b> |
    <e a c> cs'-.) \clef bass d,,,,-. s |
    cs4-. s d-. e-. |
    a,4-. s d-._\md s |
    cs4-. s d-. e-. |
    a,4-. r r \clef treble <f''' a>( |
    <e gs>4-.) <f a>( <e gs>-.) <f a>( |
    <e gs>4-.) \clef bass cs,!8-\slurShapeS ( a' d, b' e, cs' |
    
    \barNumberCheck 25
    fs,8 d' gs, e'  a, fs' b, gs' |
    cs,8 a' d,8-.) e-. \osp #'(0 . -1) fs4( d |
    e4 e,) r cs8-\slurShapeG ( a' d, b' e, cs' fs,8 d' gs, e' |
    a, fs' \clef treble b, gs' cs, a' d,-.) e-. | 
    \osp #'(2.5 . 2.5) fs4( d e \clef bass e, |
    a,4) s d,-. e-. |
    a,4-. s d-. e-. |
    
    \barNumberCheck 33
    a,4-. s d-. e-. |
    a,4-. d''( e) e,-. |
    a4-. d,( e) e,-. |
    \alternative {
      { 
        a,4-. r r \clef treble a''-. |
        \once \set Staff.explicitClefVisibility = #all-invisible
      }
      {  
        \repeat volta 2 {
          \clef bass a,,4-. r r2 |
          r4 \clef treble \osp #'(-1.5 . 0) bf'''->( \tuplet 3/2 { a8 g f
            g f e } |
          \tuplet 3/2 { f8 e d) } <d f a>4( <c e a>) <bf d g>( |
          <a cs! e g>4) <d f a>( <bf d g>) q( |
          
          \barNumberCheck 41
          <a cs e g>4) <d f a>( <bf d g>) q( |
          a4-.) s \clef bass g-. s |
          f4-. s e-. s |
          d4-. s bf-. s |
          a4-. s g-. s |
          <<
            { \tupletOff \tuplet 3/2 { f'8 a e'  f, a d  e, g d'  e, g cs } | }
            \\
            { f,,4-. s e-. s | }
          >> 
          \voiceTwo d4-._\md \oneVoice r r <bf'' d g>( |
          <a e' g>4) r r <d, fs! a c d>( |
          
          \barNumberCheck 49
          <g bf d>4) r r \clef treble <d' g>( |
          <cs! g'>4) <d g>( <cs g'>) <d g>( |
          <cs g'>4) <bf d g>( <a e' g>) <bf d g>( |
          <a e' g>4) <d f a>( <cs e g a>) <d f a>( |
          <cs e g a>4) <d f a>( <bf d g>) q( |
          a4-.) s2 \clef bass a,4-. |
          d,4-. s2 a'4-. |
          d,4-. s2 a'4-. |
          
          \barNumberCheck 57
          d,4-. s2 a'4-. |
          d,4-. d'8-\slurShapeT ( b'  e, cs' fs, d' |
          g,8 e' a, fs' \clef treble b, g' cs, a' |
          d,8 b' e, cs'  fs, d' g,-.) a-. |
          b4( g a a,) |
          r4 \clef bass fs8-\slurShapeU ( d' g,8 e' a, fs' |
          \clef treble b, g' cs, a' d,8 b' e, cs' |
          fs, d' g,-.) a-.  b4( g |
          
          \barNumberCheck 65
          a4 \clef bass a, d,) s |
          g,4-. a-. d,-. 
          <<
            { 
              \tupletOff \tuplet 3/2 { \osp #'(-0.5 . 0) fs'8(^\ms a d } |
              \tuplet 3/2 { g,8 b d  a cs e) } d,4-. s |
            }
            \\
            { s | g,4-._\md a-. d,-. s | }
          >> 
          g4-. a-. d,-. \clef treble g''( |
          a4) a,-. d-. \clef bass g,( |
          a4) a,-. d,-. r |
        }
      }
    }
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  s4 s2.\f |
  \repeat volta 2 {
    s1 |
    s4 s2.\p |
    s1\cresc |
    s2 s4\f\> s\p |
    s1\cresc |
    s4 s2.\f |
    s2 \grace { s16-\tweak Y-offset #-1 \> } s4 s-\tweak Y-offset #-1 \p |
    
    \barNumberCheck 9
    s1\cresc |
    s2. s4\f |
    s1 |
    s4 s2.\p |
    \tuplet 3/2 { s4-\tweak Y-offset #-1 \< s8\! } s2. |
    \tuplet 3/2 { s4\< s8\! } s2 s4\cresc |
    \tuplet 3/2 { s4\< s8\! } s2. |
    \tuplet 3/2 { s4\< s8\! } s2. |
    
    \barNumberCheck 17
    \tuplet 3/2 { s4\< s8\! } s2. |
    \tuplet 3/2 { s4\< s8\! } s4 s2\mf |
    s1*5 |
    s4 s\p s2\cresc |
    
    \barNumberCheck 25
    s1 |
    s4 s2.-\tweak Y-offset #1 \f |
    s2 \grace { s16\> } s4 s\p |
    s1\cresc |
    s2. s4\f |
    s1*3 |
    
    \barNumberCheck 33
    s4 s2\p\< s8. s16\! |
    s1\f |
    s1 |
    \alternative {
      { s4 s2.\f | }
      { 
        \repeat volta 2 {
          s4-\tweak Y-offset #-2 \f s\mf s2\p |
          s1 |
          s4\< s2.\mf |
          s1 |
          
          \barNumberCheck 41
          s1 |
          s4 s2.\p |
          s1\cresc |
          s2\f s\dim |
          s1*2 |
          s4\p s\mf s2-\tweak Y-offset #0.5 \p-\tweak Y-offset #1 \< |
          s4\! \grace { s8\< } s4\! s\p \tuplet 3/2 { s4\< s8\! } |
          
          \barNumberCheck 49
          s4 \grace { s8\< } s4\! s2\p |
          s1 |
          s4 s2.\cresc |
          s1*2 |
          s1\f |
          s1 |
          s4-\tweak Y-offset #-2 \> s2.-\tweak Y-offset #-2.5 \p |
          
          \barNumberCheck 57
          s1-\tweak Y-offset #-2.5 \cresc |
          s4\f s\p s2-\tweak Y-offset #1 \cresc |
          s1 |
          s2. s4\f |
          s1 |
          \grace { s16\> } s4 s\p s2\cresc |
          s1 |
          s4 s2.\f |
          
          \barNumberCheck 65
          s1*2 |
          s2. s4\p |
          s2\< s\f |
          s1*2 |
        }
      }
    }
  }
}

tempi = {
  \tempo "Non presto" 2 = 84
  s1 |
  \repeat volta 2 {
    s1*7 |
    
    \barNumberCheck 9
    s1*24 |
    
    \barNumberCheck 33
    s1*3 |
    \alternative {
      { s1 | }
      {
        \repeat volta 2 {
          \set Score.tempoHideNote = ##t
          \tempo 2 = 84
          s1*4 |
          
          \barNumberCheck 41
          s1*24 |
          
          \barNumberCheck 65
          s1*4 |
          \tag layout { s1*2 | }
          \tag midi {
            \alternative {
              {
                s1 |
                \tempo 2 = 76 s4 \tempo 2 = 69 s \tempo 2 = 63 s2 |
              }
              {
                s2. \tempo 2 = 72 s4 |
                \tempo 2 = 63 s4 \tempo 2 = 56 s \tempo 4 = 40 s2 |
              }
            }
          }
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*4 \break
  s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*3 \pageBreak
  
  % page 2
  s1*3 \break
  s1*3 \break
  \grace { s16 } s1*3 \break
  \grace { s16 } s1*3 \break
  s1*3 \break
  s1*3 \pageBreak
  
  % page 3
  s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*3 \pageBreak
  
  % page 4
  s1*3 \break
  \grace { s16 } s1*3 \break
  \grace { s16 } s1*3 \break
  \grace { s16 } s1*3 \break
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
