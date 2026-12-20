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

b $4000 Terminal Picture
@ $4000 label=Terminal
D $4000 The terminal picture drawn by part 1. In the game, part 1 also prints
. the title over it; only this snapshot lacks that text.
N $4000 #UDGTABLE
. { =h Terminal Picture }
. { #SCR$02(terminal) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

i $5C00

b $5CCB BASIC Program
@ $5CCB label=BasicProgram
D $5CCB The second part is also written in BASIC. See the recovered listing on
. the #LINK(Basic)(BASIC listing) page. The notes below cover the lines which
. use the machine code, and the ones which make a sound. Most of the routines
. are loaded with part 1, so they are empty in this snapshot.
N $5CCB There is no BASIC loader on the part 2 tape, as part 1 loads it (see
. #SIDNEY$5CCB).
  $5CCB,$0023 Line 1: LET t=PEEK 65409: POKE 23659,t.
  $5CEE,$001A Line 3: GO SUB 3000: GO TO 60.
N $5D08 Line 8 prints "s$" in the 64-column font with #SIDNEY$FC86(Print
. String).
  $5D08,$000C Line 8: RANDOMIZE USR prn: RETURN.
  $5D14,$001B Line 10: POKE 23659,0: RETURN.
  $5D2F,$0025 Line 12: LET t=PEEK 65409: POKE 23659,t: RETURN.
  $5D54,$007E Line 14: POKE 23659,0: PRINT AT 21,0;"                            
.                                    ";: GO TO 12.
  $5DD2,$0038 Line 15: IF (o$>CHR$ 31) AND (o$<CHR$ 123) THEN LET b$=b$+o$: GO
. TO 25.
  $5E0A,$0024 Line 20: LET b$="": LET o$="": LET x$="_": GO TO 22.
  $5E2E,$0036 Line 21: RANDOMIZE USR ion: POKE 23658,8: LET o$=INKEY$: IF o$=""
. THEN GO TO 21.
  $5E64,$003E Line 22: RANDOMIZE USR iof: IF (o$>CHR$ 31) AND (o$<CHR$ 123) THEN
. LET b$=b$+o$: GO TO 25.
  $5EA2,$0057 Line 23: IF o$=CHR$ 12 THEN IF LEN b$>0 THEN LET b$=b$( TO (LEN
. (b$)-1)): LET s$=""+b$+x$+" ": GO TO 28.
  $5EF9,$0024 Line 24: IF o$=CHR$ 13 THEN LET x$=" ": GO TO 27.
  $5F1D,$004D Line 25: LET b=LEN b$: IF (b>20 AND r=3) OR (b>26 AND r<22) OR
. b>57 THEN LET x$="".
  $5F6A,$0015 Line 27: LET s$=""+b$+x$.
N $5F7F Line 28 beeps each time the text being typed is updated.
N $5F7F #HTML(#AUDIO0(key-press.wav)(#INCLUDE(KeyPress)))
  $5F7F,$003A Line 28: BEEP .01,10: PRINT AT r,t;: GO SUB 8: IF x$="_" THEN GO
. TO 21.
  $5FB9,$0006 Line 29: RETURN.
  $5FBF,$0028 Line 30: GO SUB 80: GO SUB 1360: GO SUB 1390: RETURN.
N $5FE7 Lines 60-66 read the evidence which was found in part 1.
  $5FE7,$0066 Line 60: LET adpho=par: LET adem=adpho+1: LET adme=adem+1: LET
. addo=adme+1: IF PEEK adpho=1 THEN LET pho=1.
  $604D,$001F Line 62: IF PEEK adem=1 THEN LET em=1.
  $606C,$002B Line 64: IF PEEK adme=1 THEN LET me=1: LET ca=1.
  $6097,$001F Line 66: IF PEEK addo=1 THEN LET do=1.
N $60B6 Line 68 sets the frame layout for the portraits.
  $60B6,$009B Line 68: POKE ins-8,224: POKE ins-6,4: POKE ins-5,7: POKE
. ins-4,10: POKE ins-3,24: POKE ins-2,2: POKE ins-1,7.
  $6151,$001B Line 70: DIM a(39): GO TO 90.
  $616C,$0019 Line 80: IF z>2 THEN GO TO 84.
N $6185 Line 82 gets ready to draw picture "z" straight to the screen.
  $6185,$0049 Line 82: POKE 50123,64: POKE 50196,88: POKE 50002,z: GO TO 89.
N $61CE Lines 84-88 split "z" into two digits, "z1" and "z2". They draw picture
. "z1" into the buffer at #R$E000, then show frame "z2" of it with
. #SIDNEY$FB09(Display Frame).
  $61CE,$003B Line 84: LET z1=INT (z/10): LET z2=z-(10*z1): IF z1=zz THEN GO TO
. 88.
  $6209,$0053 Line 86: LET zz=z1: POKE 50002,z1: POKE 50123,224: POKE 50196,248:
. GO SUB 89.
  $625C,$001C Line 88: POKE ins-7,z2: RANDOMIZE USR ins: RETURN.
N $6278 Line 89 draws the picture with #R$C350. It should disable interrupts
. first, but this stops working once line 765, 805 or 1392 has been used; see
. #SIDNEY$FEC9(Match String).
  $6278,$001A Line 89: RANDOMIZE USR iof: RANDOMIZE USR 50000: RETURN.
  $6292,$0025 Line 100: GO SUB 110: GO SUB 570: GO TO 120.
  $62B7,$0032 Line 110: LET z=2: LET w=14: LET xx=0: GO TO 117.
  $62E9,$0027 Line 115: LET z=1: LET w=18: LET xx=1.
  $6310,$003C Line 117: GO SUB 80: POKE scr-2,w: LET x=0: LET S$="": GO SUB 510:
. RETURN.
  $634C,$000F Line 120: GO SUB 280.
  $635B,$0037 Line 125: RANDOMIZE USR ion: POKE 23658,8: LET b$=INKEY$: IF b$=""
. THEN GO TO 125.
  $6392,$003E Line 130: RANDOMIZE USR iof: IF b$="M" THEN GO SUB 110: GO SUB
. 340: GO SUB 750: GO TO 590.
  $63D0,$0022 Line 140: IF b$="S" THEN GO SUB 115: GO TO 840.
  $63F2,$0023 Line 150: IF b$="E" THEN GO SUB 115: GO TO 1620.
  $6415,$0017 Line 160: IF b$="P" THEN GO SUB 300.
  $642C,$0023 Line 170: IF b$="C" THEN GO SUB 115: GO TO 1440.
  $644F,$0023 Line 180: IF b$="A" THEN GO SUB 115: GO TO 1710.
  $6472,$000F Line 190: GO TO 120.
  $6481,$006B Line 280: PRINT AT 21,0;: LET S$="  M = Message             S =
. Statement             ": GO SUB 8: GO SUB 310.
  $64EC,$006F Line 290: GO SUB 10: PRINT : LET s$="  E = Examination         C =
. Comparison            A = Arrest ": GO SUB 8: GO SUB 12: RETURN.
  $655B,$0011 Line 300: LET i=i+1.
  $656C,$002F Line 310: IF i=2 OR i=0 THEN LET i=0: GO TO 330.
  $659B,$0041 Line 320: PRINT AT 21,26;: LET s$="P = printer"+CHR$ 129: GO SUB
. 8: RETURN.
  $65DC,$003A Line 330: PRINT AT 21,26;: LET s$="P = printer": GO SUB 8: RETURN.
  $6616,$00AE Line 340: PRINT AT 2,17;: LET s$="ORIG GIE CLERMONT-FD": GO SUB 8:
. PRINT AT 3,17;: LET s$="DEST": GO SUB 8: PRINT AT 4,17;: LET
. s$="--------------------------": GO SUB 8.
  $66C4,$0033 Line 350: LET R=3: LET T=20: GO SUB 20: LET c$=b$: LET r$="".
  $66F7,$001B Line 370: LET R=5: LET T=17.
  $6712,$0025 Line 380: GO SUB 20: LET r$=r$+B$: LET R=R+1.
  $6737,$001B Line 390: IF R=12 THEN GO TO 410.
  $6752,$001D Line 400: IF O$<>CHR$ 13 THEN GO TO 380.
  $676F,$002E Line 410: PRINT AT R,T;: LET S$=".STOP.": GO SUB 8: LET b$=r$:
. RETURN.
  $679D,$002D Line 510: LET x=x OR xx: IF x=1 THEN LET x=0: GO TO 540.
  $67CA,$0043 Line 520: LET x$=CHR$ 130+CHR$ 131: LET y$=CHR$ 132+CHR$ 133: LET
. X=1.
N $680D Line 530 makes the sound of the terminal printing a line, prints "s$",
. then scrolls the paper up with #SIDNEY$FBFE(Scroll Window).
N $680D #HTML(#AUDIO0(noise.wav)(#INCLUDE(Noise)))
  $680D,$003F Line 530: RANDOMIZE USR noi: PRINT AT 19,2;: RANDOMIZE USR prn:
. POKE scr-5,8: RANDOMIZE USR scr.
  $684C,$0013 Line 532: IF i=1 THEN LPRINT s$.
  $685F,$0053 Line 535: IF xx=0 THEN PRINT AT 19,1;: LET s$=x$: RANDOMIZE USR
. prn: PRINT AT 19,14;: LET s$=y$: RANDOMIZE USR prn.
  $68B2,$0006 Line 537: RETURN.
  $68B8,$0035 Line 540: LET x$=CHR$ 128+" ": LET y$=" "+CHR$ 129: GO TO 530.
N $68ED Line 570 makes the same sound for a blank line.
N $68ED #HTML(#AUDIO0(noise.wav)(#INCLUDE(Noise)))
  $68ED,$0023 Line 570: RANDOMIZE USR noi: FOR u=1 TO 10: NEXT u: RETURN.
  $6910,$0012 Line 590: REM FOR t=1 TO 1000: NEXT t.
  $6922,$0024 Line 600: IF a(30)=1 THEN GO TO 650.
  $6946,$0038 Line 610: IF a(31)=1 OR a(39)=1 THEN GO TO 680.
  $697E,$0024 Line 620: IF a(32)=1 THEN GO TO 700.
  $69A2,$0024 Line 630: IF a(33)=1 THEN GO TO 720.
  $69C6,$0029 Line 640: LET s$="ADDRESSEE NOT KNOWN": GO TO 670.
  $69EF,$0050 Line 650: IF A(34)=1 AND A(18)=1 THEN GO SUB 730: RESTORE 2530: GO
. TO 1430.
  $6A3F,$0023 Line 660: LET s$="ADDRESSEE NOT APPLICABLE".
  $6A62,$0032 Line 670: GO SUB 560: GO SUB 510: LET S$=".STOP.": GO SUB 510.
  $6A94,$0021 Line 675: LET s$="": GO SUB 510: GO TO 120.
  $6AB5,$0059 Line 680: IF a(34)=1 THEN LET b$="Hey, Boss, aren't you/ awake yet
. ?": GO SUB 1391: GO TO 675.
  $6B0E,$0063 Line 690: IF a(17)=1 AND a(18)=1 THEN LET c$="GIE ST-CHELY": GO
. SUB 730: RESTORE 2550: GO TO 1430.
  $6B71,$0024 Line 700: IF a(36)=0 THEN GO TO 660.
  $6B95,$00CC Line 710: IF ((a(17)=1 AND a(18)=1) OR a(19)=1) THEN LET id=1:
. POKE ins-3,17: LET z=33: GO SUB 80: POKE ins-3,24: LET z=32: GO SUB 80: GO SUB
. 730: RESTORE 2520: GO TO 1430.
  $6C61,$0050 Line 720: IF a(34)=1 AND a(18)=1 THEN GO SUB 730: RESTORE 2540: GO
. TO 1430.
  $6CB1,$000F Line 725: GO TO 660.
  $6CC0,$0058 Line 730: LET s$="ORIG "+C$: GO SUB 510: LET s$="DEST GIE
. CLERMONT-FD": GO SUB 510: LET s$="": GO SUB 510: RETURN.
  $6D18,$0018 Line 740: LET s$="": GO SUB 510: RETURN.
  $6D30,$002F Line 750: RANDOMIZE USR iof: FOR t=1 TO 39: LET a(t)=0: NEXT t.
  $6D5F,$0016 Line 755: IF b$="" THEN GO TO 790.
  $6D75,$0010 Line 758: RESTORE 2140.
  $6D85,$000F Line 760: LET T=1.
N $6D94 Lines 765, 805 and 1392 search "b$" for "z$" with #SIDNEY$FEC9(Match
. String).
  $6D94,$0010 Line 765: READ z$: LET P=USR ist.
  $6DA4,$001D Line 770: IF p>0 THEN LET a(t)=1.
  $6DC1,$0028 Line 780: LET t=t+1: IF t<=25 THEN GO TO 765.
  $6DE9,$0016 Line 790: IF c$="" THEN GO TO 830.
  $6DFF,$0017 Line 795: RESTORE 2150: LET b$=c$.
  $6E16,$0010 Line 800: LET t=26.
  $6E26,$0010 Line 805: READ z$: LET P=USR ist.
  $6E36,$001D Line 810: IF p>0 THEN LET a(t)=1.
  $6E53,$0028 Line 820: LET t=t+1: IF t<=39 THEN GO TO 805.
  $6E7B,$000C Line 830: RANDOMIZE USR ion: RETURN.
  $6E87,$0090 Line 840: LET v$="       STATEMENT": GO SUB 10: PRINT AT 21,0;:
