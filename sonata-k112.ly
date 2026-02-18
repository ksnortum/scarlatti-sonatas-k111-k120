%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in B♭ major"
  opus = "K.112"
  source = "https://ks15.imslp.org/files/imglnks/usimg/d/d0/IMSLP626894-PMLP335411-Sonata_K._112_(as_L._298).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . -3) (-2 . 3) (0 . 3))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key bf \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r8 \tuplet 3/2 8 { f''16( ef \sdb1 d  c bf a } |
    bf4 c8 |
    d8-.) ef-. f-. |
    fs8-. g16-\slurShapeA ( a bf c |
    \appoggiatura { bf16 } a8. g16 f! ef |
    \tupletOff \tuplet 3/2 { d16 f d  bf[ f d] } r8 |
    << 
      { \staffDown \hideNoteHead bf,8)\noBeam } 
      \new Voice { r8 } 
    >>
    \staffUp \tuplet 3/2 { \osp #'(-0.5 . 0) f'''16( ef \sdb1 d  c bf a } |
    bf4 c8 |
    
    \barNumberCheck 9
    d8-.) ef-. f-. |
    fs8-. g16( a bf c |
    \appoggiatura { bf16 } a8. g16 f! ef |
    \tag layout { d8.-\insideSlur \prallprall }
      \tag midi { d\prall } c16 bf8) |
    \tuplet 3/2 { bf'16[( f d] } bf8-.) ef( |
    d8 c d) |
    \tuplet 3/2 { bf'16[( f d] } bf8-.) ef( |
    d8 c d) |
    
    \barNumberCheck 17
    \tuplet 3/2 { g16[( d bf] } g8-.) <c ef>( |
    <bf d>8 <a cs> <bf d>) |
    \tuplet 3/2 { g'16[( d bf] } g8-.) <c! ef>( |
    <bf d>8 <a cs> <bf d>) |
    \tuplet 3/2 { ef16[( bf g] } ef8-.) <af f'>( |
    <g ef'>8 <f d'> <g ef'>) |
    \tuplet 3/2 { ef'16[( bf g] } ef8-.) <af f'>( |
    <g ef'>8 <f d'> <g ef'>) |
    
    \barNumberCheck 25
    \tuplet 3/2 { g'16[( ef g,] } \stemDown a!8-.) bf-. |
    \tuplet 3/2 { g'16[( ef g,] } a8-.) bf-. |
    \tuplet 3/2 { \acciaccatura { f'8 } ef16([ d ef)] } <ef c'>8-. <d bf'>-. |
    q8( <c a'>4) |
    \tuplet 3/2 { g'16[( ef g,] } a8-.) bf-. |
    \tuplet 3/2 { g'16[( ef g,] } a8-.) bf-. |
    \tuplet 3/2 { \acciaccatura { f'8 } ef16([ d ef)] } <ef c'>8-. <d bf'>-. |
    q8( <c a'>) <bf g'>-. |
    
    \barNumberCheck 33
    \tuplet 3/2 { f'16[( c a] } f'8-.) e-. |
    \stemNeutral \tuplet 3/2 { \osp #'(0 . -0.5) d16[( bf f] } d'8-.) c-. |
    \tuplet 3/2 { bf16[( f d] } bf'8-.) a-. |
    \tuplet 3/2 { g16[( e bf] } <g' bf>8-.) <f a>-. |
    <e' g>8( <f a>) <g bf>-. |
    << { \tuplet 3/2 { \tupletOff a16[( g f] } a8-.) g-. } \\ { f4 e8 } >> |
    \tuplet 3/2 { f16[( c a] } f'8-.) e-. |
    \tuplet 3/2 { \osp #'(0 . -0.5) d16[( bf f] } d'8-.) c-. |
    
    \barNumberCheck 41
    \tuplet 3/2 { bf16[( f d] } bf'8-.) a-. |
    \tuplet 3/2 { g16[( e bf] } <g' bf>8-.) <f a>-. |
    <e' g>8( <f a>) <g bf>-. |
    << { \tuplet 3/2 { \tupletOff a16[( g f] } a8-.) g-. } \\ { f4 e8 } >> |
    \tuplet 3/2 { a16[( b c] } c8-.) cs-. |
    \tuplet 3/2 { d16[( c! bf!] } <f a>8-.) <e g>-. |
    \tuplet 3/2 { a,16[( b c] } c8-.) cs-. |
    \tuplet 3/2 { d16[( c! bf!] } <f a>8-.) <e g>-. |
    
    \barNumberCheck 49
    \tuplet 3/2 { a,16[( b c] } c8-.) cs-. |
    \tuplet 3/2 { d16[( c! bf!] } <f a>8-.) <e g>-. |
    \alternative {
      { f8-. r r | }
      { f8-. r r | }
    }
  }
  \repeat volta 2 {
    \tuplet 3/2 { f'16[( g a])  a[( bf c]) c[( d ef!]) } |
    ef4.(~ |
    \tuplet 3/2 { ef16[ d c])  c[( bf a])  a[( bf c] } |
    bf8-.) a-. g-. |
    
    \barNumberCheck 57
    \tuplet 3/2 { d'16[( bf g] } d8-.) d'( |
    c8 bf a) |
    \tuplet 3/2 { c16[( a fs] } d8-.) c'( |
    bf8 a bf) |
    \tuplet 3/2 { d16[( bf g] } d8-.) d'-\slurShapeB ( |
    c8 bf a) |
    \tuplet 3/2 { c16[( a fs] } d8-.) c'( |
    bf8 a g) |
    
    \barNumberCheck 65
    \tuplet 3/2 { d'16[( b f!] } d8-.) <f d'>( |
    <ef c'>8 <d bf'!> <ef c'>) |
    \tuplet 3/2 { d'16[( b f!] } d8-.) <f d'>( |
    <ef c'>8 <d bf'!> <ef c'>) |
    \tuplet 3/2 { c'16[( a ef] } c8-.) <ef c'>( |
    <d bf'>8 <c a'> <d bf'>) |
    \tuplet 3/2 { c'16[( a ef] } c8-.) <ef c'>( |
    <d bf'>8 <c a'> <d bf'>) |
    
    \barNumberCheck 73
    \tuplet 3/2 { d'16[( bf g] } d8-.) <g d'>-. |
    <g cs>8( <bf d>) <a cs>-. |
    \tuplet 3/2 { d16[( bf g] } d8-.) <g d'>-. |
    <g cs>8( <bf d>) <a cs>-. |
    <g d'>8( <a cs>) <bf d>8-. |
    << { <cs e>8( <d f>) <e g>-. } \\ { a,4. } >> |
    <a d f>8( e' d) |
    \tuplet 3/2 { a'16[( fs c] } a8-.) <c a'>( |
    
    \barNumberCheck 81
    <bf g'>8 <a fs'> <bf g'>) |
    \tuplet 3/2 { a'16[( fs c] } a8-.) <c a'>( |
    <bf g'>8 <a fs'> <bf g'>) |
    \tuplet 3/2 { g'16[( e bf] } g8-.) <bf g'>( |
    <a f'>8 <g e'> <a f'>) |
    \tuplet 3/2 { g'16[( e bf] } g8-.) <bf g'>( |
    <a f'>8 <g e'> <a f'>) |
    \tuplet 3/2 { f'16[( c a] } f8-.) ef'!( |
    
    \barNumberCheck 89
    d8 c d) |
    \tuplet 3/2 { f16[( c a] } f8-.) ef'( |
    d8 c d) |
    \tuplet 3/2 { f16[( c a] } f8-.) ef'-. |
    \tuplet 3/2 { \osp #'(0 . -0.5) d16[( bf f] } d'8-.) c-. |
    \tuplet 3/2 { bf16[( g d] } bf'8-.) a-. |
    \tuplet 3/2 { g16[( ef bf] } g'8-.) f-. |
    \tuplet 3/2 { ef16[( d c] } <c ef a>8-.) <d f bf>-. |
    
    \barNumberCheck 97
    << { <a' c>8( d) ef-. } \\ { f,4 a8-. } >> |
    << 
      { \tupletOff \tuplet 3/2 { d16[( c bf] } d8-.) c-. | } 
      \\ 
      { bf4 a8-. | } 
    >>
    \tuplet 3/2 { d16[( bf f] } d'8-.) c-. |
    \tuplet 3/2 { bf16[( g d] } bf'8-.) a-. |
    \tuplet 3/2 { g16[( ef bf] } g'8-.) f-. |
    \tuplet 3/2 { ef16[( d c] } <c ef a>8-.) <d f bf>-. |
    << { <a' c>8( d) ef-. } \\ { f,4 a8-. } >> |
    << 
      { \tupletOff \tuplet 3/2 { d16[( c bf] } d8-.) c-. | } 
      \\ 
      { bf4 a8-. | }
    >>
    
    \barNumberCheck 105
    \tuplet 3/2 { <bf d>16[( e f] } f8-.) fs-. |
    \tuplet 3/2 { g16[( f! ef!] } <bf d>8-.) <a c>-. |
    \tuplet 3/2 { d,16[( e f] } f8-.) fs-. |
    \tuplet 3/2 { g16[( f! ef!] } <bf d>8-.) <a c>-. |
    \tuplet 3/2 { bf''16[( f d] } bf8-.) f'-. |
    \tuplet 3/2 { \acciaccatura { f8 } ef16[( d c] } <bf d>8-.) <a c>-. |
    \tuplet 3/2 { bf16[( f d] } bf8-.) f'-. |
    \tuplet 3/2 { \acciaccatura { f8 } ef16[-\slurShapeC ( d c] } <bf d>8-.)
      <a c>-. |
    
    \barNumberCheck 113
    \tag layout { bf4.->\prallprall } \tag midi { bf->\prall } |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    bf,8 r r |
    r8 \tupletOff \tuplet 3/2 { f''16( ef \sdb1 d  c bf a } |
    bf8-.) c8-. d-. |
    ef8-. f!( g |
    f8 f, a |
    bf8) r8 \tuplet 3/2 { bf16 f d } |
    bf8-. r r |
    r8 \tuplet 3/2 { f''16( ef \sdb1 d  c bf a } |
    
    \barNumberCheck 9
    bf8) c-. d-. |
    ef8-. f!( g |
    f8 f, a |
    bf8) bf,4 |
    bf4 \clef treble c'''8( |
    \tag layout { bf8\prallprall } \tag midi { bf\prall } a bf) |
    \clef bass bf,,,4 \clef treble c'''8( |
    \tag layout { bf8\prallprall } \tag midi { bf\prall } a bf) |
    
    \barNumberCheck 17
    \clef bass g,,,4 \clef treble c'''8( |
    \tag layout { bf8\prallprall } \tag midi { bf\prall } a bf) |
    \clef bass g,,,4 \clef treble c'''8( |
    \tag layout { bf8\prallprall } \tag midi { bf\prall } a bf) |
    \clef bass ef,,,,4 \clef treble af'''8( |
    \tag layout { g8\prallprall } \tag midi { g\prall } f g) |
    \clef bass ef,,,4 \clef treble af'''8( |
    \tag layout { g8\prallprall } \tag midi { g\prall } f g) |
    
    \barNumberCheck 25
    \clef bass ef,4 d8-. |
    ef4 d8-. |
    c8( a-.) bf-. |
    f4( f'8) |
    ef4 d8-. |
    ef4 d8-. |
    c8( a-.) bf-. |
    f4. |
    
    \barNumberCheck 33
    f,8\noBeam \clef treble a'''-. g-. |
    \clef bass d,,,\noBeam \clef treble f'''-. e-. |
    \clef bass bf,,,\noBeam \clef treble d'''-. c-. |
    \clef bass g,,\noBeam \clef treble e'''-. f-. |
    \clef bass c,,,4 c'8-. |
    f8( bf,-.) c-. |
    f,8\noBeam \clef treble a'''-. g-. |
    \clef bass d,,,\noBeam \clef treble f'''-. e-. |
    
    \barNumberCheck 41
    \clef bass bf,,,\noBeam \clef treble d'''-. c-. |
    \clef bass g,,\noBeam \clef treble e'''-. f-. |
    \clef bass c,,,4 c'8-. |
    f8( bf,-.) c-. |
    f,4 a'8-. |
    bf8( c-.) c,-. |
    f4 a8-. |
    bf8( c-.) c,-. |
    
    \barNumberCheck 49
    f8( f,-.) a-. |
    bf8( c-.) c,-. |
    \alternative {
      { 
        f8-. \tuplet 3/2 { f'16[( ef! d]  c bf a) } |
      }
      { 
        \tuplet 3/2 { f16[( g a])  a[( bf c]) \stemUp \osp #'(0 . -2.5)
          c[_( d e] } |
      }
    }
  }
  \repeat volta 2 {
    \stemNeutral f8) r r |
    \tuplet 3/2 { f16[( g a])  a[( bf c]) c[( d ef] } |
    ef8-.) d( d, |
    g8-.) d-. bf-. |
    
    \barNumberCheck 57
    g4 \clef treble bf'''8( |
    \tag layout { a8\prallprall } \tag midi { a\prall } g fs) |
    \clef bass d,,,4 \clef treble a''''8( |
    \tag layout { g8\prallprall } \tag midi { g\prall } fs g) |
    \clef bass g,,,4 \clef treble bf'''8( |
    \tag layout { a8-\insideSlur \prallprall } \tag midi { a\prall } g fs) |
    \clef bass d,,,4 \clef treble a''''8( |
    \tag layout { g8\prallprall } \tag midi { g\prall } fs g) |
    
    \barNumberCheck 65
    \clef bass g,,,4 \clef treble f'''8( |
    \tag layout { ef8\prallprall } \tag midi { ef\prall } d ef) |
    \clef bass g,,,4 \clef treble f'''8( |
    \tag layout { ef8\prallprall } \tag midi { ef\prall } d ef) |
    \clef bass f,,,4 \clef treble ef'''8( |
    \tag layout { d8\prallprall } \tag midi { d\prall } c d) |
    \clef bass f,,,4 \clef treble ef'''8( |
    \tag layout { d8\prallprall } \tag midi { d\prall } c d) |
    
    \barNumberCheck 73
    \clef bass bf,,4 \clef treble g'''8-. |
    \clef bass a,,,4 \clef treble a'''8-. |
    \clef bass bf,,,4 \clef treble g'''8-. |
    \clef bass a,,,4 \clef treble a'''8-. |
    \clef bass bf,,,4 \clef treble g'''8-. |
    \clef bass \osp #'(0.5 . 0) a,,,8( a-.) a-. |
    d,4. |
    d4 \clef treble c''''8( |
    
    \barNumberCheck 81
    \tag layout { bf8\prallprall } \tag midi { bf\prall } a bf) |
    \clef bass d,,,,4 \clef treble c''''8( |
    \tag layout { bf8-\insideSlur \prallprall } \tag midi { bf\prall } a bf) |
    \clef bass c,,,,4 \clef treble bf''''8( |
    \tag layout { a8\prallprall } \tag midi { a\prall } g a) |
    \clef bass c,,,,4 \clef treble bf''''8( |
    \tag layout { a8\prallprall } \tag midi { a\prall } g a) |
    \clef bass f,,,4 \clef treble a'''8( |
    
    \barNumberCheck 89
    \tag layout { bf8-\insideSlur \prallprall } \tag midi { bf\prall } a bf) |
    \clef bass f,,,4 \clef treble a'''8( |
    \tag layout { bf8-\insideSlur \prallprall } \tag midi { bf\prall } a bf) |
    \clef bass f,,,8( a-.) f-. |
    bf\noBeam \clef treble bf'''-. a-. |
    \clef bass g,,,8\noBeam \clef treble g'''8-. f-. |
    \clef bass ef,,,8\noBeam \clef treble ef'''8-. d-. |
    \clef bass c,,,8\noBeam \clef treble a''''8-. bf-. |
    
    \barNumberCheck 97
    \clef bass f,,,4 f'8-. |
    bf8( ef,-.) f-. |
    bf,8\noBeam \clef treble bf'''-. a-. |
    \clef bass g,,,8\noBeam \clef treble g'''8-. f-. |
    \clef bass ef,,,8\noBeam \clef treble ef'''8-. d-. |
    \clef bass c,,,8\noBeam \clef treble a''''8-. bf-. |
    \clef bass f,,,4 f'8-. |
    bf8( ef,-.) f-. |
    
    \barNumberCheck 105
    bf,4 d8-. |
    ef8( f-.) f,-. |
    bf4 d8-. |
    ef8( f-.) f,-. |
    bf8( c-.) d-. |
    ef8( f-.) f,-. |
    bf8( c-.) d-. |
    ef8( f-.) f,-. |
    
    \barNumberCheck 113
    bf4.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.-\tweak Y-offset #-2 \mf |
    s4. |
    s4\< s8\! |
    s4.\f |
    s4.*2 |
    s8 s4-\tweak Y-offset #-5 \p |
    s4. |
    
    \barNumberCheck 9
    s4.*4 |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 17
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 25
    s4.\cresc |
    s4. |
    s4.\f |
    s4\> s8\! |
    s4.\p |
    s4.*2 |
    s4\> s8\! |
    
    \barNumberCheck 33
    s4.\mf |
    s4.*3 |
    s4.\f |
    s4. |
    s4.\p |
    s4.\cresc |
    
    \barNumberCheck 41
    s4.*2 |
    s4.\mf |
    s4. |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 49
    s4.-\tweak Y-offset #-2 \f |
    s4. |
    \alternative {
      { s4.\f | }
      { s4.\f | }
    }
  }
  \repeat volta 2 {
    s4.-\tweak Y-offset #1 \f |
    s4.*3 |
    
    \barNumberCheck 57
    s4.\f |
    s4.*3 |
    s4.\p |
    s4.*3 |
    
    \barNumberCheck 65
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 73
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    
    \barNumberCheck 81
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    
    \barNumberCheck 89
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 97
    s4.*2 |
    s4.\p |
    s4.\cresc |
    s4.*2 |
    s4.\mf |
    s4. |
    
    \barNumberCheck 105
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 113
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 63
    s4.*48 |
    
    \barNumberCheck 49
    s4.*2 |
    \alternative {
      { s4. | }
      { s4. | }
    }
  }
  \repeat volta 2 {
    \set Score.tempoHideNote = ##t
    \tempo 4. = 63
    s4.*4 |
    
    \barNumberCheck 57
    s4.*48 |
    
    \barNumberCheck 105
    s4.*7 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 58 s \tempo 4. = 54 s |
          
          \barNumberCheck 113
          \tempo 4. = 50 s4. |
        }
        {
          \tempo 4. = 56 s8 \tempo 4. = 50 s \tempo 4. = 44 s |
          
          \barNumberCheck 113
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*5 \break
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
}

\score {
  \keepWithTag #'layout  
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
  \keepWithTag #'midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
