%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in D minor"
  opus = "K.120"
  source = "https://ks15.imslp.org/files/imglnks/usimg/9/9b/IMSLP626902-PMLP335915-Sonata_K._120_(as_L._215).pdf"
}

% TODO remove me
\paper {
  ragged-right = ##t
  ragged-last-bottom = ##t
  min-systems-per-page = #0
}

%
% Positions and shapes
%

% TODO None

%
% Music
%

global = {
  \time 12/8
  \key d \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \partial 8*11 a'8-. a-.  a'-. a-. g-. \grace { f16( } f4.)(\trill e4.) |
    r8 a( d,  b g' cs,  d a' a,  b g' cs, |
    d8 a' d,  b g' cs, d4.)  r8 <a f'>4~ |
    q8 <g e'>( <f d'>~  \stemDown q) q( <e cs'>  d'4.) r8 <a f'>4~ |
    q8 <g e'>( <f d'>~  \stemDown q) q( <e cs'>  d' f, d \stemNeutral a') a( g |
    f4 d8  a b cs  d) d( e  f g a) |
    r8 <d bf'>( <c a'>  <bf! g'>) q( <a f'>) \clef bass c,,4( d8  e f g) |
    \clef treble r8 <c' a'>( <bf g'>  <a f'>) q( <g e'>) \clef bass bf,,4( c8  d e f) |
    \clef treble r8 <bf' g'>( <a f'>  <g e'>) q( <f d'>) \clef bass a,,4( b8  cs d e) |
    
    \barNumberCheck 9
    \clef treble r8 <a' f'>( <g e'>  <f d'>) q( <e c'!>~  q) <d b'>( <c a'>~  q) <b g'>( <a f'> |
    <gs e'>8) e'-. e-.  e'-. e-. d-. \grace { c16( } c4.)(\trill b) |
    r8 \stemUp e( a,  f d' gs,  a e' a,  f d' gs, |
    \stemDown a8) <a f'>( <g e'> \voiceOne d'4.~  d8) d( c  b) b( a |
    gs8 e gs  a gs a  <gs b> <a c> <b d>  <a c> <gs b> <a c> |
    <gs b>8 <a c> <b d>  <c e> <b d> <c e>  <b d> <a c> <b d>  <a c> <gs b> <a c> |
    b8 a gs  a gs a \hideNoteHead gs8) s c'-.^\ms s4 b8-. |
    s4 a8-.  s4 gs8-.  <c,, a'>( <d b'> <e c'>  d' e f~ |
    
    \barNumberCheck 17
    f8 e d~  d c b  c d e  d e f) |
    \oneVoice r8 b-. gs-. \clef bass \grace { f,,16( } f4.)(\trill e8-.)\noBeam \clef treble b'''-. gs-. \clef bass \grace { f,,,16( } f4.)(\trill |
    e8-.)\noBeam \clef treble c''''-. a-. \clef bass \grace { d,,,16( } d4.)(\trill c8-.)\noBeam \clef treble c'''-. a-. \clef bass \grace { d,,,,16( } d4.)(\trill |
    c8-.)\noBeam \clef treble a''''-. e-. \clef bass \grace { b,,16( } b4.)(\trill a8-.)\noBeam \clef treble a'''-. e-. \clef bass \grace { b,,16( } b4.)(\trill |
    a8-.) c( e  f gs b  e a,) <b d>(~  q <a c> <gs b>) |
    \clef treble <c a'>8^( <d b'> <e c'> \voiceOne d' e f~  f e d~  d c b) |
    \oneVoice <c, a'>8^( <d b'> <e c'> \voiceOne d' e f~  f e d~  d c b) |
    c8( <b d> <c e>  <d f>) <f gs>4->(  a8 e) d(~  d c b |
    
    \barNumberCheck 25
    c8)( <b d> <c e>  <d f>) <f gs>4->(  a8 e) d(~  d c b |
    a8)
  }
  \oneVoice <a cs>8( <b d>  <cs e>) q( <d fs>  <cs e>4.~ e4) a8(~ |
  \voiceOne a8 gs fs~  fs e d  cs)\noBeam \oneVoice <d fs>( <e g>  <fs a>) q( d' |
  a4.~ a4) d8( \voiceOne d cs b~  b a g~ |
  \oneVoice g8 fs e  d cs b  a g fs) \grace { g16( } g4.)\trill |
  r8 c!( bf!  a) a( g  fs) fs( g  a) a( bf |
  <d, fs a c>8)\arpeggio c'( bf  a) a( g  fs) fs( g  a) a( bf |
  c8 d) <c ef>-. \repeat unfold 3 { <c ef>( <b d>) <c ef>-. } |
  
  \barNumberCheck 33
  <b d>8( <a c>) <b d>-.  <b d>8( <a c>) <b d>-. \voiceOne <b d>8( <a c>) <b d>-.  a( gs a |
  gs8 fs gs  a gs a  gs fs gs  a gs a |
  gs8 a b)  b( c d)  d( c b)  b(c d |
  <a c>8 b a  b c d  c b a  b c d |
  c8 b c)~  c( b c  bf a g  a bf c |
  bf8 a g  a bf c  bf a bf)~  bf_( a bf |
  a8 g f  g a bf  a g f  g a bf |
  \voiceFour a8 g a f e f  d cs d 
  << 
    { e4 d8) | } 
    \new Voice { \voiceOne g8 g( f) | } 
  >>
  
  \barNumberCheck 41
  \oneVoice r8 <cs e>( <d f>  <e g>) q( <f a>~  q <g bf> <f a>  <e g> < d f> <cs e> |
  <d f>8)d( e  f g a)  r8 <d bf'>( <c a'>  <bf g'>) q( <a f'>) |
  \clef bass c,,4( d8  e f g) \clef treble r <c' a'>( <bf g'>  <a f'>) q( <g e'>) |
  \clef bass bf,,4( c8  d e f) \clef treble r <bf' g'>( <a f'>  <g e'>) q( <f d'>) |
  \clef bass a,,4( b8  cs d e) \clef treble r <a' f'>( <g e'>  <f d'>) q( <e c'!>~ |
  q8) <d bf'>( <cs a'>  <d bf'> <cs a'> <d bf'>  <cs a'> <d bf'> <cs a'>  <d bf'> <cs a'> <d bf'> |
  <cs a'>8 <d b'> <e cs'>~  q) <d b'>^( <e cs'>  <f d'> <e cs'> <f d'>  \stemUp <g e'> <f d'> <g e'> |
  <a f'>8 <g e'> <a f'> \voiceOne g' a bf!~  bf a g~  g f e |
  
  \barNumberCheck 49
  d8 e f  e d cs  d cs d  e f g |
  f8 e f  e d cs  d e f  e f g |
  f8 e f  g a bf~  bf a g~  g f e |
  f8 e f  g a bf~  bf a g~  g f e |
  f8)( <e g> <f a>  <g bf>8) <bf cs>4(  d8 a) g(~  g f e |
  f8 <e g> <f a>  <g bf>8) <bf cs>4(  d8 a) g(~  g f e |
  d8) \oneVoice <f, a>( <e g>~  q <d f> <cs e>  d)\noBeam \clef bass <f, a>( <e g>~  q <d f> <cs e>  |
  % 1st volta
  d8)
}

rightHandLower = \relative {
  \repeat volta 2 {
    \partial 8*11 s8*11 |
    s1.*8 |
    
    \barNumberCheck 9
    s1.*3 |
    s4. \voiceFour f'8 f( e d2.) |
    s2. e |
    e2. e |
    s2. gs8( c e,  f d  b' |
    e,8 c a'~  a b gs  \hideNoteHead c,8) s4  f4 g8( |
    
    \barNumberCheck 17
    a4.~ a4 gs8  a4.) a |
    s1.*4 |
    s4. f4 gs8(  a4 b8~  b a gs) |
    s4. f4 gs8(  a4 b8~  b a gs) |
    a2.~ a4 b8(~  b a gs |
    
    \barNumberCheck 25
    a2.~ a4) b8(~  b a gs |
    a8)
  }
  s4 s4. s2. |
  b4 s8 s4. s2. |
  s2. e4 s8 s4. |
  s1.*4 |
  
  \barNumberCheck 33
  s2. f,4. f |
  e4. f e f |
  e4. e <e gs> e |
  e1.~ |
  e4. d~ d2.~ |
  d2.~ d4. c~ |
  c1. |
  s1. |
  
  \barNumberCheck 41
  s1.*7 |
  s4. bf'!4 cs8(  d4 e8  a, d cs |
  
  \barNumberCheck 49
  a4.) bf( a2.) |
  d8( cs d bf4.  a) cs8( d e |
  d4) a8(  bf4) cs8(  d4 e8  a,8 d cs |
  d4) a8(  bf4) cs8(  d4 e8  a,8 d cs |
  d2.~ d4) e8(~  e d cs |
  d2.~ d4) e8(~  e d cs |
  \hideNoteHead d8) s4 s4. s2. |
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
    \partial 8*11 s8*11 |
    s1.*24 |
    
    \barNumberCheck 25
    s1. |
    s8
  }
  s4 s4. s2. |
  s4 \clef treble \voiceThree a'8( b4. a8) s4 s4. |
  s2. s4 d8( e4. |
  \hideNoteHead d4) s8 s4. s2. |
  s1.*3 |
  
  \barNumberCheck 33
  s2. s4. f8-. f-. f-. |
  \repeat unfold 12 { e8-. } |
  
}

