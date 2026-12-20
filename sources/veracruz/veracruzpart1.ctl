; Copyright Infogrames 1985, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @start
> $4000 @org=$4000
> $4000 @rom
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#IF({asm})(#DEF(#VERACRUZ(addr)(link=Vera Cruz)$link))
> $4000 @expand=#IF({asm})(#DEF(#VERACRUZTWO(addr)(link=Vera Cruz: Part 2)$link))
> $4000 @expand=#IF({asm})(#DEF(#SIDNEY(addr)(link=The Sidney Affair)$link))
> $4000 @expand=#IF({asm})(#DEF(#SIDNEYTWO(addr)(link=The Sidney Affair: Part 2)$link))
> $4000 @set-handle-unsupported-macros=1

b $4000 Loading Screen
@ $4000 label=Loading
D $4000 The title card, with "First Part" printed over it by the loader.
N $4000 #UDGTABLE
. { =h Vera Cruz Loading Screen (Part 1) }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

i $5C00

b $5CCB BASIC Program
@ $5CCB label=BasicProgram
D $5CCB The game itself is written in BASIC. See the recovered listing on the
. #LINK(Basic)(BASIC listing) page. The notes below cover the lines which use
. the machine code.
  $5CCB,$0008 Line 10: LOAD "".
  $5CD3,$0019 Line 30: POKE 23659,0.
N $5CEC Lines 40-50 POKE three small routines into #R$FC00, which is empty when
. the program has just loaded.
  $5CEC,$002A Line 40: FOR i=64512 TO 64529: READ a: POKE i,a: NEXT i.
  $5D16,$00AD Line 50: DATA
. 243,33,0,192,17,0,64,1,0,27,237,176,251,201,243,201,251,201.
  $5DC3,$0020 Line 140: PAPER 8: INK 8: OVER 1.
N $5DE3 Line 160 draws the scene of the crime into the buffer at #R$C000. It
. POKEs #N$C0 into #R$807A and #N$D8 into #R$80C3, then calls #R$FC0E, #R$8000
. and #R$FC10, and puts both bytes back afterwards.
  $5DE3,$009D Line 160: POKE 32770,1: POKE 32891,192: POKE 32964,216: RANDOMIZE
. USR 64526: RANDOMIZE USR 32768: RANDOMIZE USR 64528: POKE 32891,64: POKE
. 32964,88.
  $5E80,$0034 Line 170: LET x=88: LET y=64: BORDER 0: LET b$=CHR$ 143.
  $5EB4,$002A Line 175: PAPER 8: INK 8: OVER 1: GO SUB 260.
  $5EDE,$001C Line 180: LET a$=INKEY$: IF a$="" THEN GO TO 180.
  $5EFA,$0017 Line 190: IF a$=" " THEN GO SUB 350.
  $5F11,$001D Line 200: IF a$=CHR$ 13 THEN GO SUB 620.
  $5F2E,$003B Line 210: IF a$=CHR$ 9 OR a$="8" THEN LET x=x+8: GO SUB 300: GO
. SUB 260.
  $5F69,$003B Line 220: IF a$=CHR$ 8 OR a$="5" THEN LET x=x-8: GO SUB 300: GO
. SUB 260.
  $5FA4,$003C Line 230: IF a$=CHR$ 10 OR a$="6" THEN LET y=y-8: GO SUB 300: GO
. SUB 260.
  $5FE0,$003C Line 240: IF a$=CHR$ 11 OR a$="7" THEN LET y=y+8: GO SUB 300: GO
. SUB 260.
  $601C,$000F Line 250: GO TO 180.
N $602B Line 260 copies the scene of the crime to the screen with #R$FC00, then
. draws the viewfinder over it.
  $602B,$0068 Line 260: RANDOMIZE USR 64512: PLOT x,y: PLOT x,y: DRAW 15,0: DRAW
. 0,15: DRAW -15,0: DRAW 0,-15: RETURN.
  $6093,$002A Line 270: LET z1=INT (z/10): LET z2=z-(10*z1).
N $60BD Line 274 draws picture "z1" into the buffer at #R$E000. It POKEs #N$E0
. into #R$807A and #N$F8 into #R$80C3, then calls #R$FC0E, #R$8000 and #R$FC10,
. and puts both bytes back afterwards.
  $60BD,$0098 Line 274: POKE 32770,z1: POKE 32891,224: POKE 32964,248: RANDOMIZE
