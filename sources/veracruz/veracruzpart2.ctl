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
D $4000 The title card, with "Second Part" printed over it by the loader.
N $4000 #UDGTABLE
. { =h Vera Cruz Loading Screen (Part 2) }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

i $5C00

b $5CCB BASIC Program
@ $5CCB label=BasicProgram
D $5CCB The second part is also written in BASIC. See the recovered listing on
. the #LINK(Basic)(BASIC listing) page. The notes below cover the lines which
. use the machine code, and the ones which make a sound.
  $5CCB,$0019 Line 2: POKE 23659,0.
  $5CE4,$0006 Line 3: RETURN.
  $5CEA,$0050 Line 4: LET P=0: LET O=LEN B$-LEN Z$+1: LET O1=LEN Z$-1: FOR P=1
. TO O: IF B$(P TO P+O1)=Z$ THEN RETURN.
  $5D3A,$0014 Line 5: NEXT P: LET P=0: RETURN.
  $5D4E,$003A Line 6: GO SUB 4: LET P0=P: LET R$=B$: LET B$=C$: LET Z$=Y$: GO
. SUB 4: LET B$=R$: RETURN.
  $5D88,$003A Line 7: LET R$=B$: LET B$=C$: GO SUB 4: LET P0=P: LET Z$=Y$: GO
. SUB 4: LET B$=R$: RETURN.
N $5DC2 Line 8 prints "s$" in the 64-column font with #R$FD0E.
  $5DC2,$0014 Line 8: RANDOMIZE USR 64782: RETURN.
  $5DD6,$0024 Line 9: LET B$="": LET O$="": LET X$="_": GO TO 41.
  $5DFA,$0032 Line 10: LET O$=INKEY$: POKE 23658,8: IF O$="" THEN GO TO 10.
  $5E2C,$000E Line 11: GO TO 41.
  $5E3A,$002D Line 15: PRINT AT 19,2;: GO SUB 8: GO SUB 16: RETURN.
  $5E67,$0087 Line 16: POKE 64677,18: GO SUB 19: PRINT AT 19,1;: LET s$=CHR$
. 128+" ": GO SUB 8: PRINT AT 19,18;: LET s$=" "+CHR$ 129: GO SUB 8: RETURN.
  $5EEE,$002D Line 17: PRINT AT 19,2;: GO SUB 8: GO SUB 18: RETURN.
  $5F1B,$000E Line 18: GO TO 22.
N $5F29 Line 19 scrolls a window of the screen up by #N$08 pixel lines with
. #R$FCA0.
  $5F29,$006A Line 19: POKE 64674,8: POKE 64675,1: POKE 64676,0: POKE 64678,159:
. RANDOMIZE USR 64672: RETURN.
  $5F93,$0043 Line 22: IF X=0 THEN LET X$=CHR$ 130+CHR$ 131: LET Y$=CHR$
. 132+CHR$ 133.
  $5FD6,$0035 Line 23: IF X=1 THEN LET X$=CHR$ 128+" ": LET Y$=" "+CHR$ 129.
  $600B,$006F Line 24: POKE 64677,14: GO SUB 19: PRINT AT 19,1;: LET S$=X$: GO
. SUB 8: PRINT AT 19,14;: LET S$=Y$: GO SUB 8: RETURN.
  $607A,$0019 Line 25: IF Z>2 THEN GO TO 27.
N $6093 Line 26 draws picture "Z" straight to the screen with #R$C350.
  $6093,$0049 Line 26: POKE 50123,64: POKE 50196,88: POKE 50002,Z: GO TO 28.
N $60DC Line 27 splits "Z" into two digits, "Z1" and "Z2". It draws picture
. "Z1"-1 into the buffer at #R$E000 with #R$C350, then shows frame "Z2" of it
. with #R$FB00.
  $60DC,$009A Line 27: LET Z1=INT (Z/10): LET Z2=Z-(10*Z1): POKE 50123,224: POKE
. 50196,248: POKE 50002,Z1-1: GO SUB 28: POKE 64258,Z2: RANDOMIZE USR 64256:
. RETURN.
N $6176 Line 28 calls #R$C350 with interrupts disabled, using #R$FC00 and
. #R$FC02.
  $6176,$0030 Line 28: RANDOMIZE USR 64512: RANDOMIZE USR 50000: RANDOMIZE USR
. 64514: RETURN.
  $61A6,$001B Line 30: GO SUB 2000: CLS : GO SUB 2.
  $61C1,$0023 Line 40: GO SUB 970: GO SUB 50: GO TO 60.
  $61E4,$0024 Line 41: IF O$=CHR$ 13 THEN LET x$=" ": GO TO 46.
  $6208,$001C Line 42: IF O$<>CHR$ 12 THEN GO TO 44.
  $6224,$0042 Line 43: IF LEN b$>0 THEN LET B$=B$( TO (LEN (B$)-1)): LET
. s$=b$+x$+" ": GO TO 47.
  $6266,$002E Line 44: IF (O$>CHR$ 31) AND (O$<CHR$ 123) THEN LET b$=b$+o$.
  $6294,$0063 Line 45: IF (LEN B$>20 AND R=3) OR (LEN B$>26 AND R>4 AND R<19) OR
. (LEN B$>31 AND R=19) THEN LET X$="".
  $62F7,$000E Line 46: LET s$=b$+x$.
  $6305,$0051 Line 47: IF (R=3 AND T=20) OR (R>4 AND T=17) OR (R=22) THEN LET
. S$=""+s$.
N $6356 Line 48 beeps each time the text being typed is updated.
N $6356 #HTML(#AUDIO0(key-press.wav)(#INCLUDE(KeyPress)))
  $6356,$0033 Line 48: BEEP .02,10: PRINT AT R,T;: GO SUB 8: IF x$<>"_" THEN
. RETURN.
  $6389,$000E Line 49: GO TO 10.
  $6397,$0046 Line 50: LET Z=2: GO SUB 25: GO SUB 140: GO SUB 440: LET X=0: GO
. SUB 18: RETURN.
  $63DD,$0030 Line 60: POKE 23658,8: LET B$=INKEY$: IF B$="" THEN GO TO 60.
  $640D,$0037 Line 70: LET x=0: IF B$="M" THEN GO SUB 50: GO SUB 200: GO TO 460.
  $6444,$0030 Line 80: IF B$="S" THEN LET Z=1: GO SUB 25: GO TO 780.
  $6474,$0018 Line 90: IF B$="E" THEN GO TO 1330.
  $648C,$0017 Line 100: IF B$="P" THEN GO SUB 160.
  $64A3,$0018 Line 110: IF B$="C" THEN GO TO 1060.
  $64BB,$0018 Line 120: IF B$="A" THEN GO TO 1400.
  $64D3,$000E Line 130: GO TO 60.
  $64E1,$005E Line 140: PRINT AT 21,0;: LET S$="  M = Message             S =
. Statement": GO SUB 8: GO SUB 170.
  $653F,$006C Line 150: GO SUB 2: PRINT : LET S$="  E = Examination         C =
. Comparison            A = Arrest": GO SUB 8: GO SUB 3.
  $65AB,$0006 Line 155: RETURN.
  $65B1,$0011 Line 160: LET I=I+1.
  $65C2,$002F Line 170: IF I=2 OR I=0 THEN LET I=0: GO TO 190.
  $65F1,$0043 Line 180: PRINT AT 21,26;: LET S$="P = printer"+CHR$ 129: GO SUB
. 8: RETURN.
  $6634,$003A Line 190: PRINT AT 21,26;: LET S$="P = printer": GO SUB 8: RETURN.
  $666E,$00B1 Line 200: PRINT AT 2,17;: LET S$="ORIG  GIE ST-ETIENNE": GO SUB 8:
. PRINT AT 3,17;: LET S$="DEST": GO SUB 8: PRINT AT 4,17;: LET S$="
. --------------------------": GO SUB 8.
  $671F,$0032 Line 210: LET R=3: LET T=20: GO SUB 9: LET R$=B$: LET C$="".
  $6751,$0010 Line 215: GO SUB 2200.
  $6761,$001B Line 220: LET R=5: LET T=17.
  $677C,$0024 Line 230: GO SUB 9: LET C$=C$+B$: LET R=R+1.
  $67A0,$001B Line 240: IF R=12 THEN GO TO 260.
  $67BB,$001D Line 250: IF O$<>CHR$ 13 THEN GO TO 230.
  $67D8,$002E Line 260: PRINT AT R,T;: LET S$=".STOP.": GO SUB 8: LET B$=R$:
. RETURN.
  $6806,$001A Line 380: IF X=1 THEN GO TO 410.
  $6820,$002F Line 390: LET X=1: LET S$=A$: GO SUB 17: IF I=1 THEN LPRINT a$.
  $684F,$0006 Line 400: RETURN.
  $6855,$002F Line 410: LET X=0: LET S$=A$: GO SUB 17: IF I=1 THEN LPRINT a$.
  $6884,$0006 Line 420: RETURN.
