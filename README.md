# scarlatti-sonatas-k111-k120

[LilyPond](https://lilypond.org/) engraving source files used to create Scarlatti's sonatas K111 through K120.

## Creating the PDF and MIDI files

(I highly recommend the [Frescobaldi](https://github.com/frescobaldi/frescobaldi) IDE for LilyPond. It makes all the following much easier.)

PDF and MIDI files can be created by compiling an `ly` file with LilyPond, that is, for instance, issuing the following command (assuming you have `lilypond` in your PATH variable):

        lilypond sonata-k111.ly

To create a smaller PDF, try:

        lilypond -dno-point-and-click sonata-k111.ly

You can also [download the latest release](https://github.com/ksnortum/scarlatti-sonatas-k111-k120/releases/latest) to get the compiled PDF and MIDI files.

### Two-sided printing

The pieces are set up so that they can be printed on two sides of the paper, leaving an extra margin amount on the inside pages for binding. If you don't want this, open the file `globals.ily`, find the `\paper` block (near the top) and set `two-sided = ##f`.

### Bar numbering

If you want to print bar numbers over the first measure of every system, open the file `globals.ily` and comment out or remove the line `\omit BarNumber`.

## MIDI playback problem

The MIDI file for Sonata K111 has a problem.  Because of a bug in the `articulate.ly` file, some of the notes in a prall will hang on as if the sustain pedal had been depressed.  There is currently no workaround.

## Programming errors

In sonata K115, I have suppressed several "programming error" warnings when compiling the piece.  These come from a bug in LilyPond that is not addressed yet.  They don't affect the output and can be ignored.

## Thanks

Thanks to the folks at the [LilyPond user's mailing list](mailto://lilypond-user@gnu.org) for all the help getting LilyPond to do what I wanted.

## License

Copyright © 2025 by <a href="https://github.com/ksnortum/">Knute Snortum</a>, licensed under <a href="https://creativecommons.org/licenses/by-sa/4.0/">CC BY-SA 4.0</a><img src="https://mirrors.creativecommons.org/presskit/icons/cc.svg" alt="" style="max-width: 1em;max-height:1em;margin-left: .2em;"><img src="https://mirrors.creativecommons.org/presskit/icons/by.svg" alt="" style="max-width: 1em;max-height:1em;margin-left: .2em;"><img src="https://mirrors.creativecommons.org/presskit/icons/sa.svg" alt="" style="max-width: 1em;max-height:1em;margin-left: .2em;">

If you use this work, please attribute it to Knute Snortum (<https://github.com/ksnortum/>).