. USR 64526: RANDOMIZE USR 32768: RANDOMIZE USR 64528: POKE 32891,64: POKE
. 32964,88.
N $6155 Line 280 shows frame "z2" of that picture with #R$FB00.
  $6155,$0022 Line 280: POKE 64258,z2: RANDOMIZE USR 64256.
  $6177,$003D Line 285: FOR i=2 TO 18: PRINT AT i,13; OVER 0; INK 2;b$: NEXT i.
  $61B4,$0006 Line 290: RETURN.
  $61BA,$001E Line 300: IF x<0 THEN LET x=x+8: RETURN.
  $61D8,$0022 Line 310: IF x>240 THEN LET x=x-8: RETURN.
  $61FA,$001E Line 320: IF y<8 THEN LET y=y+8: RETURN.
  $6218,$001E Line 330: IF y>160 THEN LET y=y-8.
  $6236,$0006 Line 340: RETURN.
  $623C,$0027 Line 350: IF x=176 AND y=96 THEN GO SUB 490.
  $6263,$0027 Line 360: IF x=104 AND y=32 THEN GO SUB 500.
  $628A,$0025 Line 370: IF x=8 AND y=56 THEN GO SUB 470.
  $62AF,$0028 Line 380: IF x=128 AND y=128 THEN GO SUB 510.
  $62D7,$0026 Line 390: IF x=128 AND y=8 THEN GO SUB 520.
  $62FD,$003D Line 400: IF x>=32 AND x<=48 AND y>=32 AND y<=40 THEN GO SUB 530.
  $633A,$0027 Line 410: IF x=232 AND y=64 THEN GO SUB 540.
  $6361,$0032 Line 420: IF x=240 AND y>=24 AND y<=32 THEN GO SUB 550.
  $6393,$0027 Line 430: IF x=216 AND y=56 THEN GO SUB 560.
  $63BA,$0034 Line 440: IF x>=208 AND x<=216 AND y=32 THEN GO SUB 570.
  $63EE,$0026 Line 450: IF x=40 AND y=24 THEN GO SUB 580.
  $6414,$0006 Line 460: RETURN.
  $641A,$0029 Line 470: LET z=52: GO SUB 270: LET bo=1: RETURN.
  $6443,$0029 Line 490: LET z=22: GO SUB 270: LET do=1: RETURN.
  $646C,$001D Line 500: LET z=23: GO SUB 270: RETURN.
  $6489,$0029 Line 510: LET z=31: GO SUB 270: LET do=1: RETURN.
  $64B2,$0029 Line 520: LET z=21: GO SUB 270: LET og=1: RETURN.
  $64DB,$001D Line 530: LET z=42: GO SUB 270: RETURN.
  $64F8,$0029 Line 540: LET z=33: GO SUB 270: LET ro=1: RETURN.
  $6521,$0029 Line 550: LET z=32: GO SUB 270: LET ro=1: RETURN.
  $654A,$001D Line 560: LET z=41: GO SUB 270: RETURN.
  $6567,$0029 Line 570: LET z=53: GO SUB 270: LET ec=1: RETURN.
  $6590,$001B Line 580: LET z=43: GO SUB 270.
  $65AB,$001C Line 590: LET a$=INKEY$: IF a$="" THEN GO TO 590.
  $65C7,$000E Line 600: IF a$<>" " THEN RETURN.
  $65D5,$001D Line 610: LET z=51: GO SUB 270: RETURN.
  $65F2,$0037 Line 620: PAPER 7: INK 2: BRIGHT 1: OVER 0: LET b$=CHR$ 143.
N $6629 Line 630 copies the scene of the crime to the screen with #R$FC00,
. before the closing message is printed over it.
  $6629,$0044 Line 630: RANDOMIZE USR 64512: PRINT AT 3,4;b$;: FOR i=0 TO 23:
. PRINT b$;: NEXT i.
  $666D,$003A Line 632: FOR i=4 TO 20: PRINT AT i,4;b$: PRINT AT i,28;b$: NEXT
