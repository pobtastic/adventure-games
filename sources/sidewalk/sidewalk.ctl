; Copyright Infogrames 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @start
@ $4000 org=$4000
> $4000 @rom
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#FACT()(anchor,text) #LINK(Facts#$anchor)($text))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#PICTURE(addr,width,height,attr=$07)(name)#PUSHS #POKES$4000,$00,$1800;$5800,$attr,$0300;$5BFE,$00,$02#SIM(start=$C979,stop=$00,sp=$5BFE,bc=$width*$height*$08,de=$F200,hl=$addr)#SIM(start=$C9D0,stop=$00,sp=$5BFE,bc=$width*$100+$height,de=$F200,hl=$00)#SCR$02,$00,$00,$width,$height($name)#POPS)
> $4000 @expand=#DEF(#SPRITE(addr,width,height)(name)#UDGARRAY$width,attr=$47,scale=$02,step=$02,mask=$02(($addr+$01)-($addr+$01+($width*$height-$01)*$10)-($height*$10)-$10:$addr-($addr+($width*$height-$01)*$10)-($height*$10)-$10){$00,$00,$width*$10,$height*$10}($name))
> $4000 @expand=#DEF(#ROOM(id)(name)#PUSHS #POKES$4000,$00,$1800;$5800,$47,$0300;$FF10,$FF;$5BFE,$00,$02#SIM(start=$D0E2,stop=$00,sp=$5BFE)#SIM(start=$C8D5,stop=$00,sp=$5BFE,a=$id)#SIM(start=$C9D0,stop=$00,sp=$5BFE,bc=$100B,de=$F200,hl=$00)#SCR$02,$00,$00,$10,$0B($name)#POPS)
> $4000 @set-handle-unsupported-macros=1

b $4000 Loading Screen
@ $4000 label=Loading
D $4000 The picture shown while the game loads.
N $4000 #UDGTABLE
. { =h Sidewalk Loading Screen. }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00
i $5C00

