%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in C minor"
  opus = "K.116"
  source = "https://s9.imslp.org/files/imglnks/usimg/5/52/IMSLP626898-PMLP335863-Sonata_K._116_(as_L._452).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . -1) (0 . 2) (0 . 2)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.25))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key c \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    c''8-- c( f) |
    \appoggiatura { f16 } ef8( d16 c b c |
    g8) af( b |
    c8 d ef |
    d8-.) g16( f) f( ef) |
    ef16( d) d( c) c( b) |
    b16( g') g( f!) f( ef) |
    ef16( d) d( c) c( b) |
    
    \barNumberCheck 9
    b16( g') g( f!) f( ef) |
    ef16( d) d( c) c( b) |
    b16( c d ef f! g) |
    \acciaccatura { bf!8 } af16( g f ef d c |
    b16 c d ef f g) |
    \acciaccatura { bf!8 } af16( g f ef d c) |
    c'16( c, c' c, c' c,) |
    c'16( c, c' c, c' c,) |
    
    \barNumberCheck 17
    \acciaccatura { c'8 } bf16( af g f e d) |
    bf'16( bf, bf' bf, bf' bf,) |
    \acciaccatura { bf'8 } af16( g f ef d c) |
    af'16( af, af' af, af' af,) |
    g'16( bf) bf( g) g( ef) |
    ef16( c) c( af) af( f) |
    g16( bf) bf( g) g( ef) |
    ef16( c) c( af) af( f) |
    
    \barNumberCheck 25
    bf16( g') g( ef) ef( c) |
    c16( c') c( af) af( f) |
    s4. |
    \voiceOne ef8 d ef |
    f8 g af |
    g8 f g |
    f8 ef d |
    ef d ef |
    
    \barNumberCheck 33
    f8 g af |
    g8 f g |
    \time 4/4
    s1*2 |
    \time 3/8 
    \oneVoice r8 bf'16( gf f af |
    gf8-.) ef8.(\trill d32 ef |
    f8-.) bf16( gf f af |
    \voiceOne gf8)\noBeam \oneVoice ef8.(\trill d32 ef |
    
    \barNumberCheck 41
    f8-.) bf16( gf f af |
    gf8-.) ef8.(\trill d32 ef |
    f8-.) bf4->-\slurShapeB (~ |
    bf16 g!) g( ef) ef( c!) |
    c16( c') c( af) af( f) |
    f16( d) d( ef) ef( g) |
    f16( af g f ef d |
    ef16)( g, bf g g' g, |
    
    \barNumberCheck 49
    f'16 f, c' f, d' f, |
    ef'16 g, bf g g' g, |
    f'16 f, c' f, d' f,) |
    g'16( ef) ef( bf) bf( g |
    c16 af g f ef d) |
    ef'16( g, bf g g' g, |
    f'16 f, c' f, d' f, |
    ef'16 g, bf g g' g, |
    
    \barNumberCheck 57
    f'16 f, c' f, d' f,) |
    g'16( ef) ef( bf) bf( g |
    c16 af g f ef d) |
    g16( ef) ef( bf) bf( g |
    \clef bass c16 af g f ef d |
    ef4.) |
  }
  \repeat volta 2 {
    \clef treble bf''8( ef) bf-. |
    \voiceOne r8 ef4~ |
    
    \barNumberCheck 65
    ef8 ef4~ |
    ef8 ef4~ |
    \oneVoice <a, ef'>16_. gf'-. gf( f) f( ef) |
    ef16( df) df( c) c( df) |
    s4. |
    \voiceOne r8 bf'4~ |
    bf8 bf4~ |
    bf8 bf4~ |
    
    \barNumberCheck 73
    \oneVoice <e, bf'>16_. df'-. df( c) c( bf) |
    bf16( af) af( g) g( af) |
    af8-. c16( c, c' c,) |
    c'16( bf) bf( af) af( g) |
    af8-. c16( c, c' c,) |
    c'16( bf) bf( af) af( g) |
    af16( c, c' c, af' c, |
    fs16 c g' c, c' c, |
    
    \barNumberCheck 81
    fs16 c c' c, g' c, |
    fs16 c c' c, g' c, |
    fs16 c c' c, c' c, |
    bf'16 a g f e d) |
    bf'16( bf, bf' bf, bf' bf, |
    af'!16 g f ef d c) |
    af'16( af, af' af, af' af, |
    g'16 f ef d c bf) |
    
    \barNumberCheck 89
    g'16( g, g' g, g' g, |
    f'16 ef d c b a) |
    f'16( f, f' f, f' f, |
    ef'8-.) g16( ef d f |
    ef8-.) c8.(\trill b32 c |
    d8-.) g16( ef d f |
    ef8-.) c8.(\trill b32 c |
    d8-.) g16( ef d f |
    
    \barNumberCheck 97
    ef8-.) c8.(\trill b32 c |
    d16 d') d( b) b( f) |
    ef16( c') c( af) af( f) |
    d16( d') d( b) b( f) |
    ef16( c') c( af) af( f) |
    d16( g) g( f) f( ef) |
    ef16( d) d( c) c(\prall b32 c |
    b16 g d' g, f' g, |
    
    \barNumberCheck 105
    ef'8-.) c8.(\trill b32 c |
    b16 g d' g, f' g, |
    ef'8-.) c8.(\trill b32 c |
    d16 g) g( f) f( ef) |
    ef16( d) d( c) c( ef |
    d16 f ef d c b |
    c16)( g d' g, f' g, |
    ef'8-.) c8.(\trill b32 c |
    
    \barNumberCheck 113
    b16 g d' g, f' g, |
    ef'8-.) c8.(\trill b32 c |
    d16 g) g( f) f( ef) |
    ef16( d) d( c) c( ef |
    d16 f ef d c b |
    c16) c'-. c( g) g( ef) |
    ef16( c) c( af) af( f) |
    ef16( d c b c ef |
    
    \barNumberCheck 121
    d16 f ef d c b |
    c16-.)\noBeam c''-. c( g) g( ef) |
    ef16( c) c( af) af( f) |
    ef16( d c b c ef |
    d16 f ef d c b |
    \tag layout { c4.)\prallprall } \tag midi { c)\prall } |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*24 |
    
    \barNumberCheck 25
    s4.*2 |
    \grace { bf32( } bf4.)~_\startTrillSpan |
    \voiceFour bf4.~ |
    bf4.~ |
    bf4.~ |
    bf4.~ |
    bf4.~ |
    
    \barNumberCheck 33
    bf4.~ |
    bf4.~ |
    \time 4/4
    \set subdivideBeams = ##t
    \oneVoice bf4~\parenthesize \fermata bf16-\slurShapeA \([\stopTrillSpan
      c d ef  f g a bf  \tuplet 6/4 { c d ef f g a] } |
    \grace { bf32( } bf4.)\trill \parenthesize \fermata a8 bf2\)\fermata |
    \bar "||"
    \time 3/8
    \set subdivideBeams = ##f
    s4.*3 |
    \voiceFour gf16[ d] s4 |
    
    \barNumberCheck 41
    s4.*16 |
    
    \barNumberCheck 57
    s4.*6 |
  }
  \repeat volta 2 {
    s4. |
    \voiceFour a8 bf8.(\trill a32 bf |
    
    \barNumberCheck 65
    a8-.) bf8.(\trill a32 bf |
    a8-.) \osp #'(0 . 1) bf8.(\trill a32 bf |
    \hideNoteHead a16) s s4 |
    s4. |
    \oneVoice df8( bf') f16(\prall e32 f |
    \voiceFour e8-.) f8.(\trill e32 f |
    e8-.) f8.(\trill e32 f |
    e8-.) \osp #'(0 . 1) f8.(\trill e32 f |
    
    \barNumberCheck 73
    \hideNoteHead e16) s s4 |
    s4.*7 |
    
    \barNumberCheck 81
    s4.*40 |
    
    \barNumberCheck 121
    s4.*6 |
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
    R4.*2 |
    c'8-- c( f) |
    \appoggiatura { f16 } ef8( d16 c b c |
    g4) \clef treble b''8( |
    c8 af fs) |
    \clef bass g,,8-.\noBeam \clef treble b''( d |
    c8 af fs) |
    
    \barNumberCheck 9
    \clef bass g,,8-.\noBeam \clef treble b''( d |
    c8 af fs) |
    g,8-. g-. g-. |
    <f af>8-. q-. q-. |
    g8-. g-. g-. |
    <f af>8-. q-. q-. |
    <ef g>8-. q-. q-. |
    <d fs a>8-. q-. q-. |
    
    \barNumberCheck 17
    <g bf>8-. q-. q-. |
    <c, g'>8-. q-. q-. |
    <f af>8-. q-. q-. |
    <bf, d f>8-. q-. q-. |
    <ef g>8-. q-. q-. |
    <af, c>8-. q-. <bf d>-. |
    \clef bass <g bf ef>8-. <g bf>-. q-. |
    <af, c>8-. q-. <af bf d>-. |
    
    \barNumberCheck 25
    g8-. ef'-. g-. |
    af,8-. f'-. af-. |
    bf,8-. bf-. af'-. |
    g8-. f-. ef-. |
    d8-. c-. bf-. |
    ef8-. d-. ef-. |
    bf8-. bf-. af'-. |
    g8-. f-. ef-. |
    
    \barNumberCheck 33
    d8-. c-. bf-. |
    ef8-. d-. ef-. |
    \time 4/4
    bf1->~ |
    bf1\fermata |
    \time 3/8
    R4. |
    r8 <ef af cf>8-. q-. |
    <d af' bf>8-. q-. q-. |
    <ef af cf>8-. q-. q-. |
    
    \barNumberCheck 41
    <d af' bf>8-. q-. q-. |
    <ef af cf>8-. q-. q-. |
    <d af' bf>8-. q-. q-. |
    <ef g>8-. <f af>-. <g bf>-. |
    <af c>8-. <bf d>-. <c ef>-. |
    <bf f'>8-. <af f'>-. <g ef'>-. |
    <af f'>8-. \osp #'(0 . 2.5) bf( bf, |
    ef,8-.)\noBeam \clef treble g'''( bf |
    
    \barNumberCheck 49
    af8)\noBeam \clef bass f,,,-. bf,-. |
    ef8-.\noBeam \clef treble g'''( bf |
    af8)\noBeam \clef bass f,,,-. bf,-. |
    ef8( f g |
    af8 bf) bf,-. |
    ef8-.\noBeam \clef treble g'''( bf |
    af8)\noBeam \clef bass f,,,-. bf,-. |
    ef8-.\noBeam \clef treble g'''( bf |
    
    \barNumberCheck 57
    af8)\noBeam \clef bass f,,,-. bf,-. |
    ef8( f g |
    af8 bf) bf,-. |
    ef8( f g |
    af8 bf) bf,-. |
    ef4. |
  }
  \repeat volta 2 {
    \clef treble r8 r gf''-. |
    f8-. gf-. gf-. |
    
    \barNumberCheck 65
    f8-. gf-. gf-. |
    f8-. gf-. gf-. |
    f8-.\noBeam \clef bass f,-. f-. |
    <f f'>8-. <g! f'>-. <a f'>-. |
    <bf f'>4\clef treble <df bf'>8_( |
    << 
      { 
        \voiceTwo c8-.) df-. df-. |
        c8-. df-. df-. |
        c8-. df-. df-. |
      } 
      \new Voice {  
        \voiceThree r8 bf'4~ |
        bf8 bf4~ |
        bf8 bf4 |
      } 
    >>
    
    \barNumberCheck 73
    \oneVoice <c, c'>4. |
    q8-. <d! c'>-. <e c'>-. |
    <f c'>8-. <f af>-. q-. |
    << 
      { << { c'4 c8-. } \new Voice { \voiceOne g4. } >> } 
      \\ 
      { e8( c) e-. } 
    >> |
    <f c'>8-. <f af>-. q-. |
    << 
      { << { c'4 c8-. } \new Voice { \voiceOne g4. } >> } 
      \\ 
      { e8( c) e-. } 
    >> |
    <f af>8-. q-. q-. |
    <ef! g>8-. q-. q-. |
    
    \barNumberCheck 81
    <d a'>8-. q-. <ef g>-. |
    <d a'>8-. q-. <ef g>-. |
    <d a'>8-. <e g>-. <fs a>-. |
    <g bf>8-. q-. q-. |
    <c, g'>8-. <d f>-. <e g>-. |
    <f af>8-. q-. q-. |
    <bf, f'>8-. <c ef>-. <d f>-. |
    <ef g>8-. q-. q-. |
    
    \barNumberCheck 89
    \clef bass <af, ef'>8-. q-. q-. |
    <d f>8-. q-. q-. |
    <g, d' f>8-. <g d'>-. q-. |
    <c, c'>4. |
    \clef treble r8 <c' f af>-. q-. |
    <b f' g>8-. q-. q-. |
    <c f af>-. q-. q-. |
    <b f' g>8-. q-. q-. |
    
    \barNumberCheck 97
    <c f af>-. q-. q-. |
    <b f' g>8-. q-. q-. |
    <c f af>-. q-. q-. |
    <b f' g>8-. q-. q-. |
    <c f af>-. q-. q-. |
    <b f' g>8-. q-. q-. |
    <c g'>8-. <af g'>-. <af f'>-. |
    g8-.\noBeam b''( d |
    
    \barNumberCheck 105
    c8)\noBeam \clef bass af,,,-. f-. |
    g,8-.\noBeam \clef treble b''''( d |
    c8)\noBeam \clef bass af,,,-. f-. |
    g,8-. g'( b |
    c8 d ef |
    \stemDown f8 g) g,-. |
    \stemNeutral c8-.\noBeam \clef treble b'''( d |
    c8)\noBeam \clef bass af,,,-. f-. |
    
    \barNumberCheck 113
    g,8-.\noBeam \clef treble b''''( d |
    c8)\noBeam \clef bass af,,,-. f-. |
    g,8-. g'( b |
    c8 d ef |
    \stemDown f8 g) g,-. |
    \stemNeutral c,4 ef'8-. |
    f4 g8-. |
    c,8( d ef |
    
    \barNumberCheck 121
    \stemDown f8 g) g,-. |
    \stemNeutral c,4 ef'8-. |
    f4 b,8-. |
    c8( d ef |
    \stemDown f8 g) g,-. |
    \stemNeutral c,4. |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.-\tweak Y-offset #-2 \p |
    s4. |
    s4.\< |
    s4. |
    s8\! s8.\p\< s16\! |
    s4\> s16 s\! |
    s4\< s16 s\! |
    s4-\tweak Y-offset #1 \> s16 s\! |
    
    \barNumberCheck 9
    s4-\tweak Y-offset #1 \< s16 s\! |
    s4-\tweak Y-offset #1 \> s16 s\! |
    s4\< s16 s\! |
    s4\> s16 s\! |
    s4\< s16 s\! |
    s4\> s16 s\! |
    s4.\f |
    s4. |
    
    \barNumberCheck 17
    s4.*8 |
    
    \barNumberCheck 25
    s4.*2 |
    s8. s\mf |
    s4.*5 |
    
    \barNumberCheck 33
    s4.*2 |
    \time 4/4
    s1 |
    s1\f |
    \time 3/8
    s8 s4\mf |
    s4.*3 |
    
    \barNumberCheck 41
    s4.*2 |
    s8 s4\f |
    s4.*4 |
    s16 s\p s4 |
    
    \barNumberCheck 49
    s4. |
    s4.\cresc |
    s4. |
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    s4.\cresc |
    
    \barNumberCheck 57
    s4. |
    s4.\f |
    s4.*4 |
  }
  \repeat volta 2 {
    s4.\p |
    s8. s-\tweak Y-offset #-1.5 -\tweak extra-offset #'(1 . 0) \cresc |
    
    \barNumberCheck 65
    s4.*2 |
    s16 s\mf s4 |
    s4.*2 |
    s8. s-\tweak extra-offset #'(1 . 0) \cresc |
    s4.*2 |
    
    \barNumberCheck 73
    s16 s\f s4 |
    s4.*5 |
    s8 s4\p |
    s4.\cresc |
    
    \barNumberCheck 81
    s4.*2 |
    s4.\f |
    s4.*5 |
    
    \barNumberCheck 89
    s4.*3 |
    s8 s4-\tweak Y-offset #-2.5 \mf |
    s4.*4 |
    
    \barNumberCheck 97
    s4. |
    s4.-\tweak extra-offset #'(0 . -1.5) \cresc |
    s4.*3 |
    s4.\f |
    s4. |
    s8 s4\p |
    
    \barNumberCheck 105
    s4.\cresc |
    s4.*2 |
    s4.\mf |
    s4.*2 |
    s4.\pp |
    s4.\cresc |
    
    \barNumberCheck 113
    s4.*2 |
    s4.\p |
    s4. |
    s4.\< |
    s16 s\f s4 |
    s4.*2 |
    
    \barNumberCheck 121
    s4. |
    s16 s\p s4 |
    s4.\cresc |
    s4.*2 |
    s4.\f |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo " Allegro" 4. = 76
    s4.*32 |
    
    \barNumberCheck 33
    s4.*2 |
    \time 4/4
    \set Score.tempoHideNote = ##t
    \tempo 4 = 60 s4 \tempo 4 = 160 s2. |
    \tempo 4 = 60 s1 |
    \time 3/8
    \tempo 4. = 76
    s4.*4 |
    
    \barNumberCheck 41
    s4.*16 |
    
    \barNumberCheck 57
    s4.*4 |
    s8 \tempo 4. = 69 s \tempo 4. = 63 s |
    \tempo 4. = 58 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 76
    s4.*2 |
    
    \barNumberCheck 65
    s4.*56 |
    
    \barNumberCheck 121
    s4.*4 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 69 s \tempo 4. = 63 s |
          \tempo 4. = 58 s4. |
        }
        {
          \tempo 4. = 66 s8 \tempo 4. = 58 s \tempo 4. = 52 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*5 s1*2 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*8 \break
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