. i.
  $66A7,$0037 Line 634: PRINT AT 21,4;b$;: FOR i=0 TO 23: PRINT b$;: NEXT i.
  $66DE,$000D Line 636: INK 2.
  $66EB,$0030 Line 640: PRINT AT 4,5;"You have just finished ".
  $671B,$0030 Line 650: PRINT AT 5,5;"taking your notes. I   ".
  $674B,$0030 Line 660: PRINT AT 6,5;"hope you have done a   ".
  $677B,$0030 Line 670: PRINT AT 7,5;"good job as the course ".
  $67AB,$0030 Line 680: PRINT AT 8,5;"of the investigation   ".
  $67DB,$0030 Line 690: PRINT AT 9,5;"depends on it ....     ".
  $680B,$0031 Line 700: PRINT AT 10,5;" _____________________ ".
  $683C,$0032 Line 705: PRINT AT 11,5;"                       ".
  $686E,$0032 Line 706: PRINT AT 12,5;"                       ".
  $68A0,$0032 Line 710: PRINT AT 13,5;"To leave this part of  ".
  $68D2,$0032 Line 720: PRINT AT 14,5;"the investigation,     ".
  $6904,$0032 Line 730: PRINT AT 15,5;"press 'ENTER'.         ".
  $6936,$0032 Line 735: PRINT AT 16,5;"                       ".
  $6968,$0032 Line 740: PRINT AT 17,5;"Otherwise, if you wish ".
  $699A,$0032 Line 750: PRINT AT 18,5;"to pursue your investi-".
  $69CC,$0032 Line 752: PRINT AT 19,5;"gations press 'R'.     ".
  $69FE,$0032 Line 755: PRINT AT 20,5;"                       ".
  $6A30,$0019 Line 757: POKE 23658,8.
  $6A49,$001C Line 760: LET a$=INKEY$: IF a$="" THEN GO TO 760.
  $6A65,$0016 Line 765: PAPER 7: INK 2.
  $6A7B,$001D Line 770: IF a$=CHR$ 13 THEN GO TO 800.
  $6A98,$0017 Line 780: IF a$="R" THEN GO TO 175.
  $6AAF,$000F Line 790: GO TO 760.
  $6ABE,$0041 Line 800: FOR i=4 TO 20: PRINT AT i,5;"                       ":
. NEXT i.
  $6AFF,$004D Line 810: PRINT AT 6,7;"POSITION  TAPE AT";AT 7,8;"START OF SIDE
. 2".
  $6B4C,$0077 Line 820: PRINT AT 11,8;"NOW PRESS 'ENTER'";AT 12,10;"AND START
. TAPE";AT 13,7;"TO LOAD SECOND PART".
  $6BC3,$0052 Line 830: PRINT AT 16,7;"GOOD LUCK WITH YOUR";AT
. 17,10;"INVESTIGATIONS!".
  $6C15,$0023 Line 840: LET A$=INKEY$: IF A$<>CHR$ 13 THEN GO TO 840.
  $6C38,$0021 Line 850: INK 7: PRINT AT 18,5;.
  $6C59,$000E Line 860: GO TO 10.

b $6C67 BASIC Variables
@ $6C67 label=BasicVariables
D $6C67 The program has no variables in this snapshot, only the end marker.
  $6C67,$01 End marker.

b $6C68 Edit Line
@ $6C68 label=EditLine
D $6C68 The current BASIC edit line, from #SKOOLKID$5C59(E_LINE) up to
. #SKOOLKID$5C61(WORKSP).
  $6C68,$05

b $6C6D Workspace
@ $6C6D label=Workspace
D $6C6D Bytes from #SKOOLKID$5C61(WORKSP) to #SKOOLKID$5C63(STKBOT).
  $6C6D,$0022,$10

u $6C8F Unused
D $6C8F Free memory between #SKOOLKID$5C65(STKEND) and the machine stack. The
. non-zero bytes near the top are left over from earlier stack use.
B $6C8F,$0001,$10
S $6C90,$133E
B $7FCE,$002A,$10

b $7FF8 Machine Stack
@ $7FF8 label=MachineStack
D $7FF8 The machine stack and the GO SUB stack, from the stack pointer up to
. #SKOOLKID$5CB2(RAMTOP).
  $7FF8,$08,$02