N $688A Line 430 makes the sound of the terminal printing a line of a message.
N $688A #HTML(#AUDIO0(print-line.wav)(#INCLUDE(PrintLine)))
  $688A,$0034 Line 430: FOR J=1 TO 30: BEEP 0.005,-12: NEXT J: RETURN.
N $68BE Line 440 makes the sound of the terminal printing a blank line.
N $68BE #HTML(#AUDIO0(print-blank-line.wav)(#INCLUDE(PrintBlankLine)))
  $68BE,$0033 Line 440: FOR J=1 TO 10: BEEP 0.005,-5: NEXT J: RETURN.
  $68F1,$000E Line 450: PAUSE 60.
  $68FF,$002E Line 460: LET Z$="CIAT": GO SUB 4: IF P>0 THEN GO TO 530.
  $692D,$002D Line 470: LET Z$="GIE": GO SUB 4: IF P>0 THEN GO TO 580.
  $695A,$002E Line 480: LET Z$="PREF": GO SUB 4: IF P>0 THEN GO TO 620.
  $6988,$002E Line 490: LET Z$="CRRJ": GO SUB 4: IF P>0 THEN GO TO 640.
  $69B6,$002E Line 500: LET Z$="BDRJ": GO SUB 4: IF P>0 THEN GO TO 730.
  $69E4,$002E Line 510: LET Z$="PRIS": GO SUB 4: IF P>0 THEN GO TO 740.
  $6A12,$0034 Line 520: LET X=0: LET A$="ADDRESSEE NOT KNOWN": GO TO 570.
  $6A46,$0072 Line 530: LET Z$="TIE": LET Y$="ELR": GO SUB 6: IF P>0 AND P0>0
. THEN GO SUB 750: LET P1=1: RESTORE 1660: GO SUB 1050: GO TO 760.
  $6AB8,$0065 Line 540: LET Z$="YO": LET Y$="ANC": GO SUB 6: IF P>0 AND P0>0
. THEN GO SUB 750: RESTORE 1560: GO SUB 1050: GO TO 760.
  $6B1D,$0066 Line 550: LET Z$="ARI": LET Y$="LIP": GO SUB 6: IF P>0 AND P0>0
. THEN GO SUB 750: RESTORE 1790: GO SUB 1050: GO TO 760.
  $6B83,$002E Line 560: LET X=0: LET A$="ADDRESSEE NOT APPLICABLE".
  $6BB1,$0064 Line 570: GO SUB 430: GO SUB 380: LET A$=".STOP.": GO SUB 430: GO
. SUB 380: LET A$="": GO SUB 440: GO SUB 380: GO TO 60.
  $6C15,$004E Line 580: LET Z$="TIE": GO SUB 4: IF P>0 THEN LET X=0: LET
. A$="WAKE UP, CHIEF!": GO TO 570.
  $6C63,$0066 Line 590: LET Z$="ONT": LET Y$="WAL": GO SUB 6: IF P>0 AND P0>0
. THEN GO SUB 750: RESTORE 1580: GO SUB 1050: GO TO 760.
  $6CC9,$0065 Line 600: LET Z$="ALM": LET Y$="ZI": GO SUB 6: IF P>0 AND P0>0
. THEN GO SUB 750: RESTORE 1720: GO SUB 1050: GO TO 760.
  $6D2E,$005C Line 610: LET Z$="CLE": GO SUB 4: IF P>0 THEN GO SUB 750: LET
. AR=1: RESTORE 1530: GO SUB 1050: GO TO 760.
  $6D8A,$000F Line 615: GO TO 560.
  $6D99,$006E Line 620: LET Z$="TIE": LET Y$="6151 SZ 42": GO SUB 6: IF P>0 AND
. P0>0 THEN GO SUB 750: RESTORE 1450: GO SUB 1050: GO TO 760.
  $6E07,$0079 Line 630: LET Z$="YO": LET Y$="9111 CD 69": GO SUB 6: IF P>0 AND
. P0>0 THEN GO SUB 750: LET ID=1: RESTORE 1460: GO SUB 1050: GO TO 760.
  $6E80,$000F Line 635: GO TO 560.
  $6E8F,$002C Line 640: LET Z$="YO": GO SUB 4: IF P=0 THEN GO TO 560.
  $6EBB,$00E4 Line 650: LET Z$="ABD": LET Y$="FUZ": GO SUB 7: IF P>0 OR P0>0
. THEN LET S$="ABDOULAH     HOCINE     KNOWN AS    'FUZZY'     BORN 23.4.55IN
. MEKNES   (MOROCCO)   ": GO SUB 2100: LET Z=46: GO SUB 25: GO SUB 750: RESTORE
. 1470: GO SUB 1050: GO TO 760.
  $6F9F,$00DA Line 660: LET Z$="ZI": LET Y$="GYPSY": GO SUB 7: IF P>0 OR P0>0
. THEN LET S$="ZIEGLER       PHILIBERT KNOWN AS       'GYPSY'  BORN 17/8/59 IN
. LYON 69  ": GO SUB 2100: LET Z=45: GO SUB 25: GO SUB 750: RESTORE 1480: GO SUB
. 1050: GO TO 760.
  $7079,$00D9 Line 670: LET Z$="TANI": LET Y$="KO": GO SUB 7: IF P>0 AND P0>0
. THEN LET S$="KOWALSKI     STANISLAS  BORN          14/12/52  IN
. WARSAW     (POLAND)   ": GO SUB 2100: LET Z=48: GO SUB 25: GO SUB 750: RESTORE
. 1490: GO SUB 1050: GO TO 760.
  $7152,$00B5 Line 680: LET Z$="GIL": LET Y$="LANC": GO SUB 7: IF P>0 AND P0>0
. THEN LET S$="BLANC GILLESBORN 2/11/60 IN LYON 2nd": GO SUB 2100: LET Z=52: GO
. SUB 25: GO SUB 750: RESTORE 1540: GO SUB 1050: GO TO 760.
  $7207,$002D Line 690: LET Z$="MAC": LET Y$="56743": GO SUB 7: LET p2=p0 AND p.
  $7234,$0039 Line 691: LET Z$="CART": LET Y$="TE 9": GO SUB 7: LET p2=p2 OR (p0
. AND p): LET p3=p0.
  $726D,$003A Line 692: LET Z$="3-79": LET Y$="3.79": GO SUB 7: LET p2=p2 OR (p0
. AND p3) OR (p AND p3).
  $72A7,$003E Line 695: IF p2>0 THEN GO SUB 750: RESTORE 1520: GO SUB 1050: GO
. TO 760.
  $72E5,$00CA Line 700: LET Z$="ELA": LET R$=B$: LET B$=C$: GO SUB 4: LET B$=R$:
. IF P>0 THEN LET S$="DELARUE EVA BORN 23/1/57 IN PARIS 75": GO SUB 2100: LET
. Z=42: GO SUB 25: GO SUB 750: RESTORE 1750: GO SUB 1050: RESTORE 1760: GO SUB
. 1050: GO TO 760.
  $73AF,$00D5 Line 710: LET Z$="UZ": LET R$=B$: LET B$=C$: GO SUB 4: LET B$=R$:
. IF P>0 THEN LET S$="CRUZ VERA   BORN 12.5.54  IN         ST-ETIENNE ": GO SUB
. 2100: LET Z=53: GO SUB 25: GO SUB 750: RESTORE 1770: GO SUB 1050: RESTORE
. 1760: GO SUB 1050: GO TO 760.
  $7484,$00CE Line 720: LET Z$="ILIP": LET Y$="LANC": GO SUB 7: IF P>0 AND P0>0
. THEN LET S$="BLANC        PHILIPPE   BORN 21/7/62  IN         CLERMONT 63": GO
. SUB 2100: LET Z=51: GO SUB 25: GO SUB 750: RESTORE 1550: GO SUB 1050: GO TO
. 760.
  $7552,$000F Line 725: GO TO 560.
  $7561,$00A3 Line 730: LET Z$="ETIE": LET Y$="LANC": GO SUB 6: LET P2=P: LET
. R$=B$: LET B$=C$: LET Z$="ILIP": GO SUB 4: LET B$=R$: IF P>0 AND P0>0 AND P2>0
. THEN GO SUB 750: RESTORE 1780: GO SUB 1050: GO TO 760.
  $7604,$000F Line 735: GO TO 560.
  $7613,$0067 Line 740: LET Z$="PAUL": LET Y$="ZI": GO SUB 6: IF P>0 AND P0>0
. THEN GO SUB 750: RESTORE 1800: GO SUB 1050: GO TO 760.
  $767A,$000F Line 745: GO TO 560.
  $7689,$0065 Line 750: LET A$="ORIG "+B$: GO SUB 430: GO SUB 380: LET A$=W$: GO