. LET r=22: LET t=1: LET s$="Whose statement ?": GO SUB 8: GO SUB 20: LET r$=b$:
. GO SUB 14.
  $6F17,$0083 Line 850: GO SUB 10: PRINT AT 21,0;: LET s$="Where can this person
. be found ?": GO SUB 8: GO SUB 20: LET c$=b$: GO SUB 14: LET b$=r$: GO SUB 750.
  $6F9A,$0049 Line 860: IF a(1)=0 AND a(2)=0 AND a(3)=0 THEN GO TO 890.
  $6FE3,$0026 Line 865: LET z=41: RESTORE 1870: GO SUB 30.
  $7009,$0035 Line 870: IF pa>0 THEN LET jea=2: RESTORE 1900: GO TO 1430.
  $703E,$0028 Line 880: RESTORE 1880: GO SUB 1390: GO TO 1430.
  $7066,$004C Line 890: IF (a(4)=0 AND a(5)=0) OR a(27)=0 THEN GO TO 940.
  $70B2,$0032 Line 900: LET z=42: LET re=1: RESTORE 1910: GO SUB 30.
  $70E4,$0029 Line 910: IF pho=0 THEN RESTORE 1920: GO TO 1430.
  $710D,$0028 Line 920: LET re=2: RESTORE 1930: GO TO 1430.
  $7135,$0062 Line 940: IF ((a(6)=0 OR a(7)=0) AND a(8)=0) OR a(26)=0 THEN GO TO
