%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in D major"
  opus = "K.119"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/6/64/IMSLP626901-PMLP335903-Sonata_K._119_(as_L._415).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . -2))
                      ) \etc
slurShapeB = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeC = \shape #'((0.5 . -0.25) (0 . 0) (0 . 0) (-0.5 . 0)) \etc
slurShapeD = \shape #'((0 . 0) (2 . 2) (-2 . 3) (0 . -3)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -3) (0 . -3) (0 . -3) (0 . -3))
                      ) \etc

movePrallA = 
  \tweak outside-staff-priority ##f 
  \tweak Y-offset #-0.5
  \etc
  
movePrallB = 
  \tweak outside-staff-priority ##f 
  \tweak Y-offset #0.5
  \etc 
  
movePrallC = 
  \tweak outside-staff-priority ##f 
  \tweak Y-offset #1
  \etc
  
moveCrescA = 
  \once \override DynamicTextSpanner.bound-details.left.padding = #-0.25

%
% Music
%

global = {
  \time 3/8
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \addStaccato {
      d'8 d fs |
      d8 a' fs |
      d8 d' a |
      d,8 fs' d |
      d,8\noBeam d'' a |
    }
    d,,8-.\noBeam d'16( e fs g |
    \addStaccato {
      a8) a, a' |
      g8 g, g' |
      
      \barNumberCheck 9
      fs8 d e |
    }
    fs8-. d16( e fs g |
    \addStaccato {
      a8) a, a' |
      g8 g, g' |
      fs8 d e |
    }
    fs32( g a b <fs a>4 |
    <e g>8-.) <d fs>-. <cs e>-. |
    fs32( g a b <fs a>4 |
    
    \barNumberCheck 17
    <e g>8-.) <d fs>-. <cs e>-. |
    d8-.\noBeam d,16-. d-. d-. d-. |
    d8-. d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    
    \barNumberCheck 25
    d8-.) d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    d8-.) d16-. d-. d( fs |
    d4.->) |
    d4.-> |
    d4.-> |
    gs,16( e b' gs d' b |
    gs'16 d b' gs d' b |
    
    \barNumberCheck 33
    gs'16 d b' gs) d'8->-\slurShapeA \(~ |
    \time 4/4
    \set subdivideBeams = ##t
    \omit TupletBracket
    \tuplet 6/4 4 { d16[ cs b a gs fs  e d cs b a gs  fs e d cs \staffDown
      b a } \tuplet 9/4 { gs fs e d cs b a gs fs] } |
    \tag layout { \grace { e32( } e1)\)-\trillBelow \trill
      -\tweak Y-offset #-5.1 _\fermata ^\ms } \tag midi { \grace { s32 }
      e2.\trill e4 } |
    \time 3/8
    \staffUp r8 e'''( c'~ |
    % third beat, d is tied according to an urtext (and see measure 41)
    \voiceOne c8 b d~ |
    d8 a gs) |
    \oneVoice gs8( a f |
    ds8 e) c'(~ |
    
    \barNumberCheck 41
    \voiceOne c8 b d~ |
    d8 a gs) |
    \oneVoice gs8( a f |
    ds8 e) e-. |
    e16( g! f8-.) d~ |
    d8 d-\slurShapeB ( b |
    \tag layout { c8.-\insideSlur \prallprall } \tag midi { c\prall } b16
      c8) |
    r8 e-.( e-.) |
    
    \barNumberCheck 49
    e16( g! f8-.) d~ |
    d8 d-\slurShapeB ( b |
    \tag layout { c8.-\insideSlur \prallprall } \tag midi { c\prall } b16
      c8) |
    r8 e,-.( e-.) |
    \tag layout { c'8.(\prallprall } \tag midi { c(\prall } b16 c8) |
    r8 e,-.( e-.) |
    \tag layout { c'8.(\prallprall } \tag midi { c(\prall } b16 c8) |
    \set tieWaitForNote = ##t
    r8 \tag layout { <e, a c>4*1/4~ s8.-\movePrallA \prallprall }
      \tag midi { << { <e c'>4 } { a\prall } >> } |
    
    \barNumberCheck 57
    q8 \tag layout { <f a c>4*1/4~ s8.\movePrallA \prallprall }
      \tag midi { << { <f c'>4 } { a\prall } >> } |
    q8 \tag layout { <e a c>4*1/4~ s8.-\movePrallA \prallprall }
      \tag midi { << { <e c'>4 } { a\prall } >> } |
    q8 <f gs b>4~ |
    q8 \tag layout { <e a c>4*1/4~ s8.-\movePrallA \prallprall }
      \tag midi { << { <e c'>4 } { a\prall } >> } |
    q8 <d, e gs b d>4~ |
    \set tieWaitForNote = ##f
    q8 <d f a b d>4~ |
    q8 <d e gs b d>4~ |
    q8 <d f a b d>4 |
    
    \barNumberCheck 65
    <d e gs b d>8-.\noBeam <d' f>( <c e> |
    <b d>8 <a c>) <e gs b>-. |
    \voiceOne <a c>8( <gs b>) <a c>-. |
    <b d>8( <a c>) <gs b>-. |
    \oneVoice r8 <gs b d f>( <c e> |
    <b d>8 <a c>) <e gs b>-. |
    \voiceOne <a c>8( <gs b>) <a c>-. |
    \oneVoice <b d>8( <a c>) <gs b>-. |
    
    \barNumberCheck 73
    \set subdivideBeams = ##f
    a8\noBeam a,16-. a-. a-. a-. |
    a8-. a16-. a-. a( cs |
    a8-.) a16-. a-. a( cs |
    a8-.) a16-. a-. a( cs |
    a16 e cs' a e' cs |
    a'16 e cs' a e' cs |
    a'16 e cs a  e[ cs] |
    fs16 d cs b a gs |
    
    \barNumberCheck 81
    \clef bass a16)-\slurShapeC ( e cs' e, a e |
    b'16 e, cs' e, d' e, |
    cs'16 e, a e cs' e, |
    b'16 e, cs' e, d' e, |
    cs'16)( a \clef treble e'[ cs a' e] |
    fs'16 d cs b a gs |
    a8-.) a'-. \clef bass a,,,-.\noBeam |
    e4. |
    
    \barNumberCheck 89
    \clef treble r8 a'''-. a,-. |
    \clef bass e,,4. |
    \clef treble a'''16( e cs a  e[ cs] |
    fs16 d cs b a gs) |
    a''16( e cs a  e[ cs] |
    fs16 d cs b a gs |
    a4.) |
  }
  \repeat volta 2 {
    r8 a''-. a-. |
    
    \barNumberCheck 97
    \voiceOne bf4-> a8-. |
    g4-> f8-. |
    \oneVoice <e g>8( <d f>) <e g>-. |
    r8 <e g>-. <g bf>-. |
    \voiceOne a4-> g8-. |
    f4-> e8-. |
    \oneVoice <d f>( <cs e>) <d f>-. |
    r8 <d f>-. <f a>-. |
    
    \barNumberCheck 105
    \voiceOne g4-> f8-. |
    e4-> e8-. |
    \oneVoice \tag layout { cs4.\prallprall } \tag midi { cs\prall } |
    <b d e>8-. <cs d e>-. <d e>-. |
    \tag layout { cs4.\prallprall } \tag midi { cs\prall } |
    <b d e>8-. <cs d e>-. <d e>-. |
    \tag layout { cs4.\prallprall } \tag midi { cs\prall } |
    \tag layout { b4.\prallprall } \tag midi { b\prall } |
    
    \barNumberCheck 113
    \tag layout { \osp #'(2.5 . 0) as4(\prallprall } \tag midi { as(\prall }
      b8) |
    \tag layout { \osp #'(2.5 . 0) as4(\prallprall } \tag midi { as(\prall }
      b8) |
    \tag layout { \osp #'(2.5 . 0) as4(\prallprall } \tag midi { as(\prall }
      b8) |
    \tag layout { <c ds>4(\prallprall } \tag midi { <c ds>(\prall } <b e>8) |
    \tag layout { <c ds>4(\prallprall } \tag midi { <c ds>(\prall } <b e>8) |
    \tag layout { <c ds>4(\prallprall } \tag midi { <c ds>(\prall } <c e>8) |
    \tag layout { <b fs'>4(\prallprall } \tag midi { <b fs'>4(\prall }
      <b e g>8) |
    \tag layout { <b fs'>4(\prallprall } \tag midi { <b fs'>4(\prall }
      <b e g>8) |
    
    \barNumberCheck 121
    <c a'>4 <c e a>8-> |
    <b ds a'>4 <c e a>8-> |
    <b ds a'>4 <c e a>8-> |
    <b ds fs a>8-. <a' c>( <g b>) |
    \voiceOne <fs a>8( <e g>) <ds fs>-. |
    g4. |
    \oneVoice <cs, g'>4 d8-. |
    <g, a cs e g>8-. <g' b>( <fs a>) |
    
    \barNumberCheck 129
    \voiceOne <e g>8( <d fs>) <cs e>-. |
    \oneVoice <d fs>16( a' d, fs a, cs |
    b16 d g, b d, g |
    fs16 a d, fs a, cs |
    \clef bass b16 d g, b d, g |
    fs16 d a' fs d' a |
    \clef treble fs'16 d a' fs d' a) |
    d'16( a fs d fs d' |
    
    \barNumberCheck 137
    cs16 a e cs a cs) |
    cs'16( a e cs a cs) |
    cs'16( a e cs a cs) |
    cs'16-\slurShapeD ( a e cs a e |
    cs16\noBeam \staffDown a e cs a e |
    a,4.->) |
    \staffUp r8 d'''-. f(~ |
    f8 e g |
    
    \barNumberCheck 145
    bf8 a cs, |
    e8 d) bf-. |
    \voiceOne r8 d f(~ |
    f8 e g |
    \oneVoice bf8 a cs, |
    e8 d) bf8-. |
    \voiceOne r8 \osp #'(0 . -1.5) e( f~ |
    f8 fs g~ |
    
    \barNumberCheck 153
    \oneVoice g8 f cs) |
    cs8( d cs |
    \voiceOne d8 e f~ |
    f8 fs g~ |
    \oneVoice g8 f cs) |
    cs8( d cs |
    \voiceOne d8 e f~ |
    \set tieWaitForNote = ##t
    f8) \oneVoice \tag layout { <bf, cs e>4*1/4~ s8.-\movePrallB \prallprall }
      \tag midi { << { <bf e>4 } { cs\prall } >> } |
    
    \barNumberCheck 161
    q8 \tag layout { <a d f>4*1/4~ s8.-\movePrallC \prallprall }
      \tag midi { << { <a f'>4 } { d\prall } >> } |
    q8 <g, a cs e g>4~ |
    q8 <g bf d e g>4~ |
    q8 <g a cs e g>4~ |
    q8 <g bf d e g>4~ |
    q8 <g a cs e g>4~ |
    q8 <g bf d e g>4 |
    <g a cs e g>8-.\noBeam <g' bf>( <f a> |
    
    \barNumberCheck 169
    <e g>8 <d f>) <a cs e>-. |
    \voiceOne <d f>8( <cs e>) <d f>-. |
    \oneVoice <bf d e g>8( <a f'>) <g e'>-. |
    r8 <cs e g bf>( <f a> |
    <e g>8 <d f>) <a cs e>-. |
    <a d f>8( <cs e>) <d f>-. |
    <g, bf d e g>8( f') <a, cs e>-. |
    d8-.\noBeam d,16-. d-. d-. d-. |
    
    \barNumberCheck 177
    % staccato added for consistency
    d8-. d16-. d-. d( fs! |
    d8-.) d16-. d-. \osp #'(0.5 . 0) d( fs |
    d8-.) d16-. d-. \osp #'(0.5 . 0) d( fs |
    d8-.) d16-. d-. \osp #'(0.5 . 0) d( fs |
    d8-.) d16-. d-. \osp #'(0.5 . 0) d( fs |
    d8-.) d16-. d-. \osp #'(0.5 . 0) d( fs |
    d8-.) d16-. d-. d-\slurShapeE _( fs |
    \clef bass fs,16)( d a' fs d' a |
    
    \barNumberCheck 185
    \clef treble fs'16 d a' fs d' a) |
    d'16( a fs d a fs |
    b16 g fs e d cs) |
    d''16( a fs d a fs |
    b16 g fs e d cs) |
    d16( a fs' a, d a |
    e'16 a, fs' a, g' a, |
    fs'16 a, a' a, d a |
    
    \barNumberCheck 193
    e'16 a, fs' a, g' a, |
    fs'16)( d a' fs d' a |
    fs'16 d a' fs d' a |
    b16 g fs e d cs |
    d8-.) d'-. \clef bass d,,,-.\noBeam |
    a4.->( |
    d8-.)\noBeam \clef treble d'''-.\noBeam \clef bass d,,,-. |
    a4.-> |
    
    \barNumberCheck 201
    \clef treble d'''16( a fs d a fs |
    b16 g fs e d cs) |
    d''16( a fs d a fs |
    b16 g fs e d cs) |
    \osp #'(0 . -2) d'16( a fs d a fs |
    \clef bass b16 g fs e d cs |
    d4.) \clef treble |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*32 |
    
    \barNumberCheck 33
    s4. |
    \time 4/4
    s1 |
    R1\fermata |
    \time 3/8
    s4. |
    \voiceFour f''4.( |
    d4.) |
    s4.*2 |
    
    \barNumberCheck 41
    f4.( |
    d4.) |
    s4.*6 |
    
    \barNumberCheck 49
    s4.*16 |
    
    \barNumberCheck 65
    s4.*2 |
    % e is dotted according to an urtext, and measure 71
    e,4. |
    f4. |
    s4.*2 |
    e4. |
    s4. |
    
    \barNumberCheck 73
    s4.*16 |
    
    \barNumberCheck 89
    s4.*7 |
  }
  \repeat volta 2 {
    s4. |
    
    \barNumberCheck 97
    a'8( g) f-. |
    f8( e) d-. |
    s4.*2 |
    g8( f) e-. |
    e8( d) cs-. |
    s4.*2 |
    
    \barNumberCheck 105
    f8( e) d-. |
    d8( cs) <b d>-. |
    s4.*6 |
    
    \barNumberCheck 113
    s4.*8 |
    
    \barNumberCheck 121
    s4.*4 |
    b4. |
    b8( cs) d!-. |
    s4.*2 |
    
    \barNumberCheck 129
    a4. |
    s4.*7 |
    
    \barNumberCheck 137
    s4.*4 |
    \oneVoice s16 r r8 r |
    R4. |
    s4.*2 |
    
    \barNumberCheck 145
    s4.*2 |
    \voiceFour a4.( |
    bf4.) |
    s4.*2 |
    a4.( |
    bf4.) |
    
    \barNumberCheck 153
    s4.*2 |
    a4.( |
    bf4.) |
    s4.*2 |
    a4.~ |
    a8 s4 |
    
    \barNumberCheck 161
    s4.*8 |
    
    \barNumberCheck 169
    s4. |
    % a is dotted in an urtext
    a4. |
    s4.*6 |
    
    \barNumberCheck 177
    s4.*24 |
    
    \barNumberCheck 201
    s4.*7 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s4.*16 |
    
    \barNumberCheck 17
    s4.*2 |
    \voiceThree b4. |
    a4. |
    g4. |
    fs4. |
    b4. |
    a4. |
    
    \barNumberCheck 25
    g4. |
    fs4. |
    a4. |
    gs4( a8) |
    gs4( a8) |
    gs4( a8) |
    s4.*2 |
    
    \barNumberCheck 33
    s4. |
    \time 4/4
    s1*2 |
    \time 3/8
    s4.*5 |
    
    \barNumberCheck 41
    s4.*32 |
    
    \barNumberCheck 73
    s4. |
    fs4. |
    e4. |
    d4. |
    s4.*4 |
    
    \barNumberCheck 81
    s4.*8 |
    
    \barNumberCheck 89
    s4.*7 |
  }
  \repeat volta 2 {
    s4. |
    
    \barNumberCheck 97
    s4.*80 |
    
    \barNumberCheck 177
    b'!4. |
    a4. |
    g4. |
    fs4. |
    b4. |
    a4. |
    g4. |
    s4. |
    
    \barNumberCheck 185
    s4.*16 |
    
    \barNumberCheck 201
    s4.*7 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    <d, a' d>8\arpeggio r r |
    <d a' d>8\arpeggio r r |
    <d a' d>8\arpeggio r r |
    <d a' d>8\arpeggio r r |
    <d a' d>8\arpeggio r r |
    <d a' d>8\arpeggio r r |
    r8 a'16( b cs d |
    e16 fs g a b cs |
    
    \barNumberCheck 9
    \clef treble d16 e fs g a b32 cs |
    d8-.) r r |
    \clef bass r8 a,,16( b cs d |
    e16 fs g a b cs |
    \clef treble d16 e fs g a b32 cs |
    d4) fs,8( |
    g8-.) a-. a,-. |
    d4-> \clef bass fs,8( |
    
    \barNumberCheck 17
    \addStaccato {
      g8) a a, |
      d8 d, d' |
      \voiceTwo g8 g, g' |
      fs8 fs, fs' |
      e8 e, e' |
      d8 d, d' |
      g8 g, g' |
      fs8 fs, fs' |
      
      \barNumberCheck 25
      e8 e, e' |
      d8 d, d' |
      fs, d' fs, |
    }
    e( e' fs,) |
    e( e' fs,) |
    e( e' fs,) |
    \override Parentheses.font-size = #-2
    \oneVoice \startParenthesis \parenthesize e4.~ |
    e4.~ |
    
    \barNumberCheck 33
    e4.~ |
    \time 4/4
    \endParenthesis \parenthesize e4 r r2 |
    s1 |
    \time 3/8
    \clef treble <a'' c>8 q q |
    <d, a'>8 q q |
    <d a' b>8 q q |
    <c e b'>8( <c e a>) q |
    <c a'>8 q q |
    
    \barNumberCheck 41
    <d a'>8 q q |
    <d a' b>8 q q |
    <c e b'>8( <c e a>) q |
    <c a'>8 q q |
    \clef bass <gs d' e>8 <gs d' f> q |
    <gs d' e>8 q q |
    <a e'>8 q q |
    <a c e>8 q q |
    
    \barNumberCheck 49
    <gs d' e>8 <gs d' f> q |
    <gs d' e>8 q q |
    <a e'>8 q q |
    <gs a b d>8 q q |
    <a c e>8 q q |
    <gs a b d>8 q q |
    <a c e>8 q q |
    <g! b c>8 q q |
    
    \barNumberCheck 57
    <f a c>8 q q |
    <e a c>8 q q |
    <d a' b>8 q q |
    <c e a>8 q q |
    <b d e gs>8 q q |
    <a f' a>8 q q |
    <gs d' e>8 q q |
    <f a d>8 q q |
    
    \barNumberCheck 65
    <e b' e>4. |
    r4 q8-. |
    <a e' a>4 <f' a>8-. |
    <d a' b>4. |
    <e, b' e>4. |
    r4 q8-. |
    <a e' a>4 <f' a>8-. |
    d8( e) e,-. |
    
    \barNumberCheck 73
    \addStaccato {
      a8 cs! a |
      \voiceTwo d8 d, d' |
      cs8 cs cs |
      b8 b b |
    }
    \oneVoice <a cs>4. |
    <a e' a>4.~ |
    q4 cs8-. |
    d8( e) e,-. |
    
    \barNumberCheck 81
    a8-.\noBeam \clef treble a'''-.\noBeam \clef bass a,,,-. |
    e4.->( |
    a8-.)\noBeam \clef treble a'''-.\noBeam \clef bass a,,,-. |
    e4.->( |
    a4) cs8-. |
    d8( e) e,-. |
    a'16( e' cs e a, e' |
    e,16 e' b e gs, e' |
    
    \barNumberCheck 89
    a,16 e' cs e a, e' |
    e,16 e' b e gs, e' |
    a,4) cs,8-. |
    d8( e) e,-. |
    a8-. a'-. cs,-. |
    d8( e) e,-. |
    a4. |
  }
  \clefAfterBarLine
  \repeat volta 2 {
    \clef treble a''4.->~ |
    
    \barNumberCheck 97
    a8 a-. a->~ |
    a8 a-. a->~ |
    a8 a-. a-. |
    a,4.->~ |
    a8 a'-. a->~ |
    a8 a-. a->~ |
    a8 a-. a-. |
    a,4.->~ |
    
    \barNumberCheck 105
    a8 a'-. a-. |
    a,8( a') gs-. |
    \addStaccato {
      <a e'>8 q q |
      gs8 gs gs |
      <a e'>8 q q |
      gs8 gs gs |
      <a e'>8 q q |
      <g! e'>8 q q |
      
      \barNumberCheck 113
      <fs e'>8 q <g e'> |
      <fs e'>8 q <g e'> |
      <fs e'>8 q <g e'> |
    }
    <fs a>8-. q( g) |
    <fs a>8-. q( g) |
    <fs a>8-. q( <e a>) |
    <ds a'>8-. q( <e g>) |
    <ds a'>8-. q( <e g>) |
    
    \barNumberCheck 121
    <c e fs a>8-. q-. q-> |
    <b ds fs a>8-. q-. <c e fs a>-> |
    <b ds fs a>8-. q-. <c e fs a>-> |
    <b ds fs a>8-. r r |
    \clef bass b8( cs!) ds-. |
    e8( g) fs-. |
    e8(\prall g) d-. |
    cs8-. r r |
    
    \barNumberCheck 129
    a8( b) cs-. |
    d8-. d,-. fs-. |
    g8-. d-. g,-. |
    d'4 d,8-. |
    g8-. g-. g-. |
    d4.-> |
    d4.-> |
    d4.-> |
    
    \barNumberCheck 137
    a4.-> |
    a4.-> |
    a4.-> |
    a8-. r r |
    r16 s16 s4 |
    s4. |
    <d'' f>8 q q |
    <g, d' e>8 q q |
    
    \barNumberCheck 145
    <g a cs e>8 q q |
    <f a d>8 q q |
    q8 q q |
    <g d' e>8 q q |
    <g a cs e>8 q q |
    <f a e'>8( <f a d>) q |
    q8 q q |
    <g bf e>8 q q |
    
    \barNumberCheck 153
    <a d e g>8 q q |
    <bf d g>8 q q |
    <f a d>8 q q |
    <g bf d>8 q q |
    <a d e g>8 q q |
    <bf d g>8 q q |
    <f a d>8 q q |
    <g bf d e>8 q q |
    
    \barNumberCheck 161
    <f a d>8 q q |
    <e g a cs>8 q q |
    <d g bf d e>8 q q |
    <cs g' a d e>8 q q |
    <bf d g>8 q q |
    <a d e g a>8 q q |
    <g bf d g a>8 q q |
    <a d e g a>8-. r r |
    
    \barNumberCheck 169
    r4 q8-. |
    <d a' d>4 <bf' d>8-. |
    <g bf d e>4. |
    <a, d e g a>4. |
    r4 q8-. |
    <d a' d>4 <bf d g a>8-. |
    <g d' g a>4 <a e' g a>8-. |
    d,4. |
    
    \barNumberCheck 177
    \addStaccato {
      \voiceTwo g'8 g, g' |
      fs8 fs, fs' |
      e8 e, e' |
      d8 d, d' |
      g8 g, g' |
      fs8 fs, fs' |
      e8 e, e' |
    }
    \oneVoice d,4. |
    
    \barNumberCheck 185
    d4. |
    <d d'>4 <fs fs'>8-. |
    <g g'>8( a') a,-. |
    <d, d'>4 <fs fs'>8-. |
    <g g'>8( a') a,-. |
    d8-.\noBeam \clef treble d'''-.\noBeam \clef bass d,,,-. |
    a4.( |
    d8-.)\noBeam \clef treble d'''-.\noBeam \clef bass d,,,-. |
    
    \barNumberCheck 193
    a4.( |
    d,4.) |
    d4. |
    g'8( a) a,-. |
    \clef treble d'16( a' fs a d, a' |
    a,16 a' e a cs, a' |
    d,16 a' fs a d, a' |
    a,16 a' e a cs, a' |
    
    \barNumberCheck 201
    d,8-.) \clef bass d,-. fs-. |
    g8( a) a,-. |
    <d, d'>4 <fs fs'>8-. |
    <g g'>8( <a a'>) a-. |
    d8-. d,-. fs-. |
    g8( a) a,-. |
    d4.-> \clef treble |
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
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 9
    s4.*8 |
    
    \barNumberCheck 17
    s4. |
    s8 s4\p |
    s8\f s4\p |
    s8\f s4\p |
    s8\f s4\p |
    s8\f s4\p |
    s4.\p |
    s4. |
    
    \barNumberCheck 25
    s4.*3 |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 33
    s4. |
    \time 4/4
    s1-\tweak Y-offset #-2 ^\veloce |
    s1 |
    \time 3/8 |
    s4.\p |
    s4.*4 |
    
    \barNumberCheck 41
    s4.*4 |
    s4.\mf |
    s4.*2 |
    s4.\p |
    
    \barNumberCheck 49
    s4.*3 |
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    s4.\p |
    
    \barNumberCheck 57
    s4.*3 |
    s8 s4\cresc |
    s4.*4 |
    
    \barNumberCheck 65
    s8\f s4\p |
    s4 s8\crescWO |
    s4.*2 |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 73
    s8 s4\p |
    s8\f s4\p |
    s8\f s4\p |
    s8\f s8.\p\< s16\! |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 81
    s4.\p |
    s4. |
    s4.\cresc |
    s4.*3 |
    s4.\f |
    s4. |
    
    \barNumberCheck 89
    s4.*7 |
  }
  \repeat volta 2 {
    s8\f s4\p |
    
    \barNumberCheck 97
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s8 s\< s\! |
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s8 s\< s\! |
    
    \barNumberCheck 105
    s4\> s8\! |
    s4\> s8\! |
    s4.\mf |
    s4.\p |
    s4.\mf |
    s4.\p |
    s4.\mf |
    s4. |
    
    \barNumberCheck 113
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    s4\> s8\! |
    
    \barNumberCheck 121
    s4.\f |
    s4.*4 |
    s4 s8\mf |
    s4. |
    s4.\f |
    
    \barNumberCheck 129
    s4.*8 |
    
    \barNumberCheck 137
    s4.*6 |
    s4.\p |
    s4. |
    
    \barNumberCheck 145
    s4.*8 |
    
    \barNumberCheck 153
    s4.*6 |
    s4\< s8\! |
    s8\f s4\p |
    
    \barNumberCheck 161
    s4.\cresc |
    s4. |
    s4.\f |
    s4.*4 |
    s8\f s4\p |
    
    \barNumberCheck 169
    s4 s8\cresc |
    s4.*2 |
    s4.\f |
    s4.*3 |
    s8 s4\p |
    
    \barNumberCheck 177
    s8\f s4\p |
    s8\f s4\p |
    s8\f s4\p |
    s8\f s4\p |
    s4.\p |
    s4. |
    s8 s8.\< s16\! |
    s4.\f |
    
    \barNumberCheck 185
    s4.*5 |
    s4.\p |
    s4. |
    \moveCrescA s4.-\tweak Y-offset #-1 \cresc |
    
    \barNumberCheck 193
    s4.*4 |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 201
    s4.*7 |
  }
}