. SUB 430: GO SUB 380: LET A$="": GO SUB 440: GO SUB 380: RETURN.
  $76EE,$002B Line 760: LET A$="": GO SUB 440: GO SUB 380: GO TO 60.
  $7719,$001C Line 770: GO SUB 430: GO SUB 380: RETURN.
  $7735,$00F5 Line 780: GO SUB 900: GO SUB 2: PRINT AT 21,0;: LET R=22: LET T=1:
. LET S$="Whose statement ?": GO SUB 8: GO SUB 9: LET R$=B$: GO SUB 7000: GO SUB
. 2: PRINT AT 21,0;: LET S$="Where can this person be found ?": GO SUB 8: GO SUB
. 9: LET C$=B$: LET B$=R$: GO SUB 3.
  $782A,$007E Line 790: LET Z$="EUIL": LET Y$="LAY": GO SUB 6: IF P>0 AND P0>0
. THEN LET Z=41: GO SUB 25: LET NA=1: RESTORE 1500: GO SUB 930: GO TO 890.
  $78A8,$007E Line 800: LET Z$="ELR": LET Y$="ETIE": GO SUB 6: IF P>0 AND P0>0
. THEN LET Z=44: GO SUB 25: LET HU=1: RESTORE 1640: GO SUB 930: GO TO 890.
  $7926,$008C Line 810: LET Z$="ART": GO SUB 4: LET P0=P: LET Z$="NEIGH": GO SUB
. 4: IF P>0 OR P0>0 THEN LET Z=47: GO SUB 25: LET MA=1: RESTORE 1620: GO SUB
. 930: GO TO 890.
  $79B2,$008B Line 820: LET Z$="UPL": GO SUB 4: LET P0=P: LET Z$="CARE": GO SUB
. 4: IF P>0 OR P0>0 THEN LET Z=43: GO SUB 25: LET DU=1: RESTORE 1600: GO SUB
. 930: GO TO 890.
  $7A3D,$0042 Line 830: LET Z$="ZI": LET Y$="CARN": GO SUB 6: IF P=0 OR P0=0
. THEN GO TO 840.
  $7A7F,$0061 Line 835: LET Z=45: GO SUB 25: LET ZI=1: IF PH=1 THEN RESTORE
. 1890: LET ZI1=1: GO SUB 930: GO TO 890.
  $7AE0,$0026 Line 837: RESTORE 1680: GO SUB 930: GO TO 890.
  $7B06,$007C Line 840: LET Z$="ABD": LET Y$="POPL": GO SUB 6: IF P>0 AND P0>0
. THEN LET Z=46: GO SUB 25: RESTORE 1700: LET ME=1: GO SUB 930: GO TO 890.
  $7B82,$007D Line 850: LET Z$="ELA": LET Y$="TRANS": GO SUB 6: IF P>0 AND P0>0
. THEN LET Z=42: GO SUB 25: RESTORE 1730: LET DE=1: GO SUB 930: GO TO 890.
  $7BFF,$0043 Line 860: LET Z$="GIL": LET Y$="STAT": GO SUB 6: IF P=0 OR P0=0
. THEN GO TO 870.
  $7C42,$0079 Line 864: LET Z=52: GO SUB 25: LET GI=1: IF PH=1 AND ZI1=1 AND
. KO1=1 THEN RESTORE 1920: LET GI1=1: GO SUB 930: GO TO 890.
  $7CBB,$0026 Line 866: RESTORE 1810: GO SUB 930: GO TO 890.
  $7CE1,$004F Line 870: LET Z$="PPE": LET Y$="TERR": GO SUB 6: IF P=0 OR P0=0 OR
. ID<>1 THEN GO TO 880.
  $7D30,$0062 Line 875: LET Z=51: GO SUB 25: LET PH=1: IF GI1=1 THEN RESTORE
. 1940: LET PH1=1: GO SUB 930: GO TO 890.
  $7D92,$0026 Line 877: RESTORE 1830: GO SUB 930: GO TO 890.
  $7DB8,$0041 Line 880: LET Z$="KO": LET Y$="ZOL": GO SUB 6: IF P=0 OR P0=0 THEN
. GO TO 890.
  $7DF9,$0061 Line 885: LET Z=48: GO SUB 25: LET KO=1: IF PH=1 THEN RESTORE
. 1870: LET KO1=1: GO SUB 930: GO TO 890.
  $7E5A,$0026 Line 887: RESTORE 1850: GO SUB 930: GO TO 890.
  $7E80,$002E Line 890: LET Z=1: GO SUB 25: GO SUB 140: GO TO 60.
  $7EAE,$003F Line 900: GO SUB 16: LET S$="Department of    NATIONAL POLICE": GO
. SUB 15.
  $7EED,$0056 Line 910: LET S$="Research            ---------": GO SUB 15: LET
. S$="ST-ETIENNE      "+V$: GO SUB 15.
  $7F43,$0034 Line 920: LET S$="----------          ---------": GO SUB 15:
. RETURN.
  $7F77,$0022 Line 930: READ M: FOR T=1 TO M: READ S$: GO SUB 15.
  $7F99,$0013 Line 940: IF I=1 THEN LPRINT s$.
  $7FAC,$0007 Line 950: NEXT T.
  $7FB3,$001C Line 960: PAUSE 0: PAUSE 50000: RETURN.
  $7FCF,$0042 Line 970: LET V$="      REPORT": LET Z=1: GO SUB 25: GO SUB 140:
. GO SUB 900.
  $8011,$007D Line 980: LET C$="": LET S$="We discovered the following": GO SUB
. 15: LET S$="objects on the scene:": GO SUB 15: LET R=19: LET T=2: GO SUB 9.
  $808E,$000E Line 982: LET C$=C$+B$.
  $809C,$0032 Line 985: IF O$<>CHR$ (13) THEN GO SUB 15: GO SUB 9: GO TO 982.
  $80CE,$000F Line 986: PRINT O$: LET B$=C$.
  $80DD,$0030 Line 990: LET Z$="THREA": GO SUB 4: IF P>0 THEN LET OG=1.
  $810D,$003C Line 1000: LET Z$="REVO": GO SUB 4: LET P0=P: LET Z$="CART": GO
. SUB 4: LET P0=P+P0.
  $8149,$003A Line 1005: LET Z$="PIST": GO SUB 4: IF P0>0 OR P>0 THEN LET DO=1.
  $8183,$002F Line 1010: LET Z$="BUTT": GO SUB 4: IF P>0 THEN LET BO=1.
  $81B2,$002F Line 1020: LET Z$="ROTH": GO SUB 4: IF P>0 THEN LET RO=1.
  $81E1,$0055 Line 1030: LET Z$="LETT": GO SUB 4: LET P0=P: LET Z$="HANDW": GO
. SUB 4: IF P>0 OR P0>0 THEN LET EC=1.
  $8236,$001A Line 1040: LET V$="    INTERVIEW": RETURN.
  $8250,$0029 Line 1050: READ M: FOR N=1 TO M: READ A$: GO SUB 770: NEXT N:
. RETURN.
  $8279,$00AD Line 1060: GO SUB 7000: GO SUB 2: PRINT AT 21,0;: LET
. S$="CORRELATION OF EVIDENCE WITH WHOM ?": GO SUB 8: LET R=22: LET T=1: GO SUB
. 9: GO SUB 7000: GO SUB 2: PRINT AT 21,0;.
  $8326,$003A Line 1070: LET Z$="FEUI": GO SUB 4: IF P>0 AND NA=1 THEN GO TO
. 1310.
  $8360,$0039 Line 1080: LET Z$="ART": GO SUB 4: IF P>0 AND MA=1 THEN GO TO
. 1310.
  $8399,$0039 Line 1090: LET Z$="UPL": GO SUB 4: IF P>0 AND DU=1 THEN GO TO
. 1310.
  $83D2,$0039 Line 1100: LET Z$="ELA": GO SUB 4: IF P>0 AND DE=1 THEN GO TO
. 1310.
  $840B,$0039 Line 1110: LET Z$="ABD": GO SUB 4: IF P>0 AND ME=1 THEN GO TO
. 1310.
  $8444,$0039 Line 1120: LET Z$="ELR": GO SUB 4: IF P>0 AND HU=1 THEN GO TO
. 1310.
  $847D,$0038 Line 1130: LET Z$="KO": GO SUB 4: IF P>0 AND KO=1 THEN GO TO 1310.
  $84B5,$0038 Line 1140: LET Z$="ZI": GO SUB 4: IF P>0 AND ZI=1 THEN GO TO 1180.
  $84ED,$0039 Line 1150: LET Z$="GIL": GO SUB 4: IF P>0 AND GI=1 THEN GO TO