. 1010.
  $7197,$0026 Line 945: LET z=37: RESTORE 1940: GO SUB 30.
  $71BD,$0034 Line 950: IF mar=1 AND sy=2 THEN RESTORE 2130: GO TO 1430.
  $71F1,$0036 Line 960: IF mar=0 THEN LET mar=1: RESTORE 1950: GO TO 1430.
  $7227,$0028 Line 970: IF de=1 THEN RESTORE 1970: GO SUB 1390.
  $724F,$0028 Line 980: IF re=2 THEN RESTORE 1980: GO TO 1430.
  $7277,$0028 Line 990: IF re=1 THEN RESTORE 1990: GO SUB 1390.
  $729F,$001C Line 1000: RESTORE 1960: GO TO 1430.
  $72BB,$0063 Line 1010: IF (a(10)=0 AND (a(9)=0 OR a(7)=0)) OR a(26)=0 THEN GO
. TO 1060.
  $731E,$0027 Line 1015: LET z=34: RESTORE 2000: GO SUB 30.
  $7345,$0034 Line 1020: IF sy=0 THEN LET sy=1: RESTORE 2010: GO TO 1430.
  $7379,$003F Line 1030: IF re=2 AND pe=2 THEN LET sy=2: RESTORE 2030: GO SUB
. 1390.
  $73B8,$0033 Line 1040: IF re=2 AND pe<2 THEN RESTORE 2020: GO SUB 1390.
  $73EB,$001C Line 1050: RESTORE 2380: GO TO 1430.
  $7407,$004F Line 1060: IF (a(13)=0 AND a(14)=0) OR a(29)=0 THEN GO TO 1140.
  $7456,$0026 Line 1065: LET z=43: RESTORE 2260: GO SUB 30.
  $747C,$005B Line 1070: IF pa>4 AND tin>4 AND gagne=1 THEN LET tin=6: RESTORE
. 2330: GO SUB 1390: GO TO 1430.
  $74D7,$005A Line 1080: IF do2=1 AND em1=1 AND ba2=1 AND tin>3 THEN LET tin=5:
. RESTORE 2320: GO TO 1430.
  $7531,$0035 Line 1090: IF pa>0 THEN LET tin=4: RESTORE 2310: GO TO 1430.
  $7566,$0036 Line 1100: IF tin=0 THEN LET tin=1: RESTORE 2270: GO TO 1430.
  $759C,$0035 Line 1110: IF lu=3 THEN LET tin=3: RESTORE 2300: GO TO 1430.
  $75D1,$0035 Line 1120: IF lu=2 THEN LET tin=2: RESTORE 2280: GO TO 1430.
  $7606,$001C Line 1130: RESTORE 2290: GO TO 1430.
  $7622,$0039 Line 1140: IF A(15)=0 OR A(28)=0 THEN GO TO 1170.
  $765B,$0026 Line 1145: LET z=38: RESTORE 2040: GO SUB 30.
  $7681,$0034 Line 1150: IF de=0 THEN LET de=1: RESTORE 2050: GO TO 1430.
  $76B5,$0028 Line 1160: IF de=1 THEN RESTORE 2060: GO TO 1430.
  $76DD,$004E Line 1170: IF A(12)=0 AND (a(11)=0 OR a(7)=0) THEN GO TO 1220.
  $772B,$0026 Line 1175: LET z=35: RESTORE 2350: GO SUB 30.
  $7751,$0034 Line 1180: IF lu=0 THEN LET lu=1: RESTORE 2360: GO TO 1430.
  $7785,$0035 Line 1190: IF tin=1 THEN LET lu=2: RESTORE 2370: GO TO 1430.
  $77BA,$0035 Line 1200: IF tin=2 THEN LET lu=3: RESTORE 2390: GO TO 1430.
  $77EF,$001C Line 1210: RESTORE 2380: GO TO 1430.
  $780B,$005A Line 1220: IF (a(17)=0 AND a(18)=0) OR a(35)=0 OR id=0 THEN GO TO
