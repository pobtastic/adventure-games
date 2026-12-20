; Copyright Infogrames 1985, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $5CCB @start
> $5CCB @rom
> $5CCB @remote=main:$4000
> $5CCB @remote=main:$FB00
> $5CCB @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $5CCB @expand=#IF({asm})(#DEF(#VERACRUZTWO(addr)(link=Vera Cruz: Part 2)$link))
> $5CCB @expand=#IF({asm})(#DEF(#SIDNEY(addr)(link=The Sidney Affair)$link))
> $5CCB @set-handle-unsupported-macros=1

b $5CCB BASIC Loader
@ $5CCB label=BasicLoader
D $5CCB The BASIC program "Vera Cruz" on the part 1 tape. It autostarts at line
. 10.
E $5CCB View the equivalent code in;
. #LIST
. { #SIDNEY$5CCB }
. { #VERACRUZTWO$5CCB }
. LIST#
  $5CCB,$54 Line 10: CLEAR 32767: BORDER 7: PAPER 7: BRIGHT 1: POKE
. 23624,BIN 01111111: INK 7: CLS
N $5D1F Line 20 loads the first CODE block, which holds #R$8000 and #R$812C.
  $5D1F,$09 Line 20: LOAD ""CODE
N $5D28 Line 30 draws the title card with #R$8000. The finished screen is shown
. at #R$4000@main(Loading).
  $5D28,$27 Line 30: POKE 32770,1: RANDOMIZE USR 32768
N $5D4F Line 40 prints "First Part" over it.
  $5D4F,$35 Line 40: PRINT AT 4,4; INK 2; BRIGHT 1;"First Part"
  $5D84,$17 Line 50: PRINT AT 0,0;
N $5D9B Line 60 loads the main code block at #N($8000,$04,$04).
  $5D9B,$09 Line 60: LOAD ""CODE
  $5DA4,$17 Line 70: PRINT AT 0,0;
N $5DBB Line 80 loads the code block at #N($FB00,$04,$04); see
. #R$FB00@main(DisplayFrame).
  $5DBB,$09 Line 80: LOAD ""CODE
  $5DC4,$17 Line 110: PRINT AT 0,0;
N $5DDB Line 120 loads the game itself, which is written in BASIC.
  $5DDB,$1E Line 120: POKE 23689,25: LOAD ""

i $5DF9

c $8000 Draw Picture
@ $8000 label=DrawPicture
D $8000 Draws picture number *#R$8002 from the picture list that starts at
. #R$812C. The loader only uses it to draw the title card. It is the same
. routine as #R$8000@main(DrawPicture), which is loaded over the top of it
. afterwards.
E $8000 View the equivalent code in;
. #LIST
. { #SIDNEY$8000 }
. { #VERACRUZTWO$C350 }
. LIST#
N $8000 Each picture record is laid out as follows:
. #TABLE(default,centre,centre,centre)
. { =h Offset | =h Bytes | =h Contents }
. { #N$00 | #N$02 | The length of the record, less one }
. { #N$02 | #N$01 | The screen third to start at }
. { #N$03 | #N$01 | The number of thirds to draw }
. { #N$04 | #N$01 | Flags; see #R$8005 }
. { #N$05 | Varies | Pixel data, then attribute data }
. TABLE#
N $8000 Both lots of data are run-length encoded. A non-zero byte is written
. as it is. A zero byte is followed by a count and a value, and the value is
. written that many times (a count of zero writes it 256 times).
N $8000 When bit 0 of the flags is clear, the pixel data is in column order:
. each column is written from the top of the picture to the bottom, one byte
. for each pixel line, and then the next column to the right follows. When
. bit 0 is set, the pixel data is in row order: each pixel line is written
. from left to right, from the top of the picture to the bottom. The
. attribute data is always in the same order as the attribute file.
N $8000 The routine works out its own address as it runs, so the same code
. works in both parts of the game.
  $8000,$02 Jump over the parameters to #R$8006.

g $8002 Draw Picture Parameters
@ $8002 label=DrawPicture_Number
D $8002 Parameters for #R$8000, read and written through #REGiy. BASIC only
. POKEs the picture number here; *#R$8003 and *#R$8004
. are always #N$FF in the snapshot, so the routine takes the screen third and
. the number of thirds from the picture record.
E $8002 View the equivalent code in;
. #LIST
. { #SIDNEY$8002 }
. { #VERACRUZTWO$C352 }
. LIST#
N $8002 The flags at #R$8005:
. #TABLE(default,centre,centre)
. { =h Bit | =h Relating To }
. { #N$00 | Pixel data order (set: rows; clear: columns) }
. { #N$02 | Set while a run of repeated bytes is being written }
. { #N$03 | Set while the attributes are being drawn }
. TABLE#
B $8002,$01 Picture number (#N$01 for the first picture in the list).
@ $8003 label=DrawPicture_Third
B $8003,$01 Screen third to start at, from #N$00 (top) to #N$02 (bottom).
. #N$FF means use the value in the picture record.
@ $8004 label=DrawPicture_Thirds
B $8004,$01 Number of thirds to draw, from #N$01 to #N$03. #N$FF means use the
. value in the picture record.
@ $8005 label=DrawPicture_Flags
B $8005,$01 Flags, copied from the picture record.

c $8006 Draw Picture: Unpack
@ $8006 label=DrawPicture_Unpack
D $8006 Continues from #R$8000.
E $8006 View the equivalent code in;
. #LIST
. { #SIDNEY$8006 }
. { #VERACRUZTWO$C356 }
. LIST#
N $8006 Find out where this code is in memory. The call leaves its return
. address (#R$8009) just below the stack pointer. An interrupt at this point
. would overwrite it. The game disables interrupts before drawing a picture, but
. the loader does not, so there is a very small chance of this going wrong.
  $8006,$03 Call the RET instruction at #N($007C,$04,$04), at the end of
. #SKOOLKID$0074,$007C(CH_ADD+1), which returns straight away.
@ $8009 label=DrawPicture_ReturnAddress
  $8009,$02 Move the stack pointer back down to the return address.
  $800B,$01 Swap it into #REGhl, so #REGhl=#R$8009.
  $800C,$02 Move the stack pointer back up again.
  $800E,$01 Clear the carry flag ready for the subtraction.
  $800F,$05 #REGhl=#R$8002 (#R$8009 less #N($0007,$04,$04)).
  $8014,$01 Stash the address of the parameters on the stack.
  $8015,$02 Restore the address of the parameters from the stack into #REGiy.
  $8017,$04 #REGhl=#R$812C (#R$8002 plus #N($012A,$04,$04)), the first picture
. record.
  $801B,$03 #REGa=the picture number from *#R$8002.
N $801E Skip over the records before the requested picture.
@ $801E label=DrawPicture_FindPicture
  $801E,$01 Decrease the picture number by one.
  $801F,$02 Jump to #R$8027 if #REGhl points to the requested picture.
  $8021,$03 #REGde=the length of this record, less one.
  $8024,$01 Add it to #REGhl, so #REGhl points to the next record.
  $8025,$02 Jump to #R$801E.
@ $8027 label=DrawPicture_Found
  $8027,$03 #REGde=#N($4000,$04,$04). This value is never used, as #REGd and
. #REGe are both set again before they are needed.
  $802A,$02 Move #REGhl past the length, to the record's screen third.
  $802C,$03 #REGa=*#R$8003.
  $802F,$01 Increment #REGa by one, so that #N$FF becomes zero.
  $8030,$02 Jump to #R$8036 if *#R$8003 is not #N$FF.
  $8032,$04 Else write the record's screen third to *#R$8003.
  $8036,$01 Move on to the record's number of thirds.
  $8037,$03 #REGa=*#R$8004.
  $803A,$01 Increment #REGa by one, so that #N$FF becomes zero.
  $803B,$02 Jump to #R$8041 if *#R$8004 is not #N$FF.
  $803D,$04 Else write the record's number of thirds to *#R$8004.
  $8041,$01 Move on to the record's flags.
  $8042,$04 Copy the record's flags to *#R$8005.
N $8046 Make sure the picture fits on the screen.
  $8046,$03 #REGa=*#R$8003.
  $8049,$04 Jump to #R$8051 if the screen third is less than #N$03.
  $804D,$04 Else start at the top third (write #N$00 to *#R$8003).
  $8051,$03 #REGa=*#R$8004.
  $8054,$04 Jump to #R$805C if the number of thirds is less than #N$04.
  $8058,$04 Else draw one third (write #N$01 to *#R$8004).
  $805C,$03 Add the screen third to #REGa. #REGa still holds the number of
. thirds read at #R$8051, even when it has just been changed.
  $805F,$04 Jump to #R$8067 if the picture ends on the screen (the total is
. less than #N$04).
  $8063,$04 Else draw one third (write #N$01 to *#R$8004).
  $8067,$03 #REGa=*#R$8004.
  $806A,$03 Jump to #R$8071 if the number of thirds is not zero.
  $806D,$04 Else draw one third (write #N$01 to *#R$8004).
N $8071 Draw the pixels.
@ $8071 label=DrawPicture_Pixels
  $8071,$01 Move #REGhl on to the start of the picture data.
  $8072,$02 #REGe=#N$00 (the left-hand column).
  $8074,$03 #REGa=*#R$8003.
  $8077,$03 Multiply it by #N($08), as each third of the screen is #N$08 pages
. long.
@ $807A label=DrawPicture_PixelsHighByte
  $807A,$02 Add the high byte of the start of the screen (#N$40). The game POKEs
. this byte in its own copy to draw into a buffer instead.
  $807C,$02 Set #REGd and #REGc to the high byte of the top pixel line of the
. picture, so #REGde holds its screen address.
  $807E,$02 #REGb=#N$01 (one pass, for row order).
  $8080,$06 Jump to #R$8088 if bit 0 of *#R$8005 is set (row order).
  $8086,$02 Else #REGb=#N$20 (one pass for each column).
@ $8088 label=DrawPicture_PassLoop
  $8088,$01 Stash the pass counter on the stack.
  $8089,$03 #REGb=the number of thirds from *#R$8004.
@ $808C label=DrawPicture_ThirdLoop
  $808C,$01 Stash the thirds counter on the stack.
  $808D,$02 #REGb=#N$08 (character rows in a third).
@ $808F label=DrawPicture_RowLoop
  $808F,$01 Stash the character row counter on the stack.
  $8090,$02 #REGb=#N$08 (pixel lines in a character row).
@ $8092 label=DrawPicture_LineLoop
  $8092,$01 Stash the pixel line counter on the stack.
  $8093,$02 #REGb=#N$01 (one byte, for column order).
  $8095,$06 Jump to #R$809D if bit 0 of *#R$8005 is clear (column order).
  $809B,$02 Else #REGb=#N$20 (a whole pixel line, for row order).
  $809D,$01 Stash the screen address of this pixel line on the stack.
@ $809E label=DrawPicture_ByteLoop
  $809E,$01 Stash the byte counter on the stack.
  $809F,$02 Jump to #R$80E4 to write the next byte; it comes back to #R$80A1.
@ $80A1 label=DrawPicture_NextByte
  $80A1,$01 Restore the byte counter from the stack.
  $80A2,$01 Move right to the next screen byte.
  $80A3,$02 Decrease the byte counter by one and loop back to #R$809E until
. it is zero.
  $80A5,$01 Restore the screen address of this pixel line from the stack.
  $80A6,$01 Restore the pixel line counter from the stack.
  $80A7,$01 Move down to the next pixel line.
  $80A8,$02 Decrease the pixel line counter by one and loop back to #R$8092
. until all #N$08 pixel lines are done.
  $80AA,$04 Move #REGd back up to the top pixel line of this character row
. (subtract #N$08).
  $80AE,$04 Move down to the next character row (add #N$20 to #REGe).
  $80B2,$01 Restore the character row counter from the stack.
  $80B3,$02 Decrease the character row counter by one and loop back to
. #R$808F until all #N$08 character rows are done.
  $80B5,$04 Move down to the next third (add #N$08 to #REGd). #REGe has gone
. back round to the same column.
  $80B9,$01 Restore the thirds counter from the stack.
  $80BA,$02 Decrease the thirds counter by one and loop back to #R$808C until
. all the thirds are done.
  $80BC,$01 Move #REGd back up to the top of the picture (#REGd=#REGc).
  $80BD,$01 Move right to the next column.
  $80BE,$01 Restore the pass counter from the stack.
  $80BF,$02 Decrease the pass counter by one and loop back to #R$8088 until
. all the passes are done.
N $80C1 Draw the attributes.
@ $80C1 label=DrawPicture_Attributes
  $80C1,$02 #REGe=#N$00.
@ $80C3 label=DrawPicture_AttributesHighByte
  $80C3,$02 #REGa=#N($58), the high byte of the start of the attribute file. The
. game POKEs this byte in its own copy to draw into a buffer instead.
  $80C5,$03 Add the screen third.
  $80C8,$01 #REGd=#REGa, so #REGde holds the address of the first attribute
. of the picture.
  $80C9,$04 #REGbc=the number of attributes to draw: 256 for each third
. (#REGb=*#R$8004 and #REGc=#N$00).
  $80CD,$04 Set bit 3 of *#R$8005, so that #R$80E4 comes back to #R$80D4.
@ $80D1 label=DrawPicture_AttributesLoop
  $80D1,$01 Stash the attribute counter on the stack.
  $80D2,$02 Jump to #R$80E4 to write the next attribute; it comes back to
. #R$80D4.
@ $80D4 label=DrawPicture_NextAttribute
  $80D4,$01 Restore the attribute counter from the stack.
  $80D5,$01 Decrease the attribute counter by one.
  $80D6,$01 Move on to the next attribute.
  $80D7,$04 Jump back to #R$80D1 until the attribute counter is zero.
  $80DB,$08 Write #N$FF to *#R$8003 and *#R$8004. BASIC never POKEs these
. bytes, so the next picture again takes its screen third and number of
. thirds from its own record.
  $80E3,$01 Return.
N $80E4 Write the next byte of picture data to *#REGde. While a run of
. repeated bytes is being written, bit 2 of *#R$8005 is set, #REGb' holds the
. count and #REGc' holds the value.
@ $80E4 label=DrawPicture_FetchByte
  $80E4,$06 Jump to #R$80F7 if no run is in progress.
  $80EA,$01 Switch to the shadow registers.
  $80EB,$01 Decrease the run count in #REGb' by one.
  $80EC,$01 #REGa=the run value from #REGc'.
  $80ED,$01 Switch back to the normal registers.
  $80EE,$02 Jump to #R$80F3 if the run has finished.
  $80F0,$01 Write the run value to *#REGde.
  $80F1,$02 Jump to #R$810B.
@ $80F3 label=DrawPicture_EndRun
  $80F3,$04 Clear bit 2 of *#R$8005, as the run has finished.
@ $80F7 label=DrawPicture_ReadByte
  $80F7,$02 #REGa=the next byte of picture data, and move #REGhl on.
  $80F9,$03 Jump to #R$810A if it is not zero, to write it as it is.
  $80FC,$04 A zero byte starts a run. #REGb'=the count.
  $8100,$01 Move #REGhl on to the value.
  $8101,$04 #REGc'=the value (#REGa holds it too).
  $8105,$01 Move #REGhl on to the next byte of picture data.
  $8106,$04 Set bit 2 of *#R$8005, as a run is in progress.
@ $810A label=DrawPicture_WriteByte
  $810A,$01 Write the byte to *#REGde.
@ $810B label=DrawPicture_Continue
  $810B,$06 Jump back to #R$80D4 if the attributes are being drawn.
  $8111,$02 Else jump back to #R$80A1.

u $8113 Unused
D $8113 These bytes follow the picture routine; nothing reads them.
B $8113,$19,$10

b $812C Graphics: Title Card
@ $812C label=Graphics_TitleCard
D $812C The title card for the game. The box is empty, as BASIC prints "First
. Part" in it.
N $812C #PUSHS
. #UDGTABLE
. { =h Vera Cruz Title Card }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(title-card) }
. UDGTABLE#
. #POPS
W $812C,$02 Length of this record, less one (#N($08C6,$04,$04)). This is the
. only record in the list.
  $812E,$01 Screen third to start at (#N$00).
  $812F,$01 Number of thirds to draw (#N$03).
  $8130,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $8131 label=Graphics_TitleCard_Pixels
  $8131,$081B,$10 Compressed pixel data.
@ $894C label=Graphics_TitleCard_Attributes
  $894C,$00A4,$10 Compressed attribute data.
  $89F0,$03 Never read: the attributes are complete before these bytes.

u $89F3
S $89F3,$04

i $89F7