. 1210.
  $8526,$003A Line 1160: LET Z$="IPPE": GO SUB 4: IF P>0 AND PH=1 THEN GO TO
. 1250.
  $8560,$0010 Line 1170: GO TO 1310.
  $8570,$004C Line 1180: IF NA=1 THEN LET S$="Vera CRUZ was afraid of him
. (GYPSY).": GO SUB 8: PRINT.
  $85BC,$004D Line 1190: IF MA=1 OR P1=1 THEN LET S$="Phil corresponds to
. Philibert.": GO SUB 8.
  $8609,$0032 Line 1200: IF MA=0 AND NA=0 AND P1=0 THEN GO TO 1310.
  $863B,$0010 Line 1205: GO TO 1320.
  $864B,$0083 Line 1210: IF DU=1 THEN LET S$="He was formally recognised by Mme
. DUPLAT as  being dark": GO SUB 8: PRINT : LET S$="with a moustache. ": GO SUB
. 8.
  $86CE,$0039 Line 1220: IF RO=1 THEN LET S$="He smokes Rothmans.": GO SUB 8.
  $8707,$0006 Line 1225: PRINT.
  $870D,$004F Line 1230: IF GR=1 THEN LET S$="His handwriting matches that in
. the letter.": GO SUB 8.
  $875C,$0032 Line 1240: IF DU=0 AND RO=0 AND GR=0 THEN GO TO 1310.
  $878E,$0010 Line 1245: GO TO 1320.
  $879E,$009D Line 1250: LET TOT=0: IF OG=1 THEN LET TOT=TOT+1: LET S$="The
. black thread matches his shirt, ripped level with": GO SUB 8: PRINT : LET
. S$="the button hole.": GO SUB 8.
  $883B,$008C Line 1260: IF BO=1 THEN LET TOT=TOT+1: LET S$="The button matches
. those on the shirt": GO SUB 8: PRINT : LET S$="from which one has been torn":
. GO SUB 8.
  $88C7,$004F Line 1265: LET TMP=TOT: IF TOT<>0 THEN GO SUB 2300: GO SUB 7000:
. GO SUB 2: PRINT AT 21,0;.
  $8916,$008D Line 1270: IF DO=1 THEN LET TOT=TOT+1: LET S$="He possesses 9mm
. cartridges from the same batch as the": GO SUB 8: PRINT : LET S$="case found.
. ": GO SUB 8.
  $89A3,$008E Line 1280: IF AR=1 THEN LET TOT=TOT+1: LET S$="He carried out his
. military service in": GO SUB 8: PRINT : LET S$="the 92 IR of
. CLERMONT-FERRAND": GO SUB 8.
  $8A31,$001D Line 1290: IF TOT>2 THEN LET GA=1.
  $8A4E,$001D Line 1300: IF TOT=0 THEN GO TO 1310.
  $8A6B,$0019 Line 1305: IF TOT>TMP THEN GO TO 1320.
  $8A84,$0010 Line 1307: GO TO 1325.
  $8A94,$003F Line 1310: GO SUB 2: PRINT AT 22,0;: LET S$="OF NO INTEREST": GO
. SUB 8.
  $8AD3,$0010 Line 1320: GO SUB 2300.
  $8AE3,$002E Line 1325: LET Z=1: GO SUB 25: GO SUB 140: GO TO 60.
  $8B11,$007F Line 1330: GO SUB 7000: GO SUB 2: PRINT AT 21,0;: LET S$="Which
. examination ?": LET R=22: LET T=1: GO SUB 8: GO SUB 9: GO SUB 3.
  $8B90,$0052 Line 1340: LET Z$="UTO": GO SUB 4: LET P0=P: LET Z$="ERA": GO SUB
. 4: IF P>0 AND P0>0 THEN GO TO 1360.
  $8BE2,$0062 Line 1350: LET Z$="RITI": GO SUB 4: LET P0=P: LET Z$="GRAP": GO
. SUB 4: IF (P>0 OR P0>0) AND EC=1 THEN GO TO 1370.
  $8C44,$0010 Line 1355: GO TO 1310.
  $8C54,$00ED Line 1360: GO SUB 2: PRINT AT 21,0;: LET S$="RESULT OF AUTOPSY:The
. death of Vera CRUZ was due to the         perforation of the left lung and the
. heart by a missile         of great calibre fired at point blank range.": GO
. SUB 8: GO TO 1320.
  $8D41,$0086 Line 1370: GO SUB 7000: GO SUB 2: PRINT AT 21,0;: LET S$="Whose
. handwriting ?": GO SUB 8: GO SUB 9: GO SUB 7000: GO SUB 2: PRINT AT 21,0;.
  $8DC7,$00A7 Line 1380: LET Z$="GIL": GO SUB 4: IF P>0 AND GI=1 THEN LET GR=1:
. LET S$="The handwriting of Gilles BLANC matches that                    on the
. letter.": GO SUB 8: GO TO 1320.
  $8E6E,$0095 Line 1390: LET Z$="ERA": GO SUB 4: IF P>0 THEN LET S$="The
. handwriting of Vera CRUZ does not match                     that on the
. letter.": GO SUB 8: GO TO 1320.
  $8F03,$0010 Line 1395: GO TO 1310.
  $8F13,$009E Line 1400: GO SUB 7000: GO SUB 2: PRINT AT 21,0;: LET S$="Who do
. you suspect ?": GO SUB 8: LET R=22: LET T=1: GO SUB 9: GO SUB 7000: GO SUB 2:
. PRINT AT 21,0;.
  $8FB1,$0046 Line 1410: LET Z$="IPPE": GO SUB 4: IF P>0 AND GA=1 AND PH1=1 THEN
. GO TO 1430.
  $8FF7,$009D Line 1420: LET S$="YOU LACK CERTAIN ELEMENTS TO SUPPORT YOUR
. SUSPICIONS.": GO SUB 8: PRINT : LET s$="A MISCARRIAGE OF JUSTICE WOULD BE
. INADMISSIBLE": GO SUB 8: GO TO 1320.
  $9094,$0071 Line 1430: LET S$="BRAVO! It was Philippe BLANC who
. cold-bloodedly": GO SUB 8: PRINT : LET s$="assassinated Vera.": GO SUB 8.
  $9105,$0039 Line 1435: GO SUB 2300: GO SUB 7000: GO SUB 2: PRINT AT 21,0;.
  $913E,$00FD Line 1440: LET S$="Your relentless pursuit of the villain merits
. my congratulationsI hope that this investigation will give you the desire
. to      follow others.  Goodbye for now...      Gilles BLANCON.": GO SUB 8: GO
. SUB 2200: PAUSE 100: PAUSE 0: GO TO 1325.
  $923B,$0056 Line 1450: DATA 4,"SEAT 6151 SZ 42","BLANCON
. GILLES","GENDARMERIE","ST-JUST-ST-RAMBERT 42".
  $9291,$004F Line 1460: DATA 4,"BMW 9111 CD 69","BLANC PHILIPPE","32 TERREAUX
. SQUARE","LYON 69".
  $92E0,$0062 Line 1470: DATA 4,"ABDOULAH HOCINE","SENTENCED 3/1/80 TO
. TWO","YEARS IMPRISONMENT FOR","DRUG PUSHING.".
  $9342,$00E8 Line 1480: DATA 9,"ZIEGLER PHILIBERT","SENTENCED 9/9/82 TO
. TWO","YEARS IMPRISONMENT FOR","POSSESSION OF ARMS OF","4TH CATEGORY AND
. ADMITT","ED ASSAULT AND BATTERY","(AFF HANDLED BY GIE","ST-GALMIER 42).
. IMPRISON","ED NEAR ST-PAUL LYON.".
  $942A,$0092 Line 1490: DATA 6,"KOWALSKI STANISLAS","NO PREVIOUS
. CONVICTION.","WAS SUSPECTED OF HOUSE-","BREAKING IN 1983","(CASE HANDLED BY
. GIE","MONTBRISON 42).".
  $94BC,$008E Line 1500: DATA 11,"LAFEUILLE Nadine","born 1/2/56 in VALENCE
. (26)","residing at 2 Balay Street in","ST-ETIENNE","","...I'm a childhood
. friend of".
  $954A,$0095 Line 1510: DATA "Vera CRUZ. I met her the day","before her death.
. She said she","knew too much about a nasty","business and was afraid of
. a","certain 'gypsy'.".
  $95DF,$00C5 Line 1520: DATA 8,"PISTOL MAC 50 No G56743","STOLEN ON 11/1/85
. FROM","THE BARRACKS OF GUNSMITH","92 IR CLERMONT-FERRAND","63 WITH A BATCH
. OF","AMMUNITION 9mm TE9F3-79","(AFF HANDLED BY GIE","CLERMONT)".
  $96A4,$012C Line 1530: DATA 12,"CONC. THEFT OF MAC 50 NO","G56743 -