. 1300.
  $7865,$0026 Line 1225: LET z=32: RESTORE 2160: GO SUB 30.
  $788B,$001D Line 1230: IF tin<=5 THEN GO TO 1250.
  $78A8,$0034 Line 1235: LET pa=6: RESTORE 2220: GO SUB 1390: GO SUB 1390.
  $78DC,$001D Line 1240: LET o$=INKEY$: IF o$="" THEN GO TO 1240.
  $78F9,$0034 Line 1245: GO SUB 1350: RESTORE 2240: GO SUB 1390: GO TO 1430.
  $792D,$0034 Line 1250: IF pa=0 THEN LET pa=1: RESTORE 2170: GO TO 1430.
  $7961,$0035 Line 1260: IF ba1=1 THEN LET pa=5: RESTORE 2210: GO SUB 1390.
  $7996,$0029 Line 1270: IF em1=1 THEN RESTORE 2190: GO SUB 1390.
  $79BF,$0029 Line 1280: IF do2=1 THEN RESTORE 2200: GO SUB 1390.
  $79E8,$001C Line 1290: RESTORE 2180: GO TO 1430.
  $7A04,$0063 Line 1300: IF (a(20)=0 AND a(21)=0 AND a(22)=0) OR a(26)=0 THEN GO
. TO 1330.
  $7A67,$0026 Line 1305: LET z=36: RESTORE 2070: GO SUB 30.
  $7A8D,$003F Line 1310: IF pe>0 AND re=2 THEN LET pe=2: RESTORE 2090: GO TO
. 1430.
  $7ACC,$0028 Line 1320: LET pe=1: RESTORE 2080: GO TO 1430.
  $7AF4,$004E Line 1330: IF (a(24)=0 AND a(25)=0) OR a(26)=0 THEN GO TO 120.
  $7B42,$0041 Line 1335: LET z=31: LET he=he+1: RESTORE 2100: GO SUB 30: GO SUB
. 1390.
  $7B83,$0028 Line 1340: IF he>1 THEN RESTORE 2120: GO SUB 1390.
  $7BAB,$000F Line 1345: GO TO 120.
  $7BBA,$0006 Line 1350: RETURN.
  $7BC0,$0036 Line 1360: LET s$="Department of    NATIONAL POLICE": GO SUB 510.
  $7BF6,$0055 Line 1370: LET s$="Research            ---------": GO SUB 510: LET
. s$="CLERMONT     "+v$: GO SUB 510.
  $7C4B,$0035 Line 1380: LET s$="--------            ---------": GO SUB 510:
. RETURN.
  $7C80,$0008 Line 1390: READ b$.
  $7C88,$000C Line 1391: LET Z$="/".
  $7C94,$0023 Line 1392: LET p=USR ist: IF p=0 THEN GO TO 1400.
  $7CB7,$0049 Line 1396: LET t$=b$(p+1 TO ): LET b$=b$( TO p-1): GO SUB 1400:
. LET b$=t$: GO TO 1392.
  $7D00,$000B Line 1400: LET b=LEN b$.
  $7D0B,$002D Line 1401: LET w1=2*w-4: LET b1=b-w1*(INT (b/w1)).
  $7D38,$0022 Line 1402: IF b=0 THEN LET s$=b$: GO TO 1414.
  $7D5A,$001D Line 1403: IF b<w1 THEN LET s$=b$: GO TO 1413.
  $7D77,$0023 Line 1404: LET t=0: LET t1=INT (b/w1)-1.
  $7D9A,$0028 Line 1406: LET s$=b$(w1*t+1 TO w1*(t+1)).
  $7DC2,$0028 Line 1407: IF s$( TO 1)=" " THEN LET s$=s$(2 TO ).
  $7DEA,$000F Line 1408: GO SUB 510.
  $7DF9,$0023 Line 1409: LET t=t+1: IF t<=t1 THEN GO TO 1406.
  $7E1C,$001C Line 1410: IF b1=0 THEN GO TO 1420.
  $7E38,$001A Line 1412: LET s$=b$(w1*t+1 TO ).
  $7E52,$0028 Line 1413: IF s$( TO 1)=" " THEN LET s$=s$(2 TO ).
  $7E7A,$000F Line 1414: GO SUB 510.
  $7E89,$0006 Line 1420: RETURN.
  $7E8F,$001B Line 1430: GO SUB 1390: GO TO 120.
  $7EAA,$00A0 Line 1440: GO SUB 14: GO SUB 10: PRINT AT 21,0;: LET
. s$="Correlation of evidence with whom ?": GO SUB 8: LET r=22: LET t=1: GO SUB
. 20: LET c$="": GO SUB 14: GO SUB 750.
  $7F4A,$0046 Line 1450: IF (a(17)=1 OR a(18)=1) AND pa>0 THEN GO TO 1470.
  $7F90,$0047 Line 1460: IF (a(14)=1 OR a(13)=1) AND tin>0 THEN GO TO 1560.
  $7FD7,$0010 Line 1465: GO TO 1600.
  $7FE7,$0028 Line 1470: RESTORE 2400: GO SUB 1390: GO SUB 1390.
  $800F,$0036 Line 1480: IF jea=2 THEN LET rec=1: RESTORE 2420: GO SUB 1390.
  $8045,$0035 Line 1490: IF do=1 THEN LET do1=1: RESTORE 2430: GO SUB 1390.
  $807A,$0029 Line 1500: IF do2=1 THEN RESTORE 2440: GO SUB 1390.
  $80A3,$0035 Line 1510: IF em=1 THEN LET em1=1: RESTORE 2450: GO SUB 1390.
  $80D8,$0028 Line 1520: IF ca=1 THEN RESTORE 2460: GO SUB 1390.
  $8100,$0036 Line 1530: IF tin>3 THEN LET ba1=1: RESTORE 2470: GO SUB 1390.
  $8136,$005B Line 1540: IF rec=1 AND do1=1 AND do2=1 AND em1=1 AND ca=1 AND
. ba1=1 THEN LET gagne=1.
  $8191,$000F Line 1550: GO TO 120.
  $81A0,$0028 Line 1560: RESTORE 2480: GO SUB 1390: GO SUB 1390.
  $81C8,$0043 Line 1570: IF tin1=1 AND ba1=1 THEN LET ba2=1: RESTORE 2510: GO
. SUB 1390.
  $820B,$0036 Line 1580: IF pa>0 THEN LET tin1=1: RESTORE 2500: GO SUB 1390.
  $8241,$000F Line 1590: GO TO 120.
  $8250,$0045 Line 1600: GO SUB 10: PRINT AT 21,0;: LET s$="Of no interest.": GO
. SUB 8.
  $8295,$0084 Line 1610: GO SUB 10: LET s$="NEXT==>": PRINT AT 22,28;: GO SUB 8:
. GO SUB 12: FOR R=1 TO 60: NEXT R: RANDOMIZE USR ion: PAUSE 100: PAUSE 0: GO TO
. 120.
  $8319,$0090 Line 1620: GO SUB 14: GO SUB 10: PRINT AT 21,0;: LET s$="Which
