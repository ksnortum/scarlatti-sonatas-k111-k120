%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in G minor"
  opus = "K.111"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/8/85/IMSLP626893-PMLP335399-Sonata_K._111_(as_L._130).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -0.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0 . 0.5) (0 . 0.25) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0 . -2.75) (0 . -2.5) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . -4) (-0.5 . -9) (-1 . -5) (-0.25 . -9))
                        ((0 . 10) (0 . 4) (0 . 15) (1 . 4))
                      ) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . -7) (0 . -2)) \etc

moveParensA = 
\once \override Parentheses.stencils =
    #(grob-transformer 'stencils
      (lambda (grob orig)
        (cons (ly:stencil-translate-axis (car orig) -1.25 X) (cdr orig))))

%
% Music
%

global = {
  \time 12/8
  \key g \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g''8( d bf  g d bf)  bf4.( a)\prall |
    g''8( d bf  g d bf)  bf4.( a)\prall |
    a''8( fs c  a fs c)  c4.( bf)\prall |
    a''8( fs c  a fs c)  c4.( bf)\prall |
    r4 r8  r <g' bf g'>4(~  q4. <a c d fs>) |
    r4 r8  r <g bf g'>4(~  q4. <a c d fs>) |
    r4 r8  r q4(~  q4. <g bf d g>) |
    r4 r8  r <a c fs a>4(~  q4. <bf d g bf>) |
    
    \barNumberCheck 9
    r4 r8  r <e, g a cs>4-\slurShapeA (~  q4. <f a d>) |
    r4 r8  r <e g a cs e>4~  q4. f'8( g a |
    bf8 a g  f e d)  d4.( \tag layout { cs)\prallprall }
      \tag midi { cs)\prall } |
    g'8( e cs  g e cs~  cs4. d)\prall ^\trillNatural |
    g'8( e cs  g e cs~  cs4. d)\prall ^\trillNatural |
    bf''8( g e  \stemDown cs bf g  a f' e  g f a |
    \acciaccatura { g8 } f e f  g f e  \tag layout { d4.)\prallprall
      ^\trillNatural } \tag midi { d)\prall } \after 8 \fermata r4 r8 | 
    r4 r8  r <f, d' f>4(~  q4. <g cs e>) |
    
    \barNumberCheck 17
    r4 r8  r \stemNeutral <d f d'>4(~  q4. <e g cs>) |
    r4 r8  r <a f' a>4-\slurShapeB (~   q4. <a cs e g>) |
    r4 r8  r <f d' f>4-\slurShapeC (~  q4. <g a cs e>) |
    g'8( e cs  g e cs~  cs4. d)\prall ^\trillNatural |
    g'8( e cs  g e cs~  cs4. d)\prall ^\trillNatural |
    bf''8( g e  \stemDown cs bf g  a f' e  g f a |
    \acciaccatura { g8 } f e f  g f e  \stemNeutral d) f,( e  g f a |
    \acciaccatura { g8 } f e f  g f e  \tag layout { d4.)\prallprall
      ^\trillNatural } \tag midi { d)\prall } \after 8 \fermata r4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 25
    a''8( fs c  a fs c)  c4.( bf)\prall |
    bf''8( g d  bf g d)  d4.( c)\prall |
    c''8( a ef!  c a ef)  ef4.( d)\prall |
    bf''8( f d  bf f d)  d4.( c)\prall |
    bf''8( f d  bf f d)  d4.( c)\prall |
    \override Parentheses.font-size = #-5
    r4 r8  r \startParenthesis \moveParensA <a' c ef \parenthesize f>4(~
      \endParenthesis <a c ef \parenthesize f>4. <bf d f>) |
    r4 r8  r <c ef f a>4(~  q4. <d f bf>) |
    r4 r8  r \startParenthesis \moveParensA <b d f \parenthesize g>4(~
      \endParenthesis <b d f \parenthesize g>4. <c ef g>) |
    
    \barNumberCheck 33
    r4 r8  r <d f g b>4(~  q4. <ef g c>) |
    r4 r8  r <cs e g a>4(~  q4. <d f a>) |
    r4 r8  r <e g a cs>4~  q4. d'8( a c |
    bf8 a c  bf a g  fs ef! d  c bf a |
    \stemUp bf8 a c  bf a g~  g4. fs)\prall |
    \stemNeutral a'8( fs ef  c a fs~  fs4. g)\prall |
    a'8( fs ef  c a fs~  fs4. g)\prall |
    a'8( ef c  a fs ef  d bf' a  c bf d |
    
    \barNumberCheck 41
    \acciaccatura { c8 } bf a c  bf a g~  g4. \tag layout { fs)\prallprall }
      \tag midi { fs)\prall } |
    r4 r8  r <a c d fs>4(~  q4. <g bf d g>) |
    r4 r8  r <a c fs a>4(~  q4. <bf d g bf>) |
    r4 r8  r <a c d fs>4(  <bf g'>8) d( f  ef d c' |
    bf8 a bf  c bf a  g) d' bf  g d bf |
    % source is missing first r8
    r4 r8  r <g bf g'>4(~  q4. <a c! d fs>) |
    r4 r8  r <bf cs bf'>4(~  q4. <a d fs a>) |
    r4 r8  r <g bf g'>4(~  q4. <a c! d fs>) |
    
    \barNumberCheck 49
    r4 r8  r <bf cs bf'>4(~  q4. <a d fs a>) |
    r4 r8  r <a c! d fs>4(~  q4. <g bf d g>) |
    r4 r8  r <a c fs a>4(~  q4. <bf d g bf>) |
    r4 r8  r <a c d fs>4(  g'8) d( f  ef d c' |
    bf8 a bf  c bf a  g) bf,( a  c bf d |
    \acciaccatura { c8 } bf a bf  \stemUp c bf a  g d bf)  r4 r8 |
    r4 r8  g bf d  r2.\fermata |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    g4.( g, d' d,) |
    g'4.( g, d' d,) |
    d'4.( d, g g') |
    d'4.( d, g g,) |
    g''8( d bf  g ef' c  d4. d,) |
    % third and fourth beat, source has quarter notes (not dotted)
    g'8( d bf  g ef' c  d4. d,) |
    d'8( a fs  d c' a  bf4. g) |
    d'8( a fs  d c' a  bf4. g) |
    
    \barNumberCheck 9
    a8( e cs  a g' e  f4. d) |
    a'8( e cs  a g' e  f4. d |
    g4. g, a' a,) |
    << { a'2.(~ a4. g) } \\ { r4 r8  a,4.( bf2.->) } >> |
    << { a'2.(~ a4. g) } \\ { r4 r8  a,4.( bf2.->) } >> |
    g4. <g' cs e>( <f d'> <g e'> |
    a4.) a( d,) \after 8 \fermata r4 r8 |
    d'8( a f  d bf' gs  a4. a,) |
    
    \barNumberCheck 17
    d'8( a f  d bf' gs  a4. a,) |
    d'8( a f  d bf' gs  a4. a,) |
    d'8( a f  d bf' gs  a4. a,) |
    << { a'2.(~ a4. g) } \\ { r4 r8  a,4.( bf2.->) } >> |
    << { a'2.(~ a4. g) } \\ { r4 r8  a,4.( bf2.->) } >> |
    g4. <g' cs e>( <f d'> <g e'> |
    <a d f>4.) <a cs e>( <d, d'>) g-\slurShapeD _( |
    a4. a, d,) \after 8 \fermata r4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 25
    % Source has no slur
    d'4.( fs g g,) |
    r4 r8  g'4.( a, a') |
    r4 r8  a4.( bf, bf') |
    \osp #'(1 . 0) bf,4.( d f f,) |
    \osp #'(1 . 0) bf4.( d f f,) |
    f''8( c a  f ef' c  d4. bf) |
    f'8( c a  f ef' c  d4. bf) |
    g'8( d b  g f' d  ef4. c) |
    
    \barNumberCheck 33
    g'8( d b  g f' d  ef4. c) |
    a'8( e cs  a g' e  f4. d) |
    a'8( e cs  a g' e  fs4. d |
    g4. c, d fs, |
    g4. c, d d,) |
    << { d''2.(~ d4. c) } \\ { r4 r8  d,4.( ef2.->) } >> |
    << { d'2.(~ d4. c) } \\ { r4 r8  d,4.( ef2.->) } >> |
    << { r4 r8  a2.( g4.~ | g4.) } \\ { c,2.( bf | ef4.) } >> 
    
    % bar number 41 starts in the measure above
    c4._( d d,) |
    d''8( a fs  d a d,  g,2.) |
    d'''8( a fs  d a d,  g,2.) |
    d'''8( a fs  d a d,  g,4.) c''( |
    d4. d, 
    << 
      { 
        g,) r4 r8 |
        s1. |
      } 
      \new Voice {
        s8 \staffUp \voiceThree \hideNoteHead d''''-\slurShapeE _( s s4. |
        \staffDown \oneVoice g,,8 d bf  g ef' cs  d4. d,) |
      } 
    >>
    g'8( d bf  g ef' cs  d4. d,) |
    g'8( d bf  g ef' cs  d4. d,) |
    
    \barNumberCheck 49
    g'8( d bf  g ef' cs  d4. d,) |
    d'8( a fs  d a d,  g,2.) |
    d'''8( a fs  d a d,  g,2.) |
    d'''8( a fs  d a d,  g,4.) c''( |
    d4. d, g) c,_( |
    d4. d, g)  g'8-\slurShapeF ( d bf |
    g8 bf d 
    << 
      { s4 \staffUp \voiceThree \hideNoteHead d'8) } 
      \new Voice { r4 r8 } 
    >>
    \staffDown \oneVoice g,,4.->\prall \after 8 \fermata r4 r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1.-\tweak Y-offset #-1.5 \f |
    s1.*2 |
    s1.\p |
    s4.\< \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4.\mf\< \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    
    \barNumberCheck 9
    s4. \tag layout { s2.-\tweak Y-offset #-1.5 \sf-\tweak Y-offset #-1 \> }
      \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s-\tweak Y-offset #-1.5 \sf } \tag midi { s8\ff s4\mf }
      s2. |
    s1. |
    s1.\mf |
    s1.\p |
    s1.-\tweak Y-offset #-2 \f |
    s1. |
    s4.\p \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    
    \barNumberCheck 17
    s4.\p \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4.\mf s2.\> s4.\! |
    s4.\f \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s1.\mf |
    s1.\p |
    s1.\f |
    s1.*2 |
  }
  \repeat volta 2 {
    \barNumberCheck 25
    s1.-\tweak extra-offset #'(0 . -1.5) \f |
    s1.*3 |
    s1.-\tweak extra-offset #'(0 . -1) \p |
    s4.\< \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4.\mf\< \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    
    \barNumberCheck 33
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4.\f \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s\sf } \tag midi { s8\ff s4\mf } s2. |
    s1. |
    s2. s4.\> s\! |
    s1.\mf |
    s1.\p |
    s1.-\tweak Y-offset #-1 \f |
    
    \barNumberCheck 41
    s2. s4.\> s\! |
    s4.\f \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s\sf } \tag midi { s8\ff s4\f } s2. |
    s2. s8 s4\p s4. |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4.\< \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    
    \barNumberCheck 49
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4.\f \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s2.\sf\> } \tag midi { s\ff\> } s4.\! |
    s4. \tag layout { s\sf } \tag midi { s8\ff s4\f } s2. |
    s1.*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 160
    s1.*8 |
    
    \barNumberCheck 9
    s1.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 144 s4. \tempo 4. = 132 s \tempo 4. = 80 s2. |
    \tempo 4. = 160
    s1. |
    
    \barNumberCheck 17
    s1.*7 |
    \tempo 4. = 144 s4. \tempo 4. = 132 s \tempo 4. = 80 s2. |
  }
  \repeat volta 2 {
    \barNumberCheck 25
    \tempo 4. = 160
    s1.*24 |
    
    \barNumberCheck 49
    s1.*5 |
    \tag layout { s1.*2 | }
    \tag midi {
      \alternative {
        {
          s1. |
          \tempo 4. = 144 s4. \tempo 4. = 132 s \tempo 4. = 80 s2. |
        }
        {
          s2. s4. \tempo 4. = 138 s |
          \tempo 4. = 120 s4. \tempo 4. = 108 s \tempo 4. = 40 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1.*5 \break
  s1.*5 \break
  s1.*5 \break
  s1.*5 \break
  s1.*4 \pageBreak
  
  % page 2
  s1.*6 \break
  s1.*5 \break
  s1.*5 \break
  \grace { s8 } s1.*5 \break
  s1.*5 \break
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