. UNPRODUCTIVE","ENQUIRY. A BMW CAR,","REGISTRATION ENDING IN","'CD 69', HAD
. BEEN SEEN","ON THE SITE. NO FURTHER","ACCURATE INFORMATION.","TAKING INTO
. ACCOUNT","THE KNOWLEDGE OF THESE","PLACES THE SUSPECT IS","PROBABLY AN
. EX-SOLDIER","OF THE 92 IR.".
  $97D0,$00BF Line 1540: DATA 8,"BLANC GILLES","SENTENCED IN 1981 TO TWO","YEARS
. IMPRISONMENT FOR","RECEIVING STOLEN JEWELS,","SUSPECTED OF PARTICIPA-","TION
. IN 2 BANK HOLD-UPS","(AFF HANDLED BY CIAT","LYON).".
  $988F,$0066 Line 1550: DATA 4,"BLANC PHILIPPE","NO PREVIOUS CONVICTION,","SEE
. BDRJ - MADE THE","SUBJECT OF AN ENQUIRY".
  $98F5,$0140 Line 1560: DATA 14,"THE OFFENCE OF RECEIVING","STOLEN JEWELS WAS
. COMMIT","TED BY BLANC GILLES ON","22/6/81. IT WAS PROVEN","THAT HIS ONLY
. INTEREST","WAS IN JEWELS, WHICH HE","SOLD OFF IN SWITZERLAND","THROUGH A LINE
. OF CON","TACTS WHICH NO ONE HAS","BEEN ABLE TO BREAK. ONE","OF THE RUNNERS HAD
. THE","NICKNAME 'STAN'. IT IS".
  $9A35,$0031 Line 1570: DATA "THOUGHT THAT THEY ALWAYS","WORK TOGETHER.".
  $9A66,$00E8 Line 1580: DATA 14,"KOWALSKI STANISLAS WAS","APPREHENDED THROUGH
. OUR","COMBINED ACTION 30/2/83","FOLLOWING THE BURGLARY","OF A LARGE
. HOUSE.","RELEASED THROUGH LACK OF","EVIDENCE THE STOLEN","JEWELS WERE DISPOSED
. OF","BEFORE HIS ARREST.".
  $9B4E,$0083 Line 1590: DATA "SEEMS ONLY TO BE INTERES","TED IN VALUABLE
. JEWELS.","CONSIDERED TO BE A VERY","GOOD SAFE CRACKER IN THE","DISTRICT OF
. LYON.".
  $9BD1,$00DE Line 1600: DATA 14,"DUPLAT Simone","born 21/4/51
. ST-ETIENNE","caretaker for the FOREZ Residen","ce,Bergson
. Street,ST-ETIENNE.","","...I returned home at about","11.00pm. In the hall I
. passed","two men who ran down the stairs".
  $9CAF,$00B9 Line 1610: DATA "and got into a BMW. The first","registration
. numbers were 9111.","One of the men was dark haired","and had a thick
. moustache. I","couldn't see the other one very","well at all.".
  $9D68,$011B Line 1620: DATA 14,"MARTIN Nestor - born 30/2/37","LYON. Lives at
. the FOREZ","Residence, Bergson Street,","ST-ETIENNE","","...I am the next door
. neighbour","of Miss Cruz, but I don't know","her very well. On the
. 5/10/85","towards 10.30pm I heard banging","coming from her appartment but".
  $9E83,$007D Line 1630: DATA "at the time I didn't realise","that it was the
. sound of a gun","shot. I can recall having heard","the nickname Phil.".
  $9F00,$00E6 Line 1640: DATA 15,"DELROCHE Hubert - born 21/4/30","in LYON -
. jeweller - residing","People Square in ST-ETIENNE.","","...I used to be with
. Miss Vera","rather frequently, but since the","murder of my wife I've not
. seen","her anymore.".
  $9FE6,$00D6 Line 1650: DATA "...I was attacked myself on","2/10/85 by 3 men,
. one of whom","killed my wife who was trying to","call for help. The
. criminals","took flight. The Police station","in ST-ETIENNE is dealing
. with","this affair.".
  $A0BC,$00E3 Line 1660: DATA 13,"THE HOLD-UP OF DELROCHE","JEWELLERS HAS NOT
. BEEN","SOLVED AT PRESENT.","MURDERER OF Mme DEL-","ROCHE ANSWERS TO
. THE","NICKNAME PHIL. A 9MM","CARTRIDGE CASE MARKED","TE 9 F 3-79 WAS
. FOUND.","THE MASKED CRIMINALS".
  $A19F,$0058 Line 1670: DATA "ESCAPED IN A BMW. THE","PERPETRATORS WERE
. WELL","INFORMED ABOUT THE","JEWELLERS.".
  $A1F7,$0102 Line 1680: DATA 14,"ZIEGLER Philibert - born 17/8/59","in LYON -
. residing at 51 Carnot","Square in ST-ETIENNE","- unemployed.","","...I knew
. Vera as a friend. I","know that she made her living by","prostitution. She was
. never my","protegee even if from time to ".
  $A2F9,$0077 Line 1690: DATA "time she gave me a little money.","","...I know
. nothing about her","death and I have nothing more to","declare.".
  $A370,$0103 Line 1700: DATA 15,"ABDOULAH HOCINE","Born 23/4/55 in
. MEKNES(Morrocco)","- no fixed abode; UNEMPLOYED.","","...I admit that I
. supplied Vera","with a little heroin but if you","forget that I can perhaps
. give","you some information.","","...She was a prostitute of".
  $A473,$00A4 Line 1710: DATA "Philibert ZIEGLER who nobody","has seen since
. Vera's death.","It appears he is afraid of being","killed by someone called
. Blanc.","I don't know any more.".
  $A517,$00EF Line 1720: DATA 10,"ON THE 08/06/82 OUR","ORGANISATION
. ARRESTED","ZIEGLER PHILIBERT WHO","HAD BEATEN A CLIENT OF","PROSTITUTE EVA
. DELARUE","WHO WOULDN'T PAY.","BECAUSE OF INSUFFICIENT","EVIDENCE ZIEGLER
. COULD","NOT BE CHARGED WITH ","PIMPING.".
  $A606,$00D8 Line 1730: DATA 14,"DELARUE Eva - born 23/1/57 in","PARIS -
. unemployed - residing","110 cours Fauriel, ST-ETIENNE.","","...Vera didn't
. commit suicide.","...I have heard locally that she","knew too much about a
. burglary,".
  $A6DE,$00C9 Line 1740: DATA "and that she had a jeweller","among her
. customers, a Mr","Hubert DELROCHE of St Etienne","and that it was his
. property","which was broken into recently;","draw your own conclusions
. from","that.".
  $A7A7,$001C Line 1750: DATA 1,"DELARUE EVA".
  $A7C3,$008B Line 1760: DATA 5,"NOTORIOUS PROSTITUTE","APPREHENDED MANY
. TIMES","FOR SOLICITING ON PUBLIC","STREETS. HAS NEVER GIVEN","THE NAME OF HER
. PIMP.".
  $A84E,$0019 Line 1770: DATA 1,"VERA CRUZ".
  $A867,$00B9 Line 1780: DATA 9,"BLANC PHILIPPE","BORN 21/7/62 CLERMONT
. 63","","WANTED FOR ATTEMPTED","HOMICIDE OF BRIGADIER","LEROUX 12/4/84
. (DEALT","WITH BY CIAT PARIS).","VERY DANGEROUS","INDIVIDUAL.".
  $A920,$00D0 Line 1790: DATA 8,"WHILE ON NIGHT PATROL ON","12/4/84 BRIGADIER
. LEROUX","WAS SERIOUSLY INJURED BY","A HIT AND RUN DRIVER.","IT WAS ESTABLISHED
. WITH-","OUT DOUBT THAT IT HAD TO","BE BLANC PHILIPPE","- RESEARCH -.".
  $A9F0,$00B4 Line 1800: DATA 8,"DURING HIS IMPRISONMENT","ZIEGLER PHILIBERT
. HAD","FOR HIS CELL MATES LERAT","GEORGES AND BLANC GILLES","","ADDRESS GIVEN
. ON RELEASE","- CARNOT SQUARE,","ST-ETIENNE.".
  $AAA4,$00FF Line 1810: DATA 14,"BLANC Gilles - born 2/11/60 in","LYON (69). -
. no fixed abode.","","...I had no part in this","business. I have never set
. foot","inside Vera's home and I haven't","got a BMW.","...Furthermore on
. 5/10/85 I","spent the whole evening playing".
  $ABA3,$0098 Line 1820: DATA "cards at the home of a friend;","Stanislas
. KOWALSKI, who lives at","310 bis cours, E.Zola in","VILLEURBANNE 69.","...I
. have nothing more to say.".
  $AC3B,$00F6 Line 1830: DATA 11,"BLANC Philippe - born 21/7/62","in