b $6100 Graphics: Backdrop Three
@ $6100 label=Graphics_Backdrop_Three
D $6100 Backdrop #N($03), run-length encoded. Unpacked by #R$C979.
N $6100 #UDGTABLE
. { =h Backdrop #N($03) }
. { #PICTURE($6100,$10,$0B,$47)(backdrop-three) }
. UDGTABLE#
  $6100,$048F,$10

b $658F Graphics: Backdrop Seven
@ $658F label=Graphics_Backdrop_Seven
D $658F Backdrop #N($07), run-length encoded. Unpacked by #R$C979.
N $658F #UDGTABLE
. { =h Backdrop #N($07) }
. { #PICTURE($658F,$10,$0B,$47)(backdrop-seven) }
. UDGTABLE#
  $658F,$0476,$10

b $6A05 Graphics: Backdrop Four
@ $6A05 label=Graphics_Backdrop_Four
D $6A05 Backdrop #N($04), run-length encoded. Unpacked by #R$C979.
N $6A05 #UDGTABLE
. { =h Backdrop #N($04) }
. { #PICTURE($6A05,$10,$0B,$47)(backdrop-four) }
. UDGTABLE#
  $6A05,$04D2,$10

b $6ED7 Graphics: Backdrop One
@ $6ED7 label=Graphics_Backdrop_One
D $6ED7 Backdrop #N($01), run-length encoded. Unpacked by #R$C979.
N $6ED7 #UDGTABLE
. { =h Backdrop #N($01) }
. { #PICTURE($6ED7,$10,$0B,$47)(backdrop-one) }
. UDGTABLE#
  $6ED7,$0559,$10

b $7430 Graphics: Backdrop Nine
@ $7430 label=Graphics_Backdrop_Nine
D $7430 Backdrop #N($09), run-length encoded. Unpacked by #R$C979.
N $7430 #UDGTABLE
. { =h Backdrop #N($09) }
. { #PICTURE($7430,$10,$0B,$47)(backdrop-nine) }
. UDGTABLE#
  $7430,$046E,$10

b $789E Graphics: Backdrop Two
@ $789E label=Graphics_Backdrop_Two
D $789E Backdrop #N($02), run-length encoded. Unpacked by #R$C979.
N $789E #UDGTABLE
. { =h Backdrop #N($02) }
. { #PICTURE($789E,$10,$0B,$47)(backdrop-two) }
. UDGTABLE#
  $789E,$050E,$10

b $7DAC Graphics: Backdrop Five
@ $7DAC label=Graphics_Backdrop_Five
D $7DAC Backdrop #N($05), run-length encoded. Unpacked by #R$C979.
N $7DAC #UDGTABLE
. { =h Backdrop #N($05) }
. { #PICTURE($7DAC,$10,$0B,$47)(backdrop-five) }
. UDGTABLE#
  $7DAC,$04C5,$10

b $8271 Graphics: Backdrop Six
@ $8271 label=Graphics_Backdrop_Six
D $8271 Backdrop #N($06), run-length encoded. Unpacked by #R$C979.
N $8271 #UDGTABLE
. { =h Backdrop #N($06) }
. { #PICTURE($8271,$10,$0B,$47)(backdrop-six) }
. UDGTABLE#
  $8271,$048D,$10

b $86FE Graphics: Backdrop Eight
@ $86FE label=Graphics_Backdrop_Eight
D $86FE Backdrop #N($08), run-length encoded. Unpacked by #R$C979.
N $86FE #UDGTABLE
. { =h Backdrop #N($08) }
. { #PICTURE($86FE,$10,$0B,$47)(backdrop-eight) }
. UDGTABLE#
  $86FE,$054E,$10

b $8C4C Graphics: Item Ticket
@ $8C4C label=Graphics_Item_Ticket
D $8C4C Item picture #N($03), run-length encoded. Unpacked by #R$C979.
N $8C4C #UDGTABLE
. { =h Ticket }
. { #PICTURE($8C4C,$03,$06)(item-ticket) }
. UDGTABLE#
  $8C4C,$86,$10

b $8CD2 Graphics: Item Wallet
@ $8CD2 label=Graphics_Item_Wallet
D $8CD2 Item picture #N($01), run-length encoded. Unpacked by #R$C979.
N $8CD2 #UDGTABLE
. { =h Wallet }
. { #PICTURE($8CD2,$06,$04)(item-wallet) }
. UDGTABLE#
  $8CD2,$B5,$10

b $8D87 Graphics: Item Spanner
@ $8D87 label=Graphics_Item_Spanner
D $8D87 Item picture #N($02), run-length encoded. Unpacked by #R$C979.
N $8D87 #UDGTABLE
. { =h Spanner }
. { #PICTURE($8D87,$05,$04)(item-spanner) }
. UDGTABLE#
  $8D87,$5C,$10

b $8DE3 Graphics: Item Beer Mug
@ $8DE3 label=Graphics_Item_BeerMug
D $8DE3 Item picture #N($0B), run-length encoded. Unpacked by #R$C979.
N $8DE3 #UDGTABLE
. { =h Beer Mug }
. { #PICTURE($8DE3,$05,$04)(item-beer-mug) }
. UDGTABLE#
  $8DE3,$93,$10

b $8E76 Graphics: Bike Part Six
@ $8E76 label=Graphics_Item_Six
D $8E76 Item picture #N($06), run-length encoded. Unpacked by #R$C979.
N $8E76 #UDGTABLE
. { =h Bike Part #N($06) }
. { #PICTURE($8E76,$04,$05)(item-six) }
. UDGTABLE#
  $8E76,$3C,$10

b $8EB2 Graphics: Item Handlebars
@ $8EB2 label=Graphics_Item_Seven
D $8EB2 Item picture #N($07), run-length encoded. Unpacked by #R$C979.
N $8EB2 #UDGTABLE
. { =h Handlebars }
. { #PICTURE($8EB2,$05,$03)(item-handlebars) }
. UDGTABLE#
  $8EB2,$4F,$10

b $8F01 Graphics: Bike Part Eight
@ $8F01 label=Graphics_Item_Eight
D $8F01 Item picture #N($08), run-length encoded. Unpacked by #R$C979.
N $8F01 #UDGTABLE
. { =h Bike Part #N($08) }
. { #PICTURE($8F01,$06,$07)(item-eight) }
. UDGTABLE#
  $8F01,$A5,$10

b $8FA6 Graphics: Item Engine
@ $8FA6 label=Graphics_Item_Nine
D $8FA6 Item picture #N($09), run-length encoded. Unpacked by #R$C979.
N $8FA6 #UDGTABLE
. { =h Engine }
. { #PICTURE($8FA6,$03,$04)(item-engine) }
. UDGTABLE#
  $8FA6,$47,$10

b $8FED Graphics: Bike Part Ten
@ $8FED label=Graphics_Item_Ten
D $8FED Item picture #N($0A), run-length encoded. Unpacked by #R$C979.
N $8FED #UDGTABLE
. { =h Bike Part #N($0A) }
. { #PICTURE($8FED,$02,$04)(item-ten) }
. UDGTABLE#
  $8FED,$2E,$10

b $901B Graphics: Item Watch
@ $901B label=Graphics_Item_Watch
D $901B Item picture #N($00), run-length encoded. Unpacked by #R$C979.
N $901B #UDGTABLE
. { =h Watch }
. { #PICTURE($901B,$07,$04)(item-watch) }
. UDGTABLE#
  $901B,$78,$10

b $9093 Graphics: Item Wheel Four
@ $9093 label=Graphics_Item_Four
D $9093 Item picture #N($04), run-length encoded. Unpacked by #R$C979.
N $9093 #UDGTABLE
. { =h Wheel #N($04) }
. { #PICTURE($9093,$04,$04)(item-wheel-four) }
. UDGTABLE#
  $9093,$79,$10

b $910C Graphics: Item Wheel Five
@ $910C label=Graphics_Item_Five
D $910C Item picture #N($05), run-length encoded. Unpacked by #R$C979.
N $910C #UDGTABLE
. { =h Wheel #N($05) }
. { #PICTURE($910C,$04,$04)(item-wheel-five) }
. UDGTABLE#
  $910C,$77,$10

b $9183 Graphics: Action Icon Fight
@ $9183 label=Graphics_ActionIcon_Fight
D $9183 Action icon #N($03), uncompressed.
N $9183 #UDGTABLE
. { =h Fight }
. { #UDGARRAY$03,$79,$02($9183-$91C3-$18-$08){$00,$00,$30,$30}(icon-fight) }
. UDGTABLE#
  $9183,$48,$10

b $91CB Graphics: Action Icon Talk
@ $91CB label=Graphics_ActionIcon_Talk
D $91CB Action icon #N($01), uncompressed.
N $91CB #UDGTABLE
. { =h Talk }
. { #UDGARRAY$03,$79,$02($91CB-$920B-$18-$08){$00,$00,$30,$30}(icon-talk) }
. UDGTABLE#
  $91CB,$48,$10

b $9213 Graphics: Action Icon Escape
@ $9213 label=Graphics_ActionIcon_Escape
D $9213 Action icon #N($02), uncompressed.
N $9213 #UDGTABLE
. { =h Escape }
. { #UDGARRAY$06,$79,$02($9213-$929B-$18-$08){$00,$00,$60,$30}(icon-escape) }
. UDGTABLE#
  $9213,$90,$10

b $92A3 Graphics: Portrait Gang Member
@ $92A3 label=Graphics_Portrait_GangMember
D $92A3 Panel picture #N($00), run-length encoded. Unpacked by #R$C979.
N $92A3 #UDGTABLE
. { =h Gang Member }
. { #PICTURE($92A3,$09,$0B)(portrait-gang-member) }
. UDGTABLE#
  $92A3,$02D4,$10

b $9577 Graphics: Portrait Player Beaten
@ $9577 label=Graphics_Portrait_PlayerBeaten
D $9577 Panel picture #N($0A), run-length encoded. Unpacked by #R$C979.
N $9577 #UDGTABLE
. { =h Player: Beaten }
. { #PICTURE($9577,$09,$0B)(portrait-player-beaten) }
. UDGTABLE#
  $9577,$028B,$10

b $9802 Graphics: Portrait Player Winning
@ $9802 label=Graphics_Portrait_PlayerWinning
D $9802 Panel picture #N($0B), run-length encoded. Unpacked by #R$C979.
N $9802 #UDGTABLE
. { =h Player: Winning }
. { #PICTURE($9802,$09,$0B)(portrait-player-winning) }
. UDGTABLE#
  $9802,$0275,$10

b $9A77 Graphics: Portrait Girlfriend
@ $9A77 label=Graphics_Portrait_Girlfriend
D $9A77 Panel picture #N($05), run-length encoded. Unpacked by #R$C979.
N $9A77 #UDGTABLE
. { =h Girlfriend }
. { #PICTURE($9A77,$09,$0B)(portrait-girlfriend) }
. UDGTABLE#
  $9A77,$0267,$10

b $9CDE Graphics: Portrait Mechanic
@ $9CDE label=Graphics_Portrait_Mechanic
D $9CDE Panel picture #N($07), run-length encoded. Unpacked by #R$C979.
N $9CDE #UDGTABLE
. { =h Mechanic }
. { #PICTURE($9CDE,$09,$0B)(portrait-mechanic) }
. UDGTABLE#
  $9CDE,$025E,$10

b $9F3C Graphics: Portrait Hippie
@ $9F3C label=Graphics_Portrait_Hippie
D $9F3C Panel picture #N($09), run-length encoded. Unpacked by #R$C979.
N $9F3C #UDGTABLE
. { =h Hippie }
. { #PICTURE($9F3C,$09,$0B)(portrait-hippie) }
. UDGTABLE#
  $9F3C,$0143,$10

b $A07F Graphics: Portrait Germaine
@ $A07F label=Graphics_Portrait_Germaine
D $A07F Panel picture #N($04), run-length encoded. Unpacked by #R$C979.
N $A07F #UDGTABLE
. { =h Germaine }
. { #PICTURE($A07F,$09,$0B)(portrait-germaine) }
. UDGTABLE#
  $A07F,$0240,$10

b $A2BF Graphics: Portrait Record Shop
@ $A2BF label=Graphics_Portrait_RecordShop
D $A2BF Panel picture #N($06), run-length encoded. Unpacked by #R$C979.
N $A2BF #UDGTABLE
. { =h Record Shop }
. { #PICTURE($A2BF,$09,$0B)(portrait-record-shop) }
. UDGTABLE#
  $A2BF,$02F0,$10

b $A5AF Graphics: Portrait Punk Girl
@ $A5AF label=Graphics_Portrait_PunkGirl
D $A5AF Panel picture #N($08), run-length encoded. Unpacked by #R$C979.
N $A5AF #UDGTABLE
. { =h Punk Girl }
. { #PICTURE($A5AF,$09,$0B)(portrait-punk-girl) }
. UDGTABLE#
  $A5AF,$02F9,$10

b $A8A8 Graphics: Portrait Player Telephone
@ $A8A8 label=Graphics_Portrait_PlayerTelephone
D $A8A8 Panel picture #N($0C), run-length encoded. Unpacked by #R$C979.
N $A8A8 #UDGTABLE
. { =h Player: Telephone }
. { #PICTURE($A8A8,$09,$0B)(portrait-player-telephone) }
. UDGTABLE#
  $A8A8,$028E,$10

b $AB36 Graphics: Portrait Player
@ $AB36 label=Graphics_Portrait_Player
D $AB36 Panel picture #N($0D), run-length encoded. Unpacked by #R$C979.
N $AB36 #UDGTABLE
. { =h Player }
. { #PICTURE($AB36,$09,$0B)(portrait-player) }
. UDGTABLE#
  $AB36,$0248,$10

b $AD7E Graphics: Large Player Front
@ $AD7E label=Graphics_LargePlayer_One
D $AD7E Large player sprite (seven characters by nine), as pairs of mask and
. pixel bytes. Used when bit 0 of *#R$D555 is set.
N $AD7E #UDGTABLE
. { =h Large Player: Front }
. { #SPRITE($AD7E,$07,$09)(large-player-front) }
. UDGTABLE#
  $AD7E,$03F0,$10

b $B16E Graphics: Large Player Back
@ $B16E label=Graphics_LargePlayer_Two
D $B16E Large player sprite (seven characters by nine), as pairs of mask and
. pixel bytes. Used when bit 0 of *#R$D555 is reset.
N $B16E #UDGTABLE
. { =h Large Player: Back }
. { #SPRITE($B16E,$07,$09)(large-player-back) }
. UDGTABLE#
  $B16E,$03F0,$10

u $B55E
  $B55E,$23,$10

b $B581 Graphics: Fighter Standing
@ $B581 label=Graphics_Fighter_Standing
D $B581 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $B581 #UDGTABLE
. { =h Standing }
. { #SPRITE($B584,$03,$04)(fighter-standing) }
. UDGTABLE#
  $B581,$03 Header.
  $B584,$C0,$06

b $B644 Graphics: Fighter Walking One
@ $B644 label=Graphics_Fighter_Walking_One
D $B644 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $B644 #UDGTABLE
. { =h Walking (#N($01)) }
. { #SPRITE($B647,$03,$04)(fighter-walking-one) }
. UDGTABLE#
  $B644,$03 Header.
  $B647,$C0,$06

b $B707 Graphics: Fighter Walking Two
@ $B707 label=Graphics_Fighter_Walking_Two
D $B707 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $B707 #UDGTABLE
. { =h Walking (#N($02)) }
. { #SPRITE($B70A,$04,$04)(fighter-walking-two) }
. UDGTABLE#
  $B707,$03 Header.
  $B70A,$0100,$08

b $B80A Graphics: Fighter Walking Three
@ $B80A label=Graphics_Fighter_Walking_Three
D $B80A One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $B80A #UDGTABLE
. { =h Walking (#N($03)) }
. { #SPRITE($B80D,$03,$04)(fighter-walking-three) }
. UDGTABLE#
  $B80A,$03 Header.
  $B80D,$C0,$06

b $B8CD Graphics: Fighter Walking Four
@ $B8CD label=Graphics_Fighter_Walking_Four
D $B8CD One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $B8CD #UDGTABLE
. { =h Walking (#N($04)) }
. { #SPRITE($B8D0,$03,$04)(fighter-walking-four) }
. UDGTABLE#
  $B8CD,$03 Header.
  $B8D0,$C0,$06

b $B990 Graphics: Fighter Opponent One
@ $B990 label=Graphics_Fighter_Opponent_One
D $B990 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $B990 #UDGTABLE
. { =h Opponent (#N($01)) }
. { #SPRITE($B993,$04,$04)(fighter-opponent-one) }
. UDGTABLE#
  $B990,$03 Header.
  $B993,$0100,$08

b $BA93 Graphics: Fighter Opponent Two
@ $BA93 label=Graphics_Fighter_Opponent_Two
D $BA93 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BA93 #UDGTABLE
. { =h Opponent (#N($02)) }
. { #SPRITE($BA96,$03,$04)(fighter-opponent-two) }
. UDGTABLE#
  $BA93,$03 Header.
  $BA96,$C0,$06

b $BB56 Graphics: Fighter Opponent Three
@ $BB56 label=Graphics_Fighter_Opponent_Three
D $BB56 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BB56 #UDGTABLE
. { =h Opponent (#N($03)) }
. { #SPRITE($BB59,$04,$04)(fighter-opponent-three) }
. UDGTABLE#
  $BB56,$03 Header.
  $BB59,$0100,$08

b $BC59 Graphics: Fighter Opponent Four
@ $BC59 label=Graphics_Fighter_Opponent_Four
D $BC59 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BC59 #UDGTABLE
. { =h Opponent (#N($04)) }
. { #SPRITE($BC5C,$04,$04)(fighter-opponent-four) }
. UDGTABLE#
  $BC59,$03 Header.
  $BC5C,$0100,$08

b $BD5C Graphics: Fighter Long Recoil
@ $BD5C label=Graphics_Fighter_Long_Recoil
D $BD5C One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BD5C #UDGTABLE
. { =h Long Recoil }
. { #SPRITE($BD5F,$04,$04)(fighter-long-recoil) }
. UDGTABLE#
  $BD5C,$03 Header.
  $BD5F,$0100,$08

b $BE5F Graphics: Fighter Short Recoil
@ $BE5F label=Graphics_Fighter_Short_Recoil
D $BE5F One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BE5F #UDGTABLE
. { =h Short Recoil }
. { #SPRITE($BE62,$03,$04)(fighter-short-recoil) }
. UDGTABLE#
  $BE5F,$03 Header.
  $BE62,$C0,$06

b $BF22 Graphics: Fighter Diagonal Attack One
@ $BF22 label=Graphics_Fighter_Diagonal_Attack_One
D $BF22 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BF22 #UDGTABLE
. { =h Diagonal Attack (#N($01)) }
. { #SPRITE($BF25,$03,$04)(fighter-diagonal-attack-one) }
. UDGTABLE#
  $BF22,$03 Header.
  $BF25,$C0,$06

b $BFE5 Graphics: Fighter Diagonal Attack Two
@ $BFE5 label=Graphics_Fighter_Diagonal_Attack_Two
D $BFE5 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $BFE5 #UDGTABLE
. { =h Diagonal Attack (#N($02)) }
. { #SPRITE($BFE8,$04,$04)(fighter-diagonal-attack-two) }
. UDGTABLE#
  $BFE5,$03 Header.
  $BFE8,$0100,$08

b $C0E8 Graphics: Fighter Forward Attack One
@ $C0E8 label=Graphics_Fighter_Forward_Attack_One
D $C0E8 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C0E8 #UDGTABLE
. { =h Forward Attack (#N($01)) }
. { #SPRITE($C0EB,$04,$04)(fighter-forward-attack-one) }
. UDGTABLE#
  $C0E8,$03 Header.
  $C0EB,$0100,$08

b $C1EB Graphics: Fighter Forward Attack Two
@ $C1EB label=Graphics_Fighter_Forward_Attack_Two
D $C1EB One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C1EB #UDGTABLE
. { =h Forward Attack (#N($02)) }
. { #SPRITE($C1EE,$04,$04)(fighter-forward-attack-two) }
. UDGTABLE#
  $C1EB,$03 Header.
  $C1EE,$0100,$08

b $C2EE Graphics: Fighter Forward Attack Three
@ $C2EE label=Graphics_Fighter_Forward_Attack_Three
D $C2EE One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C2EE #UDGTABLE
. { =h Forward Attack (#N($03)) }
. { #SPRITE($C2F1,$04,$04)(fighter-forward-attack-three) }
. UDGTABLE#
  $C2EE,$03 Header.
  $C2F1,$0100,$08

b $C3F1 Graphics: Fighter Low Attack One
@ $C3F1 label=Graphics_Fighter_Low_Attack_One
D $C3F1 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C3F1 #UDGTABLE
. { =h Low Attack (#N($01)) }
. { #SPRITE($C3F4,$03,$04)(fighter-low-attack-one) }
. UDGTABLE#
  $C3F1,$03 Header.
  $C3F4,$C0,$06

b $C4B4 Graphics: Fighter Low Attack Two
@ $C4B4 label=Graphics_Fighter_Low_Attack_Two
D $C4B4 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C4B4 #UDGTABLE
. { =h Low Attack (#N($02)) }
. { #SPRITE($C4B7,$03,$04)(fighter-low-attack-two) }
. UDGTABLE#
  $C4B4,$03 Header.
  $C4B7,$C0,$06

b $C577 Graphics: Fighter High Attack One
@ $C577 label=Graphics_Fighter_High_Attack_One
D $C577 One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C577 #UDGTABLE
. { =h High Attack (#N($01)) }
. { #SPRITE($C57A,$03,$04)(fighter-high-attack-one) }
. UDGTABLE#
  $C577,$03 Header.
  $C57A,$C0,$06

b $C63A Graphics: Fighter High Attack Two
@ $C63A label=Graphics_Fighter_High_Attack_Two
D $C63A One of the animation frames listed at #R$D595: a three-byte header (the
. second byte is the width in characters), then pairs of mask and pixel bytes,
. four characters high.
N $C63A #UDGTABLE
. { =h High Attack (#N($02)) }
. { #SPRITE($C63D,$03,$04)(fighter-high-attack-two) }
. UDGTABLE#
  $C63A,$03 Header.
  $C63D,$C0,$06

u $C6FD
  $C6FD,$03

s $C700 Mirror Table Buffer
@ $C700 label=Mirror_Table
D $C700 Filled by #R$D0E2 with the reversed bits of every byte value, so that
. pictures can be drawn facing the other way.
  $C700,$0100

c $C800 Game Entry Point
@ $C800 label=GameEntryPoint
D $C800 Sets up a new game, shows the menu, then runs the main loop.
  $C800,$04 Disable interrupts and move the stack to the top of memory.
  $C804,$03 Call #R$CD3E.
  $C807,$01 Wait for the next interrupt.
  $C808,$05 Write #N$FF to *#R$FF25 to stop the clock.
  $C80D,$03 Call #R$ECE0.
  $C810,$04 Write #N$00 to *#R$CCB3, as if the player had arrived by going up.
  $C814,$03 Call #R$CCB4 to enter room #N$00.
  $C817,$03 Call #R$D8F2.
  $C81A,$03 Call #R$ECCA.
N $C81D The main loop.
@ $C81D label=Main_Loop
  $C81D,$03 Call #R$D0D0.
@ $C820 label=Main_Loop_SkipControls
  $C820,$03 Call #R$D2F8.
  $C823,$03 Call #R$CB1B.
  $C826,$07 Call #R$EAA9 if a fight is in progress (bit 7 of *#R$FF18 is set).
  $C82D,$04 Point #REGix at the player's state (#R$D555).
  $C831,$03 Call #R$CA6E.
  $C834,$07 Call #R$C9AD if the player is side-on (the large pictures are
. drawn straight to the screen).
  $C83B,$03 Wait for three interrupts.
  $C83E,$07 Jump to #R$EC3F if the game has been won.
  $C845,$07 Jump to #R$EC3F if time has run out.
  $C84C,$03 Call #R$D104.
N $C84F Has the player walked out of the room?
  $C84F,$08 Jump to #R$C81D if bit 0 of *#R$FF19 (leaving the room) is reset.
  $C857,$02 Clear the "leaving the room" flag.
  $C859,$06 Call #R$CC99 with the direction the player is leaving in.
  $C85F,$03 Jump to #R$C81D if there's no exit that way.
  $C862,$03 Call #R$CCB4.
  $C865,$04 Wait for four interrupts.
  $C869,$08 Forget the controls that were pressed: write #N$00 to *#R$FF29 and
. #N$FF to *#R$FF28.
  $C871,$03 Jump to #R$C820.

c $C874 Unpack Item Picture
@ $C874 label=Unpack_ItemPicture
D $C874 Unpacks the picture of an item, and works out where to draw it.
R $C874 A Item number (#N$00-#N$0C)
R $C874 O:A The item's state (zero if it's held)
R $C874 O:B Width in characters
R $C874 O:C Height in characters
R $C874 O:DE Address of the unpacked picture
R $C874 O:H Row
R $C874 O:L Column
  $C874,$0E Point #REGix at the nine-byte record for this item in #R$D1B1.
  $C882,$03 Call #R$C8B1.
  $C885,$04 Fetch the unpacked size into #REGbc.
  $C889,$07 Unpack the picture to #R$F780 using #R$C979.
  $C890,$03 Point #REGde at the unpacked picture.
N $C893 The parts of the bike are drawn fitted together once the player has
. the spanner.
@ $C893 label=Get_ItemPosition
  $C893,$06 Load the width and height into #REGb and #REGc.
  $C899,$0A Jump to #R$C8AA if the player doesn't have the spanner
. (*#R$D1B1(#N$D1CB) is non-zero), with the item's state in #REGa.
  $C8A3,$06 Load the first position into #REGh and #REGl.
  $C8A9,$01 Return.
@ $C8AA label=Get_ItemPosition_Apart
  $C8AA,$06 Load the second position into #REGh and #REGl.
  $C8B0,$01 Return.

c $C8B1 Get Item Picture Address
@ $C8B1 label=Get_ItemPictureAddress
D $C8B1 Looks up the address of the picture for an item.
R $C8B1 IX Address of the item record
R $C8B1 O:DE Address of the packed picture
R $C8B1 O:HL Address of the high byte of the table entry
  $C8B1,$0C Point #REGhl at the entry for this picture in #R$D140.
  $C8BD,$03 Fetch the picture address into #REGde.
  $C8C0,$01 Return.

c $C8C1 Erase Item
@ $C8C1 label=Erase_Item
D $C8C1 Blanks out the space taken up by an item. Nothing calls this.
R $C8C1 A Item number
  $C8C1,$0E Point #REGix at the nine-byte record for this item in #R$D1B1.
  $C8CF,$03 Call #R$C893.
  $C8D2,$03 Jump to #R$CAF7.

c $C8D5 Unpack Backdrop
@ $C8D5 label=Unpack_Backdrop
D $C8D5 Unpacks the backdrop for a room into #R$F200. Rooms #N($07), #N$0B and
. #N$0C use the same backdrops as other rooms, but turned round.
R $C8D5 A Room number
  $C8D5,$06 Return if this is already the current room.
  $C8DB,$04 Write the room number to *#R$FF10.
  $C8DF,$0C Point #REGhl at the fifteen-byte record for this room in #R$D226.
  $C8EB,$03 Write the address of the record to *#R$FF12.
  $C8EE,$04 Fetch the backdrop number from the last byte of the record.
  $C8F2,$0B Fetch the address of the backdrop from #R$D12E into #REGhl.
  $C8FD,$09 Unpack the backdrop to #R$F200 using #R$C979.
  $C906,$06 Return if the room number is less than #N$07.
  $C90C,$02 Jump to #R$C914 if this is room #N$07.
  $C90E,$06 Return if the room number is less than #N($0B), or #N$0D or more.
N $C914 Turn the backdrop round: first reverse the bits in each byte, using
. #R$C700.
N $C914 #UDGTABLE
. { =h Room #N$07 }
. { #ROOM($07)(room-seven) }
. { =h Room #N$0B }
. { #ROOM($0B)(room-eleven) }
. { =h Room #N$0C }
. { #ROOM($0C)(room-twelve) }
. UDGTABLE#
@ $C914 label=Unpack_Backdrop_Mirror
  $C914,$06 Set the length of the backdrop in #REGbc, and point #REGhl at it.
  $C91A,$03 Point #REGde at #R$C700.
@ $C91D label=Unpack_Backdrop_MirrorByte
  $C91D,$03 Replace the byte with its mirror image.
  $C920,$02 Move on to the next byte.
  $C922,$05 Jump to #R$C91D until every byte has been reversed.
N $C927 Then swap the columns, working in from both edges.
  $C927,$06 Point #REGde at the first column and #REGhl at the last one.
  $C92D,$03 Set counters: #N$58 bytes in a column, and #N$08 pairs of columns.
@ $C930 label=Unpack_Backdrop_SwapColumn
  $C930,$01 Stash the counters on the stack.
@ $C931 label=Unpack_Backdrop_SwapByte
  $C931,$05 Swap the two bytes.
  $C936,$04 Move on to the next bytes, and jump to #R$C931 until the columns
. have been swapped.
  $C93A,$04 Point #REGhl at the column to the left.
  $C93E,$01 Restore the counters from the stack.
  $C93F,$04 Jump to #R$C930 until every column has been swapped.
  $C943,$01 Return.

c $C944 Draw Player Portrait
@ $C944 label=Draw_PlayerPortrait
D $C944 Draws one of the pictures of the player in the panel on the left.
R $C944 A Picture (#N$00=beaten, #N$01=won a fight, #N$02=on the telephone, #N$03=normal)
  $C944,$03 Set the position to the left edge of the screen.
  $C947,$02 The pictures of the player start at the eleventh entry in #R$D185.
  $C949,$03 Jump to #R$C94F.

c $C94C Draw Character Portrait
@ $C94C label=Draw_CharacterPortrait
D $C94C Draws the picture of another character in the panel on the right.
R $C94C A Character number, less one
  $C94C,$03 Set the position to the top row, column #N$17.
N $C94F Used for both panels.
@ $C94F label=Draw_Portrait
  $C94F,$01 Stash the position on the stack.
  $C950,$0C Fetch the address of the picture from #R$D185 into #REGhl.
  $C95C,$09 Unpack the picture to #R$F780 using #R$C979.
  $C965,$0B Draw the picture (#N$09 characters wide, #N$0B high) using
. #R$C9D0.
  $C970,$09 Colour it white on black using #R$CFBE.

c $C979 Unpack Picture
@ $C979 label=Unpack_Picture
D $C979 Unpacks run-length encoded data. Each block starts with a count: if
. bit 7 is set, the next byte is repeated; otherwise that many bytes are copied.
. A zero ends the data.
R $C979 BC Unpacked size
R $C979 DE Where to unpack it
R $C979 HL Address of the packed data
  $C979,$04 Return if the data doesn't start with #N($01), as it isn't packed.
  $C97D,$0A Work out the last address to write to, and write it to *#R$FF14.
  $C987,$01 Clear the carry flag for the subtraction below.
@ $C988 label=Unpack_Picture_Loop
  $C988,$08 Return if the destination has gone past the last address.
  $C990,$02 Restore the address of the packed data.
  $C992,$03 Fetch the count.
  $C995,$03 Jump to #R$C9A1 if this is a repeated byte.
  $C998,$01 Return if this is the end of the data.
  $C999,$05 Copy that many bytes.
  $C99E,$03 Jump to #R$C988.
@ $C9A1 label=Unpack_Picture_Repeat
  $C9A1,$02,b$01 Keep only the count.
  $C9A3,$03 Fetch the byte to repeat.
@ $C9A6 label=Unpack_Picture_RepeatLoop
  $C9A6,$04 Write the byte until the count reaches zero.
  $C9AA,$03 Jump to #R$C988.

c $C9AD Draw Fighter Strip
@ $C9AD label=Draw_FighterStrip
D $C9AD Copies the strip that the fighters are drawn on to the screen.
  $C9AD,$06 Set the position from the row in *#R$FF06, and column #N$09.
  $C9B3,$09 Draw the strip from #R$FB40 (#N$10 characters wide, #N$04 high)
. using #R$C9D0.

c $C9BC Draw Backdrop
@ $C9BC label=Draw_Backdrop
D $C9BC Draws the unpacked backdrop.
  $C9BC,$0B Colour the area bright white on black using #R$CFBE.
  $C9C7,$09 Set the position to the top row, column #N($09), the source to
. #R$F200, and the size to #N$10 by #N$0B characters.

c $C9D0 Draw Picture
@ $C9D0 label=Draw_Picture
D $C9D0 Draws an unpacked picture. The data is held one column at a time, from
. top to bottom.
R $C9D0 B Width in characters
R $C9D0 C Height in characters
R $C9D0 DE Address of the picture
R $C9D0 H Row
R $C9D0 L Column
  $C9D0,$03 Call #R$CB87.
  $C9D3,$06 Return if the width or the height is zero.
@ $C9D9 label=Draw_Picture_Loop
  $C9D9,$02 Stash the size and the screen address on the stack.
  $C9DB,$03 Call #R$C9E4.
  $C9DE,$02 Restore the screen address and the size from the stack.
  $C9E0,$03 Move right one character, and jump to #R$C9D9 until every column
. has been drawn.
  $C9E3,$01 Return.
N $C9E4 Draw one column.
@ $C9E4 label=Draw_PictureColumn
  $C9E4,$02 Set a counter for the #N$08 lines in a character.
@ $C9E6 label=Draw_PictureColumn_Loop
  $C9E6,$06 Copy a byte to the screen, until the character is complete.
  $C9EC,$0A Move down to the next character row.
@ $C9F6 label=Draw_PictureColumn_Next
  $C9F6,$04 Jump to #R$C9E4 until the column is complete.
  $C9FA,$01 Return.

c $C9FB Draw Picture Over Background
@ $C9FB label=Draw_PictureOver
D $C9FB As #R$C9D0, but merges the picture with what's already on the screen.
R $C9FB B Width in characters
R $C9FB C Height in characters
R $C9FB DE Address of the picture
R $C9FB H Row
R $C9FB L Column
  $C9FB,$03 Call #R$CB87.
  $C9FE,$06 Return if the width or the height is zero.
@ $CA04 label=Draw_PictureOver_Loop
  $CA04,$02 Stash the size and the screen address on the stack.
  $CA06,$03 Call #R$CA0F.
  $CA09,$02 Restore the screen address and the size from the stack.
  $CA0B,$03 Move right one character, and jump to #R$CA04 until every column
. has been drawn.
  $CA0E,$01 Return.
N $CA0F Draw one column.
@ $CA0F label=Draw_PictureOverColumn
  $CA0F,$02 Set a counter for the #N$08 lines in a character.
@ $CA11 label=Draw_PictureOverColumn_Loop
  $CA11,$07 Merge a byte with the screen, until the character is complete.
  $CA18,$0A Move down to the next character row.
@ $CA22 label=Draw_PictureOverColumn_Next
  $CA22,$04 Jump to #R$CA0F until the column is complete.
  $CA26,$01 Return.

c $CA27 Draw Large Player
@ $CA27 label=Draw_LargePlayer
D $CA27 Draws the player facing towards the front or the back, straight on to
. the screen.
  $CA27,$03 Set the size to #N$07 characters wide and #N$09 high.
  $CA2A,$04 Point #REGix at the player's state (#R$D555).
  $CA2E,$09 Point #REGde at the back view (#R$B16E) if the player is facing
. away.
  $CA37,$03 Otherwise, point #REGde at the front view (#R$AD7E).
@ $CA3A label=Draw_LargePlayer_Position
  $CA3A,$0E Write the size, and the position within the backdrop, to the
. player's state.
  $CA48,$03 Point #REGhl at #N$404D (screen buffer).
@ $CA4B label=Draw_LargePlayer_Column
  $CA4B,$02 Stash the size and the screen address on the stack.
@ $CA4D label=Draw_LargePlayer_Character
  $CA4D,$02 Set a counter for the #N$08 lines in a character.
@ $CA4F label=Draw_LargePlayer_Line
  $CA4F,$07 Mask the screen byte, then merge the picture byte with it.
  $CA56,$04 Move on to the next line, and jump to #R$CA4F until the character
. is complete.
  $CA5A,$0A Move down to the next character row.
@ $CA64 label=Draw_LargePlayer_Next
  $CA64,$04 Jump to #R$CA4D until the column is complete.
  $CA68,$02 Restore the screen address and the size from the stack.
  $CA6A,$03 Move right one character, and jump to #R$CA4B until every column
. has been drawn.
  $CA6D,$01 Return.

c $CA6E Draw Fighter
@ $CA6E label=Draw_Fighter
D $CA6E Draws the player or the opponent on to the strip at #R$FB40.
R $CA6E IX Address of the fighter's state
  $CA6E,$03 The opponent's action is #N($10), so this offset makes it use the
. ninth entry in #R$D583.
  $CA71,$07 Jump to #R$CA7F if this is the opponent.
  $CA78,$04 Jump to #R$CA27 if the player is facing the front or the back.
  $CA7C,$03 No offset is needed for the player.
@ $CA7F label=Draw_Fighter_FindFrame
  $CA7F,$0D Fetch the list of frames for this action into #REGhl.
  $CA8C,$08 Point #REGhl at the entry for the current frame.
  $CA94,$05 Fetch the frame address into #REGde, and its width into #REGb.
  $CA99,$08 Write the size to the fighter's state. Every frame is #N$04
. characters high.
  $CAA1,$06 Write the row from *#R$FF06 to the fighter's state.
  $CAA7,$09 Write the column within the backdrop to the fighter's state.
  $CAB0,$07 Jump to #R$CACB if the fighter is facing left.
N $CAB7 Draw the frame facing right.
  $CAB7,$03 Call #R$CB79.
  $CABA,$05 Set a counter for the number of bytes in the frame.
@ $CABF label=Draw_Fighter_Loop
  $CABF,$07 Mask the byte in the strip, then merge the picture byte with it.
  $CAC6,$04 Move on to the next byte, and jump to #R$CABF until the frame is
. complete.
  $CACA,$01 Return.
N $CACB Draw the frame facing left, starting with its last column.
@ $CACB label=Draw_Fighter_Mirrored
  $CACB,$07 Put the frame address in #REGhl', and point #REGde' at #R$C700.
  $CAD2,$07 Find the last column, then call #R$CB79.
  $CAD9,$03 Each column is #N$20 bytes before the last.
@ $CADC label=Draw_Fighter_MirroredColumn
  $CADC,$02 Stash the width and the strip address on the stack.
  $CADE,$02 Set a counter for the #N$20 lines in a column.
@ $CAE0 label=Draw_Fighter_MirroredLine
  $CAE0,$01 Fetch the byte from the strip.
  $CAE1,$0C Mask it with the mirror image of the mask, then merge the mirror
. image of the picture byte with it.
  $CAED,$04 Write it back, and jump to #R$CAE0 until the column is complete.
  $CAF1,$02 Move back a column.
  $CAF3,$03 Restore the width from the stack, and jump to #R$CADC until the
. frame is complete.
  $CAF6,$01 Return.

c $CAF7 Fill Area
@ $CAF7 label=Fill_Area
D $CAF7 Fills an area of the screen with solid ink.
R $CAF7 B Width in characters
R $CAF7 C Height in characters
R $CAF7 H Row
R $CAF7 L Column
  $CAF7,$03 Call #R$CB87.
  $CAFA,$02 Set the number of characters in a row in #REGe.
@ $CAFC label=Fill_Area_Loop
  $CAFC,$02 Stash the size and the screen address on the stack.
  $CAFE,$03 Call #R$CB07.
  $CB01,$02 Restore the screen address and the size from the stack.
  $CB03,$03 Move right one character, and jump to #R$CAFC until every column
. has been filled.
  $CB06,$01 Return.
N $CB07 Fill one column.
@ $CB07 label=Fill_Area_Column
  $CB07,$05 Set a counter for the #N$08 lines in a character, and keep the
. high byte of the screen address.
@ $CB0C label=Fill_Area_Line
  $CB0C,$04 Fill a line, and jump to #R$CB0C until the character is complete.
  $CB10,$06 Move down to the next character row.
@ $CB16 label=Fill_Area_Next
  $CB16,$04 Jump to #R$CB07 until the column is complete.
  $CB1A,$01 Return.

c $CB1B Restore Fighter Strip
@ $CB1B label=Restore_FighterStrip
D $CB1B Copies the four rows of the backdrop behind the fighters to #R$FB40,
. ready for them to be drawn.
  $CB1B,$0A Point #REGhl at the row in *#R$FF06 of the backdrop (#R$F200).
  $CB25,$03 Point #REGde at #R$FB40.
  $CB28,$04 Set a counter for the #N$10 columns, and the number of bytes to
. copy from each.
@ $CB2C label=Restore_FighterStrip_Loop
  $CB2C,$01 Stash the counters on the stack.
  $CB2D,$04 Copy #N$20 bytes.
  $CB31,$03 Skip the rest of the column.
  $CB34,$03 Restore the counters from the stack, and jump to #R$CB2C until
. every column has been copied.
  $CB37,$01 Return.

c $CB38 Erase Large Player
@ $CB38 label=Erase_LargePlayer
D $CB38 Redraws the part of the backdrop that's behind the large player.
R $CB38 IX Address of the player's state
  $CB38,$06 Fetch the row into #REGb and the column into #REGc.
  $CB3E,$0E Find the offset of this position in the backdrop. Each column
. takes up #N$58 bytes.
  $CB4C,$01 Fetch the row.
  $CB4D,$02,b$01 Keep only the row within the third of the screen.
  $CB4F,$07 Move it into place, then add the column and the left-hand edge of
. the backdrop.
  $CB56,$01 Fetch the row again.
  $CB57,$02,b$01 Keep only the third of the screen.
  $CB59,$02,b$01 Add the start of the screen buffer.
  $CB5B,$01 Put the high byte of the screen address in #REGd.
  $CB5C,$04 Point #REGhl at this position in the backdrop.
  $CB60,$06 Fetch the size.
  $CB66,$01 Swap the two addresses.
@ $CB67 label=Erase_LargePlayer_Loop
  $CB67,$03 Stash the screen address, the backdrop address and the size on the
. stack.
  $CB6A,$03 Call #R$C9E4.
  $CB6D,$02 Restore the size and the backdrop address from the stack.
  $CB6F,$05 Move on to the next column of the backdrop.
  $CB74,$04 Restore the screen address, move right one character, and jump to
. #R$CB67 until every column has been drawn.
  $CB78,$01 Return.

c $CB79 Get Strip Address
@ $CB79 label=Get_StripAddress
D $CB79 Converts a column to an address in the strip at #R$FB40.
R $CB79 L Column (the leftmost is #N$02)
R $CB79 O:HL Address in the strip
  $CB79,$09 Multiply the column by #N$20.
  $CB82,$04 Add it to the base address.
  $CB86,$01 Return.

c $CB87 Get Screen Address
@ $CB87 label=Get_ScreenAddress
D $CB87 Converts a character position to an address in the screen buffer.
R $CB87 H Row
R $CB87 L Column
R $CB87 O:HL Address in the screen buffer
  $CB87,$01 Fetch the row.
  $CB88,$02,b$01 Keep only the row within the third of the screen.
  $CB8A,$05 Move it into place, and add the column.
  $CB8F,$01 Fetch the row again.
  $CB90,$02,b$01 Keep only the third of the screen.
  $CB92,$02,b$01 Add the start of the screen buffer.
  $CB94,$01 Put the high byte of the screen address in #REGh.
  $CB95,$01 Return.

c $CB96 Draw Player Energy
@ $CB96 label=Draw_PlayerEnergy
D $CB96 Clears the panel on the right, then draws the player's beer mug.
  $CB96,$09 Clear the panel (#N$07 characters wide, #N$0B high) using #R$CAF7.
  $CB9F,$02 Set the row to #N$01.
  $CBA1,$03 Fetch the player's energy from *#R$FF21.
  $CBA4,$02 Jump to #R$CBB3.

c $CBA6 Draw Energy Meters
@ $CBA6 label=Draw_EnergyMeters
D $CBA6 Draws the beer mugs for both fighters.
  $CBA6,$08 Draw the player's energy (*#R$FF21) on row #N$01 using #R$CBB3.
  $CBAE,$05 Set the row to #N($06), and fetch the opponent's energy from
. *#R$FF22.
N $CBB3 Draw one mug, then fill it up from the bottom.
@ $CBB3 label=Draw_EnergyMeter
  $CBB3,$02 Stash the energy and the row on the stack.
  $CBB5,$05 Unpack the beer mug (item #N$0C) using #R$C874.
  $CBBA,$07 Fetch the row from the stack, set the column to #N($1A), and draw
. the mug using #R$C9D0.
  $CBC1,$01 Fetch the row from the stack.
  $CBC2,$0B Point #REGix at the first list in #R$CC12 if this is the player's
. mug, or the second if it's the opponent's.
@ $CBCD label=Draw_EnergyMeter_Level
  $CBCD,$01 Restore the energy from the stack.
  $CBCE,$02 Each line shows four units of energy.
  $CBD0,$02,b$01 Keep only the number of lines.
  $CBD2,$01 Return if the mug is empty.
  $CBD3,$03 The middle of each line is solid.
  $CBD6,$03 Set the line counter in #REGb, and the right-hand edge in #REGc.
@ $CBD9 label=Draw_EnergyMeter_Loop
  $CBD9,$07 Draw a full line using #R$CBF0, until every line has been drawn.
N $CBE0 The top of the beer is rounded off with two shorter lines.
  $CBE0,$07 Draw a shorter line using #R$CBF0.
  $CBE7,$05 Draw another line using #R$CBF0.
  $CBEC,$04 Set the edges for the shortest line, and continue on to #R$CBF0.

c $CBF0 Draw Beer Line
@ $CBF0 label=Draw_BeerLine
D $CBF0 Draws one line of beer in a mug.
R $CBF0 A Left-hand byte
R $CBF0 C Right-hand byte
R $CBF0 DE Middle two bytes
R $CBF0 IX Address of the packed screen position
  $CBF0,$01 Stash the left-hand byte on the stack.
  $CBF1,$06 Fetch the packed screen position, and move on to the next one.
  $CBF7,$02,b$01 Keep only the row within the third of the screen.
  $CBF9,$02,b$01 Add column #N$1A.
  $CBFB,$02 Put the low byte of the screen address in #REGl, and fetch the
. packed position again.
  $CBFD,$02,b$01 Keep only the line.
  $CBFF,$02,b$01 Add the start of the screen buffer.
  $CC01,$01 Put the high byte of the screen address in #REGh.
  $CC02,$01 Restore the left-hand byte from the stack.
  $CC03,$0E Flip the pixels in the four bytes of the line.
  $CC11,$01 Return.

b $CC12 Meter Screen Positions
@ $CC12 label=Meter_ScreenPositions
D $CC12 Two lists of packed screen addresses, one for each of the meters drawn
. by #R$CBB3.
  $CC12,$1D The first meter.
  $CC2F,$1D The second meter.

c $CC4C Draw Items Panel
@ $CC4C label=Draw_ItemsPanel
D $CC4C Draws the items that the player is holding, the time and the bike.
. Sets bit 7 of *#R$FF1A if the bike is complete.
  $CC4C,$02 Set a counter for the first #N$05 items.
@ $CC4E label=Draw_ItemsPanel_Loop
  $CC4E,$06 Call #R$CC8F for this item.
  $CC54,$03 Restore the counter from the stack, and jump to #R$CC4E until
. every item has been drawn.
  $CC57,$03 Call #R$CEA9.
  $CC5A,$09 Clear the area for the bike (#N$0D characters wide, #N$08 high)
. using #R$CAF7.
  $CC63,$04 Write #N$00 to *#R$CC8E.
N $CC67 Items #N$05 to #N$0B are the parts of the bike.
  $CC67,$02 Set a counter for the #N$07 parts.
@ $CC69 label=Draw_ItemsPanel_PartLoop
  $CC69,$07 Unpack the picture of the part using #R$C874, keeping the counter
. on the stack.
  $CC70,$09 Add a bit to *#R$CC8E, which is set if the player has this part.
  $CC79,$04 Call #R$C9FB if the player has this part.
  $CC7D,$03 Restore the counter from the stack, and jump to #R$CC69 until
. every part has been drawn.
N $CC80 Is the bike complete?
  $CC80,$05 Clear the "bike complete" flag (bit 7 of *#R$FF1A).
  $CC85,$06 Return if any of the parts are missing.
  $CC8B,$02 Set the "bike complete" flag.
  $CC8D,$01 Return.

g $CC8E Parts Held
@ $CC8E label=PartsHeld
D $CC8E Collects one bit for each part of the bike. Used by the routine at
. #R$CC4C.
  $CC8E,$01

c $CC8F Draw Item
@ $CC8F label=Draw_Item
D $CC8F Draws an item if the player has it, or blanks it out if not.
R $CC8F A Item number
  $CC8F,$03 Call #R$C874.
  $CC92,$04 Jump to #R$CAF7 if the player doesn't have this item.
  $CC96,$03 Jump to #R$C9D0.

c $CC99 Test Exit
@ $CC99 label=Test_Exit
D $CC99 Finds out which room is in a given direction.
R $CC99 A Direction (#N$00=up, #N$01=right, #N$02=down, #N$03=left)
R $CC99 O:A Room number
R $CC99 O:F Carry flag set if there's an exit
  $CC99,$06 Write the direction to *#R$CCB3.
  $CC9F,$02 Clear the "leaving the room" flag (bit 0 of *#R$FF19).
  $CCA1,$03 Return if no direction was given.
  $CCA4,$07 Point #REGhl at the exit for this direction in #R$FF01.
  $CCAB,$05 Return with the carry flag reset if the exit leads back to this
. room.
  $CCB0,$02 Fetch the room number, and set the carry flag.
  $CCB2,$01 Return.

g $CCB3 Exit Direction
@ $CCB3 label=ExitDirection
D $CCB3 The direction of the last exit tested. Used by the routine at #R$CC99.
  $CCB3,$01

c $CCB4 Enter Room
@ $CCB4 label=Enter_Room
D $CCB4 Draws a new room, puts the player in it, and starts a conversation if
. somebody is there.
R $CCB4 A Room number
  $CCB4,$03 Call #R$C8D5.
  $CCB7,$05 Draw the normal picture of the player using #R$C944.
  $CCBC,$05 Clear the "fight in progress" flag (bit 7 of *#R$FF18).
  $CCC1,$03 Clear the "fighters are touching" flag (bit 1 of *#R$FF19).
  $CCC4,$03 Call #R$CB96.
N $CCC7 The byte at #R$FF05 holds two bits for each direction, which say where
. the player arrives.
  $CCC7,$05 Set a counter from the direction the player was going in.
  $CCCC,$03 Fetch the arrival positions.
@ $CCCF label=Enter_Room_Position
  $CCCF,$04 Rotate the two bits for this direction into place.
  $CCD3,$0B Copy the record for the new room to #R$FF01.
  $CCDE,$02,b$01 Keep only the two bits.
  $CCE0,$04 Jump to #R$CCF5 if the player arrives from one side.
N $CCE4 The player arrives in the middle of the room, facing the front or the
. back.
  $CCE4,$05 Write action #N$08 or #N$09 to *#R$D555.
  $CCE9,$05 Write #N$0A to *#R$D558.
  $CCEE,$05 Write #N$03 to *#R$D556.
  $CCF3,$02 Jump to #R$CD09.
N $CCF5 The player arrives at one edge of the room, facing into it.
@ $CCF5 label=Enter_Room_Side
  $CCF5,$06 Write the direction to *#R$D557: #N$00 for right, or #N$FF for
. left.
  $CCFB,$02,b$01 Keep only the column, which is #N$12 if the player is facing
. left.
  $CCFD,$02,b$01 Turn it into column #N($10), or #N$02 if the player is facing
. right.
  $CCFF,$03 Write the column to *#R$D558.
  $CD02,$07 Write #N$00 to *#R$D555 and *#R$D556.
@ $CD09 label=Enter_Room_Draw
  $CD09,$03 Call #R$C9BC.
  $CD0C,$07 Call #R$ECF0 if the clock is running.
  $CD13,$06 Jump to #R$CD20 if there's somebody here.
  $CD19,$07 Draw the player using #R$CA6E.
N $CD20 Somebody is here.
@ $CD20 label=Enter_Room_Character
  $CD20,$0F Fetch the address of this character's profile from #R$D722 into
. #REGde.
  $CD2F,$05 Call #R$D70F if the character has a profile.
  $CD34,$07 Draw the character's portrait using #R$C94C.
  $CD3B,$03 Jump to #R$D759.

c $CD3E Initialise Game
@ $CD3E label=Initialise_Game
D $CD3E Resets everything for a new game.
  $CD3E,$02 Set a counter for the #N$0C items.
  $CD40,$07 Point #REGix at the item records (#R$D1B1), and #REGhl at their
. starting states (#R$CE72).
  $CD47,$03 Set the length of an item record in #REGde.
@ $CD4A label=Initialise_Game_ItemLoop
  $CD4A,$0A Copy the two starting state bytes to the record.
  $CD54,$04 Move on to the next item, and jump to #R$CD4A until every item has
. been reset.
  $CD58,$06 Point #REGix at #R$E98D, and set a counter for the #N$22 records.
  $CD5E,$03 Set the length of a conversation record in #REGde.
@ $CD61 label=Initialise_Game_ConversationLoop
  $CD61,$03 Fetch the flags.
  $CD64,$02,b$01 Keep only the "last question" flag.
  $CD66,$07 Write the flags back, and jump to #R$CD61 until every record has
. been reset.
  $CD6D,$03 Call #R$CFD4.
  $CD70,$05 Write #N$69 to *#R$FF17, so that the player hasn't been beaten
. yet.
  $CD75,$05 Write #N$01 to *#R$FF18.
  $CD7A,$05 Write #N$08 to *#R$FF16, so that the punk girl is at home.
  $CD7F,$05 Write #N$57 to *#R$FF1A. The handlebars and the engine can't be
. found yet.
  $CD84,$0C Set the clock to "14:59".
  $CD90,$0C Colour the money display at #N$5A93 (attribute buffer).
  $CD9C,$06 Set the money to #N($01F4,$04,$04), which is fifty pounds.
  $CDA2,$25 Write #N$00 to *#R$FF23, *#R$FF20, *#R$D566, *#R$FF19, *#R$D556,
. *#R$D558, *#R$D555, *#R$D565, *#R$FF28, *#R$CED7, *#R$FF25 and *#R$FF2B.
  $CDC7,$08 Hide the questions about the ticket that was sold and where
. Germaine lives, by marking the ones before them as the last.
  $CDCF,$03 Call #R$CF5C.
  $CDD2,$03 Call #R$ECCA.
  $CDD5,$05 Write #N$58 to *#R$FF21 to fill up the player's energy.
  $CDDA,$05 Write #N$40 to *#R$FF05, so that the player starts by facing the
. front.
  $CDDF,$08 Write #N$FF to *#R$FF10 and *#R$FF0F, as there's no current room.
  $CDE7,$0F Set the sizes and drawing positions of both fighters to #N$01.
  $CDF6,$03 Call #R$D0E2.
  $CDF9,$0B Copy the record for room #N$00 to #R$FF01, apart from the backdrop
. number.
  $CE04,$03 Call #R$CC4C.
  $CE07,$03 Call #R$CEE1.
  $CE0A,$05 Draw the normal picture of the player using #R$C944.
N $CE0F Empty every room, apart from the one with the hippie in it.
  $CE0F,$09 Point #REGix at the room records (#R$D226), and set the length of
. each and a counter for #N$0E rooms.
@ $CE18 label=Initialise_Game_RoomLoop
  $CE18,$07 Jump to #R$CE25 if the hippie (character #N$0A) is here.
  $CE1F,$06 Remove the character from this room.
@ $CE25 label=Initialise_Game_NextRoom
  $CE25,$04 Move on to the next room, and jump to #R$CE18 until every room has
. been checked.
  $CE29,$0F Place the first three gang members using #R$CE3A.
  $CE38,$02 Set the fourth gang member, and continue on to #R$CE3A.

c $CE3A Place Character
@ $CE3A label=Place_Character
D $CE3A Puts a character in a random empty room.
R $CE3A A Character number
  $CE3A,$01 Keep the character number in #REGc.
@ $CE3B label=Place_Character_Try
  $CE3B,$03 Call #R$D0F3.
  $CE3E,$04 Add the refresh register to the random number.
  $CE42,$02,b$01 Keep only bits 0-3.
  $CE44,$05 Add one, and jump to #R$CE3B if it's #N$0C or more.
  $CE49,$07 Jump to #R$CE3B if this is the current room.
  $CE50,$04 Point #REGix at the room record using #R$CE62.
  $CE54,$06 Jump to #R$CE3B if somebody is already there.
  $CE5A,$07 Write the character to the room record.
  $CE61,$01 Return.

c $CE62 Get Room Record
@ $CE62 label=Get_RoomRecord
D $CE62 Finds the record for a room.
R $CE62 A Room number
R $CE62 O:IX Address of the room record
  $CE62,$09 Multiply the room number by #N$0F.
  $CE6B,$06 Add it to #R$D226.
  $CE71,$01 Return.

b $CE72 Item Starting States
@ $CE72 label=Item_StartingStates
D $CE72 Copied to the last two bytes of each item record at #R$D1B1 by
. #R$CD3E. One pair of bytes for each of the twelve items.
  $CE72,$18,$02

c $CE8A Update Clock
@ $CE8A label=Update_Clock
D $CE8A Advances the clock by a minute every #N$65 interrupts.
  $CE8A,$05 Count down to the next minute, and return if it isn't time yet.
  $CE8F,$02 Reset the countdown to #N$64.
  $CE91,$01 Skip the terminator.
  $CE92,$07 Increase the minutes using #R$CEC9, and jump to #R$CEA9 unless
. they went past "9".
  $CE99,$07 Increase the tens of minutes using #R$CEC9, and jump to #R$CEA9
. unless they went past "5".
  $CEA0,$01 Skip the colon.
  $CEA1,$08 Increase the hours using #R$CEC9, then the tens of hours if they
. went past "9".
N $CEA9 Print the time.
@ $CEA9 label=Print_Clock
  $CEA9,$05 Return if the player doesn't have the watch.
  $CEAE,$0C Print the time at #N$501A (screen buffer) using #R$CF40.
  $CEBA,$09 Return unless it's ten o'clock at night.
  $CEC3,$05 Write #N$FF to *#R$FF20, as time has run out.
  $CEC8,$01 Return.

c $CEC9 Increase Clock Digit
@ $CEC9 label=Increase_ClockDigit
D $CEC9 Adds one to a digit of the clock.
R $CEC9 B The highest digit allowed
R $CEC9 HL Address of the byte after the digit
R $CEC9 O:F Carry flag set if the digit went back to zero
R $CEC9 O:HL Address of the digit
  $CEC9,$02 Increase the digit.
  $CECB,$03 Return if it isn't past the highest digit.
  $CECE,$02 Set it back to "0".
  $CED0,$01 Return.

g $CED1 Clock And Money
@ $CED1 label=Clock_Text
D $CED1 The time, as text.
T $CED1,$05
  $CED6,$01 Terminator.
N $CED7 Counts interrupts until the next minute.
@ $CED7 label=Clock_Countdown
  $CED7,$01
N $CED8 The amount of money held, in units of ten pence.
@ $CED8 label=Money
W $CED8,$02
N $CEDA The money, as text. A pound sign is stored as #N$60.
@ $CEDA label=Money_Text
T $CEDA,$06
  $CEE0,$01 Terminator.

c $CEE1 Print Money
@ $CEE1 label=Print_Money
D $CEE1 Converts the money to text, then prints it.
  $CEE1,$06 Call #R$ED11 for sound effect #N($2A), which is past the end of
. the table and so does nothing.
  $CEE7,$08 Point #REGix at the text (#R$CEDA), and start it with a pound
. sign.
  $CEEF,$11 Limit the money to #N($03E7,$04,$04).
@ $CF00 label=Print_Money_Convert
  $CF00,$03 Fetch the money.
  $CF03,$06 Start with "0" for the number of hundreds.
@ $CF09 label=Print_Money_HundredsLoop
  $CF09,$07 Take away a hundred, and add one to the digit, until there isn't
. enough left.
@ $CF10 label=Print_Money_Tens
  $CF10,$04 Write the first digit, and add back the last hundred.
  $CF14,$06 Start with "0" for the number of tens.
@ $CF1A label=Print_Money_TensLoop
  $CF1A,$07 Take away ten, and add one to the digit, until there isn't enough
. left.
@ $CF21 label=Print_Money_Units
  $CF21,$04 Write the second digit, and add back the last ten.
  $CF25,$06 What's left is the number of ten pence pieces, which goes after
. the point.
  $CF2B,$07 Jump to #R$CF3A unless the first digit is "0".
  $CF32,$08 Replace it with a space, then the pound sign.
@ $CF3A label=Print_Money_Text
  $CF3A,$06 Set the position to #N$5093 (screen buffer), and continue on to
. #R$CF40.

c $CF40 Print Bold Text
@ $CF40 label=Print_BoldText
D $CF40 Prints text using #SKOOLKID$3D00(CHARACTER_SET), but with thicker
. characters.
R $CF40 DE Address in the screen buffer
R $CF40 HL Address of the text
  $CF40,$03 Return if this is the end of the text.
  $CF43,$02 Stash the address of the next character on the stack.
  $CF45,$06 Find the address of the character in
. #SKOOLKID$3D00(CHARACTER_SET).
  $CF4B,$03 Set a counter for the #N$08 lines, and keep the high byte of the
. screen address in #REGc.
@ $CF4E label=Print_BoldText_Loop
  $CF4E,$04 Merge the line with a copy of itself moved one pixel to the right,
. and write it to the screen.
  $CF52,$04 Move on to the next line, and jump to #R$CF4E until the character
. is complete.
  $CF56,$02 Restore the high byte of the screen address, and the address of
. the next character.
  $CF58,$04 Move right one character, and jump to #R$CF40.

c $CF5C Set Up Interrupts
@ $CF5C label=Set_Up_Interrupts
D $CF5C Switches to interrupt mode 2.
  $CF5C,$0D Fill the vector table at #R$FE00 with #N$FD.
  $CF69,$0B Place a jump to #R$CF7D at #R$FDFD.
  $CF74,$08 Switch to interrupt mode 2, using the vector table.
  $CF7C,$01 Return.

c $CF7D Interrupt Handler
@ $CF7D label=Interrupt_Handler
D $CF7D Updates the clock, then plays one of the two music channels.
  $CF7D,$07 Disable interrupts, and stash the registers on the stack.
  $CF84,$07 Call #R$CE8A if the clock is running.
N $CF8B Play the two channels in turn.
  $CF8B,$04 Fetch the channel offset from *#R$FF2B.
  $CF8F,$02,b$01 Switch to the other channel.
  $CF91,$02,b$01 Keep only the offset.
  $CF93,$01 Write it back.
  $CF94,$0C Play this channel from #R$FF2C using #R$EDD7.
  $CFA0,$07 Restore the registers from the stack, and enable interrupts.
  $CFA7,$01 Return.

c $CFA8 Get Attribute Address
@ $CFA8 label=Get_AttributeAddress
D $CFA8 Converts a character position to an address in the attribute buffer.
R $CFA8 H Row
R $CFA8 L Column
R $CFA8 O:HL Address in the attribute buffer
  $CFA8,$05 Rotate the row, and keep it in #REGh.
  $CFAD,$02,b$01 Keep only the row within the third of the screen.
  $CFAF,$02 Add the column.
  $CFB1,$01 Fetch the rotated row again.
  $CFB2,$02,b$01 Keep only the third of the screen.
  $CFB4,$02,b$01 Add the start of the attribute buffer.
  $CFB6,$01 Put the high byte of the address in #REGh.
  $CFB7,$01 Return.

c $CFB8 Colour Escape Icon
@ $CFB8 label=Colour_EscapeIcon
D $CFB8 Colours the "run away" icon.
R $CFB8 A Attribute
  $CFB8,$06 Set the size to #N$08 by #N$04 characters, and the position to row
. #N($0B), column #N$0C. Continue on to #R$CFBE.

c $CFBE Colour Area
@ $CFBE label=Colour_Area
D $CFBE Fills an area of the screen with one colour.
R $CFBE A Attribute
R $CFBE B Width in characters
R $CFBE C Height in characters
R $CFBE H Row
R $CFBE L Column
  $CFBE,$05 Call #R$CFA8, keeping the attribute.
@ $CFC3 label=Colour_Area_Row
  $CFC3,$02 Keep the width and the first column.
@ $CFC5 label=Colour_Area_Loop
  $CFC5,$04 Colour a character, and jump to #R$CFC5 until the row is complete.
  $CFC9,$02 Restore the width and the first column.
  $CFCB,$08 Move down a row, and jump to #R$CFC3 until every row has been
. coloured.
  $CFD3,$01 Return.

c $CFD4 Set Up Screen
@ $CFD4 label=Set_Up_Screen
D $CFD4 Clears the screen and draws the message bar.
  $CFD4,$04 Set the border to red.
  $CFD8,$0D Fill the attribute buffer at #N$5800 (attribute buffer) with
. #N($3F), so that nothing shows.
  $CFE5,$0D Fill #N$4000 (screen buffer) with solid ink.
  $CFF2,$07 Fill the attribute buffer with white ink, which shows the solid
. ink as a white screen.
  $CFF9,$0B Colour the frame of the message bar red using #R$CFBE.
  $D004,$0B Colour the inside of the message bar white using #R$CFBE.

c $D00F Store Controls
@ $D00F label=Store_Controls
D $D00F Stores the controls read by any of the methods.
R $D00F A Controls: bit 0=right, bit 1=left, bit 2=down, bit 3=up, bit 4=fire
  $D00F,$04 Write the controls to *#R$FF2A.
  $D013,$04 Jump to #R$D02B if everything is pressed at once, as there's no
. joystick.
  $D017,$02,b$01 Keep only the directions.
  $D019,$0B Convert them using #R$D034, and write the direction to *#R$FF28.
  $D024,$01 Fetch the controls again.
  $D025,$02,b$01 Keep only the fire button.
  $D027,$03 Write it to *#R$FF29.
  $D02A,$01 Return.
@ $D02B label=Store_Controls_None
  $D02B,$08 Write #N$00 to *#R$FF29 and #N$FF to *#R$FF28.
  $D033,$01 Return.

b $D034 Control Directions
@ $D034 label=Control_Directions
D $D034 Indexed by the four direction bits from the controls. Gives the
. direction to move in, or #N$FF for none.
  $D034,$10

c $D044 Read Kempston Joystick
@ $D044 label=Read_KempstonJoystick
D $D044 Reads a Kempston joystick.
  $D044,$02 Read the joystick from port #N$DF.
  $D046,$02,b$01 Keep only the five controls.
  $D048,$03 Jump to #R$D00F.

c $D04B Read Interface II Joystick
@ $D04B label=Read_InterfaceTwoJoystick
D $D04B Reads the Interface II joystick, which uses the keys from 6 to 0.
  $D04B,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $D04F,$01 Flip the bits, so that they're set for the keys that are pressed.
  $D050,$02,b$01 Keep only the five keys.
  $D052,$0B Collect fire, up and down in #REGa, which leaves left and right in
. #REGc.
  $D05D,$03 Move them into place, and add left and right.
  $D060,$03 Jump to #R$D00F.

c $D063 Read Cursor Keys
@ $D063 label=Read_CursorKeys
D $D063 Reads the cursor keys. 0, 9 and SPACE all fire.
  $D063,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $D067,$02,b$01 Ignore the bits that aren't keys.
  $D069,$02 Flip the bits, and keep them in #REGc.
  $D06B,$02,b$01 Keep only 0 and 9.
  $D06D,$04 Set every bit if either of them is pressed.
  $D071,$02,b$01 Keep only the fire button.
  $D073,$01 Keep it in #REGb.
  $D074,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL-SHIFT | M | N | B }
. TABLE#
  $D078,$03 Set every bit if SPACE is pressed.
  $D07B,$02,b$01 Keep only the fire button.
  $D07D,$02 Add it to the controls in #REGb.
  $D07F,$01 Fetch the first set of keys.
  $D080,$02,b$01 Keep only 7, which is up.
  $D082,$05 Move 8 (right) and 6 (down) into place, and add them.
  $D087,$02,b$01 Keep only up, down and right.
  $D089,$02 Add them to the controls in #REGb.
  $D08B,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $D08F,$02,b$01 Ignore everything except 5.
  $D091,$03 Set every bit if it's pressed.
  $D094,$02,b$01 Keep only left.
  $D096,$01 Add it to the other controls.
  $D097,$03 Jump to #R$D00F.

c $D09A Read Keyboard
@ $D09A label=Read_Keyboard
D $D09A Reads the keyboard. A whole row of keys is used for up, down and fire.
. The bits are collected the wrong way round, then flipped at the end.
  $D09A,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $D09E,$02,b$01 Ignore the bits that aren't keys.
  $D0A0,$04 Set every bit if none of them are pressed.
  $D0A4,$02,b$01 Keep only down.
  $D0A6,$01 Keep it in #REGb.
  $D0A7,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FB | Q | W | E | R | T }
. TABLE#
  $D0AB,$02,b$01 Ignore the bits that aren't keys.
  $D0AD,$04 Set every bit if none of them are pressed.
  $D0B1,$02,b$01 Keep only up.
  $D0B3,$02 Add it to the controls in #REGb.
  $D0B5,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$DF | P | O | I | U | Y }
. TABLE#
  $D0B9,$02,b$01 Keep only O (left) and P (right).
  $D0BB,$02 Add them to the controls in #REGb.
  $D0BD,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | SHIFT | Z | X | C | V }
. { #N$7F | SPACE | SYMBOL-SHIFT | M | N | B }
. TABLE#
  $D0C1,$02,b$01 Ignore the bits that aren't keys.
  $D0C3,$04 Set every bit if none of them are pressed.
  $D0C7,$02,b$01 Keep only fire.
  $D0C9,$02 Add it to the controls, then flip the bits.
  $D0CB,$02,b$01 Keep only the five controls.
  $D0CD,$03 Jump to #R$D00F.

c $D0D0 Read Controls
@ $D0D0 label=Read_Controls
D $D0D0 Reads whichever control method was chosen from the menu.
  $D0D0,$07 Jump to #R$D09A if *#R$FF27 is #N$00.
  $D0D7,$04 Jump to #R$D044 if it's #N$01.
  $D0DB,$04 Jump to #R$D04B if it's #N$02.
  $D0DF,$03 Jump to #R$D063.

c $D0E2 Create Mirror Table
@ $D0E2 label=Create_MirrorTable
D $D0E2 Fills the table at #R$C700 with the mirror image of every byte value.
  $D0E2,$03 Point #REGbc at #R$C700.
@ $D0E5 label=Create_MirrorTable_Loop
  $D0E5,$02 Set a marker bit, which shows when eight bits have been moved.
@ $D0E7 label=Create_MirrorTable_Bit
  $D0E7,$06 Move a bit from the index to the result, and jump to #R$D0E7 until
. the marker comes out.
  $D0ED,$05 Write the result, and jump to #R$D0E5 until the table is full.
  $D0F2,$01 Return.

c $D0F3 Get Random Number
@ $D0F3 label=Get_RandomNumber
D $D0F3 Creates a random number.
R $D0F3 O:A Random number
  $D0F3,$01 Stash #REGbc on the stack.
  $D0F4,$08 Multiply the last random number by #N$09.
  $D0FC,$05 Add #N($A9), and write it to *#R$D103.
  $D101,$01 Restore #REGbc from the stack.
  $D102,$01 Return.

g $D103 Random Number
@ $D103 label=RandomNumber
D $D103 Used by the routine at #R$D0F3.
  $D103,$01

c $D104 Check Option Keys
@ $D104 label=Check_OptionKeys
D $D104 Tests for the keys that restart the game and change the sound.
  $D104,$01 Stash #REGaf on the stack.
  $D105,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $D109,$04 Jump to #R$D11B if 1 is pressed.
  $D10D,$04 Jump to #R$D116 if 2 is pressed, with a non-zero value for sound
. effects only.
  $D111,$04 Jump to #R$D119 if 3 isn't pressed.
  $D115,$01 Set #N$00 for full sound.
@ $D116 label=Check_OptionKeys_Sound
  $D116,$03 Write it to *#R$FF26.
@ $D119 label=Check_OptionKeys_Return
  $D119,$01 Restore #REGaf from the stack.
  $D11A,$01 Return.
N $D11B This looks like a way back to a development tool. The game only
. restarts if there's no jump instruction at #N$6003.
@ $D11B label=Check_OptionKeys_Restart
  $D11B,$08 Jump to #R$C800 unless there's a jump instruction at #N$6003.
  $D123,$01 Restore #REGaf from the stack.
  $D124,$06 Point #REGiy back at #SKOOLKID$5C3A(ERR_NR), and switch to
. interrupt mode 1.
  $D12A,$03 Jump to #N$6003.

b $D12D Picture And Room Tables
@ $D12D label=Picture_And_Room_Tables
D $D12D The tables that describe the pictures, the items and the rooms.
  $D12D,$01
N $D12E Backdrop pictures.
@ $D12E label=Table_Backdrops
W $D12E,$12,$02
N $D140 Item pictures: the address, then the unpacked size.
@ $D140 label=Table_ItemPictures
W $D140,$30,$04
N $D170 Action icons: the address, the width and the column.
@ $D170 label=Table_ActionIcons
W $D170,$02
  $D172,$02
W $D174,$02
  $D176,$02
W $D178,$02
  $D17A,$02
N $D17C Action icon colours: the width, the column and the attribute.
@ $D17C label=Table_ActionIconColours
  $D17C,$09,$03
N $D185 Panel pictures.
@ $D185 label=Table_PanelPictures
W $D185,$1C,$02
N $D1A1 Damage done by the player in a fight. Four bytes for each opponent,
. one for each type of blow.
@ $D1A1 label=Table_Damage
  $D1A1,$10,$04
N $D1B1 Thirteen item records of nine bytes: the width, the height, the
. picture number, two positions (row then column), then two state bytes.
@ $D1B1 label=Table_Items
  $D1B1,$75,$09
N $D226 Fourteen room records of fifteen bytes, copied to #R$FF01 when a room
. is entered. The first four bytes are the exits, the eighth is the character in
. the room, and the last is the backdrop number.
@ $D226 label=Table_Rooms
  $D226,$0C Room #N$00.
W $D232,$02 Door handler.
  $D234,$01
  $D235,$0C Room #N$01.
W $D241,$02 Door handler.
  $D243,$01
  $D244,$0C Room #N$02.
W $D250,$02 Door handler.
  $D252,$01
  $D253,$0C Room #N$03.
W $D25F,$02 Door handler.
  $D261,$01
  $D262,$0C Room #N$04.
W $D26E,$02 Door handler.
  $D270,$01
  $D271,$0C Room #N$05.
W $D27D,$02 Door handler.
  $D27F,$01
  $D280,$0C Room #N$06.
W $D28C,$02 Door handler.
  $D28E,$01
  $D28F,$0C Room #N$07.
W $D29B,$02 Door handler.
  $D29D,$01
  $D29E,$0C Room #N$08.
W $D2AA,$02 Door handler.
  $D2AC,$01
  $D2AD,$0C Room #N$09.
W $D2B9,$02 Door handler.
  $D2BB,$01
  $D2BC,$0C Room #N$0A.
W $D2C8,$02 Door handler.
  $D2CA,$01
  $D2CB,$0C Room #N$0B.
W $D2D7,$02 Door handler.
  $D2D9,$01
  $D2DA,$0C Room #N$0C.
W $D2E6,$02 Door handler.
  $D2E8,$01
  $D2E9,$0C Room #N$0D.
W $D2F5,$02 Door handler.
  $D2F7,$01

c $D2F8 Update Player
@ $D2F8 label=Update_Player
D $D2F8 Carries on with the player's current action, or reads the controls if
. there isn't one.
  $D2F8,$04 Point #REGix at the player's state (#R$D555).
  $D2FC,$07 Jump to #R$D3BB if the player isn't in the middle of an action.
  $D303,$0F Fetch the routine for this action from #R$D313.
  $D312,$01 Jump to it.

w $D313 Player Action Jump Table
@ $D313 label=Player_Action_JumpTable
D $D313 Indexed by the player action held in *#R$D555.
  $D313,$14,$02

c $D327 Walk Player
@ $D327 label=Walk_Player
D $D327 Takes a step to the left or the right.
R $D327 D Direction (#N$01=right, #N$03=left)
R $D327 HL Address of the player's action
R $D327 IX Address of the player's state
  $D327,$04 Write the direction to *#R$D566.
  $D32B,$06 Write #N$00 to *#R$D557 for right, or #N$FF for left.
  $D331,$01 Keep it in #REGb.
  $D332,$07 Set the action to #N$01 (walking), and the frame to #N$00.
  $D339,$04 Fetch the limits that the player can walk between from *#R$FF09.
  $D33D,$07 Jump to #R$D34A if the player is going right.
  $D344,$04 Jump to #R$D45E if the player is at the left-hand limit.
  $D348,$02 Jump to #R$D34E.
@ $D34A label=Walk_Player_Right
  $D34A,$04 Jump to #R$D45E if the player is at the right-hand limit.
N $D34E Also used to carry on walking.
@ $D34E label=Walk_Player_Continue
  $D34E,$08 Fetch the event flags into #REGd, and the direction the opponent
. is facing into #REGe.
  $D356,$0B Move on to the next of the six steps.
@ $D361 label=Walk_Player_Footsteps
  $D361,$0C Call #R$D3AE for the third and the sixth steps, when a foot lands.
  $D36D,$03 Put the step in #REGbc.
  $D370,$06 Jump to #R$D391 if the player is facing right.
  $D376,$04 Jump to #R$D37F unless the fighters are touching.
  $D37A,$05 Jump to #R$D45E if the opponent is facing right, as they're in the
. way.
@ $D37F label=Walk_Player_MoveLeft
  $D37F,$0B Add the column change from #R$D573 to the column, and write it to
. *#R$D558.
  $D38A,$01 Return if the player hasn't reached the edge.
N $D38B Also used whenever the player leaves the room.
@ $D38B label=Leave_Room
  $D38B,$05 Set the "leaving the room" flag (bit 0 of *#R$FF19).
  $D390,$01 Return.
@ $D391 label=Walk_Player_TestRight
  $D391,$04 Jump to #R$D39A unless the fighters are touching.
  $D395,$05 Jump to #R$D45E if the opponent is facing left, as they're in the
. way.
@ $D39A label=Walk_Player_MoveRight
  $D39A,$09 Add the column change from #R$D567 to the column.
  $D3A3,$07 Jump to #R$D38B if the right-hand side of the player has reached
. the edge.
  $D3AA,$03 Write the new column to *#R$D558.
  $D3AD,$01 Return.

c $D3AE Play Footstep
@ $D3AE label=Play_Footstep
D $D3AE Makes a click.
N $D3AE #HTML(#AUDIO0(footstep.wav)(#INCLUDE(Footstep)))
  $D3AE,$04 Turn the speaker on.
  $D3B2,$02 Set a short delay.
@ $D3B4 label=Play_Footstep_Delay
  $D3B4,$02 Wait for the delay.
  $D3B6,$04 Turn the speaker off.
  $D3BA,$01 Return.

c $D3BB Control Player
@ $D3BB label=Control_Player
D $D3BB Acts on the controls.
R $D3BB IX Address of the player's state
  $D3BB,$04 Fetch the direction from *#R$FF28 into #REGd.
  $D3BF,$08 Jump to #R$D3FD if the player is side-on.
  $D3C7,$05 Jump to #R$D3EC if the player is facing the front.
N $D3CC The player is facing the back.
  $D3CC,$03 Jump to #R$D3E1 if the direction is up.
  $D3CF,$03 Jump to #R$D485 if there's no direction.
  $D3D2,$04 Jump to #R$D3E7 unless the direction is down.
  $D3D6,$03 Call #R$CB38.
@ $D3D9 label=Control_Player_Down
  $D3D9,$08 Set the direction to down, and turn the player to the front using
. #R$D466.
@ $D3E1 label=Control_Player_SideOn
  $D3E1,$06 Call #R$CB38, then jump to #R$D45E to turn the player side-on.
@ $D3E7 label=Control_Player_Leave
  $D3E7,$05 Write the direction to *#R$D566, and jump to #R$D38B.
N $D3EC The player is facing the front.
@ $D3EC label=Control_Player_Front
  $D3EC,$04 Jump to #R$D466 if there's no direction.
  $D3F0,$02 Jump to #R$D3E7 unless the direction is up.
  $D3F2,$03 Call #R$CB38.
  $D3F5,$08 Set the direction to up, and turn the player to the back using
. #R$D485.
N $D3FD The player is side-on.
@ $D3FD label=Control_Player_TestSideOn
  $D3FD,$04 Jump to #R$D45E if there's no direction.
  $D401,$07 Jump to #R$D420 if fire is pressed.
  $D408,$04 Jump to #R$D445 if the direction is up.
  $D40C,$05 Jump to #R$D327 if the direction is left or right.
  $D411,$07 Jump to #R$D45E if a fight is in progress, as the player can't
. leave.
  $D418,$06 Redraw the strip without the player using #R$CB1B and #R$C9AD.
  $D41E,$02 Jump to #R$D3D9.
N $D420 Fire and a direction throws a punch or a kick.
@ $D420 label=Control_Player_Attack
  $D420,$0E Play sound effect #N$22 using #R$ED11, keeping the registers on
. the stack.
  $D42E,$03 Fetch the controls from *#R$FF2A.
  $D431,$02,b$01 Keep only the directions.
  $D433,$05 Jump to #R$D4B5 if up and right, or up and left, are pressed.
  $D438,$05 Jump to #R$D48F if the direction is up.
  $D43D,$05 Jump to #R$D4AB if the direction is down.
  $D442,$03 Jump to #R$D4A1.
N $D445 Is the player in front of a door?
@ $D445 label=Control_Player_Door
  $D445,$0E Jump to #R$D45E if the player isn't between the columns at
. #R$FF0B.
  $D453,$04 Jump to the routine for this door, in *#R$FF0D.

c $D457 Walk Up Street
@ $D457 label=Walk_UpStreet
D $D457 Leaves the room by going up. Used in place of a door in rooms #N$04
. and #N$0B.
  $D457,$04 Write #N$00 to *#R$D566.
  $D45B,$03 Jump to #R$D38B.

c $D45E Stand Player
@ $D45E label=Stand_Player
D $D45E Returns the player to standing still.
  $D45E,$07 Write #N$00 to *#R$D555 and *#R$D556.
  $D465,$01 Return.

c $D466 Face Front
@ $D466 label=Face_Front
D $D466 Turns the player to the front.
R $D466 D Direction
R $D466 HL Address of the player's action
  $D466,$05 Jump to #R$D474 unless the player is already facing the front.
  $D46B,$05 Jump to #R$D474 unless the direction is down.
  $D470,$03 Write #N$02 to *#R$D565, which is never read.
  $D473,$01 Return.
@ $D474 label=Face_Front_Set
  $D474,$04 Set the action to #N$09 (facing the front), and the direction to
. down.
@ $D478 label=Face_Set
  $D478,$03 Write the direction to *#R$D566.
  $D47B,$05 Write #N$02 to *#R$D556.
  $D480,$01 Return.

c $D481 Continue Turn
@ $D481 label=Continue_Turn
D $D481 Counts down while the player is turning to the front or the back.
R $D481 IX Address of the player's state
  $D481,$03 Count down.
  $D484,$01 Return.

c $D485 Face Back
@ $D485 label=Face_Back
D $D485 Turns the player to the back.
R $D485 HL Address of the player's action
  $D485,$05 Test whether the player is already facing the back. The result
. makes no difference.
@ $D48A label=Face_Back_Set
  $D48A,$03 Set the action to #N$08 (facing the back), and the direction to
. up.
  $D48D,$02 Jump to #R$D478.

c $D48F Start High Attack
@ $D48F label=Start_HighAttack
D $D48F Starts the move for fire and up.
R $D48F HL Address of the player's action
R $D48F IX Address of the player's state
  $D48F,$06 Set the action to #N($07), and the frame to #N$00.
N $D495 Also used to carry on with any action that has two frames.
@ $D495 label=Continue_TwoFrames
  $D495,$02 Set the number of frames to #N$02.
@ $D497 label=Continue_Frames
  $D497,$05 Move on to the next frame.
  $D49C,$02 Return if the action isn't finished.
  $D49E,$02 Set the frame back to #N$00.
  $D4A0,$01 Return.

c $D4A1 Start Forward Attack
@ $D4A1 label=Start_ForwardAttack
D $D4A1 Starts the move for fire and left or right, or fire alone.
R $D4A1 HL Address of the player's action
R $D4A1 IX Address of the player's state
  $D4A1,$06 Set the action to #N($05), and the frame to #N$00.
@ $D4A7 label=Continue_ForwardAttack
  $D4A7,$04 Set the number of frames to #N($04), and jump to #R$D497.

c $D4AB Start Low Attack
@ $D4AB label=Start_LowAttack
D $D4AB Starts the move for fire and down.
R $D4AB HL Address of the player's action
R $D4AB IX Address of the player's state
  $D4AB,$06 Set the action to #N($06), and the frame to #N$00.
@ $D4B1 label=Continue_LowAttack
  $D4B1,$04 Set the number of frames to #N($02), and jump to #R$D497.

c $D4B5 Start Diagonal Attack
@ $D4B5 label=Start_DiagonalAttack
D $D4B5 Starts the move for fire and up with left or right.
R $D4B5 HL Address of the player's action
R $D4B5 IX Address of the player's state
  $D4B5,$06 Set the action to #N($04), and the frame to #N$00.
  $D4BB,$06 Jump to #R$D4C4 if the player is facing right.
  $D4C1,$03 Move left one column, as the picture is wider.
@ $D4C4 label=Continue_DiagonalAttack
  $D4C4,$08 Move on to the next frame, and return if the action isn't
. finished.
  $D4CC,$02 Set the frame back to #N$00.
  $D4CE,$05 Return if the player is facing right.
  $D4D3,$03 Move back to the right.
  $D4D6,$01 Return.

c $D4D7 Start Short Recoil
@ $D4D7 label=Start_ShortRecoil
D $D4D7 Makes the player recoil from a blow, for two frames.
  $D4D7,$0C Point #REGix at #R$D555, then set the action to #N$03 and the
. frame to #N$00.
  $D4E3,$02 Jump to #R$D495.

c $D4E5 Start Long Recoil
@ $D4E5 label=Start_LongRecoil
D $D4E5 Makes the player recoil from a blow, for three frames.
  $D4E5,$0C Point #REGix at #R$D555, then set the action to #N$02 and the
. frame to #N$00.
  $D4F1,$06 Jump to #R$D4FA if the player is facing left.
  $D4F7,$03 Move left one column, as the picture is wider.
@ $D4FA label=Continue_LongRecoil
  $D4FA,$08 Move on to the next frame, and return if the action isn't
. finished.
  $D502,$02 Set the frame back to #N$00.
  $D504,$05 Return if the player is facing left.
  $D509,$03 Move back to the right.
  $D50C,$01 Return.

c $D50D Set Up Opponent
@ $D50D label=Set_Up_Opponent
D $D50D Gets the opponent ready for a fight.
  $D50D,$05 Write #N$10 to *#R$D55D.
  $D512,$04 Write #N$00 to *#R$D55E.
  $D516,$01 Return.

c $D517 Move Opponent
@ $D517 label=Move_Opponent
D $D517 Walks the opponent towards the player, or carries on attacking if
. they're touching.
  $D517,$04 Point #REGix at the opponent's state (#R$D55D).
  $D51B,$0A Jump to #R$D549 if the fighters are touching, with #REGhl pointing
. at the opponent's frame.
  $D525,$08 Move on to the next of the five steps.
@ $D52D label=Move_Opponent_Step
  $D52D,$03 Put the step in #REGbc.
  $D530,$0C Point #REGhl at #R$D579 if the opponent is facing right, or
. #R$D57E if they're facing left.
@ $D53C label=Move_Opponent_Column
  $D53C,$05 Add the column change to the opponent's column.
  $D541,$04 Return if the opponent is at either edge.
  $D545,$03 Write the new column to *#R$D560.
  $D548,$01 Return.
@ $D549 label=Move_Opponent_Attack
  $D549,$03 Move on to the next attack frame.
  $D54C,$02,b$01 Keep only frames #N($00), #N($02), #N$04 and #N$06.
  $D54E,$04 Write it back, and return unless it was the last.
  $D552,$02 Set the frame back to #N$00.
  $D554,$01 Return.

g $D555 Fighter States
@ $D555 label=Player_State
D $D555 The player's action.
  $D555,$01
N $D556 The player's frame.
@ $D556 label=Player_Frame
  $D556,$01
N $D557 The player's direction: #N$00 for right, or #N$FF for left.
@ $D557 label=Player_Direction
  $D557,$01
N $D558 The player's column.
@ $D558 label=Player_Column
  $D558,$01
N $D559 The player's width, height, and drawing position within the backdrop.
@ $D559 label=Player_DrawingArea
  $D559,$04
N $D55D The opponent's action, followed by the rest of the same layout.
@ $D55D label=Opponent_State
  $D55D,$01
N $D55E The opponent's frame.
@ $D55E label=Opponent_Frame
  $D55E,$01
N $D55F The opponent's direction.
@ $D55F label=Opponent_Direction
  $D55F,$01
N $D560 The opponent's column.
@ $D560 label=Opponent_Column
  $D560,$01
N $D561 The opponent's width, height, and drawing position.
@ $D561 label=Opponent_DrawingArea
  $D561,$04
N $D565 Written by #R$D466, but never read.
@ $D565 label=Player_TurningFlag
  $D565,$01
N $D566 The direction the player is leaving the room in.
@ $D566 label=Player_ExitDirection
  $D566,$01
N $D567 Column changes for each walking frame.
@ $D567 label=Table_WalkingSteps
  $D567,$0C,$02 The player facing right, with the width.
N $D573 The same for the player facing left.
@ $D573 label=Table_WalkingStepsLeft
  $D573,$06
N $D579 The opponent facing right.
@ $D579 label=Table_OpponentSteps
  $D579,$05
N $D57E The opponent facing left.
@ $D57E label=Table_OpponentStepsLeft
  $D57E,$05
N $D583 Frame lists for each action.
@ $D583 label=Table_Actions
W $D583,$12,$02
N $D595 The animation frames: the address, then the width.
@ $D595 label=Table_Frames
W $D595,$02
  $D597,$01
W $D598,$02
  $D59A,$01
W $D59B,$02
  $D59D,$01
W $D59E,$02
  $D5A0,$01
W $D5A1,$02
  $D5A3,$01
W $D5A4,$02
  $D5A6,$01
W $D5A7,$02
  $D5A9,$01
W $D5AA,$02
  $D5AC,$01
W $D5AD,$02
  $D5AF,$01
W $D5B0,$02
  $D5B2,$01
W $D5B3,$02
  $D5B5,$01
W $D5B6,$02
  $D5B8,$01
W $D5B9,$02
  $D5BB,$01
W $D5BC,$02
  $D5BE,$01
W $D5BF,$02
  $D5C1,$01
W $D5C2,$02
  $D5C4,$01
W $D5C5,$02
  $D5C7,$01
W $D5C8,$02
  $D5CA,$01
W $D5CB,$02
  $D5CD,$01
W $D5CE,$02
  $D5D0,$01
W $D5D1,$02
  $D5D3,$01
W $D5D4,$02
  $D5D6,$01
W $D5D7,$02
  $D5D9,$01
W $D5DA,$02
  $D5DC,$01
W $D5DD,$02
  $D5DF,$01
W $D5E0,$02
  $D5E2,$01
W $D5E3,$02
  $D5E5,$01
W $D5E6,$02
  $D5E8,$01
W $D5E9,$02
  $D5EB,$01

c $D5EC Draw Text Window
@ $D5EC label=Draw_TextWindow
D $D5EC Draws an empty window with a border.
R $D5EC A Attribute (when entering at #R$D5EE)
  $D5EC,$02 Set the colour for a blue window with bright white text.
@ $D5EE label=Draw_TextWindow_Colour
  $D5EE,$09 Colour the window (#N$10 characters wide, #N$09 high) using
. #R$CFBE.
  $D5F7,$09 Fill it with solid ink using #R$CAF7.
  $D600,$0C Draw the top of the border using #R$D64C.
  $D60C,$0C Draw the bottom of the border using #R$D64C.
  $D618,$0C Draw the left-hand side of the border using #R$D62D.
  $D624,$09 Set the position, the length and the pixels for the right-hand
. side of the border, then continue on to #R$D62D.

c $D62D Draw Vertical Line
@ $D62D label=Draw_VerticalLine
D $D62D Draws one side of a border.
R $D62D B Length in pixels
R $D62D C First line within the character
R $D62D D Pixels to clear
R $D62D E Pixels to set
R $D62D H Row
R $D62D L Column
  $D62D,$06 Call #R$CB87, then add the line.
@ $D633 label=Draw_VerticalLine_Loop
  $D633,$05 Clear and set the pixels.
  $D638,$02 Move down a line.
  $D63A,$02,b$01 Test whether it's in the next character.
  $D63C,$03 Jump to #R$D649 if it isn't.
  $D63F,$0A Move down to the next character row.
@ $D649 label=Draw_VerticalLine_Next
  $D649,$02 Jump to #R$D633 until the line is complete.
  $D64B,$01 Return.

c $D64C Draw Horizontal Line
@ $D64C label=Draw_HorizontalLine
D $D64C Draws the top or the bottom of a border.
R $D64C B Width in characters
R $D64C C Line within the character
R $D64C H Row
R $D64C L Column
  $D64C,$06 Call #R$CB87, then add the line.
@ $D652 label=Draw_HorizontalLine_Loop
  $D652,$05 Clear a byte, and jump to #R$D652 until the line is complete.
  $D657,$01 Return.

c $D658 Close Text Window
@ $D658 label=Close_TextWindow
D $D658 Puts everything back after a conversation.
  $D658,$0B Colour the left-hand panel white on black using #R$CFBE.
@ $D663 label=Close_TextWindow_Backdrop
  $D663,$0B Colour the rest of the window bright white on black using #R$CFBE.
  $D66E,$03 Call #R$C9BC.
  $D671,$05 Draw the normal picture of the player using #R$C944.
  $D676,$03 Jump to #R$CB96.

c $D679 Get Question
@ $D679 label=Get_Question
D $D679 Finds the current question for the current character.
R $D679 O:HL Address of the question
  $D679,$0C Point #REGhl at the entry for this character in #R$E977.
  $D685,$03 Fetch the address of the first record using #R$D6A2.
  $D688,$06 Jump to #R$D69F if this is the first question.
  $D68E,$0B Point #REGhl at the flags of the record before this question.
  $D699,$05 Jump to #R$D6A7 if that was the last question.
  $D69E,$01 Move on to the record.
@ $D69F label=Get_Question_Found
  $D69F,$03 Write the address of the record to *#R$FF1D.
@ $D6A2 label=Get_Address
  $D6A2,$04 Fetch an address from the table.
  $D6A6,$01 Return.
@ $D6A7 label=Get_Question_First
  $D6A7,$04 Write #N$00 to *#R$FF1F to go back to the first question.
  $D6AB,$03 Jump to #R$D679.

c $D6AE Get Reply
@ $D6AE label=Get_Reply
D $D6AE Finds the reply to the current question, and calls its routine if
. there is one.
R $D6AE O:HL Address of the reply
  $D6AE,$04 Point #REGix at the record in *#R$FF1D.
  $D6B2,$06 Fetch the address of the second reply.
  $D6B8,$06 Jump to #R$D6C8 if this question has been asked before.
  $D6BE,$04 Set the "already asked" flag.
  $D6C2,$06 Fetch the address of the first reply instead.
@ $D6C8 label=Get_Reply_TestRoutine
  $D6C8,$05 Return with the address of the text if the reply has no routine.
  $D6CD,$06 Call the routine for the reply using #R$D6D8, keeping the address
. on the stack.
  $D6D3,$01 Restore the address from the stack.
  $D6D4,$01 Return if the routine has chosen a different reply.
  $D6D5,$02 Point #REGhl at the text.
  $D6D7,$01 Return.

c $D6D8 Call Routine
@ $D6D8 label=Call_Routine
D $D6D8 Calls the routine held in #REGhl.
R $D6D8 HL Address of the routine
  $D6D8,$01 Jump to the routine.

c $D6D9 Print Message
@ $D6D9 label=Print_Message
D $D6D9 Prints text in the message bar.
R $D6D9 HL Address of the text
  $D6D9,$04 Set the second line for a reply, and jump to #R$D6DF.
@ $D6DD label=Print_Message_Question
  $D6DD,$02 Set the first line for a question.
@ $D6DF label=Print_Message_Row
  $D6DF,$06 Write the row and the address of the text to #R$D6F0.
  $D6E5,$05 Call #R$D734 if this is the first line.
  $D6EA,$06 Print the text using #R$DBC1.

g $D6F0 Message Text Settings
@ $D6F0 label=Message_TextSettings
D $D6F0 The text settings used by #R$D6D9, which changes the row and the
. address.
  $D6F0,$01 The position in pixels.
  $D6F1,$01 The row.
  $D6F2,$02
W $D6F4,$02 The text to print.

c $D6F6 Open Text Window
@ $D6F6 label=Open_TextWindow
D $D6F6 Draws the text window, prints a page of text in it, then highlights
. the title.
R $D6F6 A Attribute
R $D6F6 HL Address of the text
  $D6F6,$03 Write the address of the text to *#R$D720.
  $D6F9,$04 Draw the window using #R$D5EE, keeping the attribute on the stack.
  $D6FD,$06 Print the text using #R$DBC1.
  $D703,$01 Restore the attribute from the stack.
  $D704,$02,b$01 Invert the ink and the paper colours.
  $D706,$09 Colour the title using #R$CFBE.

c $D70F Show Profile
@ $D70F label=Show_Profile
D $D70F Draws the text window, and prints a character's profile in it.
R $D70F DE Address of the profile
  $D70F,$04 Write the address of the profile to *#R$D720.
  $D713,$03 Call #R$D5EC.
  $D716,$06 Print the profile using #R$DBC1.

b $D71C Window Text Settings
@ $D71C label=Window_TextSettings
D $D71C The text settings used by #R$D6F6 and #R$D70F.
  $D71C,$04
W $D720,$02 The text to print.
N $D722 Character profiles.
@ $D722 label=Table_Profiles
W $D722,$12,$02

c $D734 Clear Message Bar
@ $D734 label=Clear_MessageBar
D $D734 Clears the message bar.
  $D734,$04 Set the colour for a black bar with bright white text, and jump to
. #R$D73A.
N $D738 Used to close the message bar.
@ $D738 label=Close_MessageBar
  $D738,$02 Set the colour for a plain white bar.
@ $D73A label=Clear_MessageBar_Colour
  $D73A,$0C Colour the frame of the message bar red using #R$CFBE, keeping the
. colour on the stack.
  $D746,$0A Colour the inside of the message bar using #R$CFBE.
  $D750,$09 Fill the message bar with solid ink using #R$CAF7.

c $D759 Choose Action
@ $D759 label=Choose_Action
D $D759 Shows the icons for talking, running away and fighting, and lets the
. player choose one.
  $D759,$03 Call #R$D87B.
  $D75C,$05 Clear the "indoors" flag (bit 4 of *#R$FF18).
@ $D761 label=Choose_Action_Loop
  $D761,$05 Wait for #N$0A interrupts using #R$D846.
  $D766,$06 Call #R$D104 and #R$D0D0.
  $D76C,$09 Jump to #R$D799 if fire is pressed.
  $D775,$07 Jump to #R$D761 if there's no direction.
  $D77C,$03 Jump to #R$D761 unless the direction is left or right.
  $D77F,$02 Set every bit if the direction is left.
  $D781,$02,b$01 Make it #N$01 if the direction is right.
  $D783,$01 Keep it in #REGb.
  $D784,$01 Add it to the current icon.
  $D785,$02,b$01 Keep it between #N$00 and #N$03.
  $D787,$04 Jump to #R$D78E unless it's #N($03), as there are only three
. icons.
  $D78B,$01 Skip over it.
  $D78C,$02,b$01 Keep it between #N$00 and #N$03.
@ $D78E label=Choose_Action_Highlight
  $D78E,$03 Call #R$D8B1.
  $D791,$06 Play sound effect #N$26 using #R$ED11.
  $D797,$02 Jump to #R$D761.
N $D799 An icon has been chosen.
@ $D799 label=Choose_Action_Chosen
  $D799,$04 Jump to #R$D7ED if it's the first one (talking).
  $D79D,$03 Jump to #R$D7B9 if it's the second one (running away).
N $D7A0 Fighting, which is also what happens when somebody loses their temper.
@ $D7A0 label=Choose_Action_Fight
  $D7A0,$06 Call #R$D738 and #R$D658.
  $D7A6,$09 Return if this is the hippie (#N$0A) or the mechanic (#N$08), as
. they don't fight.
  $D7AF,$07 Set the "lost their temper" and "fight in progress" flags (bits 1
. and 7 of *#R$FF18).
  $D7B6,$03 Jump to #R$EA7B.
N $D7B9 Running away. The player has to choose an exit before time runs out.
@ $D7B9 label=Choose_Action_Escape
  $D7B9,$05 Colour the icon using #R$CFB8.
  $D7BE,$06 Play sound effect #N$20 using #R$ED11.
  $D7C4,$02 Set a counter for #N$14 attempts.
@ $D7C6 label=Choose_Action_EscapeLoop
  $D7C6,$06 Wait for four interrupts using #R$D846, keeping the counter on the
. stack.
  $D7CC,$03 Call #R$D0D0.
  $D7CF,$06 Test for an exit in this direction using #R$CC99.
  $D7D5,$01 Restore the counter from the stack.
  $D7D6,$02 Jump to #R$D7E2 if there's an exit.
  $D7D8,$02 Jump to #R$D7C6 until time runs out.
  $D7DA,$08 Make the icon flash using #R$CFB8, then jump to #R$D761.
@ $D7E2 label=Choose_Action_Escaped
  $D7E2,$08 Close the message bar and the window using #R$D738 and #R$D658,
. keeping the room number on the stack.
  $D7EA,$03 Jump to #R$CCB4.

c $D7ED Hold Conversation
@ $D7ED label=Hold_Conversation
D $D7ED Lets the player choose a question, then prints the reply.
  $D7ED,$03 Call #R$D734.
  $D7F0,$07 Write #N$00 to *#R$FF1F and *#R$FF29.
  $D7F7,$06 Print the first question using #R$D679 and #R$D6DD.
  $D7FD,$05 Clear the "question asked" flag (bit 5 of *#R$FF18).
  $D802,$06 Call #R$D823, then jump to #R$D7A0 if the player asked something
. that started a fight.
  $D808,$07 Jump to #R$D81D if this is the hippie.
  $D80F,$08 Jump to #R$D759 if the conversation is in the street.
  $D817,$06 Restore the character number from *#R$FF24.
@ $D81D label=Hold_Conversation_End
  $D81D,$03 Call #R$D738.
  $D820,$03 Jump to #R$D663.

c $D823 Wait For Question
@ $D823 label=Wait_ForQuestion
D $D823 Waits until a question has been asked.
R $D823 O:F Carry flag set if it started a fight
  $D823,$07 Jump to #R$EC3F if time has run out.
  $D82A,$05 Wait for #N$0A interrupts using #R$D846.
  $D82F,$06 Call #R$D0D0 and #R$D84A.
  $D835,$08 Jump to #R$D823 until a question has been asked.
  $D83D,$03 Leave the reply on the screen for a while using #R$D846.
  $D840,$04 Return with the carry flag set if it started a fight.
  $D844,$01 Reset the carry flag.
  $D845,$01 Return.

c $D846 Wait For Interrupts
@ $D846 label=Wait_ForInterrupts
D $D846 Waits for a number of interrupts.
R $D846 B Number of interrupts
  $D846,$03 Wait for an interrupt, and jump to #R$D846 until enough have
. passed.
  $D849,$01 Return.

c $D84A Choose Question
@ $D84A label=Choose_Question
D $D84A Moves on to the next question, or asks the current one if fire is
. pressed.
R $D84A O:B How long to leave the reply on the screen
  $D84A,$06 Jump to #R$D85F if fire is pressed.
  $D850,$05 Return if there's no direction.
  $D855,$04 Move on to the next question.
  $D859,$06 Print it using #R$D679 and #R$D6DD.
@ $D85F label=Choose_Question_Ask
  $D85F,$05 Set the "question asked" flag (bit 5 of *#R$FF18).
  $D864,$02 Clear the "lost their temper" flag (bit 1 of *#R$FF18).
  $D866,$03 Call #R$D6AE.
  $D869,$04 Jump to #R$D875 unless the reply is empty.
  $D86D,$05 Set the "lost their temper" flag.
  $D872,$02 There's nothing to read, so don't wait.
  $D874,$01 Return.
@ $D875 label=Choose_Question_Reply
  $D875,$03 Call #R$D6D9.
  $D878,$02 Set a wait of #N$96 interrupts, which is three seconds.
  $D87A,$01 Return.

c $D87B Draw Action Icons
@ $D87B label=Draw_ActionIcons
D $D87B Draws the icons for talking, running away and fighting in the message
. bar.
  $D87B,$03 Call #R$D738.
  $D87E,$05 Point #REGhl at #R$D170, and set a counter for the three icons.
@ $D883 label=Draw_ActionIcons_Loop
  $D883,$08 Fetch the address of the picture, its width and its column.
  $D88B,$02 Stash the table address, the counter and the width on the stack.
  $D88D,$02,b$01 Move the column to row #N$0B.
  $D88F,$03 Set the address in the screen buffer.
@ $D892 label=Draw_ActionIcons_Column
  $D892,$03 Stash the screen address on the stack, and set a counter for #N$18
. lines.
@ $D895 label=Draw_ActionIcons_Line
  $D895,$03 Copy a byte to the screen.
  $D898,$06 Move down a line, and jump to #R$D8A4 unless it's in the next
. character.
  $D89E,$06 Move down to the next character row.
@ $D8A4 label=Draw_ActionIcons_Next
  $D8A4,$02 Jump to #R$D895 until the column is complete.
  $D8A6,$02 Restore the screen address from the stack, and move right one
. character.
  $D8A8,$04 Jump to #R$D892 until the icon is complete.
  $D8AC,$04 Restore the counter and the table address from the stack, and jump
. to #R$D883 until every icon has been drawn.
  $D8B0,$01 Select the first icon, and continue on to #R$D8B1.

c $D8B1 Highlight Action Icon
@ $D8B1 label=Highlight_ActionIcon
D $D8B1 Makes one of the icons flash.
R $D8B1 A Icon (#N$00=talk, #N$01=run away, #N$02=fight)
  $D8B1,$10 Point #REGix at #R$D17C, and clear the flash bit for every icon.
  $D8C1,$03 Return if there's no such icon.
  $D8C4,$03 Write the icon to *#R$FF11.
  $D8C7,$0E Set the flash bit for this icon.
  $D8D5,$02 Set a counter for the three icons.
@ $D8D7 label=Highlight_ActionIcon_Loop
  $D8D7,$12 Colour an icon using #R$CFBE, keeping the counter on the stack.
  $D8E9,$08 Move on to the next icon, and jump to #R$D8D7 until every icon has
. been coloured.
  $D8F1,$01 Return.

c $D8F2 Show Menu
@ $D8F2 label=Show_Menu
D $D8F2 Shows the credits and the option keys, then the joystick menu.
  $D8F2,$06 Print the credits (#R$DB5D) using #R$D6DD.
  $D8F8,$08 Show the option keys (#R$DB15) using #R$D6F6.
@ $D900 label=Show_Menu_WaitForKey
  $D900,$03 Read every row of the keyboard at once.
  $D903,$02,b$01 Ignore the bits that aren't keys.
  $D905,$04 Jump to #R$D900 until a key is pressed.
  $D909,$08 Show the joystick menu (#R$D997) using #R$D6F6.
  $D911,$05 Jump to #R$D935 if ENTER is pressed using #R$D975.
N $D916 Show each of the control methods in turn.
@ $D916 label=Show_Menu_FirstPage
  $D916,$04 Point #REGix at #R$D98D.
@ $D91A label=Show_Menu_Page
  $D91A,$06 Fetch the address of the routine for this page.
  $D920,$04 Move on to the next page.
  $D924,$07 Call the routine using #R$D6D8, keeping the table address on the
. stack.
  $D92B,$02 Jump to #R$D935 if ENTER was pressed.
  $D92D,$08 Jump to #R$D91A until the end of the table, then jump to #R$D916.
@ $D935 label=Show_Menu_Close
  $D935,$06 Call #R$D658 and #R$D738.
  $D93B,$01 Return.

c $D93C Show Keyboard Page
@ $D93C label=Show_KeyboardPage
D $D93C Shows the page for the keyboard.
R $D93C O:F Carry flag set if ENTER was pressed
  $D93C,$08 Show the page (#R$D9EF) using #R$D6F6.
  $D944,$04 Write #N$00 to *#R$FF27.
  $D948,$02 Jump to #R$D975.

c $D94A Show Interface II Page
@ $D94A label=Show_InterfaceTwoPage
D $D94A Shows the page for the Interface II.
R $D94A O:F Carry flag set if ENTER was pressed
  $D94A,$08 Show the page (#R$DA76) using #R$D6F6.
  $D952,$05 Write #N$02 to *#R$FF27.
  $D957,$02 Jump to #R$D975.

c $D959 Show Kempston Page
@ $D959 label=Show_KempstonPage
D $D959 Shows the page for a Kempston joystick.
R $D959 O:F Carry flag set if ENTER was pressed
  $D959,$08 Show the page (#R$DA3A) using #R$D6F6.
  $D961,$05 Write #N$01 to *#R$FF27.
  $D966,$02 Jump to #R$D975.

c $D968 Show Cursor Keys Page
@ $D968 label=Show_CursorKeysPage
D $D968 Shows the page for the cursor keys.
R $D968 O:F Carry flag set if ENTER was pressed
  $D968,$08 Show the page (#R$DABC) using #R$D6F6.
  $D970,$05 Write #N$03 to *#R$FF27, and continue on to #R$D975.

c $D975 Wait For Menu Key
@ $D975 label=Wait_ForMenuKey
D $D975 Waits for SPACE or ENTER.
R $D975 O:F Carry flag set for ENTER, or reset for SPACE
  $D975,$02 Pause, so that one press isn't read twice.
@ $D977 label=Wait_ForMenuKey_Delay
  $D977,$07 Jump to #R$D977 until the pause is over.
  $D97E,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL-SHIFT | M | N | B }
. TABLE#
  $D982,$02 Return with the carry flag reset if SPACE is pressed.
  $D984,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D988,$03 Return with the carry flag set if ENTER is pressed.
  $D98B,$02 Jump to #R$D975.

w $D98D Control Method Pages
@ $D98D label=Control_MethodPages
D $D98D The routines that show each page of the joystick menu.
  $D98D,$08,$02
  $D995,$02 Terminator.

t $D997 Messaging: Menus And Credits
@ $D997 label=Messaging_JoystickMenu
D $D997 The joystick menu, the option keys and the credits.
  $D997,$57
B $D9EE,$01 Terminator.
N $D9EF The Keyboard page.
@ $D9EF label=Messaging_Keyboard
  $D9EF,$4A
B $DA39,$01 Terminator.
N $DA3A The Kempston page.
@ $DA3A label=Messaging_Kempston
  $DA3A,$3B
B $DA75,$01 Terminator.
N $DA76 The Interface II page.
@ $DA76 label=Messaging_InterfaceTwo
  $DA76,$45
B $DABB,$01 Terminator.
N $DABC The cursor keys page.
@ $DABC label=Messaging_CursorKeys
  $DABC,$58
B $DB14,$01 Terminator.
N $DB15 The option keys.
@ $DB15 label=Messaging_OptionKeys
  $DB15,$47
B $DB5C,$01 Terminator.
N $DB5D The credits, printed by #R$D8F2.
@ $DB5D label=Messaging_Credits
  $DB5D,$38
B $DB95,$01 Terminator.
N $DB96 A hidden credit. Nothing prints this, and it has no terminator.
@ $DB96 label=Messaging_HiddenCredit
  $DB96,$2B

c $DBC1 Print Text
@ $DBC1 label=Print_Text
D $DBC1 Prints proportionally spaced text. The characters come from
. #SKOOLKID$3D00(CHARACTER_SET).
R $DBC1 HL Address of the six-byte text settings
  $DBC1,$08 Copy the text settings to #R$DCF8.
  $DBC9,$03 Fetch the address of the text.
  $DBCC,$04 Point #REGix at #R$DCF8.
@ $DBD0 label=Print_Text_Loop
  $DBD0,$01 Fetch the next character.
  $DBD1,$02,b$01 Ignore bit 7.
  $DBD3,$01 Return if this is the end of the text.
  $DBD4,$05 Jump to #R$DBE4 unless this is a new line.
  $DBD9,$04 Return if the new line is the end of the text.
  $DBDD,$07 Move down a line, and back to the left.
@ $DBE4 label=Print_Text_Character
  $DBE4,$04 Find the width of the character using #R$DC65, keeping the text
. address on the stack.
  $DBE8,$06 Write the position of the next character to *#R$DCF7.
  $DBEE,$15 Copy the character from #SKOOLKID$3D00(CHARACTER_SET) to #R$DCE7.
  $DC03,$08 Clear the second half of the buffer.
N $DC0B Move the character to the left, to take off the empty columns.
  $DC0B,$02,b$01 Keep only the number of pixels to move it.
  $DC0D,$03 Jump to #R$DC1E if there are none.
  $DC10,$04 Move the number into the low four bits. This leaves it in #REGa,
. as #R$DC19 doesn't change it.
@ $DC14 label=Print_Text_ShiftLeft
  $DC14,$05 Set a counter for the #N$08 lines.
@ $DC19 label=Print_Text_ShiftLeftLine
  $DC19,$05 Move a line one pixel to the left, and jump to #R$DC19 until every
. line has been moved.
N $DC1E Then move it to the right, to line up with the position on the screen.
@ $DC1E label=Print_Text_Align
  $DC1E,$03 Fetch the position in pixels.
  $DC21,$02,b$01 Keep only the number of pixels into the character, rounded
. down to an even number.
  $DC23,$02 Jump to #R$DC3E if there are none.
  $DC25,$02 Halve it, as the pixels are moved in pairs.
@ $DC27 label=Print_Text_ShiftRight
  $DC27,$08 Set a counter for the #N$08 lines, and point at both halves of the
. buffer.
@ $DC2F label=Print_Text_ShiftRightLine
  $DC2F,$08 Move a line two pixels to the right, into the second half of the
. buffer.
  $DC37,$04 Move on to the next line, and jump to #R$DC2F until every line has
. been moved.
  $DC3B,$03 Jump to #R$DC27 until the character has been moved far enough.
@ $DC3E label=Print_Text_Draw
  $DC3E,$10 Find the address in the screen buffer using #R$DC7E.
  $DC4E,$07 Draw the first half of the buffer using #R$DC73.
  $DC55,$05 Draw the second half of the buffer in the next character using
. #R$DC73.
  $DC5A,$02 Restore the text address from the stack, and move on to the next
. character.
  $DC5C,$06 Write the new position to *#R$DCF8(#N$DCFA).
  $DC62,$03 Jump to #R$DBD0.

c $DC65 Get Character Width
@ $DC65 label=Get_CharacterWidth
D $DC65 Looks up the width of a character.
R $DC65 A Character
R $DC65 O:A Width in pixels
R $DC65 O:C Character, less #N$20
R $DC65 O:HL Address of the entry in the table
  $DC65,$0A Point #REGhl at the entry for this character in #R$DC87.
  $DC6F,$01 Fetch the entry.
  $DC70,$02,b$01 Keep only the width.
  $DC72,$01 Return.

c $DC73 Draw Text Character
@ $DC73 label=Draw_TextCharacter
D $DC73 Draws half of a character, by clearing pixels from the solid ink.
R $DC73 DE Address of the character
R $DC73 HL Address in the screen buffer
  $DC73,$02 Set a counter for the #N$08 lines.
@ $DC75 label=Draw_TextCharacter_Loop
  $DC75,$08 Clear the pixels, and jump to #R$DC75 until every line has been
. drawn.
  $DC7D,$01 Return.

c $DC7E Get Text Address
@ $DC7E label=Get_TextAddress
D $DC7E Converts a text position to an address in the screen buffer.
R $DC7E A Position in pixels
R $DC7E H Row
R $DC7E O:HL Address in the screen buffer
  $DC7E,$02,b$01 Keep only the column.
  $DC80,$04 Move it into place.
  $DC84,$03 Jump to #R$CB87.

b $DC87 Character Widths
@ $DC87 label=Character_Widths
D $DC87 One byte for each character from #N$20 to #N$7F. The low four bits are
. the width in pixels, and the high four bits are how far to shift the character
. left.
  $DC87,$60,$10
N $DCE7 Workspace for shifting a character.
@ $DCE7 label=Character_Buffer
  $DCE7,$10
N $DCF7 The position of the next character.
@ $DCF7 label=Character_NextPosition
  $DCF7,$01
N $DCF8 The text settings being used by #R$DBC1.
@ $DCF8 label=Text_Settings
  $DCF8,$04
W $DCFC,$02

c $DCFE Enter Garage
@ $DCFE label=Enter_Garage
D $DCFE The door in room #N($0A), where the mechanic is. Used by the room
. records at #R$D226.
  $DCFE,$06 Return if the door is locked (bit 2 of *#R$FF19 is reset).
  $DD04,$04 Set the character to #N$08 (the mechanic), and jump to #R$DD2A.

c $DD08 Enter Germaine's House
@ $DD08 label=Enter_GermainesHouse
D $DD08 The door in room #N($06), where Germaine lives. Used by the room
. records at #R$D226.
  $DD08,$06 Return if the player doesn't know where Germaine lives (bit 5 of
. *#R$FF16 is reset).
  $DD0E,$04 Set the character to #N$05 (Germaine), and jump to #R$DD2A.

c $DD12 Enter Record Shop
@ $DD12 label=Enter_RecordShop
D $DD12 The door in room #N($08), where the tickets are sold. Used by the room
. records at #R$D226.
  $DD12,$02 Set the character to #N$07 (the record shop).
  $DD14,$07 Jump to #R$DD2A if the player knows that this is the place to buy
. tickets.
  $DD1B,$05 Remember that the player has been in without knowing (bit 3 of
. *#R$FF19).
  $DD20,$02 Jump to #R$DD2A.

c $DD22 Enter Punk Girl's House
@ $DD22 label=Enter_PunkGirlsHouse
D $DD22 The door in room #N($02), where the punk girl lives. Used by the room
. records at #R$D226.
  $DD22,$06 Return if there's nobody in (bit 3 of *#R$FF16 is reset).
  $DD28,$02 Set the character to #N$09 (the punk girl).
N $DD2A Used by every door with somebody behind it.
@ $DD2A label=Talk_Indoors
  $DD2A,$0A Keep the current character in *#R$FF24, and write the new one to
. *#R$FF08.
  $DD34,$06 Redraw the strip without the player using #R$CB1B and #R$C9AD.
  $DD3A,$07 Draw the character's portrait using #R$C94C.
  $DD41,$05 Set the "indoors" flag (bit 4 of *#R$FF18).
  $DD46,$03 Jump to #R$D7ED.

c $DD49 Use Telephone
@ $DD49 label=Use_Telephone
D $DD49 The telephone box in room #N$09. A call costs fifty pence. Used by the
. room records at #R$D226.
  $DD49,$0A Return if the player has less than fifty pence.
  $DD53,$06 Take the money, then call #R$CEE1.
N $DD59 The last question can only be asked when the player has the bike and
. both tickets.
  $DD59,$05 Hide the last question, by marking the one before it as the last.
  $DD5E,$06 Jump to #R$DD79 if the player doesn't have the spanner.
  $DD64,$07 Jump to #R$DD79 if the bike isn't complete.
  $DD6B,$0A Jump to #R$DD79 if the player doesn't have both of the tickets.
  $DD75,$04 Show the last question.
@ $DD79 label=Use_Telephone_Call
  $DD79,$05 Write #N$02 to *#R$FF1C, which is never read.
  $DD7E,$03 Draw the picture of the player on the telephone using #R$C944.
  $DD81,$06 Play sound effect #N$1F using #R$ED11.
  $DD87,$04 Set the character to #N$06 (the girlfriend), and jump to #R$DD2A.

c $DD8B Enter Bar
@ $DD8B label=Enter_Bar
D $DD8B The door in room #N$05. A drink gives the player back some energy.
. Used by the room records at #R$D226.
N $DD8B #HTML(#AUDIO0(drinking.wav)(#INCLUDE(Drinking)))
  $DD8B,$06 Redraw the strip without the player using #R$CB1B and #R$C9AD.
  $DD91,$05 Draw the normal picture of the player using #R$C944.
  $DD96,$03 Fetch the player's energy from *#R$FF21.
  $DD99,$02,b$01 Round it down.
  $DD9B,$02,b$01 Add half a step.
@ $DD9D label=Enter_Bar_Loop
  $DD9D,$06 Write the new energy to *#R$FF21, and draw it using #R$CB96.
  $DDA3,$06 Play a note that rises as the mug fills up using #R$EDB9.
  $DDA9,$09 Add #N$04 to the energy, and jump to #R$DD9D until the mug is
. full.
  $DDB2,$01 Return.

c $DDB3 Find Engine
@ $DDB3 label=Find_Engine
D $DDB3 Finds item #N$0A (the engine) in room #N$0D. Used by the room records
. at #R$D226.
  $DDB3,$08 Set the flag for this part, point #REGix at its record, and jump
. to #R$DDE1.

c $DDBB Find Last Part
@ $DDBB label=Find_LastPart
D $DDBB Finds item #N$0B in room #N$03. Used by the room records at #R$D226.
  $DDBB,$08 Set the flag for this part, point #REGix at its record, and jump
. to #R$DDE1.

c $DDC3 Find Third Part
@ $DDC3 label=Find_ThirdPart
D $DDC3 Finds item #N$09 in room #N$07. Used by the room records at #R$D226.
  $DDC3,$08 Set the flag for this part, point #REGix at its record, and jump
. to #R$DDE1.

c $DDCB Find Second Part
@ $DDCB label=Find_SecondPart
D $DDCB Finds item #N$08 in room #N$00. Used by the room records at #R$D226.
  $DDCB,$08 Set the flag for this part, point #REGix at its record, and jump
. to #R$DDE1.

c $DDD3 Find First Part
@ $DDD3 label=Find_FirstPart
D $DDD3 Finds item #N$07 in room #N$01. Used by the room records at #R$D226.
  $DDD3,$08 Set the flag for this part, point #REGix at its record, and jump
. to #R$DDE1.

c $DDDB Find Wheel
@ $DDDB label=Find_Wheel
D $DDDB Finds item #N$06 (a wheel) in room #N$0C. The rest of this code is
. shared by every part. Used by the room records at #R$D226.
  $DDDB,$06 Set the flag for this part, and point #REGix at its record.
@ $DDE1 label=Find_Part
  $DDE1,$06 Return if this part isn't here to be found (its bit in *#R$FF1A is
. reset).
  $DDE7,$04 Clear the bit, so that it can't be found again.
@ $DDEB label=Give_Item
  $DDEB,$06 Play sound effect #N$25 using #R$ED11.
  $DDF1,$08 Mark the item as held.
  $DDF9,$03 Call #R$CC4C.
  $DDFC,$01 Reset the carry flag.
  $DDFD,$01 Return.

c $DDFE Reply: Lose Temper
@ $DDFE label=Reply_LoseTemper
D $DDFE The character has had enough, and starts a fight. Used by the
. conversations at #R$E17B.
  $DDFE,$05 Set the "lost their temper" flag (bit 1 of *#R$FF18).
@ $DE03 label=Reply_Nothing
  $DE03,$01 Reset the carry flag, to keep the reply.
  $DE04,$01 Return.

c $DE05 Reply: Tell Time
@ $DE05 label=Reply_TellTime
D $DE05 Puts the time into the reply, unless the player has the watch. Used by
. the conversations at #R$E17B.
  $DE05,$06 Jump to #R$DE42 if the player has the watch.
  $DE0B,$08 Point #REGix at the time in the reply (#R$E692(#N$E697)), and
. #REGiy at #R$CED1.
  $DE13,$04 Start with a space.
  $DE17,$07 Jump to #R$DE22 unless the first digit is "2".
N $DE1E This is only right from ten o'clock, when the game is already over. At
. eight o'clock, the reply is "It's 18.00 p.m."
  $DE1E,$04 Start with "1".
@ $DE22 label=Reply_TellTime_Hours
  $DE22,$0B Take two from the second digit, to change it to the twelve-hour
. clock.
@ $DE2D label=Reply_TellTime_Minutes
  $DE2D,$13 Write the hours, the point and the minutes to the reply.
  $DE40,$01 Reset the carry flag, to keep the reply.
  $DE41,$01 Return.
@ $DE42 label=Reply_TellTime_Watch
  $DE42,$04 Choose "You've got a watch, bird-brain." (#R$E957) instead, and
. set the carry flag.
  $DE46,$01 Return.

c $DE47 Reply: Part In Dead End
@ $DE47 label=Reply_PartInDeadEnd
D $DE47 Gives away where one of the parts is, but only once the player has
. been offered the wheel. Used by the conversations at #R$E17B.
  $DE47,$07 Return with the carry flag reset if the player hasn't been offered
. the wheel (bit 0 of *#R$FF16).
  $DE4E,$05 Set bit 3 of *#R$FF1A, so that the part in room #N$00 can be
. found.
  $DE53,$04 Choose "Part of it is down a dead-end street." (#R$E1F0) instead,
. and set the carry flag.
  $DE57,$01 Return.

c $DE58 Reply: Take Fiver
@ $DE58 label=Reply_TakeFiver
D $DE58 Takes five pounds for some information. Used by the conversations at
. #R$E17B.
  $DE58,$06 Jump to #R$DF7E if the player has less than five pounds, using
. #R$DFB7.
  $DE5E,$03 Write the money that's left to *#R$CED8.
  $DE61,$05 Remember that it's been paid (bit 1 of *#R$FF16).
  $DE66,$03 Call #R$CEE1.
  $DE69,$01 Reset the carry flag, to keep the reply.
  $DE6A,$01 Return.

c $DE6B Reply: Mechanic Has Wheels
@ $DE6B label=Reply_MechanicHasWheels
D $DE6B Unlocks the garage if the player has paid for the information. Used by
. the conversations at #R$E17B.
  $DE6B,$08 Jump to #R$DE78 if five pounds has been paid (bit 1 of *#R$FF16).
@ $DE73 label=Reply_GetLost
  $DE73,$04 Choose "You're getting on my nerves. Get lost!" (#R$E336) instead,
. and set the carry flag.
  $DE77,$01 Return.
@ $DE78 label=Reply_MechanicHasWheels_Unlock
  $DE78,$05 Unlock the garage (bit 2 of *#R$FF19).
  $DE7D,$01 Return.

c $DE7E Reply: Punk Girl Has Spanner
@ $DE7E label=Reply_PunkGirlHasSpanner
D $DE7E Puts the punk girl at home if the player has paid for the information.
. Used by the conversations at #R$E17B.
  $DE7E,$07 Jump to #R$DE73 if five pounds hasn't been paid (bit 1 of
. *#R$FF16).
  $DE85,$02 Set bit 3 of *#R$FF16, so that the punk girl is at home.
  $DE87,$01 Reset the carry flag, to keep the reply.
  $DE88,$01 Return.

c $DE89 Reply: Sent By Girlfriend
@ $DE89 label=Reply_SentByGirlfriend
D $DE89 Starts a fight. The character only gives a reason if the punk girl has
. been upset. Used by the conversations at #R$E17B.
  $DE89,$03 Call #R$DDFE.
  $DE8C,$07 Return with the carry flag reset if the punk girl has been upset
. (bit 2 of *#R$FF16).
  $DE93,$04 Choose an empty reply (#R$E2C4) instead, and set the carry flag.
  $DE97,$01 Return.

c $DE98 Reply: Collect Girlfriend
@ $DE98 label=Reply_CollectGirlfriend
D $DE98 Wins the game, if the player isn't too late. Used by the conversations
. at #R$E17B.
  $DE98,$03 Call #R$DEA5.
  $DE9B,$04 Return with "I got fed up with waiting." (#R$E53F) if it's too
. late.
  $DE9F,$05 Write #N$FF to *#R$FF23, as the game has been won.
  $DEA4,$01 Return.

c $DEA5 Reply: Test Time
@ $DEA5 label=Reply_TestTime
D $DEA5 Tests whether the player is too late for the concert. Used by the
. conversations at #R$E17B.
R $DEA5 O:F Carry flag set if it's half past seven or later
  $DEA5,$07 Jump to #R$DEBA if it's eight o'clock or later.
  $DEAC,$07 Jump to #R$DEC4 if it's before seven o'clock.
  $DEB3,$07 Jump to #R$DEC4 if it's before half past seven.
@ $DEBA label=Reply_TestTime_TooLate
  $DEBA,$05 Write #N$FF to *#R$FF20, as time has run out.
  $DEBF,$04 Choose "Too late, I'm going with John now." (#R$E51C) instead, and
. set the carry flag.
  $DEC3,$01 Return.
@ $DEC4 label=Reply_TestTime_InTime
  $DEC4,$01 Reset the carry flag, to keep the reply.
  $DEC5,$01 Return.

c $DEC6 Reply: No Tickets Left
@ $DEC6 label=Reply_NoTicketsLeft
D $DEC6 Used when the player isn't able to buy a ticket.
  $DEC6,$04 Show the question about whether there are any left.
@ $DECA label=Reply_NoneLeft
  $DECA,$04 Choose "I haven't got any more." (#R$E63E) instead, and set the
. carry flag.
  $DECE,$01 Return.

c $DECF Reply: Sell One Ticket
@ $DECF label=Reply_SellOneTicket
D $DECF Sells a ticket in the record shop for ten pounds. Used by the
. conversations at #R$E17B.
  $DECF,$06 Jump to #R$DF7E if the player has less than ten pounds, using
. #R$DFBB.
  $DED5,$01 Keep the money that's left in #REGde.
  $DED6,$07 Jump to #R$DEC6 if the player doesn't know that this is the place
. to buy tickets.
  $DEDD,$01 Restore the money that's left.
  $DEDE,$02 Jump to #R$DEF7.

c $DEE0 Reply: Sell Germaine's Ticket
@ $DEE0 label=Reply_SellGermainesTicket
D $DEE0 Sells Germaine's ticket for ten pounds. Used by the conversations at
. #R$E17B.
  $DEE0,$06 Jump to #R$DF7E if the player has less than ten pounds, using
. #R$DFBB.
  $DEE6,$01 Keep the money that's left in #REGde.
  $DEE7,$07 Jump to #R$DECA if Germaine hasn't got a ticket (bit 6 of *#R$FF16
. is reset).
  $DEEE,$02 Germaine only has one to sell.
  $DEF0,$06 Jump to #R$DECA if the player already has the first ticket.
  $DEF6,$01 Restore the money that's left.
N $DEF7 Also used by the record shop.
@ $DEF7 label=Give_Ticket
  $DEF7,$08 Fetch the states of the two tickets into #REGb and #REGc.
  $DEFF,$02 Return if the player already has them both.
  $DF01,$04 Jump to #R$DF09 if the player has the first one.
  $DF05,$04 Jump to #R$DF10 unless the player has the second one.
@ $DF09 label=Give_BothTickets
  $DF09,$07 Mark the second ticket as held.
@ $DF10 label=Give_FirstTicket
  $DF10,$06 Write the money that's left to *#R$CED8, and print it using
. #R$CEE1.
  $DF16,$06 Mark the first ticket as held.
  $DF1C,$03 Call #R$CC4C.
  $DF1F,$01 Reset the carry flag, to keep the reply.
  $DF20,$01 Return.

c $DF21 Reply: Sell Two Tickets
@ $DF21 label=Reply_SellTwoTickets
D $DF21 Sells both tickets in the record shop for twenty pounds. Used by the
. conversations at #R$E17B.
  $DF21,$0B Jump to #R$DF7E if the player has less than twenty pounds.
  $DF2C,$07 Jump to #R$DEC6 if the player doesn't know that this is the place
. to buy tickets.
  $DF33,$02 Jump to #R$DF09.

c $DF35 Reply: Sold To Germaine
@ $DF35 label=Reply_SoldToGermaine
D $DF35 Used by the conversations at #R$E17B.
  $DF35,$04 Show the question about where Germaine lives.
  $DF39,$05 Germaine now has a ticket to sell (bit 6 of *#R$FF16).
  $DF3E,$01 Return.

c $DF3F Reply: Ask Hippie
@ $DF3F label=Reply_AskHippie
D $DF3F Used by the conversations at #R$E17B.
  $DF3F,$05 Remember that the player has been told to ask the hippie (bit 4 of
. *#R$FF16).
  $DF44,$01 Reset the carry flag, to keep the reply.
  $DF45,$01 Return.

c $DF46 Reply: Tickets At Record Shop
@ $DF46 label=Reply_TicketsAtRecordShop
D $DF46 Used by the conversations at #R$E17B.
  $DF46,$07 Show the two hidden questions in the record shop.
  $DF4D,$06 Return if the player has already been to the record shop, as it's
. too late to buy tickets there.
  $DF53,$05 The player now knows where to buy tickets (bit 7 of *#R$FF16).
  $DF58,$01 Return.

c $DF59 Reply: See Germaine
@ $DF59 label=Reply_SeeGermaine
D $DF59 Used by the conversations at #R$E17B.
  $DF59,$07 Jump to #R$DF64 unless the player has been told to ask the hippie.
  $DF60,$02 The player now knows where Germaine lives (bit 5 of *#R$FF16).
  $DF62,$01 Reset the carry flag, to keep the reply.
  $DF63,$01 Return.
@ $DF64 label=Reply_SeeGermaine_Nothing
  $DF64,$04 Choose "Nothing." (#R$E7B0(#N$E7B1)) instead, and set the carry
. flag.
  $DF68,$01 Return.

c $DF69 Reply: Engine In Dead End
@ $DF69 label=Reply_EngineInDeadEnd
D $DF69 Used by the conversations at #R$E17B.
  $DF69,$05 Set bit 5 of *#R$FF1A, so that the engine can be found.
  $DF6E,$01 Reset the carry flag, to keep the reply.
  $DF6F,$01 Return.

c $DF70 Reply: Upset Punk Girl
@ $DF70 label=Reply_UpsetPunkGirl
D $DF70 Used by the conversations at #R$E17B.
  $DF70,$07 Remember that the punk girl is upset (bit 2 of *#R$FF16), and
. isn't at home any more (bit 3).
  $DF77,$01 Reset the carry flag, to keep the reply.
  $DF78,$01 Return.

c $DF79 Reply: Sell Spanner
@ $DF79 label=Reply_SellSpanner
D $DF79 Sells the spanner for five pounds. Used by the conversations at
. #R$E17B.
  $DF79,$05 Jump to #R$DF83 if the player has at least five pounds, using
. #R$DFB7.
@ $DF7E label=Reply_NoMoney
  $DF7E,$04 Choose "Clear off, you've no money left." (#R$E936) instead, and
. set the carry flag.
  $DF82,$01 Return.
@ $DF83 label=Reply_SellSpanner_Sold
  $DF83,$03 Write the money that's left to *#R$CED8.
  $DF86,$06 Mark the spanner as held.
  $DF8C,$06 Call #R$CC4C and #R$CEE1.
  $DF92,$06 Play sound effect #N$25 using #R$ED11.
  $DF98,$01 Reset the carry flag, to keep the reply.
  $DF99,$01 Return.

c $DF9A Reply: Sell Wheel
@ $DF9A label=Reply_SellWheel
D $DF9A Sells item #N$05 (a wheel) for five pounds. Used by the conversations
. at #R$E17B.
  $DF9A,$05 Remember that the player has been offered the wheel (bit 0 of
. *#R$FF16).
  $DF9F,$06 Jump to #R$DF7E if the player has less than five pounds, using
. #R$DFB7.
  $DFA5,$06 Write the money that's left to *#R$CED8, and print it using
. #R$CEE1.
  $DFAB,$05 Clear the bit for this part in *#R$FF1A.
  $DFB0,$07 Point #REGix at the record for the wheel, and jump to #R$DDEB.

c $DFB7 Test Money
@ $DFB7 label=Test_FivePounds
D $DFB7 Tests whether the player has enough money.
R $DFB7 O:F Carry flag set if there isn't enough
R $DFB7 O:HL Money left after paying
  $DFB7,$04 Set the price to five pounds, and jump to #R$DFBD.
@ $DFBB label=Test_TenPounds
  $DFBB,$02 Set the price to ten pounds.
@ $DFBD label=Test_Money
  $DFBD,$08 Take the price away from the money.
  $DFC5,$01 Return.

t $DFC6 Messaging: Characters
@ $DFC6 label=Messaging_Profiles
D $DFC6 The character profiles and the conversations.
  $DFC6,$5E
B $E024,$01 Terminator.
  $E025,$72
B $E097,$01 Terminator.
  $E098,$69
B $E101,$01 Terminator.
  $E102,$77
B $E179,$01 Terminator.
N $E17A Used for the characters without a profile.
B $E17A,$01
N $E17B The conversations. Each reply starts with the address of the routine
. to call first, or #N$FF for none.
@ $E17B label=Messaging_Conversations
  $E17B,$22
B $E19D,$01 Terminator.
B $E19E,$01 No reply handler.
  $E19F,$0C
B $E1AB,$01 Terminator.
  $E1AC,$21
B $E1CD,$01 Terminator.
W $E1CE,$02 Reply handler.
  $E1D0,$1F
B $E1EF,$01 Terminator.
  $E1F0,$25
B $E215,$01 Terminator.
  $E216,$27
B $E23D,$01 Terminator.
  $E23E,$1B
B $E259,$01 Terminator.
B $E25A,$01 No reply handler.
  $E25B,$07
B $E262,$01 Terminator.
  $E263,$22
B $E285,$01 Terminator.
B $E286,$01 No reply handler.
  $E287,$1E
B $E2A5,$01 Terminator.
  $E2A6,$1D
B $E2C3,$01 Terminator.
B $E2C4,$01 No reply handler.
B $E2C5,$01 End of conversation.
  $E2C6,$23
B $E2E9,$01 Terminator.
W $E2EA,$02 Reply handler.
  $E2EC,$11
B $E2FD,$01 Terminator.
B $E2FE,$01 No reply handler.
  $E2FF,$17
B $E316,$01 Terminator.
  $E317,$1D
B $E334,$01 Terminator.
B $E335,$01 No reply handler.
  $E336,$26
B $E35C,$01 Terminator.
  $E35D,$28
B $E385,$01 Terminator.
  $E386,$1F
B $E3A5,$01 Terminator.
W $E3A6,$02 Reply handler.
  $E3A8,$26
B $E3CE,$01 Terminator.
W $E3CF,$02 Reply handler.
  $E3D1,$26
B $E3F7,$01 Terminator.
  $E3F8,$25
B $E41D,$01 Terminator.
  $E41E,$1D
B $E43B,$01 Terminator.
W $E43C,$02 Reply handler.
  $E43E,$16
B $E454,$01 Terminator.
  $E455,$23
B $E478,$01 Terminator.
W $E479,$02 Reply handler.
  $E47B,$14
B $E48F,$01 Terminator.
  $E490,$27
B $E4B7,$01 Terminator.
W $E4B8,$02 Reply handler.
  $E4BA,$20
B $E4DA,$01 Terminator.
  $E4DB,$24
B $E4FF,$01 Terminator.
W $E500,$02 Reply handler.
  $E502,$19
B $E51B,$01 Terminator.
  $E51C,$22
B $E53E,$01 Terminator.
  $E53F,$1A
B $E559,$01 Terminator.
  $E55A,$25
B $E57F,$01 Terminator.
W $E580,$02 Reply handler.
  $E582,$25
B $E5A7,$01 Terminator.
  $E5A8,$0D
B $E5B5,$01 Terminator.
W $E5B6,$02 Reply handler.
  $E5B8,$09
B $E5C1,$01 Terminator.
  $E5C2,$24
B $E5E6,$01 Terminator.
W $E5E7,$02 Reply handler.
  $E5E9,$16
B $E5FF,$01 Terminator.
  $E600,$25
B $E625,$01 Terminator.
W $E626,$02 Reply handler.
  $E628,$14
B $E63C,$01 Terminator.
B $E63D,$01 No reply handler.
  $E63E,$17
B $E655,$01 Terminator.
W $E656,$02 Reply handler.
  $E658,$1E
B $E676,$01 Terminator.
  $E677,$18
B $E68F,$01 Terminator.
W $E690,$02 Reply handler.
  $E692,$0F
B $E6A1,$01 Terminator.
  $E6A2,$20
B $E6C2,$01 Terminator.
W $E6C3,$02 Reply handler.
  $E6C5,$17
B $E6DC,$01 Terminator.
  $E6DD,$19
B $E6F6,$01 Terminator.
W $E6F7,$02 Reply handler.
  $E6F9,$19
B $E712,$01 Terminator.
  $E713,$22
B $E735,$01 Terminator.
W $E736,$02 Reply handler.
  $E738,$28
B $E760,$01 Terminator.
  $E761,$28
B $E789,$01 Terminator.
  $E78A,$25
B $E7AF,$01 Terminator.
B $E7B0,$01 No reply handler.
  $E7B1,$08
B $E7B9,$01 Terminator.
  $E7BA,$28
B $E7E2,$01 Terminator.
B $E7E3,$01 No reply handler.
  $E7E4,$25
B $E809,$01 Terminator.
  $E80A,$1B
B $E825,$01 Terminator.
W $E826,$02 Reply handler.
  $E828,$1A
B $E842,$01 Terminator.
  $E843,$17
B $E85A,$01 Terminator.
W $E85B,$02 Reply handler.
  $E85D,$28
B $E885,$01 Terminator.
  $E886,$1E
B $E8A4,$01 Terminator.
W $E8A5,$02 Reply handler.
  $E8A7,$21
B $E8C8,$01 Terminator.
W $E8C9,$02 Reply handler.
  $E8CB,$24
B $E8EF,$01 Terminator.
B $E8F0,$01 No reply handler.
  $E8F1,$1B
B $E90C,$01 Terminator.
W $E90D,$02 Reply handler.
  $E90F,$26
B $E935,$01 Terminator.
  $E936,$20
B $E956,$01 Terminator.
  $E957,$1F
B $E976,$01 Terminator.

w $E977 Conversations By Character
@ $E977 label=Table_Conversations
D $E977 Where the records for each of the ten characters start.
  $E977,$14,$02
  $E98B,$02 Terminator.

b $E98D Conversation Records
@ $E98D label=Conversation_Records
D $E98D Each record is the question, the first reply, the reply after that,
. then the flags. Bit 0 of the flags is set once the question has been asked.
W $E98D,$06,$02
  $E993,$01
W $E994,$06,$02
  $E99A,$01
W $E99B,$06,$02
  $E9A1,$01
W $E9A2,$06,$02
  $E9A8,$01
W $E9A9,$06,$02
  $E9AF,$01
W $E9B0,$06,$02
  $E9B6,$01
W $E9B7,$06,$02
  $E9BD,$01
W $E9BE,$06,$02
  $E9C4,$01
W $E9C5,$06,$02
  $E9CB,$01
W $E9CC,$06,$02
  $E9D2,$01
W $E9D3,$06,$02
  $E9D9,$01
W $E9DA,$06,$02
  $E9E0,$01
W $E9E1,$06,$02
  $E9E7,$01
W $E9E8,$06,$02
  $E9EE,$01
W $E9EF,$06,$02
  $E9F5,$01
W $E9F6,$06,$02
  $E9FC,$01
W $E9FD,$06,$02
  $EA03,$01
W $EA04,$06,$02
  $EA0A,$01
W $EA0B,$06,$02
  $EA11,$01
W $EA12,$06,$02
  $EA18,$01
W $EA19,$06,$02
  $EA1F,$01
W $EA20,$06,$02
  $EA26,$01
W $EA27,$06,$02
  $EA2D,$01
W $EA2E,$06,$02
  $EA34,$01
W $EA35,$06,$02
  $EA3B,$01
W $EA3C,$06,$02
  $EA42,$01
W $EA43,$06,$02
  $EA49,$01
W $EA4A,$06,$02
  $EA50,$01
W $EA51,$06,$02
  $EA57,$01
W $EA58,$06,$02
  $EA5E,$01
W $EA5F,$06,$02
  $EA65,$01
W $EA66,$06,$02
  $EA6C,$01
W $EA6D,$06,$02
  $EA73,$01
W $EA74,$06,$02
  $EA7A,$01

c $EA7B Start Fight
@ $EA7B label=Start_Fight
D $EA7B Gets both fighters ready for a fight.
  $EA7B,$07 Write #N$00 to *#R$D556 and *#R$D555.
  $EA82,$07 Make the opponent face the player.
  $EA89,$02,b$01 Keep only the column, which is #N$0C if the opponent is
. facing left.
  $EA8B,$02,b$01 Make it #N($0E), or #N$02 if the opponent is facing right.
  $EA8D,$03 Write it to *#R$D560.
  $EA90,$05 Write #N$58 to *#R$FF22 to fill up the opponent's energy.
  $EA95,$06 Call #R$CB96 and #R$CBA6.
  $EA9B,$05 Clear the "fighters are touching" flag (bit 1 of *#R$FF19).
  $EAA0,$06 Play sound effect #N$29 using #R$ED11.
  $EAA6,$03 Jump to #R$D50D.

c $EAA9 Update Fight
@ $EAA9 label=Update_Fight
D $EAA9 Moves the opponent, and works out whether either fighter has landed a
. blow.
  $EAA9,$03 Call #R$D517.
  $EAAC,$07 Draw the opponent (#R$D55D) using #R$CA6E.
  $EAB3,$05 Clear the "fighters are touching" flag (bit 1 of *#R$FF19).
  $EAB8,$04 Point #REGix at the player's state (#R$D555).
  $EABC,$09 Jump to #R$EACD if the opponent is facing left.
  $EAC5,$06 Return if the opponent is more than two columns to the left of the
. player.
  $EACB,$02 Jump to #R$EAD3.
@ $EACD label=Update_Fight_FacingLeft
  $EACD,$06 Return if the opponent is two columns or more to the right of the
. player.
@ $EAD3 label=Update_Fight_Touching
  $EAD3,$02 Set the "fighters are touching" flag.
N $EAD5 Has the player landed a blow?
  $EAD5,$08 Jump to #R$EB0E if both fighters are facing the same way.
  $EADD,$08 Jump to #R$EB0E if the player isn't attacking.
  $EAE5,$03 Fetch the frame of the attack.
  $EAE8,$02,b$01 Every other frame always lands.
  $EAEA,$02 Jump to #R$EAF2 if this is one of them.
  $EAEC,$02 Fetch a random number.
  $EAEE,$02,b$01 The rest land half of the time.
  $EAF0,$02 Jump to #R$EB0E if this one missed.
@ $EAF2 label=Update_Fight_PlayerHits
  $EAF2,$12 Find the damage for this opponent and this type of blow in
. #R$D1A1.
  $EB04,$07 Take it from the opponent's energy in *#R$FF22.
  $EB0B,$03 Jump to #R$EB9E if the opponent has been beaten.
N $EB0E Has the opponent landed a blow?
@ $EB0E label=Update_Fight_TestOpponent
  $EB0E,$08 Jump to #R$CBA6 unless the opponent is at the right point of an
. attack.
  $EB16,$06 Play sound effect #N$23 using #R$ED11.
  $EB1C,$06 Jump to #R$EB36 if the player is in the middle of an action.
  $EB22,$08 Jump to #R$EB36 if both fighters are facing the same way.
  $EB2A,$02 Fetch a random number.
  $EB2C,$02,b$01 Use one bit to choose how the player recoils.
  $EB2E,$08 Call #R$D4D7 or #R$D4E5.
@ $EB36 label=Update_Fight_OpponentHits
  $EB36,$05 Fetch half of the opponent's character number, less one.
  $EB3B,$02,b$01 The third and fourth gang members do one extra unit of
. damage.
  $EB3D,$01 Keep it in #REGb.
  $EB3E,$02 Fetch a random number.
  $EB40,$02,b$01 Keep it between #N$00 and #N$03.
  $EB42,$09 Add one and the extra damage, then take it from the player's
. energy in *#R$FF21.
  $EB4B,$03 Jump to #R$CBA6 if the player hasn't been beaten.
N $EB4E The player has been beaten.
  $EB4E,$06 Play sound effect #N$24 using #R$ED11.
  $EB54,$08 Jump to #R$EC22 if this is the second time.
  $EB5C,$02 Remember that the player has been beaten (bit 7 of *#R$FF17).
  $EB5E,$03 Clear the "fight in progress" flag (bit 7 of *#R$FF18).
  $EB61,$06 Point #REGix at #R$D1B1, and set a counter for the #N$0C items.
  $EB67,$04 Fetch the opponent's character number into #REGc.
  $EB6B,$03 Set the length of an item record in #REGde.
@ $EB6E label=Update_Fight_LoseItems
  $EB6E,$06 Jump to #R$EB7B if the player doesn't have this item.
  $EB74,$07 Give the item to the opponent.
@ $EB7B label=Update_Fight_LoseNext
  $EB7B,$04 Move on to the next item, and jump to #R$EB6E until every item has
. been taken.
  $EB7F,$09 Take all of the money, but let the player keep the wallet.
  $EB88,$03 Call #R$CC4C.
  $EB8B,$04 Draw the picture of the beaten player using #R$C944.
  $EB8F,$05 Write #N$04 to *#R$FF21.
  $EB94,$03 Fetch the parts that can be found from *#R$FF1A.
  $EB97,$02,b$01 Put back the ones that were there at the start of the game.
  $EB99,$03 Write them back.
  $EB9C,$02 Jump to #R$EBF9.
N $EB9E The opponent has been beaten.
@ $EB9E label=Update_Fight_Won
  $EB9E,$05 Draw the picture of the player winning using #R$C944.
  $EBA3,$05 Fetch the money, and a random number.
  $EBA8,$02,b$01 Keep it below #N$80.
  $EBAA,$07 Add it to the money.
  $EBB1,$06 Point #REGix at #R$D1B1, and set a counter for the #N$0C items.
  $EBB7,$03 Set the length of an item record in #REGde.
  $EBBA,$04 Fetch the opponent's character number into #REGc.
  $EBBE,$01 Clear #REGh, which collects one bit for each item.
@ $EBBF label=Update_Fight_WinItems
  $EBBF,$07 Jump to #R$EBCD if the opponent doesn't have this item, with the
. carry flag set.
  $EBC6,$07 Give it back to the player, and reset the carry flag.
@ $EBCD label=Update_Fight_WinNext
  $EBCD,$04 Add the carry flag to #REGh, and move on to the next item.
  $EBD1,$02 Jump to #R$EBBF until every item has been tested.
N $EBD3 The parts that were won back can't be found any more.
  $EBD3,$02 Line up the bits with the parts in *#R$FF1A.
  $EBD5,$07 Clear the bits for the parts that were won back, and write them to
. *#R$FF1A.
N $EBDC Move the opponent to another room.
  $EBDC,$0E Remove the character from the record of the current room, using
. #R$CE62.
  $EBEA,$06 Put them somewhere else using #R$CE3A.
  $EBF0,$03 Call #R$CC4C.
  $EBF3,$06 Play sound effect #N$25 using #R$ED11.
N $EBF9 Tidy up after a fight.
@ $EBF9 label=Update_Fight_End
  $EBF9,$03 Call #R$C9BC.
  $EBFC,$0C Turn the player to the front, with the action set to #N$09 and the
. frame to #N$04.
  $EC08,$04 Make the column an even number.
  $EC0C,$06 Call #R$CA6E and #R$CB96.
  $EC12,$05 Clear the "fight in progress" flag (bit 7 of *#R$FF18).
  $EC17,$03 Clear the "fighters are touching" flag (bit 1 of *#R$FF19).
  $EC1A,$03 Call #R$CEE1.
  $EC1D,$05 Wait for #N$0A interrupts using #R$D846.
N $EC22 The player has been beaten for the second time.
@ $EC22 label=Update_Fight_GameOver
  $EC22,$06 Play sound effect #N$24 using #R$ED11.
  $EC28,$03 Call #R$C9BC.
  $EC2B,$0C Turn the player to the front, with the action set to #N$09 and the
. frame to #N$04.
  $EC37,$03 Call #R$CA6E.
  $EC3A,$05 Write #N$04 to *#R$FF21, and continue on to #R$EC3F.

c $EC3F End Game
@ $EC3F label=End_Game
D $EC3F Shows the ending, whether the player has won or lost.
  $EC3F,$08 Write #N$FF to *#R$D1B1(#N$D1B9) and *#R$FF25 to hide the watch
. and stop the clock.
  $EC47,$06 Wait for #N$20 interrupts using #R$D846.
  $EC4D,$03 Call #R$ECE0.
  $EC50,$06 Jump to #R$EC8A if the player has lost.
N $EC56 The player has won.
  $EC56,$05 Draw the picture of the player on the telephone using #R$C944.
  $EC5B,$05 Draw the girlfriend's portrait using #R$C94C.
  $EC60,$02 Start from room #N($0C), and work down.
@ $EC62 label=End_Game_RoomLoop
  $EC62,$01 Stash the counter on the stack.
  $EC63,$06 Jump to #R$EC99 if the player has lost.
  $EC69,$05 Unpack the backdrop for this room using #R$C8D5.
  $EC6E,$0C Draw it using #R$C9D0.
  $EC7A,$05 Wait for #N$14 interrupts using #R$D846.
  $EC7F,$03 Call #R$ECBA.
  $EC82,$03 Restore the counter from the stack, and jump to #R$EC62 until
. every room has been shown.
  $EC85,$05 Start again from room #N($0C), and jump to #R$EC62.
N $EC8A The player has lost.
@ $EC8A label=End_Game_Lost
  $EC8A,$04 Draw the picture of the beaten player using #R$C944.
  $EC8E,$09 Call #R$CB96, #R$C9BC and #R$D738.
  $EC97,$02 Start with the first colour.
@ $EC99 label=End_Game_ColourLoop
  $EC99,$06 Use the same number for the paper and the ink, keeping it on the
. stack.
  $EC9F,$02,b$01 Flip the paper and turn on the bright bit.
  $ECA1,$09 Colour the backdrop using #R$CFBE.
  $ECAA,$02 Wait for two interrupts.
  $ECAC,$01 Restore the number from the stack.
  $ECAD,$02 Move on to the next colour.
  $ECAF,$02,b$01 Keep it between #N$00 and #N$07.
  $ECB1,$06 Call #R$ECBA, keeping the number on the stack.
  $ECB7,$03 Jump to #R$EC99.

c $ECBA Test Restart
@ $ECBA label=Test_Restart
D $ECBA Starts a new game if fire is pressed on its own.
  $ECBA,$03 Call #R$D0D0.
  $ECBD,$05 Return if fire isn't pressed.
  $ECC2,$05 Return if a direction is pressed.
  $ECC7,$03 Jump to #R$C800.

c $ECCA Stop Music
@ $ECCA label=Stop_Music
D $ECCA Silences both music channels, and starts the clock.
  $ECCA,$01 Disable interrupts.
  $ECCB,$09 Point both channels at the silent tune (#R$EEF5).
  $ECD4,$04 Write #N$00 to *#R$FF25 to start the clock.
@ $ECD8 label=Reset_ChannelTimers
  $ECD8,$06 Write #N$00 to *#R$FF32 and *#R$FF3C, so that both channels start
. at once.
  $ECDE,$01 Enable interrupts.
  $ECDF,$01 Return.

c $ECE0 Play Title Music
@ $ECE0 label=Play_TitleMusic
D $ECE0 Starts the music for the menu and the ending.
N $ECE0 #HTML(#AUDIO0(title-music.wav)(#INCLUDE(TitleMusic)))
  $ECE0,$01 Disable interrupts.
  $ECE1,$06 Point the first channel at #R$F016.
  $ECE7,$06 Point the second channel at #R$F06D.
  $ECED,$03 Jump to #R$ECD8.

c $ECF0 Play Room Tune
@ $ECF0 label=Play_RoomTune
D $ECF0 Starts the tune for the current room.
  $ECF0,$05 Return if only the sound effects are wanted.
  $ECF5,$04 Fetch the backdrop number, less one.
  $ECF9,$02,b$01 Keep only bits 0-3.
  $ECFB,$0C Fetch the address of the tune from #R$F0B7.
  $ED07,$01 Set #REGa to #N$00 for the channel timers.
  $ED08,$01 Disable interrupts.
  $ED09,$08 Point both channels at the tune, and jump to #R$ECD8.

c $ED11 Play Sound Effect
@ $ED11 label=Play_SoundEffect
D $ED11 Plays a sound effect. The callers also set #REGb, but it isn't used.
R $ED11 C Sound effect (#N$1F-#N$29)
  $ED11,$06 Return if there's no such sound effect.
  $ED17,$0C Fetch the address of the routine from #R$F0C9.
  $ED23,$01 Jump to it.

c $ED24 Sound Effect: Telephone
@ $ED24 label=SoundEffect_Telephone
D $ED24 Sound effect #N($1F), used by the telephone.
N $ED24 #HTML(#AUDIO0(telephone.wav)(#INCLUDE(Telephone)))
  $ED24,$03 Point #REGhl at #R$EEFA.
@ $ED27 label=Set_ChannelOne
  $ED27,$09 Point the first channel at the notes, and reset its timer.
  $ED30,$01 Return.

c $ED31 Sound Effect: Silence
@ $ED31 label=SoundEffect_Silence
D $ED31 Sound effects #N($21), #N$27 and #N($28), which aren't used.
  $ED31,$05 Point #REGhl at #R$EEF5, and jump to #R$ED27.

c $ED36 Sound Effect: Highlight
@ $ED36 label=SoundEffect_Highlight
D $ED36 Sound effect #N($26), used for moving between the icons.
N $ED36 #HTML(#AUDIO0(highlight.wav)(#INCLUDE(Highlight)))
  $ED36,$03 Call #R$ECCA.
  $ED39,$05 Point #REGhl at #R$EF08, and jump to #R$ED27.

c $ED3E Sound Effect: Escape
@ $ED3E label=SoundEffect_Escape
D $ED3E Sound effect #N($20), used for running away.
N $ED3E #HTML(#AUDIO0(escape.wav)(#INCLUDE(Escape)))
  $ED3E,$03 Call #R$ECCA.
  $ED41,$05 Point #REGhl at #R$EF2E, and jump to #R$ED27.

c $ED46 Sound Effect: Start Fight
@ $ED46 label=SoundEffect_StartFight
D $ED46 Sound effect #N($29), used at the start of a fight.
N $ED46 #HTML(#AUDIO0(start-fight.wav)(#INCLUDE(StartFight)))
  $ED46,$03 Call #R$ECCA.
  $ED49,$05 Point #REGhl at #R$EF17, and jump to #R$ED27.

c $ED4E Sound Effect: Beaten
@ $ED4E label=SoundEffect_Beaten
D $ED4E Sound effect #N($24), used when the player has been beaten.
N $ED4E #HTML(#AUDIO0(beaten.wav)(#INCLUDE(Beaten)))
  $ED4E,$05 Point #REGhl at #R$EF10, and jump to #R$ED27.

c $ED53 Sound Effect: Attack
@ $ED53 label=SoundEffect_Attack
D $ED53 Sound effect #N($22), used when the player attacks.
N $ED53 #HTML(#AUDIO0(attack.wav)(#INCLUDE(Attack)))
  $ED53,$09 Set the length, the mask and the starting values, and jump to
. #R$ED63.

c $ED5C Sound Effect: Blow
@ $ED5C label=SoundEffect_Blow
D $ED5C Sound effect #N($23), used when the opponent lands a blow.
N $ED5C #HTML(#AUDIO0(blow.wav)(#INCLUDE(Blow)))
  $ED5C,$07 Set the length, the mask and the starting values.
@ $ED63 label=SoundEffect_PlayNoise
  $ED63,$03 Call #R$ED9D.
@ $ED66 label=Match_Channels
  $ED66,$0B Copy the second channel over the first, to keep them together.
  $ED71,$01 Return.

c $ED72 Sound Effect: Item
@ $ED72 label=SoundEffect_Item
D $ED72 Sound effect #N($25), used when the player gets something.
N $ED72 #HTML(#AUDIO0(item.wav)(#INCLUDE(Item)))
  $ED72,$02 Fetch a random number.
  $ED74,$02,b$01 Make sure it's a large one.
  $ED76,$07 Set the starting values.
  $ED7D,$05 Call #R$ED82, then jump to #R$ED66.

c $ED82 Play Falling Noise
@ $ED82 label=Play_FallingNoise
D $ED82 Makes a burst of noise that slows down.
R $ED82 D Random number
R $ED82 E Length
R $ED82 H Change in the delay
R $ED82 L Delay
  $ED82,$01 Fetch the random number.
  $ED83,$02,b$01 Keep only bits 2 and 7.
  $ED85,$04 Set the carry flag if only one of them is set.
@ $ED89 label=Play_FallingNoise_Next
  $ED89,$04 Move it into the random number, and set every bit if the top bit
. came out set.
  $ED8D,$02,b$01 Keep only the speaker bits.
  $ED8F,$02,b$01 Keep the border red.
  $ED91,$02 Set the speaker.
  $ED93,$01 Set the delay.
@ $ED94 label=Play_FallingNoise_Delay
  $ED94,$02 Wait for the delay.
  $ED96,$03 Increase the delay.
  $ED99,$03 Jump to #R$ED82 until the sound is finished.
  $ED9C,$01 Return.

c $ED9D Play Harsh Noise
@ $ED9D label=Play_HarshNoise
D $ED9D Makes a burst of rough noise.
R $ED9D D Length
R $ED9D E Mask for the delay
R $ED9D H Delay
R $ED9D L Change in the delay
  $ED9D,$04 Turn the speaker off.
  $EDA1,$03 Change the delay.
  $EDA4,$03 Apply the mask, and then rotate it.
  $EDA7,$02,b$01 Make sure the delay isn't zero.
  $EDA9,$01 Set the delay.
@ $EDAA label=Play_HarshNoise_FirstDelay
  $EDAA,$02 Wait for the delay.
  $EDAC,$01 Set the same delay again.
  $EDAD,$02 Keep the border red.
  $EDAF,$02,b$01 Turn the speaker on.
  $EDB1,$02 Set the speaker.
@ $EDB3 label=Play_HarshNoise_SecondDelay
  $EDB3,$02 Wait for the delay.
  $EDB5,$03 Jump to #R$ED9D until the sound is finished.
  $EDB8,$01 Return.

c $EDB9 Play Drinking Note
@ $EDB9 label=Play_DrinkingNote
D $EDB9 Plays a note that depends on the player's energy.
R $EDB9 A Energy
  $EDB9,$05 Call #R$ECCA, keeping the energy on the stack.
  $EDBE,$05 Work out the delay, which is shorter when there's more energy.
  $EDC3,$02 Set the length of the note.
@ $EDC5 label=Play_DrinkingNote_Loop
  $EDC5,$04 Turn the speaker off.
  $EDC9,$01 Set the delay.
@ $EDCA label=Play_DrinkingNote_FirstDelay
  $EDCA,$02 Wait for the delay.
  $EDCC,$04 Turn the speaker on.
  $EDD0,$01 Set the delay.
@ $EDD1 label=Play_DrinkingNote_SecondDelay
  $EDD1,$02 Wait for the delay.
  $EDD3,$03 Jump to #R$EDC5 until the note is finished.
  $EDD6,$01 Return.

c $EDD7 Play Music Channel
@ $EDD7 label=Play_MusicChannel
D $EDD7 Carries on with a note, or starts the next one.
R $EDD7 IX Address of the channel (#R$FF2C or #R$FF36)
  $EDD7,$07 Jump to #R$EE86 if a note is already playing.
  $EDDE,$06 Start the timer with the current note length.
  $EDE4,$06 Fetch the address of the next note.
@ $EDEA label=Play_MusicChannel_Read
  $EDEA,$08 Fetch the next byte, and move the address past it.
  $EDF2,$05 Jump to #R$789E(#N$7903) if it's #N$41. That's in the middle of a
. backdrop, but none of the tunes contain this byte.
  $EDF7,$05 Jump to #R$EE3F if this is a note.
  $EDFC,$05 Jump to #R$EE27 if this is a rest.
  $EE01,$02 Jump to #R$EE0A unless this is a jump to another part of the tune.
  $EE03,$07 Fetch the new address, and jump to #R$EDEA.
@ $EE0A label=Play_MusicChannel_TestEnd
  $EE0A,$04 Jump to #R$EE19 if this is the end of the tune.
  $EE0E,$02,b$01 The only thing left is a note length, so keep it.
  $EE10,$09 Write it to the channel, and jump to #R$EDEA.
N $EE19 The end of a sound effect, so go back to the music.
@ $EE19 label=Play_MusicChannel_End
  $EE19,$0B Copy the second channel over the first.
  $EE24,$03 Jump to #R$EDD7.

c $EE27 Play Rest
@ $EE27 label=Play_Rest
D $EE27 Starts a rest, which is the current note length doubled up to three
. times.
R $EE27 A Rest (#N$3C-#N$3F)
R $EE27 IX Address of the channel
  $EE27,$02 Subtract the first rest.
  $EE29,$02,b$01 Keep only the number of times to double it.
  $EE2B,$06 Jump to #R$EE34 if there's no need to double the note length.
@ $EE31 label=Play_Rest_Loop
  $EE31,$03 Double the note length that many times.
@ $EE34 label=Play_Rest_Start
  $EE34,$08 Set the timer, and mark the channel as resting.
  $EE3C,$03 Jump to #R$EEBA.

c $EE3F Start Note
@ $EE3F label=Start_Note
D $EE3F Looks up a note, and works out how to play it.
R $EE3F A Note (#N$00-#N$3B)
R $EE3F IX Address of the channel
  $EE3F,$03 Write the note to the channel.
  $EE42,$0F Fetch the pitch and the number of pulses from #R$F0DF.
  $EE51,$03 Write the number of pulses to the channel.
N $EE54 The pitch is split up. Most of it is a count for a slow loop, and the
. rest chooses a place in the delays at #R$EED0.
  $EE54,$03 Fetch the pitch.
  $EE57,$02,b$01 Keep only the top three bits of the low byte.
  $EE59,$0A Divide the pitch by #N($20), for the slow loop.
  $EE63,$06 Write it to the channel.
  $EE69,$02 Fetch the low byte, and flip it.
  $EE6B,$02,b$01 Keep only bits 2-4.
  $EE6D,$03 Divide by four, for the number of instructions to skip.
  $EE70,$01 Fetch the low byte again.
  $EE71,$02,b$01 Keep only bits 0-1.
  $EE73,$0D Use them to choose one of the four delays, which are nine bytes
. apart.
  $EE80,$06 Write the address of the delay to the channel, and continue on to
. #R$EE86.

c $EE86 Play Note
@ $EE86 label=Play_Note
D $EE86 Plays part of a note.
R $EE86 IX Address of the channel
  $EE86,$03 Count down the timer.
  $EE89,$08 Jump to #R$EEBA if the channel is resting.
  $EE91,$0F Fetch the slow loop count, the number of pulses and the delay from
. the channel.
  $EEA0,$03 Point #REGix at the delay (using the stack).
  $EEA3,$01 Put the slow loop count in #REGhl.
  $EEA4,$02 Start with the speaker off.
@ $EEA6 label=Play_Note_Loop
  $EEA6,$02 Set the speaker.
  $EEA8,$03 Call #R$EEC4.
  $EEAB,$02,b$01 Turn the speaker on.
  $EEAD,$03 These instructions only use up time, as the carry flag is never
. set.
  $EEB0,$02 Set the speaker.
  $EEB2,$03 Call #R$EEC4.
  $EEB5,$02,b$01 Turn the speaker off.
  $EEB7,$02 Jump to #R$EEA6 until every pulse has been played.
  $EEB9,$01 Return.

c $EEBA Wait For Rest
@ $EEBA label=Wait_ForRest
D $EEBA Uses up the time that would be spent on a note.
  $EEBA,$03 Set the length of the delay.
@ $EEBD label=Wait_ForRest_Loop
  $EEBD,$06 Count down, and jump to #R$EEBD until it reaches zero.
  $EEC3,$01 Return.

c $EEC4 Wait For Pulse
@ $EEC4 label=Wait_ForPulse
D $EEC4 Waits for half of a sound wave.
R $EEC4 HL Slow loop count
R $EEC4 IX Address of the delay
  $EEC4,$02 Copy the count.
@ $EEC6 label=Wait_ForPulse_Loop
  $EEC6,$08 Count down, and jump to #R$EEC6 until it goes below zero.
  $EECE,$02 Jump to the delay.

c $EED0 Short Delays
@ $EED0 label=Short_Delays
D $EED0 Four delays, each a slightly different length. The more of the first
. seven instructions that are skipped, the shorter the delay.
  $EED0,$07 Wait for up to seven instructions.
  $EED7,$01 Use up a little more time.
  $EED8,$01 Return.
@ $EED9 label=Short_Delays_Second
  $EED9,$07 Wait for up to seven instructions.
  $EEE0,$01 Return if zero, which takes a different amount of time.
  $EEE1,$01 Return.
@ $EEE2 label=Short_Delays_Third
  $EEE2,$07 Wait for up to seven instructions.
  $EEE9,$01 Use up a little more time.
  $EEEA,$01 Return.
@ $EEEB label=Short_Delays_Fourth
  $EEEB,$07 Wait for up to seven instructions.
  $EEF2,$02 Use up a little more time.
  $EEF4,$01 Return.

b $EEF5 Music Data
@ $EEF5 label=Music_Data
D $EEF5 Notes are below #N$3C. #N$40 is followed by the address to continue
. from, values above #N$80 set the note length, and #N$FF ends the tune.
  $EEF5,$03
W $EEF8,$02
  $EEFA,$0E
  $EF08,$08
  $EF10,$07
  $EF17,$17
  $EF2E,$13
N $EF41 The tune for backdrop #N($08).
N $EF41 #HTML(#AUDIO0(backdrop-eight-tune.wav)(#INCLUDE(TuneEight)))
  $EF41,$1A
W $EF5B,$02
N $EF5D The tune for backdrop #N($05).
N $EF5D #HTML(#AUDIO0(backdrop-five-tune.wav)(#INCLUDE(TuneFive)))
  $EF5D,$16
W $EF73,$02
N $EF75 The tune for backdrop #N($07).
N $EF75 #HTML(#AUDIO0(backdrop-seven-tune.wav)(#INCLUDE(TuneSeven)))
  $EF75,$1B
W $EF90,$02
N $EF92 The tune for backdrop #N($01).
N $EF92 #HTML(#AUDIO0(backdrop-one-tune.wav)(#INCLUDE(TuneOne)))
  $EF92,$0F
W $EFA1,$02
N $EFA3 The tune for backdrop #N($06).
N $EFA3 #HTML(#AUDIO0(backdrop-six-tune.wav)(#INCLUDE(TuneSix)))
  $EFA3,$0C
W $EFAF,$02
N $EFB1 The tune for backdrop #N($03).
N $EFB1 #HTML(#AUDIO0(backdrop-three-tune.wav)(#INCLUDE(TuneThree)))
  $EFB1,$15
W $EFC6,$02
N $EFC8 The tune for backdrop #N($02).
N $EFC8 #HTML(#AUDIO0(backdrop-two-tune.wav)(#INCLUDE(TuneTwo)))
  $EFC8,$1D
W $EFE5,$02
N $EFE7 The tune for backdrop #N($04).
N $EFE7 #HTML(#AUDIO0(backdrop-four-tune.wav)(#INCLUDE(TuneFour)))
  $EFE7,$15
W $EFFC,$02
N $EFFE The tune for backdrop #N($09).
N $EFFE #HTML(#AUDIO0(backdrop-nine-tune.wav)(#INCLUDE(TuneNine)))
  $EFFE,$16
W $F014,$02
  $F016,$55
W $F06B,$02
  $F06D,$48
W $F0B5,$02
N $F0B7 The tune for each backdrop.
@ $F0B7 label=Table_Tunes
W $F0B7,$12,$02
N $F0C9 The routine for each sound effect, used by #R$ED11.
@ $F0C9 label=Table_SoundEffects
W $F0C9,$16,$02
N $F0DF Sixty notes: the pitch, then the duration.
@ $F0DF label=Table_Notes
W $F0DF,$02
  $F0E1,$01
W $F0E2,$02
  $F0E4,$01
W $F0E5,$02
  $F0E7,$01
W $F0E8,$02
  $F0EA,$01
W $F0EB,$02
  $F0ED,$01
W $F0EE,$02
  $F0F0,$01
W $F0F1,$02
  $F0F3,$01
W $F0F4,$02
  $F0F6,$01
W $F0F7,$02
  $F0F9,$01
W $F0FA,$02
  $F0FC,$01
W $F0FD,$02
  $F0FF,$01
W $F100,$02
  $F102,$01
W $F103,$02
  $F105,$01
W $F106,$02
  $F108,$01
W $F109,$02
  $F10B,$01
W $F10C,$02
  $F10E,$01
W $F10F,$02
  $F111,$01
W $F112,$02
  $F114,$01
W $F115,$02
  $F117,$01
W $F118,$02
  $F11A,$01
W $F11B,$02
  $F11D,$01
W $F11E,$02
  $F120,$01
W $F121,$02
  $F123,$01
W $F124,$02
  $F126,$01
W $F127,$02
  $F129,$01
W $F12A,$02
  $F12C,$01
W $F12D,$02
  $F12F,$01
W $F130,$02
  $F132,$01
W $F133,$02
  $F135,$01
W $F136,$02
  $F138,$01
W $F139,$02
  $F13B,$01
W $F13C,$02
  $F13E,$01
W $F13F,$02
  $F141,$01
W $F142,$02
  $F144,$01
W $F145,$02
  $F147,$01
W $F148,$02
  $F14A,$01
W $F14B,$02
  $F14D,$01
W $F14E,$02
  $F150,$01
W $F151,$02
  $F153,$01
W $F154,$02
  $F156,$01
W $F157,$02
  $F159,$01
W $F15A,$02
  $F15C,$01
W $F15D,$02
  $F15F,$01
W $F160,$02
  $F162,$01
W $F163,$02
  $F165,$01
W $F166,$02
  $F168,$01
W $F169,$02
  $F16B,$01
W $F16C,$02
  $F16E,$01
W $F16F,$02
  $F171,$01
W $F172,$02
  $F174,$01
W $F175,$02
  $F177,$01
W $F178,$02
  $F17A,$01
W $F17B,$02
  $F17D,$01
W $F17E,$02
  $F180,$01
W $F181,$02
  $F183,$01
W $F184,$02
  $F186,$01
W $F187,$02
  $F189,$01
W $F18A,$02
  $F18C,$01
W $F18D,$02
  $F18F,$01
W $F190,$02
  $F192,$01
N $F193 Unused.
S $F193,$6D

s $F200 Work Buffers
@ $F200 label=Buffer_Backdrop
D $F200 The unpacked backdrop.
  $F200,$0580
N $F780 Unpacked item and panel pictures.
@ $F780 label=Buffer_Picture
  $F780,$03C0
N $FB40 The strip of the backdrop that the fighters are drawn on.
@ $FB40 label=Buffer_Fighters
  $FB40,$02BD
N $FDFD Holds a jump to #R$CF7D while the game is running.
@ $FDFD label=Interrupt_Jump
  $FDFD,$03
N $FE00 The interrupt vector table, which also takes in the byte at #R$FF00.
@ $FE00 label=Interrupt_VectorTable
  $FE00,$0100

g $FF00 Game Variables
@ $FF00 label=Game_Variables
D $FF00 The last byte of the interrupt vector table.
  $FF00,$01
N $FF01 The record for the current room, copied from #R$D226. This is the room
. in each direction: up, right, down and left.
@ $FF01 label=CurrentRoom_Exits
  $FF01,$04
N $FF05 Two bits for each direction, for where the player arrives.
@ $FF05 label=CurrentRoom_ArrivalPositions
  $FF05,$01
N $FF06 The row that the fighters are drawn on.
@ $FF06 label=CurrentRoom_FighterRow
  $FF06,$01
N $FF07 Non-zero if there's somebody here.
@ $FF07 label=CurrentRoom_OccupiedFlag
  $FF07,$01
N $FF08 The character who is here.
@ $FF08 label=CurrentRoom_Character
  $FF08,$01
N $FF09 The columns that the player can walk between.
@ $FF09 label=CurrentRoom_WalkingLimits
  $FF09,$02
N $FF0B The columns that the door is between.
@ $FF0B label=CurrentRoom_DoorColumns
  $FF0B,$02
N $FF0D The routine for the door.
@ $FF0D label=CurrentRoom_DoorRoutine
W $FF0D,$02
N $FF0F The backdrop number, which also chooses the tune.
@ $FF0F label=CurrentRoom_Backdrop
  $FF0F,$01
N $FF10 The current room number.
@ $FF10 label=CurrentRoom
  $FF10,$01
N $FF11 The selected icon: #N$00 for talk, #N$01 for run away, or #N$02 for
. fight.
@ $FF11 label=SelectedAction
  $FF11,$01
N $FF12 The address of the record for the current room.
@ $FF12 label=CurrentRoom_Record
W $FF12,$02
N $FF14 The last address to write to when unpacking a picture.
@ $FF14 label=Unpack_LastAddress
W $FF14,$02
N $FF16 What the player has done so far.
. #TABLE(default,centre,left)
. { =h Bit | =h Meaning }
. { 0 | Offered a wheel by the mechanic }
. { 1 | Paid five pounds for information }
. { 2 | Upset the punk girl }
. { 3 | The punk girl is at home }
. { 4 | Told to ask the hippie about Germaine }
. { 5 | Knows where Germaine lives }
. { 6 | Germaine has a ticket to sell }
. { 7 | Knows where to buy tickets }
. TABLE#
@ $FF16 label=StoryFlags
  $FF16,$01
N $FF17 Bit 7 is set once the player has been beaten in a fight.
@ $FF17 label=BeatenFlag
  $FF17,$01
N $FF18 The state of a conversation or a fight.
. #TABLE(default,centre,left)
. { =h Bit | =h Meaning }
. { 1 | The character has lost their temper }
. { 4 | The conversation is indoors }
. { 5 | A question has been asked }
. { 7 | A fight is in progress }
. TABLE#
@ $FF18 label=ConversationFlags
  $FF18,$01
N $FF19 Events in the current room, and two doors.
. #TABLE(default,centre,left)
. { =h Bit | =h Meaning }
. { 0 | The player is leaving the room }
. { 1 | The fighters are touching }
. { 2 | The garage is unlocked }
. { 3 | Been to the record shop too early }
. TABLE#
@ $FF19 label=EventFlags
  $FF19,$01
N $FF1A The parts of the bike that can still be found.
. #TABLE(default,centre,left)
. { =h Bit | =h Meaning }
. { 0 | Item #N($05), sold by the mechanic }
. { 1 | Item #N$06 in room #N$0C }
. { 2 | Item #N$07 in room #N$01 }
. { 3 | Item #N$08 in room #N$00 }
. { 4 | Item #N$09 in room #N$07 }
. { 5 | Item #N$0A in room #N$0D }
. { 6 | Item #N$0B in room #N$03 }
. { 7 | The bike is complete }
. TABLE#
@ $FF1A label=PartsToFind
  $FF1A,$01
N $FF1B Not used.
  $FF1B,$01
N $FF1C Written by #R$DD49, but never read.
@ $FF1C label=TelephonePicture
  $FF1C,$01
N $FF1D The address of the record for the current question.
@ $FF1D label=CurrentQuestion
W $FF1D,$02
N $FF1F The number of the current question.
@ $FF1F label=QuestionNumber
  $FF1F,$01
N $FF20 Non-zero if time has run out.
@ $FF20 label=TimeUpFlag
  $FF20,$01
N $FF21 The player's energy.
@ $FF21 label=PlayerEnergy
  $FF21,$01
N $FF22 The opponent's energy.
@ $FF22 label=OpponentEnergy
  $FF22,$01
N $FF23 Non-zero if the game has been won.
@ $FF23 label=GameWonFlag
  $FF23,$01
N $FF24 Keeps the character in the street while the player is indoors.
@ $FF24 label=SavedCharacter
  $FF24,$01
N $FF25 Non-zero if the clock is stopped.
@ $FF25 label=ClockStoppedFlag
  $FF25,$01
N $FF26 Non-zero if the music is turned off.
@ $FF26 label=SoundEffectsOnlyFlag
  $FF26,$01
N $FF27 The control method: #N$00 for the keyboard, #N$01 for Kempston, #N$02
. for Interface II, or #N$03 for the cursor keys.
@ $FF27 label=ControlMethod
  $FF27,$01
N $FF28 The direction being pressed: #N$00 for up, #N$01 for right, #N$02 for
. down, #N$03 for left, or #N$FF for none.
@ $FF28 label=Direction
  $FF28,$01
N $FF29 Non-zero if fire is being pressed.
@ $FF29 label=FireButton
  $FF29,$01
N $FF2A The controls, as stored by #R$D00F.
@ $FF2A label=Controls
  $FF2A,$01
N $FF2B The offset of the music channel being played: #N$00 or #N$0A.
@ $FF2B label=ChannelOffset
  $FF2B,$01
N $FF2C The first music channel, also used for sound effects. This is the
. address of the next note.
@ $FF2C label=ChannelOne
W $FF2C,$02
  $FF2E,$02 The slow loop count.
W $FF30,$02 The address of the delay.
N $FF32 Counts down to the next note.
@ $FF32 label=ChannelOne_Timer
  $FF32,$01
  $FF33,$01 The note.
  $FF34,$01 The number of pulses.
  $FF35,$01 The current note length.
N $FF36 The second music channel, in the same layout.
@ $FF36 label=ChannelTwo
W $FF36,$02
  $FF38,$02 The slow loop count.
W $FF3A,$02 The address of the delay.
N $FF3C Counts down to the next note.
@ $FF3C label=ChannelTwo_Timer
  $FF3C,$01
  $FF3D,$01 The note.
  $FF3E,$01 The number of pulses.
  $FF3F,$01 The current note length.
N $FF40 Not used by the game.
  $FF40,$C0,$10
