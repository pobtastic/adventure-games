; Copyright Infogrames 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @start
> $4000 @org=$4000
> $4000 @rom
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#IF({asm})(#DEF(#SIDNEY(addr)(link=The Sidney Affair)$link))
> $4000 @expand=#IF({asm})(#DEF(#SIDNEYTWO(addr)(link=The Sidney Affair: Part 2)$link))
> $4000 @expand=#IF({asm})(#DEF(#VERACRUZ(addr)(link=Vera Cruz)$link))
> $4000 @expand=#IF({asm})(#DEF(#VERACRUZTWO(addr)(link=Vera Cruz: Part 2)$link))
> $4000 @set-handle-unsupported-macros=1

b $4000 Loading Screen
@ $4000 label=Loading
D $4000 The title card, drawn by the loader.
N $4000 #UDGTABLE
. { =h The Sidney Affair Loading Screen }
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
. the machine code, and the ones which make a sound.
  $5CCB,$0023 Line 5: LET t=PEEK 65409: POKE 23659,t.
  $5CEE,$000E Line 10: GO TO 30.
  $5CFC,$000A Line 15: RANDOMIZE USR ion.
  $5D06,$0030 Line 16: POKE 23658,8: LET a$=INKEY$: IF a$="" THEN GO TO 16.
  $5D36,$000C Line 17: RANDOMIZE USR iof: RETURN.
N $5D42 Lines 18-19 load the code for part 2, from Microdrive if *#R$FF81 is not
. zero or from tape if it is.
  $5D42,$003D Line 18: IF PEEK 65409<>0 THEN LOAD *"m";1;"SIDSCR2"CODE : GO TO
. 21.
  $5D7F,$0009 Line 19: LOAD ""CODE.
  $5D88,$0045 Line 21: POKE 23659,2: CLEAR 49999: LET t=PEEK 65409: POKE
. 23659,t.
  $5DCD,$001F Line 22: GO SUB 45: LET lib=50000.
N $5DEC Lines 22-24 draw the title picture for part 2 and print the title over
. it. The code for part 2 is already loaded, so this uses #SIDNEYTWO$C350.
  $5DEC,$0070 Line 23: INK 7: PAPER 7: BORDER 7: BRIGHT 0: POKE 23624,BIN
. 00111000: GO SUB 47: POKE lib+2,2: RANDOMIZE USR iof: RANDOMIZE USR lib.
  $5E5C,$0050 Line 24: PRINT AT 5,19; INK 0;"THE SIDNEY";AT 7,21;"AFFAIR".
  $5EAC,$0016 Line 25: INK 0: PAPER 0.
N $5EC2 Lines 27-28 load the BASIC program for part 2.
  $5EC2,$002F Line 27: IF PEEK 65409<>0 THEN LOAD *"m";1;"sid2".
  $5EF1,$001D Line 28: PRINT AT 21,0;: LOAD ""CODE.
  $5F0E,$0006 Line 29: RETURN.
  $5F14,$006C Line 30: LET s$="": LET zz=0: LET att=0: LET clef=0: PAPER 0: INK
. 0: BORDER 0: POKE 23624,0: GO SUB 47.
  $5F80,$0051 Line 40: LET adpho=65400: LET adem=adpho+1: LET adme=adem+1: LET
. addo=adme+1.
  $5FD1,$0018 Line 42: GO SUB 45: GO TO 50.