. CLERMONT-FERRAND (63)","- residing 32 Terreaux Square,","LYON 69","","...I
. have nothing to gain from","Vera Cruz's death, I don't even","know her. I
. therefore have","nothing more to say, so long".
  $AD31,$002E Line 1840: DATA "as you have no more facts than","that.".
  $AD5F,$00EC Line 1850: DATA 12,"KOWALSKI Stanislas - born","14/12/52 WARSAW
. (Poland).","- residing 310 bis cours, ","E. Zola, VILLEURBANNE 69","","...I
. assure you I have nothing","to do with the death of Vera","Cruz. Besides, I
. didn't even","know her.".
  $AE4B,$0060 Line 1860: DATA "...On 5/10/85 I played cards at","my residence
. all night, with my","friend Gilles BLANC.".
  $AEAB,$0105 Line 1870: DATA 14,"KOWALSKI STANISLAS","","...As you have
. arrested Philippe","I admit I took part in the","burglary of the
. Delroche","jewellers, together with the","Blanc brothers. It was
. Philippe","who used the gun. I know nothing","about Vera's death except the".
  $AFB0,$009F Line 1880: DATA "Blanc brothers went to her house","on the
. 5/10/85. I don't know","what went on down there. It was","Gilles who asked me
. to provide","him with an alibi.".
  $B04F,$00ED Line 1890: DATA 16,"ZIEGLER PHILIBERT","","...I admit to being
. Vera's pimp.","She had information on the","Delroche Jewellers courtesy
. of","some pillow talk and she told me","about it. Knowing Gilles Blanc
. I","proposed the idea but I didn't".
  $B13C,$00E8 Line 1900: DATA "participate in the burglary and","that went wrong
. when Philippe","killed Mme Delroche. When Vera","found out she phoned me
. and","threatened to tell everything to","the cops. I therefore
. warned","Gilles, but I don't know what".
  $B224,$001D Line 1910: DATA "happened at her home.".
  $B241,$00E1 Line 1920: DATA 16,"BLANC GILLES","","...I admit that I took part
. in","the burglary of the Delroche","Jewellers but I don't know who","used the
. gun, not me in any case","-I was with my brother Philippe","and Stanislas
. Kowalski.".
  $B322,$00F1 Line 1930: DATA "...When Gypsy told me that Vera","wanted to
. inform the cops I went","to her place with my brother to","reason with her.
. She was very","understanding and when we left","she was still alive.","...In
. my opinion she committed","suicide.".
  $B413,$00F8 Line 1940: DATA 16,"BLANC PHILIPPE","","It was I who fired the Mac
. 50 in","the jewellers which I stole from","the 92 IR.","...When my brother
. told me that","Vera wanted to turn us in we","went to her house. Gilles
. wanted","only to scare her but I pre-".
  $B50B,$00E9 Line 1950: DATA "ferred to eliminate her .","I shot her at point
. blank range;","she clung to my shirt ripping it","It was then that Gilles had
. the","idea of making it look like a","suicide. So he wrote the letter","and I
. left the gun on site.".
  $B5F4,$0006 Line 2000: REM.
  $B5FA,$0146 Line 2010: LET S$="": LET ZO=0: LET GA=0: LET PH1=0: LET AR=0: LET
. I=0: LET ID=0: LET NA=0: LET HU=0: LET MA=0: LET DU=0: LET ZI=0: LET PH=0: LET
. ZI1=0: LET ME=0: LET DE=0: LET GI=0: LET KO1=0: LET GI1=0: LET P1=0: LET OG=0:
. LET DO=0: LET BO=0: LET RO=0: LET EC=0: LET KO=0: LET GR=0.
  $B740,$0033 Line 2020: POKE 23624,BIN 00111000: INK 0: BRIGHT 0.
  $B773,$001E Line 2030: LET W$="DEST GIE ST-ETIENNE".
N $B791 Line 2040 POKEs two small routines into #R$FC00, and sets the frame
. layout from #R$FB03 to #R$FB07.
  $B791,$00CB Line 2040: POKE 64512,243: POKE 64513,201: POKE 64514,251: POKE
. 64515,201: POKE 64259,4: POKE 64260,7: POKE 64261,10: POKE 64262,24: POKE
. 64263,2.
  $B85C,$0006 Line 2050: RETURN.
  $B862,$0015 Line 2100: LET T$=S$: GO SUB 50.
  $B877,$0017 Line 2110: LET R=0: LET T1=LEN T$.
  $B88E,$0024 Line 2120: LET T2=R*12+1: IF T2>=T1 THEN RETURN.
  $B8B2,$0022 Line 2130: LET S$=""+T$(T2 TO T2+11).
  $B8D4,$003C Line 2140: PRINT AT R+2,17;: GO SUB 8: LET R=R+1: GO TO 2120.
  $B910,$001D Line 2200: FOR R=1 TO 60: NEXT R: RETURN.
  $B92D,$006A Line 2300: LET S$="NEXT==>": PRINT AT 22,28;: GO SUB 2: GO SUB 8:
. GO SUB 3: GO SUB 2200: PAUSE 100: PAUSE 0: RETURN.
N $B997 Line 3000 is never used; nothing in the program jumps to it.
N $B997 #HTML(#AUDIO0(unused.wav)(#INCLUDE(Unused)))
  $B997,$0033 Line 3000: FOR A=1 TO 100: BEEP .005,-5: NEXT A: STOP.
  $B9CA,$0091 Line 7000: GO SUB 2: PRINT AT 21,0;"                              
.                                                                ";: GO SUB 3:
. RETURN.

b $BA5B BASIC Variables
@ $BA5B label=BasicVariables
D $BA5B The BASIC variables, up to #SKOOLKID$5C59(E_LINE).
  $BA5B,$01A6,$10
  $BC01,$01 End marker.

b $BC02 Edit Line
@ $BC02 label=EditLine
D $BC02 The current BASIC edit line, from #SKOOLKID$5C59(E_LINE) up to
. #SKOOLKID$5C61(WORKSP).
  $BC02,$05

b $BC07 Workspace
@ $BC07 label=Workspace
D $BC07 Bytes from #SKOOLKID$5C61(WORKSP) to #SKOOLKID$5C63(STKBOT).
  $BC07,$0022,$10