c $8000 Draw Picture
@ $8000 label=DrawPicture
D $8000 Used by the BASIC program. Draws picture number *#R$8002 from the
. picture list that starts at #R$812C. The picture goes to the screen, or to a
. buffer when BASIC has POKEd the high bytes used by the instructions at
. #R$807A (pixels) and #R$80C3 (attributes).
E $8000 View the equivalent code in;
. #LIST
. { #SIDNEY$8000 }
. { #SIDNEYTWO$C350 }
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
. { #SIDNEYTWO$C352 }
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
. { #SIDNEYTWO$C356 }
. { #VERACRUZTWO$C356 }
. LIST#
N $8006 Find out where this code is in memory. The call leaves its return
. address (#R$8009) just below the stack pointer. An interrupt at this point
. would overwrite it, so BASIC calls #R$FC0E first and #R$FC10 afterwards.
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
  $807A,$02 Add the high byte of the start of the screen (#N$40). BASIC POKEs
. this byte to draw into a buffer instead.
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
  $80C3,$02 #REGa=#N($58), the high byte of the start of the attribute file.
. BASIC POKEs this byte to draw into a buffer instead.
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

b $812C Graphics: The Scene Of The Crime
@ $812C label=Graphics_SceneOfTheCrime
D $812C The Forest Residence, where the victim lies on the floor; drawn into
. #R$C000 by line 160. The name comes from the instructions ("1. The Forest
. Residence: The scene of the Crime.").
N $812C #PUSHS #POKES$8002,$01
. #UDGTABLE
. { =h The Scene Of The Crime }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(scene-of-the-crime) }
. UDGTABLE#
. #POPS
W $812C,$02 Length of this record, less one (#N($0F3D,$04,$04)); the next
. record starts at #R$906A.
  $812E,$01 Screen third to start at (#N$00).
  $812F,$01 Number of thirds to draw (#N$03).
  $8130,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $8131 label=Graphics_SceneOfTheCrime_Pixels
  $8131,$0EF8,$10 Compressed pixel data.
@ $9029 label=Graphics_SceneOfTheCrime_Attributes
  $9029,$003E,$10 Compressed attribute data.
  $9067,$03 Never read: the attributes are complete before these bytes.

b $906A Graphics: Left Hand, Automatic Pistol, Left Arm
@ $906A label=Graphics_LeftHandPistolLeftArm
D $906A Three photographs, named by their own captions: "LEFT HAND" (frame
. #N$01), "Automatic Pistol" (frame #N$02) and "LEFT ARM" (frame #N$03).
N $906A #PUSHS #POKES$8002,$02
. #UDGTABLE
. { =h Left Hand, Automatic Pistol, Left Arm }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(left-hand-pistol-left-arm) }
. UDGTABLE#
. #POPS
W $906A,$02 Length of this record, less one (#N($0715,$04,$04)); the next
. record starts at #R$9780.
  $906C,$01 Screen third to start at (#N$00).
  $906D,$01 Number of thirds to draw (#N$03).
  $906E,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $906F label=Graphics_LeftHandPistolLeftArm_Pixels
  $906F,$0628,$10 Compressed pixel data.
@ $9697 label=Graphics_LeftHandPistolLeftArm_Attributes
  $9697,$00E6,$10 Compressed attribute data.
  $977D,$03 Never read: the attributes are complete before these bytes.

b $9780 Graphics: Cartridge, Ashtray, Rothmans
@ $9780 label=Graphics_CartridgeAshtrayRothmans
D $9780 Three photographs: "CARTRIDGE" (frame #N$01) and "Ashtray with two
. stubs" (frame #N$02) are their own captions; frame #N$03 has no caption and
. shows a packet printed "Rothmans King Size".
N $9780 #PUSHS #POKES$8002,$03
. #UDGTABLE
. { =h Cartridge, Ashtray, Rothmans }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(cartridge-ashtray-rothmans) }
. UDGTABLE#
. #POPS
W $9780,$02 Length of this record, less one (#N($07FC,$04,$04)); the next
. record starts at #R$9F7D.
  $9782,$01 Screen third to start at (#N$00).
  $9783,$01 Number of thirds to draw (#N$03).
  $9784,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $9785 label=Graphics_CartridgeAshtrayRothmans_Pixels
  $9785,$06D8,$10 Compressed pixel data.
@ $9E5D label=Graphics_CartridgeAshtrayRothmans_Attributes
  $9E5D,$011D,$10 Compressed attribute data.
  $9F7A,$03 Never read: the attributes are complete before these bytes.

b $9F7D Graphics: Bar Le Sympa, Handbag, Diary
@ $9F7D label=Graphics_BarLeSympaHandbagDiary
D $9F7D Three photographs: frame #N$01 has no caption and shows a book of
. matches printed "BAR LE Sympa"; "HANDBAG" (frame #N$02) and "Diary" (frame
. #N$03) are their own captions.
N $9F7D #PUSHS #POKES$8002,$04
. #UDGTABLE
. { =h Bar Le Sympa, Handbag, Diary }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(bar-le-sympa-handbag-diary) }
. UDGTABLE#
. #POPS
W $9F7D,$02 Length of this record, less one (#N($0624,$04,$04)); the next
. record starts at #R$A5A2.
  $9F7F,$01 Screen third to start at (#N$00).
  $9F80,$01 Number of thirds to draw (#N$03).
  $9F81,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $9F82 label=Graphics_BarLeSympaHandbagDiary_Pixels
  $9F82,$0508,$10 Compressed pixel data.
@ $A48A label=Graphics_BarLeSympaHandbagDiary_Attributes
  $A48A,$0115,$10 Compressed attribute data.
  $A59F,$03 Never read: the attributes are complete before these bytes.

b $A5A2 Graphics: Diary Page, Button, Goodbye Note
@ $A5A2 label=Graphics_DiaryPageButtonGoodbyeNote
D $A5A2 Three photographs. Frame #N$01 is the inside of the diary (line 610
. shows it when SPACE is pressed after the diary in line 580); "Button" (frame
. #N$02) is its own caption; frame #N$03 has no caption and shows a note reading
. "Goodbye! I must end it all", signed "Vera".
N $A5A2 #PUSHS #POKES$8002,$05
. #UDGTABLE
. { =h Diary Page, Button, Goodbye Note }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(diary-page-button-goodbye-note) }
. UDGTABLE#
. #POPS
W $A5A2,$02 Length of this record, less one (#N($05EB,$04,$04)). This is the
. last record in the list.
  $A5A4,$01 Screen third to start at (#N$00).
  $A5A5,$01 Number of thirds to draw (#N$03).
  $A5A6,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $A5A7 label=Graphics_DiaryPageButtonGoodbyeNote_Pixels
  $A5A7,$0508,$10 Compressed pixel data.
@ $AAAF label=Graphics_DiaryPageButtonGoodbyeNote_Attributes
  $AAAF,$00DC,$10 Compressed attribute data.
  $AB8B,$03 Never read: the attributes are complete before these bytes.

u $AB8E Unused
S $AB8E,$1472

b $C000 Screen Buffer
@ $C000 label=ScreenBuffer
D $C000 Line 160 draws the scene of the crime here; #R$FC00 copies it to the
. screen.
S $C000,$1800 Pixels.
S $D800,$0300 Attributes.

u $DB00 Unused
S $DB00,$0500

b $E000 Picture Buffer
@ $E000 label=PictureBuffer
D $E000 BASIC draws a picture sheet here; #R$FB00 copies single frames from it
. to the screen.
S $E000,$1800 Pixels.
@ $F800 label=PictureBuffer_Attributes
S $F800,$0300 Attributes.

c $FB00 Display Frame
@ $FB00 label=DisplayFrame
D $FB00 Copies one frame of the picture held in the buffer at #R$E000 to the
. screen: first the pixel rows, then the attributes from #R$F800. Called
. by BASIC with the frame number POKEd into #R$FB02.
E $FB00 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FB00 }
. LIST#
N $FB00 The values in the snapshot describe rows of #N$03 frames of #N$0A by
. #N$11 characters, copied to column #N($03), row #N$02.
  $FB00,$02 Jump to #R$FB0C.

g $FB02 Display Frame Parameters
@ $FB02 label=DisplayFrame_Number
D $FB02 Parameters for #R$FB00.
E $FB02 View the equivalent code in;
. #LIST
. { #SIDNEY$FB00 }
. { #VERACRUZTWO$FB02 }
. LIST#
B $FB02,$01 Frame number (counting from #N$01).
@ $FB03 label=DisplayFrame_PerRow
B $FB03,$01 Frames in each row of the picture.
@ $FB04 label=DisplayFrame_Width
B $FB04,$01 Width of a frame, in characters.
@ $FB05 label=DisplayFrame_Height
B $FB05,$01 Height of a frame, in characters.
@ $FB06 label=DisplayFrame_Column
B $FB06,$01 Screen column to copy the frame to.
@ $FB07 label=DisplayFrame_Row
B $FB07,$01 Screen row to copy the frame to.
@ $FB08 label=DisplayFrame_ScreenOffset
W $FB08,$02 Screen offset (work space).
@ $FB0A label=DisplayFrame_BufferOffset
W $FB0A,$02 Buffer offset (work space).

c $FB0C Display Frame: Copy
@ $FB0C label=DisplayFrame_Copy
D $FB0C Continues from #R$FB00.
E $FB0C View the equivalent code in;
. #LIST
. { #SIDNEY$FB09 }
. { #VERACRUZTWO$FB0C }
. LIST#
N $FB0C Work out which row and column of the picture the frame is in.
  $FB0C,$04 #REGb=the number of frames in each row from *#R$FB03.
  $FB10,$02 #REGc=#N$01 (the first row of frames).
  $FB12,$04 #REGa=the frame number from *#R$FB02, less one so that it counts
. from zero.
N $FB16 Take off a whole row of frames at a time until what is left falls inside
. a row.
@ $FB16 label=DisplayFrame_FindRow
  $FB16,$03 Jump to #R$FB1D if the frame is in this row.
  $FB19,$01 Else subtract a whole row of frames.
  $FB1A,$01 Move down to the next row of frames.
  $FB1B,$02 Jump to #R$FB16.
N $FB1D Multiply the column by the width of a frame, to find how many characters
. across the picture the frame is.
@ $FB1D label=DisplayFrame_FindColumn
  $FB1D,$02 #REGb=the column of the frame (counting from #N$01).
  $FB1F,$03 Point #REGhl at #R$FB04.
  $FB22,$01 Start from the left-hand edge of the picture (#REGa=#N$00).
  $FB23,$03 Jump to #R$FB29 if the frame is in the first column.
@ $FB26 label=DisplayFrame_ColumnLoop
  $FB26,$01 Add the width of a frame.
  $FB27,$02 Decrease the column counter by one and loop back to #R$FB26 until it
. is zero.
N $FB29 Multiply the row by the height of a frame, to find how many characters
. down the picture the frame is.
@ $FB29 label=DisplayFrame_FindCharacterRow
  $FB29,$01 #REGb=the row of the frame (counting from #N$01).
  $FB2A,$01 #REGc=the character column of the frame in the picture.
  $FB2B,$03 Point #REGhl at #R$FB05.
  $FB2E,$01 Start from the top of the picture (#REGa=#N$00).
  $FB2F,$03 Jump to #R$FB35 if the frame is in the first row.
@ $FB32 label=DisplayFrame_RowLoop
  $FB32,$01 Add the height of a frame.
  $FB33,$02 Decrease the row counter by one and loop back to #R$FB32 until it is
. zero.
N $FB35 Find the address of the frame in the buffer, and the address to copy it
. to on the screen.
@ $FB35 label=DisplayFrame_FindAddresses
  $FB35,$01 #REGl=the character row of the frame in the picture.
  $FB36,$03 Call #R$FBC3.
  $FB39,$03 Write the offset to *#R$FB0A, for the attributes.
  $FB3C,$06 Multiply the high byte by #N$08 to turn the offset into a pixel
. offset, as each third is #N$08 pages long.
  $FB42,$04 Add the start of the buffer at #R$E000.
  $FB46,$01 #REGde=the address of the frame in the buffer.
  $FB47,$04 #REGl=the screen row from *#R$FB07.
  $FB4B,$04 #REGc=the screen column from *#R$FB06.
  $FB4F,$03 Call #R$FBC3.
  $FB52,$03 Write the offset to *#R$FB08, for the attributes.
  $FB55,$06 Multiply the high byte by #N$08 to turn the offset into a pixel
. offset.
  $FB5B,$04 Add #N$4000 (screen buffer).
  $FB5F,$01 Swap the addresses, so #REGhl points to the buffer and #REGde points
. to the screen.
  $FB60,$04 #REGb=the height of the frame from *#R$FB05.
  $FB64,$01 Disable interrupts, as #REGiy is used for counting and the ROM needs
. it to point at the system variables.
N $FB65 Copy the pixels, one character row at a time.
@ $FB65 label=DisplayFrame_CharacterRowLoop
  $FB65,$01 Stash the character row counter on the stack.
  $FB66,$02 #REGb=#N($00), so that #REGbc only holds the width.
  $FB68,$03 #REGiyl=#N$08 (pixel lines in a character row).
@ $FB6B label=DisplayFrame_LineLoop
  $FB6B,$04 #REGc=the width of the frame from *#R$FB04.
  $FB6F,$03 Keep the low bytes of both addresses in #REGa and #REGiyh.
  $FB72,$02 Copy one pixel line of the frame to the screen.
  $FB74,$03 Restore the low bytes of both addresses.
  $FB77,$02 Move both addresses down one pixel line.
  $FB79,$04 Decrease the pixel line counter by one and loop back to #R$FB6B
. until all #N$08 pixel lines are done.
  $FB7D,$04 Move the screen address down to the next character row.
  $FB81,$02 Jump to #R$FB87 if this is in the next third of the screen.
  $FB83,$04 Else move back up to the top pixel line (subtract #N$08 from #REGd).
@ $FB87 label=DisplayFrame_NextBufferRow
  $FB87,$04 Move the buffer address down to the next character row.
  $FB8B,$02 Jump to #R$FB91 if this is in the next third of the buffer.
  $FB8D,$04 Else move back up to the top pixel line (subtract #N$08 from #REGh).
@ $FB91 label=DisplayFrame_NextCharacterRow
  $FB91,$01 Restore the character row counter from the stack.
  $FB92,$02 Decrease the character row counter by one and loop back to #R$FB65
. until the whole frame is done.
N $FB94 Copy the attributes.
@ $FB94 label=DisplayFrame_Attributes
  $FB94,$03 #REGhl=the buffer offset from *#R$FB0A.
  $FB97,$04 Add the start of the buffer attributes at #R$F800.
  $FB9B,$01 Move the buffer address into #REGde for now.
  $FB9C,$03 #REGhl=the screen offset from *#R$FB08.
  $FB9F,$04 Add #N$5800 (attribute buffer).
  $FBA3,$01 Swap the addresses, so #REGhl points to the buffer and #REGde points
. to the screen.
  $FBA4,$05 #REGiyl=the height of the frame from *#R$FB05.
  $FBA9,$02 #REGb=#N($00), so that #REGbc only holds the width.
@ $FBAB label=DisplayFrame_AttributesLoop
  $FBAB,$04 #REGc=the width of the frame from *#R$FB04.
  $FBAF,$03 Keep the low bytes of both addresses in #REGa and #REGiyh.
  $FBB2,$02 Copy one row of attributes to the screen.
  $FBB4,$03 Restore the low bytes of both addresses.
  $FBB7,$02 #REGbc=the number of attributes in a row of the screen.
  $FBB9,$01 Move the buffer address down to the next row.
  $FBBA,$03 Move the screen address down to the next row.
  $FBBD,$04 Decrease the row counter by one and loop back to #R$FBAB until the
. whole frame is done.
  $FBC1,$01 Enable interrupts.
  $FBC2,$01 Return.

c $FBC3 Display Frame: Calculate Offset
@ $FBC3 label=DisplayFrame_CalculateOffset
D $FBC3 Returns #REGhl = #REGl * #N$20 + #REGc.
R $FBC3 C Column
R $FBC3 L Row
R $FBC3 O:HL Offset
E $FBC3 View the equivalent code in;
. #LIST
. { #SIDNEY$FBB9 }
. { #VERACRUZTWO$FBC3 }
. LIST#
  $FBC3,$02 #REGh=#N($00), so #REGhl=the row.
  $FBC5,$01 #REGb=#N($00), so #REGbc=the column.
  $FBC6,$05 Multiply the row by #N($20), the number of characters in a row.
  $FBCB,$01 Add the column.
  $FBCC,$01 Return.

u $FBCD Unused
S $FBCD,$0033

b $FC00 Copy Screen Buffer
@ $FC00 label=CopyScreenBuffer
D $FC00 Zero in the snapshot. Lines 40-50 POKE three small routines here.
N $FC00 Disable interrupts, copy #N($1B00,$04,$04) bytes from #R$C000 to the
. screen, enable interrupts and return.
S $FC00,$0E
N $FC0E Disable interrupts and return.
@ $FC0E label=DisableInterrupts
S $FC0E,$02
N $FC10 Enable interrupts and return.
@ $FC10 label=EnableInterrupts
S $FC10,$02

u $FC12 Unused
D $FC12 The non-zero bytes at the end are left over from the stack used while
. the game was loading.
S $FC12,$0306
B $FF18,$0040,$10

i $FF58