N $5FE9 Line 45 sets the names which the rest of the program uses for the
. machine code:
. #LIST
. { "ins": #R$FB09 }
. { "noi": #R$FBC7 }
. { "scr": #R$FBFE }
. { "prn": #R$FC86 }
. { "iof": #R$FF53 }
. { "ion": #R$FF55 }
. { "ref": #R$FF57 }
. { "lib": #R$8000 }
. LIST#
  $5FE9,$008E Line 45: LET ins=64265: LET noi=64455: LET scr=64510: LET
. prn=64646: LET iof=65363: LET ion=65365: LET ref=65367: LET lib=32768: RETURN.
  $6077,$003C Line 47: POKE 23659,2: CLS : LET t=PEEK 65409: POKE 23659,t:
. RETURN.
  $60B3,$001A Line 50: GO SUB 700: GO SUB 800.
N $60CD Line 60 sets the frame layout for the evidence photographs, from #R$FB03
. to #R$FB08.
  $60CD,$009C Line 60: POKE ins-8,224: POKE ins-6,2: POKE ins-5,16: POKE
. ins-4,8: POKE ins-3,1: POKE ins-2,15: POKE ins-1,16.
N $6169 Line 70 plays a police siren after the victim is shot.
N $6169 #HTML(#AUDIO0(siren.wav)(#INCLUDE(Siren)))
  $6169,$0052 Line 70: FOR n=1 TO 4: BEEP .35,26: BEEP .35,10: NEXT n: RANDOMIZE
. USR iof: GO TO 90.
  $61BB,$003B Line 80: LET z1=INT (z/10): LET z2=z-(10*z1): IF z1=zz THEN GO TO
. 86.
N $61F6 Line 84 draws picture "z1" into the buffer at #R$E000. It POKEs #N$E0
. into #R$807A and #N$F8 into #R$80C3, then calls #R$FF53 and #R$8000, and puts
. both bytes back afterwards.
  $61F6,$0089 Line 84: LET zz=z1: POKE lib+2,z1: POKE lib+123,224: POKE
. lib+196,248: RANDOMIZE USR iof: RANDOMIZE USR lib: POKE lib+123,64: POKE
. lib+196,88.
N $627F Line 86 shows frame "z2" of that picture with #R$FB09.
  $627F,$001C Line 86: POKE ins-7,z2: RANDOMIZE USR ins: RETURN.
  $629B,$006C Line 90: BORDER 2: PAPER 2: INK 0: BRIGHT 0: GO SUB 47: BRIGHT 1:
. LET fene=0: LET aa=3: LET x=13: LET y=6.
  $6307,$001F Line 100: PAPER 8: INK 8: OVER 1.
N $6326 Line 105 draws the scene into the buffer at #R$C000. "aa" is #N$03 for
. the scene of the crime and #N$04 for the room.
  $6326,$008D Line 105: POKE 32770,aa: POKE 32891,192: POKE 32964,216: RANDOMIZE
. USR iof: RANDOMIZE USR 32768: POKE 32891,64: POKE 32964,88: GO SUB 200.
  $63B3,$000E Line 110: GO SUB 15.
  $63C1,$0062 Line 120: IF (a$=CHR$ 9 OR a$="8") AND ((y<11 AND x<23) OR x<20)
. THEN LET x=x+1: GO SUB 200: GO TO 110.
  $6423,$0047 Line 130: IF (a$=CHR$ 8 OR a$="5") AND x>2 THEN LET x=x-1: GO SUB
. 200: GO TO 110.
  $646A,$0048 Line 140: IF (a$=CHR$ 11 OR a$="7") AND y>1 THEN LET y=y-1: GO SUB
. 200: GO TO 110.
  $64B2,$0063 Line 150: IF (a$=CHR$ 10 OR a$="6") AND ((x<21 AND y<12) OR y<10)
. THEN LET y=y+1: GO SUB 200: GO TO 110.
  $6515,$0017 Line 160: IF a$=" " THEN GO TO 320.
  $652C,$001D Line 170: IF a$<>CHR$ 13 THEN GO TO 110.
  $6549,$001E Line 172: IF fene=1 THEN GO TO 900.
  $6567,$0063 Line 174: LET fene=1: BORDER 6: PAPER 6: BRIGHT 0: GO SUB 47:
. BRIGHT 1: LET aa=4: LET x=19: LET y=6.
  $65CA,$000F Line 180: GO TO 100.
  $65D9,$0008 Line 190: CLS : STOP.
N $65E1 Line 200 copies the scene to the screen with #R$FF57, then draws the
. cursor over it.
  $65E1,$0025 Line 200: RANDOMIZE USR ref: PRINT AT y,x;e$;AT y+1,x;f$: RETURN.
  $6606,$002E Line 210: READ a$: LET a=LEN a$: LET a1=a-16*(INT (a/16)).
  $6634,$0025 Line 220: FOR t=0 TO INT (a/16)-1.
  $6659,$0033 Line 230: LET s$=a$(16*t+1 TO 16*t+16).
N $668C Lines 240 and 270 print "s$" in the 64-column font with #R$FC86.
  $668C,$0021 Line 240: PRINT AT 13+t,24;: RANDOMIZE USR prn.
  $66AD,$001E Line 250: NEXT t: IF a1=0 THEN GO TO 310.
  $66CB,$0020 Line 260: LET s$=a$(16*t+1 TO ).
  $66EB,$0021 Line 270: PRINT AT 13+t,24;: RANDOMIZE USR prn.
  $670C,$0006 Line 310: RETURN.
  $6712,$001D Line 320: IF fene=1 THEN GO TO 360.
  $672F,$0025 Line 325: IF x=18 AND y=9 THEN GO TO 400.
  $6754,$0025 Line 330: IF x=20 AND y=7 THEN GO TO 410.
  $6779,$0025 Line 340: IF x=15 AND y=1 THEN GO TO 420.
  $679E,$0030 Line 350: IF x>=10 AND x<=11 AND y=9 THEN GO TO 430.
  $67CE,$000F Line 355: GO TO 110.
  $67DD,$0024 Line 360: IF x=4 AND y=6 THEN GO TO 470.
  $6801,$0025 Line 370: IF x=14 AND y=9 THEN GO TO 480.
  $6826,$0026 Line 380: IF x=10 AND y=12 THEN GO TO 490.
  $684C,$000F Line 390: GO TO 110.
  $685B,$0049 Line 400: LET z=52: GO SUB 80: LET clef=1: RESTORE 510: GO SUB
. 210: GO TO 110.
  $68A4,$003B Line 410: LET z=55: GO SUB 80: RESTORE 520: GO SUB 210: GO TO 110.
  $68DF,$003B Line 420: LET z=56: GO SUB 80: RESTORE 530: GO SUB 210: GO TO 110.
  $691A,$0062 Line 430: IF att=0 OR clef=0 THEN LET z=51: GO SUB 80: RESTORE
. 540: LET att=1: GO SUB 210: GO TO 110.
  $697C,$003B Line 440: GO SUB 200: LET z=53: GO SUB 80: RESTORE 550: GO SUB
. 210.
  $69B7,$000E Line 450: GO SUB 15.
  $69C5,$0017 Line 455: IF a$<>" " THEN GO TO 120.
N $69DC Lines 460-490 record the evidence which part 2 needs to know about, from
. #R$FF78 to #R$FF7B.
  $69DC,$0055 Line 460: GO SUB 200: LET z=54: GO SUB 80: RESTORE 560: GO SUB
. 210: POKE adpho,1: GO TO 110.
  $6A31,$0049 Line 470: LET z=61: GO SUB 80: RESTORE 570: GO SUB 210: POKE
. adem,1: GO TO 110.
  $6A7A,$0049 Line 480: LET z=62: GO SUB 80: RESTORE 580: GO SUB 210: POKE
. adme,1: GO TO 110.
  $6AC3,$0049 Line 490: LET z=63: GO SUB 80: RESTORE 590: GO SUB 210: POKE
. addo,1: GO TO 110.
  $6B0C,$0024 Line 510: DATA "A key with the  initials SJ.".
  $6B30,$0091 Line 520: DATA "Wallet with     driving licence,ID and
. Visa     cards of James  Sidney, married with 2 children and living at 5 St
. James Square,Clermont.".
  $6BC1,$002D Line 530: DATA "A bullet hole   in the house    wall.".
  $6BEE,$0028 Line 540: DATA "A locked brief- case, marked SJ.".
  $6C16,$0094 Line 550: DATA "Contents include a diary
. with   entries:        Maitre Decol,   Jade Place,     Clermont               
.         J.Renard,       (7) 803 1846".
  $6CAA,$0057 Line 560: DATA "Black and white photograph,     impossible
. to   identify the    kissing couple.".
  $6D01,$0026 Line 570: DATA "A fingerprint   on the window.".
  $6D27,$0046 Line 580: DATA "Cigarette butt, marked CAMEL,   stubbed out
. in  the plant-pot.".
  $6D6D,$0040 Line 590: DATA "Spent cartridge, 7x64, still    smelling
. of     cordite.".
N $6DAD Lines 700-720 define the six UDGs which make up the cursor.
  $6DAD,$0024 Line 700: RESTORE 790: FOR i=79 TO 84.
  $6DD1,$0028 Line 710: FOR j=0 TO 7: READ a: POKE (USR CHR$ i)+j,a: NEXT j.
  $6DF9,$0007 Line 720: NEXT i.
  $6E00,$0029 Line 730: LET e$=CHR$ 158+CHR$ 159+CHR$ 160.
  $6E29,$0029 Line 735: LET f$=CHR$ 161+CHR$ 162+CHR$ 163.
  $6E52,$0006 Line 740: RETURN.
  $6E58,$004E Line 790: DATA 3,15,28,48,96,97,192,192.
  $6EA6,$004E Line 791: DATA 224,248,28,6,3,131,65,33.
  $6EF4,$0049 Line 792: DATA 0,0,0,0,0,0,128,255.
  $6F3D,$0050 Line 793: DATA 192,192,224,96,112,60,15,3.
  $6F8D,$004A Line 794: DATA 1,1,3,3,7,30,248,224.
  $6FD7,$004B Line 795: DATA 255,255,128,0,0,0,0,0.
  $7022,$0006 Line 800: REM.
N $7028 Line 810 draws the crosshair straight to the screen with #R$8000.
  $7028,$002D Line 810: POKE 32770,1: RANDOMIZE USR iof: RANDOMIZE USR 32768.
N $7055 Line 820 sets the frame layout for the face animation, from #R$FB03 to
. #R$FB08.
  $7055,$0084 Line 820: POKE ins-6,4: POKE ins-5,8: POKE ins-4,10: POKE
. ins-3,22: POKE ins-2,3: POKE ins-1,7.
  $70D9,$001A Line 830: LET z=21: GO SUB 80.
  $70F3,$001C Line 840: FOR i=1 TO 200: NEXT i.
N $710F Line 845 makes the sound of a gunshot, using a beep and #R$FBC7.
N $710F #HTML(#AUDIO0(gunshot.wav)(#INCLUDE(Gunshot)))
  $710F,$001E Line 845: BEEP .01,20: RANDOMIZE USR noi.
  $712D,$003D Line 850: FOR z=22 TO 28: GO SUB 80: FOR i=1 TO 15: NEXT i: NEXT
. z.
  $716A,$001C Line 860: FOR i=1 TO 100: NEXT i.
  $7186,$0006 Line 880: RETURN.
  $718C,$0037 Line 900: PAPER 7: INK 2: BRIGHT 1: OVER 0: LET b$=CHR$ 143.
  $71C3,$003C Line 905: RANDOMIZE USR ref: PRINT AT 3,4;b$;: FOR t=0 TO 23:
. PRINT b$;: NEXT t.
  $71FF,$003A Line 910: FOR t=4 TO 20: PRINT AT t,4;b$: PRINT AT t,28;b$: NEXT
. t.
  $7239,$0037 Line 915: PRINT AT 21,4;b$;: FOR t=0 TO 23: PRINT b$;: NEXT t.
  $7270,$000D Line 920: INK 2.
  $727D,$0030 Line 930: PRINT AT 4,5;" All evidence must be  ".
  $72AD,$0030 Line 935: PRINT AT 5,5;" examined every time   ".
  $72DD,$0030 Line 940: PRINT AT 6,5;" before you leave the  ".
  $730D,$0030 Line 945: PRINT AT 7,5;" scene of the crime.   ".
  $733D,$0030 Line 950: PRINT AT 8,5;" The course of the     ".
  $736D,$0030 Line 955: PRINT AT 9,5;" investigation depends ".
  $739D,$0031 Line 960: PRINT AT 10,5;" on your care....      ".
  $73CE,$0031 Line 962: PRINT AT 11,5;" _____________________ ".
  $73FF,$0031 Line 964: PRINT AT 12,5;"                       ".
  $7430,$0031 Line 965: PRINT AT 13,5;" To leave this part of ".
  $7461,$0031 Line 970: PRINT AT 14,5;" the investigation,    ".
  $7492,$0031 Line 975: PRINT AT 15,5;"    press  'ENTER'.    ".
  $74C3,$0031 Line 977: PRINT AT 16,5;"                       ".
  $74F4,$0031 Line 980: PRINT AT 17,5;" Otherwise, if you wish".
  $7525,$0031 Line 985: PRINT AT 18,5;" to review the scenes  ".
  $7556,$0031 Line 990: PRINT AT 19,5;" of crime, press 'R'.  ".
  $7587,$0031 Line 995: PRINT AT 20,5;"                       ".
  $75B8,$000E Line 1000: GO SUB 15.
  $75C6,$0016 Line 1010: PAPER 7: INK 2.
  $75DC,$001E Line 1020: IF a$=CHR$ 13 THEN GO TO 1050.
  $75FA,$0016 Line 1030: IF a$="R" THEN GO TO 90.
  $7610,$0010 Line 1040: GO TO 1000.
  $7620,$0041 Line 1050: FOR t=4 TO 20: PRINT AT t,5;"                       ":
. NEXT t.
  $7661,$004D Line 1060: PRINT AT 6,7;"POSITION  TAPE AT";AT 7,8;"START OF SIDE
. 2".
  $76AE,$0077 Line 1070: PRINT AT 11,8;"NOW PRESS ANY KEY";AT 12,10;"AND START
. TAPE";AT 13,7;"TO LOAD SECOND PART".
  $7725,$0052 Line 1080: PRINT AT 16,7;"GOOD LUCK WITH YOUR";AT
. 17,10;"INVESTIGATIONS!".
  $7777,$000E Line 1090: GO SUB 15.
  $7785,$0038 Line 1100: FOR t=1 TO 80: NEXT t: INK 7: PRINT AT 18,5;.
  $77BD,$0014 Line 1110: RANDOMIZE USR ion: GO TO 18.
N $77D1 Lines 4000-4060 were used to save the game. Line 4030 saves the system
. variables along with the BASIC program, so once this has loaded BASIC carries
. on from line 4040. This calls #R$FF64, and then line 4060 starts the game.
  $77D1,$002E Line 4000: LET st=256*PEEK 23654 + PEEK 23653.
  $77FF,$0021 Line 4010: SAVE " "CODE 32768,11500.
  $7820,$0020 Line 4020: SAVE " "CODE 64256,1154.
  $7840,$0024 Line 4030: SAVE " "CODE 23552,st-23500.
  $7864,$0012 Line 4040: RANDOMIZE USR 65380.
  $7876,$000D Line 4060: GO TO 5.

b $7883 BASIC Variables
@ $7883 label=BasicVariables
D $7883 The BASIC variables, up to #SKOOLKID$5C59(E_LINE).
  $7883,$07,$10
  $788A,$01 End marker.

b $788B Edit Line
@ $788B label=EditLine
D $788B The current BASIC edit line, from #SKOOLKID$5C59(E_LINE) up to
. #SKOOLKID$5C61(WORKSP).
  $788B,$0D

b $7898 Workspace
@ $7898 label=Workspace
D $7898 Bytes from #SKOOLKID$5C61(WORKSP) to #SKOOLKID$5C63(STKBOT).
  $7898,$0011,$10

u $78A9 Unused
D $78A9 Free memory between #SKOOLKID$5C65(STKEND) and the machine stack.
. #N($78AC,$04,$04)-#N($78B6,$04,$04) contains non-zero bytes (tape leftovers);
. the non-zero bytes near the top are left over from earlier stack use.
S $78A9,$0725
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
. { #SIDNEYTWO$C350 }
. { #VERACRUZ$8000(Vera Cruz: Part 1) }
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
. { #SIDNEYTWO$C352 }
. { #VERACRUZ$8002(Vera Cruz: Part 1) }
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
. { #SIDNEYTWO$C356 }
. { #VERACRUZ$8006(Vera Cruz: Part 1) }
. { #VERACRUZTWO$C356 }
. LIST#
N $8006 Find out where this code is in memory. The call leaves its return
. address (#R$8009) just below the stack pointer. An interrupt at this point
. would overwrite it, so BASIC calls #R$FF53 first and #R$FF55 afterwards.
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

b $812C Graphics: Crosshair
@ $812C label=Graphics_Crosshair
D $812C A crosshair on a black screen; drawn by line 810 before the face
. animation. Nothing in the game text names this picture.
N $812C #PUSHS #POKES$8002,$01
. #UDGTABLE
. { =h Crosshair }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(crosshair) }
. UDGTABLE#
. #POPS
W $812C,$02 Length of this record, less one (#N($01A4,$04,$04)); the next
. record starts at #R$82D1.
  $812E,$01 Screen third to start at (#N$00).
  $812F,$01 Number of thirds to draw (#N$03).
  $8130,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $8131 label=Graphics_Crosshair_Pixels
  $8131,$0149,$10 Compressed pixel data.
@ $827A label=Graphics_Crosshair_Attributes
  $827A,$0054,$10 Compressed attribute data.
  $82CE,$03 Never read: the attributes are complete before these bytes.

b $82D1 Graphics: Face Animation
@ $82D1 label=Graphics_FaceAnimation
D $82D1 Eight frames of a man's face with a crosshair, shown by frames
. #N$01-#N$08 when "z" is #N$15-#N$1C (lines 830-850). Nothing in the game
. text names this picture.
N $82D1 #PUSHS #POKES$8002,$02
. #UDGTABLE
. { =h Face Animation }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(face-animation) }
. UDGTABLE#
. #POPS
W $82D1,$02 Length of this record, less one (#N($0BAA,$04,$04)); the next
. record starts at #R$8E7C.
  $82D3,$01 Screen third to start at (#N$00).
  $82D4,$01 Number of thirds to draw (#N$03).
  $82D5,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $82D6 label=Graphics_FaceAnimation_Pixels
  $82D6,$0B6C,$10 Compressed pixel data.
@ $8E42 label=Graphics_FaceAnimation_Attributes
  $8E42,$0037,$10 Compressed attribute data.
  $8E79,$03 Never read: the attributes are complete before these bytes.

b $8E7C Graphics: The Scene Of The Crime
@ $8E7C label=Graphics_SceneOfTheCrime
D $8E7C The outdoor scene with the victim on the pavement; drawn into #R$C000
. when "aa" is #N$03 (line 105). The name comes from the on-screen text in
. lines 930-945 ("scene of the crime").
N $8E7C #PUSHS #POKES$8002,$03
. #UDGTABLE
. { =h The Scene Of The Crime }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(scene-of-the-crime) }
. UDGTABLE#
. #POPS
W $8E7C,$02 Length of this record, less one (#N($0A7F,$04,$04)); the next
. record starts at #R$98FC.
  $8E7E,$01 Screen third to start at (#N$00).
  $8E7F,$01 Number of thirds to draw (#N$03).
  $8E80,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $8E81 label=Graphics_SceneOfTheCrime_Pixels
  $8E81,$0902,$10 Compressed pixel data.
@ $9783 label=Graphics_SceneOfTheCrime_Attributes
  $9783,$0176,$10 Compressed attribute data.
  $98F9,$03 Never read: the attributes are complete before these bytes.

b $98FC Graphics: Room With Open Window
@ $98FC label=Graphics_RoomWithOpenWindow
D $98FC The interior room with an open window, plant-pot and chair; drawn into
. #R$C000 when "aa" is #N$04 (line 174). Nothing in the game text names this
. picture; the evidence text refers to the window and the plant-pot.
N $98FC #PUSHS #POKES$8002,$04
. #UDGTABLE
. { =h Room With Open Window }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(room-with-open-window) }
. UDGTABLE#
. #POPS
W $98FC,$02 Length of this record, less one (#N($082F,$04,$04)); the next
. record starts at #R$A12C.
  $98FE,$01 Screen third to start at (#N$00).
  $98FF,$01 Number of thirds to draw (#N$03).
  $9900,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $9901 label=Graphics_RoomWithOpenWindow_Pixels
  $9901,$06C3,$10 Compressed pixel data.
@ $9FC4 label=Graphics_RoomWithOpenWindow_Attributes
  $9FC4,$0165,$10 Compressed attribute data.
  $A129,$03 Never read: the attributes are complete before these bytes.

b $A12C Graphics: Briefcase, Key, Diary, Photograph, Wallet, Bullet Hole
@ $A12C label=Graphics_BriefcaseKeyDiaryPhotographWalletBulletHole
D $A12C Six evidence photographs, shown by frame when "z" is #N$33-#N$38. Each
. is named by the text the game prints with it:
. #LIST
. { Frame #N$01: a locked briefcase, marked SJ (line 540) }
. { Frame #N$02: a key with the initials SJ (line 510) }
. { Frame #N$03: diary found in the briefcase (line 550) }
. { Frame #N$04: black and white photograph of a kissing couple (line 560) }
. { Frame #N$05: wallet with the cards of James Sidney (line 520) }
. { Frame #N$06: a bullet hole in the house wall (line 530) }
. LIST#
N $A12C #PUSHS #POKES$8002,$05
. #UDGTABLE
. { =h Briefcase, Key, Diary, Photograph, Wallet, Bullet Hole }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(briefcase-key-diary-photograph-wallet-bullet-hole) }
. UDGTABLE#
. #POPS
W $A12C,$02 Length of this record, less one (#N($06EE,$04,$04)); the next
. record starts at #R$A81B.
  $A12E,$01 Screen third to start at (#N$00).
  $A12F,$01 Number of thirds to draw (#N$03).
  $A130,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $A131 label=Graphics_BriefcaseKeyDiaryPhotographWalletBulletHole_Pixels
  $A131,$067E,$10 Compressed pixel data.
@ $A7AF label=Graphics_BriefcaseKeyDiaryPhotographWalletBulletHole_Attributes
  $A7AF,$0069,$10 Compressed attribute data.
  $A818,$03 Never read: the attributes are complete before these bytes.

b $A81B Graphics: Fingerprint, Cigarette Butt, Spent Cartridge
@ $A81B label=Graphics_FingerprintCigaretteButtSpentCartridge
D $A81B Three evidence photographs, shown by frame when "z" is #N$3D-#N$3F.
. Each is named by the text the game prints with it:
. #LIST
. { Frame #N$01: a fingerprint on the window (line 570) }
. { Frame #N$02: cigarette butt, marked CAMEL (line 580) }
. { Frame #N$03: spent cartridge, 7x64 (line 590) }
. LIST#
N $A81B #PUSHS #POKES$8002,$06
. #UDGTABLE
. { =h Fingerprint, Cigarette Butt, Spent Cartridge }
. { #SIM(start=$8000,stop=$80E3,sp=$7FF0)#SCR$02(fingerprint-cigarette-butt-spent-cartridge) }
. UDGTABLE#
. #POPS
W $A81B,$02 Length of this record, less one (#N($04B1,$04,$04)). This is the
. last record in the list.
  $A81D,$01 Screen third to start at (#N$00).
  $A81E,$01 Number of thirds to draw (#N$03).
  $A81F,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $A820 label=Graphics_FingerprintCigaretteButtSpentCartridge_Pixels
  $A820,$049A,$10 Compressed pixel data.
@ $ACBA label=Graphics_FingerprintCigaretteButtSpentCartridge_Attributes
  $ACBA,$0010,$10 Compressed attribute data.
  $ACCA,$03 Never read: the attributes are complete before these bytes.

u $ACCD Last Bytes Of Code Block
D $ACCD The picture sheets end at #N($ACCC,$04,$04). These last bytes of the
. CODE block at #N($8000,$04,$04) (the zero list terminator and padding) are
. not part of any picture record.
S $ACCD,$001F

u $ACEC Unused
S $ACEC,$1314

b $C000 Screen Buffer
@ $C000 label=ScreenBuffer
D $C000 Line 105 draws the scene of the crime or the room here; #R$FF57 copies
. it to the screen.
S $C000,$1800 Pixels.
S $D800,$0300 Attributes.

u $DB00 Unused
S $DB00,$0500

b $E000 Picture Buffer
@ $E000 label=PictureBuffer
D $E000 BASIC draws a picture sheet here; #R$FB09 copies single frames from it
. to the screen.
S $E000,$1800 Pixels.
@ $F800 label=PictureBuffer_Attributes
S $F800,$0300 Attributes.

g $FB00 Display Frame Parameters
@ $FB00 label=DisplayFrame_BufferBase
D $FB00 Parameters for #R$FB09. BASIC POKEs them relative to "ins".
E $FB00 View the equivalent code in;
. #LIST
. { #VERACRUZ$FB02(Vera Cruz: Part 1) }
. { #VERACRUZTWO$FB02 }
. LIST#
W $FB00,$02 Buffer base address (#N($E000,$04,$04) in the snapshot).
@ $FB02 label=DisplayFrame_Number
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
@ $FB08 label=DisplayFrame_LineWidth
B $FB08,$01 Width of a pixel line to copy, in bytes.

c $FB09 Display Frame
@ $FB09 label=DisplayFrame
D $FB09 Copies one frame of the picture held in the buffer at #R$E000 to the
. screen: first the pixel rows, then the attributes from #R$F800. BASIC calls
. this "ins", and POKEs the frame number into #R$FB02 first.
E $FB09 View the equivalent code in;
. #LIST
. { #VERACRUZ$FB0C(Vera Cruz: Part 1) }
. { #VERACRUZTWO$FB0C }
. LIST#
N $FB09 The values in the snapshot describe rows of #N$04 frames, each #N$08 by
. #N$0A characters, copied to column #N($19), row #N$03. Lines 60 and 820 change
. them.
  $FB09,$01 Disable interrupts.
  $FB0A,$04 Save the stack pointer at *#R$FF76.
  $FB0E,$03 Switch to a temporary stack near the top of memory.
N $FB11 Work out which row and column of the picture the frame is in.
  $FB11,$04 #REGb=the number of frames in each row from *#R$FB03.
  $FB15,$02 #REGc=#N$01 (the first row of frames).
  $FB17,$04 #REGa=the frame number from *#R$FB02, less one so that it counts
. from zero.
N $FB1B Take off a whole row of frames at a time until what is left falls inside
. a row.
@ $FB1B label=DisplayFrame_FindRow
  $FB1B,$03 Jump to #R$FB22 if the frame is in this row.
  $FB1E,$01 Else subtract a whole row of frames.
  $FB1F,$01 Move down to the next row of frames.
  $FB20,$02 Jump to #R$FB1B.
N $FB22 Multiply the column by the width of a frame, to find how many characters
. across the picture the frame is.
@ $FB22 label=DisplayFrame_FindColumn
  $FB22,$02 #REGb=the column of the frame (counting from #N$01).
  $FB24,$03 Point #REGhl at #R$FB04.
  $FB27,$01 Start from the left-hand edge of the picture (#REGa=#N$00).
  $FB28,$03 Jump to #R$FB2E if the frame is in the first column.
@ $FB2B label=DisplayFrame_ColumnLoop
  $FB2B,$01 Add the width of a frame.
  $FB2C,$02 Decrease the column counter by one and loop back to #R$FB2B until it
. is zero.
N $FB2E Multiply the row by the height of a frame, to find how many characters
. down the picture the frame is.
@ $FB2E label=DisplayFrame_FindCharacterRow
  $FB2E,$01 #REGb=the row of the frame (counting from #N$01).
  $FB2F,$01 #REGc=the character column of the frame in the picture.
  $FB30,$03 Point #REGhl at #R$FB05.
  $FB33,$01 Start from the top of the picture (#REGa=#N$00).
  $FB34,$03 Jump to #R$FB3A if the frame is in the first row.
@ $FB37 label=DisplayFrame_RowLoop
  $FB37,$01 Add the height of a frame.
  $FB38,$02 Decrease the row counter by one and loop back to #R$FB37 until it is
. zero.
N $FB3A Find the address of the frame in the buffer, and the address to copy it
. to on the screen.
@ $FB3A label=DisplayFrame_FindAddresses
  $FB3A,$01 #REGl=the character row of the frame in the picture.
  $FB3B,$03 Call #R$FBB9.
  $FB3E,$03 Write the offset to *#R$FBC5, for the attributes.
  $FB41,$06 Multiply the high byte by #N$08 to turn the offset into a pixel
. offset, as each third is #N$08 pages long.
  $FB47,$05 Add the start of the buffer from *#R$FB00.
  $FB4C,$01 #REGde=the address of the frame in the buffer.
  $FB4D,$04 #REGl=the screen row from *#R$FB07.
  $FB51,$04 #REGc=the screen column from *#R$FB06.
  $FB55,$03 Call #R$FBB9.
  $FB58,$03 Write the offset to *#R$FBC3, for the attributes.
  $FB5B,$06 Multiply the high byte by #N$08 to turn the offset into a pixel
. offset.
  $FB61,$04 Add #N$4000 (screen buffer).
  $FB65,$01 Swap the addresses, so #REGhl points to the buffer and #REGde points
. to the screen.
  $FB66,$04 #REGb=the height of the frame from *#R$FB05.
N $FB6A Copy the pixels, one character row at a time.
@ $FB6A label=DisplayFrame_CharacterRowLoop
  $FB6A,$01 Stash the character row counter on the stack.
  $FB6B,$02 #REGb=#N($00), so that #REGbc only holds the width.
@ $FB6D label=DisplayFrame_LineLoop
  $FB6D,$04 #REGc=the number of bytes to copy from *#R$FB08.
  $FB71,$02 Stash the buffer and screen addresses on the stack.
  $FB73,$02 Copy one pixel line of the frame to the screen.
  $FB75,$02 Restore the screen and buffer addresses from the stack.
  $FB77,$03 Call #R$FC5B to move the buffer address down.
  $FB7A,$05 Call #R$FC5B to move the screen address down.
  $FB7F,$02 Jump back to #R$FB6D until the screen address moves into a new
. character row.
  $FB81,$01 Restore the character row counter from the stack.
  $FB82,$02 Decrease the character row counter by one and loop back to #R$FB6A
. until the whole frame is done.
N $FB84 Copy the attributes.
@ $FB84 label=DisplayFrame_Attributes
  $FB84,$03 #REGhl=the buffer offset from *#R$FBC5.
  $FB87,$05 Add the start of the buffer from *#R$FB00.
  $FB8C,$04 Add #N$1800 to skip over the pixels.
  $FB90,$01 Move the buffer address into #REGde for now.
  $FB91,$03 #REGhl=the screen offset from *#R$FBC3.
  $FB94,$04 Add #N$5800 (attribute buffer).
  $FB98,$01 Swap the addresses, so #REGhl points to the buffer and #REGde points
. to the screen.
  $FB99,$05 #REGiyl=the height of the frame from *#R$FB05.
  $FB9E,$02 #REGb=#N($00), so that #REGbc only holds the width.
@ $FBA0 label=DisplayFrame_AttributesLoop
  $FBA0,$04 #REGc=the number of bytes to copy from *#R$FB08.
  $FBA4,$02 Stash the buffer and screen addresses on the stack.
  $FBA6,$02 Copy one row of attributes to the screen.
  $FBA8,$02 Restore the screen and buffer addresses from the stack.
  $FBAA,$02 #REGbc=the number of attributes in a row of the screen.
  $FBAC,$01 Move the buffer address down to the next row.
  $FBAD,$03 Move the screen address down to the next row.
  $FBB0,$04 Decrease the row counter by one and loop back to #R$FBA0 until the
. whole frame is done.
  $FBB4,$04 Restore the stack pointer from *#R$FF76.
  $FBB8,$01 Return.

c $FBB9 Display Frame: Calculate Offset
@ $FBB9 label=DisplayFrame_CalculateOffset
D $FBB9 Returns #REGhl = #REGl * #N$20 + #REGc.
R $FBB9 C Column
R $FBB9 L Row
R $FBB9 O:HL Offset
E $FBB9 View the equivalent code in;
. #LIST
. { #VERACRUZ$FBC3(Vera Cruz: Part 1) }
. { #VERACRUZTWO$FBC3 }
. LIST#
  $FBB9,$02 #REGh=#N($00), so #REGhl=the row.
  $FBBB,$01 #REGb=#N($00), so #REGbc=the column.
  $FBBC,$05 Multiply the row by #N($20), the number of characters in a row.
  $FBC1,$01 Add the column.
  $FBC2,$01 Return.

g $FBC3 Display Frame Work Space
@ $FBC3 label=DisplayFrame_ScreenOffset
D $FBC3 Work space used by #R$FB09 for the screen and buffer character
. offsets of the frame.
W $FBC3,$02 Screen character offset.
@ $FBC5 label=DisplayFrame_BufferOffset
W $FBC5,$02 Buffer character offset.

c $FBC7 Make Noise
@ $FBC7 label=Sound_Noise
D $FBC7 Makes a short burst of noise on the speaker, by changing it
. #N($0080,$04,$04) times with a pseudo-random delay each time. BASIC calls this
. "noi".
N $FBC7 #HTML(#AUDIO0(noise.wav)(#INCLUDE(Noise)))
  $FBC7,$01 Disable interrupts.
  $FBC8,$03 #REGbc=#N($0080,$04,$04) (the number of times to change the
. speaker).
  $FBCB,$06 Move the border colour from *#SKOOLKID$5C48(BORDCR) down to bits
. 0-2, so that the border stays the same.
  $FBD1,$01 Keep the port value in #REGa'.
  $FBD2,$02 #REGh=#N($00), the first pseudo-random number.
@ $FBD4 label=Sound_Noise_Loop
  $FBD4,$01 Fetch the port value from #REGa'.
  $FBD5,$02 Send it to the speaker and the border.
  $FBD7,$02,b$01 Flip bit 4 (the speaker), ready for next time.
  $FBD9,$01 Keep the port value in #REGa'.
N $FBDA Work out the next pseudo-random number. Each one is the last one plus
. one, multiplied by #N($FE), divided by #N($0101,$04,$04) and the remainder
. taken, less one.
  $FBDA,$02 #REGhl=the number multiplied by 256.
  $FBDC,$02 #REGde=the number.
  $FBDE,$05 Subtract the number twice.
  $FBE3,$04 Add #N($00FE,$04,$04).
  $FBE7,$02 Subtract the high byte from the low byte, which gives the remainder.
  $FBE9,$02 Jump to #R$FBEC if this went below zero.
  $FBEB,$01 Else decrease the result by one.
@ $FBEC label=Sound_Noise_SaveNumber
  $FBEC,$01 #REGh=the new number.
N $FBED Wait for a time set by the number, which is what turns the sound into
. noise.
@ $FBED label=Sound_Noise_Delay
  $FBED,$03 Decrease the number by one and loop back to #R$FBED until it is
. zero.
  $FBF0,$05 Decrease the counter by one and loop back to #R$FBD4 until it is
. zero.
  $FBF5,$01 Return.

g $FBF6 Scroll Window Parameters
@ $FBF6 label=ScrollWindow_Fill
D $FBF6 Parameters for #R$FBFE. BASIC POKEs them relative to "scr".
E $FBF6 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FCA2 }
. LIST#
B $FBF6,$03 Fill bytes for the bottom line of the window (left, middle,
. right).
@ $FBF9 label=ScrollWindow_Count
B $FBF9,$01 Number of pixel lines to scroll.
@ $FBFA label=ScrollWindow_Left
B $FBFA,$01 Left column.
@ $FBFB label=ScrollWindow_Top
B $FBFB,$01 Top pixel line.
@ $FBFC label=ScrollWindow_Right
B $FBFC,$01 Right column.
@ $FBFD label=ScrollWindow_Bottom
B $FBFD,$01 Bottom pixel line.

c $FBFE Scroll Window
@ $FBFE label=ScrollWindow
D $FBFE Scrolls a window of the screen up one pixel line at a time, filling the
. new bottom line from #R$FBF6. BASIC calls this "scr".
E $FBFE View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FCA8 }
. LIST#
  $FBFE,$01 Disable interrupts.
  $FBFF,$04 Save the stack pointer at *#R$FF76.
  $FC03,$03 Switch to a temporary stack near the top of memory.
  $FC06,$06 Copy the number of pixel lines to scroll from *#R$FBF9 to *#R$FC44.
N $FC0C Work out the size of the window.
@ $FC0C label=ScrollWindow_Scroll
  $FC0C,$04 #REGc=the top pixel line from *#R$FBFB.
  $FC10,$04 #REGb=the left column from *#R$FBFA.
  $FC14,$03 Call #R$FC45.
  $FC17,$06 #REGiyl=the number of pixel lines to move (*#R$FBFD less the top
. pixel line).
  $FC1D,$06 #REGc=the width of the window (*#R$FBFC less the left column, plus
. one).
  $FC23,$02 #REGb=#N($00), so that #REGbc only holds the width.
N $FC25 Copy each pixel line over the one above it.
@ $FC25 label=ScrollWindow_LineLoop
  $FC25,$02 #REGde=the address of this pixel line.
  $FC27,$03 Call #R$FC5B.
  $FC2A,$03 Keep the low byte of the address in #REGa and the width in #REGixl.
  $FC2D,$02 Copy the pixel line up.
  $FC2F,$03 Restore the width and the low byte of the address.
  $FC32,$04 Decrease the pixel line counter by one and loop back to #R$FC25
. until it is zero.
  $FC36,$03 Call #R$FC6C.
  $FC39,$04 Decrease the number of pixel lines left to scroll at *#R$FC44 by
. one.
  $FC3D,$02 Jump to #R$FC0C until it is zero.
  $FC3F,$04 Restore the stack pointer from *#R$FF76.
  $FC43,$01 Return.
@ $FC44 label=ScrollWindow_LinesLeft
B $FC44,$01 Number of pixel lines left to scroll.

c $FC45 Scroll Window: Screen Address
@ $FC45 label=ScrollWindow_ScreenAddress
D $FC45 Returns the screen address of pixel line #REGc, column #REGb.
R $FC45 B Column
R $FC45 C Pixel line
R $FC45 O:HL Screen address
E $FC45 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FCDE }
. LIST#
N $FC45 Work out the high byte of the address.
  $FC45,$01 #REGa=the pixel line.
  $FC46,$02,b$01 Keep only bits 6-7 (the third of the screen).
  $FC48,$03 Move them down to bits 3-4, as each third is #N$08 pages long.
  $FC4B,$03 Set #REGh to this plus #N($40), the high byte of the start of the
. screen.
  $FC4E,$01 #REGa=the pixel line.
  $FC4F,$02,b$01 Keep only bits 0-2 (the pixel line inside the character row).
  $FC51,$02 Add this to #REGh.
N $FC53 Work out the low byte of the address.
  $FC53,$01 #REGa=the pixel line.
  $FC54,$02 Move the character row up from bits 3-5 to bits 5-7.
  $FC56,$02,b$01 Keep only bits 5-7.
  $FC58,$02 Set #REGl to this combined with the column.
  $FC5A,$01 Return.

c $FC5B Scroll Window: Next Pixel Line
@ $FC5B label=ScrollWindow_NextLine
D $FC5B Moves #REGhl down one pixel line on the screen. Returns with the zero
. flag set when a new character row has been entered.
R $FC5B HL Screen address
R $FC5B O:HL Screen address of the pixel line below
R $FC5B O:F The zero flag is set if this is a new character row
E $FC5B View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FCF4 }
. LIST#
  $FC5B,$01 Move down one pixel line.
  $FC5C,$01 #REGa=the high byte of the new address.
  $FC5D,$02,b$01 Keep only bits 0-2 (the pixel line inside the character row).
  $FC5F,$01 Return if this is still in the same character row.
  $FC60,$04 Move down to the next character row (add #N$20 to #REGl).
  $FC64,$02 Jump to #R$FC6A if this is in the next third of the screen.
  $FC66,$04 Else move back up to the top pixel line (subtract #N$08 from #REGh).
@ $FC6A label=ScrollWindow_NextLine_NewRow
  $FC6A,$01 Set the zero flag to show that this is a new character row.
  $FC6B,$01 Return.

c $FC6C Scroll Window: Fill Bottom Line
@ $FC6C label=ScrollWindow_FillLine
D $FC6C Fills the bottom pixel line of the window from #R$FBF6: the left byte, a
. run of the middle byte, then the right byte.
R $FC6C BC Width of the window
R $FC6C HL Screen address of the left-hand end of the bottom pixel line
E $FC6C View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FD03 }
. LIST#
  $FC6C,$04 Write the left fill byte from *#R$FBF6 to the first character.
  $FC70,$01 Move on to the second character.
  $FC71,$04 Write the middle fill byte from *#R$FBF6(#N$FBF7) to it.
  $FC75,$03 #REGde=the address of the next character.
  $FC78,$03 Decrease the width by three, as the first two characters are done
. and the last one is different.
  $FC7B,$02 Copy the middle fill byte along the pixel line.
  $FC7D,$04 Write the right fill byte from *#R$FBF6(#N$FBF8) to the last
. character.
  $FC81,$01 Move on past the end of the pixel line.
  $FC82,$01 Return.

b $FC83 Print String Variable Name
@ $FC83 label=PrintString_VariableName
D $FC83 Name of the string variable printed by #R$FC86 ("S$", then a space).
E $FC83 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FD94 }
. LIST#
T $FC83,$03

c $FC86 Print String
@ $FC86 label=PrintString
D $FC86 Prints the BASIC string "s$" at the current print position in a
. 64-column font. Codes below #N$20 go straight to RST #N$10; codes from #N$90
. upwards are skipped. BASIC calls this "prn".
E $FC86 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FD0E }
. LIST#
  $FC86,$01 Disable interrupts.
  $FC87,$04 Save the stack pointer at *#R$FF76.
  $FC8B,$03 Switch to a temporary stack near the top of memory.
  $FC8E,$04 Write #N$00 to *#R$FD02.
  $FC92,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $FC97,$06 Call #R$FF35 with the name at #R$FC83.
  $FC9D,$02 Jump to #R$FCB4 if the string is empty.
N $FC9F Print each character of the string.
@ $FC9F label=PrintString_Loop
  $FC9F,$02 #REGa=the next character of the string.
  $FCA1,$04 Jump to #R$FCAF to skip the character if its code is #N$90 or above.
  $FCA5,$04 Jump to #R$FCAC if its code is #N$20 or above.
  $FCA9,$01 Else send the control code straight to the ROM.
  $FCAA,$02 Jump to #R$FCAF.
@ $FCAC label=PrintString_Printable
  $FCAC,$03 Call #R$FCC4.
@ $FCAF label=PrintString_NextCharacter
  $FCAF,$01 Decrease the length of the string by one.
  $FCB0,$04 Jump back to #R$FC9F until the length is zero.
N $FCB4 Nothing appears on the screen until both halves of a pair are ready, so
. print a space to finish off an odd number of characters. After an even number
. the space is not seen, as it only fills the first half of a new pair.
@ $FCB4 label=PrintString_LastHalf
  $FCB4,$06 Jump to #R$FCBF if *#R$FD02 is zero.
  $FCBA,$05 Call #R$FCC4 with a space.
@ $FCBF label=PrintString_Return
  $FCBF,$04 Restore the stack pointer from *#R$FF76.
  $FCC3,$01 Return.

c $FCC4 Print String: Print Character
@ $FCC4 label=PrintString_Character
D $FCC4 Builds two 4-pixel characters side by side in the UDG for "U" (graphic
. code #N$A4) from the font at #R$FD03, and prints that UDG after every second
. character. The count at #R$FD02 is odd while a half is waiting.
R $FCC4 A Character code
E $FCC4 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FD56 }
. LIST#
N $FCC4 Find the character in the font.
  $FCC4,$02 Subtract #N($20), as the font starts with a space.
  $FCC6,$01 Stash the string pointer on the stack.
  $FCC7,$05 #REGhl=the character number multiplied by #N($04), the number of
. bytes for each character.
  $FCCC,$04 Add the start of the font at #R$FD03.
  $FCD0,$01 #REGde=the address of the character in the font.
  $FCD1,$01 Stash the length of the string on the stack.
  $FCD2,$07 Point #REGhl at the UDG for "U" (*#SKOOLKID$5C7B(UDG) plus
. #N($00A0,$04,$04)).
N $FCD9 Build the UDG in two passes. The first pass uses the top nibble of each
. byte for the top four pixel lines, and the second pass uses the bottom nibble
. for the bottom four.
  $FCD9,$02 #REGb=#N$02 (passes).
@ $FCDB label=PrintString_Character_PassLoop
  $FCDB,$01 Stash the address of the character in the font on the stack.
  $FCDC,$02 #REGc=#N$04 (bytes in each character).
@ $FCDE label=PrintString_Character_LineLoop
  $FCDE,$01 #REGa=the next byte of the character.
  $FCDF,$04 Jump to #R$FCE7 on the second pass, as the pixels are already in the
. bottom nibble.
  $FCE3,$04 Move the top nibble down to the bottom nibble.
@ $FCE7 label=PrintString_Character_AddPixels
  $FCE7,$02 Move the right half of the UDG line over to the left, and put the
. new pixels in the right half.
  $FCE9,$02 Move on to the next line of the UDG and the next byte of the font.
  $FCEB,$03 Decrease the byte counter by one and loop back to #R$FCDE until it
. is zero.
  $FCEE,$01 Restore the address of the character in the font from the stack.
  $FCEF,$02 Decrease the pass counter by one and loop back to #R$FCDB until it
. is zero.
  $FCF1,$01 Restore the length of the string from the stack.
N $FCF2 Print the UDG once it holds two characters.
  $FCF2,$07 Increment *#R$FD02 by one.
  $FCF9,$04 Jump to #R$FD00 if this was only the first half of a pair.
  $FCFD,$03 Print the UDG (graphic code #N$A4).
@ $FD00 label=PrintString_Character_Return
  $FD00,$01 Restore the string pointer from the stack.
  $FD01,$01 Return.

g $FD02 Print String Half Flag
@ $FD02 label=PrintString_HalfFlag
D $FD02 Number of characters printed so far by #R$FC86. Bit 0 is set while half
. of a pair is waiting.
B $FD02,$01

b $FD03 Font
@ $FD03 label=Font
D $FD03 The 4x8 font used by #R$FC86 for character codes #N$20 to #N$8F. Each
. character is four bytes. The top nibbles hold the top four pixel lines, and
. the bottom nibbles hold the bottom four.
E $FD03 View the equivalent code in;
. #LIST
. { #VERACRUZTWO$FD98 }
. LIST#
  $FD03,$01C0,$04

b $FEC3 Match String Data
@ $FEC3 label=MatchString_BName
D $FEC3 Variable names used by #R$FEC9.
T $FEC3,$03 Name of the string to search ("B$", then a space).
@ $FEC6 label=MatchString_ZName
T $FEC6,$03 Name of the substring to find ("Z$", then a space).

c $FEC9 Match String
@ $FEC9 label=MatchString
D $FEC9 Finds the BASIC string "z$" inside "b$" and returns the position of the
. match. Only part 2 uses this, where BASIC calls it "ist".
R $FEC9 O:BC Position of the match, counting from one, or zero if there is no match
  $FEC9,$01 Disable interrupts.
  $FECA,$04 Save the stack pointer at *#R$FF76.
  $FECE,$03 Switch to a temporary stack near the top of memory.
N $FED1 Find both strings.
  $FED1,$06 Call #R$FF35 with the name at #R$FEC3.
  $FED7,$02 Jump to #R$FEFC if "b$" is empty, as there can be no match.
  $FED9,$02 Stash the address and the length of "b$" on the stack.
  $FEDB,$06 Call #R$FF35 with the name at #R$FEC6.
N $FEE1 This writes two bytes, but there is only room for one. The high byte
. goes over the first instruction of #R$FF53. It is zero for any sensible "z$",
. which is a NOP, so from now on that routine returns without disabling
. interrupts.
  $FEE1,$04 Write the length of "z$" to *#R$FF52.
  $FEE5,$01 #REGde=the address of "z$".
  $FEE6,$01 Restore the length of "b$" from the stack.
  $FEE7,$02 Jump to #R$FF01 if "z$" is empty.
  $FEE9,$04 #REGbc=the length of "z$" from *#R$FF52.
  $FEED,$04 Jump to #R$FEFB if "z$" is longer than "b$", as there can be no
. match.
  $FEF1,$03 #REGbc=the number of places in "b$" where a match could start.
  $FEF4,$02 Fetch the address of "b$" from the stack, and leave a copy there.
N $FEF6 Look for the first character of "z$".
@ $FEF6 label=MatchString_FindFirst
  $FEF6,$01 #REGa=the first character of "z$".
  $FEF7,$02 Search "b$" for it.
  $FEF9,$02 Jump to #R$FF07 if it was found.
@ $FEFB label=MatchString_Discard
  $FEFB,$01 Discard the address of "b$" from the stack.
@ $FEFC label=MatchString_NotFound
  $FEFC,$03 #REGbc=#N($0000,$04,$04) (no match).
  $FEFF,$02 Jump to #R$FF27.
N $FF01 An empty "z$" matches at the first character.
@ $FF01 label=MatchString_Empty
  $FF01,$01 Discard the address of "b$" from the stack.
  $FF02,$03 #REGbc=#N($0001,$04,$04).
  $FF05,$02 Jump to #R$FF27.
N $FF07 The first character matches, so compare the rest.
@ $FF07 label=MatchString_CompareRest
  $FF07,$04 Stash the search position, the address of "z$", the number of places
. left and the flags on the stack.
  $FF0B,$05 #REGbc=the length of "z$" from *#R$FF52, less one.
  $FF10,$04 Jump to #R$FF1D if "z$" is only one character long.
@ $FF14 label=MatchString_CompareLoop
  $FF14,$02 #REGa=the next character of "z$".
  $FF16,$02 Compare it with the next character of "b$".
  $FF18,$02 Jump to #R$FF2C if they are different.
  $FF1A,$03 Jump back to #R$FF14 until the whole of "z$" is done.
N $FF1D Everything matches. The search position is one past the first character
. of the match, so taking away the start of "b$" gives the position counting
. from one.
@ $FF1D label=MatchString_Found
  $FF1D,$02 Discard the flags and the number of places left from the stack.
  $FF1F,$01 Discard the address of "z$" from the stack.
  $FF20,$02 Restore the search position and the address of "b$" from the stack.
  $FF22,$03 Subtract the address of "b$" from the search position.
  $FF25,$02 #REGbc=the position of the match.
@ $FF27 label=MatchString_Return
  $FF27,$04 Restore the stack pointer from *#R$FF76.
  $FF2B,$01 Return.
N $FF2C The rest is different, so carry on with the search.
@ $FF2C label=MatchString_Mismatch
  $FF2C,$04 Restore the flags, the number of places left, the address of "z$"
. and the search position from the stack.
  $FF30,$03 Jump to #R$FEF6 if there are more places to try.
  $FF33,$02 Else jump to #R$FEFB.

c $FF35 Match String: Look Up Variable
@ $FF35 label=MatchString_LookUpVariable
D $FF35 Finds a BASIC string variable. Also used by #R$FC86.
R $FF35 HL Pointer to the variable name
R $FF35 O:BC Length of the string
R $FF35 O:HL Address of the first character of the string
R $FF35 O:F The zero flag is set if the string is empty
N $FF35 The ROM reads the name of the variable from the address in
. #SKOOLKID$5C5D(CH_ADD), so point this at the name for a moment.
  $FF35,$05 Stash *#SKOOLKID$5C5D(CH_ADD) on the stack, and leave #REGhl as it
. was.
  $FF3A,$03 Write the address of the name to *#SKOOLKID$5C5D(CH_ADD).
  $FF3D,$03 Call #SKOOLKID$28B2(LOOK-VARS).
  $FF40,$04 Restore #SKOOLKID$5C5D(CH_ADD) from the stack, and leave the address
. of the variable there instead.
  $FF44,$01 Restore the address of the variable from the stack.
  $FF45,$02 Jump to #R$FF4F if the variable was not found.
  $FF47,$04 #REGbc=the length of the string.
  $FF4B,$01 Point #REGhl at the first character of the string.
  $FF4C,$02 Set the zero flag if the string is empty.
  $FF4E,$01 Return.
N $FF4F Stop with the error "Variable not found".
@ $FF4F label=MatchString_LookUpVariable_Error
  $FF4F,$01 Enable interrupts.
  $FF50,$01 Report the error.
B $FF51,$01 Error code for the RST #N$08 above.
@ $FF52 label=MatchString_Length
B $FF52,$01 Length of "z$" (low byte only; see #R$FEC9).

c $FF53 Disable Interrupts
@ $FF53 label=DisableInterrupts
D $FF53 BASIC calls this "iof" before it calls #R$8000. In part 2 this stops
. working once #R$FEC9 has been used, as that overwrites the first instruction.
  $FF53,$01 Disable interrupts.
  $FF54,$01 Return.

c $FF55 Enable Interrupts
@ $FF55 label=EnableInterrupts
D $FF55 BASIC calls this "ion".
  $FF55,$01 Enable interrupts.
  $FF56,$01 Return.

c $FF57 Copy Screen Buffer
@ $FF57 label=CopyScreenBuffer
D $FF57 Copies the pixels and attributes from #R$C000 to the screen. BASIC calls
. this "ref".
  $FF57,$03 Point #REGhl at #R$C000.
  $FF5A,$01 Disable interrupts.
  $FF5B,$03 Point #REGde at #N$4000 (screen buffer).
  $FF5E,$05 Copy #N$1B00 bytes, which is the whole screen.
  $FF63,$01 Return.

c $FF64 Ignore Errors
@ $FF64 label=IgnoreErrors
D $FF64 Makes BASIC carry on after an error instead of stopping. This is called
. once in each part, as soon as the game has loaded.
  $FF64,$01 Disable interrupts.
  $FF65,$03 #REGhl=*#SKOOLKID$5C3D(ERR_SP), the address the ROM takes its return
. address from after an error.
  $FF68,$06 Write #R$FF6F to *#REGhl.
  $FF6E,$01 Return.

c $FF6F Handle Error
@ $FF6F label=HandleError
D $FF6F The ROM comes here after an error, once #R$FF64 has been called. This
. includes pressing BREAK, so the game cannot be stopped with it.
  $FF6F,$04 Stash the address of this routine on the stack, ready for the next
. error.
  $FF73,$03 Jump to #SKOOLKID$1B7D(STMT-R-1), just after the ROM has checked for
. BREAK.

g $FF76 Temporary Storage
@ $FF76 label=TemporaryStorage_StackPointer
D $FF76 Work space for the routines above, and flags shared with BASIC.
W $FF76,$02 Stack pointer, saved while a temporary stack is in use.
N $FF78 Evidence found in part 1. BASIC sets each one to #N$01 when the player
. finds it, and part 2 reads them.
@ $FF78 label=Evidence_Photograph
B $FF78,$01 The photograph of a kissing couple.
@ $FF79 label=Evidence_Fingerprint
B $FF79,$01 The fingerprint on the window.
@ $FF7A label=Evidence_CigaretteButt
B $FF7A,$01 The cigarette butt in the plant-pot.
@ $FF7B label=Evidence_SpentCartridge
B $FF7B,$01 The spent cartridge.
S $FF7C,$05
@ $FF81 label=MicrodriveFlag
B $FF81,$01 If this is not zero, part 2 is loaded from Microdrive instead of
. tape. BASIC also copies it to #SKOOLKID$5C6B(DF_SZ).

i $FF82
