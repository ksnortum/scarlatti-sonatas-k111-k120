%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in A major"
  opus = "K.114"
  source = "https://s9.imslp.org/files/imglnks/usimg/6/65/IMSLP626896-PMLP335451-Sonata_K._114_(as_L._344).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 1) (0 . -2) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 1))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.1) (0 . 0.1))
                        ((0.25 . 0.25) (0 . 0.25) (0 . 1) (0 . -2))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 2) (-3 . 1) (0 . -10)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.1) (0 . 0.1))
                        ((0.25 . 0.25) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key a \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r16 \voiceOne e''(\noBeam cs'8. b16 |
    a16 e) cs'8.( b16 |
    % source third beat is an eight note
    a16 e) <cs e>8.( <b d>16 |
    \override Parentheses.font-size = #-4
    <\parenthesize a cs>16 e) <cs' e>8.( <b d>16 |
    \oneVoice <\parenthesize a cs>16[ e)] <e' cs'>8.( <d b'>16 |
    <\parenthesize cs a'>16 e fs d e b |
    cs a b gs a e |
    fs d e cs d b) |
    
    \barNumberCheck 9
    cs8(\prall b16 cs a8) |
    r16 \voiceOne e''(\noBeam cs'8. b16 |
    a16 e) cs'8.( b16 |
    a16 e) <cs e>8.( <b d>16 |
    <\parenthesize a cs>16 e) <cs' e>8.( <b d>16 |
    \oneVoice <\parenthesize a cs>16[ e)] <e' cs'>8.( <d b'>16 |
    <\parenthesize cs a'>16 e fs d e b |
    cs a b gs a e |
    
    \barNumberCheck 17
    fs d e cs d b) |
    cs8(\prall b16 cs a8) |
    r16 cs'( d cs es fs) |
    r16 cs( d cs gs' a) |
    r16 cs,( d cs as' b) |
    r16 cs,( d cs bs' cs) |
    r16 cs,( d cs es fs) |
    r16 cs( d cs gs' a) |
    
    \barNumberCheck 25
    r16 cs,( d cs as' b) |
    r16 cs,-\slurShapeA ( d cs bs' cs~ |
    cs16 b! a gs fs e |
    fs16 e d cs b a |
    gs16 a) a8.(\trill gs32 a |
    b32[ cs d16]) \grace { cs32( } cs8.)(\trill b32 cs |
    b16[ e]) a,8.(\trill gs32 a |
    b32[ cs d16]) \grace { cs32( } cs8.)(\trill b32 cs) |
    
    \barNumberCheck 33
    \appoggiatura { cs16 } b4. |
    r16 b( e d c b |
    c16 b) ds( e fs a |
    g16) b,( e d c b |
    c16 b) ds( e fs a |
    g16) b,( e d c b |
    f'16 e) gs!( a b d |
    c16) c,-\slurShapeB ( f e d c |
    
    \barNumberCheck 41
    f16 e) gs!( a b d |
    c16) c,( f e d c |
    e16 d) fs( g a c |
    b16) b,( e d c b |
    d16 c) fs( g a c |
    b16 fs g ds e b |
    c16 b c b c b) |
    a'16( e fs cs! ds a |
    
    \barNumberCheck 49
    b16 a b a b a) |
    g'16( ds e b c g |
    a16 g a g a g) |
    fs'16( cs! ds a b fs |
    g16 b e g) b8->(~ |
    b16 c a fs ds c |
    g16 b e g) b8->(~ |
    b16 c a fs ds c |
    
    \barNumberCheck 57
    g16 b e g) b8->(~ |
    b16 a fs c a fs |
    e16 a c e) a8->(~ |
    a16 fs ds c a fs |
    e16 a c e) a8->-\slurShapeC (~ |
    a16 fs ds c a fs |
    g16 b a g fs e |
    ds16 b' a g fs e |
    
    \barNumberCheck 65
    ds16)\noBeam b''-\slurShapeD ( a g fs e |
    ds16 b' a g fs e |
    b'16 fs ds b fs ds |
    R4. |
    \staffDown \hideNoteHead b,,4.) |
    \staffUp \grace { b''''32( } b4.)~
      \tweak TrillSpanner.extra-offset #'(0.5 . -1) \startTrillSpan
      \tweak TextScript.extra-offset #'(0.5 . -1) ^\trillSharp |
    b4.~ |
    b4.~ |
    
    \barNumberCheck 73
    b4.~ |
    b4.~ |
    b4. |
    b16-\slurShapeE (\stopTrillSpan a gs fs gs e |
    fs16 a gs fs e ds) |
    \grace { b'32( } b4.)~\tweak TrillSpanner.extra-offset #'(0.5 . -1)
      \startTrillSpan \tweak TextScript.extra-offset #'(0.5 . -1)
      ^\trillSharp |
    b4.~ |
    b4.~ |
    
    \barNumberCheck 81
    b4.~ |
    b4.~ |
    b4. |
    b16(\stopTrillSpan a gs fs gs e |
    fs16 a gs fs e ds |
    e16) b( e ds cs b |
    a16 gs fs e fs ds |
    \stemDown e16) b'( e ds cs b |
    
    \barNumberCheck 89
    \stemNeutral a16 gs fs e fs ds |
    \tag layout { e4.)\prallprall } \tag midi { e4.)\prall } |
  }
  \repeat volta 2 {
    \tag layout { \grace { c'16([ d] } e4.) }
      \tag midi { \grace { s8 } c64( d e16.)~  e4 } |
    \tag layout { d4.\prallprall } \tag midi { d4.\prall } |
    \tag layout { c4.\prallprall } \tag midi { c4.\prall } |
    \tag layout { b4.\prallprall ^\trillNatural } \tag midi { b4.\prall } |
    \tag layout { a4.\prallprall } \tag midi { a4.\prall } |
    \tag layout { gs!4\prallprall } \tag midi { g4\prall } e'8( |
    
    \barNumberCheck 97
    d8) \grace { c32( } c8.)(\trill b32 c) |
    \appoggiatura { c16 } b4. |
    \voiceOne e16( b') b8( c) |
    d,16( a') a8( b) |
    c,16( gs'!) gs8( a) |
    b,16( fs') fs8( g) |
    a,16( e') e8( f) |
    \oneVoice gs,8( f' e |
    
    \barNumberCheck 105
    d) \grace { c32( } c8.)(\trill b32 c |
    \tag layout { b4.)\prallprall ^\trillNatural } \tag midi { b4.)\prall } |
    r16 b( c b gs'! a) |
    r16 d,( e d a' b) |
    r16 b,( c b gs' a) |
    r16 d,( e d a' b) |
    r16 b,( e d c b |
    c16 b) e( d c b |
    
    \barNumberCheck 113
    c16 b) e( d c b) |
    a'16( e cs! a) g8-.\prall \noBeam |
    r16 g( a g cs d |
    a'16 e cs a) g8-.\prall \noBeam |
    r16 g( a g cs d) |
    r16 \osp #'(1 . 1) a( a' g f e |
    f16 a,) a'( g f e |
    f16 a,) a'( g f e) |
    
    \barNumberCheck 121
    \grace { f32( } \afterGrace 7/8 f4.)\startTrillSpan ^\trillNatural 
      { g32[\stopTrillSpan f] } |
    \grace { e32( } \afterGrace 7/8 e4.)\startTrillSpan ^\trillNatural
      { f32[\stopTrillSpan e] } |
    \grace { d32( } \afterGrace 7/8 d4.)\startTrillSpan
      { e32[\stopTrillSpan d] } |
    \grace { c32( } \afterGrace 7/8 c4.)\startTrillSpan
      { d32[\stopTrillSpan c] } |
    \grace { b32( } \afterGrace 7/8 b4.)\startTrillSpan ^\trillNatural
      { c32[\stopTrillSpan b] } |
    \grace { a32( } \afterGrace 7/8 a4.)\startTrillSpan
      { b32([\stopTrillSpan a] } |
    gs!16 e) e'-\slurShapeF ( d c b |
    c16 e d c b a |
    
    \barNumberCheck 129
    gs16) f'( e d c b |
    c16 e d c b a) |
    \tag layout { e4.\prallprall ^\trillNatural } \tag midi { e4.\prall } |
    e'16( b c gs a e |
    f16 e f e f e) |
    d'16( a b fs! gs d |
    e16 d e d e d) |
    c'16( gs a e f c |
    
    \barNumberCheck 137
    d16 c d c d c) |
    b'16( fs! gs d e b |
    c16 b c cs d cs |
    d16 cs d ds e ds |
    e16 ds e d c b |
    c16 b c cs d cs |
    d16 cs d ds e ds |
    e16 gs b d!) d8-. |
    
    \barNumberCheck 145
    r16 d,( f b d8-.) |
    r16 d,( gs b d8-.) |
    r16 f,( b d f8-.) |
    r16 b,( d gs b8-.) |
    r16 d,( f b d8-.) |
    r16 d( c b a gs |
    a16 c b a gs f |
    e16 d c b a gs |
    
    \barNumberCheck 153
    a16 c b a gs f |
    \tag layout { e4.)\prallprall ^\trillNatural } \tag midi { e4.)\prall } |
    \grace { e'32( } e4.)~\startTrillSpan ^\trillSharp |
    e4.~ |
    e4.~ |
    e4.~ |
    e4.~ |
    e4.~ |
    
    \barNumberCheck 161
    e4.~ |
    e4.~ |
    e4. |
    e16(\stopTrillSpan d cs b cs a |
    b16 d cs b a gs) |
    e'8\prall r e\prall |
    r8 e\prall r |
    e8\prall r e\prall |
    
    \barNumberCheck 169
    r8 e\prall r |
    e8\prall r e-\slurShapeH (~\prall |
    e16 d cs b cs a |
    b16 d cs b a gs) |
    a'16( e a gs fs e |
    d16 cs b a b gs |
    a16) e( a gs fs e |
    d16 cs b a b gs |
    
    \barNumberCheck 177
    \tag layout { a4.)->\prallprall} \tag midi { a4.)->\prall } |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s16 \voiceFour e''~\noBeam e8. d16 |
    cs8 e8. d16 |
    cs8 e,4 |
    s16 \hideNoteHead e~ e4 |
    s4.*4 |
    
    \barNumberCheck 9
    s4. |
    s16 e'~\noBeam e8. d16 |
    cs8 e8. d16 |
    cs8 e,4 |
    s16 \hideNoteHead e~ e4 |
    s4.*3 |
    
    \barNumberCheck 17
    s4.*48 |
    
    \barNumberCheck 65
    s4.*4 |
    \oneVoice R4. |
    s4.*3 |
    
    \barNumberCheck 73
    s4.*16 |
    
    \barNumberCheck 89
    s4.*2 |
  }
  \repeat volta 2 {
    \grace { s8 } s4.*6 |
    
    \barNumberCheck 97
    s4.*2 |
    \voiceFour e'4. |
    d4. |
    c4. |
    b4. |
    a4. |
    s4. |
    
    \barNumberCheck 105
    s4.*72 |
    
    \barNumberCheck 177
    s4. |
  }
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    a8.\noBeam a,16( e' e, |
    a8.) a16( e' e, |
    a8.) a16( e' e, |
    a8.) a16( e' e, |
    a8.) a16( e' e, |
    a8-.) d-. gs,-. |
    a8-. b-. cs-. |
    d8( e) e,-. |
    
    \barNumberCheck 9
    a4.-> |
    a'8.\noBeam a,16( e' e, |
    a8.) a16( e' e, |
    a8.) a16( e' e, |
    a8.) a16( e' e, |
    a8.) a16( e' e, |
    a8-.) d-. gs,-. |
    a8-. b-. cs-. |
    
    \barNumberCheck 17
    d8( e) e,-. |
    a4.-> |
    \clef treble a''8-. a-. a-. |
    <fs a>8-. q-. q-. |
    <e a>8-. q-. d-. |
    <cs a'>8-. q-. <b a'>-. |
    <a a'>-.-> a'-. a-. |
    <fs a>8-. q-. q-. |
    
    \barNumberCheck 25
    <e a>8-. q-. d-. |
    <cs a'>8-. q-. <b a'>-. |
    \clef bass a8( b cs |
    d8 e) fs-. |
    e8 cs( a |
    <gs e'>8) a( a, |
    e'-.) cs'( a |
    <gs e'>8) \osp #'(0 . 2.5) a( a, |
    
    \barNumberCheck 33
    e4.) |
    \clef treble <e'' g>8 q q |
    <e a>8 q( <ds a'> |
    <e g>8) q q |
    <e a>8 q <ds a'>( |
    <e g>8) q <e a> |
    <e gs!>8 <e b'>( <e gs> |
    <e a>8) q q |
    
    \barNumberCheck 41
    <e gs>8 <e b'>( <e gs> |
    <e a>8) q q |
    <d fs>-.( <d a'>-.) <d fs>-.( |
    <d g>8) q q |
    <d fs>8 <d a'> <d fs>( |
    <g b>8-.) q-. q-. |
    <g a>8 q q |
    <fs a>8 q q |
    
    \barNumberCheck 49
    <fs g>8 q q |
    <e g>8 q q |
    <e fs>8 q q |
    <ds fs>8 q q |
    e8 <e g> q |
    \clef bass <a, ds fs>8 q q |
    <g b e>8 q q |
    <a ds fs>8 q q |
    
    \barNumberCheck 57
    <g b e>8 q q |
    <ds a' b>8 q q |
    <e a c>8 q q |
    <ds a' b>8 q q |
    <e a c>8 q q |
    <ds a' b>8 q q |
    <e g b>8 <c e b'> <c e a> |
    <b fs' b>8 <c e b'> <c e a> |
    
    \barNumberCheck 65
    <b fs' b>8 <c e b'> <c e a> |
    <b fs' b>8 <c e b'> <c e a> |
    <b fs' b>4\arpeggio\sd r8 |
    \stemDown b'16 fs ds b fs ds |
    \stemNeutral b4.\su |
    \clef treble r16 b'''( e ds cs! b |
    a16 gs! fs e ds cs |
    \clef bass b16) b( e ds cs b |
    
    \barNumberCheck 73
    a16 gs fs e ds cs |
    b16) b( e ds cs b |
    a16 gs fs e ds cs |
    b4) e'8-. |
    a8( b) b,-. |
    \clef treble r16 b''( e ds cs b |
    a16 gs fs e ds cs |
    \clef bass b16) b( e ds cs b |
    
    \barNumberCheck 81
    a16 gs fs e ds cs |
    b16) b( e ds cs b |
    a16 gs fs e ds cs |
    b4) e'8-. |
    a8( b) b,-. |
    e8( fs gs |
    a8 b) b,-. |
    e8( fs gs |
    
    \barNumberCheck 89
    a8 b) b,-. |
    e,4.-> |
  }
  \repeat volta 2 {
    \grace { s8 } r8 \clef treble <e'' a c>-. q-. |
    r8 <e b'>-. q-. |
    r8 <e a>-. q-. |
    r8 <e g>-. q-. |
    r8 <d f>-. q-. |
    r8 <d e>-. <c e a>-. |
    
    \barNumberCheck 97
    <b d e gs!>8-. a'( a,) |
    \clef bass e4. |
    r8 \clef treble <e' a c>-. q-. |
    r8 <e b'>-. q-. |
    r8 <e a>-. q-. |
    r8 <e g>-. q-. |
    r8 <d f>-. q-. |
    <d e>8-. q( <c e> |
    
    \barNumberCheck 105
    <b d e gs!>)\noBeam \clef bass \osp #'(0 . 2.5) a( a, |
    e4.) |
    \clef treble <e'' gs!>8 q q |
    <f a>8 q q |
    <e gs>8 q q |
    <f a>8 q q |
    <e gs>8 q q |
    <e a>8 <e gs> q |
    
    \barNumberCheck 113
    <e a>8 <e gs> q |
    <a, e'>8 q q |
    <bf d>8 q q |
    <a e'>8 q q |
    <bf d>8 q q |
    <a e'>8 q <cs e> |
    <d f>8 <cs e> <a e'> |
    <d f>8 <cs e> <a e'> |
    
    \barNumberCheck 121
    r32 d( e \sdb1 f  g a b cs d8-.) |
    r32 c,( d \sdb1 e  f g a b c8-.) |
    r32 b,( c \sdb1 d  e f g a  b8-.) |
    r32 a,32( b \sdb1 c  d e f g a8-.) |
    \clef bass r32 g,( a \sdb1 b  c d e f g8-.) |
    r32 f,( g \sdb1 a  b c d e f8-.) |
    e,8-. e'_( gs,! |
    << 
      { \voiceTwo a8-.) f( d | } 
      \new Voice { \voiceThree e'8-. d4-> | } 
    >>
    
    \barNumberCheck 129
    e,8-.) e'( gs, |
    << 
      { a8-.) f( d) | } 
      \new Voice { \voiceThree e'8-. d4-> | } 
    >>
    \oneVoice e,,4.-> |
    <c'' e>8 q q |
    <c d>8 q q |
    <b d>8 q q |
    <b c>8 q q |
    <a c>8 q q |
    
    \barNumberCheck 137
    <a b>8 q q |
    <gs b>8 q q |
    a8 a( <g a> |
    <f a>) q( <fs a> |
    <gs! b>) e( gs |
    a8) a( <g a> |
    <f a>) q( <fs a> |
    <gs! b>) <e b'> q |
    
    \barNumberCheck 145
    <f a b>8 q q |
    <e a b>8 q q |
    <f a b>8 q q |
    <e a b d>8 q q |
    <f a b d>8 q q |
    <e a b d>8 q q |
    <e a c>8 q q |
    <e b' e>8 q q |
    
    \barNumberCheck 153
    << { a8-. a4 } \\ { f8 f( d) } >> |
    e,4.-> |
    r16 e''-\slurShapeG ( a gs fs! e |
    d16 cs b a gs fs |
    e16) e( a gs fs e |
    d16 cs b a gs fs |
    e16) e( fs gs a b |
    cs16 a d b e cs |
    
    \barNumberCheck 161
    fs16 d gs e a fs |
    b16 gs cs a d b |
    e16 cs fs d gs e |
    a8-.) a,-. cs-. |
    d8( e) e,-. |
    r16 e,16( fs gs a b |
    cs16 a d b e cs |
    fs16 d gs e a fs |
    
    \barNumberCheck 169
    b16 gs cs a d b |
    e16 cs fs d gs e |
    a8-.) a,-. cs-. |
    d8( e) e,-. |
    a8( b cs |
    d8 e) e,-. |
    a8( a, cs |
    d8 e) e,-. |
    
    \barNumberCheck 177
    a4.-> |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. |
    s8-\tweak Y-offset -0.5 \> s4-\tweak Y-offset -1 \p |
    s4. |
    s8 s4\f |
    s4.*3 |
    
    \barNumberCheck 9
    s4. |
    s4.\f |
    s4. |
    s8-\tweak Y-offset -0.5 \> s4-\tweak Y-offset -1 \p |
    s4. |
    s8 s4\f |
    s4.*2 |
    
    \barNumberCheck 17
    s4.*2 |
    s4.\p |
    s4.\cresc |
    s4.\cresc |
    s4. |
    s16\f s\p s4 |
    s4.\cresc |
    
    \barNumberCheck 25
    s4. |
    s4 s8-\tweak Y-offset -1.5 \f |
    s4.-\tweak Y-offset -1 \dim |
    s4. |
    s8\p s8..\< s32\! |
    s8\f\> s4\p |
    s8 s8..\< s32\! |
    s8\f\> s4\p |
    
    \barNumberCheck 33
    s4. |
    s4.\p |
    s16 s\mf s4 |
    s4.\p |
    s16 s\mf s4 |
    s4.\p |
    s16 s\mf s4 |
    s4.\p |
    
    \barNumberCheck 41
    s16 s\mf s4 |
    s4.\p |
    s16 s\mf s4 |
    s4.\p |
    s16 s4\mf\< s16\! |
    s8\f s8.\> s16\! |
    s4.\p |
    s8\f s8.\> s16\! |
    
    \barNumberCheck 49
    s4.\p |
    s8\f s8.\> s16\! |
    s4.\p |
    s8\f s8.\> s16\! |
    s4\< s8\f |
    s4.*3 |
    
    \barNumberCheck 57
    s4.*6 |
    s4.^\sempreF |
    s4. |
    
    \barNumberCheck 65
    s4.*5 |
    s4.\p |
    s4. |
    s4.\cresc |
    
    \barNumberCheck 73
    s4.*3 |
    s4.\f |
    s4. |
    s16\f s\p s4 |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 81
    s4.*3 |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 89
    s4.*2 |
  }
  \repeat volta 2 {
    \grace { s8\p } s4. |
    s4.*4 |
    s4 s8\mf |
    
    \barNumberCheck 97
    s4. |
    \grace { s16\> } s8 s4\! |
    s4.\p |
    s4.*4 |
    s4.\mf |
    
    \barNumberCheck 105
    s4.*2 |
    s4\p\< s16 s\! |
    s4.\mf |
    s4\p\< s16 s\! |
    s4.\mf |
    s4.\p |
    s4.\cresc |
    
    \barNumberCheck 113
    s4. |
    s4.\f |
    s4\p\< s16 s\! |
    s4.\f |
    s4.\p |
    s4.\cresc |
    s4.*2 |
    
    \barNumberCheck 121
    \tag layout { s4.\f } \tag midi { s4.\mf } |
    s4.*7 |
    
    \barNumberCheck 129
    s4.*3 |
    s4\mf\> s16 s\! |
    s4.\p |
    s8\f s8.\> s16\! |
    s4.\p |
    s8-\tweak Y-offset 0.5 \mf s8.-\tweak Y-offset 1 \> s16\! |
    
    \barNumberCheck 137
    s4.\p |
    s8\mf s8.\> s16\! |
    s8.\p s\< |
    s8\! s16 s8.\< |
    s8\! s8.\> s16\! |
    s8 s8.\< s16\! |
    s8 s8.\< s16\! |
    s4.\f |
    
    \barNumberCheck 145
    s4.\p |
    s4.\cresc |
    s4.*3 |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 153
    s4.*2 |
    \tag layout { s4.\f } \tag midi { s4.\mf } |
    s4.-\tweak Y-offset 1 \dim |
    s4.*2 |
    s4\p\< s16 s\! |
    s4.\cresc |
    
    \barNumberCheck 161
    s4.*3 |
    s4.-\tweak X-offset -2 -\tweak Y-offset 1  \f |
    s4. |
    s16\f s4\p\< s16\! |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 169
    s4.*2 |
    s4.-\tweak X-offset -2 \f |
    s4.*5 |
    
    \barNumberCheck 177
    s4. |
  }
}

tempi = {
  % source has 4 = 66 (no dot), probably an omission
  \repeat volta 2 {
    \tempo "Con spirito e presto" 4. = 66
    s4.*88 |
    
    \barNumberCheck 89
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 60 s \tempo 4. = 56 s |
    \tempo 4. = 52 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 66
    \grace { s8 } s4.*6 |
    
    \barNumberCheck 97
    s4.*72 |
    
    \barNumberCheck 169
    s4.*7 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 60 s \tempo 4. = 56 s |
          
          \barNumberCheck 177
          \tempo 4. = 52 s4. |
        }
        {
          \tempo 4. = 58 s8 \tempo 4. = 52 s \tempo 4. = 48 s |
          
          \barNumberCheck 177
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*8 \break
  s4.*9 \break
  s4.*8 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  \grace { s32 } s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  
  % page 3
  \grace { s8 } s4.*9 \break
  s4.*9 \break
  s4.*8 \break
  s4.*6 \break
  \grace { s32 } s4.*5 \break
  s4.*8 \pageBreak
  
  % page 4
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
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
