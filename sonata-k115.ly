%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

#(expect-warning-times 8 "cyclic dependency")

\header { 
  title = "Sonata in C minor"
  opus = "K.115"
  source = "https://s9.imslp.org/files/imglnks/usimg/5/50/IMSLP626897-PMLP335464-Sonata_K._115_(as_L._407).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (2 . 1) (0 . -2) (0 . -5)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -6)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -6)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 1.25) (0 . 0.5) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 4) (0 . 4) (0 . 4) (0 . 4))
                      ) \etc
slurShapeF = \shape #'((0.5 . 0) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeG = \shape #'((0.5 . 0) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'((0 . 0) (0 . 1) (0 . 1.5) (-1 . -1)) \etc
slurShapeI = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 1) (0 . 1))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . -5))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . -2.5) (0 . -2))
                        ((0 . 0) (0 . 0) (0 . 0) (-1 . -1))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.5 . 0.5)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.5 . 0.5)) \etc
slurShapeM = \shape #'((0 . 0) (0 . 1) (2 . 8) (0 . -12)) \etc
slurShapeN = \shape #'(
                        ((0 . 2) (0 . 1.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -0.5) (0 . -0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.25))
                        ((0 . 0) (0 . 0) (0 . 6) (-1 . -8))
                      ) \etc
slurShapeQ = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -0.5)) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . -1) (0 . -2) (0 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . -3) (0 . 4) (0 . 2) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0))
                      ) \etc
slurShapeT = \shape #'((0 . -1.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeU = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0)) \etc
slurShapeV = \shape #'((0 . -1.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeW = \shape #'((0 . 0) (0 . 0) (0 . 2) (-1 . -2.5)) \etc

beamPositionsA = \once \override Beam.positions = #'(-5 . -3)

moveTrillA = \once \override Script.Y-offset = #-7.5

%
% Music
%