. examination ?": GO SUB 8: LET r=22: LET t=1: GO SUB 20: LET c$=b$: GO SUB 14:
. GO SUB 750.
  $83A9,$0038 Line 1630: IF a(37)=1 AND a(7)=1 THEN GO TO 1650.
  $83E1,$0025 Line 1640: IF a(38)=1 THEN GO TO 1660.
  $8406,$0010 Line 1645: GO TO 1600.
  $8416,$0057 Line 1650: LET v$="        AUTOPSY": LET aut=1: GO SUB 1360:
. RESTORE 1810: GO SUB 1390: GO TO 1430.
  $846D,$003F Line 1660: LET v$="      BALLISTICS": GO SUB 1360: RESTORE 1830:
. GO SUB 1390.
  $84AC,$0029 Line 1670: IF aut=1 THEN RESTORE 1840: GO SUB 1390.
  $84D5,$0034 Line 1680: IF do=1 AND do1=0 THEN RESTORE 1850: GO SUB 1390.
  $8509,$0036 Line 1690: IF do1=1 THEN LET do2=1: RESTORE 1860: GO SUB 1390.
  $853F,$000F Line 1700: GO TO 120.
  $854E,$00C2 Line 1710: GO SUB 14: GO SUB 10: PRINT AT 21,0;: LET s$="Who do
. you want to arrest ?": GO SUB 8: LET r=22: LET t=1: GO SUB 20: LET c$="": GO
. SUB 14: GO SUB 750: LET ga=0: GO SUB 10: PRINT AT 21,0;.
  $8610,$004A Line 1720: IF (a(17)=1 OR a(18)=1) AND pa=6 THEN LET ga=ga+10.
  $865A,$004B Line 1730: IF (a(13)=1 OR a(14)=1) AND tin=6 THEN LET ga=ga+10.
  $86A5,$0013 Line 1740: GO TO 1750+ga.
  $86B8,$009E Line 1750: LET s$="You lack enough evidence to support your
. suspicions.": GO SUB 8: PRINT : LET s$="A miscarriage of justice would be
. unforgiveable.": GO SUB 8: GO TO 1610.
  $8756,$0042 Line 1760: LET s$="This arrest is not sufficient.": GO SUB 8: GO
. TO 1610.
  $8798,$0059 Line 1770: GO SUB 115: LET v$="    CONGRATULATIONS": GO SUB 1360:
. RESTORE 2560: GO SUB 1390: GO SUB 1390.
  $87F1,$000F Line 1800: GO TO 120.
  $8800,$00D7 Line 1810: DATA "/The victim, James Sidney, died/from perforation
. of the cranium/ and partial destruction of the/ brain. The projectile pierced/
. the front and exited close to/ the Rachidean Bulb./ - Death was
. instantaneous.".
  $88D7,$0094 Line 1820: DATA "The absence of burn marks and/powder traces
. around the entry/point indicate that the bullet/was fired from a distance
. in/excess of 5 metres.".
  $896B,$0089 Line 1830: DATA "/From the information we have we/are able to
. deduce that the/shot was fired from the fourth/floor flat of No. 9,
. Republic/Square.".
  $89F4,$0075 Line 1840: DATA "/The autopsy of the victim con-/cludes that it
. was a long range/shot, and our ballistic report/confirms this.".
  $8A69,$005F Line 1850: DATA "/The 7 x 64 calibre cartridge/discovered was
. fired from a/long-range, automatic weapon.".
  $8AC8,$0078 Line 1860: DATA "/The 7 x 64 calibre cartridge/found in the
. appartment was/fired from the Remington rifle/belonging to Languille.".
  $8B40,$0038 Line 1870: DATA "Jeannot Estrade,/Republic Square,/Clermont
. (63).".
  $8B78,$0047 Line 1880: DATA "/I heard a gunshot and saw a man/fall down. A few
. minutes later".
  $8BBF,$0075 Line 1890: DATA "I saw a man running from No. 9/carrying a large
. sports holdall. He ran off in the direction of/the main road.".
  $8C34,$006E Line 1900: DATA "/I am convinced that the man who/came from No. 9
. a few minutes/after the murder was Patrick/Languille.".
  $8CA2,$009D Line 1910: DATA "Robert Renard,/336 Blatin Street,/Clermont
. (63)//- Private Detective//- Mr Sidney hired me to watch/his wife as he
. suspected her/of being unfaithful.".
  $8D3F,$0042 Line 1920: DATA "Up till now, I have been unable/to confirm his
. suspicions.".
  $8D81,$0046 Line 1930: DATA "I took the picture you found./It is Mrs Sidney
. with her lover.".
  $8DC7,$0044 Line 1940: DATA "Marianne Sidney (nee Dupuis),/St James
. Square,/Clermont (63)".
  $8E0B,$0080 Line 1950: DATA "/I don't know who could have/murdered my husband,
. or why./He was on his way to work when/it happened. He had no enemies.".
  $8E8B,$0067 Line 1960: DATA "/I have nothing more to add, and/I am very tired
. since my/husband's death. Please don't/insist.".
  $8EF2,$003A Line 1970: DATA "/I asked my husband for a/divorce, but he
. refused.".
  $8F2C,$0077 Line 1980: DATA "/This photo doesn't bother me at/all. It's easy
. to see that/this young lady has long hair,/while mine is short.".
  $8FA3,$004C Line 1990: DATA "/I ignored the fact that my/husband hired a
. private eye to/watch me.".
  $8FEF,$0035 Line 2000: DATA "Sylvie Sidney,/St James Square,/Clermont (63)".
  $9024,$0082 Line 2010: DATA "/I can't believe that my father/has been
. murdered, he was such/a quiet man. All he wanted was/to have a happy family
. life.".
  $90A6,$0042 Line 2020: DATA "/I don't recognise the people in/silhouette in
. this photo.".
  $90E8,$0052 Line 2030: DATA "/In this photo I recognise my/mother with a
. family friend,/Tino di Nallo.".
  $913A,$003A Line 2040: DATA "Hubert Decol, Solicitor,/Jade Place,/Clermont
. (63)".
  $9174,$006F Line 2050: DATA "/Mr Sidney placed his divorce/file with me. It
. was suggested/by his wife and he asked me/to draw it up.".
  $91E3,$0054 Line 2060: DATA "/I think Mr Sidney wanted to hire/a private
. detective, but I/don't know why.".
  $9237,$0042 Line 2070: DATA "Peggy Gachet, house keeper,/St James
. Square,/Clermont (63)".
  $9279,$007A Line 2080: DATA "/I have been in service for over/a year with the
. Sidney family/and I can't see anyone wanting/to kill my employer.".
  $92F3,$0059 Line 2090: DATA "/It could be Mrs Sidney in this/photo, because