pedal = {
  \repeat volta 2 {
    s4.\sd |
    s4.*4 |
    s4.\su |
    s4.*2 |
    
    \barNumberCheck 9
    s4.*8 |
    
    \barNumberCheck 17
    s4.*2 |
    s4.\sd |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    s4.\su |
    s4. |
    
    \barNumberCheck 25
    s4.*6 |
    s4.\sd |
    s4. |
    
    \barNumberCheck 33
    s4. |
    \time 4/4
    s1\su |
    s2.-\tweak Y-offset #-2 \sd s4\su |
    \time 3/8
    s4.*5 |
    
    \barNumberCheck 41
    s4.*8 |
    
    \barNumberCheck 49
    s4.*7 |
    s8 s4\sd |
    
    \barNumberCheck 57
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s8-\tweak Y-offset #-0.5 \su s4-\tweak Y-offset #-0.5 \sd |
    s8-\tweak Y-offset #-1 \su s4-\tweak Y-offset #-1 \sd |
    s8-\tweak Y-offset #1 \su s4-\tweak Y-offset #1 \sd |
    s8\su s4\sd |
    
    \barNumberCheck 65
    s4.\su |
    s4.*7 |
    
    \barNumberCheck 73
    s4. |
    s4.-\tweak Y-offset #-2 \sd |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    s4.\su |
    s4.*3 |
    
    \barNumberCheck 81
    s4.*7 |
    s4.\sd |
    
    \barNumberCheck 89
    s4.\su |
    s4.\sd |
    s4.\su |
    s4.*4 |
  }
  \repeat volta 2 {
    s4.|
    
    \barNumberCheck 97
    s4.*32 |
    
    \barNumberCheck 129
    s4.*5 |
    s4.\sd |
    s4.* 2 |
    
    \barNumberCheck 137
    \tag layout { s4.\sd } \tag midi { s\sud } |
    s4.*4 |
    s4.-\tweak Y-offset #-3.5 \su |
    s4.*2 |
    
    \barNumberCheck 145
    s4.*8 |
    
    \barNumberCheck 153
    s4.*7 |
    s8 s4\sd |
    
    \barNumberCheck 161
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s8\su s4\sd |
    s4.\su |
    
    \barNumberCheck 169
    s4.*8 |
    
    \barNumberCheck 177
    s4.\sd |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd } \tag midi { s\sud } |
    s4.\su |
    s4.*2 |
    s4.\sd |
    
    \barNumberCheck 185
    s4. |
    s4.\su |
    s4.*6 |
    
    \barNumberCheck 193
    s4.*5 |
    s4.\sd |
    s4.\su |
    s4.\sd |
    
    \barNumberCheck 201
    s4.\su |
    s4.*6 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 80
    s4.*32 |
    
    \barNumberCheck 33
    s4. |
    \time 4/4
    \set Score.tempoHideNote = ##t
    \once \override Score.MetronomeMark.Y-offset = #6.5
    \tempo "Moderato" 4 = 120
    s1*2 |
    \time 3/8
    \tempo "Tempo I" 4. = 80
    s4.*5 |
    
    \barNumberCheck 41
    s4.*48 |
    
    \barNumberCheck 89
    s4.*5 |
    s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    \tempo 4. = 60 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s4. |
    
    \barNumberCheck 97
    s4.*104 |
    
    \barNumberCheck 201
    s4.*5 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          \tempo 4. = 60 s4. |
        }
        {
          \tempo 4. = 69 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*5 \break
  s4.*5 \break
  s4.*6 \break
  s4.*6 \break
  s4.*5 \pageBreak
  
  % page 2
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = 
    #'((alignment-distances . (13)))
  s1*2 s4. \break
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \pageBreak
  
  % page 3
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \pageBreak
  
  % page 4
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 5
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 6
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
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