leftHandLower = \relative {
  \repeat volta 2 {
    \partial 8*11 r8 r r4 r8 \clef treble r a-. a-.  a'-. a-. g-. |
    f8-. d( d  g e g  d f d  g e a |
    f8 d f  g e a)  r f( a) \clef bass bf,,-. d'( f) |
    g,,4.( a)  r8 f''( a)  bf,,-. d'( f) |
    g,,4.( a d,)  f''8-. f( e) |
    r8 \clef treble f'( d  a') a( g  f a g  f e d) |
    \clef bass g,,,4.( bf!) \clef treble r8 g'''( f  e d c) |
    \clef bass f,,,4.( a) \clef treble r8 f'''( e  d c bf) |
    \clef bass e,,,4.( g) \clef treble r8 e'''( d  cs b a) |
    
    \barNumberCheck 9
    \clef bass d,,,4._( d' d, d' |
    e,2.) r8 e'-. e-.  e'-. e-. d-. |
    c8-. a( c  d b e  c a c  d b e |
    c4 a8) \clef treble r8 a''( g  f) f( e  d) d( c) |
    \clef bass e,,4 \clef treble e''8( f4.) \clef bass e,,,4 \clef treble gs'''8( a4.) |
    \clef bass e,,,4 \clef treble b''''8( c4.) \clef bass e,,,,4 \clef treble gs'''8( a4.) |
    \clef bass e,,,4 \clef treble e'''8( f4.) \clef bass e,,4-> s8 d4-> s8 |
    c4-> s8 b4-> s8 a4-> a'8(  f e d |
    
    \barNumberCheck 17
    c4 d8 e4 e,8  a4) a'8( f' e d) |
    \clef treble <e gs b>4. <f a b>( <e gs b>) <f a b>( |
    <e a c>4.) <d gs a b>( <c e a>) <d e gs b>( |
    <c e a>4.) <b d e gs>( <a c e a>) <b d e gs>( |
    \override Parentheses.font-size = #6
    \parenthesize <a c e a>8) r r \clef bass d,4._( c4 d8  e4 e,8 |
    a4) a'8(  f e d  c4 d8  e4 e,8 |
    a4) a'8(  f e d  c4 d8  e4 e,8 |
    a4) a'8(  f e d  c4 d8  e4 e,8 |
    
    \barNumberCheck 25
    a4) a'8(  f e d  c4 d8  e4 e,8 |
    a8)
  }
  r8 r  r4 r8  r <a' cs>( <b d>  <cs e>) q( <d fs> |
  e4) \clef treble \voiceTwo fs8(  gs4 e8  a) \oneVoice r r  r4 r8 |
  r8 <d, fs>( <e g!>  <fs a>) q( <g b>  a4) \voiceFour b8( cs4 a8 |
  \oneVoice d4)( cs8  b a g  fs e d  e cs a) |
  r8 <d fs a>\arpeggio r  r c''( bf!  a) a( g  fs) fs( g |
  a8) a( bf  c) c( bf  a) a( g  fs) fs-. fs-. |
  \addStaccato {
    \repeat unfold 12 { fs8 } |
    
    \barNumberCheck 33
    f!8 \repeat unfold 8 { f } 
  }
  \voiceTwo d4. |
  d4. d d d |
  \oneVoice <d e>8( fs gs)  gs( a b)  b( a gs)  gs( fs e) |
  \clef bass a,,4 \clef treble c''8-. \clef bass e,,,4 \clef treble b'''8-. \clef bass a,,4 \clef treble c''8-. \clef bass e,,,4 \clef treble b'''8-. |
  \clef bass a,,4 \clef treble c''8-. \clef bass d,,,4 \clef treble c'''8-. \clef bass g,,4 \clef treble bf''!8-. \clef bass d,,,4 \clef treble a'''8-. |
  \clef bass g,,4 \clef treble bf''8-. \clef bass d,,,4 \clef treble a'''8-. \clef bass g,,4 \clef treble bf''8-. \clef bass c,,,4 \clef treble bf'''8-. |
  \clef bass f,,4 \clef treble a''8-. \clef bass c,,,4 \clef treble g'''8-. \clef bass f,,4 \clef treble a''8-. \clef bass c,,,4 \clef treble g'''8-. |
  \clef bass f,,4 \clef treble a''8-. \clef bass d,,,4 \clef treble a'''8-. \clef bass bf,,,4 \clef treble bf'''8-. \clef bass g,,,4 \clef treble bf'''8-. |
  
  \barNumberCheck 41
  \clef bass a,,,4. a a a |
  \clef treble r8 a'''( g  f e d) \clef bass g,,,4.( bf) |
  \clef treble r8 g'''( f  e d c) \clef bass f,,,4.( a) |
  \clef treble r8 f'''( e  d c bf) \clef bass e,,,4.( g) |
  \clef treble r8 e'''( d  cs b a) \clef bass d,,,4.( f |
  g4.) g'( a g |
  a4. g <f d'> <e cs'> |
  d4 d'8  g,4 e'8  f,4 g8  a4 a,8 |
  
  \barNumberCheck 49
  d4) \clef treble d'''8-. \clef bass g,,,4 \clef treble cs''8-. \clef bass d,,,4 \clef treble d'''8-. \clef bass e,,,4 \clef treble \once \omit Accidental cs'''8-. |
  \clef bass d,,,4 \clef treble d'''8-. \clef bass g,,,4 \clef treble cs''8-. \clef bass d,,,4 \clef treble d'''8-. \clef bass e,,,4 \clef treble \once \omit Accidental cs'''8-. |
  \clef bass d,,,4( d'8  bf a g  f4 g8  a4 a,8 |
  d4) d'8(  bf a g  f4 g8  a4 a,8 |
  d4) d'8(  g,4 e'8  f, d' g,  a4 a,8 |
  d4) d'8(  g,4 e'8  f, d' g,  a4 a,8 |
  d4) g8(  a4 a,8  d,4) g8(  a4 a,8 |
  % 1st volta
  d8)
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
  % TODO remove
  % \override TextScript.Y-offset = #-0.5
  % \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 8*11 s8*5\p\cresc s2.\f |
    s8 s4\p\cresc s4. s2. |
    s2. s\f |
    s2. s8 s4\p s4. |
    s1. |
    s2. s\cresc |
    s1.\f |
    s1.*2 |
    
    \barNumberCheck 9
    s1.*2 |
    s8 s4\p s4.\cresc s2. |
    s1.\f |
    s1.*4 |
    
    \barNumberCheck 17
    s1. |
    s1.\f |
    s1.*2 |
    s2. s4 s8\> s4 s8\! |
    s4.\p\< s4 s8\!  s4.\> s4 s8\! |
    s4.\< s4 s8\!  s4.\> s4 s8\! |
    s4.\< s8 s4\f  s4 s8 s4.\> |
    
    \barNumberCheck 25
    s4.\< s8 s4\f  s2. |
    s8
  }
  s4\p s4. s2. |
  s1.*3 |
  s2. s4.\< s4 s8\! |
  s2.\p s\< |
  s4 s8\mf s4. s2. |
  
  \barNumberCheck 33
  s1.\p |
  s4. s\cresc s2. |
  s4. s\< s\> s4\< s8\! |
  s1.\mf |
  s1.*4 |
  
  \barNumberCheck 41
  s4.\p\< s4 s8\!  s4.\> s4 s8\! |
  s4.\< s4 s8\!  s2.\f |
  s1.*3 |
  s4.\> s\p s2. |
  s1.\cresc |
  s4. s\< s2.\f |
  
  \barNumberCheck 49
  s1.*2 |
  s4 s8\< s4. s8 s4\> s s8\! |
  s4.\< s4 s8\! s4.\> s4 s8\! |
  s4.\< s8 s4\f s4.\> s4 s8\! |
  s4.\< s8 s4\f s2. |
  
}

pedal = {
  % TODO None
}

tempi = {
  \tempo "Allegrissimo" 4. = 108
  \repeat volta 2 {
    \partial 8*11 s8*11 |
    s1.*24 |
    
    \barNumberCheck 25
    s1. |
    s8
  }
}

forceBreaks = {
  % page 1
  s8*11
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