. she has recently/had her hair cut.".
  $934C,$003F Line 2100: DATA "Henri Lajoie, caretaker,/St James
. Square,/Clermont (63)".
  $938B,$0066 Line 2110: DATA "/Mr Sidney was a quiet man who/always gave me a
. tip when I/called a cab for him from my/house.".
  $93F1,$0058 Line 2120: DATA "The day before yesterday he/called a cab to take
. him to/Blatin Street, Clermont.".
  $9449,$00A3 Line 2130: DATA "/I have seen Tino di Nallo quite/often during the
. last six/months, but this has nothing/to do with my husband's death./Tino
. lives in Dores Square,/Cournon.".
  $94EC,$004F Line 2140: DATA
. "WITNESS","JEANNOT","ESTRADE","RENARD","ROBERT","MRS","SIDNEY","MARIANNE".
  $953B,$005F Line 2141: DATA
. "DAUGHTER","SYLVIE","SON","LUDOVIC","TINO","NALLO","DECOL","HUBERT","PATRICK",
. "LANGUILLE".
  $959A,$0047 Line 2142: DATA
. "SERGEANT","PEGGY","GACHET","SERVANT","SEEK","LAJOIE","CARETAKER".
  $95E1,$0075 Line 2150: DATA
. "JAMES","BLATIN","JADE","DORES","CIAT","GIE","CRRJ","BDRJ","CLERMONT","CHELY",
. "LYON","AUTOPSY","BALLISTIC","DG".
  $9656,$0048 Line 2160: DATA "Patrick Languille, unemployed,/Hotel
. 'Gevaudan',/St-Chely (48)".
  $969E,$0065 Line 2170: DATA "/I don't know either Tino di/Nallo or James
. Sidney./I have nothing to do with your/enquiries.".
  $9703,$0031 Line 2180: DATA "/I have nothing to say about/this affair.".
  $9734,$006F Line 2190: DATA "You tell me that you have found/my fingerprints
. on a window in/the flat  that the  shot was/fired from.".
  $97A3,$004B Line 2200: DATA "You insist that the cartridge/found in the room
. came from my/rifle.".
  $97EE,$0057 Line 2210: DATA "/I don't have to explain where/the 20,000
. francs  in my bank/account came from.".
  $9845,$00B2 Line 2220: DATA "/Since Tino has talked, I admit/it. I threw the
. Camel cigarette/butt  in  the  vase  and  the/cartridge came from my
. rifle./Tino offered me  30,000 francs/to kill Sidney.".
  $98F7,$0080 Line 2230: DATA "I was out of work so I accepted./I found an
. unoccupied flat/opposite Sidney's route to work/and broke in. Then I waited.".
  $9977,$00BD Line 2240: DATA "/With the telescopic sights on my/rifle, I had no
. trouble in/hitting  the  target  with  a/single shot.  Then I ran away/with my
. rifle in a sports bag.//I put some money in the bank".
  $9A34,$0031 Line 2250: DATA "and kept the rest handy to have/some fun.".
  $9A65,$003B Line 2260: DATA "Tino di Nallo, salesman,/Dores Square,/Cournon
. (63)".
  $9AA0,$00D2 Line 2270: DATA "/I admit having an affair with/Marianne for the
. last few/months. Since Marianne had/asked her husband for a divorce/I had no
. need to kill him. At/the time of his death I was/with some customers in
. Lyon.".
  $9B72,$004E Line 2280: DATA "/I did my National Service in/1975 with the 91st
. Division/at Clermont.".
  $9BC0,$004C Line 2290: DATA "/You have already interrogated/me and I have
. nothing further/to add.".
  $9C0C,$0056 Line 2300: DATA "/Ludovic is talking rubbish./I don't know this
. 'Sergeant' he/is talking about.".
  $9C62,$0094 Line 2310: DATA "/I have known Languille for a/long time, although
. I haven't/seen him for ages. I don't see/how he could be involved in/the
. murder of Sidney.".
  $9CF6,$0086 Line 2320: DATA "/A short time before the murder/I had 30,000
. francs in my/account, but I had some/gambling debts that I don't/wish to
. discuss.".
  $9D7C,$00BB Line 2330: DATA "/I was responsible for the murder/of Marianne's
. husband./He didn't want the divorce to/take place so I decided to kill/him. I
. contacted Patrick who/had often told me that he would".
  $9E37,$007D Line 2340: DATA "kill anyone for enough money./I gave him 30,000
. francs to/kill Sidney on the day I was in/Lyon. Which is what he did.".
  $9EB4,$003F Line 2350: DATA "Ludovic Sidney, student,/St James
. Square,/Clermont (63)".
  $9EF3,$0054 Line 2360: DATA "/I can't understand why my/father has been
. killed./Perhaps it was a mistake.".
  $9F47,$009D Line 2370: DATA "/I know Tino very well, he is/quite often at the
. house. I get/on well with him, and he often/ talks about his National/ Service
. and about motorbikes.".
  $9FE4,$004B Line 2380: DATA "/I have no information which/could be of any use
. in your/enquiries.".
  $A02F,$007F Line 2390: DATA "/One day Tino told me about a/friend of his from
. the/ Regiment, called 'Sergeant'./He was the best shot in the/Company.".
  $A0AE,$0032 Line 2400: DATA "/   COMPARISON WITH/   PATRICK LANGUILLE./".
  $A0E0,$0038 Line 2410: DATA "HE SERVED IN THE SAME REGIMENT/AS TINO DI
. NALLO.".
  $A118,$0037 Line 2420: DATA "HE HAS BEEN IDENTIFIED BY THE/WITNESS, ESTRADE.".
  $A14F,$0036 Line 2430: DATA "HE OWNS AN AUTOMATIC  7 X 64/ REMINGTON RIFLE.".
  $A185,$0058 Line 2440: DATA "THE BALLISTIC REPORT CONFIRMS/THAT IT IS THE
. WEAPON USED IN/THE SIDNEY SHOOTING.".
  $A1DD,$003F Line 2450: DATA "HIS FINGERPRINTS CORRESPOND TO/THOSE FOUND IN THE
. FLAT.".
  $A21C,$0023 Line 2460: DATA "HE SMOKES CAMEL CIGARETTES.".
  $A23F,$004A Line 2470: DATA "ON THE 24TH SEPTEMBER HE PAID/20,000 FRANCS INTO