u $BC29 Unused
D $BC29 Free memory between #SKOOLKID$5C65(STKEND) and the machine stack.
B $BC29,$0001,$10
S $BC2A,$06F4
B $C31E,$002A,$10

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
. { #SIDNEY$8000 }
. { #SIDNEYTWO$C350 }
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
. { #SIDNEYTWO$C352 }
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
. { #SIDNEYTWO$C356 }
. { #VERACRUZ$8006(Vera Cruz: Part 1) }
. LIST#
N $C356 Find out where this code is in memory. The call leaves its return
. address (#R$C359) just below the stack pointer. An interrupt at this point
. would overwrite it, so BASIC calls #R$FC00 first and #R$FC02 afterwards.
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

b $C47C Graphics: Department Of National Police
@ $C47C label=Graphics_DepartmentOfNationalPolice
D $C47C The main screen, drawn straight to the screen when "Z" is #N$01.
. Line 900 prints "Department of NATIONAL POLICE" into the bar along its
. bottom edge.
N $C47C #PUSHS #POKES$C352,$01
. #UDGTABLE
. { =h Department Of National Police }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(department-of-national-police) }
. UDGTABLE#
. #POPS
W $C47C,$02 Length of this record, less one (#N($0124,$04,$04)); the next
. record starts at #R$C5A1.
  $C47E,$01 Screen third to start at (#N$00).
  $C47F,$01 Number of thirds to draw (#N$03).
  $C480,$01 Flags (#N$01): bit 0 is set, so the pixel data is in row order.
@ $C481 label=Graphics_DepartmentOfNationalPolice_Pixels
  $C481,$0111,$10 Compressed pixel data.
@ $C592 label=Graphics_DepartmentOfNationalPolice_Attributes
  $C592,$000C,$10 Compressed attribute data.
  $C59E,$03 Never read: the attributes are complete before these bytes.

b $C5A1 Graphics: Diamond Computer Network
@ $C5A1 label=Graphics_DiamondComputerNetwork
D $C5A1 The computer terminal for the Diamond Network, drawn straight to the
. screen when "Z" is #N$02 (line 50, reached by pressing "M"). The name comes
. from the instructions ("Code M (Message)", "the DIAMOND COMPUTER NETWORK").
N $C5A1 #PUSHS #POKES$C352,$02
. #UDGTABLE
. { =h Diamond Computer Network }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(diamond-computer-network) }
. UDGTABLE#
. #POPS
W $C5A1,$02 Length of this record, less one (#N($03DC,$04,$04)); the next
. record starts at #R$C97E.
  $C5A3,$01 Screen third to start at (#N$00).
  $C5A4,$01 Number of thirds to draw (#N$03).
  $C5A5,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $C5A6 label=Graphics_DiamondComputerNetwork_Pixels
  $C5A6,$03B4,$10 Compressed pixel data.
@ $C95A label=Graphics_DiamondComputerNetwork_Attributes
  $C95A,$0021,$10 Compressed attribute data.
  $C97B,$03 Never read: the attributes are complete before these bytes.

b $C97E Graphics: Portraits, Nadine To Stanislas
@ $C97E label=Graphics_PortraitsNadineToStanislas
D $C97E Eight portraits, shown by frame when "Z" is #N$29-#N$30. Each is named
. by the text the game prints with it:
. #LIST
. { Frame #N$01: Nadine LAFEUILLE (line 790) }
. { Frame #N$02: Eva DELARUE (lines 700 and 850) }
. { Frame #N$03: Simone DUPLAT, the caretaker (line 820) }
. { Frame #N$04: Hubert DELROCHE (line 800) }
. { Frame #N$05: Philibert ZIEGLER, known as "Gypsy" (lines 660 and 835) }
. { Frame #N$06: Abdoulah HOCINE, known as "Fuzzy" (lines 650 and 840) }
. { Frame #N$07: Nestor MARTIN (line 810) }
. { Frame #N$08: Stanislas KOWALSKI (lines 670 and 885) }
. LIST#
N $C97E #PUSHS #POKES$C352,$03
. #UDGTABLE
. { =h Portraits, Nadine To Stanislas }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(portraits-1) }
. UDGTABLE#
. #POPS
W $C97E,$02 Length of this record, less one (#N($0D48,$04,$04)); the next
. record starts at #R$D6C7.
  $C980,$01 Screen third to start at (#N$00).
  $C981,$01 Number of thirds to draw (#N$03).
  $C982,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $C983 label=Graphics_PortraitsNadineToStanislas_Pixels
  $C983,$0CBD,$10 Compressed pixel data.
@ $D640 label=Graphics_PortraitsNadineToStanislas_Attributes
  $D640,$0084,$10 Compressed attribute data.
  $D6C4,$03 Never read: the attributes are complete before these bytes.

b $D6C7 Graphics: Portraits, Philippe To Vera
@ $D6C7 label=Graphics_PortraitsPhilippeToVera
D $D6C7 Three portraits and five empty frames, shown by frame when "Z" is
. #N$33-#N$35. Each is named by the text the game prints with it:
. #LIST
. { Frame #N$01: Philippe BLANC (lines 720 and 875) }
. { Frame #N$02: Gilles BLANC (lines 680 and 864) }
. { Frame #N$03: Vera CRUZ (line 710) }
. LIST#
N $D6C7 #PUSHS #POKES$C352,$04
. #UDGTABLE
. { =h Portraits, Philippe To Vera }
. { #SIM(start=$C350,stop=$C433,sp=$C340)#SCR$02(portraits-2) }
. UDGTABLE#
. #POPS
W $D6C7,$02 Length of this record, less one (#N($0549,$04,$04)). This is the
. last record in the list.
  $D6C9,$01 Screen third to start at (#N$00).
  $D6CA,$01 Number of thirds to draw (#N$03).
  $D6CB,$01 Flags (#N$00): bit 0 is clear, so the pixel data is in column order.
@ $D6CC label=Graphics_PortraitsPhilippeToVera_Pixels
  $D6CC,$0536,$10 Compressed pixel data.
@ $DC02 label=Graphics_PortraitsPhilippeToVera_Attributes
  $DC02,$000C,$10 Compressed attribute data.
  $DC0E,$03 Never read: the attributes are complete before these bytes.

u $DC11 Last Byte Of Code Block
D $DC11 The last byte loaded from tape; it is not part of any picture record.
S $DC11,$01

u $DC12 Unused
S $DC12,$03EE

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
. { #VERACRUZ$FB00(Vera Cruz: Part 1) }
. LIST#
N $FB00 The values in the snapshot are the same as in the first part. Line 2040
. changes them to rows of #N$04 frames, each #N$07 by #N$0A characters, copied
. to column #N($18), row #N$02.
  $FB00,$02 Jump to #R$FB0C.

g $FB02 Display Frame Parameters
@ $FB02 label=DisplayFrame_Number
D $FB02 Parameters for #R$FB00.
E $FB02 View the equivalent code in;
. #LIST
. { #SIDNEY$FB00 }
. { #VERACRUZ$FB02(Vera Cruz: Part 1) }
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
. { #VERACRUZ$FB0C(Vera Cruz: Part 1) }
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
. { #VERACRUZ$FBC3(Vera Cruz: Part 1) }
. LIST#
  $FBC3,$02 #REGh=#N($00), so #REGhl=the row.
  $FBC5,$01 #REGb=#N($00), so #REGbc=the column.
  $FBC6,$05 Multiply the row by #N($20), the number of characters in a row.
  $FBCB,$01 Add the column.
  $FBCC,$01 Return.

u $FBCD Unused
S $FBCD,$0033

b $FC00 Interrupt Switches
@ $FC00 label=DisableInterrupts
D $FC00 Zero in the snapshot. Line 2040 POKEs two small routines here, and line
. 28 calls them either side of #R$C350.
N $FC00 Disable interrupts and return.
S $FC00,$02
N $FC02 Enable interrupts and return.
@ $FC02 label=EnableInterrupts
S $FC02,$02

u $FC04 Unused
S $FC04,$009C

c $FCA0 Scroll Window
@ $FCA0 label=ScrollWindow
D $FCA0 Scrolls a window of the screen up one pixel line at a time, filling the
. bottom line with the byte at #R$FCA7. Line 19 POKEs the parameters
. before calling it.
  $FCA0,$02 Jump to #R$FCA8.

g $FCA2 Scroll Window Parameters
@ $FCA2 label=ScrollWindow_Count
D $FCA2 Parameters for #R$FCA0.
E $FCA2 View the equivalent code in;
. #LIST
. { #SIDNEY$FBF6 }
. LIST#
B $FCA2,$01 Number of pixel lines to scroll.
@ $FCA3 label=ScrollWindow_Left
B $FCA3,$01 Left column.
@ $FCA4 label=ScrollWindow_Top
B $FCA4,$01 Top pixel line.
@ $FCA5 label=ScrollWindow_Right
B $FCA5,$01 Right column.
@ $FCA6 label=ScrollWindow_Bottom
B $FCA6,$01 Bottom pixel line.
@ $FCA7 label=ScrollWindow_Fill
B $FCA7,$01 Fill byte.

c $FCA8 Scroll Window: Scroll
@ $FCA8 label=ScrollWindow_Scroll
D $FCA8 Continues from #R$FCA0.
E $FCA8 View the equivalent code in;
. #LIST
. { #SIDNEY$FBFE }
. LIST#
N $FCA8 Work out the size of the window.
  $FCA8,$04 #REGc=the top pixel line from *#R$FCA4.
  $FCAC,$04 #REGb=the left column from *#R$FCA3.
  $FCB0,$03 Call #R$FCDE.
  $FCB3,$06 #REGiyl=the number of pixel lines to move (*#R$FCA6 less the top
. pixel line).
  $FCB9,$06 #REGc=the width of the window (*#R$FCA5 less the left column, plus
. one).
  $FCBF,$02 #REGb=#N($00), so that #REGbc only holds the width.
  $FCC1,$01 Disable interrupts, as #REGiy is used for counting and the ROM needs
. it to point at the system variables.
N $FCC2 Copy each pixel line over the one above it.
@ $FCC2 label=ScrollWindow_LineLoop
  $FCC2,$02 #REGde=the address of this pixel line.
  $FCC4,$03 Call #R$FCF4.
  $FCC7,$03 Keep the low byte of the address in #REGa and the width in #REGixl.
  $FCCA,$02 Copy the pixel line up.
  $FCCC,$03 Restore the width and the low byte of the address.
  $FCCF,$04 Decrease the pixel line counter by one and loop back to #R$FCC2
. until it is zero.
  $FCD3,$03 Call #R$FD03.
  $FCD6,$04 Decrease the number of pixel lines left to scroll at *#R$FCA2 by
. one.
  $FCDA,$02 Jump to #R$FCA8 until it is zero.
  $FCDC,$01 Enable interrupts.
  $FCDD,$01 Return.

c $FCDE Scroll Window: Screen Address
@ $FCDE label=ScrollWindow_ScreenAddress
D $FCDE Returns the screen address of pixel line #REGc, column #REGb.
R $FCDE B Column
R $FCDE C Pixel line
R $FCDE O:HL Screen address
E $FCDE View the equivalent code in;
. #LIST
. { #SIDNEY$FC45 }
. LIST#
N $FCDE Work out the high byte of the address.
  $FCDE,$01 #REGa=the pixel line.
  $FCDF,$02,b$01 Keep only bits 6-7 (the third of the screen).
  $FCE1,$03 Move them down to bits 3-4, as each third is #N$08 pages long.
  $FCE4,$03 Set #REGh to this plus #N($40), the high byte of the start of the
. screen.
  $FCE7,$01 #REGa=the pixel line.
  $FCE8,$02,b$01 Keep only bits 0-2 (the pixel line inside the character row).
  $FCEA,$02 Add this to #REGh.
N $FCEC Work out the low byte of the address.
  $FCEC,$01 #REGa=the pixel line.
  $FCED,$02 Move the character row up from bits 3-5 to bits 5-7.
  $FCEF,$02,b$01 Keep only bits 5-7.
  $FCF1,$02 Set #REGl to this combined with the column.
  $FCF3,$01 Return.

c $FCF4 Scroll Window: Next Pixel Line
@ $FCF4 label=ScrollWindow_NextLine
D $FCF4 Moves #REGhl down one pixel line on the screen.
R $FCF4 HL Screen address
R $FCF4 O:HL Screen address of the pixel line below
E $FCF4 View the equivalent code in;
. #LIST
. { #SIDNEY$FC5B }
. LIST#
  $FCF4,$01 Move down one pixel line.
  $FCF5,$01 #REGa=the high byte of the new address.
  $FCF6,$02,b$01 Keep only bits 0-2 (the pixel line inside the character row).
  $FCF8,$01 Return if this is still in the same character row.
  $FCF9,$04 Move down to the next character row (add #N$20 to #REGl).
  $FCFD,$01 Return if this is in the next third of the screen.
  $FCFE,$04 Else move back up to the top pixel line (subtract #N$08 from #REGh).
  $FD02,$01 Return.

c $FD03 Scroll Window: Fill Bottom Line
@ $FD03 label=ScrollWindow_FillLine
D $FD03 Fills the bottom pixel line of the window with the byte at #R$FCA7.
R $FD03 BC Width of the window
R $FD03 HL Screen address of the left-hand end of the bottom pixel line
E $FD03 View the equivalent code in;
. #LIST
. { #SIDNEY$FC6C }
. LIST#
  $FD03,$04 Write the fill byte from *#R$FCA7 to the first character.
  $FD07,$03 #REGde=the address of the next character.
  $FD0A,$01 Decrease the width by one, as the first character is done.
  $FD0B,$02 Copy the fill byte along the rest of the pixel line.
  $FD0D,$01 Return.

c $FD0E Print String
@ $FD0E label=PrintString
D $FD0E Prints the BASIC string "s$" at the current print position in a
. 64-column font. It finds the string with the ROM routine
. #SKOOLKID$28B2(LOOK-VARS), using the name at #R$FD94, and stops with an
. error if it is missing. Codes below #N$20 go straight to RST #N$10;
. codes from #N$90 upwards are skipped.
E $FD0E View the equivalent code in;
. #LIST
. { #SIDNEY$FC86 }
. LIST#
  $FD0E,$04 Write #N$00 to *#R$FD97.
  $FD12,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
N $FD17 Find the string. The ROM reads the name of the variable from the address
. in #SKOOLKID$5C5D(CH_ADD), so point this at the name for a moment.
  $FD17,$04 Stash *#SKOOLKID$5C5D(CH_ADD) on the stack.
  $FD1B,$06 Point #SKOOLKID$5C5D(CH_ADD) at #R$FD94.
  $FD21,$03 Call #SKOOLKID$28B2(LOOK-VARS).
  $FD24,$04 Restore #SKOOLKID$5C5D(CH_ADD) from the stack, and leave the address
. of the variable there instead.
  $FD28,$01 Restore the address of the variable from the stack.
  $FD29,$02 Jump to #R$FD2D if the variable was found.
  $FD2B,$01 Else stop with the error "Variable not found".
B $FD2C,$01 Error code for the RST #N$08 above.
@ $FD2D label=PrintString_Found
  $FD2D,$04 #REGbc=the length of the string.
  $FD31,$04 Jump to #R$FD4A if the string is empty.
N $FD35 Print each character of the string.
@ $FD35 label=PrintString_Loop
  $FD35,$02 #REGa=the next character of the string.
  $FD37,$04 Jump to #R$FD45 to skip the character if its code is #N$90 or above.
  $FD3B,$04 Jump to #R$FD42 if its code is #N$20 or above.
  $FD3F,$01 Else send the control code straight to the ROM.
  $FD40,$02 Jump to #R$FD45.
@ $FD42 label=PrintString_Printable
  $FD42,$03 Call #R$FD56.
@ $FD45 label=PrintString_NextCharacter
  $FD45,$01 Decrease the length of the string by one.
  $FD46,$04 Jump back to #R$FD35 until the length is zero.
N $FD4A Nothing appears on the screen until both halves of a pair are ready, so
. print a space to finish off an odd number of characters. After an even number
. the space is not seen, as it only fills the first half of a new pair.
@ $FD4A label=PrintString_LastHalf
  $FD4A,$06 Jump to #R$FD55 if *#R$FD97 is zero.
  $FD50,$05 Call #R$FD56 with a space.
@ $FD55 label=PrintString_Return
  $FD55,$01 Return.

c $FD56 Print String: Print Character
@ $FD56 label=PrintString_Character
D $FD56 Builds two 4-pixel characters side by side in the UDG for "U" (graphic
. code #N$A4) from the font at #R$FD98, and prints that UDG after every
. second character. The count at #R$FD97 is odd while a half is waiting.
R $FD56 A Character code
E $FD56 View the equivalent code in;
. #LIST
. { #SIDNEY$FCC4 }
. LIST#
N $FD56 Find the character in the font.
  $FD56,$02 Subtract #N($20), as the font starts with a space.
  $FD58,$01 Stash the string pointer on the stack.
  $FD59,$05 #REGhl=the character number multiplied by #N($04), the number of
. bytes for each character.
  $FD5E,$04 Add the start of the font at #R$FD98.
  $FD62,$01 #REGde=the address of the character in the font.
  $FD63,$01 Stash the length of the string on the stack.
  $FD64,$07 Point #REGhl at the UDG for "U" (*#SKOOLKID$5C7B(UDG) plus
. #N($00A0,$04,$04)).
N $FD6B Build the UDG in two passes. The first pass uses the top nibble of each
. byte for the top four pixel lines, and the second pass uses the bottom nibble
. for the bottom four.
  $FD6B,$02 #REGb=#N$02 (passes).
@ $FD6D label=PrintString_Character_PassLoop
  $FD6D,$01 Stash the address of the character in the font on the stack.
  $FD6E,$02 #REGc=#N$04 (bytes in each character).
@ $FD70 label=PrintString_Character_LineLoop
  $FD70,$01 #REGa=the next byte of the character.
  $FD71,$04 Jump to #R$FD79 on the second pass, as the pixels are already in the
. bottom nibble.
  $FD75,$04 Move the top nibble down to the bottom nibble.
@ $FD79 label=PrintString_Character_AddPixels
  $FD79,$02 Move the right half of the UDG line over to the left, and put the
. new pixels in the right half.
  $FD7B,$02 Move on to the next line of the UDG and the next byte of the font.
  $FD7D,$03 Decrease the byte counter by one and loop back to #R$FD70 until it
. is zero.
  $FD80,$01 Restore the address of the character in the font from the stack.
  $FD81,$02 Decrease the pass counter by one and loop back to #R$FD6D until it
. is zero.
  $FD83,$01 Restore the length of the string from the stack.
N $FD84 Print the UDG once it holds two characters.
  $FD84,$07 Increment *#R$FD97 by one.
  $FD8B,$04 Jump to #R$FD92 if this was only the first half of a pair.
  $FD8F,$03 Print the UDG (graphic code #N$A4).
@ $FD92 label=PrintString_Character_Return
  $FD92,$01 Restore the string pointer from the stack.
  $FD93,$01 Return.

b $FD94 Print String Data
@ $FD94 label=PrintString_VariableName
D $FD94 Data used by #R$FD0E.
E $FD94 View the equivalent code in;
. #LIST
. { #SIDNEY$FC83 }
. LIST#
T $FD94,$03 Name of the string variable to print ("S$", then a space).
@ $FD97 label=PrintString_HalfFlag
  $FD97,$01 Number of characters printed so far. Bit 0 is set while half of a
. pair is waiting.

b $FD98 Font
@ $FD98 label=Font
D $FD98 The 4x8 font used by #R$FD0E for character codes #N$20 to #N$8F. Each
. character is four bytes. The top nibbles hold the top four pixel lines, and
. the bottom nibbles hold the bottom four.
E $FD98 View the equivalent code in;
. #LIST
. { #SIDNEY$FD03 }
. LIST#
  $FD98,$01C0,$04

i $FF58