global = {
  \time 3/4
  \key c \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    c''16( g ef c) \voiceOne ef'4.( d8) |
    f16_( d b f) b4.( c8) |
    \oneVoice r16 g( af f)  r c'( d b)  r ef( f d) |
    g16-\slurShapeA ( ef c g  ef c r8 \staffDown s8. \hideNoteHead c,,16) |
    \staffUp c'''16( g ef c) \voiceOne ef'4.( d8) |
    f16_( d b f) b4.( c8) |
    \oneVoice r16 g( af f)  r c'( d b)  r ef( f d) |
    g16-\slurShapeB ( ef c g  ef c r8 \staffDown s8 \hideNoteHead c,,) |
    
    \barNumberCheck 9
    \staffUp r16 g'''( af a  bf b c d  ef e f fs |
    g16 d b g) \grace { g32( } g2)\trill |
    r16 fs( g af  a bf b c  df d ef e |
    f!16 c af! f) \grace { f32( } f4)(\trill  f16-.) f'( ef! d |
    ef16 c g ef) \grace { g32( } g4)(\trill  g16-.) ef'( d c |
    d16 b f d) \grace { f32( } f4)(\trill  f16-.) d'( c bf |
    c16 g ef c)  c'( bf! af g  f ef d c) |
    r16 g'( f g  af g b f  c' af f' c) |
    
    \barNumberCheck 17
    g'16( d b g  af f b f  c' af f' c) |
    g'16( d b g  af f b f  c' af f' c) |
    g'16-\slurShapeC ( d b g  d b r8 \staffDown \hideNoteHead g,4) |
    \staffUp R2.\fermata \bar "||" |
    r16 d'''( e32 fs g a  b4~ b16 c a fs |
    g16-.) d( e32 fs g a  b4~ b16 c32 b a16 g32 fs |
    g16 fs)fs( e)  e( d) d( c)  c( b) b( c) |
    c16( c' a gs)  gs( a e ds)  ds( e c b) |
    
    \barNumberCheck 25
    b16( c a gs)  gs( a e ds)  ds( e c' e |
    \grace { g,16 } fs4.) e'8(  d16 b a g |
    a16 c b a  b c d c  b a g fs) |
    c'16( c' a gs)  gs( a e ds)  ds( e c b) |
    b16( c a gs)  gs( a e ds)  ds( e c' e |
    \grace { g,16 } fs4.) e'8(  d16 b a g |
    a16 c b a  b c d c  b a g fs) |
    r8 \osp #'(0 . 2) d'16( c ef,4. d8) |
    
    \barNumberCheck 33
    r8 \osp #'(0 . 2) d'16( c ef,4. d8) |
    r8 \osp #'(0 . 2) f'!16( ef g,4. fs8) |
    r8 \osp #'(0 . 2) f'!16( ef g,4. fs8) |
    r8 \voiceOne \osp #'(0 . 1) c''16( a g4. fs8) |
    r8 \oneVoice c'16-\slurShapeE ( a g4~  g16 fs a c |
    bf16 g d f!  ef g a, c  bf d fs, a |
    g16 bf d, f!  ef g a, c  bf d fs, a |
    g16)( b d g  <g b>4~ b16 c a fs |
    
    \barNumberCheck 41
    g,)-\slurShapeF ( b d g  <g b>4~ b16 c a fs |
    d)_( fs g b  d4~ d16 e c a |
    d,)-\slurShapeG _( fs g b  d4~ d16 e c a |
    b16 d g, b  e, e' d c  b a g fs |
    g16 fs e d  c b a g  d' c b a |
    g2.) |
  }
  \repeat volta 2 {
    \grace { fs'32-\slurShapeH \([ g af!] } g2.~\startTrillSpan |
    g4 \grace { f32(\stopTrillSpan } f4)\trill \voiceOne g |
    
    \barNumberCheck 49
    \grace { fs32[-\slurShapeK _( g af] } g2.)\)\trill |
    c4-\slurShapeI \( \oneVoice \grace { b32( } b4)\trill c8.-\insideSlur
      \trill b32 c |
    d16 g d b  g d b r  s8 \staffDown \hideNoteHead g,8\) |
    \staffUp \grace { fs''32-\slurShapeJ \([ g af] } g2.~\startTrillSpan |
    g4 \grace { f32(\stopTrillSpan } f4)\trill \voiceOne g |
    \grace { fs32[-\slurShapeL _( g af] } g2.)\)\trill |
    c4-\slurShapeM \( \oneVoice \grace { b32( } b4)\trill c8.-\insideSlur
      \trill b32 c |
    d16 g d b  g d b r  s8 \staffDown \hideNoteHead g,8\) |
    
    \barNumberCheck 57
    \staffUp R2.\fermata \bar "||" |
    r16 bf''( c32 d ef f  g4~ g16 af f d |
    ef16-.) bf( c32 d ef f  g4~ g16 af f d) |
    ef16(\prall d) ef8-.  ef16(\prall d) ef8-.  ef16(\prall d) ef8-. |
    s4 \voiceOne c'4.->-\slurShapeN ( bf8 |
    \oneVoice a8-.) gf4( f8~  f16 ef df c) |
    s4 \voiceOne \osp #'(0 . -1) df'4.->( c8 |
    \oneVoice b8-.) af4( g8~  g16 f e d |
    
    \barNumberCheck 65
    e16-.) c( df d  ef e f g  af a bf b |
    c16-.) c,( df d  ef e f g  af a bf b |
    c16-.) c,( df c  df d ef e  f g af a |
    bf16\prall a) bf8-.  bf16(\prall a) bf8-.  bf16(\prall a) bf8-. |
    \grace { bf32( } bf4)\trill  bf8-. af!16-\slurShapeO ( bf  c bf af g |
    af16\prall g) af8-.  af16(\prall g) af8-.  af16(\prall g) af8-. |
    af16(\prall g) af8-.  bf16( af g f  ef df c b) |
    c16(\prall ^\trillFlat b) c8-.  c16(\prall b) c8-.  c16(\prall b) c8-. |
    
    \barNumberCheck 73
    c16(\prall ^\trillNatural b) c8(~  c d16 ef)  ef( d) d( c) |
    af'8( g16 f  ef d c b)  b( c d ef) |
    ef16( d ef f)  f-\slurShapeP ( ef f g  f ef d c |
    b16 g f g  af f b f  c' af f' c |
    g' d b g  af f b f  c' af f' c |
    g' d b g  af f b f  c' af f' c |
    g'16 d b g  d b r8 r4 |
    \staffDown \hideNoteHead g,,2.) \bar "||" |
    
    \barNumberCheck 81
    \staffUp r16 g'''( a32 b c d  e4~ e16 f d b |
    c16-.) g( a32 b c d  e4~ e16 f32 e d16 c32 b) |
    r16 c-\slurShapeQ ( d32 e f g  a4~ a16 b c g) |
    r16 c( a gs)  gs( a f e)  e( f d cs) |
    cs16( d a gs)  gs( a f e)  \beamPositionsA e( f f' a |
    \grace { c,16 } b4.) f'8-\slurShapeR (  e16 g f e |
    a,16 a' g f  e f g f  e d c b) |
    r16 c'( a gs)  gs( a f e)  e( f d cs) |
    
    \barNumberCheck 89
    cs16( d a gs)  gs( a f e)  \beamPositionsA e( f f' a |
    \grace { c,16 } b4.) f'8(  e16 g f e |
    a,16 a' g f  e f g f  e d c b) |
    r8 g'16( f  af,!4. g8) |
    r8 g'16( f  af,4. g8) |
    r8 af'16( g  c,4. b8) |
    r8 af'16( g  c,4. b8) |
    r8 c16( f c'4. b8) |
    
    \barNumberCheck 97
    r8 c,16-\slurShapeS ( f  c'4~ c16 b f d |
    ef16 g c, ef  d f b, c~  c d c b |
    c16 g f' d  <c ef>4~ ef16 d c b |
    c16)-\slurShapeT ( g f' d  <c ef>4~ ef16 d c b |
    c16 bf! af g  f ef d c  g' f ef d) |
    c'16-\slurShapeU ( g f' d  <c ef>4~ ef16 d c b |
    c16)-\slurShapeV ( g f' d  <c ef>4~ ef16 d c b |
    c16 bf! af g  f ef d c  g' f ef d) |
    
    \barNumberCheck 105
    r16 g( f g  af b c f,  ef c' d, af') |
    r16 g'-\slurShapeW ( f g  af b c f,  ef c' d, b' |
    c16 g ef c  g ef c r r4 |
    \staffDown \hideNoteHead c,,2.) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \voiceFour s4 g'2 |
    s4 <f af>( g) |
    s2. |
    s2 \oneVoice \tweak Rest.X-offset #1 r4 |
    \voiceFour s4 g2 |
    s4 <f af>( g) |
    s2. |
    s2 \oneVoice \tweak Rest.X-offset #1 r4 |
    
    \barNumberCheck 9
    s2.*8 |
    
    \barNumberCheck 17
    s2.*2 |
    s2 r4 |
    s2.*5 |
    
    \barNumberCheck 25
    s2.*8 |
    
    \barNumberCheck 33
    s2.*3 |
    s8 \voiceFour c8~ c2~ |
    c8 s s2 |
    s2.*3 |
    
    \barNumberCheck 41
    s2.*6 |
  }
  \repeat volta 2 {
    \grace { s16. } s2. |
    s2 \appoggiatura { f,32 } \once \override Script.Y-offset = #-7.5 ef4
      \trill |
    
    \barNumberCheck 49
    d8 s s2 |
    \appoggiatura { af'32 } g4\trill s2 |
    s2 \oneVoice r4 |
    s2. |
    s2 \voiceFour \appoggiatura { f32 } \moveTrillA ef4\trill |
    d8 s s2 |
    \appoggiatura { af'32 } g4\trill s2 |
    s2 \oneVoice \tweak Rest.X-offset #0.5 r4 |
    
    \barNumberCheck 57
    s2.*4 |
    \voiceFour ef'16^(^\prall d) ef8(~  ef f gf4) |
    s2. |
    f16^(^\prall ^\trillFlat e) f8(~  f g! af!4) |
    s2. |
    
    \barNumberCheck 65
    s2.*8 |
    
    \barNumberCheck 73
    s2.*7 |
    \oneVoice R2.\fermata |
    
    \barNumberCheck 81
    s2.*24 |
    
    \barNumberCheck 105
    s2.*3 |
    R2.\fermata |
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
    c4. c'8( g4) |
    <f c' d>4. <f d'>8( <ef g c>4) |
    <f c'>4( <b d> <g b> |
    c,4) r8 g'16 ef  c g ef c |
    c'4. c'8( g4) |
    <f c' d>4. <f d'>8( <ef g c>4) |
    <f c'>4( <b d> <g b> |
    c,4) r8 g'16 ef  c g c,8-. |
    
    \barNumberCheck 9
    <c'' ef>8 q q q q q |
    <b d>8 q q q q( <a c>) |
    <bf! d>8 q q q q q |
    <af! c>8 q q q <af d>[ q] |
    <g c ef>8 <g c> <g c ef> q q q |
    <f c' d>8 q q q q q |
    <ef c'>8 q q q q[ q] |
    g,8-. g'( f) <d b'>-. <ef c'>-. <af c>-. |
    
    \barNumberCheck 17
    g,8-. g'( f) <d b'>-. <ef c'>-. <af c>-. |
    g,8-. g'( f) <d b'>-. <ef c'>-. <af c>-. |
    g,4 r8 g'16 d g,4 |
    R2.\fermata |
    \clef treble <g'' b>8 q q q <d a'> q |
    <g b>8 q q q <d a'> q |
    <e g>( <d fs>) <c e>-. <b d>-. \clef bass <a c>-.[ <g b>-.] |
    <a c>4( <b d> <c e>) |
    
    \barNumberCheck 25
    << 
      { \voiceThree \osp #'(-2 . -1) a4( b c } 
      \new Voice { \voiceTwo c,2. } 
    >>
    \oneVoice d8-.) c'->~  c16 c( b a b4) |
    <c, c'>4( <d b'> <d a'>) |
    <a' c>4( <b d> <c e>) |
    << 
      { \voiceThree a4-\slurShapeD ( b c } 
      \new Voice { \voiceTwo c,2. } 
    >>
    \oneVoice d8-.) c'->~  c16 c( b a b4) |
    <c, c'>4( <d b'> <d a'>) |
    g,4. <g' bf!>8( <fs a c>4) |
    
    \barNumberCheck 33
    <g bf d>4. <g bf>8( <fs a c>4) |
    <c ef g c>4. q8( <d g a c>4) |
    <c ef g c>4. q8( <d g a c>4) |
    <ef g c>4. q8( <d g a c>4) |
    <ef g c>4. q8( <d g a c>4) |
    <g bf d>4 <c, g' c> << { <g' bf>8( a) } \\ { d,4 } >> |
    g,8-. g'-. c,-.[ c,-.] d-. d'-. |
    g,4->\sd \clef treble r16 b'''( g d) \clef bass d,,,4(\su |
    
    \barNumberCheck 41
    g,4->)\sd \clef treble r16 b''''( g d) \clef bass d,,,4(\su |
    g,4->)\sd \clef treble r16 d'''''( b g) \clef bass d,,,4(\su |
    g,4->)\sd \clef treble r16 d'''''( b g) \clef bass d,,,4_(\su |
    g8) b'( c)[ c,-.] d-. d,-. |
    g4( c, d |
    g,2.) |
  }
  \repeat volta 2 {
    \grace { s16. } r8 g'' g g <g f'!> q |
    <g ef'>8 q <g d'> q <g c> q |
    
    \barNumberCheck 49
    <g b>8 <g b d> <g c ef> q <g d' f!> q |
    <g ef'>8 q <g d' f> q <g c ef> q |
    g,4 r8 r16 g'  d b g8-. |
    r8 g' g g <g f'!> q |
    <g ef'>8 q <g d'> q <g c> q |
    <g b>8 <g b d> <g c ef> q <g d' f!> q |
    <g ef'>8 q <g d' f> q <g c ef> q |
    g,4 r8 r16 g'  d b g8-. |
    
    \barNumberCheck 57
    R2.\fermata |
    \clef treble <ef'' g>8 q q q <bf f'> q |
    <ef g>8 q q q <bf f'> q |
    <c ef>8 q <c ef g> q <bf ef g> q |
    \clef bass <af c ef>8 q q q <gf bf ef> q |
    <f bf c ef>8 q q q q q |
    <bf df f>8 q q q <af c f> q |
    <g c d! f>8 q q q q q |
    
    \barNumberCheck 65
    \osp #'(2 . 0) c,4( c') \clef treble c' |
    <bf c>4 q q_( |
    <af c>) af <af c>( |
    <g bf>8) q q <g c> <f bf df> q |
    <e bf' c>8 q q q q q |
    <f af>8 q <df f af> q <c ef af> q |
    \override Parentheses.font-size = #-3
    \clef bass <df f>8 q <g, ef'> q \startParenthesis <ef \parenthesize df'>
      \endParenthesis q |
    \startParenthesis <af \parenthesize c>8 \endParenthesis q <af f'> q
      <g ef'> q |
    
    \barNumberCheck 73
    <fs c' d!>8 q q q q q |
    <f! b c d>8 q q q <ef g c> q |
    <d f g b>8 q <c g' c> q << { c'4 } \\ { af8( f) } >> |
    g,8-. g'( f) <d b'>-. <ef c'>-. af,\noBeam |
    <g c d g>8-.\arpeggio g'( f) <d b'>-. <ef c'>-. af,\noBeam |
    <g c d g>8-.\arpeggio g'( f) <d b'>-. <ef c'>-. af,\noBeam |
    <g c d g>4\arpeggio r8 g'16 d  b g d b |
    g2.\fermata |
    
    \barNumberCheck 81
    <c'' e>8 q q q <g d'> q |
    <c e>8 q q q <g d'> q |
    <f c'>8 q q q <e c'> q |
    <f c'>4( <f d'> <f e'> |
    <f f'>4) f f |
    << 
      { \voiceTwo \osp #'(0 . -1) g8( g'^~ } 
      \new Voice { \voiceThree g,4 } 
    >>
    \oneVoice g'16 f e d c4) |
    <f, f'>4( <g e'> <g d'>) |
    <f c'>4( <f d'> <f e'> |
    
    \barNumberCheck 89
    <f f'>4) f f |
    << 
      { \voiceTwo \osp #'(0 . -1) g8( g'^~ } 
      \new Voice { \voiceThree g,4 } 
    >>
    \oneVoice g'16 f e d c4) |
    <f, f'>4( <g e'> <g d'>) |
    c,4. <c' ef!>8( <b d f>4) |
    c,4. <c' ef>8( <b d f>4) |
    <f af c f>4. q8( <g c d f>4) |
    <f af c f>4. q8( <g c d f>4) |
    <af c f>4. q8( <g c d f>4) |
    
    \barNumberCheck 97
    <af c f>4. q8( <g c d f>4) |
    c8( ef f) af,-. << { ef'( d) } \\ { g,4 } >> |
    c,4 \clef treble r16 c'''( af f) \clef bass g,,,,4( |
    c4) \clef treble r16 c''''( af f) \clef bass g,,,,4( |
    c4 f g |
    c,4) \clef treble r16 c''''( af f) \clef bass g,,,,4( |
    c4) \clef treble r16 c''''( af f) \clef bass g,,,,4( |
    c4 f g |
    
    \barNumberCheck 105
    c,8) ef'( f) f,-. g-. f'-. |
    ef8-. c( f) f,-. g-. g,-. |
    <c c'>4 r8 r16 g''16  ef c g ef |
    c2.\fermata |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4\p s4.\mf\> s8\! |
    s4\p s4.\mf\> s8\! |
    s2\p s16 s8\< s16\! |
    s4.\f s8\> s8. s16\! |
    s4\p s4.\mf\> s8\! |
    s4\p s4.\mf\> s8\! |
    s2\p s16 s8\< s16\! |
    s2.\f |
    
    \barNumberCheck 9
    s2\p\< s8. s16\! |
    s2\f s8\> s\! |
    s2\p\< s8. s16\! |
    s2.\f |
    s2.*4 |
    
    \barNumberCheck 17
    s2.*4 |
    s4\p\< s\f s\p |
    s4\< s\f s\p |
    s8 s\p s2\cresc |
    s2.\f |
    
    \barNumberCheck 25
    s2.*3 |
    s2.-\tweak Y-offset #-5 \p |
    s2.*3 |
    s2.-\tweak Y-offset #-5 \p |
    
    \barNumberCheck 33
    s2. |
    s2.\mf |
    s2. |
    s2.\f |
    s2.*3 |
    s2.^\sempreF |
    
    \barNumberCheck 41
    s2.*6 |
  }
  \repeat volta 2 {
    \grace { s16.\f\> } s8 s\p s2 |
    s2. |
    
    \barNumberCheck 49
    \grace { s16.\f\> } s8 s\p s2 |
    s2.-\tweak Y-offset #-1 \cresc |
    s2.\f |
    \grace { s16.\f\> } s8 s\p s2 |
    s2. |
    \grace { s16.\f\> } s8 s\p s2 |
    s2.\cresc |
    s2.\f |
    
    \barNumberCheck 57
    s2. |
    s4\p\< s\f s\p |
    s4\< s\f s\p |
    s2.\cresc |
    s4 s2-\tweak Y-offset #0.5 \f |
    s2.*3 |
    
    \barNumberCheck 65
    s16 s8.\p\< s4.. s16\! |
    s2.\p |
    s2.\cresc |
    s2.\f |
    s2.*4 |
    
    \barNumberCheck 73
    s2.*8 |
    
    \barNumberCheck 81
    s4\p\< s\f s16 s8.\p |
    s4\< s\f s\p |
    s16 s8.\< s4\f s16 s8.\p |
    s2.\cresc |
    s2. |
    s2.-\tweak Y-offset #-1.5 \f |
    s2. |
    s2.\p |
    
    \barNumberCheck 89
    s2.*3 |
    s2.-\tweak Y-offset #-4.5 \p |
    s2. |
    s2.\mf |
    s2. |
    s2.\f |
    
    \barNumberCheck 97
    s2.*2 |
    s2.^\sempreF |
    s2.*5 |
    
    \barNumberCheck 105
    s2.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 108
    s2.*16 |
    
    \barNumberCheck 17
    s2.*2 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 4 = 100 s \tempo 4 = 92 s |
    s2. |
    \tempo 4 = 108
    s2.*4 |
    
    \barNumberCheck 25
    s2.*16 |
    
    \barNumberCheck 41
    s2.*4 |
    s4 \tempo 4 = 100 s \tempo 4 = 92 s |
    s2. |
  }
  \repeat volta 2 {
    \tempo 4 = 108
    \grace { s16. } s2.*2 |
    
    \barNumberCheck 49
    s2.*7 |
    s4 \tempo 4 = 100 s \tempo 4 = 92 s |
    
    \barNumberCheck 57
    s2. |
    \tempo 4 = 108
    s2.*7 |
    
    \barNumberCheck 65
    s2.*8 |
    
    \barNumberCheck 73
    s2.*6 |
    s4 \tempo 4 = 100 s \tempo 4 = 92 s |
    s2. |
    
    \barNumberCheck 81
    \tempo 4 = 108
    s2.*24 |
    
    \barNumberCheck 105
    s2.*2 |
    s4 \tempo 4 = 100 s \tempo 4 = 92 s |
    s2. |
  }
}

forceBreaks = {
  % page 1
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*3 \pageBreak
  
  % page 2
  s2.*3 \break
  s2.*3 \break
  \grace { s16 } s2.*3 \break
  s2.*4 \break
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 3 
  s2.*4 \break
  \grace { s16. } s2.*4 \break
  s2.*3 \break
  \grace { s16. } s2.*4 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 4
  s2.*4 \break
  s2.*4 \break
  s2.*3 \break
  s2.*4 \break
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 5
  s2.*3 \break
  \grace { s16 } s2.*4 \break
  s2.*5 \break
  s2.*3 \break
  s2.*3 \break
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