. HIS BANK/ACCOUNT.".
  $A289,$0027 Line 2480: DATA "COMPARISON WITH TINO DI NALLO./".
  $A2B0,$0031 Line 2490: DATA "AT THE TIME OF THE MURDER HE WAS/IN LYON.".
  $A2E1,$0030 Line 2500: DATA "HE WAS A ROOM-MATE OF PATRICK/LANGUILLE.".
  $A311,$0059 Line 2510: DATA "HE WITHDREW 30,000 FRANCS IN/CASH FROM HIS BANK
. ACCOUNT ON/THE 20TH OF SEPTEMBER.".
  $A36A,$00A6 Line 2520: DATA "PATRICK LANGUILLE, A.K.A/SERGEANT, SENTENCED
. TO/ONE YEAR IMPRISONMENT/FOR THE ILLEGAL POSSESS-/ION OF ARMS (4TH/CATEGORY),
. AFFAIR DEALT/WITH BY CIAT CLERMONT.".
  $A410,$0095 Line 2530: DATA "PATRICK LANGUILLE WAS/DETAINED FOR
. STREET/FIGHTING. HE WAS FOUND/TO BE CARRYING A 357/MAGNUM AND HE
. NEVER/REVEALED WHERE HE GOT/THE GUN FROM.".
  $A4A5,$0040 Line 2540: DATA "PATRICK LANGUILLE IS NOT/WANTED BY ANY FORCE
. AT/PRESENT.".
  $A4E5,$0099 Line 2550: DATA "OUR UNIT HAS JUST QUEST-/IONED PATRICK
. LANGUILLE/WHILE CARRYING OUT A/ROUTINE TRAFFIC ENQUIRY./HE IS AVAILABLE AT
. OUR/STATION IF YOU REQUIRE/HIM.".
  $A57E,$00A8 Line 2560: DATA "The author congratulates you on solving this
. mystery. You showed perseverance, intelligence, and an ability for police work
. in  clearing up 'The Sidney Affair'.".
  $A626,$003D Line 2570: DATA "/You will now be promoted - Ready for your next
. case.".
  $A663,$0055 Line 3000: LET s$="": LET Z$="": LET B$="": LET C$="": LET t=0:
