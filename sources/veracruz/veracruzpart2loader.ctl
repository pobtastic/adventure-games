; Copyright Infogrames 1985, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $5CCB @start
> $5CCB @rom
> $5CCB @remote=main:$4000
> $5CCB @remote=main:$FB00
> $5CCB @remote=main:$FCA0
> $5CCB @remote=main:$FD0E
> $5CCB @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $5CCB @expand=#IF({asm})(#DEF(#VERACRUZ(addr)(link=Vera Cruz)$link))
> $5CCB @expand=#IF({asm})(#DEF(#SIDNEY(addr)(link=The Sidney Affair)$link))
> $5CCB @set-handle-unsupported-macros=1

b $5CCB BASIC Loader
@ $5CCB label=BasicLoader
D $5CCB The BASIC program "Vera Cruz" on the part 2 tape. It autostarts at line
. 10.
E $5CCB View the equivalent code in;
. #LIST
. { #SIDNEY$5CCB }
. { #VERACRUZ$5CCB(Vera Cruz: Part 1) }
. LIST#
  $5CCB,$60 Line 10: POKE 23659,2: CLEAR 49999: PAPER 7: BRIGHT 1: POKE
. 23624,BIN 01111111: INK 7: CLS
N $5D2B Line 20 loads the first CODE block, which holds #R$C350 and #R$C47C.
  $5D2B,$09 Line 20: LOAD ""CODE
N $5D34 Line 30 draws the title card with #R$C350. The finished screen is shown
. at #R$4000@main(Loading).
  $5D34,$27 Line 30: POKE 50002,1: RANDOMIZE USR 50000
N $5D5B Line 40 prints "Second Part" over it.
  $5D5B,$36 Line 40: PRINT AT 4,3; INK 2; BRIGHT 1;"Second Part"
N $5D91 Line 50 loads the main code block at #N($C350,$04,$04).
  $5D91,$1C Line 50: PRINT AT 0,0;: LOAD ""CODE
N $5DAD Line 60 loads the code block at #N($FB00,$04,$04); see
. #R$FB00@main(DisplayFrame).
  $5DAD,$1C Line 60: PRINT AT 0,0;: LOAD ""CODE
N $5DC9 Line 70 loads the code block at #N($FCA0,$04,$04); see
. #R$FCA0@main(ScrollWindow).
  $5DC9,$1C Line 70: PRINT AT 0,0;: LOAD ""CODE
N $5DE5 Line 80 loads the code block at #N($FD0E,$04,$04); see
. #R$FD0E@main(PrintString).
  $5DE5,$1C Line 80: PRINT AT 0,0;: LOAD ""CODE
  $5E01,$1A Line 90: POKE 23689,25
N $5E1B Line 100 loads the game itself, which is written in BASIC.
  $5E1B,$1B Line 100: PRINT AT 0,0;: LOAD ""

i $5E36

c $C350 Draw Picture
@ $C350 label=DrawPicture
D $C350 Draws picture number *#R$C352 from the picture list that starts at
. #R$C47C. The loader only uses it to draw the title card. It is the same
. routine as #R$C350@main(DrawPicture), which is loaded over the top of it
. afterwards.
E $C350 View the equivalent code in;
. #LIST
. { #SIDNEY$8000 }
. { #VERACRUZ$8000(Vera Cruz: Part 1) }
. LIST#
N $C350 Each picture record is laid out as follows:
. #TABLE(default,centre,centre,centre)
. { =h Offset | =h Bytes | =h Contents }
. { #N$00 | #N$02 | The length of the record, less one }
. { #N$02 | #N$01 | The screen third to start at }
. { #N$03 | #N$01 | The number of thirds to draw }
. { #N$04 | #N$01 | Flags; see #R$C355 }
. { #N$05 | Varies | Pixel data, then attribute data }
. TABLE#
N $C350 Both lots of data are run-length encoded. A non-zero byte is written
. as it is. A zero byte is followed by a count and a value, and the value is
. written that many times (a count of zero writes it 256 times).
N $C350 When bit 0 of the flags is clear, the pixel data is in column order:
. each column is written from the top of the picture to the bottom, one byte
. for each pixel line, and then the next column to the right follows. When
. bit 0 is set, the pixel data is in row order: each pixel line is written
. from left to right, from the top of the picture to the bottom. The
. attribute data is always in the same order as the attribute file.
N $C350 The routine works out its own address as it runs, so the same code
. works in both parts of the game.
  $C350,$02 Jump over the parameters to #R$C356.

g $C352 Draw Picture Parameters
@ $C352 label=DrawPicture_Number
D $C352 Parameters for #R$C350, read and written through #REGiy. BASIC only
. POKEs the picture number here; *#R$C353 and *#R$C354
. are always #N$FF in the snapshot, so the routine takes the screen third and
. the number of thirds from the picture record.
E $C352 View the equivalent code in;
. #LIST
. { #SIDNEY$8002 }
. { #VERACRUZ$8002(Vera Cruz: Part 1) }
. LIST#
N $C352 The flags at #R$C355:
. #TABLE(default,centre,centre)
. { =h Bit | =h Relating To }
. { #N$00 | Pixel data order (set: rows; clear: columns) }
. { #N$02 | Set while a run of repeated bytes is being written }
. { #N$03 | Set while the attributes are being drawn }
. TABLE#
B $C352,$01 Picture number (#N$01 for the first picture in the list).
@ $C353 label=DrawPicture_Third
B $C353,$01 Screen third to start at, from #N$00 (top) to #N$02 (bottom).
. #N$FF means use the value in the picture record.
@ $C354 label=DrawPicture_Thirds
B $C354,$01 Number of thirds to draw, from #N$01 to #N$03. #N$FF means use the
. value in the picture record.
@ $C355 label=DrawPicture_Flags
B $C355,$01 Flags, copied from the picture record.

c $C356 Draw Picture: Unpack
@ $C356 label=DrawPicture_Unpack
D $C356 Continues from #R$C350.
E $C356 View the equivalent code in;
. #LIST
. { #SIDNEY$8006 }
. { #VERACRUZ$8006(Vera Cruz: Part 1) }
. LIST#
N $C356 Find out where this code is in memory. The call leaves its return
. address (#R$C359) just below the stack pointer. An interrupt at this point
. would overwrite it. The game disables interrupts before drawing a picture, but
. the loader does not, so there is a very small chance of this going wrong.
  $C356,$03 Call the RET instruction at #N($007C,$04,$04), at the end of
. #SKOOLKID$0074,$007C(CH_ADD+1), which returns straight away.
@ $C359 label=DrawPicture_ReturnAddress
  $C359,$02 Move the stack pointer back down to the return address.
  $C35B,$01 Swap it into #REGhl, so #REGhl=#R$C359.
  $C35C,$02 Move the stack pointer back up again.
  $C35E,$01 Clear the carry flag ready for the subtraction.
  $C35F,$05 #REGhl=#R$C352 (#R$C359 less #N($0007,$04,$04)).
  $C364,$01 Stash the address of the parameters on the stack.
  $C365,$02 Restore the address of the parameters from the stack into #REGiy.
  $C367,$04 #REGhl=#R$C47C (#R$C352 plus #N($012A,$04,$04)), the first picture
. record.
  $C36B,$03 #REGa=the picture number from *#R$C352.
N $C36E Skip over the records before the requested picture.
@ $C36E label=DrawPicture_FindPicture
  $C36E,$01 Decrease the picture number by one.
  $C36F,$02 Jump to #R$C377 if #REGhl points to the requested picture.
  $C371,$03 #REGde=the length of this record, less one.
  $C374,$01 Add it to #REGhl, so #REGhl points to the next record.
  $C375,$02 Jump to #R$C36E.
@ $C377 label=DrawPicture_Found
  $C377,$03 #REGde=#N($4000,$04,$04). This value is never used, as #REGd and
. #REGe are both set again before they are needed.
  $C37A,$02 Move #REGhl past the length, to the record's screen third.
  $C37C,$03 #REGa=*#R$C353.
  $C37F,$01 Increment #REGa by one, so that #N$FF becomes zero.
  $C380,$02 Jump to #R$C386 if *#R$C353 is not #N$FF.
  $C382,$04 Else write the record's screen third to *#R$C353.
  $C386,$01 Move on to the record's number of thirds.
  $C387,$03 #REGa=*#R$C354.
  $C38A,$01 Increment #REGa by one, so that #N$FF becomes zero.
  $C38B,$02 Jump to #R$C391 if *#R$C354 is not #N$FF.
  $C38D,$04 Else write the record's number of thirds to *#R$C354.
  $C391,$01 Move on to the record's flags.
  $C392,$04 Copy the record's flags to *#R$C355.
N $C396 Make sure the picture fits on the screen.
  $C396,$03 #REGa=*#R$C353.
  $C399,$04 Jump to #R$C3A1 if the screen third is less than #N$03.
  $C39D,$04 Else start at the top third (write #N$00 to *#R$C353).
  $C3A1,$03 #REGa=*#R$C354.
  $C3A4,$04 Jump to #R$C3AC if the number of thirds is less than #N$04.
  $C3A8,$04 Else draw one third (write #N$01 to *#R$C354).
  $C3AC,$03 Add the screen third to #REGa. #REGa still holds the number of
. thirds read at #R$C3A1, even when it has just been changed.
  $C3AF,$04 Jump to #R$C3B7 if the picture ends on the screen (the total is
. less than #N$04).
  $C3B3,$04 Else draw one third (write #N$01 to *#R$C354).
  $C3B7,$03 #REGa=*#R$C354.
  $C3BA,$03 Jump to #R$C3C1 if the number of thirds is not zero.
  $C3BD,$04 Else draw one third (write #N$01 to *#R$C354).
N $C3C1 Draw the pixels.
@ $C3C1 label=DrawPicture_Pixels
  $C3C1,$01 Move #REGhl on to the start of the picture data.
  $C3C2,$02 #REGe=#N$00 (the left-hand column).
  $C3C4,$03 #REGa=*#R$C353.
  $C3C7,$03 Multiply it by #N($08), as each third of the screen is #N$08 pages
. long.
@ $C3CA label=DrawPicture_PixelsHighByte
  $C3CA,$02 Add the high byte of the start of the screen (#N$40). The game POKEs
. this byte in its own copy to draw into a buffer instead.
  $C3CC,$02 Set #REGd and #REGc to the high byte of the top pixel line of the
. picture, so #REGde holds its screen address.
  $C3CE,$02 #REGb=#N$01 (one pass, for row order).
  $C3D0,$06 Jump to #R$C3D8 if bit 0 of *#R$C355 is set (row order).
  $C3D6,$02 Else #REGb=#N$20 (one pass for each column).
@ $C3D8 label=DrawPicture_PassLoop
  $C3D8,$01 Stash the pass counter on the stack.
  $C3D9,$03 #REGb=the number of thirds from *#R$C354.
@ $C3DC label=DrawPicture_ThirdLoop
  $C3DC,$01 Stash the thirds counter on the stack.
  $C3DD,$02 #REGb=#N$08 (character rows in a third).
@ $C3DF label=DrawPicture_RowLoop
  $C3DF,$01 Stash the character row counter on the stack.
  $C3E0,$02 #REGb=#N$08 (pixel lines in a character row).
@ $C3E2 label=DrawPicture_LineLoop
  $C3E2,$01 Stash the pixel line counter on the stack.
  $C3E3,$02 #REGb=#N$01 (one byte, for column order).
  $C3E5,$06 Jump to #R$C3ED if bit 0 of *#R$C355 is clear (column order).
  $C3EB,$02 Else #REGb=#N$20 (a whole pixel line, for row order).
  $C3ED,$01 Stash the screen address of this pixel line on the stack.
@ $C3EE label=DrawPicture_ByteLoop
  $C3EE,$01 Stash the byte counter on the stack.
  $C3EF,$02 Jump to #R$C434 to write the next byte; it comes back to #R$C3F1.
@ $C3F1 label=DrawPicture_NextByte
  $C3F1,$01 Restore the byte counter from the stack.
  $C3F2,$01 Move right to the next screen byte.
  $C3F3,$02 Decrease the byte counter by one and loop back to #R$C3EE until
. it is zero.
  $C3F5,$01 Restore the screen address of this pixel line from the stack.
  $C3F6,$01 Restore the pixel line counter from the stack.
  $C3F7,$01 Move down to the next pixel line.
  $C3F8,$02 Decrease the pixel line counter by one and loop back to #R$C3E2
. until all #N$08 pixel lines are done.
  $C3FA,$04 Move #REGd back up to the top pixel line of this character row
. (subtract #N$08).
  $C3FE,$04 Move down to the next character row (add #N$20 to #REGe).
  $C402,$01 Restore the character row counter from the stack.
  $C403,$02 Decrease the character row counter by one and loop back to
. #R$C3DF until all #N$08 character rows are done.
  $C405,$04 Move down to the next third (add #N$08 to #REGd). #REGe has gone
. back round to the same column.
  $C409,$01 Restore the thirds counter from the stack.
  $C40A,$02 Decrease the thirds counter by one and loop back to #R$C3DC until
. all the thirds are done.
  $C40C,$01 Move #REGd back up to the top of the picture (#REGd=#REGc).
  $C40D,$01 Move right to the next column.
  $C40E,$01 Restore the pass counter from the stack.
  $C40F,$02 Decrease the pass counter by one and loop back to #R$C3D8 until
. all the passes are done.
N $C411 Draw the attributes.
@ $C411 label=DrawPicture_Attributes
  $C411,$02 #REGe=#N$00.
@ $C413 label=DrawPicture_AttributesHighByte
  $C413,$02 #REGa=#N($58), the high byte of the start of the attribute file. The
. game POKEs this byte in its own copy to draw into a buffer instead.
  $C415,$03 Add the screen third.
  $C418,$01 #REGd=#REGa, so #REGde holds the address of the first attribute
. of the picture.
  $C419,$04 #REGbc=the number of attributes to draw: 256 for each third
. (#REGb=*#R$C354 and #REGc=#N$00).
  $C41D,$04 Set bit 3 of *#R$C355, so that #R$C434 comes back to #R$C424.
@ $C421 label=DrawPicture_AttributesLoop
  $C421,$01 Stash the attribute counter on the stack.
  $C422,$02 Jump to #R$C434 to write the next attribute; it comes back to
. #R$C424.
@ $C424 label=DrawPicture_NextAttribute
  $C424,$01 Restore the attribute counter from the stack.
  $C425,$01 Decrease the attribute counter by one.
  $C426,$01 Move on to the next attribute.
  $C427,$04 Jump back to #R$C421 until the attribute counter is zero.
  $C42B,$08 Write #N$FF to *#R$C353 and *#R$C354. BASIC never POKEs these
. bytes, so the next picture again takes its screen third and number of
. thirds from its own record.
  $C433,$01 Return.
N $C434 Write the next byte of picture data to *#REGde. While a run of
. repeated bytes is being written, bit 2 of *#R$C355 is set, #REGb' holds the
. count and #REGc' holds the value.
@ $C434 label=DrawPicture_FetchByte
  $C434,$06 Jump to #R$C447 if no run is in progress.
  $C43A,$01 Switch to the shadow registers.
  $C43B,$01 Decrease the run count in #REGb' by one.
  $C43C,$01 #REGa=the run value from #REGc'.
  $C43D,$01 Switch back to the normal registers.
  $C43E,$02 Jump to #R$C443 if the run has finished.
  $C440,$01 Write the run value to *#REGde.
  $C441,$02 Jump to #R$C45B.
@ $C443 label=DrawPicture_EndRun
  $C443,$04 Clear bit 2 of *#R$C355, as the run has finished.
@ $C447 label=DrawPicture_ReadByte
  $C447,$02 #REGa=the next byte of picture data, and move #REGhl on.
  $C449,$03 Jump to #R$C45A if it is not zero, to write it as it is.
  $C44C,$04 A zero byte starts a run. #REGb'=the count.
  $C450,$01 Move #REGhl on to the value.
  $C451,$04 #REGc'=the value (#REGa holds it too).
  $C455,$01 Move #REGhl on to the next byte of picture data.
  $C456,$04 Set bit 2 of *#R$C355, as a run is in progress.
@ $C45A label=DrawPicture_WriteByte
  $C45A,$01 Write the byte to *#REGde.
@ $C45B label=DrawPicture_Continue
  $C45B,$06 Jump back to #R$C424 if the attributes are being drawn.
  $C461,$02 Else jump back to #R$C3F1.

u $C463 Unused
D $C463 These bytes follow the picture routine; nothing reads them.
B $C463,$19,$10

b $C47C Graphics: Title Card
@ $C47C label=Graphics_TitleCard
D $C47C The title card for the game. The box is empty, as BASIC prints "Second
. Part" in it.
N $C47C #PUSHS
. #UDGTABLE
. { =h Vera Cruz Title Card }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(title-card) }
. UDGTABLE#
. #POPS
W $C47C,$02 Length of this record, less one (#N($08C6,$04,$04)). This is the
. only record in the list.
  $C47E,$01 Screen third to start at (#N$00).
  $C47F,$01 Number of thirds to draw (#N$03).
  $C480,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $C481 label=Graphics_TitleCard_Pixels
  $C481,$081B,$10 Compressed pixel data.
@ $CC9C label=Graphics_TitleCard_Attributes
  $CC9C,$00A4,$10 Compressed attribute data.
  $CD40,$03 Never read: the attributes are complete before these bytes.

u $CD43
S $CD43,$04

i $CD47