. LET zz=t: LET i=t: LET pho=t: LET em=t: LET me=t: LET ca=t: LET do=t.
N $A6B8 Line 3010 sets the names which the rest of the program uses for the
. machine code loaded with part 1:
. #LIST
. { "ins": #SIDNEY$FB09(Display Frame) }
. { "noi": #SIDNEY$FBC7(Make Noise) }
. { "scr": #SIDNEY$FBFE(Scroll Window) }
. { "prn": #SIDNEY$FC86(Print String) }
. { "iof": #SIDNEY$FF53(Disable Interrupts) }
. { "ion": #SIDNEY$FF55(Enable Interrupts) }
. { "par": the evidence flags in #SIDNEY$FF76(Temporary Storage) }
. { "ist": #SIDNEY$FEC9(Match String) }
. LIST#
  $A6B8,$008C Line 3010: LET ins=64265: LET noi=64455: LET scr=64510: LET
. prn=64646: LET iof=65363: LET ion=65365: LET par=65400: LET ist=65225.
  $A744,$0030 Line 3020: LET pa=t: LET mar=t: LET sy=t: LET de=t: LET re=t: LET
. pe=t: LET tin=t.
  $A774,$0036 Line 3030: LET gagne=t: LET do1=t: LET do2=t: LET em1=t: LET
. ba1=t: LET ba2=t: LET lu=t.
  $A7AA,$0033 Line 3040: LET id=t: LET he=t: LET jea=t: LET rec=t: LET tin1=t:
. LET aut=0.
  $A7DD,$003C Line 3050: POKE 23624,BIN 00111000: INK 0: PAPER 7: BRIGHT 0.
N $A819 Line 3060 sets the window used by #SIDNEY$FBFE(Scroll Window).
  $A819,$006F Line 3060: POKE SCR-6,0: POKE scr-5,8: POKE scr-4,1: POKE scr-3,0:
. POKE scr-1,159.
  $A888,$0006 Line 3070: RETURN.
N $A88E Lines 4000-4060 were used to save the game. Line 4020 saves the system
. variables along with the BASIC program, so once this has loaded BASIC carries
. on from line 4050. This calls #SIDNEY$FF64(Ignore Errors), and then line 4060
. starts the game.
  $A88E,$002E Line 4000: LET st=256*PEEK 23654 + PEEK 23653.
  $A8BC,$0020 Line 4010: SAVE " "CODE 50000,6250.
  $A8DC,$0024 Line 4020: SAVE " "CODE 23552,st-23500.
  $A900,$0012 Line 4050: RANDOMIZE USR 65380.
  $A912,$000D Line 4060: GO TO 1.

b $A91F BASIC Variables
@ $A91F label=BasicVariables
D $A91F The BASIC variables, up to #SKOOLKID$5C59(E_LINE).
  $A91F,$07,$10
  $A926,$01 End marker.

b $A927 Edit Line
@ $A927 label=EditLine
D $A927 The current BASIC edit line, from #SKOOLKID$5C59(E_LINE) up to
. #SKOOLKID$5C61(WORKSP).
  $A927,$0D

b $A934 Workspace
@ $A934 label=Workspace
D $A934 Bytes from #SKOOLKID$5C61(WORKSP) to #SKOOLKID$5C63(STKBOT).
  $A934,$0011,$10

u $A945 Unused
D $A945 Free memory between #SKOOLKID$5C65(STKEND) and the machine stack.
. #N($A948,$04,$04)-#N($A952,$04,$04) contains non-zero bytes (calculator-stack
. leftovers); the rest is free memory.
B $A945,$0001,$10
S $A946,$1A02

b $C348 Machine Stack
@ $C348 label=MachineStack
D $C348 The machine stack and the GO SUB stack, from the stack pointer up to
. #SKOOLKID$5CB2(RAMTOP).
  $C348,$08,$02

c $C350 Draw Picture
@ $C350 label=DrawPicture
D $C350 Used by the BASIC program. Draws picture number *#R$C352 from the
. picture list that starts at #R$C47C. The picture goes to the screen, or to a
. buffer when BASIC has POKEd the high bytes used by the instructions at
. #R$C3CA (pixels) and #R$C413 (attributes).
E $C350 View the equivalent code in;
. #LIST
. { #SIDNEY$8000(Draw Picture) }
. { #VERACRUZ$8000(Vera Cruz: Part 1) }
. { #VERACRUZTWO$C350 }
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
. { #SIDNEY$8002(Draw Picture Parameters) }
. { #VERACRUZ$8002(Vera Cruz: Part 1) }
. { #VERACRUZTWO$C352 }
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
. { #SIDNEY$8006(Draw Picture: Unpack) }
. { #VERACRUZ$8006(Vera Cruz: Part 1) }
. { #VERACRUZTWO$C356 }
. LIST#
N $C356 Find out where this code is in memory. The call leaves its return
. address (#R$C359) just below the stack pointer. An interrupt at this point
. would overwrite it, so BASIC calls #SIDNEY$FF53(Disable Interrupts) first
. and #SIDNEY$FF55(Enable Interrupts) afterwards.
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
  $C3CA,$02 Add the high byte of the start of the screen (#N$40). BASIC POKEs
. this byte to draw into a buffer instead.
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
  $C413,$02 #REGa=#N($58), the high byte of the start of the attribute file.
. BASIC POKEs this byte to draw into a buffer instead.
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

b $C47C Graphics: Desk
@ $C47C label=Graphics_Desk
D $C47C The desk screen drawn when "z" is #N$01 (line 115: Statement,
. Examination, Comparison and Arrest). Nothing in the game text names this
. picture.
N $C47C #PUSHS #POKES$C352,$01
. #UDGTABLE
. { =h Desk }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(desk) }
. UDGTABLE#
. #POPS
W $C47C,$02 Length of this record, less one (#N($0124,$04,$04)); the next
. record starts at #R$C5A1.
  $C47E,$01 Screen third to start at (#N$00).
  $C47F,$01 Number of thirds to draw (#N$03).
  $C480,$01 Flags (#N$01): bit 0 is set, so the pixel data is in row order.
@ $C481 label=Graphics_Desk_Pixels
  $C481,$0111,$10 Compressed pixel data.
@ $C592 label=Graphics_Desk_Attributes
  $C592,$000C,$10 Compressed attribute data.
  $C59E,$03 Never read: the attributes are complete before these bytes.

b $C5A1 Graphics: Computer Terminal
@ $C5A1 label=Graphics_ComputerTerminal
D $C5A1 The computer terminal, drawn when "z" is #N$02. Part 1 also draws this
. picture as the part 2 title screen (lines 22-24). Nothing in the game
. text names this picture.
N $C5A1 #PUSHS #POKES$C352,$02
. #UDGTABLE
. { =h Computer Terminal }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(computer-terminal) }
. UDGTABLE#
. #POPS
W $C5A1,$02 Length of this record, less one (#N($03DC,$04,$04)); the next
. record starts at #R$C97E.
  $C5A3,$01 Screen third to start at (#N$00).
  $C5A4,$01 Number of thirds to draw (#N$03).
  $C5A5,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $C5A6 label=Graphics_ComputerTerminal_Pixels
  $C5A6,$03B4,$10 Compressed pixel data.
@ $C95A label=Graphics_ComputerTerminal_Attributes
  $C95A,$0021,$10 Compressed attribute data.
  $C97B,$03 Never read: the attributes are complete before these bytes.

b $C97E Graphics: Portraits, Henri To Hubert
@ $C97E label=Graphics_PortraitsHenriToHubert
D $C97E Eight portraits, shown by frame when "z" is #N$1F-#N$26. Each is named
. by the text the game prints with it:
. #LIST
. { Frame #N$01: Henri Lajoie, caretaker (line 2100) }
. { Frame #N$02: Patrick Languille (line 2160) }
. { Frame #N$03: Patrick Languille in profile (line 710) }
. { Frame #N$04: Sylvie Sidney (line 2000) }
. { Frame #N$05: Ludovic Sidney (line 2350) }
. { Frame #N$06: Peggy Gachet, house keeper (line 2070) }
. { Frame #N$07: Marianne Sidney (line 1940) }
. { Frame #N$08: Hubert Decol, solicitor (line 2040) }
. LIST#
N $C97E #PUSHS #POKES$C352,$03
. #UDGTABLE
. { =h Portraits, Henri To Hubert }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(portraits-1) }
. UDGTABLE#
. #POPS
W $C97E,$02 Length of this record, less one (#N($0C22,$04,$04)); the next
. record starts at #R$D5A1.
  $C980,$01 Screen third to start at (#N$00).
  $C981,$01 Number of thirds to draw (#N$03).
  $C982,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $C983 label=Graphics_PortraitsHenriToHubert_Pixels
  $C983,$0BA3,$10 Compressed pixel data.
@ $D526 label=Graphics_PortraitsHenriToHubert_Attributes
  $D526,$0078,$10 Compressed attribute data.
  $D59E,$03 Never read: the attributes are complete before these bytes.

b $D5A1 Graphics: Portraits, Jeannot To Tino
@ $D5A1 label=Graphics_PortraitsJeannotToTino
D $D5A1 Three portraits, shown by frame when "z" is #N$29-#N$2B. Each is named
. by the text the game prints with it:
. #LIST
. { Frame #N$01: Jeannot Estrade (line 1870) }
. { Frame #N$02: Robert Renard (line 1910) }
. { Frame #N$03: Tino di Nallo (line 2260) }
. LIST#
N $D5A1 #PUSHS #POKES$C352,$04
. #UDGTABLE
. { =h Portraits, Jeannot To Tino }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(portraits-2) }
. UDGTABLE#
. #POPS
W $D5A1,$02 Length of this record, less one (#N($0579,$04,$04)). This is the
. last record in the list.
  $D5A3,$01 Screen third to start at (#N$00).
  $D5A4,$01 Number of thirds to draw (#N$03).
  $D5A5,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $D5A6 label=Graphics_PortraitsJeannotToTino_Pixels
  $D5A6,$0524,$10 Compressed pixel data.
@ $DACA label=Graphics_PortraitsJeannotToTino_Attributes
  $DACA,$004E,$10 Compressed attribute data.
  $DB18,$03 Never read: the attributes are complete before these bytes.

u $DB1B Last Bytes Of Code Block
D $DB1B The last bytes of the CODE block at #N($C350,$04,$04); they are not
. part of any picture record.
S $DB1B,$009F

u $DBBA Unused
S $DBBA,$0446

b $E000 Picture Buffer
@ $E000 label=PictureBuffer
D $E000 BASIC draws a picture sheet here; #SIDNEY$FB09(Display Frame) copies
. single frames from it to the screen.
S $E000,$1800 Pixels.
@ $F800 label=PictureBuffer_Attributes
S $F800,$0300 Attributes.

b $FB00 Part One Routines
@ $FB00 label=PartOneRoutines
D $FB00 Zero in the snapshot. The routines here are loaded with part 1 and are
. still in memory when part 2 starts; see #SIDNEY$FB09(Display Frame) onwards.
S $FB00,$0482

i $FF82
