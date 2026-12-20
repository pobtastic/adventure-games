; Copyright Infogrames 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @start
> $4000 @org=$4000
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#IF({asm})(#DEF(#INHERITANCE(part,addr) The Inheritance: Panic in Las Vegas: Part $part))

b $4000 Game Start Block
@ $4000 label=Game_Start_Block
D $4000 The last block on the tape, which #R$5B00 copies to #R$5C00.
N $4000 The loader has cleared the screen by now. The title pictures are drawn
. earlier, by #R$B000@loader(Show_Title_Pictures).
  $4000,$0100,$10

s $4100 Cleared Screen
  $4100,$1700 Pixels.
  $5800,$0300 Attributes.

c $5B00 Load Game
@ $5B00 label=Load_Game
D $5B00 Loads the last two blocks from the tape, then starts the game.
E $5B00 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$5B00 }
. { #INHERITANCE3,$5B00 }
. LIST#
N $5B00 Load the main block.
  $5B00,$07 Point #REGix at #R$5CD5(#N$5D00) and set the length to #N$A280
. bytes.
  $5B07,$03 Move the stack to #R$FFF0.
  $5B0A,$05 Call #SKOOLKID$0556(LD_BYTES).
N $5B0F Clear the screen.
  $5B0F,$0D Write #N$00 to every byte from #N$4000 (screen buffer) to #N$5AFF
. (attribute buffer).
N $5B1C Load the game start block.
  $5B1C,$07 Point #REGix at #N$4000 (screen buffer) and set the length to
. #N$0100 bytes.
  $5B23,$05 Call #SKOOLKID$0556(LD_BYTES).
N $5B28 Move the game start block into place.
  $5B28,$0B Copy #N$0100 bytes from #N$4000 (screen buffer) to #R$5C00.
  $5B33,$01 Disable interrupts.
  $5B34,$03 Jump to #R$5C00.

i $5B37

c $5C00 Jump To Game Start
@ $5C00 label=Jump_To_Game_Start
D $5C00 Copied here from #N$4000 (screen buffer) by the tape loader.
E $5C00 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$5C00 }
. { #INHERITANCE3,$5C00 }
. LIST#
  $5C00,$03 Jump to #R$5E45.

g $5C03 Exit Type
@ $5C03 label=Exit_Type
D $5C03 What happens when the player uses the exit which was found last.
. #TABLE(default,centre)
. { =h Type | =h Meaning }
. { #N$00 | Nothing else }
. { #N$01 | Only moves the print position }
. { #N$02 | Goes down the stairs }
. { #N$03 | Goes up the stairs }
. { #N$04 | Only there on the top floor }
. { #N$05 | A door with nobody in }
. { #N$06 | A door with a table inside }
. { #N$07 | A door with somebody at home }
. TABLE#
  $5C03,$01

u $5C04
  $5C04,$01

g $5C05 Slot Position
@ $5C05 label=Slot_Position
D $5C05 Where to draw the chosen slot of the duffel bag.
  $5C05,$01 Row.
  $5C06,$01 Column.

g $5C07 Character Animation Address
@ $5C07 label=Character_Animation_Address
D $5C07 The address of the three smaller pictures of the character who is
. talking.
W $5C07,$02

g $5C09 Offered Slot Address
@ $5C09 label=Offered_Slot_Address
D $5C09 The address of the slot whose item is being given to a character.
W $5C09,$02

g $5C0B Amount
@ $5C0B label=Amount
D $5C0B An amount of money to add, in binary coded decimal.
  $5C0B,$02

g $5C0D Typed Floor Number
@ $5C0D label=Typed_Floor_Number
D $5C0D The two digits typed on the panel in the lift, in binary coded
. decimal.
  $5C0D,$01

g $5C0E Lift Light State
@ $5C0E label=Lift_Light_State
D $5C0E Bit 0 flips each time that the light on the lift panel changes.
  $5C0E,$01

g $5C0F Price
@ $5C0F label=Price
D $5C0F An amount to compare with the money, in binary coded decimal.
  $5C0F,$02

g $5C11 Money
@ $5C11 label=Money
D $5C11 The amount of money which the player has, in binary coded decimal.
  $5C11,$02

g $5C13 Print Position
@ $5C13 label=Print_Position
D $5C13 Where the next character is printed.
  $5C13,$01 Column.
  $5C14,$01 Row.

g $5C15 Pointer Edge
@ $5C15 label=Pointer_Edge
D $5C15 Which edge of the window the pointer has gone over.
. #TABLE(default,centre)
. { =h Value | =h Meaning }
. { #N$00 | Neither edge }
. { #N$02 | The right-hand edge }
. { #N$04 | The left-hand edge }
. TABLE#
  $5C15,$02

g $5C17 Floor
@ $5C17 label=Floor
D $5C17 The floor which the player is on.
W $5C17,$02

g $5C19 Floor Characters
@ $5C19 label=Floor_Characters
D $5C19 The character who is waiting on each floor, or #N$FF if there is
. nobody.
  $5C19,$08
  $5C21,$08
  $5C29,$02

u $5C2B
  $5C2B,$01

g $5C2C Character Floor
@ $5C2C label=Character_Floor
D $5C2C The number of the floor which the character is on.
W $5C2C,$02

g $5C2E Window Edges
@ $5C2E label=Window_Edges
D $5C2E The edges of the current window, copied from #R$5CA9.
  $5C2E,$01 Top.
  $5C2F,$01 Left.
  $5C30,$01 Bottom.
  $5C31,$01 Right.

g $5C32 Meeting Flags
@ $5C32 label=Meeting_Flags
D $5C32 Keeps track of a meeting with a character, and of what the player has
. done.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The character does not wait before they arrive }
. { #N$01 | The time allowed for this stage is up }
. { #N$02 | A character has turned up, and the second message is not due yet }
. { #N$03 | The meeting has started }
. { #N$04 | The player has upset somebody }
. { #N$05 | The player is being taken to the airport }
. { #N$06 | The duffel bag is open }
. { #N$07 | The pause after the first message has started }
. TABLE#
  $5C32,$01,b$01

g $5C33 Player Flags
@ $5C33 label=Player_Flags
D $5C33 Keeps track of the player, and of what they are holding.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The hidden money has been uncovered }
. { #N$01 | The player has been arrested }
. { #N$02 | Somebody is after the player, so the lift ignores their choice }
. { #N$03 | The duffel bag has been taken }
. { #N$04 | A character is with the player }
. { #N$05 | Somebody is after the player, so they cannot use the stairs }
. { #N$06 | The player is holding an item }
. { #N$07 | Somebody has stopped the lift }
. TABLE#
  $5C33,$01,b$01

g $5C34 Progress Flags
@ $5C34 label=Progress_Flags
D $5C34 Keeps track of the hidden money, the telephone and the taxi.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The hidden money has been taken }
. { #N$01 | A coin has been put in the telephone }
. { #N$02 | The taxi has been called }
. { #N$03 | The player is going by taxi }
. { #N$04 | A character is in the scene }
. TABLE#
  $5C34,$01,b$01

g $5C35 Code Bytes
@ $5C35 label=Code_Bytes
D $5C35 The four bytes of the code for the next part, before they are turned
. into letters.
  $5C35,$04

g $5C39 Choice Made
@ $5C39 label=Choice_Made
D $5C39 Set to #N$FF when the player has chosen something, and #N$00 when they
. have not.
  $5C39,$01

g $5C3A Open Cupboard Side
@ $5C3A label=Open_Cupboard_Side
D $5C3A Which side of the cupboard is open.
. #TABLE(default,centre)
. { =h Value | =h Meaning }
. { #N$00 | Neither side }
. { #N$0F | The right side }
. { #N$F0 | The left side }
. TABLE#
  $5C3A,$01

g $5C3B Character Flags
@ $5C3B label=Character_Flags
D $5C3B Keeps track of the character, and of how the player deals with them.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The player has moved away from the character }
. { #N$01 | The meeting is over }
. { #N$02 | Ignore what the player has chosen }
. { #N$03 | The player attacked somebody, and is held until the plane leaves }
. { #N$04 | The player has done something, so move on to the next message }
. { #N$05 | The character takes money }
. { #N$06 | The character lets the player get away with an attack }
. { #N$07 | The character is on the way }
. TABLE#
  $5C3B,$01,b$01

g $5C3C Drawer Flags
@ $5C3C label=Drawer_Flags
D $5C3C Which drawers are open, and which items are still inside.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The right drawer is open }
. { #N$01 | The left drawer is open }
. { #N$02 | The first item is in the left drawer }
. { #N$03 | The watch is in the left drawer }
. { #N$04 | The passport is in the left drawer }
. { #N$05 | The first item is in the right drawer }
. { #N$06 | The second item is in the right drawer }
. { #N$07 | The third item is in the right drawer }
. TABLE#
  $5C3C,$01,b$01

g $5C3D Searched Drawers
@ $5C3D label=Searched_Drawers
D $5C3D One bit for each floor, which is set when the drawer there has been
. searched.
  $5C3D,$03,b$01

u $5C40
  $5C40,$01

g $5C41 Character Finished Flag
@ $5C41 label=Character_Finished_Flag
D $5C41 Bit 0 is set when the player has dealt with the character.
  $5C41,$01,b$01

g $5C42 Binary Money
@ $5C42 label=Binary_Money
D $5C42 The amount of money in binary.
W $5C42,$02

g $5C44 Character Scene
@ $5C44 label=Character_Scene
D $5C44 The number of the scene which the character is in.
W $5C44,$02

g $5C46 Pointer Position
@ $5C46 label=Pointer_Position
D $5C46 Where the pointer is.
  $5C46,$01 Row.
  $5C47,$01 Column.

g $5C48 Waiting Characters
@ $5C48 label=Waiting_Characters
D $5C48 How many characters have been put on a floor.
  $5C48,$01

g $5C49 Number Of Characters
@ $5C49 label=Number_Of_Characters
D $5C49 How many characters can turn up.
  $5C49,$01

g $5C4A Finished Characters
@ $5C4A label=Finished_Characters
D $5C4A How many characters have been finished with.
  $5C4A,$01

g $5C4B Number Of Exit Keys
@ $5C4B label=Number_Of_Exit_Keys
D $5C4B How many keys there are in the list at *#R$5C73.
  $5C4B,$01

g $5C4C Scene
@ $5C4C label=Scene
D $5C4C The number of the current scene.
W $5C4C,$02

g $5C4E Previous Scene
@ $5C4E label=Previous_Scene
D $5C4E The scene which the player has just come from.
  $5C4E,$01

u $5C4F
  $5C4F,$01

g $5C50 Resident Message
@ $5C50 label=Resident_Message
D $5C50 The number of the message for the person at the door.
  $5C50,$01

g $5C51 Character
@ $5C51 label=Character
D $5C51 The number of the current character.
  $5C51,$01

g $5C52 Cupboard Item
@ $5C52 label=Cupboard_Item
D $5C52 The number of the item which can be seen in the cupboard.
  $5C52,$01

g $5C53 Held Item
@ $5C53 label=Held_Item
D $5C53 The number of the item which the player is holding.
  $5C53,$01

g $5C54 Wanted Item
@ $5C54 label=Wanted_Item
D $5C54 The number of the item which the character wants.
  $5C54,$01

g $5C55 Retired Characters
@ $5C55 label=Retired_Characters
D $5C55 One byte for each character, which is set to #N$FF when they have been
. finished with.
  $5C55,$08
  $5C5D,$04

g $5C61 First Message
@ $5C61 label=First_Message
D $5C61 The number of the first message from the character. Nothing reads
. this.
  $5C61,$01

g $5C62 Second Message
@ $5C62 label=Second_Message
D $5C62 The number of the next message from the character, or #N$00 if there
. is none.
  $5C62,$01

g $5C63 Position
@ $5C63 label=Position
D $5C63 The position of the player within the scene.
W $5C63,$02

g $5C65 Previous Position
@ $5C65 label=Previous_Position
D $5C65 The position which the player had in #R$5C4E.
  $5C65,$01

u $5C66
  $5C66,$01

g $5C67 Character Position
@ $5C67 label=Character_Position
D $5C67 The position of the character within their scene.
W $5C67,$02

g $5C69 Duffel Bag Slot
@ $5C69 label=Duffel_Bag_Slot
D $5C69 The number of the slot which was chosen, counting from one.
W $5C69,$02

g $5C6B Direction
@ $5C6B label=Direction
D $5C6B The direction which the player is facing.
W $5C6B,$02

g $5C6D Previous Direction
@ $5C6D label=Previous_Direction
D $5C6D The direction which the player was facing in #R$5C4E.
  $5C6D,$01

u $5C6E
  $5C6E,$01

g $5C6F Character Direction
@ $5C6F label=Character_Direction
D $5C6F The direction which the player was facing when the character was
. chosen.
W $5C6F,$02

g $5C71 Exit Destinations Address
@ $5C71 label=Exit_Destinations_Address
D $5C71 The address of the exit destinations for this floor.
W $5C71,$02

g $5C73 Exit Keys Address
@ $5C73 label=Exit_Keys_Address
D $5C73 The address of the exit keys for this floor.
W $5C73,$02

g $5C75 Dialled Digits
@ $5C75 label=Dialled_Digits
D $5C75 How many digits of #R$5C92 have been dialled.
W $5C75,$02

g $5C77 Cost
@ $5C77 label=Cost
D $5C77 An amount to take away from the money, in binary coded decimal.
  $5C77,$02

g $5C79 Saved Print Colours
@ $5C79 label=Saved_Print_Colours
D $5C79 Keeps #R$7385 safe while the light on the lift panel is being printed.
  $5C79,$01

g $5C7A Saved Print Position
@ $5C7A label=Saved_Print_Position
D $5C7A Keeps #R$5C13 safe while the light on the lift panel is being printed.
  $5C7A,$01 Column.
  $5C7B,$01 Row.

g $5C7C Unread Value
@ $5C7C label=Unread_Value
D $5C7C Set to zero when the player's room is drawn. Nothing reads this.
W $5C7C,$02

g $5C7E Previous Window
@ $5C7E label=Previous_Window
D $5C7E The window to select again after a message has been shown.
  $5C7E,$01

g $5C7F Duffel Bag Slots
@ $5C7F label=Duffel_Bag_Slots
D $5C7F The eight slots of the duffel bag. In each one, bits 0-4 are the item
. number, and bit 7 is set if the slot is in use.
  $5C7F,$08

g $5C87 Cupboard Items
@ $5C87 label=Cupboard_Items
D $5C87 One bit for each of the sixteen items, which is set while the item is
. in the cupboard.
  $5C87,$02,b$01

g $5C89 Drawer Item
@ $5C89 label=Drawer_Item
D $5C89 The number of the item being taken from a drawer.
  $5C89,$01

g $5C8A Wanted Item Price
@ $5C8A label=Wanted_Item_Price
D $5C8A The price of #R$5C54, in binary coded decimal.
  $5C8A,$02

g $5C8C Saved Drawing Position
@ $5C8C label=Saved_Drawing_Position
D $5C8C Keeps #R$5C8E safe while an animation is being drawn.
  $5C8C,$01 Column.
  $5C8D,$01 Row.

g $5C8E Drawing Position
@ $5C8E label=Drawing_Position
D $5C8E Where the next row of a picture is drawn.
  $5C8E,$01 Column.
  $5C8F,$01 Row.

g $5C90 Picture Base Address
@ $5C90 label=Picture_Base_Address
D $5C90 Every picture is stored as an offset from this address.
W $5C90,$02

b $5C92 Telephone Number
@ $5C92 label=Telephone_Number
D $5C92 The number to dial for the taxi, with one digit in each byte. Five
. digits have to be dialled, and the last one is the first byte of #R$5C96.
  $5C92,$04

b $5C96 Floor Door Table
@ $5C96 label=Floor_Door_Table
D $5C96 One number for each floor, which #R$6AC5 uses to choose the doors
. with a table inside and with somebody at home.
  $5C96,$13

b $5CA9 Window Table
@ $5CA9 label=Window_Table
D $5CA9 The edges of each text window.
  $5CA9,$04 Window #N$00: top, left, bottom and right.
  $5CAD,$04 Window #N$01: top, left, bottom and right.
  $5CB1,$04 Window #N$02: top, left, bottom and right.
  $5CB5,$04 Window #N$03: top, left, bottom and right.
  $5CB9,$04 Window #N$04: top, left, bottom and right.
  $5CBD,$04 Window #N$05: top, left, bottom and right.
  $5CC1,$04 Window #N$06: top, left, bottom and right.
  $5CC5,$04 Window #N$07: top, left, bottom and right.
  $5CC9,$04 Window #N$08: top, left, bottom and right.
  $5CCD,$04 Window #N$09: top, left, bottom and right.
  $5CD1,$04 Window #N$0A: top, left, bottom and right.

b $5CD5 Hotspot Table
@ $5CD5 label=Hotspot_Table
D $5CD5 The areas of each scene which react to the pointer. Searched by the
. routine at #R$77DE.
N $5CD5 Scene #N$00.
  $5CD5,$01 Number of hotspots: #N$0D.
  $5CD6,$04 Left, top, right and bottom.
W $5CDA,$02 Handler: #R$666C.
  $5CDC,$04 Left, top, right and bottom.
W $5CE0,$02 Handler: #R$688A.
  $5CE2,$04 Left, top, right and bottom.
W $5CE6,$02 Handler: #R$689A.
  $5CE8,$04 Left, top, right and bottom.
W $5CEC,$02 Handler: #R$69D1.
  $5CEE,$04 Left, top, right and bottom.
W $5CF2,$02 Handler: #R$668F.
  $5CF4,$04 Left, top, right and bottom.
W $5CF8,$02 Handler: #R$6700.
  $5CFA,$04 Left, top, right and bottom.
W $5CFE,$02 Handler: #R$69F0.
  $5D00,$04 Left, top, right and bottom.
W $5D04,$02 Handler: #R$65D5.
  $5D06,$04 Left, top, right and bottom.
W $5D0A,$02 Handler: #R$690A.
  $5D0C,$04 Left, top, right and bottom.
W $5D10,$02 Handler: #R$6975.
  $5D12,$04 Left, top, right and bottom.
W $5D16,$02 Handler: #R$656F.
  $5D18,$04 Left, top, right and bottom.
W $5D1C,$02 Handler: #R$662D.
  $5D1E,$04 Left, top, right and bottom.
W $5D22,$02 Handler: #R$6749.
N $5D24 Scene #N$01.
  $5D24,$01 Number of hotspots: #N$01.
  $5D25,$04 Left, top, right and bottom.
W $5D29,$02 Handler: #R$609F.
N $5D2B Scene #N$02.
  $5D2B,$01 Number of hotspots: #N$01.
  $5D2C,$04 Left, top, right and bottom.
W $5D30,$02 Handler: #R$609F.
N $5D32 Scene #N$03.
  $5D32,$01 Number of hotspots: #N$01.
  $5D33,$04 Left, top, right and bottom.
W $5D37,$02 Handler: #R$609F.
N $5D39 Scene #N$04.
  $5D39,$01 Number of hotspots: #N$01.
  $5D3A,$04 Left, top, right and bottom.
W $5D3E,$02 Handler: #R$609F.
N $5D40 Scene #N$05.
  $5D40,$01 Number of hotspots: #N$02.
  $5D41,$04 Left, top, right and bottom.
W $5D45,$02 Handler: #R$63F7.
  $5D47,$04 Left, top, right and bottom.
W $5D4B,$02 Handler: #R$64D8.
N $5D4D Scene #N$06.
  $5D4D,$01 Number of hotspots: #N$01.
  $5D4E,$04 Left, top, right and bottom.
W $5D52,$02 Handler: #R$6047.
N $5D54 Scene #N$07.
  $5D54,$01 Number of hotspots: #N$01.
  $5D55,$04 Left, top, right and bottom.
W $5D59,$02 Handler: #R$609F.
N $5D5B Scene #N$08.
  $5D5B,$01 Number of hotspots: #N$01.
  $5D5C,$04 Left, top, right and bottom.
W $5D60,$02 Handler: #R$609F.
N $5D62 Scene #N$09.
  $5D62,$01 Number of hotspots: #N$01.
  $5D63,$04 Left, top, right and bottom.
W $5D67,$02 Handler: #R$609F.
N $5D69 Scene #N$0A.
  $5D69,$01 Number of hotspots: #N$02.
  $5D6A,$04 Left, top, right and bottom.
W $5D6E,$02 Handler: #R$609F.
  $5D70,$04 Left, top, right and bottom.
W $5D74,$02 Handler: #R$609F.
N $5D76 Scene #N$0B.
  $5D76,$01 Number of hotspots: #N$02.
  $5D77,$04 Left, top, right and bottom.
W $5D7B,$02 Handler: #R$632F.
  $5D7D,$04 Left, top, right and bottom.
W $5D81,$02 Handler: #R$6337.
N $5D83 Scene #N$0C.
  $5D83,$01 Number of hotspots: #N$01.
  $5D84,$04 Left, top, right and bottom.
W $5D88,$02 Handler: #R$613D.
N $5D8A Scene #N$0D.
  $5D8A,$01 Number of hotspots: #N$01.
  $5D8B,$04 Left, top, right and bottom.
W $5D8F,$02 Handler: #R$609F.
N $5D91 Scene #N$0E.
  $5D91,$01 Number of hotspots: #N$01.
  $5D92,$04 Left, top, right and bottom.
W $5D96,$02 Handler: #R$609F.
N $5D98 Scene #N$0F.
  $5D98,$01 Number of hotspots: #N$02.
  $5D99,$04 Left, top, right and bottom.
W $5D9D,$02 Handler: #R$609F.
  $5D9F,$04 Left, top, right and bottom.
W $5DA3,$02 Handler: #R$61FE.
N $5DA5 Scene #N$10.
  $5DA5,$01 Number of hotspots: #N$01.
  $5DA6,$04 Left, top, right and bottom.
W $5DAA,$02 Handler: #R$609F.
N $5DAC Scene #N$11.
  $5DAC,$01 Number of hotspots: #N$01.
  $5DAD,$04 Left, top, right and bottom.
W $5DB1,$02 Handler: #R$609F.
N $5DB3 Scene #N$12.
  $5DB3,$01 Number of hotspots: #N$02.
  $5DB4,$04 Left, top, right and bottom.
W $5DB8,$02 Handler: #R$609F.
  $5DBA,$04 Left, top, right and bottom.
W $5DBE,$02 Handler: #R$609F.
N $5DC0 Scene #N$13.
  $5DC0,$01 Number of hotspots: #N$01.
  $5DC1,$04 Left, top, right and bottom.
W $5DC5,$02 Handler: #R$609F.
N $5DC7 Scene #N$14.
  $5DC7,$01 Number of hotspots: #N$02.
  $5DC8,$04 Left, top, right and bottom.
W $5DCC,$02 Handler: #R$6B1D.
  $5DCE,$04 Left, top, right and bottom.
W $5DD2,$02 Handler: #R$6B27.
N $5DD4 Scene #N$15.
  $5DD4,$01 Number of hotspots: #N$02.
  $5DD5,$04 Left, top, right and bottom.
W $5DD9,$02 Handler: #R$609F.
  $5DDB,$04 Left, top, right and bottom.
W $5DDF,$02 Handler: #R$609F.
N $5DE1 Scene #N$16.
  $5DE1,$01 Number of hotspots: #N$01.
  $5DE2,$04 Left, top, right and bottom.
W $5DE6,$02 Handler: #R$609F.
N $5DE8 Scene #N$17.
  $5DE8,$01 Number of hotspots: #N$01.
  $5DE9,$04 Left, top, right and bottom.
W $5DED,$02 Handler: #R$6B68.
N $5DEF Scene #N$18.
  $5DEF,$01 Number of hotspots: #N$02.
  $5DF0,$04 Left, top, right and bottom.
W $5DF4,$02 Handler: #R$6431.
  $5DF6,$04 Left, top, right and bottom.
W $5DFA,$02 Handler: #R$649C.
N $5DFC Scene #N$19.
  $5DFC,$01 Number of hotspots: #N$01.
  $5DFD,$04 Left, top, right and bottom.
W $5E01,$02 Handler: #R$609F.
N $5E03 Scene #N$1A.
  $5E03,$01 Number of hotspots: #N$01.
  $5E04,$04 Left, top, right and bottom.
W $5E08,$02 Handler: #R$609F.
N $5E0A Scene #N$1B.
  $5E0A,$01 Number of hotspots: #N$02.
  $5E0B,$04 Left, top, right and bottom.
W $5E0F,$02 Handler: #R$650D.
  $5E11,$04 Left, top, right and bottom.
W $5E15,$02 Handler: #R$63F7.
N $5E17 Scene #N$1C.
  $5E17,$01 Number of hotspots: #N$01.
  $5E18,$04 Left, top, right and bottom.
W $5E1C,$02 Handler: #R$609F.
N $5E1E Scene #N$1D.
  $5E1E,$01 Number of hotspots: #N$04.
  $5E1F,$04 Left, top, right and bottom.
W $5E23,$02 Handler: #R$6E69.
  $5E25,$04 Left, top, right and bottom.
W $5E29,$02 Handler: #R$6EE0.
  $5E2B,$04 Left, top, right and bottom.
W $5E2F,$02 Handler: #R$6DF3.
  $5E31,$04 Left, top, right and bottom.
W $5E35,$02 Handler: #R$6E21.
N $5E37 Scene #N$1E.
  $5E37,$01 Number of hotspots: #N$01.
  $5E38,$04 Left, top, right and bottom.
W $5E3C,$02 Handler: #R$609F.
N $5E3E Scene #N$1F.
  $5E3E,$01 Number of hotspots: #N$01.
  $5E3F,$04 Left, top, right and bottom.
W $5E43,$02 Handler: #R$609F.

c $5E45 Start Game
@ $5E45 label=Start_Game
D $5E45 Sets everything up, shows the telegram, then starts the game.
E $5E45 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$5C7D }
. { #INHERITANCE3,$5C9D }
. LIST#
  $5E45,$01 Disable interrupts.
  $5E46,$0A Work out the base address for pictures, and store it at *#R$5C90.
. Every picture is stored as an offset from this.
  $5E50,$03 Set the stack pointer to #R$FFF0.
  $5E53,$0D Clear the screen and everything else below the start of the
. program.
  $5E60,$02 Set the border to black.
N $5E62 The game restarts from here.
@ $5E62 label=Start_Game_Restart
  $5E62,$03 Call #R$7918.
  $5E65,$0D Clear the variables at #R$5C03.
  $5E72,$05 Start with ten characters who can turn up.
  $5E77,$0D Write #N$FF for each floor, to show that nobody is on it.
  $5E84,$05 Start at position #N$0F in the room.
  $5E89,$05 Start on floor number #N$11.
  $5E8E,$05 Put the three items in each of the two drawers.
  $5E93,$06 Put all sixteen items in the cupboard.
N $5E99 Show the telegram from the notary.
  $5E99,$0D Clear the attribute buffer to cyan on cyan.
  $5EA6,$05 Call #R$74CB to select window #N$02.
  $5EAB,$05 Call #R$74E8 to print #R$85D8.
  $5EB0,$05 Call #R$74E8 to print #R$8593.
N $5EB5 Wait for the player to start the game.
@ $5EB5 label=Start_Game_Wait_For_Space
  $5EB5,$03 Call #R$7AA1.
  $5EB8,$04 Jump back to #R$5EB5 unless SPACE was pressed.
  $5EBC,$0D Clear the attribute buffer to black on black.
  $5EC9,$0F Set the clock at #R$7ADF to 11:10:00.
  $5ED8,$02 Jump to #R$5EE3, over the timed task.
@ $5EDA label=Clock_Task
W $5EDA,$02 Link to the next task.
W $5EDC,$02 Countdown.
W $5EDE,$02 Value used to reset the countdown.
W $5EE0,$02 Handler: #R$79E7.
B $5EE2,$01 Enabled flag.
N $5EE3 Start the clock.
@ $5EE3 label=Start_Game_Start_Clock
  $5EE3,$06 Clear the link to the next task.
  $5EE9,$09 Set both the countdown and its reset value to #N($001E,$04,$04).
  $5EF2,$05 Enable the task.
  $5EF7,$06 Call #R$799E to add the task at #R$5EDA to the list.
N $5EFD Choose the exits for this floor. The ground floor and the street have
. their own.
@ $5EFD label=Enter_Floor
  $5EFD,$06 Jump to #R$5F16 unless this is the ground floor.
  $5F03,$06 Use the exit keys at #R$80FF.
  $5F09,$06 Use the exit destinations at #R$81C7.
  $5F0F,$05 There are #N$13 of these keys.
  $5F14,$02 Jump to #R$5F2A.
N $5F16 The upper floors have the other set of exits.
@ $5F16 label=Enter_Upper_Floor
  $5F16,$06 Use the exit keys at #R$80C9.
  $5F1C,$06 Use the exit destinations at #R$8125.
  $5F22,$05 There are #N$1B of these keys.
  $5F27,$03 Call #R$6AC5.
N $5F2A Draw the new scene.
@ $5F2A label=Enter_Scene
  $5F2A,$06 Jump to #R$5F3A unless this is the player's room.
  $5F30,$03 Show that neither side of the cupboard is open.
  $5F33,$05 Call #R$7489 to clear window #N$02.
  $5F38,$02 Jump to #R$5F4B.
N $5F3A This is not the player's room, so there is no cupboard to reset.
@ $5F3A label=Enter_Scene_From_Room
  $5F3A,$06 Jump to #R$5F4B unless the player has just left the room.
  $5F40,$0B Move the pointer to column #N($0E), as it may be outside the
. window of the corridor.
N $5F4B Draw the scene, with the pointer in the middle of it.
@ $5F4B label=Enter_Scene_Draw
  $5F4B,$03 Call #R$7613.
  $5F4E,$04 Stash the scene number on the stack.
  $5F52,$06 Move the pointer to the middle of the scene.
  $5F58,$03 Call #R$7680 to draw the current scene.
  $5F5B,$01 Restore the scene number from the stack.
  $5F5C,$03 Jump to #R$5F9E unless this is the player's room.
N $5F5F Draw everything in the room which can change.
  $5F5F,$05 Call #R$74CB to select window #N$02.
  $5F64,$06 Write #N($0000,$04,$04) to *#R$5C7C. Nothing reads this.
  $5F6A,$07 Jump to #R$5F7D if the duffel bag has been taken.
  $5F71,$05 Call #R$64BE if the player is holding something.
  $5F76,$05 Choose the duffel bag, in column #N$0A from row #N$05.
  $5F7B,$02 Jump to #R$5F98.
N $5F7D The player has the duffel bag, so show what was behind it.
@ $5F7D label=Draw_Room_With_Duffel_Bag
  $5F7D,$03 Call #R$64BE to draw the duffel bag being held.
  $5F80,$04 Jump to #R$5F8B if the money has been uncovered.
  $5F84,$05 Choose the empty space where the duffel bag was, in column #N$0B
. from row #N$08.
  $5F89,$02 Jump to #R$5F98.
N $5F8B The hiding place has been uncovered.
@ $5F8B label=Draw_Room_Hidden_Money
  $5F8B,$05 See whether the hidden money has been taken.
  $5F90,$05 Choose the hidden money, in column #N$18 from row #N$12.
  $5F95,$02 Jump to #R$5F98 if it has not been taken.
  $5F97,$01 Choose the empty hiding place.
N $5F98 Draw whichever picture was chosen, and start playing.
@ $5F98 label=Draw_Room_Last_Sprite
  $5F98,$03 Call #R$6A81.
  $5F9B,$03 Jump to #R$6047.
N $5F9E Draw whatever is extra in the other scenes.
@ $5F9E label=Enter_Scene_Show_Extras
  $5F9E,$03 Call #R$64C8.
  $5FA1,$07 Jump to #R$5FB0 unless this is the telephone.
  $5FA8,$05 Call #R$74CB to select window #N$05.
  $5FAD,$03 Fetch the scene number again.
N $5FB0 Draw the taxi driver if this is the street and the taxi has arrived.
@ $5FB0 label=Enter_Scene_Check_Taxi
  $5FB0,$04 Jump to #R$5FC3 unless this is where the taxi stops.
  $5FB4,$07 Jump to #R$5FC3 if the taxi has not been called.
  $5FBB,$08 Draw the taxi driver in column #N($0E), from row #N$0A.
N $5FC3 Put a sign on the door, if the player is in front of one.
@ $5FC3 label=Print_Door_Sign
  $5FC3,$07 Jump to #R$6047 if this position has no door.
  $5FCA,$04 Jump to #R$600F if this is the bicycle store.
  $5FCE,$04 Jump to #R$5FF4 if this is the lodge.
  $5FD2,$04 Jump to #R$602B if this is a numbered door.
  $5FD6,$06 Set the print position to column #N$0B of row #N$05.
  $5FDC,$05 Set the print colours to yellow on red.
  $5FE1,$06 Print the text at #R$5FE9.
  $5FE7,$02 Jump to #R$5FF2, over the text.
T $5FE9,$08 "#STR$5FE9,$00,$08"
B $5FF1,$01 Terminator.
N $5FF2 The sign is finished, so start playing.
@ $5FF2 label=Print_Lavatory_Sign_Return
  $5FF2,$02 Jump to #R$6047.
N $5FF4 Put the sign on the door of the lodge.
@ $5FF4 label=Print_Lodge_Sign
  $5FF4,$06 Set the print position to column #N$0C of row #N$05.
  $5FFA,$05 Set the print colours to yellow on red.
  $5FFF,$06 Print the text at #R$6007.
  $6005,$02 Jump to #R$600D, over the text.
T $6007,$05 "#STR$6007,$00,$05"
B $600C,$01 Terminator.
N $600D The sign is finished, so start playing.
@ $600D label=Print_Lodge_Sign_Return
  $600D,$02 Jump to #R$6047.
N $600F Put the sign on the door of the bicycle store.
@ $600F label=Print_Cycles_Sign
  $600F,$06 Set the print position to column #N$0C of row #N$05.
  $6015,$05 Set the print colours to yellow on red.
  $601A,$06 Print the text at #R$6022.
  $6020,$02 Jump to #R$6029, over the text.
T $6022,$06 "#STR$6022,$00,$06"
B $6028,$01 Terminator.
N $6029 The sign is finished, so start playing.
@ $6029 label=Print_Cycles_Sign_Return
  $6029,$02 Jump to #R$6047.
N $602B Put the number on the door of an apartment.
@ $602B label=Print_Door_Number
  $602B,$06 Set the print position to column #N$0D of row #N$05.
  $6031,$05 Set the print colours to yellow on red.
N $6036 The doors are numbered from ten times the floor number.
  $6036,$09 Multiply the floor number by ten.
  $603F,$05 Add the position of the door.
  $6044,$03 Call #R$7826.

c $6047 Run Main Loop
@ $6047 label=Run_Main_Loop
D $6047 Keeps the clock and any characters going until the player chooses
. something, then runs the handler for the part of the scene which was chosen.
E $6047 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$5F7E }
. LIST#
  $6047,$08 Jump to #R$61E9 if the first timer has finished.
  $604F,$03 Call #R$764D.
N $6052 Keep the clock going, and end the game when the plane has left.
@ $6052 label=Run_Main_Loop_Wait
  $6052,$08 Jump to #R$6B73 if it is 11:18 or later, as the plane has left.
  $605A,$03 Call #R$7372.
  $605D,$07 Jump to #R$6071 unless the player has attacked somebody.
N $6064 The player is held until the plane has left, so make the clock run
. fast.
  $6064,$03 Call #R$79E7.
  $6067,$08 Wait for a moment, keeping the value of #REGhl.
  $606F,$02 Jump to #R$6052.
N $6071 See whether a character has put an end to the game, then deal with any
. who are still here.
@ $6071 label=Run_Main_Loop_Check_Arrest
  $6071,$08 Jump to #R$6B77 if the player has been arrested.
  $6079,$08 Jump to #R$6B7B if the player is being taken to the airport.
  $6081,$03 Call #R$6CD7.
  $6084,$03 Call #R$788E.
  $6087,$07 Jump back to #R$6047 if nothing has been chosen.
  $608E,$06 Jump to #R$609F if the pointer has gone over the edge of the
. window.
  $6094,$06 Call #R$77DE to find what the pointer is on in this scene.
  $609A,$04 Jump back to #R$6047 if it is not on anything.
  $609E,$01 Jump to the handler for this part of the scene.

c $609F Use Exit
@ $609F label=Use_Exit
D $609F Finds where the chosen exit goes, then moves there. This also handles
. going up and down between floors.
E $609F View the equivalent code in;
. #LIST
. { #INHERITANCE2,$5FC0 }
. LIST#
  $609F,$03 Call #R$633F.
  $60A2,$03 Jump to #R$6047 if there is no exit this way.
N $60A5 Some exits have an effect on the game as well.
  $60A5,$07 Jump to #R$5F2A if this exit has no effect.
N $60AC Exit type one only moves the print position.
@ $60AC label=Use_Exit_Check_Action
  $60AC,$03 Jump to #R$60B8 unless this is exit type #N$01.
  $60AF,$06 Set the print position to column #N$17 of row #N$0D. Nothing is
. printed there.
  $60B5,$03 Jump to #R$6047.
N $60B8 Exit type two goes down the stairs.
@ $60B8 label=Use_Exit_Check_Down
  $60B8,$03 Jump to #R$610E unless this exit goes down the stairs.
  $60BB,$08 Jump to #R$60D1 if somebody is after the player.
  $60C3,$07 Jump to #R$6109 if this is already the ground floor.
  $60CA,$04 Go down by one floor.
  $60CE,$03 Jump to #R$5EFD.
N $60D1 Running for the stairs gets rid of the character, but the player stays
. on the same floor.
@ $60D1 label=Use_Exit_Escape_Character
  $60D1,$06 Face direction number #N$02.
  $60D7,$06 Move to position #N$0F.
  $60DD,$0A Move to scene number #N($04), and draw it.
  $60E7,$03 Fetch the flags at *#R$5C32.
  $60EA,$02,b$01 Keep only bits 4-6, to forget about the character.
  $60EC,$03 Store the flags.
  $60EF,$05 Show that nobody is with the player.
  $60F4,$0F Clear the floor, the scene, the position and the direction of the
. character.
  $6103,$03 Call #R$64C8.
  $6106,$03 Jump to #R$6052.
N $6109 The player has left by the stairs on the ground floor, which ends the
. game.
@ $6109 label=Use_Exit_Reach_Street
  $6109,$02 Choose #R$8705.
  $610B,$03 Jump to #R$6B81.
N $610E Exit type three goes up the stairs.
@ $610E label=Use_Exit_Check_Up
  $610E,$03 Jump to #R$6120 unless this exit goes up the stairs.
  $6111,$08 Jump to #R$5F2A if this is already floor number #N$11.
  $6119,$04 Go up by one floor.
  $611D,$03 Jump to #R$5EFD.
N $6120 Exit type four is only there on the top floor.
@ $6120 label=Use_Exit_Check_Top_Floor
  $6120,$03 Jump to #R$6131 unless this is exit type #N$04.
  $6123,$08 Jump to #R$5F2A if this is floor number #N$11.
  $612B,$03 Call #R$6AB2, as this exit is only there on the top floor.
  $612E,$03 Jump to #R$6047.
N $6131 The last types are for doors. A door with nobody in has no effect.
@ $6131 label=Use_Exit_Check_Doors
  $6131,$05 Jump to #R$5F2A if this is a door with a table inside.
  $6136,$04 Jump to #R$5F2A if this is a door with somebody at home.
  $613A,$03 Jump to #R$6047.

c $613D Call Lift
@ $613D label=Call_Lift
D $613D Flashes the light on the lift panel until the lift arrives, then waits
. for the player to enter.
  $613D,$09 Start the first timer, which is how long the lift takes to come.
  $6146,$02 Jump to #R$6151, over the timed task.
@ $6148 label=Lift_Light_Task
W $6148,$02 Link to the next task.
W $614A,$02 Countdown.
W $614C,$02 Value used to reset the countdown.
W $614E,$02 Handler: #R$61B7.
B $6150,$01 Enabled flag.
N $6151 Start the timed task which flashes the light.
@ $6151 label=Call_Lift_Add_Task
  $6151,$06 Clear the link to the next task.
  $6157,$09 Set both the countdown and its reset value to #N($000A,$04,$04).
  $6160,$05 Enable the task.
  $6165,$06 Call #R$799E to add the task at #R$6148 to the list.
N $616B Wait for the lift, or for the player to leave.
@ $616B label=Call_Lift_Loop
  $616B,$03 Call #R$764D.
  $616E,$06 Jump to #R$618E if nothing has been chosen.
  $6174,$06 Jump to #R$618E if the pointer has not gone over the edge of the
. window.
  $617A,$06 Call #R$79B8 to stop flashing the light.
  $6180,$06 Call #R$79B8 to stop the first timer.
  $6186,$05 Clear the flag for the first timer.
  $618B,$03 Jump to #R$609F.
N $618E The player is still waiting, so see whether the lift has come.
@ $618E label=Call_Lift_Check_Arrived
  $618E,$07 Jump back to #R$616B if the first timer has not finished.
  $6195,$06 Call #R$79B8 to stop flashing the light.
N $619B The lift is here, so wait for the player to get in or leave.
@ $619B label=Call_Lift_Wait_For_Player_Loop
  $619B,$03 Call #R$764D.
  $619E,$06 Jump back to #R$619B if nothing has been chosen.
  $61A4,$07 Jump to #R$609F if the pointer has gone over the edge of the
. window.
N $61AB The player has #N($012C,$04,$04) ticks to press the buttons before the
. lift goes to a floor of its own choice.
  $61AB,$09 Start the first timer again.
  $61B4,$03 Jump to #R$609F.

c $61B7 Flash Lift Light
@ $61B7 label=Flash_Lift_Light
D $61B7 Called by the timed task at #R$6148. Switches the light on the lift
. panel between its two states.
  $61B7,$0C Keep the current print position and colours, as this can happen in
. the middle of printing something else.
  $61C3,$06 Set the print position to column #N$17 of row #N$0C.
  $61C9,$05 Set the print colours to bright red on black.
  $61CE,$06 Flip between the two states of the light.
  $61D4,$02 Choose the first character.
  $61D6,$02 Jump to #R$61D9 if this is the one which is wanted.
  $61D8,$01 Choose the second character.
N $61D9 Print the light in its new state.
@ $61D9 label=Flash_Lift_Light_Print_Character
  $61D9,$03 Call #R$7565.
  $61DC,$0C Put back the previous colours and print position.
  $61E8,$01 Return.
N $61E9 The first timer has finished while the player was doing something
. else.
@ $61E9 label=Check_Lift_Timeout
  $61E9,$07 Jump to #R$61F6 unless the player is in the lift.
  $61F0,$02 Pick a random number.
  $61F2,$02,b$01 Keep only bits 0-3, for a floor from #N$00 to #N$0F.
  $61F4,$02 Jump to #R$6224.
N $61F6 The player is not in the lift, so there is nothing to move.
@ $61F6 label=Check_Lift_Timeout_Return
  $61F6,$05 Clear the flag for the first timer.
  $61FB,$03 Jump to #R$6047.

c $61FE Press Lift Button
@ $61FE label=Press_Lift_Button
D $61FE Reads the floor number typed on the panel in the lift, then moves the
. lift one floor at a time until it gets there.
  $61FE,$08 Jump to #R$6307 unless the pointer is on the bottom row of
. buttons.
  $6206,$05 See whether the pointer is on the button for zero.
  $620B,$02 Choose the digit #N$00.
  $620D,$03 Jump to #R$6316 if it is.
N $6210 The other button on this row makes the lift go.
  $6210,$03 Call #R$631E.
  $6213,$01 Stash the floor number on the stack.
  $6214,$06 Call #R$79B8 to stop the first timer.
  $621A,$01 Restore the floor number from the stack.
  $621B,$07 Jump to #R$6224 unless somebody is after the player.
  $6222,$02 Go to floor number #N($11), whatever was typed.
N $6224 Set off for the floor which was chosen.
@ $6224 label=Move_Lift
  $6224,$01 Keep the floor to go to in #REGc.
  $6225,$02 Stash the floor to go to on the stack.
  $6227,$05 Call #R$7680 to draw scene number #N$0E.
  $622C,$03 Call #R$64C8.
  $622F,$02 Restore the floor to go to from the stack.
  $6231,$03 Start at the current floor.
  $6234,$05 Reset bit 7 of *#R$5C33, as nobody has stopped the lift yet.
N $6239 Pass one floor at a time.
@ $6239 label=Move_Lift_Loop
  $6239,$05 Jump to #R$6B7F if this is above floor number #N($11), as the rest
. of the building has not been built.
  $623E,$02 Stash the floor and the floor to go to on the stack.
  $6240,$03 Copy the floor to #REGbc.
  $6243,$06 Set the print position to column #N$18 of row #N$0C.
  $6249,$05 Set the print colours to white on black.
  $624E,$05 Jump to #R$625F if the floor has two digits.
  $6253,$01 Stash the floor on the stack.
  $6254,$06 Print the space at #R$625C.
  $625A,$02 Jump to #R$625E, over the text.
T $625C,$01 "#STR$625C,$00,$01"
B $625D,$01 Terminator.
N $625E The space is printed, so go back to the floor number.
@ $625E label=Move_Lift_Restore_Floor
  $625E,$01 Restore the floor from the stack.
N $625F Show the floor which the lift is passing, then move on to the next one.
@ $625F label=Move_Lift_Print_Number
  $625F,$02 Copy the floor to #REGhl (using the stack).
  $6261,$03 Call #R$7826.
  $6264,$08 Wait for a moment, keeping the value of #REGhl.
  $626C,$03 Call #R$7372.
  $626F,$02 Restore the floor to go to and the floor from the stack.
  $6271,$07 Jump to #R$629E if somebody has stopped the lift.
  $6278,$03 Jump to #R$6284 if the lift is not going up.
  $627B,$04 Go up by one floor.
  $627F,$03 Call #R$628F.
  $6282,$02 Jump to #R$6239.
N $6284 The lift is either going down or has arrived.
@ $6284 label=Move_Lift_Down
  $6284,$02 Jump to #R$629E if this is the floor to go to.
  $6286,$04 Go down by one floor.
  $628A,$03 Call #R$628F.
  $628D,$02 Jump to #R$6239.

c $628F Check Lift Encounter
@ $628F label=Check_Lift_Encounter
D $628F Sees whether a character is waiting on the floor which the lift is
. passing. This is followed by the code for the lift stopping.
  $628F,$02 Stash the floor and the floor to go to on the stack.
  $6291,$03 Call #R$71A4.
  $6294,$02 Jump to #R$629B if nobody is there.
  $6296,$05 Set bit 7 of *#R$5C33, to show that somebody has stopped the lift.
@ $629B label=Check_Lift_Encounter_Return
  $629B,$02 Restore the floor to go to and the floor from the stack.
  $629D,$01 Return.
N $629E The lift has stopped.
@ $629E label=Stop_Lift
  $629E,$05 Clear the flag for the first timer.
  $62A3,$05 Reset bit 2 of *#R$5C33, as the player can choose a floor again.
  $62A8,$05 Call #R$7680 to draw scene number #N$0F.
  $62AD,$03 Call #R$64C8.
  $62B0,$08 Wait for a moment, keeping the value of #REGhl.
  $62B8,$05 Face direction number #N$02.
  $62BD,$05 Move to position #N$0F.
  $62C2,$05 Move to scene number #N$0A.
  $62C7,$08 Jump to #R$5EFD unless somebody stopped the lift.
N $62CF Put the player outside the lift, where the character can meet them.
  $62CF,$03 Call #R$7680 to draw scene number #N$0A.
  $62D2,$03 Call #R$64C8.
  $62D5,$08 Wait for a moment, keeping the value of #REGhl.
  $62DD,$05 Move to scene number #N$02.
  $62E2,$03 Fetch the flags at *#R$5C32.
  $62E5,$02,b$01 Keep only bits 4-6, to start a new meeting.
  $62E7,$03 Store the flags.
  $62EA,$03 Fetch the flags at *#R$5C33.
  $62ED,$02,b$01 Keep only bits 0, 1, 3 and 6.
  $62EF,$03 Store the flags.
  $62F2,$04 Clear the flags at #R$5C3B.
  $62F6,$0E Clear the floor, the scene, the direction and the position of the
. character.
  $6304,$03 Jump to #R$5EFD.
N $6307 There are three buttons in each row, starting at column #N$16 of row
. #N$0E.
@ $6307 label=Press_Lift_Digit
  $6307,$09 Multiply the row of the button by three.
  $6310,$06 Add its column.
N $6316 Add the digit to the floor number being typed.
@ $6316 label=Press_Lift_Digit_Store
  $6316,$05 Move the last digit along, and put this one after it.
  $631B,$03 Jump to #R$6047.

c $631E Get Floor Number
@ $631E label=Get_Floor_Number
D $631E Converts the two digits typed on the lift panel into a number.
R $631E O:A Floor number
  $631E,$03 Point #REGhl at the two digits, at #R$5C0D.
  $6321,$03 Move the first digit into #REGa.
  $6324,$06 Multiply it by ten.
  $632A,$03 Move the second digit into #REGa.
  $632D,$01 Add them together.
  $632E,$01 Return.

c $632F Use Third Exit
@ $632F label=Use_Third_Exit
D $632F Chooses the third exit from the stairs.
  $632F,$05 Use direction number #N$04.
  $6334,$03 Jump to #R$609F.

c $6337 Use Second Exit
@ $6337 label=Use_Second_Exit
D $6337 Chooses the second exit from the stairs.
  $6337,$05 Use direction number #N$02.
  $633C,$03 Jump to #R$609F.

c $633F Find Exit
@ $633F label=Find_Exit
D $633F Looks up the current scene and direction in the exit keys, then sets
. up the new scene. If there is no exit, this returns to the main loop.
R $633F O:F Zero flag set if there is no exit
E $633F View the equivalent code in;
. #LIST
. { #INHERITANCE2,$604E }
. LIST#
  $633F,$05 Put twice the direction which the player is facing into the high
. byte of #REGde.
  $6344,$02 Clear the low byte.
  $6346,$07 Multiply the scene number by sixteen.
  $634D,$01 Add the direction.
  $634E,$05 Add the position within the scene.
  $6353,$04 Point #REGix at the exit keys for this floor.
  $6357,$01 Keep the key in #REGde.
  $6358,$03 Fetch the edge of the window which the pointer went over.
  $635B,$04 Set a counter in #REGb for the number of keys.
N $635F Look for this position in the table.
@ $635F label=Find_Exit_Loop
  $635F,$01 Stash the counter on the stack.
  $6360,$06 Jump to #R$636C if the low byte of the key does not match.
  $6366,$06 Jump to #R$639B if the high byte matches too.
N $636C This is not the right key, so try the next one.
@ $636C label=Find_Exit_Next_Key
  $636C,$04 Move to the next key.
  $6370,$04 Each key has three destinations of two bytes, so move on by six
. bytes.
  $6374,$01 Restore the counter from the stack.
  $6375,$02 Decrease the counter and loop back to #R$635F until it is zero.
N $6377 The position is not in the table.
  $6377,$06 Set the print position to column #N$00 of row #N$14.
  $637D,$05 Set the print colours to white on black.
  $6382,$06 Print the text at #R$638A, which is French for "not found".
  $6388,$02 Jump to #R$6397, over the text.
B $638A,$0D
N $6397 There is no exit this way, so go straight back to the main loop.
@ $6397 label=Find_Exit_None
  $6397,$01 Discard the return address.
  $6398,$03 Jump to #R$6047.
N $639B Fetch the destination.
@ $639B label=Find_Exit_Found
  $639B,$01 Discard the counter from the stack.
  $639C,$05 Add the address of the destinations for this floor.
  $63A1,$03 Point #REGix at the destination (using the stack).
  $63A4,$06 Fetch the destination.
  $63AA,$03 A position of #N$0F in scene number #N$00 means that there is no
. exit.
  $63AD,$01 Stash the destination on the stack.
  $63AE,$01 Fetch the low byte.
  $63AF,$02,b$01 Keep only the position.
  $63B1,$04 Compare the destination with this value.
  $63B5,$01 Restore the destination from the stack.
  $63B6,$01 Return with the zero flag set if there is no exit.
  $63B7,$01 Stash the destination on the stack.
  $63B8,$01 Fetch the low byte.
  $63B9,$02,b$01 Keep only the position.
  $63BB,$01 Combine it with the high byte.
  $63BC,$01 Restore the destination from the stack.
  $63BD,$02 Jump to #R$63C3 unless the destination is the player's room.
  $63BF,$04 Use position #N$0F there.
N $63C3 Remember where the player was, then store the new scene.
@ $63C3 label=Find_Exit_Store_Scene
  $63C3,$06 Copy the direction from *#R$5C6B to *#R$5C6D.
  $63C9,$06 Copy the scene number from *#R$5C4C to *#R$5C4E.
  $63CF,$06 Copy the position from *#R$5C63 to *#R$5C65.
  $63D5,$04 Move the top three bits of the destination down to bits 0-2.
  $63D9,$02,b$01 Keep only the direction.
  $63DB,$03 Store the new direction at *#R$5C6B.
  $63DE,$01 Fetch the high byte of the destination.
  $63DF,$02,b$01 Keep only the scene number.
  $63E1,$03 Store the new scene number at *#R$5C4C.
  $63E4,$01 Fetch the low byte of the destination.
  $63E5,$02,b$01 Keep only the position.
  $63E7,$04 Move it down to bits 0-3.
  $63EB,$03 Store the new position at *#R$5C63.
  $63EE,$01 Fetch the low byte again.
  $63EF,$02,b$01 Keep only the exit type.
  $63F1,$03 Store the exit type at *#R$5C03.
  $63F4,$03 Return with the zero flag reset.

c $63F7 Ring Doorbell
@ $63F7 label=Ring_Doorbell
D $63F7 Plays the doorbell, then shows whoever lives there if they are at
. home.
N $63F7 #HTML(#AUDIO0(doorbell.wav)(#INCLUDE(Doorbell)))
  $63F7,$03 Call #R$6420.
  $63FA,$06 Jump to #R$6407 unless the player is facing direction number
. #N$01.
  $6400,$07 Jump to #R$6047 if this is the first door, which is the player's
. own.
N $6407 See whether there is somebody behind this door.
@ $6407 label=Ring_Doorbell_Find_Exit
  $6407,$06 Choose the exit straight ahead.
  $640D,$03 Call #R$633F.
  $6410,$08 Jump to #R$6047 unless somebody is at home.
  $6418,$05 Choose #R$8333.
  $641D,$03 Jump to #R$654B.

c $6420 Play Doorbell Sound
@ $6420 label=Play_Doorbell_Sound
D $6420 Plays the sound of a doorbell.
E $6420 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6640 }
. LIST#
  $6420,$02 Stash #REGaf and #REGbc on the stack.
  $6422,$02 Set a counter in #REGc for #N$80 changes of the speaker.
  $6424,$01 Start with the speaker off.
N $6425 Make the sound, by holding the speaker in one state and then the other.
@ $6425 label=Play_Doorbell_Sound_Loop
  $6425,$02 Keep sending the same value to the speaker.
  $6427,$02 Decrease the length counter and loop back to #R$6425 until it is
. zero.
  $6429,$02,b$01 Flip the speaker bit.
  $642B,$03 Decrease the counter and loop back to #R$6425 until it is zero.
  $642E,$02 Restore #REGbc and #REGaf from the stack.
  $6430,$01 Return.

c $6431 Dial Telephone
@ $6431 label=Dial_Telephone
D $6431 Compares each button which is pressed with the five digits of the taxi
. telephone number. The taxi is called once they all match.
  $6431,$07 Jump to #R$6475 if no coin has been put in.
  $6438,$03 Call #R$6478.
  $643B,$02 Jump to #R$6475 if the pointer is not on a button.
  $643D,$08 Point #REGhl at the next digit of the telephone number, which
. starts at #R$5C92.
  $6445,$03 Jump to #R$6455 if this digit is the right one.
  $6448,$06 Start again with the first digit.
  $644E,$05 Reset bit 1 of *#R$5C34, as another coin is needed.
  $6453,$02 Jump to #R$6475.
N $6455 The digit is right, so see whether the number is complete.
@ $6455 label=Dial_Telephone_Right_Digit
  $6455,$05 Move on to the next digit.
  $645A,$04 Jump to #R$6475 unless all five digits have been dialled.
  $645E,$05 Call #R$7348 to show #R$83BB.
  $6463,$08 Wait for a while, keeping the value of #REGhl.
  $646B,$05 Call #R$7489 to clear window #N$01.
  $6470,$05 Set bit 2 of *#R$5C34, to show that the taxi has been called.
N $6475 Nothing more happens for this button.
@ $6475 label=Dial_Telephone_Return
  $6475,$03 Jump to #R$6047.

c $6478 Get Telephone Digit
@ $6478 label=Get_Telephone_Digit
D $6478 Converts the position of the pointer into the number on the telephone
. button.
R $6478 O:A Digit on the button
R $6478 O:F Zero flag set if the pointer is not on a button
  $6478,$07 Jump to #R$648C unless the pointer is on the bottom row of
. buttons.
  $647F,$07 Jump to #R$648A unless it is on the button for zero.
  $6486,$01 Reset the zero flag, to show that this is a button.
  $6487,$02 Return the digit #N$00.
  $6489,$01 Return.
N $648A The pointer is beside the zero button.
@ $648A label=Get_Telephone_Digit_None
  $648A,$01 Set the zero flag, to show that this is not a button.
  $648B,$01 Return.
N $648C The other buttons have three in each row, starting from column #N$0F
. of row #N$09.
@ $648C label=Get_Telephone_Digit_Multiply_Row
  $648C,$09 Multiply the row of the button by three.
  $6495,$06 Add its column.
  $649B,$01 Return.

c $649C Insert Coin
@ $649C label=Insert_Coin
D $649C Pays to use the telephone, if there is any money.
  $649C,$07 Jump to #R$64BB if a coin has already been put in.
  $64A3,$0A Jump to #R$64BB if the player has no money.
  $64AD,$09 Take one dollar.
  $64B6,$05 Set bit 1, to show that a coin has been put in.
N $64BB The coin has been dealt with, or could not be put in.
@ $64BB label=Insert_Coin_Return
  $64BB,$03 Jump to #R$6047.

c $64BE Draw Held Item
@ $64BE label=Draw_Held_Item
D $64BE Draws the item being held, beneath the room.
  $64BE,$03 Use column #N($18), from row #N$15.
N $64C1 Other routines start here to draw the item in a different place.
@ $64C1 label=Draw_Held_Item_Draw_Sprite
  $64C1,$06 Draw the item being held.
  $64C7,$01 Return.

c $64C8 Show Held Item
@ $64C8 label=Show_Held_Item
D $64C8 Draws the item being held in its own window, if there is one.
  $64C8,$03 Fetch the flags at *#R$5C33.
  $64CB,$02,b$01 Keep only bits 3 and 6, for the duffel bag and for any other
. item.
  $64CD,$01 Return if the player is not holding anything.
  $64CE,$05 Call #R$7489 to clear window #N$0A.
  $64D3,$03 Use column #N($19), from row #N$11.
  $64D6,$02 Jump to #R$64C1.

c $64D8 Open Door
@ $64D8 label=Open_Door
D $64D8 Opens a door in the corridor. This either goes through it, meets
. whoever lives there or shows the table inside.
  $64D8,$06 Choose the exit straight ahead.
  $64DE,$03 Call #R$633F.
  $64E1,$08 Jump to #R$6541 if somebody is at home.
  $64E9,$05 Jump to #R$60AC unless this is a door with a table inside.
  $64EE,$05 Call #R$7680 to draw the table.
  $64F3,$03 Call #R$64C8.
N $64F6 Wait for the player to choose something on the table, or to leave.
@ $64F6 label=Open_Door_Loop
  $64F6,$03 Call #R$764D.
  $64F9,$02 Jump back to #R$64F6 if nothing has been chosen.
  $64FB,$06 Jump to #R$6504 if the pointer has not gone over the edge of the
. window.
  $6501,$03 Jump to #R$609F.
N $6504 The player has chosen something in the scene.
@ $6504 label=Open_Door_Find_Hotspot
  $6504,$05 Call #R$77DE to find what the pointer is on.
  $6509,$03 Jump back to #R$64F6 if it is not on anything.
  $650C,$01 Jump to the handler for this part of the scene.

c $650D Search Drawer
@ $650D label=Search_Drawer
D $650D Takes a random amount of money from the drawer in the table. This
. works only once on each floor.
  $650D,$0B Jump to #R$64F6 if the drawer on this floor has already been
. searched.
  $6518,$06 Call #R$7427 to show that it has been searched now.
N $651E The amount is from one to four dollars, multiplied by a number from
. one to four, with up to three dollars more.
  $651E,$04 Clear the high byte of the amount.
  $6522,$02 Pick a random number.
  $6524,$02,b$01 Keep only bits 0-1.
  $6526,$04 Add one, and store this as the amount.
  $652A,$02 Pick another random number.
  $652C,$02,b$01 Keep only bits 0-1.
  $652E,$04 Add the amount from one to four times.
  $6532,$02 Pick another random number.
  $6534,$02,b$01 Keep only bits 0-1.
  $6536,$08 Store this as the amount, and add it once.
  $653E,$03 Jump to #R$64F6.
N $6541 Walking into somebody's home without ringing the bell annoys them.
@ $6541 label=Meet_Resident
  $6541,$05 Choose #R$83E1.
  $6546,$05 Set bit 4 of *#R$5C32, to show that the player has upset somebody.
N $654B Show the resident at the door, with whatever they have to say.
@ $654B label=Meet_Resident_Show
  $654B,$05 Call #R$7680 to draw the open door.
  $6550,$03 Call #R$64C8.
  $6553,$03 Call #R$6A44.
  $6556,$06 Call #R$7348 to show the message.
  $655C,$08 Wait for a while, keeping the value of #REGhl.
  $6564,$05 Call #R$7489 to clear window #N$01.
  $6569,$03 Call #R$6AB2.
  $656C,$03 Jump to #R$609F.

c $656F Take Duffel Bag
@ $656F label=Take_Duffel_Bag
D $656F Picks up the duffel bag, then redraws the room with its cupboards and
. drawers as they were left.
  $656F,$08 Jump to #R$6047 if the duffel bag has already been taken.
  $6577,$02 Set bit 3, to show that it has been taken.
  $6579,$04 Call #R$7680 to draw the room.
N $657D Draw the cupboard as it was left.
  $657D,$06 Jump to #R$659B if neither side of it is open.
  $6583,$04 Jump to #R$658E if the right side is open.
  $6587,$03 Call #R$6784.
  $658A,$02 Use column #N$07.
  $658C,$02 Jump to #R$6593.
N $658E The right side of the cupboard is the one which is open.
@ $658E label=Take_Duffel_Bag_Draw_Right_Cupboard_Open
  $658E,$03 Call #R$678F.
  $6591,$02 Use column #N$0A.
N $6593 Draw the item which can be seen in the cupboard.
@ $6593 label=Take_Duffel_Bag_Draw_Cupboard_Item
  $6593,$08 Draw the item in the cupboard, from row #N$0B.
N $659B Draw the drawers as they were left.
@ $659B label=Take_Duffel_Bag_Draw_Drawers
  $659B,$05 Use the space where a drawer has been pulled out, in column #N$0A
. from row #N$09.
  $65A0,$08 Call #R$6A81 if the right drawer is open.
  $65A8,$02 Move across to column #N$06.
  $65AA,$05 Call #R$6A81 if the left drawer is open.
N $65AF Anything which the player is holding goes into the duffel bag.
  $65AF,$07 Jump to #R$65C8 if the player is not holding anything.
  $65B6,$02 Reset bit 6, as it is not being held any more.
  $65B8,$03 Fetch the item being held.
  $65BB,$02,b$01 Set bit 7, to show that the slot is in use.
  $65BD,$03 Store the item in the first slot of the duffel bag.
  $65C0,$08 Clear the space where it was drawn.
N $65C8 The player is now holding the duffel bag itself.
@ $65C8 label=Take_Duffel_Bag_Hold
  $65C8,$08 Draw the empty space where the duffel bag was, in column #N$0A
. from row #N$08.
  $65D0,$05 Show that the duffel bag is now the item being held.

c $65D5 Open Duffel Bag
@ $65D5 label=Open_Duffel_Bag
D $65D5 Shows the inside of the duffel bag next to the room.
N $65D5 If the duffel bag has not been taken, this part of the screen has the
. item being held.
  $65D5,$08 Jump to #R$683B if the duffel bag has not been taken.
  $65DD,$07 Jump to #R$65FB if it is already open.
  $65E4,$02 Set bit 6, to show that it is open.
  $65E6,$08 Clear the space where the duffel bag was drawn.
  $65EE,$05 Call #R$7489 to clear window #N$04.
  $65F3,$05 Call #R$7680 to draw the inside of the duffel bag.
  $65F8,$03 Call #R$660C.
N $65FB Wait for the player to choose something.
@ $65FB label=Open_Duffel_Bag_Loop
  $65FB,$03 Call #R$764D.
  $65FE,$06 Jump back to #R$65FB if nothing has been chosen.
  $6604,$04 Call #R$77DE to find what the pointer is on, using the areas for
. the room.
  $6608,$03 Jump back to #R$65FB if it is not on anything.
  $660B,$01 Jump to the handler for this part of the room.

c $660C Draw Duffel Bag Contents
@ $660C label=Draw_Duffel_Bag_Contents
D $660C Draws the items in the eight slots of the duffel bag.
E $660C View the equivalent code in;
. #LIST
. { #INHERITANCE2,$689B }
. { #INHERITANCE3,$6BB0 }
. LIST#
  $660C,$03 Point #REGhl at the first slot of the duffel bag, at #R$5C7F.
  $660F,$03 The first slot is in column #N($14), from row #N$04.
  $6612,$02 Set a counter in #REGb for #N$08 slots.
N $6614 Work down the left-hand column, then the right-hand one.
@ $6614 label=Draw_Duffel_Bag_Contents_Loop
  $6614,$05 Jump to #R$661C unless this is the first slot of the right-hand
. column.
  $6619,$03 Move to the top of the right-hand column.
N $661C Draw the item in this slot, if there is one.
@ $661C label=Draw_Duffel_Bag_Contents_Fetch_Item
  $661C,$02 Fetch the item, and move to the next slot.
  $661E,$04 Jump to #R$6627 if the slot is empty.
  $6622,$02,b$01 Keep only the item number.
  $6624,$03 Call #R$6A81.
N $6627 Move on to the next slot.
@ $6627 label=Draw_Duffel_Bag_Contents_Next_Slot
  $6627,$03 Move down by three rows.
  $662A,$02 Decrease the counter and loop back to #R$6614 until it is zero.
  $662C,$01 Return.

c $662D Close Duffel Bag
@ $662D label=Close_Duffel_Bag
D $662D Closes the duffel bag and redraws the room.
  $662D,$07 Jump to #R$6669 if the duffel bag is not open.
  $6634,$03 Call #R$7613.
  $6637,$05 Call #R$7489 to clear window #N$00.
  $663C,$03 Call #R$761E.
  $663F,$04 Close the cupboard.
  $6643,$03 Call #R$7680 to draw the room.
  $6646,$05 Call #R$7489 to clear window #N$06.
  $664B,$05 Reset bit 6 of *#R$5C32, to show that the duffel bag is closed.
  $6650,$07 Close both of the drawers.
  $6657,$07 Jump to #R$6666 if the hidden money has been uncovered.
  $665E,$08 Draw the empty space where the duffel bag was, in column #N$0A
. from row #N$08.
N $6666 Show the closed duffel bag as the item being held.
@ $6666 label=Close_Duffel_Bag_Draw_Held_Item
  $6666,$03 Call #R$64BE.
N $6669 The duffel bag is closed, or was not open.
@ $6669 label=Close_Duffel_Bag_Return
  $6669,$03 Jump to #R$6047.

c $666C Leave Room
@ $666C label=Leave_Room
D $666C Closes everything in the room, then goes out of the door. If the
. duffel bag is open, an item is taken out of it instead.
  $666C,$08 Jump to #R$6749 if the duffel bag is open, as it covers the door.
  $6674,$07 Close both of the drawers.
  $667B,$07 Close the cupboard, and choose the exit straight ahead.
  $6682,$05 Call #R$7489 to clear window #N$01.
  $6687,$05 Call #R$7489 to clear window #N$07.
  $668C,$03 Jump to #R$609F.

c $668F Open Left Cupboard
@ $668F label=Open_Left_Cupboard
D $668F Opens the left cupboard door and shows the next item inside. If it is
. already open, the item is taken.
  $668F,$07 Jump to #R$66B5 if the left side is already open.
  $6696,$03 Call #R$6784.
  $6699,$05 Show that the left side is open.
N $669E Find the next item which has not been taken.
@ $669E label=Open_Left_Cupboard_Loop
  $669E,$03 Call #R$67AC.
  $66A1,$06 Call #R$740B to find whether it is still in the cupboard.
  $66A7,$02 Jump back to #R$669E if it is not.
  $66A9,$09 Draw the item in column #N($07), from row #N$0B.
  $66B2,$03 Jump to #R$65FB.
N $66B5 Take the item which is showing.
@ $66B5 label=Take_Cupboard_Item
  $66B5,$08 Jump to #R$67F1 if the duffel bag is not open.
  $66BD,$03 Call #R$6726.
  $66C0,$03 Jump to #R$65FB if there is no room.
  $66C3,$09 Call #R$7437 to show that the item is not in the cupboard.
  $66CC,$06 Draw the item in its slot of the duffel bag.
N $66D2 Look for the next item which can take the place of this one in the
. cupboard.
@ $66D2 label=Take_Cupboard_Item_Find_Next
  $66D2,$03 Call #R$67AC.
  $66D5,$06 Call #R$740B to find whether the next item is still in the
. cupboard.
  $66DB,$02 Jump back to #R$66D2 if it is not.
  $66DD,$03 Fetch which side of the cupboard is open.
  $66E0,$01 Stash it on the stack.
  $66E1,$02 See whether it is the left side.
  $66E3,$02 Choose the left door.
  $66E5,$02 Jump to #R$66E9 if the left side is open.
  $66E7,$02 Choose the right door.
N $66E9 Draw the door again, to cover the item which was taken.
@ $66E9 label=Take_Cupboard_Item_Draw_Door
  $66E9,$03 Call #R$679A.
  $66EC,$01 Restore which side is open from the stack.
  $66ED,$02 See whether it is the left side.
  $66EF,$03 Use column #N($07), from row #N$0B.
  $66F2,$02 Jump to #R$66F7 if the left side is open.
  $66F4,$03 Use column #N($0A), from row #N$0B.
N $66F7 Show the next item in the same place.
@ $66F7 label=Take_Cupboard_Item_Draw_Next
  $66F7,$06 Draw the next item.
  $66FD,$03 Jump to #R$65FB.

c $6700 Open Right Cupboard
@ $6700 label=Open_Right_Cupboard
D $6700 Opens the right cupboard door and shows the next item inside. If it is
. already open, the item is taken.
  $6700,$07 Jump to #R$66B5 if the right side is already open.
  $6707,$03 Call #R$678F.
  $670A,$05 Show that the right side is open.
N $670F Find the next item which has not been taken.
@ $670F label=Open_Right_Cupboard_Loop
  $670F,$03 Call #R$67AC.
  $6712,$06 Call #R$740B to find whether it is still in the cupboard.
  $6718,$02 Jump back to #R$670F if it is not.
  $671A,$09 Draw the item in column #N($0A), from row #N$0B.
  $6723,$03 Jump to #R$65FB.

c $6726 Add Item To Duffel Bag
@ $6726 label=Add_Item_To_Duffel_Bag
D $6726 Puts an item into the first empty slot in the duffel bag.
R $6726 O:D Column of the slot
R $6726 O:E Row of the slot
R $6726 O:F Zero flag set if there is no room
  $6726,$03 The first slot is in column #N($14), from row #N$04.
  $6729,$03 Point #REGhl at the first slot of the duffel bag, at #R$5C7F.
  $672C,$02 Set a counter in #REGb for #N$08 slots.
N $672E Look for a slot with nothing in it.
@ $672E label=Add_Item_To_Duffel_Bag_Loop
  $672E,$04 Jump to #R$6742 if this slot is empty.
  $6732,$04 Move to the next slot, which is three rows further down.
  $6736,$05 Jump to #R$673E unless this is the first slot of the right-hand
. column.
  $673B,$03 Move to the top of the right-hand column.
N $673E This slot is in use, so try the next one.
@ $673E label=Add_Item_To_Duffel_Bag_Next_Slot
  $673E,$02 Decrease the counter and loop back to #R$672E until it is zero.
  $6740,$02 Return with the zero flag set, as there is no room.
N $6742 This slot is empty, so put the item here.
@ $6742 label=Add_Item_To_Duffel_Bag_Store
  $6742,$03 Fetch the item number.
  $6745,$02,b$01 Set bit 7, to show that the slot is in use.
  $6747,$01 Store the item in the slot.
  $6748,$01 Return with the zero flag reset.

c $6749 Take Item From Duffel Bag
@ $6749 label=Take_Item_From_Duffel_Bag
D $6749 Takes the chosen item out of the duffel bag and puts it back where it
. came from.
  $6749,$08 Jump to #R$6047 if the duffel bag is not open.
  $6751,$03 Call #R$67C9.
  $6754,$08 Point #REGhl at the slot which the pointer is on.
  $675C,$05 Jump to #R$65FB if the slot is empty.
  $6761,$05 Jump to #R$69A8 if this item came from a drawer.
  $6766,$07 Jump to #R$65FB if the cupboard is not open.
  $676D,$03 Fetch the item, and empty the slot.
  $6770,$02,b$01 Keep only the item number.
  $6772,$06 Call #R$7427 to show that it is back in the cupboard.
  $6778,$09 Clear the space where it was drawn.
  $6781,$03 Jump to #R$65FB.

c $6784 Draw Left Cupboard Open
@ $6784 label=Draw_Left_Cupboard_Open
D $6784 Draws the left cupboard door open.
  $6784,$05 Draw the left side without its closed door.
  $6789,$05 Draw the open door on the left.
  $678E,$01 Return.

c $678F Draw Right Cupboard Open
@ $678F label=Draw_Right_Cupboard_Open
D $678F Draws the right cupboard door open.
  $678F,$05 Draw the right side without its closed door.
  $6794,$05 Draw the open door on the right.
  $6799,$01 Return.

c $679A Draw Cupboard Door
@ $679A label=Draw_Cupboard_Door
D $679A Draws one of the cupboard doors in the right place.
R $679A A Sprite number of the door
  $679A,$03 Use column #N($06), from row #N$0A.
  $679D,$04 Jump to #R$67A8 if this is the open door on the left.
  $67A1,$04 Jump to #R$67A8 if this is the closed door on the left.
  $67A5,$03 Use column #N$0A for the doors on the right.
N $67A8 Draw the door in the column for its side.
@ $67A8 label=Draw_Cupboard_Door_Draw_Sprite
  $67A8,$03 Call #R$6A81.
  $67AB,$01 Return.

c $67AC Find Next Cupboard Item
@ $67AC label=Find_Next_Cupboard_Item
D $67AC Moves to the next item in the cupboard, going forwards for the left
. door and backwards for the right.
R $67AC O:A Item number
  $67AC,$05 See whether the left side is open.
  $67B1,$03 Fetch the number of the last item which was shown.
  $67B4,$02 Jump to #R$67BE if the right side is open.
  $67B6,$01 Move to the next item.
  $67B7,$04 Jump to #R$67C5 unless this is after the last one.
  $67BB,$01 Go back to the first item.
  $67BC,$02 Jump to #R$67C5.
N $67BE The other side of the cupboard is open, so go through the items
. backwards.
@ $67BE label=Find_Next_Cupboard_Item_Backwards
  $67BE,$01 Move to the previous item.
  $67BF,$04 Jump to #R$67C5 unless this is before the first one.
  $67C3,$02 Go to the last item.
N $67C5 Remember which item is being shown.
@ $67C5 label=Find_Next_Cupboard_Item_Store
  $67C5,$03 Store the item number at *#R$5C52.
  $67C8,$01 Return.

c $67C9 Find Duffel Bag Slot
@ $67C9 label=Find_Duffel_Bag_Slot
D $67C9 Finds which of the eight slots in the duffel bag the pointer is on.
. This is followed by the code for picking up an item, and for putting it back.
E $67C9 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$68E9 }
. { #INHERITANCE3,$6BDC }
. LIST#
  $67C9,$03 Fetch the position of the pointer, with the column in #REGh and
. the row in #REGl.
  $67CC,$04 Start with slot number #N($01), whose last row is #N$06.
  $67D0,$03 It is drawn in column #N($14), from row #N$04.
N $67D3 Find the row first, by moving down until the pointer is reached.
@ $67D3 label=Find_Duffel_Bag_Slot_Loop
  $67D3,$03 Jump to #R$67DE if the pointer is in this row of slots.
  $67D6,$06 Move down by three rows, to the next slot.
  $67DC,$02 Jump to #R$67D3.
N $67DE The row has been found, so choose between the two columns.
@ $67DE label=Find_Duffel_Bag_Slot_Check_Column
  $67DE,$03 See whether the pointer is in the left-hand column.
  $67E1,$01 Fetch the slot number.
  $67E2,$02 Jump to #R$67E9 if it is.
  $67E4,$05 The right-hand column starts four slots later, and three columns
. across.
N $67E9 Keep the slot number and its position for the routines which use them.
@ $67E9 label=Find_Duffel_Bag_Slot_Store
  $67E9,$03 Store the slot number at *#R$5C69.
  $67EC,$04 Store the position of the slot at *#R$5C05.
  $67F0,$01 Return.
N $67F1 Pick up the item from the cupboard. The player can only hold one
. thing.
@ $67F1 label=Hold_Cupboard_Item
  $67F1,$08 Jump to #R$6047 if the player is holding the duffel bag.
  $67F9,$05 Jump to #R$6047 if the player is holding anything else.
  $67FE,$02 Set bit 6, to show that something is being held.
  $6800,$0C Draw the item being held, in column #N$18 from row #N$15.
  $680C,$09 Call #R$7437 to show that it is not in the cupboard.
  $6815,$03 Fetch the item number again.
N $6818 Look for the next item which can take the place of this one in the
. cupboard.
@ $6818 label=Hold_Cupboard_Item_Find_Next
  $6818,$03 Call #R$67AC.
  $681B,$03 Call #R$740B to find whether the next item is still in the
. cupboard.
  $681E,$02 Jump back to #R$6818 if it is not.
  $6820,$05 See whether the left side is open.
  $6825,$03 Use column #N($07), from row #N$0B.
  $6828,$02 Choose a blank picture, to cover the last item.
  $682A,$02 Jump to #R$682F if the left side is open.
  $682C,$03 Use column #N($0A), from row #N$0B.
N $682F Show the next item where the last one was.
@ $682F label=Hold_Cupboard_Item_Draw
  $682F,$03 Call #R$6A81 to cover the last item.
  $6832,$06 Draw the next item.
  $6838,$03 Jump to #R$6047.
N $683B Put back the item being held.
@ $683B label=Put_Back_Held_Item
  $683B,$08 Jump to #R$6047 if the player is not holding anything.
  $6843,$07 Jump to #R$6867 if the item came from a drawer.
  $684A,$07 Jump to #R$6047 if the cupboard is not open.
  $6851,$06 Call #R$7427 to show that the item is back in the cupboard.
N $6857 The player is not holding anything any more.
@ $6857 label=Put_Back_Held_Item_Clear
  $6857,$05 Reset bit 6 of *#R$5C33, as nothing is being held.
  $685C,$08 Clear the space where it was drawn.
  $6864,$03 Jump to #R$6047.
N $6867 The wrong drawer is checked here. An item from the left drawer can
. only be put back while the right drawer is open, and the other way round.
@ $6867 label=Put_Back_Drawer_Item
  $6867,$03 Point #REGhl at the flags for the drawers, at #R$5C3C.
  $686A,$04 Jump to #R$6875 if the item came from the right drawer.
  $686E,$05 Jump to #R$6047 if the right drawer is not open.
  $6873,$02 Jump to #R$687A.
N $6875 This item belongs in the left drawer.
@ $6875 label=Put_Back_Drawer_Item_Check_Left
  $6875,$05 Jump to #R$6047 if the left drawer is not open.
N $687A The right drawer is open, so put the item back.
@ $687A label=Put_Back_Drawer_Item_Draw
  $687A,$01 Keep the item number in #REGc.
  $687B,$05 Call #R$7427 to show that the item is back in its drawer.
  $6880,$04 Call #R$6A18.
  $6884,$04 Draw the item in the drawer.
  $6888,$02 Jump to #R$6857.

c $688A Open Left Drawer
@ $688A label=Open_Left_Drawer
D $688A Opens the left drawer.
  $688A,$08 Jump to #R$6047 if the left drawer is already open.
  $6892,$02 Set bit 1, to show that it is open.
  $6894,$03 Call #R$68D7.
  $6897,$03 Jump to #R$6047.

c $689A Open Right Drawer
@ $689A label=Open_Right_Drawer
D $689A Opens the right drawer.
  $689A,$08 Jump to #R$6047 if the right drawer is already open.
  $68A2,$02 Set bit 0, to show that it is open.
  $68A4,$03 Call #R$68AA.
  $68A7,$03 Jump to #R$6047.

c $68AA Draw Right Drawer
@ $68AA label=Draw_Right_Drawer
D $68AA Draws the right drawer open, with any items which are still in it.
  $68AA,$08 Draw the space where the drawer has been pulled out, in column
. #N$0A from row #N$09.
  $68B2,$08 Draw the open drawer in column #N($0B), from row #N$12.
  $68BA,$03 The first item is in column #N($0C), from row #N$13.
  $68BD,$02 Set a counter in #REGb for #N$03 items.
N $68BF Draw each item which has not been taken.
@ $68BF label=Draw_Right_Drawer_Loop
  $68BF,$01 Stash the counter on the stack.
  $68C0,$04 Work out the number of the item. This drawer has numbers #N$05 to
. #N$07.
  $68C4,$06 Call #R$740B to find whether it is still in the drawer.
  $68CA,$02 Jump to #R$68D0 if it is not.
  $68CC,$04 Call #R$6904.
N $68D0 Move on to the place for the next item.
@ $68D0 label=Draw_Right_Drawer_Next_Item
  $68D0,$03 Move across by three columns.
  $68D3,$01 Restore the counter from the stack.
  $68D4,$02 Decrease the counter and loop back to #R$68BF until it is zero.
  $68D6,$01 Return.

c $68D7 Draw Left Drawer
@ $68D7 label=Draw_Left_Drawer
D $68D7 Draws the left drawer open, with any items which are still in it.
  $68D7,$08 Draw the space where the drawer has been pulled out, in column
. #N$06 from row #N$09.
  $68DF,$08 Draw the open drawer in column #N($00), from row #N$12.
  $68E7,$03 The first item is in column #N($01), from row #N$13.
  $68EA,$02 Set a counter in #REGb for #N$03 items.
N $68EC Draw each item which has not been taken.
@ $68EC label=Draw_Left_Drawer_Loop
  $68EC,$01 Stash the counter on the stack.
  $68ED,$04 Work out the number of the item. This drawer has numbers #N$02 to
. #N$04.
  $68F1,$06 Call #R$740B to find whether it is still in the drawer.
  $68F7,$02 Jump to #R$68FD if it is not.
  $68F9,$04 Call #R$6904.
N $68FD Move on to the place for the next item.
@ $68FD label=Draw_Left_Drawer_Next_Item
  $68FD,$03 Move across by three columns.
  $6900,$01 Restore the counter from the stack.
  $6901,$02 Decrease the counter and loop back to #R$68EC until it is zero.
  $6903,$01 Return.

c $6904 Draw Drawer Item
@ $6904 label=Draw_Drawer_Item
D $6904 Draws one item in a drawer.
R $6904 A Bit number of the flag for the item
R $6904 D Column
R $6904 E Row
  $6904,$05 Draw the item, whose sprite is #N$0E more than its number in the
. drawers.
  $6909,$01 Return.

c $690A Take Left Drawer Item
@ $690A label=Take_Left_Drawer_Item
D $690A Takes the chosen item from the left drawer.
  $690A,$08 Jump to #R$6047 if the left drawer is not open.
  $6912,$03 Call #R$6A37.
  $6915,$02 The items in this drawer start at number #N$02.
  $6917,$03 Store the number at *#R$5C89.
N $691A The rest is the same for both of the drawers.
@ $691A label=Take_Drawer_Item
  $691A,$07 Jump to #R$6926 if the player is holding the duffel bag.
  $6921,$05 Jump to #R$6987 if the player is not holding anything.
N $6926 The player has the duffel bag, so put the item in there.
@ $6926 label=Take_Drawer_Item_To_Duffel_Bag
  $6926,$08 Jump to #R$6047 if the duffel bag is not open.
  $692E,$09 Jump to #R$65FB if the item has already been taken.
  $6937,$04 Stash the number of the item in the cupboard on the stack.
  $693B,$08 Turn the number into the number of a sprite.
  $6943,$03 Use this as the item to add.
  $6946,$03 Call #R$6726.
  $6949,$02 Jump to #R$696E if there is no room.
  $694B,$04 Restore the number of the item in the cupboard from the stack.
  $694F,$06 Draw the item in its slot of the duffel bag.
N $6955 Remove the item from the drawer.
@ $6955 label=Take_Drawer_Item_Clear_Space
  $6955,$06 Call #R$6A18.
  $695B,$05 Clear the space in the drawer.
  $6960,$0B Call #R$7437 to show that the item is not in the drawer.
  $696B,$03 Jump to #R$65FB.
N $696E There is no room in the duffel bag, so leave the item where it is.
@ $696E label=Take_Drawer_Item_No_Room
  $696E,$04 Restore the number of the item in the cupboard from the stack.
  $6972,$03 Jump to #R$65FB.

c $6975 Take Right Drawer Item
@ $6975 label=Take_Right_Drawer_Item
D $6975 Takes the chosen item from the right drawer.
  $6975,$08 Jump to #R$6047 if the right drawer is not open.
  $697D,$03 Call #R$6A37.
  $6980,$01 The pointer is three places further across, so the items in this
. drawer start at number #N$05.
  $6981,$03 Store the number at *#R$5C89.
  $6984,$03 Jump to #R$691A.
N $6987 The player has a free hand, so hold the item.
@ $6987 label=Hold_Drawer_Item
  $6987,$01 Keep the number of the item in #REGc.
  $6988,$09 Jump to #R$65FB if it has already been taken.
  $6991,$03 Turn the number into the number of a sprite.
  $6994,$06 Store it as the item being held.
  $699A,$06 Draw it in column #N($18), from row #N$15.
  $69A0,$05 Set bit 6 of *#R$5C33, to show that something is being held.
  $69A5,$03 Jump to #R$6955.
N $69A8 Put an item from the duffel bag back in its drawer.
@ $69A8 label=Return_Duffel_Bag_Item_To_Drawer
  $69A8,$01 Fetch the item in this slot.
  $69A9,$02,b$01 Keep only the item number.
  $69AB,$01 Keep the item number in #REGc.
  $69AC,$03 Call #R$6A2A.
  $69AF,$03 Jump to #R$65FB if its drawer is not open.
  $69B2,$02 Empty the slot.
  $69B4,$09 Call #R$7427 to show that the item is back in its drawer.
  $69BD,$04 Call #R$6A18.
  $69C1,$04 Draw the item in the drawer.
  $69C5,$09 Clear its slot in the duffel bag.
  $69CE,$03 Jump to #R$65FB.

c $69D1 Reveal Hidden Money
@ $69D1 label=Reveal_Hidden_Money
D $69D1 Uncovers the money which is hidden in the room. The duffel bag has to
. be taken first.
  $69D1,$08 Jump to #R$6047 if the duffel bag has not been taken.
  $69D9,$05 Jump to #R$6047 if the money has already been uncovered.
  $69DE,$02 Set bit 0, to show that it has been uncovered.
  $69E0,$08 Draw the hidden money in column #N($18), from row #N$12.
  $69E8,$05 Call #R$7680 to draw scene number #N$20.
  $69ED,$03 Jump to #R$6047.

c $69F0 Take Hidden Money
@ $69F0 label=Take_Hidden_Money
D $69F0 Takes the hidden money, which can only be done once.
  $69F0,$08 Jump to #R$6047 if the money has not been uncovered.
  $69F8,$08 Jump to #R$6047 if it has already been taken.
  $6A00,$02 Set bit 0, to show that it has been taken.
  $6A02,$08 Draw the empty hiding place over it.
  $6A0A,$0B Add two hundred dollars to the money.
  $6A15,$03 Jump to #R$6047.

c $6A18 Find Drawer Item Position
@ $6A18 label=Find_Drawer_Item_Position
D $6A18 Finds where an item is drawn in its drawer.
R $6A18 A Item number
R $6A18 O:D Column
R $6A18 O:E Row
  $6A18,$03 The first item of the left drawer is in column #N($01), from row
. #N$13.
  $6A1B,$02 Work out the place of the item, counting from one.
  $6A1D,$04 Jump to #R$6A23 if it is in the left drawer.
  $6A21,$02 The right drawer is two columns further across.
N $6A23 Move along the drawer until the place for this item is reached.
@ $6A23 label=Find_Drawer_Item_Position_Loop
  $6A23,$02 Return if this is the right place.
  $6A25,$03 Move across by three columns.
  $6A28,$02 Jump to #R$6A23.

c $6A2A Check Drawer Open
@ $6A2A label=Check_Drawer_Open
D $6A2A Checks whether the drawer which an item belongs in is open.
R $6A2A A Item number
R $6A2A O:F Zero flag set if the drawer is not open
  $6A2A,$02 See which drawer the item belongs in.
  $6A2C,$03 Fetch the flags for the drawers.
  $6A2F,$02 Jump to #R$6A34 if it belongs in the right drawer.
  $6A31,$02 Return with the zero flag set if the left drawer is not open.
  $6A33,$01 Return.
N $6A34 This item is in the right drawer.
@ $6A34 label=Check_Drawer_Open_Right
  $6A34,$02 Return with the zero flag set if the right drawer is not open.
  $6A36,$01 Return.

c $6A37 Get Drawer Item Number
@ $6A37 label=Get_Drawer_Item_Number
D $6A37 Converts the position of the pointer into the number of an item in a
. drawer.
R $6A37 O:A Group of three columns which the pointer is in, counting from zero
  $6A37,$05 Fetch the column of the pointer.
  $6A3C,$07 Each item takes up three columns, so divide the column by three.
  $6A43,$01 Return.

c $6A44 Draw Resident
@ $6A44 label=Draw_Resident
D $6A44 Draws the person who lives on this floor. Their face is made of three
. pictures, which are chosen using the floor number.
N $6A44 The top of the face depends on how high up the building the player is.
  $6A44,$03 Fetch the floor number.
  $6A47,$03 Point #REGhl at the first picture, at #R$80BB.
  $6A4A,$04 Jump to #R$6A56 if the floor is below number #N$08.
  $6A4E,$02 Move to the second picture.
  $6A50,$04 Jump to #R$6A56 if the floor is below number #N$0C.
  $6A54,$02 Move to the third picture.
N $6A56 Draw the top of the face.
@ $6A56 label=Draw_Resident_Draw_Top
  $6A56,$06 Draw the picture in column #N($0A), from row #N$09.
N $6A5C The bottom of the face is different for odd and even floors.
  $6A5C,$03 Point #REGhl at the first picture for the bottom of the face.
  $6A5F,$07 Jump to #R$6A68 if the floor number is even.
  $6A66,$02 Move to the second picture.
N $6A68 Draw the bottom of the face.
@ $6A68 label=Draw_Resident_Draw_Bottom
  $6A68,$06 Draw the picture in column #N($0A), from row #N$10.
N $6A6E The middle of the face changes every two floors.
  $6A6E,$03 Point #REGhl at the first picture for the middle of the face.
  $6A71,$07 Jump to #R$6A7A if bit 1 of the floor number is clear.
  $6A78,$02 Move to the second picture.
N $6A7A Draw the middle of the face.
@ $6A7A label=Draw_Resident_Draw_Middle
  $6A7A,$06 Draw the picture in column #N($0A), from row #N$0D.
  $6A80,$01 Return.

c $6A81 Draw Sprite
@ $6A81 label=Draw_Sprite
D $6A81 Draws sprite number #REGa at the position in #REGde.
R $6A81 A Sprite number
R $6A81 D Column
R $6A81 E Row
E $6A81 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6B3C }
. { #INHERITANCE3,$6CAA }
. LIST#
  $6A81,$04 Stash the registers on the stack.
  $6A85,$09 Point #REGhl at the entry for this sprite in #R$7F97. Each entry
. is four bytes.
  $6A8E,$02 Jump to #R$6A94.

c $6A90 Draw Listed Picture
@ $6A90 label=Draw_Listed_Picture
D $6A90 Draws the picture whose offset is at #REGhl, keeping the pointer on
. top of it.
R $6A90 D Column
R $6A90 E Row
R $6A90 HL Address of the offset of the picture
E $6A90 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6B4A }
. { #INHERITANCE3,$6CBF }
. LIST#
  $6A90,$04 Stash the registers on the stack.
N $6A94 The rest is the same for a sprite and for any other picture.
@ $6A94 label=Draw_Listed_Picture_Draw
  $6A94,$07 Swap the column and the row, then store them as the drawing
. position.
  $6A9B,$03 Fetch the offset of the picture.
  $6A9E,$04 Add the base address for pictures from *#R$5C90.
  $6AA2,$05 Call #R$7613, keeping the address of the picture.
  $6AA7,$03 Call #R$76E1.
  $6AAA,$03 Call #R$761E.
  $6AAD,$04 Restore the registers from the stack.
  $6AB1,$01 Return.

c $6AB2 Restore Previous Scene
@ $6AB2 label=Restore_Previous_Scene
D $6AB2 Goes back to the scene number, and the two values which go with it,
. which were saved when the scene last changed.
E $6AB2 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6B64 }
. LIST#
  $6AB2,$06 Copy the first saved value from *#R$5C6D to *#R$5C6B.
  $6AB8,$06 Copy the saved scene number from *#R$5C4E to *#R$5C4C.
  $6ABE,$06 Copy the second saved value from *#R$5C65 to *#R$5C63.
  $6AC4,$01 Return.

c $6AC5 Set Up Floor Doors
@ $6AC5 label=Set_Up_Floor_Doors
D $6AC5 Chooses which doors on this floor can be opened, and which have
. somebody at home, using #R$5C96.
N $6AC5 Set every door back to having nobody in. The counter is too high, so
. this also covers the first seven entries of the table after this one.
  $6AC5,$03 Point #REGhl at the exit destinations for this floor.
  $6AC8,$02 Set a counter in #REGb for #N$22 entries.
N $6ACA Look for the doors which were changed on the last floor.
@ $6ACA label=Set_Up_Floor_Doors_Loop
  $6ACA,$01 Fetch the low byte of the destination.
  $6ACB,$02,b$01 Keep only the exit type.
  $6ACD,$04 Jump to #R$6ADB if this is less than #N$06.
  $6AD1,$04 Jump to #R$6ADB if this is #N$08 or more.
  $6AD5,$01 Fetch the low byte again.
  $6AD6,$02,b$01 Keep only the position.
  $6AD8,$02,b$01 Use exit type #N$05.
  $6ADA,$01 Store the new value.
N $6ADB Move on to the next destination.
@ $6ADB label=Set_Up_Floor_Doors_Next_Entry
  $6ADB,$04 Move to the next entry.
  $6ADF,$02 Decrease the counter and loop back to #R$6ACA until it is zero.
N $6AE1 Choose two of the doors, using a number for each floor.
  $6AE1,$09 Fetch the number for this floor from #R$5C96.
  $6AEA,$02,b$01 Keep only bits 0-2.
  $6AEC,$02 Add one, and use this to count the doors up to the one with a
. table inside.
  $6AEE,$02 Add five to the number.
  $6AF0,$02,b$01 Keep only bits 0-2.
  $6AF2,$02 Add one, and use this to count the doors up to the one with
. somebody at home.
  $6AF4,$03 Point #REGhl at the exit destinations for this floor.
  $6AF7,$02 Set a counter in #REGb for #N$22 entries.
N $6AF9 Look for the two doors which were chosen.
@ $6AF9 label=Set_Up_Floor_Doors_Choose_Loop
  $6AF9,$01 Stash the counter on the stack.
  $6AFA,$01 Fetch the low byte of the destination.
  $6AFB,$02,b$01 Keep only the exit type.
  $6AFD,$04 Jump to #R$6B15 unless this is a door.
  $6B01,$03 Jump to #R$6B0C unless this is the door with a table inside.
  $6B04,$01 Fetch the low byte again.
  $6B05,$02,b$01 Keep only the position.
  $6B07,$02,b$01 Use exit type #N$06.
  $6B09,$01 Store the new value.
  $6B0A,$02 Jump to #R$6B15.
N $6B0C This is not the door with the table inside, so see whether it is the
. other one.
@ $6B0C label=Set_Up_Floor_Doors_Check_Resident
  $6B0C,$03 Jump to #R$6B15 unless this is the door with somebody at home.
  $6B0F,$01 Fetch the low byte again.
  $6B10,$02,b$01 Keep only the position.
  $6B12,$02,b$01 Use exit type #N$07.
  $6B14,$01 Store the new value.
N $6B15 Move on to the next destination.
@ $6B15 label=Set_Up_Floor_Doors_Choose_Next
  $6B15,$04 Move to the next entry.
  $6B19,$01 Restore the counter from the stack.
  $6B1A,$02 Decrease the counter and loop back to #R$6AF9 until it is zero.
  $6B1C,$01 Return.

c $6B1D Check Taxi
@ $6B1D label=Check_Taxi
D $6B1D Ends the game if the taxi has not been called.
  $6B1D,$07 Jump to #R$6B77 if the taxi has not been called.
  $6B24,$03 Jump to #R$6047.

c $6B27 Pay Taxi Driver
@ $6B27 label=Pay_Taxi_Driver
D $6B27 Pays the taxi driver to go to the airport, if there is enough money.
  $6B27,$08 Jump to #R$6047 if the taxi has not been called.
  $6B2F,$09 The price is fifty dollars.
  $6B38,$02 Jump to #R$6B4F if there is enough money.
  $6B3A,$05 Call #R$7348 to show #R$8407.
  $6B3F,$08 Wait for a while, keeping the value of #REGhl.
  $6B47,$05 Call #R$7489 to clear window #N$01.
  $6B4C,$03 Jump to #R$6047.
N $6B4F The player can pay, so set off. The taxi only gets there if there is
. enough time.
@ $6B4F label=Pay_Taxi_Driver_Leave
  $6B4F,$09 Take fifty dollars.
  $6B58,$05 Set bit 3 of *#R$5C34, to show that the player is in the taxi.
  $6B5D,$07 Jump to #R$6BB3 if it is before 11:17.
  $6B64,$02 Choose #R$84C0.
  $6B66,$02 Jump to #R$6B81.

c $6B68 Ride Bicycle
@ $6B68 label=Ride_Bicycle
D $6B68 Rides to the airport, which takes too long if it is late. This is
. followed by each way the game can end.
  $6B68,$07 Jump to #R$6BB3 if it is before 11:15, as the bicycle is slower
. than the taxi.
  $6B6F,$02 Choose #R$847A.
  $6B71,$02 Jump to #R$6B81.
N $6B73 The plane has left without the player.
@ $6B73 label=End_Game_Missed_Plane
  $6B73,$02 Choose #R$8421.
  $6B75,$02 Jump to #R$6B81.
N $6B77 The player has been arrested.
@ $6B77 label=End_Game_No_Taxi
  $6B77,$02 Choose #R$84EB.
  $6B79,$02 Jump to #R$6B81.
N $6B7B One of the characters takes the player to the airport.
@ $6B7B label=End_Game_Caught_By_Character
  $6B7B,$02 Choose #R$8537, although this is not used.
  $6B7D,$02 Jump to #R$6BB3.
N $6B7F The lift has gone higher than the building.
@ $6B7F label=End_Game_Unfinished_Floor
  $6B7F,$02 Choose #R$843C.
N $6B81 Show the message for this ending, then start again.
@ $6B81 label=End_Game_Show_Message
  $6B81,$01 Stash the message number on the stack.
  $6B82,$05 Call #R$7489 to clear window #N$00.
  $6B87,$05 Call #R$7680 to draw scene number #N$19.
  $6B8C,$01 Restore the message number from the stack.
  $6B8D,$04 Call #R$7348.
  $6B91,$03 Call #R$7613.
  $6B94,$08 Wait for a while, keeping the value of #REGhl.
  $6B9C,$05 Call #R$7348 to show #R$8593.
  $6BA1,$03 Call #R$7613.
N $6BA4 Wait for the player to start again.
@ $6BA4 label=End_Game_Wait_For_Space
  $6BA4,$03 Call #R$7AA1.
  $6BA7,$04 Jump back to #R$6BA4 unless SPACE was pressed.
N $6BAB Start a new game without loading anything.
@ $6BAB label=End_Game_Restart
  $6BAB,$03 Jump to #R$5E62.
N $6BAE The player reached the airport without everything that is needed.
@ $6BAE label=End_Game_Forgot_Something
  $6BAE,$02 Choose #R$850C.
  $6BB0,$03 Jump to #R$6B81.
N $6BB3 The player has to have the duffel bag and the passport.
@ $6BB3 label=Reach_Airport
  $6BB3,$05 Call #R$7489 to clear window #N$01.
  $6BB8,$07 Jump to #R$6BAE if the passport is still in its drawer.
  $6BBF,$07 Jump to #R$6BAE if the duffel bag has not been taken.
  $6BC6,$05 Call #R$7680 to draw the way to the airport.
  $6BCB,$07 Jump to #R$6BEA if the player did not take the taxi.
  $6BD2,$08 Draw the front of the taxi.
  $6BDA,$08 Draw the cab of the taxi.
  $6BE2,$08 Draw the taxi driver.
N $6BEA The player has finished this part of the game.
@ $6BEA label=Reach_Airport_Show_Message
  $6BEA,$05 Call #R$7348 to show #R$8537.
  $6BEF,$03 Call #R$7613.
  $6BF2,$08 Wait for a while, keeping the value of #REGhl.
  $6BFA,$05 Call #R$7348 to show #R$8565.
N $6BFF Wait for the player to carry on or to start again.
@ $6BFF label=Reach_Airport_Wait_For_Choice
  $6BFF,$03 Call #R$7613.
  $6C02,$03 Call #R$7AA1.
  $6C05,$04 Jump to #R$6BAB if S was pressed.
  $6C09,$04 Jump back to #R$6BFF unless C was pressed.
N $6C0D Show the code, then load the next part.
  $6C0D,$05 Call #R$7348 to show #R$86E6.
  $6C12,$03 Call #R$7613.
  $6C15,$03 Call #R$6C33.
  $6C18,$05 Call #R$74E8 to print #R$8593.
  $6C1D,$03 Call #R$7AA1.
  $6C20,$05 Call #R$7489 to clear window #N$02.
  $6C25,$05 Call #R$7348 to show #R$85B0.
  $6C2A,$05 Call #R$7489 to clear window #N$03.
  $6C2F,$03 Call #R$7AA1.
  $6C32,$01 Restart the computer, so that the next part can be loaded.

c $6C33 Print Continue Code
@ $6C33 label=Print_Continue_Code
D $6C33 Creates the eight letter code which lets the player carry on in the next
. part, and prints it.
N $6C33 Set a bit in the code for each item in the duffel bag.
  $6C33,$03 Point #REGde at the first slot of the duffel bag, at #R$5C7F.
  $6C36,$03 Point #REGhl at the bytes of the code, at #R$5C35.
  $6C39,$02 Set a counter in #REGb for #N$08 slots.
N $6C3B Go through the slots, adding each item to the code.
@ $6C3B label=Print_Continue_Code_Item_Loop
  $6C3B,$01 Stash the counter on the stack.
  $6C3C,$05 Jump to #R$6C46 if this slot is empty.
  $6C41,$02,b$01 Keep only the item number.
  $6C43,$03 Call #R$7427 to add the item to the code.
N $6C46 Move on to the next slot.
@ $6C46 label=Print_Continue_Code_Next_Item
  $6C46,$01 Move to the next slot.
  $6C47,$01 Restore the counter from the stack.
  $6C48,$02 Decrease the counter and loop back to #R$6C3B until it is zero.
N $6C4A The fourth byte is the money, as a number of tens.
  $6C4A,$03 Call #R$6CA9.
  $6C4D,$09 Divide the money by ten.
  $6C56,$04 Store the result in the fourth byte of the code.
  $6C5A,$09 Divide the money by two hundred, as a check on the amount.
  $6C63,$05 Jump to #R$6C6A if the result is less than three.
  $6C68,$02 Otherwise, use three.
N $6C6A Store the check in the top two bits of the third byte.
@ $6C6A label=Print_Continue_Code_Add_Check
  $6C6A,$03 Point #REGhl at the third byte, at #R$5C35(#N$5C37).
  $6C6D,$02 Clear bit 6.
  $6C6F,$04 Jump to #R$6C75 if bit 0 of the check is clear.
  $6C73,$02 Set bit 6.
N $6C75 Put the other bit of the check in bit 7.
@ $6C75 label=Print_Continue_Code_Add_Second_Check
  $6C75,$02 Clear bit 7.
  $6C77,$04 Jump to #R$6C7D if bit 1 of the check is clear.
  $6C7B,$02 Set bit 7.
N $6C7D Turn each byte into two letters.
@ $6C7D label=Print_Continue_Code_Letters
  $6C7D,$03 Point #REGhl just before the space for the letters.
  $6C80,$03 Point #REGde at the bytes of the code, at #R$5C35.
  $6C83,$02 Set a counter in #REGb for #N$04 bytes.
N $6C85 Turn each byte of the code into two letters.
@ $6C85 label=Print_Continue_Code_Letters_Loop
  $6C85,$01 Move to the space for the first letter.
  $6C86,$01 Fetch the byte.
  $6C87,$02,b$01 Keep only the low four bits.
  $6C89,$02 Convert them to a letter from A to P.
  $6C8B,$01 Store the letter.
  $6C8C,$01 Move to the space for the second letter.
  $6C8D,$09 Move the high four bits of the byte down to bits 0-3.
  $6C96,$02 Convert them to a letter from A to P.
  $6C98,$01 Store the letter.
  $6C99,$01 Move to the next byte.
  $6C9A,$02 Decrease the counter and loop back to #R$6C85 until it is zero.
  $6C9C,$03 Write a terminator after the letters.
  $6C9F,$06 Call #R$745B to print the code.
  $6CA5,$03 Call #R$747D.
  $6CA8,$01 Return.

c $6CA9 Convert Money To Binary
@ $6CA9 label=Convert_Money_To_Binary
D $6CA9 Converts the money into binary by counting down to zero, which also
. leaves the decimal amount at zero.
E $6CA9 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$83E2 }
. LIST#
  $6CA9,$03 Start with a result of zero.
  $6CAC,$04 Point #REGix at the money, at #R$5C11.
N $6CB0 Count how many times one can be taken from the money.
@ $6CB0 label=Convert_Money_To_Binary_Loop
  $6CB0,$03 Call #R$6CBC.
  $6CB3,$02 Jump to #R$6CB8 if there was nothing left.
  $6CB5,$01 Add one to the result.
  $6CB6,$02 Jump to #R$6CB0.
N $6CB8 There is nothing left, so the count is the result.
@ $6CB8 label=Convert_Money_To_Binary_Store
  $6CB8,$03 Store the result at *#R$5C42.
  $6CBB,$01 Return.

c $6CBC Decrease Decimal Number
@ $6CBC label=Decrease_Decimal_Number
D $6CBC Takes one from a number stored as four decimal digits, unless it is
. already zero.
R $6CBC IX Address of the number
R $6CBC O:F Zero flag set if the number was already zero
  $6CBC,$08 Return with the zero flag set if the number is already zero.
  $6CC4,$07 Take one from the last two digits.
  $6CCB,$09 Take any borrow from the first two digits.
  $6CD4,$02 Reset the zero flag, to show that there was something left.
  $6CD6,$01 Return.

c $6CD7 Handle Character
@ $6CD7 label=Handle_Character
D $6CD7 Decides whether a character turns up in this scene, and lets the
. player deal with them.
  $6CD7,$09 Jump to #R$6D39 if the player is still on the floor of the last
. character.
N $6CE0 The player has changed floors, so forget about the character.
  $6CE0,$07 Show that nobody is after the player.
  $6CE7,$07 Jump to #R$6CF9 if no character was on the way.
  $6CEE,$06 Call #R$79B8 so that they do not arrive.
  $6CF4,$05 Reset bit 7 of *#R$5C3B, as they are not on the way any more.
N $6CF9 Nobody is on the way now.
@ $6CF9 label=Handle_Character_Forget
  $6CF9,$0F Clear the floor, the scene, the position and the direction of the
. character.
N $6D08 Characters only turn up outside the stairs and the lift.
@ $6D08 label=Handle_Character_Start_Again
  $6D08,$03 Fetch the flags at *#R$5C32.
  $6D0B,$02,b$01 Keep only bits 4-6, to start a new meeting.
  $6D0D,$03 Store the flags.
  $6D10,$05 Reset bit 4 of *#R$5C33, as nobody is with the player.
  $6D15,$05 Reset bit 0 of *#R$5C41, as the next character has not been dealt
. with.
  $6D1A,$07 Jump to #R$6D2C unless the player is facing direction number
. #N$02.
  $6D21,$07 Jump to #R$6D8E if this is scene number #N$04.
  $6D28,$04 Jump to #R$6D8E if this is scene number #N$02.
N $6D2C Go back to the main loop. If the player chose something while the
. character was here, it has already been handled.
@ $6D2C label=Handle_Character_Return
  $6D2C,$06 Return if the choice still has to be handled.
  $6D32,$02 Reset bit 2, ready for the next choice.
  $6D34,$04 Show that nothing has been chosen.
  $6D38,$01 Return.
N $6D39 The player is still on the floor of the character.
@ $6D39 label=Handle_Character_Same_Floor
  $6D39,$07 Jump to #R$6D74 if no character is on the way.
  $6D40,$09 Jump to #R$6D6D if the player has moved to another scene.
  $6D49,$07 Jump to #R$6D63 if the player has just come back to this one.
N $6D50 Ignore anything which is chosen while the character is on the way.
@ $6D50 label=Handle_Character_Check_Choice
  $6D50,$06 Jump to #R$6D8E if nothing has been chosen.
  $6D56,$06 Jump to #R$6D8E if the pointer has gone over the edge of the
. window.
  $6D5C,$05 Set bit 2 of *#R$5C3B, to ignore what was chosen.
  $6D61,$02 Jump to #R$6D8E.
N $6D63 The player has come back to the scene where the character is.
@ $6D63 label=Handle_Character_Draw
  $6D63,$03 Call #R$727E.
  $6D66,$05 Set bit 1 of *#R$5C32, so that the character arrives at once.
  $6D6B,$02 Jump to #R$6D50.
N $6D6D The player has walked away from the character.
@ $6D6D label=Handle_Character_Left_Scene
  $6D6D,$05 Set bit 0 of *#R$5C3B, to show that the player has moved away.
  $6D72,$02 Jump to #R$6D8E.
N $6D74 Nobody is on the way, so see whether somebody new can turn up.
@ $6D74 label=Handle_Character_Check_Scene
  $6D74,$09 Jump to #R$6D2C if the player has not moved since the last
. character.
  $6D7D,$05 Reset bit 1 of *#R$5C3B, as the last meeting is over.
  $6D82,$03 Jump to #R$6D08.
N $6D85 The player has attacked somebody, so nothing can be chosen.
@ $6D85 label=Handle_Character_Wait
  $6D85,$06 Wait for a moment.
  $6D8B,$03 Call #R$791F.
N $6D8E Keep the meeting going until it is over.
@ $6D8E label=Handle_Character_Meeting_Loop
  $6D8E,$07 Jump to #R$6DB6 if the meeting is over.
  $6D95,$03 Call #R$6F24.
  $6D98,$08 Jump to #R$6D2C if the character is still on the way.
  $6DA0,$04 Jump back to #R$6D85 if the player has attacked somebody.
  $6DA4,$08 Jump to #R$6D2C if the player is being taken to the airport.
  $6DAC,$08 Jump to #R$6D2C if the player has been arrested.
  $6DB4,$02 Jump to #R$6DC9.
N $6DB6 The character has gone, so see whether the game can carry on.
@ $6DB6 label=Handle_Character_Meeting_Over
  $6DB6,$03 Call #R$7372.
  $6DB9,$08 Jump to #R$6D2C if it is 11:18 or later.
  $6DC1,$08 Jump to #R$6D2C if the player has attacked somebody.
N $6DC9 Let the player do something while the character is here.
@ $6DC9 label=Handle_Character_Handle_Inputs
  $6DC9,$03 Call #R$764D.
  $6DCC,$06 Jump back to #R$6D8E if nothing has been chosen.
  $6DD2,$08 Jump to #R$6F14 if the meeting is over.
  $6DDA,$08 Jump to #R$6F14 if the character has been dealt with.
  $6DE2,$07 Jump to #R$6F14 if the pointer has gone over the edge of the
. window.
  $6DE9,$05 Call #R$77DE to find what the pointer is on, using the areas for a
. meeting.
  $6DEE,$04 Jump to #R$6F14 if it is not on anything.
  $6DF2,$01 Jump to the handler for this part of the scene.

c $6DF3 Offer Duffel Bag
@ $6DF3 label=Offer_Duffel_Bag
D $6DF3 Opens the duffel bag, so that something in it can be given to a
. character. If it has not been taken, the item being held is given.
  $6DF3,$08 Jump to #R$6E59 if the duffel bag has not been taken.
  $6DFB,$05 Set bit 6 of *#R$5C32, to show that the duffel bag is open.
  $6E00,$05 Call #R$7489 to clear window #N$04.
  $6E05,$05 Call #R$7680 to draw the inside of the duffel bag.
  $6E0A,$03 Call #R$660C.
  $6E0D,$05 Call #R$74CB to select window #N$08.
  $6E12,$03 Call #R$7613.
  $6E15,$06 Move the pointer to column #N$13 of row #N$03.
  $6E1B,$03 Call #R$761E.
  $6E1E,$03 Jump to #R$6F14.

c $6E21 Stop Offering Duffel Bag
@ $6E21 label=Stop_Offering_Duffel_Bag
D $6E21 Closes the duffel bag without giving anything to the character.
  $6E21,$08 Jump to #R$6F14 if the duffel bag is not open.
  $6E29,$03 Call #R$6E34.
  $6E2C,$05 Call #R$74CB to select window #N$05.
  $6E31,$03 Jump to #R$6F14.

c $6E34 Restore Character Scene
@ $6E34 label=Restore_Character_Scene
D $6E34 Closes the duffel bag and redraws the scene, with the character if
. they are there.
  $6E34,$05 Reset bit 6 of *#R$5C32, to show that the duffel bag is closed.
  $6E39,$03 Call #R$7613.
  $6E3C,$06 Move the pointer to the middle of the scene.
  $6E42,$05 Call #R$7489 to clear window #N$00.
  $6E47,$06 Call #R$7680 to draw the current scene.
  $6E4D,$08 Call #R$727E if the character is still here.
  $6E55,$03 Call #R$64C8.
  $6E58,$01 Return.
N $6E59 Without the duffel bag, offer the item being held.
@ $6E59 label=Offer_Held_Item
  $6E59,$05 Jump to #R$6F14 if the player is not holding anything.
  $6E5E,$03 Fetch the item being held.
  $6E61,$06 Use column #N($1D), from row #N($03), as the place to clear.
  $6E67,$02 Jump to #R$6E85.

c $6E69 Give Item To Character
@ $6E69 label=Give_Item_To_Character
D $6E69 Gives the chosen item to a character, and checks whether it is the one
. which they wanted.
  $6E69,$08 Jump to #R$6F14 if the duffel bag is not open.
  $6E71,$03 Call #R$67C9.
  $6E74,$08 Point #REGhl at the slot which the pointer is on.
  $6E7C,$03 Store the address of the slot at *#R$5C09.
  $6E7F,$06 Jump to #R$6F14 if the slot is empty.
N $6E85 See whether this is the item which the character asked for.
@ $6E85 label=Give_Item_To_Character_Check_Item
  $6E85,$02,b$01 Keep only the item number.
  $6E87,$06 Jump to #R$6EB6 unless this is what the character wants.
  $6E8D,$09 Clear the space where the item was drawn.
  $6E96,$05 Choose #R$82A0 as the next message.
  $6E9B,$07 Jump to #R$6EAE if the item came from the duffel bag.
  $6EA2,$0A Show that the player is not holding anything.
  $6EAC,$02 Jump to #R$6EB3.
N $6EAE The item came from the duffel bag.
@ $6EAE label=Give_Item_To_Character_Empty_Slot
  $6EAE,$05 Empty the slot.
N $6EB3 The character is satisfied.
@ $6EB3 label=Give_Item_To_Character_Finish
  $6EB3,$03 Jump to #R$6F00.
N $6EB6 The axe, the knife and item number #N$10 are used to attack the
. character. Nobody else takes anything which they did not ask for.
@ $6EB6 label=Give_Item_To_Character_Check_Weapon
  $6EB6,$04 Jump to #R$6EC2 if this is item number #N$10.
  $6EBA,$04 Jump to #R$6EC2 if this is the axe.
  $6EBE,$04 Jump to #R$6F14 unless this is the knife.
N $6EC2 The player has attacked the character.
@ $6EC2 label=Give_Item_To_Character_Attack
  $6EC2,$07 Jump to #R$6ED5 if this character does not let the player get away
. with it.
  $6EC9,$05 Set bit 4 of *#R$5C32, to show that the player has upset somebody.
  $6ECE,$05 Choose #R$82E7 as the next message.
  $6ED3,$02 Jump to #R$6F00.
N $6ED5 This character stops the player from leaving.
@ $6ED5 label=Give_Item_To_Character_Hold_Player
  $6ED5,$02 Set bit 4, to move on to the next message.
  $6ED7,$02 Set bit 3, to hold the player until the plane has left.
  $6ED9,$05 Choose #R$82BF as the next message.
  $6EDE,$02 Jump to #R$6F14.

c $6EE0 Pay Character
@ $6EE0 label=Pay_Character
D $6EE0 Pays a character instead of giving them the item which they want, if
. there is enough money.
  $6EE0,$07 Jump to #R$6F14 if this character does not take money.
  $6EE7,$0B Jump to #R$6F14 if there is not enough money to pay for the item.
  $6EF2,$09 Take the price of the item.
  $6EFB,$05 Choose #R$82A0 as the next message.
N $6F00 The character is satisfied, so they will not turn up again.
@ $6F00 label=Pay_Character_Finish
  $6F00,$03 Call #R$729A.
  $6F03,$05 Set bit 4 of *#R$5C3B, to move on to the next message.
  $6F08,$07 Show that nobody is after the player.
  $6F0F,$05 Set bit 0 of *#R$5C41, to show that the character has been dealt
. with.
N $6F14 Either wait for the character or go back to the main loop.
@ $6F14 label=Pay_Character_Return
  $6F14,$08 Jump to #R$6D8E if the character is still here.
  $6F1C,$05 Call #R$74CB to select window #N$03.
  $6F21,$03 Jump to #R$6D2C.

c $6F24 Update Character
@ $6F24 label=Update_Character
D $6F24 Moves a meeting with a character on to its next stage.
  $6F24,$08 Jump to #R$705E if the meeting has not started.
N $6F2C A meeting has two messages, with a pause in between.
  $6F2C,$05 Jump to #R$6F9C if this is the second message.
  $6F31,$04 Jump to #R$6F6F if the pause has started.
  $6F35,$07 Jump to #R$6F3F if the player has done something.
  $6F3C,$03 Return if the character is still waiting.
N $6F3F The first message is over, so start the pause.
@ $6F3F label=Update_Character_Start_Pause
  $6F3F,$02 Reset bit 1, so that it can be used for the pause.
  $6F41,$05 Set bit 7, to show that the pause has started.
  $6F46,$03 Call #R$733B.
  $6F49,$02 Jump to #R$6F54, over the timed task.
@ $6F4B label=Character_Wait_Task
W $6F4B,$02 Link to the next task.
W $6F4D,$02 Countdown.
W $6F4F,$02 Value used to reset the countdown.
W $6F51,$02 Handler: #R$7278.
B $6F53,$01 Enabled flag.
N $6F54 Start the timed task, which ends the wait.
@ $6F54 label=Update_Character_Add_Task
  $6F54,$06 Clear the link to the next task.
  $6F5A,$09 Set both the countdown and its reset value to #N($00C8,$04,$04).
  $6F63,$05 Enable the task.
  $6F68,$06 Call #R$799E to add the task at #R$6F4B to the list.
  $6F6E,$01 Return.
N $6F6F The first message has been shown, and the player has some time to act.
@ $6F6F label=Update_Character_Pause
  $6F6F,$03 Call #R$7372.
  $6F72,$03 Fetch the flags at *#R$5C32.
  $6F75,$07 Jump to #R$6F7F if the player has done something.
  $6F7C,$03 Return if the pause is not over.
N $6F7F The time is up, or the player has done something.
@ $6F7F label=Update_Character_End_Pause
  $6F7F,$02,b$01 Keep only bits 0 and 3-6, to show that the second message is
. next.
  $6F81,$03 Store the flags.
  $6F84,$06 Call #R$79B8 to stop the pause.
N $6F8A Show the second message, if there is one.
@ $6F8A label=Update_Character_Second_Message
  $6F8A,$05 Reset bit 4 of *#R$5C3B, ready for the next thing that the player
. does.
  $6F8F,$06 Jump to #R$6FB0 if this character has no second message.
  $6F95,$03 Call #R$7348.
  $6F98,$03 Call #R$72B9.
  $6F9B,$01 Return.
N $6F9C The second message is being shown.
@ $6F9C label=Update_Character_Check_Second_Message
  $6F9C,$07 Jump to #R$6FA6 if the player has done something.
  $6FA3,$03 Return if the second message is not over.
N $6FA6 The second message is over.
@ $6FA6 label=Update_Character_End_Second_Message
  $6FA6,$03 Call #R$733B.
  $6FA9,$07 Jump to #R$6F8A if the player has done something.
N $6FB0 The meeting is over, so do whatever this character does. Nothing
. happens if the player has dealt with them.
@ $6FB0 label=Update_Character_Check_Police
  $6FB0,$07 Jump to #R$6FC3 unless this is the police officer.
  $6FB7,$07 Jump to #R$6FC3 if they have been dealt with.
  $6FBE,$05 Set bit 1 of *#R$5C33, to show that the player has been arrested.
N $6FC3 This is not an arrest, so see whether the player is being taken to the
. airport.
@ $6FC3 label=Update_Character_Check_Rescuer
  $6FC3,$04 Jump to #R$6FF3 unless this is the character who takes the player
. to the airport.
  $6FC7,$04 Take one from the number of characters who have been finished
. with.
  $6FCB,$07 Jump to #R$701B if they have been dealt with.
  $6FD2,$05 Set bit 5 of *#R$5C32, to show that the player is being taken to
. the airport.
N $6FD7 They have brought everything which the player needs.
  $6FD7,$05 Put the passport in the last slot of the duffel bag.
  $6FDC,$05 Show that the passport is not in its drawer.
  $6FE1,$07 Show that the duffel bag has been taken, and that nothing else is
. being held.
  $6FE8,$05 Set bit 3 of *#R$5C34, to show that they are going by taxi.
  $6FED,$03 Call #R$729A.
  $6FF0,$03 Call #R$728D.
N $6FF3 The last character who does something special is the one from the
. charity.
@ $6FF3 label=Update_Character_Check_Charity
  $6FF3,$04 Jump to #R$701B unless this is the character from the charity.
  $6FF7,$07 Jump to #R$701B if they have been dealt with.
  $6FFE,$03 Call #R$729A.
  $7001,$03 Call #R$728D.
  $7004,$0B Add one hundred dollars to the money.
  $700F,$07 Show that nobody is after the player.
  $7016,$05 Set bit 4 of *#R$5C3B, to show that something has happened.
N $701B The meeting is over, so put everything back to how it was.
@ $701B label=Update_Character_End_Meeting
  $701B,$03 Fetch the flags at *#R$5C32.
  $701E,$02,b$01 Keep only bits 4-6, ready for the next meeting.
  $7020,$03 Store the flags.
  $7023,$05 Reset bit 4 of *#R$5C33, as nobody is with the player.
  $7028,$05 Set bit 1 of *#R$5C3B, to show that the meeting is over.
  $702D,$07 Jump to #R$7053 if the player has attacked somebody.
  $7034,$07 Jump to #R$7053 if the player is being taken to the airport.
  $703B,$07 Jump to #R$7053 if the player has been arrested.
  $7042,$06 Call #R$7680 to draw the current scene.
  $7048,$05 Reset bit 4 of *#R$5C34, as the character is not here any more.
  $704D,$03 Call #R$64C8.
  $7050,$03 Call #R$6E34.
N $7053 Clear the message.
@ $7053 label=Update_Character_Clear_Window
  $7053,$05 Call #R$7489 to clear window #N$01.
  $7058,$05 Call #R$74CB to select window #N$03.
  $705D,$01 Return.
N $705E No meeting has started yet, so see whether the character has arrived.
@ $705E label=Update_Character_Check_Arrival
  $705E,$05 Jump to #R$70F2 if no character is on the way.
  $7063,$03 Return if they have not arrived yet.
N $7066 The character has arrived, so start the meeting.
  $7066,$02 Set bit 3, to show that the meeting has started.
  $7068,$02,b$01 Reset bits 1 and 7.
  $706A,$03 Store the flags.
  $706D,$03 Fetch the flags at *#R$5C33.
  $7070,$02,b$01 Set bits 2, 4 and 5, to show that somebody is with the
. player, and is after them.
  $7072,$03 Store the flags.
  $7075,$05 Reset bit 7 of *#R$5C3B, as the character is not on the way any
. more.
  $707A,$05 Call #R$74CB to select window #N$05.
  $707F,$06 Call #R$79B8 to stop the timed task for the arrival.
N $7085 Make sure that the player is where the character is.
  $7085,$09 Jump to #R$70A2 if the player is still facing the same way.
  $708E,$12 Put the player back to the direction, position and floor of the
. character.
  $70A0,$02 Jump to #R$70AB.
N $70A2 The player is on the same floor, but may have moved to another scene.
@ $70A2 label=Update_Character_Check_Same_Scene
  $70A2,$09 Jump to #R$70BA if the player is still in the same scene.
N $70AB Take the player back to where the character is.
@ $70AB label=Update_Character_Draw_Scene
  $70AB,$06 Move the player to the scene of the character.
  $70B1,$06 Call #R$7680 to draw it.
  $70B7,$03 Call #R$64C8.
N $70BA The character is here, so choose what they say.
@ $70BA label=Update_Character_Draw_Character
  $70BA,$03 Call #R$727E.
  $70BD,$05 Call #R$7489 to clear window #N$01.
N $70C2 Choose the messages for this character. Only the ones who want
. something have a second message.
  $70C2,$07 Jump to #R$70CE unless this is the character from the charity.
  $70C9,$03 Use no second message, and choose #R$8304.
  $70CC,$02 Jump to #R$70E4.
N $70CE See whether this is the police officer.
@ $70CE label=Update_Character_Choose_Police_Message
  $70CE,$04 Jump to #R$70D7 unless this is the police officer.
  $70D2,$03 Use no second message, and choose #R$8364.
  $70D5,$02 Jump to #R$70E4.
N $70D7 See whether this is the character who takes the player to the airport.
@ $70D7 label=Update_Character_Choose_Rescuer_Message
  $70D7,$04 Jump to #R$70E0 unless this is the character who takes the player
. to the airport.
  $70DB,$03 Use no second message, and choose #R$8376.
  $70DE,$02 Jump to #R$70E4.
N $70E0 Every other character wants something back.
@ $70E0 label=Update_Character_Choose_Lender_Message
  $70E0,$04 Choose #R$8239, and #R$826B as the second message.
N $70E4 Show the message which was chosen, and start the time allowed for an
. answer.
@ $70E4 label=Update_Character_Show_First_Message
  $70E4,$07 Store the second message at *#R$5C62 and the first one at
. *#R$5C61.
  $70EB,$03 Call #R$7348 to show the first message.
  $70EE,$03 Call #R$72B9.
  $70F1,$01 Return.
N $70F2 Upsetting somebody is meant to bring out the police officer, as a new
. character. This never happens, because it waits for a value of #N$FF at
. *#R$5C55(#N$5C5F) which only the police officer would put there.
@ $70F2 label=Update_Character_Check_Upset
  $70F2,$07 Jump to #R$7106 if the player has not upset anybody.
  $70F9,$06 Jump to #R$7106 unless the police officer is marked as finished
. with.
  $70FF,$03 Clear this, so that the police officer can turn up.
  $7102,$04 Add one to the number of characters.
N $7106 Choose who turns up, and remember where the player is.
@ $7106 label=Update_Character_Choose_Character
  $7106,$06 Remember the floor of the player, as the place for a character to
. turn up.
  $710C,$06 Remember the direction.
  $7112,$06 Remember the scene.
  $7118,$06 Remember the position.
  $711E,$03 Call #R$71A4.
  $7121,$02 Jump to #R$712E if there is a character.
  $7123,$03 Fetch the flags at *#R$5C32.
  $7126,$02 Set bit 3.
  $7128,$02,b$01 Keep only bits 3-6.
  $712A,$03 Store the flags.
  $712D,$01 Return.
N $712E Somebody is coming, so work out what they want and what they will
. accept.
@ $712E label=Update_Character_Set_Up_Character
  $712E,$03 Call #R$72AB.
  $7131,$05 Fetch the byte after the four pictures, which holds what the
. character wants.
  $7136,$07 Clear the flags at #R$5C3B, then set bit 2 to ignore whatever was
. chosen.
  $713D,$04 Jump to #R$7143 if bit 7 is set, for a character who holds the
. player after an attack.
  $7141,$02 Set bit 6, to show that the player can get away with it.
N $7143 The next bit shows whether money is enough.
@ $7143 label=Update_Character_Check_Takes_Money
  $7143,$04 Jump to #R$7149 if bit 6 is set, for a character who does not take
. money.
  $7147,$02 Set bit 5, to show that the character takes money.
N $7149 The rest of the byte is the item which the character wants.
@ $7149 label=Update_Character_Store_Item
  $7149,$02,b$01 Keep only the number of the item which they want.
  $714B,$03 Store the item number at *#R$5C54.
  $714E,$0A Find the entry for this item in #R$7F97. Each entry is four bytes.
  $7158,$09 Fetch the price, which comes after the offset of the picture, and
. store it at *#R$5C8A.
  $7161,$03 Call #R$727E.
  $7164,$03 Fetch the position of the pointer, which is not used.
  $7167,$05 Set bit 7 of *#R$5C3B, to show that the character is on the way.
  $716C,$05 Reset bit 4 of *#R$5C33, as they are not with the player yet.
  $7171,$07 Set bits 1 and 2 of *#R$5C32, to show that they have arrived.
  $7178,$04 Jump to #R$717E if this character does not wait.
  $717C,$02 Reset bit 1, so that they arrive after a while.
N $717E Set the time which the character takes to arrive.
@ $717E label=Update_Character_Start_Arrival
  $717E,$02 Jump to #R$7189, over the timed task.
@ $7180 label=Character_Arrival_Task
W $7180,$02 Link to the next task.
W $7182,$02 Countdown.
W $7184,$02 Value used to reset the countdown.
W $7186,$02 Handler: #R$7278.
B $7188,$01 Enabled flag.
N $7189 Start the timed task for the arrival.
@ $7189 label=Update_Character_Add_Arrival_Task
  $7189,$06 Clear the link to the next task.
  $718F,$09 Set both the countdown and its reset value to #N($00C8,$04,$04).
  $7198,$05 Enable the task.
  $719D,$06 Call #R$799E to add the task at #R$7180 to the list.
  $71A3,$01 Return.

c $71A4 Choose Character
@ $71A4 label=Choose_Character
D $71A4 Finds whether there is a character on this floor, or picks one at
. random.
R $71A4 O:F Carry flag set if there is a character
  $71A4,$06 Jump to #R$71D6 if this is the ground floor, where nobody turns
. up.
  $71AA,$03 Call #R$71D8.
  $71AD,$02 Jump to #R$71C8 if somebody is already here.
  $71AF,$03 Call #R$71F1.
  $71B2,$01 Return if nobody was picked.
  $71B3,$04 Add one to the number of characters who are on a floor.
  $71B7,$0E Put this character on this floor.
N $71C5 Somebody is here.
@ $71C5 label=Choose_Character_Found
  $71C5,$02 Set the carry flag, to show that there is a character.
  $71C7,$01 Return.
N $71C8 Somebody is already on this floor, but they may have been finished with.
@ $71C8 label=Choose_Character_Check_Finished
  $71C8,$0E Jump to #R$71C5 if this character has not been finished with.
N $71D6 Nobody is here.
@ $71D6 label=Choose_Character_None
  $71D6,$01 Clear the carry flag, to show that there is nobody.
  $71D7,$01 Return.

c $71D8 Find Floor Character
@ $71D8 label=Find_Floor_Character
D $71D8 Fetches the character who is on this floor, if there is one.
R $71D8 A Floor number
R $71D8 O:F Carry flag set if there is a character
  $71D8,$08 Fetch the character on this floor from the list at #R$5C19.
  $71E0,$03 Jump to #R$71EF if there is nobody here.
  $71E3,$04 Store the character number at *#R$5C51.
  $71E7,$05 Set bit 0 of *#R$5C32, to show that they do not wait before they
. arrive.
  $71EC,$02 Set the carry flag, to show that there is a character.
  $71EE,$01 Return.
N $71EF Nobody is on this floor.
@ $71EF label=Find_Floor_Character_None
  $71EF,$01 Clear the carry flag, to show that there is nobody.
  $71F0,$01 Return.

c $71F1 Pick Random Character
@ $71F1 label=Pick_Random_Character
D $71F1 Picks a character at random who is not already on another floor.
R $71F1 O:F Carry flag set if a character was picked
  $71F1,$08 Return if every character has been finished with.
N $71F9 The refresh register is used as a random number, from #N$00 to #N$7F.
  $71F9,$06 Jump to #R$7201 if it is less than #N$78.
  $71FF,$01 Clear the carry flag, as nobody turns up this time.
  $7200,$01 Return.
N $7201 Two of the numbers stand for the character who takes the player to the
. airport.
@ $7201 label=Pick_Random_Character_Check_Rescuer
  $7201,$04 Jump to #R$7212 if the number is less than #N$76.
N $7205 There is a small chance of the character who takes the player to the
. airport.
  $7205,$06 Jump to #R$7212 if they have already been finished with.
  $720B,$05 Choose character number #N$0B.
  $7210,$02 Jump to #R$7246.
N $7212 Choose any of the other characters.
@ $7212 label=Pick_Random_Character_Choose
  $7212,$04 Fetch the number of characters.
N $7216 Keep trying until the number belongs to a character who has not been
. finished with.
@ $7216 label=Pick_Random_Character_Number_Loop
  $7216,$04 Pick a random number.
  $721A,$02,b$01 Keep only bits 0-3.
  $721C,$03 Jump back to #R$7216 if this is too high.
  $721F,$03 Store the character number at *#R$5C51.
  $7222,$0B Jump back to #R$7216 if this character has been finished with.
  $722D,$09 Jump to #R$725B if all of the characters are already on a floor.
N $7236 Make sure that this character is not on another floor.
  $7236,$02 Set a counter in #REGb for #N$11 floors.
  $7238,$04 Keep the character number in #REGc.
  $723C,$03 Point #REGhl at the first floor above the ground.
N $723F Make sure that this character is not waiting on another floor.
@ $723F label=Pick_Random_Character_Check_Floor_Loop
  $723F,$04 Jump back to #R$7212 if the character is on this floor.
  $7243,$01 Move to the next floor.
  $7244,$02 Decrease the counter and loop back to #R$723F until it is zero.
N $7246 Decide whether the character waits before they arrive.
@ $7246 label=Pick_Random_Character_Set_Arrival
  $7246,$05 Set bit 0 of *#R$5C32, for a character who does not wait before
. they arrive.
  $724B,$07 Jump to #R$7258 if this is the character from the charity.
  $7252,$04 Jump to #R$7258 if this is the character who takes the player to
. the airport.
  $7256,$02 Reset bit 0, as any other character waits first.
N $7258 A character has been picked.
@ $7258 label=Pick_Random_Character_Return
  $7258,$02 Set the carry flag, to show that there is a character.
  $725A,$01 Return.
N $725B Move the character here from whichever floor they are on.
@ $725B label=Pick_Random_Character_Move_Floor
  $725B,$02 Set a counter in #REGb for #N$11 floors.
  $725D,$04 Keep the character number in #REGc.
  $7261,$03 Point #REGhl at the first floor above the ground.
N $7264 Look for the floor which the character is on.
@ $7264 label=Pick_Random_Character_Find_Floor_Loop
  $7264,$04 Jump to #R$726B if the character is on this floor.
  $7268,$01 Move to the next floor.
  $7269,$02 Decrease the counter and loop back to #R$7264 until it is zero.
N $726B Take the character away from that floor, so that they can turn up here.
@ $726B label=Pick_Random_Character_Clear_Floor
  $726B,$02 Show that nobody is on that floor any more.
  $726D,$04 Take one from the number of characters who are on a floor.
  $7271,$05 Set bit 0 of *#R$5C32, to show that they do not wait before they
. arrive.
  $7276,$02 Jump to #R$7258.

c $7278 Flag Character Timeout
@ $7278 label=Flag_Character_Timeout
D $7278 Called when a character has waited for long enough.
  $7278,$05 Set bit 1 of *#R$5C32, to show that the time is up.
  $727D,$01 Return.

c $727E Draw Character
@ $727E label=Draw_Character
D $727E Draws the current character.
  $727E,$05 Set bit 4 of *#R$5C34, to show that the character is in the scene.
  $7283,$03 Call #R$72AB.
  $7286,$06 Draw the face in column #N($0A), from row #N$08.
  $728C,$01 Return.

c $728D Remove Floor Character
@ $728D label=Remove_Floor_Character
D $728D Removes the character from this floor.
  $728D,$0A Point #REGhl at the entry for this floor in the list at #R$5C19.
  $7297,$02 Write #N($FF), to show that nobody is here.
  $7299,$01 Return.

c $729A Retire Character
@ $729A label=Retire_Character
D $729A Marks the current character as finished with, so they do not turn up
. again.
  $729A,$0A Point #REGhl at the entry for this character in the list at
. #R$5C55.
  $72A4,$02 Write #N($FF), to show that they have been finished with.
  $72A6,$04 Add one to the number of characters who have been finished with.
  $72AA,$01 Return.

c $72AB Find Character Record
@ $72AB label=Find_Character_Record
D $72AB Points #REGhl at the record for the current character in #R$8037.
R $72AB O:HL Address of the record
  $72AB,$09 Multiply the character number by #N($0B), which is the length of a
. record.
  $72B4,$04 Point #REGhl at the record in #R$8037.
  $72B8,$01 Return.

c $72B9 Start Character Tasks
@ $72B9 label=Start_Character_Tasks
D $72B9 Starts the timed tasks which move the character's face and limit how
. long they wait.
E $72B9 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6B82 }
. { #INHERITANCE3,$6D1E }
. LIST#
  $72B9,$05 Reset bit 1 of *#R$5C32, as the character has only just started
. talking.
  $72BE,$03 Call #R$72AB.
  $72C1,$05 Store the address of the three smaller pictures at *#R$5C07.
  $72C6,$02 Jump to #R$72D1, over the timed task.
@ $72C8 label=Character_Timeout_Task
W $72C8,$02 Link to the next task.
W $72CA,$02 Countdown.
W $72CC,$02 Value used to reset the countdown.
W $72CE,$02 Handler: #R$7278.
B $72D0,$01 Enabled flag.
N $72D1 Start the timed task which ends the message.
@ $72D1 label=Start_Character_Tasks_Add_Task
  $72D1,$06 Clear the link to the next task.
  $72D7,$09 Set both the countdown and its reset value to #N($00C8,$04,$04).
  $72E0,$05 Enable the task.
  $72E5,$06 Call #R$799E to add the task at #R$72C8 to the list.
  $72EB,$02 Jump to #R$72F6, over the timed task.
@ $72ED label=Character_Face_Task
W $72ED,$02 Link to the next task.
W $72EF,$02 Countdown.
W $72F1,$02 Value used to reset the countdown.
W $72F3,$02 Handler: #R$7311.
B $72F5,$01 Enabled flag.
N $72F6 Start the timed task which moves the mouth.
@ $72F6 label=Start_Character_Tasks_Add_Face_Task
  $72F6,$06 Clear the link to the next task.
  $72FC,$09 Set both the countdown and its reset value to #N($0005,$04,$04).
  $7305,$05 Enable the task.
  $730A,$06 Call #R$799E to add the task at #R$72ED to the list.
  $7310,$01 Return.

c $7311 Animate Character
@ $7311 label=Animate_Character
D $7311 Called by the timed task at #R$72ED. Draws the character's face using
. a random picture from their record.
E $7311 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6BC0 }
. { #INHERITANCE3,$6D7C }
. LIST#
  $7311,$06 Keep the current drawing position at *#R$5C8C, as this can happen
. in the middle of drawing something else.
  $7317,$03 Fetch the address of the three pictures from *#R$5C07.
  $731A,$09 Fetch the position of the mouth, which is in the last two bytes of
. the record.
  $7323,$02 Pick a random number.
  $7325,$02,b$01 Keep only bits 0-1.
  $7327,$04 Jump to #R$732C if this is less than three.
  $732B,$01 Otherwise, use two.
N $732C Draw the picture which was chosen.
@ $732C label=Animate_Character_Draw
  $732C,$05 Point #REGhl at the picture. Each entry is two bytes.
  $7331,$03 Call #R$6A90.
  $7334,$06 Put back the previous drawing position.
  $733A,$01 Return.

c $733B Stop Character Tasks
@ $733B label=Stop_Character_Tasks
D $733B Stops both of the timed tasks used for characters.
E $733B View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6D5D }
. LIST#
  $733B,$06 Call #R$79B8 to stop the task which ends the message.
  $7341,$06 Call #R$79B8 to stop moving the mouth.
  $7347,$01 Return.

c $7348 Show Message
@ $7348 label=Show_Message
D $7348 Shows message number #REGa in its own window.
R $7348 A Message number
E $7348 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6877 }
. { #INHERITANCE3,$6B96 }
. LIST#
  $7348,$01 Stash the message number on the stack.
  $7349,$05 Call #R$7489 to clear window #N$01.
  $734E,$05 Call #R$74CB to select window #N$01.
  $7353,$03 Keep the number of the previous window at *#R$5C7E.
  $7356,$06 Set the print position to column #N$00 of row #N$14.
  $735C,$05 Set the print colours to white on black.
  $7361,$03 Call #R$7613.
  $7364,$01 Restore the message number from the stack.
  $7365,$03 Call #R$74E8.
  $7368,$03 Call #R$761E.
  $736B,$06 Call #R$74CB to select the previous window again.
  $7371,$01 Return.

c $7372 Show Clock
@ $7372 label=Show_Clock
D $7372 Prints the clock, as long as the player has taken it.
E $7372 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6BED }
. { #INHERITANCE3,$6C58 }
. LIST#
  $7372,$05 Return if the player is in their own room.
  $7377,$06 Return if the watch is still in its drawer.
  $737D,$03 Call #R$77A9.
  $7380,$01 Return.

g $7381 Drawing Flag
@ $7381 label=Drawing_Flag
D $7381 Set to #N$FF while a picture is being drawn, so that another one
. cannot be started.
  $7381,$01

g $7382 Current Window
@ $7382 label=Current_Window
D $7382 The number of the current window.
  $7382,$01

g $7383 Tile Address
@ $7383 label=Tile_Address
D $7383 The address of the tiles for the picture being drawn.
W $7383,$02

g $7385 Print Colours
@ $7385 label=Print_Colours
D $7385 The attribute byte for anything which is printed.
  $7385,$01

u $7386
  $7386,$06

g $738C Block Cell
@ $738C label=Block_Cell
D $738C Used in place of the cells of a picture, to fill a block with one
. colour.
  $738C,$01 Colours.
  $738D,$01 Tile.

b $738E Graphics: Blank Tile
@ $738E label=Graphics_Blank_Tile
D $738E The tile used to fill a block with one colour.
  $738E,$08

b $7396 Picture Paper Colours
@ $7396 label=Picture_Paper_Colours
D $7396 The paper colour for each of the sixteen colour codes used by
. pictures.
  $7396,$08
  $739E,$08

b $73A6 Picture Ink Colours
@ $73A6 label=Picture_Ink_Colours
D $73A6 The ink colour for each of the sixteen colour codes used by pictures.
  $73A6,$08
  $73AE,$08

u $73B6
  $73B6,$08

b $73BE Graphics: Pointer
@ $73BE label=Graphics_Pointer
D $73BE The picture of the pointer.
  $73BE,$01 Colours.
  $73BF,$08 Pixels.

g $73C7 Pointer Background
@ $73C7 label=Pointer_Background
D $73C7 The cell behind the pointer, which is put back when the pointer moves.
  $73C7,$01 Colours.
  $73C8,$08 Pixels.

u $73D0
  $73D0,$0B,$08

c $73DB Divide Numbers
@ $73DB label=Divide_Numbers
D $73DB Divides #REGhl by #REGde, leaving the quotient in #REGde and the
. remainder in #REGhl.
R $73DB DE Number to divide by
R $73DB HL Number to divide
R $73DB O:DE Quotient
R $73DB O:HL Remainder
E $73DB View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D09 }
. { #INHERITANCE3,$7EF7 }
. LIST#
  $73DB,$02 Stash #REGaf and #REGbc on the stack.
  $73DD,$02 Copy the number which is being divided to #REGa and #REGc.
  $73DF,$03 Clear the remainder.
  $73E2,$02 Set a counter in #REGb for #N$10 bits.
N $73E4 Move one bit at a time into the remainder, and see whether the divisor
. fits.
@ $73E4 label=Divide_Numbers_Loop
  $73E4,$03 Rotate the next bit out of the number, and the last bit of the
. result into it.
  $73E7,$02 Rotate the bit into the remainder.
  $73E9,$02 Subtract the divisor from the remainder.
  $73EB,$02 Jump to #R$73EE if it fits.
  $73ED,$01 Add the divisor back.
N $73EE Keep this bit of the result, and move on to the next.
@ $73EE label=Divide_Numbers_Next_Bit
  $73EE,$01 Flip the carry flag, so that it holds the next bit of the result.
  $73EF,$02 Decrease the counter and loop back to #R$73E4 until it is zero.
  $73F1,$03 Rotate the last bit into the result.
  $73F4,$02 Copy the result to #REGde.
  $73F6,$02 Restore #REGbc and #REGaf from the stack.
  $73F8,$01 Return.

c $73F9 Multiply Numbers
@ $73F9 label=Multiply_Numbers
D $73F9 Multiplies #REGd by #REGe, leaving the product in #REGde.
R $73F9 D First number
R $73F9 E Second number
R $73F9 O:DE Product
E $73F9 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D27 }
. { #INHERITANCE3,$7F15 }
. LIST#
  $73F9,$02 Stash #REGbc and #REGhl on the stack.
  $73FB,$04 Move the first number to #REGh, and clear #REGd and #REGl.
  $73FF,$02 Set a counter in #REGb for #N$08 bits.
N $7401 The bits of the first number move out of the top of #REGhl as the
. result moves in at the bottom.
@ $7401 label=Multiply_Numbers_Loop
  $7401,$01 Double the result, and fetch the next bit of the first number.
  $7402,$02 Jump to #R$7405 if the bit is clear.
  $7404,$01 Add the second number to the result.
N $7405 Move on to the next bit.
@ $7405 label=Multiply_Numbers_Next_Bit
  $7405,$02 Decrease the counter and loop back to #R$7401 until it is zero.
  $7407,$01 Move the result to #REGde.
  $7408,$02 Restore #REGhl and #REGbc from the stack.
  $740A,$01 Return.

c $740B Test Bit
@ $740B label=Test_Bit
D $740B Tests bit number #REGa of the bitmap at #REGhl. The carry flag holds the
. result.
R $740B A Bit number
R $740B HL Address of the flags
R $740B O:F Carry flag holds the state of the bit
E $740B View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D39 }
. { #INHERITANCE3,$7F27 }
. LIST#
  $740B,$02 Stash #REGbc and #REGhl on the stack.
  $740D,$03 Call #R$7413.
  $7410,$02 Restore #REGhl and #REGbc from the stack.
  $7412,$01 Return.

c $7413 Find Bit
@ $7413 label=Find_Bit
D $7413 Finds one bit in an array of flags. The byte is returned rotated, so
. that the bit which was asked for is in the carry flag.
R $7413 A Bit number
R $7413 HL Address of the flags
R $7413 O:C The byte, rotated right until the bit reached the carry flag
R $7413 O:F Carry flag holds the state of the bit
R $7413 O:HL Address of the byte which holds the bit
E $7413 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D41 }
. { #INHERITANCE3,$7F2F }
. LIST#
  $7413,$09 Divide the bit number by eight to find which byte it is in.
  $741C,$01 Point #REGhl at the byte.
  $741D,$01 Fetch the byte.
  $741E,$02,b$01 Keep only bits 0-2, which give the position within the byte.
  $7420,$02 Set a counter in #REGb to one more than this.
N $7422 Rotate the bit into the carry flag.
@ $7422 label=Find_Bit_Loop
  $7422,$02 Rotate the byte right by one bit.
  $7424,$02 Decrease the counter and loop back to #R$7422 until it is zero.
  $7426,$01 Return.

c $7427 Set Bit
@ $7427 label=Set_Bit
D $7427 Sets bit number #REGa of the bitmap at #REGhl.
R $7427 A Bit number
R $7427 HL Address of the flags
E $7427 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D55 }
. { #INHERITANCE3,$7F43 }
. LIST#
  $7427,$02 Stash #REGbc and #REGhl on the stack.
  $7429,$03 Call #R$7413.
  $742C,$02 Set the bit, which is now at the top of the byte.
N $742E Rotate the byte back to how it was.
@ $742E label=Set_Bit_Store
  $742E,$01 Use the position of the bit as a counter.
N $742F Other routines which have changed a bit also use this loop.
@ $742F label=Set_Bit_Loop
  $742F,$02 Rotate the byte left by one bit.
  $7431,$02 Decrease the counter and loop back to #R$742F until it is zero.
  $7433,$01 Store the byte.
  $7434,$02 Restore #REGhl and #REGbc from the stack.
  $7436,$01 Return.

c $7437 Reset Bit
@ $7437 label=Reset_Bit
D $7437 Resets bit number #REGa of the bitmap at #REGhl.
R $7437 A Bit number
R $7437 HL Address of the flags
E $7437 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D65 }
. { #INHERITANCE3,$7F53 }
. LIST#
  $7437,$02 Stash #REGbc and #REGhl on the stack.
  $7439,$03 Call #R$7413.
N $743C This is also how a bit which was set gets flipped.
@ $743C label=Reset_Bit_Clear
  $743C,$02 Reset the bit, which is now at the top of the byte.
  $743E,$02 Jump to #R$742E.

c $7440 Toggle Bit
@ $7440 label=Toggle_Bit
D $7440 Toggles bit number #REGa of the bitmap at #REGhl.
R $7440 A Bit number
R $7440 HL Address of the flags
E $7440 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D6E }
. { #INHERITANCE3,$7F5C }
. LIST#
  $7440,$02 Stash #REGbc and #REGhl on the stack.
  $7442,$03 Call #R$7413.
  $7445,$02 Jump to #R$743C if the bit is set.
  $7447,$02 Set the bit, which is now at the top of the byte.
  $7449,$02 Jump to #R$742E.

c $744B Short Delay
@ $744B label=Short_Delay
D $744B Pauses for a length of time set by #REGhl.
R $744B HL Length of the delay
E $744B View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D79 }
. { #INHERITANCE3,$7F77 }
. LIST#
  $744B,$01 Stash #REGaf on the stack.
N $744C Count down to zero.
@ $744C label=Short_Delay_Loop
  $744C,$08 Waste some time, without changing anything.
  $7454,$01 Decrease the length of the delay by one.
  $7455,$04 Loop back to #R$744C until it is zero.
  $7459,$01 Restore #REGaf from the stack.
  $745A,$01 Return.

c $745B Print String
@ $745B label=Print_String
D $745B Prints the zero-terminated string at #REGhl.
R $745B HL Address of the string
E $745B View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6D89 }
. { #INHERITANCE3,$7F87 }
. LIST#
  $745B,$02 Fetch the next character, and move the string pointer on.
  $745D,$02 Return if this is the terminator.
  $745F,$04 Jump to #R$746B unless this is a carriage return.
  $7463,$06 Move the print position back to the left-hand edge of the window.
  $7469,$02 Jump to #R$745B.
N $746B This is not a carriage return, so see whether it is a line feed.
@ $746B label=Print_String_Check_Next_Row
  $746B,$04 Jump to #R$7478 unless this is a line feed.
  $746F,$07 Move the print position down by one row.
  $7476,$02 Jump to #R$745B.
N $7478 This is not a control code, so print it.
@ $7478 label=Print_String_Character
  $7478,$03 Call #R$7565.
  $747B,$02 Jump to #R$745B.

c $747D Print Newline
@ $747D label=Print_Newline
D $747D Moves the print position to the left edge of the window, one row down.
E $747D View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6DAB }
. { #INHERITANCE3,$7FA9 }
. LIST#
  $747D,$01 Stash #REGhl on the stack.
  $747E,$03 Fetch the left-hand edge of the window.
  $7481,$04 Use it as the column of the print position.
  $7485,$02 Move the print position down by one row.
  $7487,$01 Restore #REGhl from the stack.
  $7488,$01 Return.

c $7489 Clear Window
@ $7489 label=Clear_Window
D $7489 Clears the colours of window number #REGa.
R $7489 A Window number
E $7489 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6DB7 }
. { #INHERITANCE3,$7FB5 }
. LIST#
  $7489,$03 Call #R$74BF.
  $748C,$04 Fetch the position of the top left corner.
  $7490,$04 Subtract the top row from the bottom one, to find the height of
. the window. Keep this in #REGc.
  $7494,$03 Subtract the left-hand column from the right-hand one, to find the
. width of the window. Keep this in #REGb.
  $7497,$02 The windows start two columns in from the edge of the screen.
  $7499,$03 Call #R$776A.
  $749C,$03 Point #REGhl at the attribute address (using the stack).
N $749F Only the attributes are cleared, so anything in the window is hidden
. by printing black on black.
@ $749F label=Clear_Window_Row_Loop
  $749F,$01 Keep the width of the window in #REGa.
  $74A0,$01 Stash the attribute address on the stack.
N $74A1 Clear one row of cells.
@ $74A1 label=Clear_Window_Column_Loop
  $74A1,$03 Clear this cell, and move to the next one.
  $74A4,$02 Decrease the width counter and loop back to #R$74A1 until it is
. zero.
  $74A6,$01 Reset the width counter.
  $74A7,$01 Restore the attribute address from the stack.
  $74A8,$04 Move down by one row.
  $74AC,$03 Decrease the height counter and loop back to #R$749F until it is
. zero.
  $74AF,$01 Return.

c $74B0 Define Window
@ $74B0 label=Define_Window
D $74B0 Writes new edges for window number #REGa. No code has been found which
. calls this.
R $74B0 A Window number
R $74B0 DE Bottom edge in E and right edge in D
R $74B0 HL Top edge in L and left edge in H
E $74B0 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6DDE }
. { #INHERITANCE3,$7FDE }
. LIST#
  $74B0,$02 Stash both of the corners on the stack.
  $74B2,$03 Call #R$74BF.
  $74B5,$01 Restore the first corner from the stack.
  $74B6,$04 Store the first corner.
  $74BA,$01 Restore the second corner from the stack.
  $74BB,$03 Store the second corner.
  $74BE,$01 Return.

c $74BF Find Window
@ $74BF label=Find_Window
D $74BF Points #REGhl at the edges of window number #REGa.
R $74BF A Window number
R $74BF O:HL Address of the entry for the window
E $74BF View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6DED }
. { #INHERITANCE3,$7FED }
. LIST#
  $74BF,$02 Set a counter in #REGb to one more than the window number.
  $74C1,$03 Point #REGhl one entry before the start of the table.
  $74C4,$03 Each entry is four bytes long.
N $74C7 Step through the table until the counter runs out.
@ $74C7 label=Find_Window_Loop
  $74C7,$01 Move to the next entry.
  $74C8,$02 Decrease the counter and loop back to #R$74C7 until it is zero.
  $74CA,$01 Return.

c $74CB Select Window
@ $74CB label=Select_Window
D $74CB Makes window number #REGa the current window.
R $74CB A Window number
R $74CB O:A Number of the window which was selected before
E $74CB View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6DF9 }
. { #INHERITANCE3,$7FF9 }
. LIST#
  $74CB,$01 Stash the window number on the stack.
  $74CC,$03 Point #REGhl at #R$5CA9.
  $74CF,$01 Set the zero flag if this is the first window.
N $74D0 Step through the table until the window number runs out.
@ $74D0 label=Select_Window_Loop
  $74D0,$02 Jump to #R$74D9 if this is the right entry.
  $74D2,$04 Move to the next entry.
  $74D6,$01 Take one from the window number.
  $74D7,$02 Jump to #R$74D0.
N $74D9 Make this the current window.
@ $74D9 label=Select_Window_Copy
  $74D9,$08 Copy the edges of the window to *#R$5C2E.
  $74E1,$01 Restore the window number from the stack.
  $74E2,$05 Swap the new window number with the previous one at *#R$7382,
. which is returned in #REGa.
  $74E7,$01 Return.

c $74E8 Print Message
@ $74E8 label=Print_Message
D $74E8 Prints message number #REGa, counting from one.
R $74E8 A Message number
E $74E8 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6E16 }
. { #INHERITANCE3,$8016 }
. LIST#
  $74E8,$03 Point #REGhl at the first message, at #R$8239.
  $74EB,$03 Jump to #R$74F7 if this is the one which is wanted.
  $74EE,$01 Set a counter in #REGb to the number of messages to skip.
  $74EF,$02 Every message ends with this byte.
N $74F1 Find the end of this message.
@ $74F1 label=Print_Message_Loop
  $74F1,$02 Compare the next byte with the terminator, and move on.
  $74F3,$02 Jump back to #R$74F1 if it does not match.
  $74F5,$02 Decrease the counter and loop back to #R$74F1 until it is zero.

c $74F7 Print Message Characters
@ $74F7 label=Print_Message_Characters
D $74F7 Prints the characters of a message, and acts on its control codes,
. until the terminator is reached.
R $74F7 HL Address of the message
E $74F7 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6E25 }
. { #INHERITANCE3,$8025 }
. LIST#
  $74F7,$02 Fetch the next character, and move the message pointer on.
  $74F9,$03 Return if this is the terminator.
  $74FC,$04 Jump to #R$7518 if this is a newline.
  $7500,$04 Jump to #R$751D if this sets the colour.
  $7504,$04 Jump to #R$7554 if this sets the print position.
  $7508,$04 Jump to #R$7510 if this is any other control code.
  $750C,$04 Jump to #R$7513 if this is a character which can be printed.
N $7510 Ignore this control code, along with the byte after it.
@ $7510 label=Print_Message_Characters_Skip_Code
  $7510,$01 Skip the byte after the control code.
  $7511,$02 Jump to #R$74F7.
N $7513 This is an ordinary character.
@ $7513 label=Print_Message_Characters_Print
  $7513,$03 Call #R$7565.
  $7516,$02 Jump to #R$74F7.
N $7518 Start a new line.
@ $7518 label=Print_Message_Characters_Newline
  $7518,$03 Call #R$747D.
  $751B,$02 Jump to #R$74F7.
N $751D Set the colour. Values from #N$40 to #N$47 set the ink, and values
. from #N$50 to #N$57 set the paper.
@ $751D label=Print_Message_Characters_Colour
  $751D,$01 Fetch the colour.
  $751E,$04 Jump to #R$752E if it is less than #N$40.
  $7522,$04 Jump to #R$7531 if it is an ink colour.
  $7526,$04 Jump to #R$752E if it is less than #N$50.
  $752A,$04 Jump to #R$7531 if it is a paper colour.
N $752E This is neither an ink nor a paper colour.
@ $752E label=Print_Message_Characters_Skip_Colour
  $752E,$01 Ignore the colour.
  $752F,$02 Jump to #R$74F7.
N $7531 Change the ink or the paper, and leave the other as it is.
@ $7531 label=Print_Message_Characters_Set_Colour
  $7531,$02,b$01 Keep only bits 0-2.
  $7533,$03 Modify the instruction at #R$754B to use this colour number.
  $7536,$03 Fetch the current colours from *#R$7385.
  $7539,$04 Jump to #R$7545 if this is a paper colour.
  $753D,$04 Point #REGix at the ink colours at #R$73A6.
  $7541,$02,b$01 Keep only the paper bits.
  $7543,$02 Jump to #R$754B.
N $7545 This is a paper colour, so it is the ink which has to be kept.
@ $7545 label=Print_Message_Characters_Set_Paper
  $7545,$04 Point #REGix at the paper colours at #R$7396.
  $7549,$02,b$01 Keep only the ink bits.
N $754B The offset in this instruction is the colour number from earlier.
@ $754B label=Print_Message_Characters_Store_Colour
  $754B,$03 Add the new colour.
  $754E,$03 Write the new colours to *#R$7385.
  $7551,$01 Move the message pointer on.
  $7552,$02 Jump to #R$74F7.
N $7554 Set the print position. The row and column have #N$40 and #N$41 added.
@ $7554 label=Print_Message_Characters_Position
  $7554,$04 Fetch the row and column, and move the message pointer on.
  $7558,$07 Subtract #N$4041 from them, using #REGhl.
  $755F,$03 Write the new print position to *#R$5C13.
  $7562,$01 Restore the message pointer.
  $7563,$02 Jump to #R$74F7.

c $7565 Print Character
@ $7565 label=Print_Character
D $7565 Prints the character in #REGa and moves the print position on.
R $7565 A Character to print
E $7565 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6E93 }
. { #INHERITANCE3,$8093 }
. LIST#
  $7565,$01 Stash the string pointer on the stack.
  $7566,$07 Move the print position on by one column.
  $756D,$01 The windows start two columns in from the edge of the screen.
  $756E,$04 Call #R$776A, with the position in #REGde.
  $7572,$0A Point #REGhl at the character in the ROM font. Each one is eight
. bytes long.
  $757C,$02 Set a counter in #REGb for #N$08 pixel rows.
N $757E Draw the character.
@ $757E label=Print_Character_Loop
  $757E,$02 Copy one row of the character to the screen buffer.
  $7580,$02 Move to the next row of both.
  $7582,$02 Decrease the counter and loop back to #R$757E until it is zero.
  $7584,$06 Set the colours of the cell.
  $758A,$01 Restore the string pointer from the stack.
  $758B,$01 Return.

c $758C Read Movement Keys
@ $758C label=Read_Movement_Keys
D $758C Reads the cursor keys (5, 6, 7 and 8) into #REGde, and limits the
. pointer to the current window.
R $758C O:D Number of columns to move, which is negative for left
R $758C O:E Number of rows to move, which is negative for up
E $758C View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6EBA }
. { #INHERITANCE3,$80BA }
. LIST#
  $758C,$03 Start with no movement.
N $758F Read the cursor keys, which are 5 for left, 8 for right, 7 for up and
. 6 for down.
  $758F,$04 Read from the keyboard.
  $7593,$04 Jump to #R$759A unless 5 is being pressed.
  $7597,$01 Move left by one column.
  $7598,$02 Jump to #R$75A3.
N $759A 5 is not being pressed, so check for moving right.
@ $759A label=Read_Movement_Keys_Check_Right
  $759A,$04 Read from the keyboard.
  $759E,$04 Jump to #R$75A3 unless 8 is being pressed.
  $75A2,$01 Move right by one column.
N $75A3 Check for moving up.
@ $75A3 label=Read_Movement_Keys_Check_Up
  $75A3,$04 Read from the keyboard.
  $75A7,$04 Jump to #R$75AE unless 7 is being pressed.
  $75AB,$01 Move up by one row.
  $75AC,$02 Jump to #R$75B7.
N $75AE 7 is not being pressed, so check for moving down.
@ $75AE label=Read_Movement_Keys_Check_Down
  $75AE,$04 Read from the keyboard.
  $75B2,$04 Jump to #R$75B7 unless 6 is being pressed.
  $75B6,$01 Move down by one row.
N $75B7 Do not let the pointer leave the window.
@ $75B7 label=Read_Movement_Keys_Check_Window
  $75B7,$07 Fetch the edges of the window.
  $75BE,$04 Find the new row of the pointer.
  $75C2,$04 Jump to #R$75C9 if it is above the top of the window.
  $75C6,$03 Jump to #R$75CB if it is still inside the window.
N $75C9 The pointer cannot go over the top or the bottom of the window.
@ $75C9 label=Read_Movement_Keys_Stop_Row
  $75C9,$02 Do not move up or down.
N $75CB Going over either side of the window is how the player moves to
. another scene.
@ $75CB label=Read_Movement_Keys_Check_Column
  $75CB,$04 Find the new column of the pointer.
  $75CF,$04 Jump to #R$75D7 if it is not past the left-hand edge of the
. window.
  $75D3,$02 Show that the pointer has gone over the left-hand edge.
  $75D5,$02 Jump to #R$75DB.
N $75D7 The left-hand edge is clear, so check the right-hand one.
@ $75D7 label=Read_Movement_Keys_Check_Right_Edge
  $75D7,$02 Return if it is still inside the window.
  $75D9,$02 Show that the pointer has gone over the right-hand edge.
N $75DB The pointer has gone over one side, so leave it where it is.
@ $75DB label=Read_Movement_Keys_Store_Edge
  $75DB,$03 Store the edge at *#R$5C15.
  $75DE,$02 Do not move left or right.
  $75E0,$01 Return.

c $75E1 Read Select Key
@ $75E1 label=Read_Select_Key
D $75E1 Reads the "0" key.
R $75E1 O:A Not zero if the key has just been pressed
E $75E1 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6F0F }
. { #INHERITANCE3,$810F }
. LIST#
  $75E1,$04 Read from the keyboard.
  $75E5,$02 Test the key for 0.
  $75E7,$02 Set #REGa to zero, without changing the flags.
  $75E9,$02 Jump to #R$75EF if 0 is being pressed.
  $75EB,$03 Write #N$00 to *#R$75FC, to show that the key has been released.
  $75EE,$01 Return.
N $75EF Holding the key down only counts once.
@ $75EF label=Read_Select_Key_Pressed
  $75EF,$03 Fetch the state from the last time.
  $75F2,$02,b$01 Flip it, so that the result is zero if the key was already
. being pressed.
  $75F4,$01 Stash the result on the stack.
  $75F5,$05 Write #N$FF to *#R$75FC, to show that the key is being pressed.
  $75FA,$01 Restore the result from the stack.
  $75FB,$01 Return.

g $75FC Select Key State
@ $75FC label=Select_Key_State
D $75FC Set to #N$FF while the select key is being pressed, and #N$00 when it
. has been let go.
  $75FC,$01,$08

c $75FD Move Pointer
@ $75FD label=Move_Pointer
D $75FD Moves the pointer by the column and row offsets in #REGde.
R $75FD D Number of columns to move
R $75FD E Number of rows to move
E $75FD View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6F23 }
. { #INHERITANCE3,$812B }
. LIST#
  $75FD,$03 Return if there is no movement.
  $7600,$01 Stash the movement on the stack.
  $7601,$03 Call #R$7613.
  $7604,$01 Restore the movement from the stack.
  $7605,$03 Fetch the position of the pointer.
  $7608,$03 Add the movement to the column.
  $760B,$03 Add the movement to the row.
  $760E,$03 Store the new position.
  $7611,$02 Jump to #R$761E.

c $7613 Remove Pointer
@ $7613 label=Remove_Pointer
D $7613 Swaps the pointer for the background which was behind it.
E $7613 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6F39 }
. { #INHERITANCE3,$8141 }
. LIST#
  $7613,$05 Fetch the position of the pointer, with the row in #REGd and the
. column in #REGe.
  $7618,$04 Point #REGix at whatever was saved from behind the pointer.
  $761C,$02 Jump to #R$7627.

c $761E Draw Pointer
@ $761E label=Draw_Pointer
D $761E Draws the pointer, keeping a copy of the background behind it.
E $761E View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6F44 }
. { #INHERITANCE3,$814C }
. LIST#
  $761E,$05 Fetch the position of the pointer, with the row in #REGd and the
. column in #REGe.
  $7623,$04 Point #REGix at the picture of the pointer.
N $7627 Draw one cell, saving whatever it replaces. When the pointer is being
. removed, what is saved is not used.
@ $7627 label=Draw_Pointer_Calculate_Screen_Address
  $7627,$02 The windows start two columns in from the edge of the screen.
  $7629,$03 Call #R$776A.
  $762C,$06 Save the colours which are on the screen.
  $7632,$06 Set the new colours.
  $7638,$02 Move on to the pixels.
  $763A,$01 Stash #REGbc on the stack.
  $763B,$02 Set a counter in #REGb for #N$08 pixel rows.
N $763D Draw the pointer, saving what is underneath so that it can be put back.
@ $763D label=Draw_Pointer_Loop
  $763D,$04 Save one row from the screen buffer.
  $7641,$04 Draw the new row.
  $7645,$03 Move to the next row of both.
  $7648,$02 Decrease the counter and loop back to #R$763D until it is zero.
  $764A,$01 Restore #REGbc from the stack.
  $764B,$01 Return.

g $764C Pointer Movement State
@ $764C label=Pointer_Movement_State
D $764C Flipped each time that the inputs are handled, so that the pointer
. only moves every other time.
  $764C,$01,$08

c $764D Handle Inputs
@ $764D label=Handle_Inputs
D $764D Runs the timed tasks, then reads the keys and moves the pointer.
R $764D O:F Zero flag set if nothing has been chosen
E $764D View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6F72 }
. { #INHERITANCE3,$817B }
. LIST#
  $764D,$03 Call #R$791F.
  $7650,$08 Wait for a moment, keeping the value of #REGhl.
  $7658,$04 Clear the edge which the pointer went over.
  $765C,$03 Call #R$758C.
N $765F The pointer only moves on every other call.
  $765F,$03 Fetch the toggle from #R$764C.
  $7662,$02,b$01 Flip it.
  $7664,$03 Store it again.
  $7667,$03 Call #R$75FD if it is now set.
  $766A,$06 Jump to #R$767A if the pointer has gone over the edge of the
. window.
  $7670,$03 Call #R$75E1.
  $7673,$03 Jump to #R$767A if 0 was pressed.
  $7676,$03 Write #N$00 to *#R$5C39, to show that nothing has been chosen.
  $7679,$01 Return.
N $767A The player has chosen something, or has gone over the edge of the
. window.
@ $767A label=Handle_Inputs_Chosen
  $767A,$05 Write #N$FF to *#R$5C39, to show that something has been chosen.
  $767F,$01 Return.

c $7680 Draw Scene
@ $7680 label=Draw_Scene
D $7680 Draws scene number #REGa from the table at #R$7B0A.
R $7680 A Scene number
E $7680 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6FA6 }
. { #INHERITANCE3,$81AE }
. LIST#
  $7680,$01 Add one to the scene number, so that it can be used as a counter.
  $7681,$03 Point #REGhl at #R$7B0A.
  $7684,$02 Clear the high byte of #REGde.
N $7686 Find the entry for this scene.
@ $7686 label=Draw_Scene_Find_Loop
  $7686,$01 Fetch the number of pictures in this entry.
  $7687,$03 Jump to #R$7692 if this is the right entry.
  $768A,$06 Each picture has four bytes, so skip four times as many.
  $7690,$02 Jump to #R$7686.
N $7692 The entry for this scene has been found, so draw its pictures.
@ $7692 label=Draw_Scene_Found
  $7692,$01 Stash the address of the entry on the stack.
  $7693,$03 Call #R$7613.
  $7696,$01 Restore the address of the entry from the stack.
  $7697,$01 Set a counter in #REGb for the number of pictures.
N $7698 Draw each picture in the scene.
@ $7698 label=Draw_Scene_Component_Loop
  $7698,$01 Stash the counter on the stack.
  $7699,$04 Fetch the position of the picture.
  $769D,$04 Store it as the drawing position.
  $76A1,$04 Fetch the two bytes of the offset.
  $76A5,$04 Jump to #R$76CF if this is a real picture.
N $76A9 If the first byte is less than #N($10), this is a block of one colour,
. and the second byte holds its size.
  $76A9,$03 Use the first byte as the colours of the block.
  $76AC,$01 Keep a copy of the size.
  $76AD,$07 Bits 3-7 hold the height.
  $76B4,$01 Fetch the size again.
  $76B5,$02,b$01 Keep only bits 0-2.
  $76B7,$04 Add one and double it, to find the width.
  $76BB,$01 Stash the scene pointer on the stack.
  $76BC,$06 Change the instructions at #R$770E so that the same cell is used
. every time.
  $76C2,$06 Point the routine at the blank tile at #R$738E.
  $76C8,$02 The colours come just before the tile.
  $76CA,$03 Call #R$7701.
  $76CD,$02 Jump to #R$76DA.
N $76CF This is an ordinary picture, with its size stored at the start.
@ $76CF label=Draw_Scene_Picture
  $76CF,$01 Put the offset together.
  $76D0,$01 Stash the scene pointer on the stack.
  $76D1,$06 Add the base address for pictures.
  $76D7,$03 Call #R$76E1.
N $76DA Move on to the next picture.
@ $76DA label=Draw_Scene_Next_Component
  $76DA,$02 Restore the scene pointer and the counter from the stack.
  $76DC,$02 Decrease the counter and loop back to #R$7698 until it is zero.
  $76DE,$03 Jump to #R$761E.

c $76E1 Draw Picture
@ $76E1 label=Draw_Picture
D $76E1 Draws the picture at #REGhl. Each picture has its width, its height,
. two bytes for each cell and then its tiles. The first byte of a cell holds its
. ink code in bits 4-7 and its paper code in bits 0-3, which are positions in
. the tables at #R$73A6 and #R$7396. The second byte is its tile number.
R $76E1 HL Address of the picture
E $76E1 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7007 }
. { #INHERITANCE3,$820F }
. LIST#
N $76E1 Only one picture can be drawn at a time, as the timed tasks also draw
. pictures.
  $76E1,$05 Return if a picture is already being drawn.
  $76E6,$04 Write #N$FF to *#R$7381, to show that one is being drawn now.
  $76EA,$02 Fetch the width of the picture.
  $76EC,$03 Fetch the height of the picture.
  $76EF,$01 Move on to the cells.
  $76F0,$05 Each cell has two bytes, so multiply the width by twice the
. height.
  $76F5,$01 Stash the address of the cells on the stack.
  $76F6,$04 The tiles come straight after the cells. Store their address at
. *#R$7383.
  $76FA,$06 Set the instructions at #R$770E to move on by one cell each time.
  $7700,$01 Restore the address of the cells from the stack.

c $7701 Draw Picture Rows
@ $7701 label=Draw_Picture_Rows
D $7701 Draws each row of cells in a picture.
R $7701 B Width
R $7701 C Height
R $7701 HL Address of the cells
E $7701 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7027 }
. { #INHERITANCE3,$822F }
. LIST#
  $7701,$04 Fetch the position from *#R$5C8E.
  $7705,$02 Add two columns for the left margin.
  $7707,$03 Call #R$776A.
  $770A,$01 Stash the width and the row counter on the stack.
N $770B Draw one row of cells.
@ $770B label=Draw_Picture_Rows_Cell_Loop
  $770B,$03 Call #R$7724.
  $770E,$02 Move the cell pointer on by two bytes.
  $7710,$02 Decrease the width counter and loop back to #R$770B until it is
. zero.
  $7712,$01 Restore the width and the row counter from the stack.
  $7713,$03 Decrease the row counter and jump to #R$771F if it is zero.
  $7716,$07 Move the position down by one row.
  $771D,$02 Jump to #R$7701.
N $771F The whole picture has been drawn.
@ $771F label=Draw_Picture_Rows_Finish
  $771F,$04 Write #N$00 to *#R$7381.
  $7723,$01 Return.

c $7724 Draw Picture Cell
@ $7724 label=Draw_Picture_Cell
D $7724 Draws one character cell of a picture, with its colours.
R $7724 DE Address in the screen buffer
R $7724 HL Address of the cell
R $7724 IY Address in the attribute buffer
R $7724 O:DE Address of the next cell in the screen buffer
R $7724 O:IY Address of the next cell in the attribute buffer
E $7724 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$704A }
. { #INHERITANCE3,$8252 }
. LIST#
  $7724,$03 Stash the registers on the stack.
  $7727,$01 Clear #REGa, ready to take each half of the byte.
  $7728,$05 Fetch the ink code, and change the instruction at #R$774E to look
. it up.
  $772D,$05 Fetch the paper code, and change the instruction at #R$7758 to
. look it up.
  $7732,$02 Put the byte back as it was.
  $7734,$01 Move on to the tile number.
  $7735,$03 Fetch the tile number.
  $7738,$03 Each tile is eight bytes long.
  $773B,$05 Add the address of the tiles.
  $7740,$02 Restore the screen address from the stack, and keep a copy there.
  $7742,$02 Set a counter in #REGb for #N$08 pixel rows.
N $7744 Draw the tile.
@ $7744 label=Draw_Picture_Cell_Loop
  $7744,$02 Copy one row of the tile to the screen buffer.
  $7746,$02 Move to the next row of both.
  $7748,$02 Decrease the counter and loop back to #R$7744 until it is zero.
N $774A The cell is only bright if both of its colours are. The bright bit is
. flipped in each colour, then flipped back after they have been combined.
  $774A,$07 Fetch the ink colour from #R$73A6.
  $7751,$02,b$01 Flip the bright bit.
  $7753,$01 Keep the ink colour in #REGc.
  $7754,$07 Fetch the paper colour from #R$7396.
  $775B,$02,b$01 Flip the bright bit.
  $775D,$01 Combine the two colours.
  $775E,$02,b$01 Flip the bright bit back.
  $7760,$03 Write the colours to the attribute buffer.
  $7763,$02 Move to the next cell in the attribute buffer.
  $7765,$02 Restore the screen address from the stack, and move to the next
. cell.
  $7767,$02 Restore #REGhl and #REGbc from the stack.
  $7769,$01 Return.

c $776A Calculate Screen Address
@ $776A label=Calculate_Screen_Address
D $776A Converts the row in #REGd and the column in #REGe into a screen buffer
. address in #REGde and an attribute buffer address in #REGiy.
R $776A D Row
R $776A E Column
R $776A O:DE Address in the screen buffer
R $776A O:IY Address in the attribute buffer
E $776A View the equivalent code in;
. #LIST
. { #INHERITANCE2,$708A }
. { #INHERITANCE3,$8298 }
. LIST#
  $776A,$02 Stash #REGaf and #REGhl on the stack.
N $776C Find the attribute address first. Each row is #N$20 cells.
  $776C,$08 Multiply the row by thirty-two.
  $7774,$01 Stash the position on the stack.
  $7775,$03 Add the column and the start of the attribute buffer.
  $7778,$03 Point #REGiy at the attribute address (using the stack).
  $777B,$02 Restore the position and #REGhl from the stack.
N $777D Now find which third of the screen the row is in.
  $777D,$01 Fetch the row.
  $777E,$02 Start with the top third.
  $7780,$04 Jump to #R$778E if the row is in this third.
  $7784,$02 Move to the middle third.
  $7786,$04 Jump to #R$778E if the row is in this third.
  $778A,$02 Move to the bottom third.
  $778C,$02 Subtract another #N$08 rows.
N $778E The third of the screen is known, so work out the low byte.
@ $778E label=Calculate_Screen_Address_Low
  $778E,$02 Put back the last #N$08 rows, to leave the row within this third.
  $7790,$03 Move it up to bits 5-7.
  $7793,$01 Add the column.
  $7794,$01 Store the low byte of the screen address.
  $7795,$01 Restore #REGaf from the stack.
  $7796,$01 Return.

g $7797 Leading Zero Flag
@ $7797 label=Leading_Zero_Flag
D $7797 Not zero once any digit of a number has been printed, so that zeroes
. are no longer skipped.
  $7797,$01

g $7798 Money Digits
@ $7798 label=Money_Digits
D $7798 The four digits of the money, as characters.
  $7798,$04

g $779C Money Text
@ $779C label=Money_Text
D $779C The text for the amount of money, with its position and colours.
  $779C,$07 Control codes.
  $77A3,$04 Digits.
  $77A7,$01 Dollar sign.
  $77A8,$01 Terminator.

c $77A9 Print Clock
@ $77A9 label=Print_Clock
D $77A9 Prints the time held at #R$7ADF.
E $77A9 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$70C9 }
. { #INHERITANCE3,$8425 }
. LIST#
  $77A9,$03 Point #REGde at the space for the time, in the text at #R$77CE.
  $77AC,$03 Point #REGhl at the hours, at #R$7ADF.
  $77AF,$02 The digits in the font start at this character.
  $77B1,$02 Set a counter in #REGb for the hours, the minutes and the seconds.
N $77B3 Put the digits into the text, two at a time.
@ $77B3 label=Print_Clock_Loop
  $77B3,$01 Disable interrupts, as the byte is changed while its digits are
. being read.
  $77B4,$03 Move the first digit into #REGa, and store it.
  $77B7,$01 Move on to the next space.
  $77B8,$03 Move the second digit into #REGa, and store it.
  $77BB,$02 Put the byte back as it was.
  $77BD,$02 Skip the colon in the text.
  $77BF,$01 Move on to the next byte of the clock.
  $77C0,$02 Decrease the counter and loop back to #R$77B3 until it is zero.
  $77C2,$03 Call #R$7613.
  $77C5,$06 Call #R$74F7 to print the text at #R$77CE.
  $77CB,$03 Jump to #R$761E.

g $77CE Clock Text
@ $77CE label=Clock_Text
D $77CE The text for the clock, with its position and colours.
  $77CE,$07 Control codes.
  $77D5,$08 The time.
  $77DD,$01 Terminator.

c $77DE Find Hotspot
@ $77DE label=Find_Hotspot
D $77DE Searches the hotspots for scene number #REGa in the table at #R$5CD5. If
. the pointer is inside one, #REGhl returns its handler.
R $77DE A Number of the list of areas to check
R $77DE O:A Number of the area which the pointer is on, counting from one, or zero if there is none
R $77DE O:F Zero flag set if the pointer is not on an area
R $77DE O:HL Address of the handler for the area
E $77DE View the equivalent code in;
. #LIST
. { #INHERITANCE2,$70F9 }
. { #INHERITANCE3,$82D6 }
. LIST#
  $77DE,$04 Point #REGix at #R$5CD5.
  $77E2,$03 Jump to #R$77F4 if this is the first scene.
  $77E5,$01 Set a counter in #REGb for the number of scenes to skip.
N $77E6 Skip the areas of the scenes before this one.
@ $77E6 label=Find_Hotspot_Scene_Loop
  $77E6,$03 Fetch the number of areas in this scene.
  $77E9,$02 Move on to the areas.
  $77EB,$07 Each area has six bytes, so skip six times as many.
  $77F2,$02 Decrease the counter and loop back to #R$77E6 until it is zero.
N $77F4 This is the right scene, so check each of its areas.
@ $77F4 label=Find_Hotspot_Scene_Found
  $77F4,$04 Fetch the number of areas, and keep a copy in #REGc.
  $77F8,$02 Move on to the areas.
  $77FA,$03 Each area has six bytes.
  $77FD,$03 Fetch the position of the pointer.
N $7800 See whether the pointer is inside this area.
@ $7800 label=Find_Hotspot_Loop
  $7800,$06 Jump to #R$7820 if it is to the left of the area.
  $7806,$05 Jump to #R$7820 if it is to the right of the area.
  $780B,$06 Jump to #R$7820 if it is above the area.
  $7811,$05 Jump to #R$7820 if it is below the area.
  $7816,$06 Fetch the address of the handler.
  $781C,$03 Work out the number of this area, counting from one.
  $781F,$01 Return.
N $7820 The pointer is not on this area, so try the next one.
@ $7820 label=Find_Hotspot_Next
  $7820,$02 Move to the next area.
  $7822,$02 Decrease the counter and loop back to #R$7800 until it is zero.
  $7824,$02 Return with #REGa holding zero, as the pointer is not on anything.

c $7826 Print Number
@ $7826 label=Print_Number
D $7826 Prints #REGhl as a decimal number.
R $7826 HL Number to print
E $7826 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7141 }
. { #INHERITANCE3,$831E }
. LIST#
  $7826,$04 Stash the registers on the stack.
  $782A,$02 Copy the number to #REGde.
  $782C,$04 Clear the flag at #R$7797, so that leading zeroes are not printed.
  $7830,$06 Call #R$7858 for the ten thousands.
  $7836,$06 Call #R$7858 for the thousands.
  $783C,$06 Call #R$7858 for the hundreds.
  $7842,$06 Call #R$7858 for the tens.
  $7848,$05 Set the flag, so that the last digit is always printed.
  $784D,$06 Call #R$7858 for the units.
  $7853,$04 Restore the registers from the stack.
  $7857,$01 Return.

c $7858 Print Digit
@ $7858 label=Print_Digit
D $7858 Prints one digit of a number, unless it is a zero at the start.
R $7858 BC Amount which the digit counts, as a negative number
R $7858 DE Number to print
R $7858 O:DE What is left of the number
E $7858 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7173 }
. { #INHERITANCE3,$8350 }
. LIST#
  $7858,$02 Start with the character before zero.
  $785A,$02 Copy the number to #REGhl.
N $785C Count how many times the amount can be taken from the number.
@ $785C label=Print_Digit_Loop
  $785C,$01 Move to the next digit.
  $785D,$01 Take the amount from the number, by adding a negative value.
  $785E,$02 Jump back to #R$785C if it fitted.
  $7860,$02 Undo the last subtraction.
  $7862,$01 Keep what is left in #REGde.
  $7863,$04 Jump to #R$786E unless the digit is zero.
  $7867,$01 Keep the digit in #REGb.
  $7868,$05 Return if this is a leading zero.
  $786D,$01 Fetch the digit again.
N $786E This digit has to be printed.
@ $786E label=Print_Digit_Print_Character
  $786E,$05 Set the flag, so that any more zeroes are printed.
  $7873,$01 Stash the rest of the number on the stack.
  $7874,$03 Call #R$7565.
  $7877,$01 Restore the rest of the number from the stack.
  $7878,$01 Return.

c $7879 Add Money
@ $7879 label=Add_Money
D $7879 Adds the decimal amount at #R$5C0B to the money, #REGa times.
R $7879 A Number of times to add the amount
E $7879 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7194 }
. { #INHERITANCE3,$83A3 }
. LIST#
  $7879,$01 Use the number of times to add the amount as a counter, in #REGc.
N $787A Add the whole amount each time.
@ $787A label=Add_Money_Loop
  $787A,$03 Point #REGde at the last byte of the amount, at #R$5C0B(#N$5C0C).
  $787D,$03 Point #REGhl at the last byte of the money, at #R$5C11(#N$5C12).
  $7880,$01 Clear the carry flag.
  $7881,$02 Set a counter in #REGb for #N$02 bytes.
N $7883 Add the amount, starting with the lowest digits.
@ $7883 label=Add_Money_Digits_Loop
  $7883,$04 Add two digits of the amount to the money.
  $7887,$02 Move to the next two digits of both.
  $7889,$02 Decrease the counter and loop back to #R$7883 until it is zero.
  $788B,$03 Decrease the number of times and loop back to #R$787A until it is
. zero.

c $788E Print Money
@ $788E label=Print_Money
D $788E Prints the amount of money, with spaces in place of any zeroes at the
. start.
E $788E View the equivalent code in;
. #LIST
. { #INHERITANCE2,$71A9 }
. { #INHERITANCE3,$8371 }
. LIST#
  $788E,$02 The digits in the font start at this character.
  $7890,$03 Point #REGhl at the money, at #R$5C11.
  $7893,$03 Point #REGde at the space for the digits.
  $7896,$02 Set a counter in #REGb for #N$02 bytes.
N $7898 Turn each digit into a character.
@ $7898 label=Print_Money_Digits_Loop
  $7898,$03 Move the first digit into #REGa, and store it.
  $789B,$01 Move on to the next space.
  $789C,$03 Move the second digit into #REGa, and store it.
  $789F,$01 Move on to the next space.
  $78A0,$02 Put the byte back as it was.
  $78A2,$01 Move to the next byte of the money.
  $78A3,$02 Decrease the counter and loop back to #R$7898 until it is zero.
N $78A5 Copy the digits to the text, with spaces in place of any leading
. zeroes.
  $78A5,$03 Point #REGhl at the digits.
  $78A8,$03 Point #REGde at the space in the text.
  $78AB,$02 Set a counter in #REGb for #N$03 digits, as the last one is always
. printed.
N $78AD Replace any zeroes at the start with spaces.
@ $78AD label=Print_Money_Skip_Zeroes_Loop
  $78AD,$05 Jump to #R$78B9 unless this digit is zero.
  $78B2,$03 Store a space in the text.
  $78B5,$02 Move to the next digit.
  $78B7,$02 Decrease the counter and loop back to #R$78AD until it is zero.
N $78B9 Only the digits which matter are left, so print the amount.
@ $78B9 label=Print_Money_Print
  $78B9,$06 Copy the rest of the digits to the text.
  $78BF,$03 Call #R$7613.
  $78C2,$06 Call #R$74F7 to print the text.
  $78C8,$03 Jump to #R$761E.

c $78CB Subtract Money
@ $78CB label=Subtract_Money
D $78CB Takes the amount at #R$5C77 away from the money.
E $78CB View the equivalent code in;
. #LIST
. { #INHERITANCE2,$71E1 }
. { #INHERITANCE3,$83B7 }
. LIST#
  $78CB,$03 Point #REGde at the last byte of the money, at #R$5C11(#N$5C12).
  $78CE,$03 Point #REGhl at the last byte of the cost, at #R$5C77(#N$5C78).
  $78D1,$01 Clear the carry flag.
  $78D2,$02 Set a counter in #REGb for #N$02 bytes.
N $78D4 Subtract the cost, starting with the lowest digits.
@ $78D4 label=Subtract_Money_Loop
  $78D4,$04 Subtract two digits of the cost from the money.
  $78D8,$02 Move to the next two digits of both.
  $78DA,$02 Decrease the counter and loop back to #R$78D4 until it is zero.
  $78DC,$03 Jump to #R$788E.

c $78DF Compare Money
@ $78DF label=Compare_Money
D $78DF Checks whether there is enough money to pay an amount, without
. changing either of them. Both are stored as four decimal digits.
R $78DF O:F Carry flag set if there is not enough money
E $78DF View the equivalent code in;
. #LIST
. { #INHERITANCE2,$71F5 }
. { #INHERITANCE3,$83C4 }
. LIST#
  $78DF,$02 Set a counter in #REGb for #N$02 bytes.
  $78E1,$03 Point #REGde at the last byte of the money, at #R$5C11(#N$5C12).
  $78E4,$03 Point #REGhl at the last byte of the amount, at #R$5C0F(#N$5C10).
  $78E7,$01 Clear the carry flag.
N $78E8 Subtract the amount, starting with the lowest digits. Only the carry
. flag is kept.
@ $78E8 label=Compare_Money_Loop
  $78E8,$03 Subtract two digits of the amount from the money.
  $78EB,$02 Move to the next two digits of both.
  $78ED,$02 Decrease the counter and loop back to #R$78E8 until it is zero.
  $78EF,$01 Return.

c $78F0 Install Interrupt Hook
@ $78F0 label=Install_Interrupt_Hook
D $78F0 Writes a jump to the timed tasks at #N($0038,$04,$04). This is in the
. ROM, so the write has no effect on a Spectrum. No code has been found which
. calls this.
E $78F0 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7206 }
. { #INHERITANCE3,$8445 }
. LIST#
  $78F0,$03 Call #R$7918.
  $78F3,$01 Disable interrupts.
  $78F4,$0B Save the five bytes at #N($0038,$04,$04), where the interrupt
. routine starts.
  $78FF,$0B Write a jump to #R$791F there instead.
  $790A,$01 Return.

c $790B Remove Interrupt Hook
@ $790B label=Remove_Interrupt_Hook
D $790B Reverses #R$78F0. No code has been found which calls this.
E $790B View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7221 }
. { #INHERITANCE3,$8460 }
. LIST#
  $790B,$01 Disable interrupts.
  $790C,$0B Put back the five bytes at #N($0038,$04,$04).
  $7917,$01 Return.

c $7918 Clear Tasks
@ $7918 label=Clear_Tasks
D $7918 Empties the list of timed tasks.
E $7918 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$722E }
. { #INHERITANCE3,$846D }
. LIST#
  $7918,$06 Write #N($0000,$04,$04) to *#R$79D6, so that there are no tasks.
  $791E,$01 Return.

c $791F Run Tasks
@ $791F label=Run_Tasks
D $791F Counts down each timed task in the list, and calls the handler of any
. which reach zero.
E $791F View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7235 }
. { #INHERITANCE3,$8474 }
. LIST#
  $791F,$08 Stash the registers on the stack.
  $7927,$03 Call #R$7933.
  $792A,$08 Restore the registers from the stack.
  $7932,$01 Return.

c $7933 Count Down Tasks
@ $7933 label=Count_Down_Tasks
D $7933 Counts down each timed task in the list, and calls the handler of any
. which reach zero. A handler can take longer than one interrupt, so any calls
. made in the meantime are counted and caught up with at the end.
E $7933 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7249 }
. { #INHERITANCE3,$8488 }
. LIST#
  $7933,$05 Write #N$FF to *#R$79E4.
  $7938,$06 Jump to #R$7943 if the task list is not already being worked
. through.
  $793E,$04 Add one to the number of missed calls at *#R$79E5.
  $7942,$01 Return.
N $7943 The list is free, so start working through it.
@ $7943 label=Count_Down_Tasks_Start
  $7943,$05 Write #N$FF to *#R$79E6, to show that the list is being worked
. through.
N $7948 Calls which were missed also start again from here.
@ $7948 label=Count_Down_Tasks_First
  $7948,$04 Point #REGix at the start of the task list, at #R$79D6.
N $794C Count down this task.
@ $794C label=Count_Down_Tasks_Loop
  $794C,$06 Jump to #R$797C if this task is not enabled.
  $7952,$06 Fetch the countdown.
  $7958,$01 Decrease it by one.
  $7959,$06 Store the new countdown.
  $795F,$04 Jump to #R$797C if the countdown is not zero.
N $7963 The countdown has finished, so reset it and call the handler.
  $7963,$0C Copy the reset value to the countdown.
  $796F,$06 Fetch the address of the handler.
  $7975,$02 Stash the task pointer on the stack.
  $7977,$03 Call #R$798B.
  $797A,$02 Restore the task pointer from the stack.
N $797C Move to the next task.
@ $797C label=Count_Down_Tasks_Next
  $797C,$06 Fetch the link to the next task.
  $7982,$04 Jump to #R$798C if this is the end of the list.
  $7986,$03 Point #REGix at the next task (using the stack).
  $7989,$02 Jump to #R$794C.

c $798B Call Task Handler
@ $798B label=Call_Task_Handler
D $798B Jumps to the handler of a timed task. This is followed by the end of
. #R$7933, which catches up with any missed calls.
R $798B HL Address of the handler
E $798B View the equivalent code in;
. #LIST
. { #INHERITANCE2,$72A1 }
. { #INHERITANCE3,$84E0 }
. LIST#
  $798B,$01 Jump to the handler.
N $798C The end of the list has been reached.
@ $798C label=Count_Down_Tasks_Finish
  $798C,$06 Jump to #R$7999 if no calls were missed.
  $7992,$04 Take one from the number of missed calls at *#R$79E5.
  $7996,$03 Jump to #R$7948.
N $7999 No calls were missed, so this is finished.
@ $7999 label=Count_Down_Tasks_Return
  $7999,$04 Write #N$00 to *#R$79E6, to show that the list is finished with.
  $799D,$01 Return.

c $799E Add Task
@ $799E label=Add_Task
D $799E Adds the timed task at #REGde to the list, unless it is already there.
R $799E DE Address of the task
R $799E O:F Carry flag set if the task was added
E $799E View the equivalent code in;
. #LIST
. { #INHERITANCE2,$72B4 }
. { #INHERITANCE3,$84F3 }
. LIST#
  $799E,$03 Point #REGhl at #R$79D6.
N $79A1 See whether the task is already in the list.
@ $79A1 label=Add_Task_Loop
  $79A1,$04 Jump to #R$79A8 if this is not the new task.
  $79A5,$03 Return if it is, as it cannot be added twice.
N $79A8 Look for the end of the list.
@ $79A8 label=Add_Task_Next
  $79A8,$04 Fetch the link to the next task.
  $79AC,$02 Jump to #R$79B2 if this is the end of the list.
  $79AE,$02 Move to the next task.
  $79B0,$02 Jump to #R$79A1.
N $79B2 This is the end of the list, so add the task here.
@ $79B2 label=Add_Task_Store
  $79B2,$01 Disable interrupts.
  $79B3,$03 Link the last task to the new one.
  $79B6,$01 Set the carry flag, to show that the task was added.
  $79B7,$01 Return.

c $79B8 Remove Task
@ $79B8 label=Remove_Task
D $79B8 Removes the timed task at #REGde from the list.
R $79B8 DE Address of the task
R $79B8 O:F Carry flag set if the task was removed
E $79B8 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$72CE }
. { #INHERITANCE3,$850D }
. LIST#
  $79B8,$03 Point #REGhl at #R$79D6.
N $79BB Look for the task which links to this one.
@ $79BB label=Remove_Task_Loop
  $79BB,$03 Fetch the link to the next task.
  $79BE,$03 Return if this is the end of the list, as the task was not found.
  $79C1,$08 Jump to #R$79D2 if the next task is not the one to remove.
  $79C9,$01 Move back to the start of the link.
  $79CA,$01 Swap the two addresses, to copy from the task to the link.
  $79CB,$01 Disable interrupts.
  $79CC,$04 Replace the link with the one from the task which is being
. removed.
  $79D0,$01 Set the carry flag, to show that the task was removed.
  $79D1,$01 Return.
N $79D2 This is not the one, so move along the list.
@ $79D2 label=Remove_Task_Next
  $79D2,$02 Move to the next task.
  $79D4,$02 Jump to #R$79BB.

g $79D6 Task List
@ $79D6 label=Task_List
D $79D6 The start of the list of timed tasks, with nothing in it except for
. the link.
W $79D6,$02 Link to the first task.
  $79D8,$07

g $79DF Saved Interrupt Code
@ $79DF label=Saved_Interrupt_Code
D $79DF The five bytes at #N($0038,$04,$04), where the interrupt routine
. starts. They are put back when the hook is removed.
  $79DF,$05

g $79E4 Interrupt Flag
@ $79E4 label=Interrupt_Flag
D $79E4 Set to #N$FF each time that the tasks are counted down. Nothing reads
. this.
  $79E4,$01

g $79E5 Missed Calls
@ $79E5 label=Missed_Calls
D $79E5 How many times the tasks should have been counted down while the list
. was busy.
  $79E5,$01

g $79E6 Task List Busy Flag
@ $79E6 label=Task_List_Busy_Flag
D $79E6 Set to #N$FF while the list of tasks is being worked through.
  $79E6,$01

c $79E7 Update Clock
@ $79E7 label=Update_Clock
D $79E7 Moves the clock at #R$7ADF on by one second.
E $79E7 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$72FD }
. { #INHERITANCE3,$853C }
. LIST#
  $79E7,$03 Point #REGhl at the seconds, at #R$7AE1.
  $79EA,$03 Set a counter in #REGb for the seconds and the minutes, and an
. amount to add of one in #REGc.
N $79ED Add one to the seconds, and carry on to the minutes if they reach sixty.
@ $79ED label=Update_Clock_Loop
  $79ED,$03 Add one to this part of the clock.
  $79F0,$04 Jump to #R$7A01 if it is less than sixty.
  $79F4,$02 Set it back to zero.
  $79F6,$01 Move to the next part of the clock.
  $79F7,$02 Decrease the counter and loop back to #R$79ED until it is zero.
  $79F9,$03 Add one to the hours.
  $79FC,$04 Jump to #R$7A01 if it is before midnight.
  $7A00,$01 Set the hours back to zero.
N $7A01 Nothing more has to be carried.
@ $7A01 label=Update_Clock_Store
  $7A01,$01 Store this part of the clock.
  $7A02,$01 Return.

c $7A03 Start First Timer
@ $7A03 label=Start_First_Timer
D $7A03 Starts the first of the four timers, using the timed task at #R$7A23.
. The countdown must already be set.
E $7A03 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7319 }
. { #INHERITANCE3,$8558 }
. LIST#
  $7A03,$05 Reset bit 1 of *#R$7A15, to show that the timer has not finished.
  $7A08,$06 Clear the link to the next task.
  $7A0E,$06 Call #R$799E to add the task to the list.
  $7A14,$01 Return.

g $7A15 Timer Flags
@ $7A15 label=Timer_Flags
D $7A15 Bits 1 to 4 are set when the first to fourth timers finish.
  $7A15,$02,$01

c $7A17 Finish First Timer
@ $7A17 label=Finish_First_Timer
D $7A17 Called when the first timer reaches zero.
E $7A17 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$732D }
. { #INHERITANCE3,$856C }
. LIST#
  $7A17,$06 Call #R$79B8 to take the task at #R$7A23 off the list.
  $7A1D,$05 Set bit 1 of *#R$7A15, to show that the timer has finished.
  $7A22,$01 Return.

g $7A23 First Timer Task
@ $7A23 label=First_Timer_Task
D $7A23 Added to the task list by #R$799E and counted down by #R$791F.
W $7A23,$02 Link to the next task.
W $7A25,$02 Countdown.
W $7A27,$02 Value used to reset the countdown.
W $7A29,$02 Handler: #R$7A17.
B $7A2B,$01 Enabled flag.

c $7A2C Start Second Timer
@ $7A2C label=Start_Second_Timer
D $7A2C Starts the second of the four timers, using the timed task at #R$7A4A.
. The countdown must already be set.
E $7A2C View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7342 }
. { #INHERITANCE3,$8581 }
. LIST#
  $7A2C,$05 Reset bit 2 of *#R$7A15, to show that the timer has not finished.
  $7A31,$06 Clear the link to the next task.
  $7A37,$06 Call #R$799E to add the task to the list.
  $7A3D,$01 Return.

c $7A3E Finish Second Timer
@ $7A3E label=Finish_Second_Timer
D $7A3E Called when the second timer reaches zero.
E $7A3E View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7354 }
. { #INHERITANCE3,$8593 }
. LIST#
  $7A3E,$06 Call #R$79B8 to take the task at #R$7A4A off the list.
  $7A44,$05 Set bit 2 of *#R$7A15, to show that the timer has finished.
  $7A49,$01 Return.

g $7A4A Second Timer Task
@ $7A4A label=Second_Timer_Task
D $7A4A Added to the task list by #R$799E and counted down by #R$791F.
W $7A4A,$02 Link to the next task.
W $7A4C,$02 Countdown.
W $7A4E,$02 Value used to reset the countdown.
W $7A50,$02 Handler: #R$7A3E.
B $7A52,$01 Enabled flag.

c $7A53 Start Third Timer
@ $7A53 label=Start_Third_Timer
D $7A53 Starts the third of the four timers, using the timed task at #R$7A71.
. The countdown must already be set.
E $7A53 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7369 }
. { #INHERITANCE3,$85A8 }
. LIST#
  $7A53,$05 Reset bit 3 of *#R$7A15, to show that the timer has not finished.
  $7A58,$06 Clear the link to the next task.
  $7A5E,$06 Call #R$799E to add the task to the list.
  $7A64,$01 Return.

c $7A65 Finish Third Timer
@ $7A65 label=Finish_Third_Timer
D $7A65 Called when the third timer reaches zero.
E $7A65 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$737B }
. { #INHERITANCE3,$85BA }
. LIST#
  $7A65,$06 Call #R$79B8 to take the task at #R$7A71 off the list.
  $7A6B,$05 Set bit 3 of *#R$7A15, to show that the timer has finished.
  $7A70,$01 Return.

g $7A71 Third Timer Task
@ $7A71 label=Third_Timer_Task
D $7A71 Added to the task list by #R$799E and counted down by #R$791F.
W $7A71,$02 Link to the next task.
W $7A73,$02 Countdown.
W $7A75,$02 Value used to reset the countdown.
W $7A77,$02 Handler: #R$7A65.
B $7A79,$01 Enabled flag.

c $7A7A Start Fourth Timer
@ $7A7A label=Start_Fourth_Timer
D $7A7A Starts the fourth of the four timers, using the timed task at #R$7A98.
. The countdown must already be set.
E $7A7A View the equivalent code in;
. #LIST
. { #INHERITANCE2,$7390 }
. { #INHERITANCE3,$85CF }
. LIST#
  $7A7A,$05 Reset bit 4 of *#R$7A15, to show that the timer has not finished.
  $7A7F,$06 Clear the link to the next task.
  $7A85,$06 Call #R$799E to add the task to the list.
  $7A8B,$01 Return.

c $7A8C Finish Fourth Timer
@ $7A8C label=Finish_Fourth_Timer
D $7A8C Called when the fourth timer reaches zero.
E $7A8C View the equivalent code in;
. #LIST
. { #INHERITANCE2,$73A2 }
. { #INHERITANCE3,$85E1 }
. LIST#
  $7A8C,$06 Call #R$79B8 to take the task at #R$7A98 off the list.
  $7A92,$05 Set bit 4 of *#R$7A15, to show that the timer has finished.
  $7A97,$01 Return.

g $7A98 Fourth Timer Task
@ $7A98 label=Fourth_Timer_Task
D $7A98 Added to the task list by #R$799E and counted down by #R$791F.
W $7A98,$02 Link to the next task.
W $7A9A,$02 Countdown.
W $7A9C,$02 Value used to reset the countdown.
W $7A9E,$02 Handler: #R$7A8C.
B $7AA0,$01 Enabled flag.

c $7AA1 Wait For Key
@ $7AA1 label=Wait_For_Key
D $7AA1 Waits for all keys to be released, then for a new key press.
R $7AA1 O:A Character for the key
E $7AA1 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$73B7 }
. { #INHERITANCE3,$85F6 }
. LIST#
N $7AA1 Wait until no keys are being pressed.
  $7AA1,$03 Call #R$7AAC.
  $7AA4,$02 Jump back to #R$7AA1 if a key is being pressed.
N $7AA6 Wait for a new key.
@ $7AA6 label=Wait_For_Key_Loop
  $7AA6,$03 Call #R$7AAC.
  $7AA9,$02 Jump back to #R$7AA6 if nothing is being pressed.
  $7AAB,$01 Return.

c $7AAC Scan Keyboard
@ $7AAC label=Scan_Keyboard
D $7AAC Returns the character for the key being pressed in #REGa, or zero if
. there is none.
R $7AAC O:A Character for the key, or zero if nothing is being pressed
R $7AAC O:F Zero flag set if nothing is being pressed
E $7AAC View the equivalent code in;
. #LIST
. { #INHERITANCE2,$73C2 }
. { #INHERITANCE3,$8601 }
. LIST#
  $7AAC,$01 Stash #REGbc on the stack.
  $7AAD,$03 Set a counter in #REGb for #N$08 rows of keys, and start with the
. first one in #REGc.
N $7AB0 Read one row of keys at a time, until one is being pressed.
@ $7AB0 label=Scan_Keyboard_Row_Loop
  $7AB0,$03 Read this row of keys.
  $7AB3,$02 Move on to the next row.
  $7AB5,$02,b$01 Keep only bits 0-4, which are the five keys.
  $7AB7,$02,b$01 Flip them, so that a key which is being pressed is set.
  $7AB9,$02 Jump to #R$7AC0 if any of them are being pressed.
  $7ABB,$02 Decrease the counter and loop back to #R$7AB0 until it is zero.
  $7ABD,$03 Return with #REGa holding zero, as no keys are being pressed.
N $7AC0 Work out which key it is.
@ $7AC0 label=Scan_Keyboard_Key_Found
  $7AC0,$02 Start with the first key of the row.
N $7AC2 Find which of the five keys in this row it is.
@ $7AC2 label=Scan_Keyboard_Key_Loop
  $7AC2,$01 Rotate the next key into the carry flag.
  $7AC3,$02 Jump to #R$7AC8 if this is the one.
  $7AC5,$01 Move on to the next key.
  $7AC6,$02 Jump to #R$7AC2.
N $7AC8 Turn the row and the key into a character.
@ $7AC8 label=Scan_Keyboard_Convert
  $7AC8,$04 Work out the number of the row, and keep it in #REGb.
  $7ACC,$06 Multiply it by five, and add the number of the key.
  $7AD2,$03 Change the instruction at #R$7AD9 to use this as an offset.
  $7AD5,$07 Fetch the character for this key from #R$7AE2.
  $7ADC,$02 Set the flags, and restore #REGbc from the stack.
  $7ADE,$01 Return.

g $7ADF Clock
@ $7ADF label=Clock
D $7ADF The time of day in the game, in binary coded decimal.
B $7ADF,$01 Hours.
B $7AE0,$01 Minutes.
B $7AE1,$01 Seconds.

b $7AE2 Keyboard Table
@ $7AE2 label=Keyboard_Table
D $7AE2 The character for each key, with five keys to each port. Zero means that
. the key is ignored.
  $7AE2,$05 Port #N$FE.
  $7AE7,$05 Port #N$FD.
  $7AEC,$05 Port #N$FB.
  $7AF1,$05 Port #N$F7.
  $7AF6,$05 Port #N$EF.
  $7AFB,$05 Port #N$DF.
  $7B00,$05 Port #N$BF.
  $7B05,$05 Port #N$7F.

b $7B0A Scene Table
@ $7B0A label=Scene_Table
D $7B0A The pictures and filled areas which make up each scene. Drawn by the
. routine at #R$7680.
N $7B0A Scene #N$00.
N $7B0A #UDGTABLE(default,centre)
. { #SCENE($00) }
. UDGTABLE#
  $7B0A,$01 Number of components: #N$01.
  $7B0B,$04 Draw #R$D4E4.
N $7B0F Scene #N$01.
N $7B0F #UDGTABLE(default,centre)
. { #SCENE($01) }
. UDGTABLE#
  $7B0F,$01 Number of components: #N$05.
  $7B10,$04 Filled area.
  $7B14,$04 Draw #R$FD88.
  $7B18,$04 Draw #R$FA86.
  $7B1C,$04 Draw #R$F914.
  $7B20,$04 Filled area.
N $7B24 Scene #N$02.
N $7B24 #UDGTABLE(default,centre)
. { #SCENE($02) }
. UDGTABLE#
  $7B24,$01 Number of components: #N$06.
  $7B25,$04 Filled area.
  $7B29,$04 Draw #R$F7EA.
  $7B2D,$04 Draw #R$FA86.
  $7B31,$04 Draw #R$F788.
  $7B35,$04 Draw #R$F65E.
  $7B39,$04 Filled area.
N $7B3D Scene #N$03.
N $7B3D #UDGTABLE(default,centre)
. { #SCENE($03) }
. UDGTABLE#
  $7B3D,$01 Number of components: #N$06.
  $7B3E,$04 Filled area.
  $7B42,$04 Draw #R$F7EA.
  $7B46,$04 Draw #R$FA86.
  $7B4A,$04 Draw #R$F5A4.
  $7B4E,$04 Draw #R$F65E.
  $7B52,$04 Filled area.
N $7B56 Scene #N$04.
N $7B56 #UDGTABLE(default,centre)
. { #SCENE($04) }
. UDGTABLE#
  $7B56,$01 Number of components: #N$05.
  $7B57,$04 Filled area.
  $7B5B,$04 Draw #R$F7EA.
  $7B5F,$04 Draw #R$F322.
  $7B63,$04 Draw #R$F65E.
  $7B67,$04 Filled area.
N $7B6B Scene #N$05.
N $7B6B #UDGTABLE(default,centre)
. { #SCENE($05) }
. UDGTABLE#
  $7B6B,$01 Number of components: #N$09.
  $7B6C,$04 Filled area.
  $7B70,$04 Filled area.
  $7B74,$04 Draw #R$EEB6.
  $7B78,$04 Filled area.
  $7B7C,$04 Draw #R$EE32.
  $7B80,$04 Filled area.
  $7B84,$04 Draw #R$EE84.
  $7B88,$04 Filled area.
  $7B8C,$04 Draw #R$EE08.
N $7B90 Scene #N$06.
N $7B90 #UDGTABLE(default,centre)
. { #SCENE($06) }
. UDGTABLE#
  $7B90,$01 Number of components: #N$07.
  $7B91,$04 Filled area.
  $7B95,$04 Filled area.
  $7B99,$04 Filled area.
  $7B9D,$04 Filled area.
  $7BA1,$04 Draw #R$EE84.
  $7BA5,$04 Filled area.
  $7BA9,$04 Draw #R$EE08.
N $7BAD Scene #N$07.
N $7BAD #UDGTABLE(default,centre)
. { #SCENE($07) }
. UDGTABLE#
  $7BAD,$01 Number of components: #N$07.
  $7BAE,$04 Filled area.
  $7BB2,$04 Draw #R$F7EA.
  $7BB6,$04 Draw #R$FA86.
  $7BBA,$04 Draw #R$F2EA.
  $7BBE,$04 Draw #R$F2BC.
  $7BC2,$04 Draw #R$F65E.
  $7BC6,$04 Filled area.
N $7BCA Scene #N$08.
N $7BCA #UDGTABLE(default,centre)
. { #SCENE($08) }
. UDGTABLE#
  $7BCA,$01 Number of components: #N$08.
  $7BCB,$04 Filled area.
  $7BCF,$04 Draw #R$F7EA.
  $7BD3,$04 Draw #R$FA86.
  $7BD7,$04 Draw #R$F1FA.
  $7BDB,$04 Draw #R$F788.
  $7BDF,$04 Draw #R$F194.
  $7BE3,$04 Draw #R$F65E.
  $7BE7,$04 Filled area.
N $7BEB Scene #N$09.
N $7BEB #UDGTABLE(default,centre)
. { #SCENE($09) }
. UDGTABLE#
  $7BEB,$01 Number of components: #N$07.
  $7BEC,$04 Filled area.
  $7BF0,$04 Draw #R$F032.
  $7BF4,$04 Draw #R$FA86.
  $7BF8,$04 Draw #R$F5A4.
  $7BFC,$04 Draw #R$EF08.
  $7C00,$04 Filled area.
  $7C04,$04 Draw #R$EEE8.
N $7C08 Scene #N$0A.
N $7C08 #UDGTABLE(default,centre)
. { #SCENE($0A) }
. UDGTABLE#
  $7C08,$01 Number of components: #N$07.
  $7C09,$04 Filled area.
  $7C0D,$04 Draw #R$D41A.
  $7C11,$04 Draw #R$D0A0.
  $7C15,$04 Draw #R$CDDE.
  $7C19,$04 Draw #R$CD84.
  $7C1D,$04 Draw #R$CF76.
  $7C21,$04 Filled area.
N $7C25 Scene #N$0B.
N $7C25 #UDGTABLE(default,centre)
. { #SCENE($0B) }
. UDGTABLE#
  $7C25,$01 Number of components: #N$07.
  $7C26,$04 Filled area.
  $7C2A,$04 Draw #R$D41A.
  $7C2E,$04 Draw #R$D0A0.
  $7C32,$04 Draw #R$CE4A.
  $7C36,$04 Draw #R$CE1C.
  $7C3A,$04 Draw #R$CF76.
  $7C3E,$04 Filled area.
N $7C42 Scene #N$0C.
N $7C42 #UDGTABLE(default,centre)
. { #SCENE($0C) }
. UDGTABLE#
  $7C42,$01 Number of components: #N$0B.
  $7C43,$04 Draw #R$CD2A.
  $7C47,$04 Draw #R$CD2A.
  $7C4B,$04 Draw #R$CD2A.
  $7C4F,$04 Draw #R$EEB6.
  $7C53,$04 Filled area.
  $7C57,$04 Filled area.
  $7C5B,$04 Draw #R$CD2A.
  $7C5F,$04 Draw #R$CD2A.
  $7C63,$04 Draw #R$CD2A.
  $7C67,$04 Draw #R$EE84.
  $7C6B,$04 Draw #R$E568.
N $7C6F Scene #N$0D.
N $7C6F #UDGTABLE(default,centre)
. { #SCENE($0D) }
. UDGTABLE#
  $7C6F,$01 Number of components: #N$0D.
  $7C70,$04 Draw #R$CD2A.
  $7C74,$04 Draw #R$CD2A.
  $7C78,$04 Draw #R$CD2A.
  $7C7C,$04 Draw #R$EEB6.
  $7C80,$04 Filled area.
  $7C84,$04 Filled area.
  $7C88,$04 Draw #R$E536.
  $7C8C,$04 Draw #R$E4F0.
  $7C90,$04 Draw #R$CD2A.
  $7C94,$04 Draw #R$CD2A.
  $7C98,$04 Draw #R$CD2A.
  $7C9C,$04 Draw #R$EE84.
  $7CA0,$04 Draw #R$E568.
N $7CA4 Scene #N$0E.
N $7CA4 #UDGTABLE(default,centre)
. { #SCENE($0E) }
. UDGTABLE#
  $7CA4,$01 Number of components: #N$0D.
  $7CA5,$04 Draw #R$CF1C.
  $7CA9,$04 Draw #R$CF1C.
  $7CAD,$04 Draw #R$CF1C.
  $7CB1,$04 Draw #R$EEB6.
  $7CB5,$04 Filled area.
  $7CB9,$04 Filled area.
  $7CBD,$04 Draw #R$CF1C.
  $7CC1,$04 Draw #R$CF1C.
  $7CC5,$04 Draw #R$CF1C.
  $7CC9,$04 Draw #R$EE84.
  $7CCD,$04 Draw #R$E476.
  $7CD1,$04 Draw #R$E436.
  $7CD5,$04 Draw #R$E3F8.
N $7CD9 Scene #N$0F.
N $7CD9 #UDGTABLE(default,centre)
. { #SCENE($0F) }
. UDGTABLE#
  $7CD9,$01 Number of components: #N$0E.
  $7CDA,$04 Draw #R$CF1C.
  $7CDE,$04 Draw #R$CF1C.
  $7CE2,$04 Draw #R$CF1C.
  $7CE6,$04 Draw #R$EEB6.
  $7CEA,$04 Draw #R$D0A0.
  $7CEE,$04 Draw #R$CDDE.
  $7CF2,$04 Draw #R$CD84.
  $7CF6,$04 Draw #R$CF1C.
  $7CFA,$04 Draw #R$CF1C.
  $7CFE,$04 Draw #R$CF1C.
  $7D02,$04 Draw #R$EE84.
  $7D06,$04 Draw #R$E476.
  $7D0A,$04 Draw #R$E436.
  $7D0E,$04 Draw #R$E3F8.
N $7D12 Scene #N$10.
N $7D12 #UDGTABLE(default,centre)
. { #SCENE($10) }
. UDGTABLE#
  $7D12,$01 Number of components: #N$0A.
  $7D13,$04 Draw #R$CD2A.
  $7D17,$04 Draw #R$CD2A.
  $7D1B,$04 Draw #R$CD2A.
  $7D1F,$04 Draw #R$EEB6.
  $7D23,$04 Filled area.
  $7D27,$04 Draw #R$EE32.
  $7D2B,$04 Draw #R$CD2A.
  $7D2F,$04 Draw #R$EE84.
  $7D33,$04 Draw #R$CD2A.
  $7D37,$04 Draw #R$CD2A.
N $7D3B Scene #N$11.
N $7D3B #UDGTABLE(default,centre)
. { #SCENE($11) }
. UDGTABLE#
  $7D3B,$01 Number of components: #N$0B.
  $7D3C,$04 Filled area.
  $7D40,$04 Filled area.
  $7D44,$04 Filled area.
  $7D48,$04 Draw #R$E1CA.
  $7D4C,$04 Draw #R$E19C.
  $7D50,$04 Draw #R$E178.
  $7D54,$04 Draw #R$E37C.
  $7D58,$04 Draw #R$CD2A.
  $7D5C,$04 Draw #R$EE84.
  $7D60,$04 Draw #R$CD2A.
  $7D64,$04 Draw #R$CD2A.
N $7D68 Scene #N$12.
N $7D68 #UDGTABLE(default,centre)
. { #SCENE($12) }
. UDGTABLE#
  $7D68,$01 Number of components: #N$07.
  $7D69,$04 Filled area.
  $7D6D,$04 Draw #R$E680.
  $7D71,$04 Draw #R$FD88.
  $7D75,$04 Draw #R$F322.
  $7D79,$04 Draw #R$F914.
  $7D7D,$04 Draw #R$E61A.
  $7D81,$04 Filled area.
N $7D85 Scene #N$13.
N $7D85 #UDGTABLE(default,centre)
. { #SCENE($13) }
. UDGTABLE#
  $7D85,$01 Number of components: #N$07.
  $7D86,$04 Filled area.
  $7D8A,$04 Draw #R$EC8C.
  $7D8E,$04 Draw #R$EC32.
  $7D92,$04 Filled area.
  $7D96,$04 Draw #R$EBC0.
  $7D9A,$04 Draw #R$EC32.
  $7D9E,$04 Filled area.
N $7DA2 Scene #N$14.
N $7DA2 #UDGTABLE(default,centre)
. { #SCENE($14) }
. UDGTABLE#
  $7DA2,$01 Number of components: #N$0E.
  $7DA3,$04 Filled area.
  $7DA7,$04 Draw #R$EC8C.
  $7DAB,$04 Draw #R$EC32.
  $7DAF,$04 Draw #R$E782.
  $7DB3,$04 Draw #R$E782.
  $7DB7,$04 Draw #R$E782.
  $7DBB,$04 Draw #R$E782.
  $7DBF,$04 Draw #R$E782.
  $7DC3,$04 Draw #R$E782.
  $7DC7,$04 Draw #R$E782.
  $7DCB,$04 Draw #R$E782.
  $7DCF,$04 Draw #R$E7D4.
  $7DD3,$04 Filled area.
  $7DD7,$04 Draw #R$EC8C.
N $7DDB Scene #N$15.
N $7DDB #UDGTABLE(default,centre)
. { #SCENE($15) }
. UDGTABLE#
  $7DDB,$01 Number of components: #N$07.
  $7DDC,$04 Filled area.
  $7DE0,$04 Draw #R$F7EA.
  $7DE4,$04 Draw #R$F322.
  $7DE8,$04 Draw #R$DF76.
  $7DEC,$04 Draw #R$F65E.
  $7DF0,$04 Filled area.
  $7DF4,$04 Draw #R$ED06.
N $7DF8 Scene #N$16.
N $7DF8 #UDGTABLE(default,centre)
. { #SCENE($16) }
. UDGTABLE#
  $7DF8,$01 Number of components: #N$08.
  $7DF9,$04 Filled area.
  $7DFD,$04 Filled area.
  $7E01,$04 Draw #R$EEB6.
  $7E05,$04 Filled area.
  $7E09,$04 Draw #R$EE32.
  $7E0D,$04 Draw #R$EE84.
  $7E11,$04 Filled area.
  $7E15,$04 Filled area.
N $7E19 Scene #N$17.
N $7E19 #UDGTABLE(default,centre)
. { #SCENE($17) }
. UDGTABLE#
  $7E19,$01 Number of components: #N$06.
  $7E1A,$04 Filled area.
  $7E1E,$04 Filled area.
  $7E22,$04 Draw #R$EE84.
  $7E26,$04 Draw #R$BEB2.
  $7E2A,$04 Filled area.
  $7E2E,$04 Filled area.
N $7E32 Scene #N$18.
N $7E32 #UDGTABLE(default,centre)
. { #SCENE($18) }
. UDGTABLE#
  $7E32,$01 Number of components: #N$06.
  $7E33,$04 Filled area.
  $7E37,$04 Filled area.
  $7E3B,$04 Draw #R$B7C6.
  $7E3F,$04 Draw #R$B724.
  $7E43,$04 Draw #R$E476.
  $7E47,$04 Filled area.
N $7E4B Scene #N$19.
N $7E4B #UDGTABLE(default,centre)
. { #SCENE($19) }
. UDGTABLE#
  $7E4B,$01 Number of components: #N$0E.
  $7E4C,$04 Filled area.
  $7E50,$04 Filled area.
  $7E54,$04 Filled area.
  $7E58,$04 Filled area.
  $7E5C,$04 Draw #R$DEAE.
  $7E60,$04 Draw #R$DF00.
  $7E64,$04 Draw #R$DF00.
  $7E68,$04 Draw #R$DF00.
  $7E6C,$04 Draw #R$DF00.
  $7E70,$04 Draw #R$DE38.
  $7E74,$04 Draw #R$DC4E.
  $7E78,$04 Draw #R$8E0A.
  $7E7C,$04 Draw #R$8E0A.
  $7E80,$04 Draw #R$8E0A.
N $7E84 Scene #N$1A.
N $7E84 #UDGTABLE(default,centre)
. { #SCENE($1A) }
. UDGTABLE#
  $7E84,$01 Number of components: #N$15.
  $7E85,$04 Filled area.
  $7E89,$04 Filled area.
  $7E8D,$04 Filled area.
  $7E91,$04 Filled area.
  $7E95,$04 Filled area.
  $7E99,$04 Filled area.
  $7E9D,$04 Draw #R$8B66.
  $7EA1,$04 Draw #R$8B1C.
  $7EA5,$04 Draw #R$8AAA.
  $7EA9,$04 Filled area.
  $7EAD,$04 Filled area.
  $7EB1,$04 Draw #R$8A92.
  $7EB5,$04 Draw #R$8A92.
  $7EB9,$04 Draw #R$8A92.
  $7EBD,$04 Draw #R$8A92.
  $7EC1,$04 Draw #R$8A5E.
  $7EC5,$04 Draw #R$8A5E.
  $7EC9,$04 Draw #R$8A5E.
  $7ECD,$04 Draw #R$8A5E.
  $7ED1,$04 Filled area.
  $7ED5,$04 Filled area.
N $7ED9 Scene #N$1B.
N $7ED9 #UDGTABLE(default,centre)
. { #SCENE($1B) }
. UDGTABLE#
  $7ED9,$01 Number of components: #N$07.
  $7EDA,$04 Filled area.
  $7EDE,$04 Filled area.
  $7EE2,$04 Filled area.
  $7EE6,$04 Draw #R$EE84.
  $7EEA,$04 Draw #R$C2E2.
  $7EEE,$04 Draw #R$CD84.
  $7EF2,$04 Draw #R$CD84.
N $7EF6 Scene #N$1C.
N $7EF6 #UDGTABLE(default,centre)
. { #SCENE($1C) }
. UDGTABLE#
  $7EF6,$01 Number of components: #N$0B.
  $7EF7,$04 Filled area.
  $7EFB,$04 Filled area.
  $7EFF,$04 Filled area.
  $7F03,$04 Draw #R$EE84.
  $7F07,$04 Draw #R$C39C.
  $7F0B,$04 Draw #R$C39C.
  $7F0F,$04 Draw #R$C39C.
  $7F13,$04 Draw #R$C39C.
  $7F17,$04 Draw #R$C39C.
  $7F1B,$04 Draw #R$C39C.
  $7F1F,$04 Draw #R$C39C.
N $7F23 Scene #N$1D.
N $7F23 #UDGTABLE(default,centre)
. { #SCENE($1D) }
. UDGTABLE#
  $7F23,$01 Number of components: #N$04.
  $7F24,$04 Draw #R$BDF4.
  $7F28,$04 Draw #R$BDC4.
  $7F2C,$04 Draw #R$BC18.
  $7F30,$04 Draw #R$BBB8.
N $7F34 Scene #N$1E.
N $7F34 #UDGTABLE(default,centre)
. { #SCENE($1E) }
. UDGTABLE#
  $7F34,$01 Number of components: #N$0A.
  $7F35,$04 Filled area.
  $7F39,$04 Draw #R$F7EA.
  $7F3D,$04 Draw #R$FA86.
  $7F41,$04 Draw #R$F5A4.
  $7F45,$04 Draw #R$89DC.
  $7F49,$04 Draw #R$F65E.
  $7F4D,$04 Filled area.
  $7F51,$04 Filled area.
  $7F55,$04 Filled area.
  $7F59,$04 Draw #R$ED06.
N $7F5D Scene #N$1F.
N $7F5D #UDGTABLE(default,centre)
. { #SCENE($1F) }
. UDGTABLE#
  $7F5D,$01 Number of components: #N$0D.
  $7F5E,$04 Filled area.
  $7F62,$04 Draw #R$F7EA.
  $7F66,$04 Draw #R$FA86.
  $7F6A,$04 Draw #R$F5A4.
  $7F6E,$04 Draw #R$891A.
  $7F72,$04 Draw #R$88B4.
  $7F76,$04 Draw #R$F65E.
  $7F7A,$04 Filled area.
  $7F7E,$04 Filled area.
  $7F82,$04 Filled area.
  $7F86,$04 Draw #R$E680.
  $7F8A,$04 Draw #R$8876.
  $7F8E,$04 Filled area.
N $7F92 Scene #N$20.
N $7F92 #UDGTABLE(default,centre)
. { #SCENE($20) }
. UDGTABLE#
  $7F92,$01 Number of components: #N$01.
  $7F93,$04 Filled area.

b $7F97 Sprite Table
@ $7F97 label=Sprite_Table
D $7F97 Pictures which are drawn individually. Read by the routine at #R$6A81.
W $7F97,$02 Offset to #R$CA58.
  $7F99,$02
W $7F9B,$02 Offset to #R$C9BC.
  $7F9D,$02
W $7F9F,$02 Offset to #R$C932.
  $7FA1,$02
W $7FA3,$02 Offset to #R$CA1A.
  $7FA5,$02
W $7FA7,$02 Offset to #R$C8D4.
  $7FA9,$02
W $7FAB,$02 Offset to #R$C8AA.
  $7FAD,$02
W $7FAF,$02 Offset to #R$C84C.
  $7FB1,$02
W $7FB3,$02 Offset to #R$C82C.
  $7FB5,$02
W $7FB7,$02 Offset to #R$C97E.
  $7FB9,$02
W $7FBB,$02 Offset to #R$C72E.
  $7FBD,$02
W $7FBF,$02 Offset to #R$C6F8.
  $7FC1,$02
W $7FC3,$02 Offset to #R$C69C.
  $7FC5,$02
W $7FC7,$02 Offset to #R$C50C.
  $7FC9,$02
W $7FCB,$02 Offset to #R$C4B0.
  $7FCD,$02
W $7FCF,$02 Offset to #R$C472.
  $7FD1,$02
W $7FD3,$02 Offset to #R$C41E.
  $7FD5,$02
W $7FD7,$02 Offset to #R$C7C0.
  $7FD9,$02
W $7FDB,$02 Offset to #R$C814.
  $7FDD,$02
W $7FDF,$02 Offset to #R$C782.
  $7FE1,$02
W $7FE3,$02 Offset to #R$87A0.
  $7FE5,$02
W $7FE7,$02 Offset to #R$C912.
  $7FE9,$02
W $7FEB,$02 Offset to #R$C88A.
  $7FED,$02
W $7FEF,$02 Offset to #R$C88A.
  $7FF1,$02
W $7FF3,$02 Offset to #R$C88A.
  $7FF5,$02
W $7FF7,$02 Offset to #R$CB58.
  $7FF9,$02
W $7FFB,$02 Offset to #R$CBB2.
  $7FFD,$02
W $7FFF,$02 Offset to #R$CC86.
  $8001,$02
W $8003,$02 Offset to #R$CC0C.
  $8005,$02
W $8007,$02 Offset to #R$CA96.
  $8009,$02
W $800B,$02 Offset to #R$C2B6.
  $800D,$02
W $800F,$02 Offset to #R$87FE.
  $8011,$02
W $8013,$02 Offset to #R$87EC.
  $8015,$02
W $8017,$02 Offset to #R$CD00.
  $8019,$02
W $801B,$02 Offset to #R$C0C4.
  $801D,$02
W $801F,$02 Offset to #R$C184.
  $8021,$02
W $8023,$02 Offset to #R$C1E0.
  $8025,$02
W $8027,$02 Offset to #R$881A.
  $8029,$02
W $802B,$02 Offset to #R$8C20.
  $802D,$02
W $802F,$02 Offset to #R$E7D4.
  $8031,$02
W $8033,$02 Offset to #R$C23C.
  $8035,$02

b $8037 Character Table
@ $8037 label=Character_Table
D $8037 Twelve records, each with one large picture and three smaller ones.
. Read by the routine at #R$72AB.
N $8037 The byte after the pictures has the item which the
. character wants. Bit 6 is set if they do not take money instead, and bit 7
. is set if they hold the player after being attacked.
W $8037,$02 Offset to #R$9F1A.
W $8039,$02 Offset to #R$9EF0.
W $803B,$02 Offset to #R$9EC6.
W $803D,$02 Offset to #R$9E9C.
  $803F,$01,b$01 Wants #R$C9BC.
  $8040,$02 The column and the row of the mouth.
W $8042,$02 Offset to #R$A912.
W $8044,$02 Offset to #R$A8A0.
W $8046,$02 Offset to #R$A82E.
W $8048,$02 Offset to #R$A7BC.
  $804A,$01,b$01 Wants #R$CA58, and does not take money.
  $804B,$02 The column and the row of the mouth.
W $804D,$02 Offset to #R$A226.
W $804F,$02 Offset to #R$A210.
W $8051,$02 Offset to #R$A1FA.
W $8053,$02 Offset to #R$A1E4.
  $8055,$01,b$01 Wants #R$C932.
  $8056,$02 The column and the row of the mouth.
W $8058,$02 Offset to #R$B18E.
W $805A,$02 Offset to #R$B178.
W $805C,$02 Offset to #R$B162.
W $805E,$02 Offset to #R$B14C.
  $8060,$01,b$01 Wants #R$CA1A, and does not take money.
  $8061,$02 The column and the row of the mouth.
W $8063,$02 Offset to #R$93C8.
W $8065,$02 Offset to #R$93B2.
W $8067,$02 Offset to #R$939C.
W $8069,$02 Offset to #R$9386.
  $806B,$01,b$01 Wants #R$C7C0.
  $806C,$02 The column and the row of the mouth.
W $806E,$02 Offset to #R$96B8.
W $8070,$02 Offset to #R$968E.
W $8072,$02 Offset to #R$9664.
W $8074,$02 Offset to #R$963A.
  $8076,$01,b$01 Wants #R$C8D4.
  $8077,$02 The column and the row of the mouth.
W $8079,$02 Offset to #R$AEE2.
W $807B,$02 Offset to #R$AECC.
W $807D,$02 Offset to #R$AEB6.
W $807F,$02 Offset to #R$AEA0.
  $8081,$01,b$01 Wants #R$C8AA, and does not take money.
  $8082,$02 The column and the row of the mouth.
W $8084,$02 Offset to #R$A502.
W $8086,$02 Offset to #R$A4EC.
W $8088,$02 Offset to #R$A4D6.
W $808A,$02 Offset to #R$A4C0.
  $808C,$01,b$01 Wants #R$C88A, and does not take money.
  $808D,$02 The column and the row of the mouth.
W $808F,$02 Offset to #R$9C2A.
W $8091,$02 Offset to #R$9C14.
W $8093,$02 Offset to #R$9BFE.
W $8095,$02 Offset to #R$9BE8.
  $8097,$01,b$01 Wants #R$C88A.
  $8098,$02 The column and the row of the mouth.
W $809A,$02 Offset to #R$9956.
W $809C,$02 Offset to #R$DF38.
W $809E,$02 Offset to #R$9930.
W $80A0,$02 Offset to #R$990A.
  $80A2,$01,b$01 Wants #R$C88A, and does not take money.
  $80A3,$02 The column and the row of the mouth.
W $80A5,$02 Offset to #R$B47A.
W $80A7,$02 Offset to #R$B464.
W $80A9,$02 Offset to #R$B44E.
W $80AB,$02 Offset to #R$B438.
  $80AD,$01,b$01 Wants #R$C88A.
  $80AE,$02 The column and the row of the mouth.
W $80B0,$02 Offset to #R$ABF6.
W $80B2,$02 Offset to #R$ABE0.
W $80B4,$02 Offset to #R$ABCA.
W $80B6,$02 Offset to #R$ABB4.
  $80B8,$01,b$01 Wants #R$C88A.
  $80B9,$02 The column and the row of the mouth.

b $80BB Sprite Offsets
@ $80BB label=Resident_Face_Pictures
W $80BB,$02 Offset to #R$92AC.
W $80BD,$02 Offset to #R$91D2.
W $80BF,$02 Offset to #R$90E8.
W $80C1,$02 Offset to #R$9034.
W $80C3,$02 Offset to #R$8F70.
W $80C5,$02 Offset to #R$8ECE.
W $80C7,$02 Offset to #R$8E34.

b $80C9 Exit Keys (First Set)
@ $80C9 label=Exit_Keys_First_Set
D $80C9 Searched by the routine at #R$633F, which uses the matching entry in
. #R$8125. #R$5E45 sets which pair of tables is used. Each key is one word,
. which packs together where the player is and which way they are facing:
. #TABLE(default,centre)
. { =h Bits | =h Meaning }
. { 0-3 | Position (see #R$5C63) }
. { 4-8 | Scene number (see #R$5C4C) }
. { 9-11 | Direction (see #R$5C6B) }
. TABLE#
W $80C9,$36,$02

b $80FF Exit Keys (Second Set)
@ $80FF label=Exit_Keys_Second_Set
D $80FF Searched by the routine at #R$633F, which uses the matching entry in
. #R$81C7. #R$5E45 sets which pair of tables is used. The keys are in the same
. format as #R$80C9.
W $80FF,$26,$02

b $8125 Exit Destinations (First Set)
@ $8125 label=Exit_Destinations_First_Set
D $8125 Three words for each entry in #R$80C9, which are where the player goes
. by choosing the exit straight ahead, or by moving the pointer over the
. right-hand or the left-hand edge of the window (see #R$5C15). Each word is
. unpacked by the routine at #R$633F:
. #TABLE(default,centre)
. { =h Bits | =h Meaning }
. { 0-3 | Exit type (see #R$5C03) }
. { 4-7 | New position }
. { 8-12 | New scene number }
. { 13-15 | New direction }
. TABLE#
. Position #N$0F of scene #N$00 in direction #N$00 means that there is no exit,
. so position #N$00 is used for the player's room instead. The position is only
. given below when it is not #N$0F. The doors (type #N$05) are changed by the
. routine at #R$6AC5.
W $8125,$06,$06 From scene #N($01): ahead to scene #N($02); right to scene
. #N($05), position #N($00); left to scene #N($10), position #N($09).
W $812B,$06,$06 From scene #N($02): ahead to scene #N($03); right to scene
. #N($0A); left to scene #N($0C).
W $8131,$06,$06 From scene #N($03): ahead to scene #N($04); right to scene
. #N($05), position #N($08); left to scene #N($05), position #N($02).
W $8137,$06,$06 From scene #N($04): ahead to scene #N($05), position #N($05);
. right to scene #N($05), position #N($07); left to scene #N($05), position
. #N($03).
W $813D,$06,$06 From scene #N($05), position #N($05): ahead to scene #N($06)
. (type #N($05)); right to scene #N($05), position #N($06); left to scene
. #N($05), position #N($04).
W $8143,$06,$06 From scene #N($06): ahead has no exit; right to scene #N($05),
. position #N($06); left to scene #N($05), position #N($04).
W $8149,$06,$06 From scene #N($07): ahead to scene #N($08); right to scene
. #N($05), position #N($04); left to scene #N($05), position #N($06).
W $814F,$06,$06 From scene #N($08): ahead to scene #N($09); right to scene
. #N($05), position #N($03); left to scene #N($05), position #N($07).
W $8155,$06,$06 From scene #N($09): ahead to scene #N($04); right to scene
. #N($05), position #N($02); left to scene #N($05), position #N($08).
W $815B,$06,$06 From scene #N($04): ahead to scene #N($05), position #N($01);
. right to scene #N($0C); left to scene #N($0A).
W $8161,$06,$06 From scene #N($0A): ahead to scene #N($0B); right to scene
. #N($04); left to scene #N($02).
W $8167,$06,$06 From scene #N($0B): ahead has no exit; right to scene #N($0C)
. (type #N($03)); left to scene #N($0C) (type #N($02)).
W $816D,$06,$06 From scene #N($0E): ahead to scene #N($0A); right has no exit;
. left has no exit.
W $8173,$06,$06 From scene #N($0F): ahead to scene #N($0A); right to scene
. #N($0E) (type #N($01)); left has no exit.
W $8179,$06,$06 From scene #N($0D): ahead to scene #N($0F); right to scene
. #N($02); left to scene #N($04).
W $817F,$06,$06 From scene #N($0C): ahead to scene #N($0D); right to scene
. #N($02); left to scene #N($04).
W $8185,$06,$06 From scene #N($00): ahead to scene #N($01); right has no exit;
. left has no exit.
W $818B,$06,$06 From scene #N($10), position #N($09): ahead to scene #N($11);
. right to scene #N($01); left to scene #N($05), position #N($01).
W $8191,$06,$06 From scene #N($11): ahead has no exit; right to scene #N($01);
. left to scene #N($05), position #N($01).
W $8197,$06,$06 From scene #N($05), position #N($00): ahead to scene #N($00)
. (type #N($04)); right to scene #N($05), position #N($01); left to scene
. #N($01).
W $819D,$06,$06 From scene #N($05), position #N($01): ahead to scene #N($05),
. position #N($01) (type #N($05)); right to scene #N($10), position #N($09);
. left to scene #N($05), position #N($00).
W $81A3,$06,$06 From scene #N($05), position #N($02): ahead to scene #N($05),
. position #N($02) (type #N($05)); right to scene #N($03); left to scene
. #N($09).
W $81A9,$06,$06 From scene #N($05), position #N($03): ahead to scene #N($05),
. position #N($03) (type #N($05)); right to scene #N($04); left to scene
. #N($08).
W $81AF,$06,$06 From scene #N($05), position #N($04): ahead to scene #N($05),
. position #N($04) (type #N($05)); right to scene #N($05), position #N($05);
. left to scene #N($07).
W $81B5,$06,$06 From scene #N($05), position #N($06): ahead to scene #N($05),
. position #N($06) (type #N($05)); right to scene #N($07); left to scene
. #N($05), position #N($05).
W $81BB,$06,$06 From scene #N($05), position #N($07): ahead to scene #N($05),
. position #N($07) (type #N($05)); right to scene #N($08); left to scene
. #N($04).
W $81C1,$06,$06 From scene #N($05), position #N($08): ahead to scene #N($05),
. position #N($08) (type #N($05)); right to scene #N($09); left to scene
. #N($03).

b $81C7 Exit Destinations (Second Set)
@ $81C7 label=Exit_Destinations_Second_Set
D $81C7 Three words for each entry in #R$80FF, in the same format as #R$8125.
W $81C7,$06,$06 From scene #N($0C): ahead to scene #N($0D); right to scene
. #N($05), position #N($0A); left to scene #N($1E).
W $81CD,$06,$06 From scene #N($0D): ahead to scene #N($0F); right to scene
. #N($05), position #N($0A); left to scene #N($1E).
W $81D3,$06,$06 From scene #N($0F): ahead to scene #N($1E); right to scene
. #N($0E) (type #N($01)); left has no exit.
W $81D9,$06,$06 From scene #N($0E): ahead to scene #N($0A); right has no exit;
. left has no exit.
W $81DF,$06,$06 From scene #N($05), position #N($0A): ahead has no exit; right
. to scene #N($0A); left to scene #N($0C).
W $81E5,$06,$06 From scene #N($0A): ahead to scene #N($0B); right to scene
. #N($1E); left to scene #N($05), position #N($0A).
W $81EB,$06,$06 From scene #N($0B): ahead has no exit; right to scene #N($0C)
. (type #N($03)); left to scene #N($19) (type #N($02)).
W $81F1,$06,$06 From scene #N($1E): ahead to scene #N($15); right to scene
. #N($0C); left to scene #N($0A).
W $81F7,$06,$06 From scene #N($15): ahead to scene #N($13); right to scene
. #N($18); left to scene #N($05).
W $81FD,$06,$06 From scene #N($13): ahead to scene #N($14); right to scene
. #N($10), position #N($09); left to scene #N($16), position #N($0B).
W $8203,$06,$06 From scene #N($14): ahead has no exit; right to scene #N($10),
. position #N($09); left to scene #N($16), position #N($0B).
W $8209,$06,$06 From scene #N($16), position #N($0B): ahead to scene #N($17);
. right to scene #N($13); left to scene #N($1F).
W $820F,$06,$06 From scene #N($17): ahead has no exit; right to scene #N($13);
. left to scene #N($1F).
W $8215,$06,$06 From scene #N($10), position #N($09): ahead to scene #N($11);
. right to scene #N($1F); left to scene #N($13).
W $821B,$06,$06 From scene #N($11): ahead has no exit; right to scene #N($1F);
. left to scene #N($13).
W $8221,$06,$06 From scene #N($1F): ahead to scene #N($12); right to scene
. #N($16), position #N($0B); left to scene #N($10), position #N($09).
W $8227,$06,$06 From scene #N($12): ahead to scene #N($05), position #N($0A);
. right to scene #N($05); left to scene #N($18).
W $822D,$06,$06 From scene #N($18): ahead has no exit; right to scene #N($12);
. left to scene #N($15).
W $8233,$06,$06 From scene #N($05): ahead has no exit; right to scene #N($15);
. left to scene #N($12).

t $8239 Messaging: Mr Stone, give me back what
@ $8239 label=Messaging_MrStoneGiveMeBackWhat
D $8239 Message #N$01 is printed using #R$74E8.
  $8239,$1B "#STR$8239,$00,$1B"
B $8254,$01 Newline.
  $8255,$15 "#STR$8255,$00,$15"
B $826A,$01 Terminator.

t $826B Messaging: You haven't got it! Go back to
@ $826B label=Messaging_YouHaventGotItGoBack
D $826B Message #N$02 is printed using #R$74E8.
  $826B,$1E "#STR$826B,$00,$1E"
B $8289,$01 Newline.
  $828A,$15 "#STR$828A,$00,$15"
B $829F,$01 Terminator.

t $82A0 Messaging: Thank-you Mr Stone
@ $82A0 label=Messaging_ThankyouMrStone
D $82A0 Message #N$03 is printed using #R$74E8.
  $82A0,$13 "#STR$82A0,$00,$13"
B $82B3,$01 Newline.
  $82B4,$0A "#STR$82B4,$00,$0A"
B $82BE,$01 Terminator.

t $82BF Messaging: You shouldn't have done that
@ $82BF label=Messaging_YouShouldntHaveDoneThat
D $82BF Message #N$04 is printed using #R$74E8.
  $82BF,$1D "#STR$82BF,$00,$1D"
B $82DC,$01 Newline.
  $82DD,$09 "#STR$82DD,$00,$09"
B $82E6,$01 Terminator.

t $82E7 Messaging: You have gone mad, Mr Stone
@ $82E7 label=Messaging_YouHaveGoneMadMrStone
D $82E7 Message #N$05 is printed using #R$74E8.
  $82E7,$1C "#STR$82E7,$00,$1C"
B $8303,$01 Terminator.

t $8304 Messaging: Mr Stone, please accept this
@ $8304 label=Messaging_MrStonePleaseAcceptThis
D $8304 Message #N$06 is printed using #R$74E8.
  $8304,$1C "#STR$8304,$00,$1C"
B $8320,$01 Newline.
  $8321,$11 "#STR$8321,$00,$11"
B $8332,$01 Terminator.

t $8333 Messaging: I have already given, and I
@ $8333 label=Messaging_IHaveAlreadyGivenAndI
D $8333 Message #N$07 is printed using #R$74E8.
  $8333,$1B "#STR$8333,$00,$1B"
B $834E,$01 Newline.
  $834F,$14 "#STR$834F,$00,$14"
B $8363,$01 Terminator.

t $8364 Messaging: Now I've got you!
@ $8364 label=Messaging_NowIveGotYou
D $8364 Message #N$08 is printed using #R$74E8.
  $8364,$11 "#STR$8364,$00,$11"
B $8375,$01 Terminator.

t $8376 Messaging: Ah! I have found you at last
@ $8376 label=Messaging_AhIHaveFoundYouAt
D $8376 Message #N$09 is printed using #R$74E8.
  $8376,$1D "#STR$8376,$00,$1D"
B $8393,$01 Newline.
  $8394,$1D "#STR$8394,$00,$1D"
B $83B1,$01 Newline.
  $83B2,$08 "#STR$83B2,$00,$08"
B $83BA,$01 Terminator.

t $83BB Messaging: It's alright, it's alright
@ $83BB label=Messaging_ItsAlrightItsAlright
D $83BB Message #N$0A is printed using #R$74E8.
  $83BB,$1B "#STR$83BB,$00,$1B"
B $83D6,$01 Newline.
  $83D7,$09 "#STR$83D7,$00,$09"
B $83E0,$01 Terminator.

t $83E1 Messaging: What are you doing in here
@ $83E1 label=Messaging_WhatAreYouDoingInHere
D $83E1 Message #N$0B is printed using #R$74E8.
  $83E1,$1B "#STR$83E1,$00,$1B"
B $83FC,$01 Newline.
  $83FD,$09 "#STR$83FD,$00,$09"
B $8406,$01 Terminator.

t $8407 Messaging: I don't work for nothing
@ $8407 label=Messaging_IDontWorkForNothing
D $8407 Message #N$0C is printed using #R$74E8.
  $8407,$19 "#STR$8407,$00,$19"
B $8420,$01 Terminator.

t $8421 Messaging: You have missed the plane
@ $8421 label=Messaging_YouHaveMissedThePlane
D $8421 Message #N$0D is printed using #R$74E8.
  $8421,$1A "#STR$8421,$00,$1A"
B $843B,$01 Terminator.

t $843C Messaging: You have forgotten that the
@ $843C label=Messaging_YouHaveForgottenThatThe
D $843C Message #N$0E is printed using #R$74E8.
  $843C,$1B "#STR$843C,$00,$1B"
B $8457,$01 Newline.
  $8458,$17 "#STR$8458,$00,$17"
B $846F,$01 Newline.
  $8470,$09 "#STR$8470,$00,$09"
B $8479,$01 Terminator.

t $847A Messaging: If you had a good pair of legs
@ $847A label=Messaging_IfYouHadAGoodPair
D $847A Message #N$0F is printed using #R$74E8.
  $847A,$1E "#STR$847A,$00,$1E"
B $8498,$01 Newline.
  $8499,$1B "#STR$8499,$00,$1B"
B $84B4,$01 Newline.
  $84B5,$0A "#STR$84B5,$00,$0A"
B $84BF,$01 Terminator.

t $84C0 Messaging: The driver was here
@ $84C0 label=Messaging_TheDriverWasHere
D $84C0 Message #N$10 is printed using #R$74E8.
  $84C0,$16 "#STR$84C0,$00,$16"
B $84D6,$01 Newline.
  $84D7,$13 "#STR$84D7,$00,$13"
B $84EA,$01 Terminator.

t $84EB Messaging: Have you commited a wicked
@ $84EB label=Messaging_HaveYouCommitedAWicked
D $84EB Message #N$11 is printed using #R$74E8.
  $84EB,$1A "#STR$84EB,$00,$1A"
B $8505,$01 Newline.
  $8506,$05 "#STR$8506,$00,$05"
B $850B,$01 Terminator.

t $850C Messaging: You were on time but you
@ $850C label=Messaging_YouWereOnTimeButYou
D $850C Message #N$12 is printed using #R$74E8.
  $850C,$18 "#STR$850C,$00,$18"
B $8524,$01 Newline.
  $8525,$11 "#STR$8525,$00,$11"
B $8536,$01 Terminator.

t $8537 Messaging: Here you are on the way to
@ $8537 label=Messaging_HereYouAreOnTheWay
D $8537 Message #N$13 is printed using #R$74E8.
  $8537,$1A "#STR$8537,$00,$1A"
B $8551,$01 Newline.
  $8552,$12 "#STR$8552,$00,$12"
B $8564,$01 Terminator.

t $8565 Messaging: Type 'C' to Continue
@ $8565 label=Messaging_TypeCToContinue
D $8565 Message #N$14 is printed using #R$74E8.
  $8565,$14 "#STR$8565,$00,$14"
B $8579,$01 Newline.
  $857A,$18 "#STR$857A,$00,$18"
B $8592,$01 Terminator.

t $8593 Messaging: Press space to begin
@ $8593 label=Messaging_PressSpaceToBegin
D $8593 Message #N$15 is printed using #R$74E8.
B $8593,$03 Set the print position.
B $8596,$02 Set the colour.
B $8598,$02 Set the colour.
  $859A,$15 "#STR$859A,$00,$15"
B $85AF,$01 Terminator.

t $85B0 Messaging: Insert the cassette
@ $85B0 label=Messaging_InsertTheCassette
D $85B0 Message #N$16 is printed using #R$74E8.
  $85B0,$13 "#STR$85B0,$00,$13"
B $85C3,$01 Newline.
  $85C4,$13 "#STR$85C4,$00,$13"
B $85D7,$01 Terminator.

t $85D8 Messaging: NEWHAVEN 9.32.24 SEPT 13 1985
@ $85D8 label=Messaging_Telegram
D $85D8 Message #N$17 is printed using #R$74E8.
B $85D8,$02 Set the colour.
B $85DA,$02 Set the colour.
B $85DC,$03 Set the print position.
  $85DF,$1D "#STR$85DF,$00,$1D"
B $85FC,$03 Set the print position.
  $85FF,$15 "#STR$85FF,$00,$15"
B $8614,$03 Set the print position.
  $8617,$1A "#STR$8617,$00,$1A"
B $8631,$03 Set the print position.
  $8634,$0E "#STR$8634,$00,$0E"
B $8642,$03 Set the print position.
  $8645,$12 "#STR$8645,$00,$12"
B $8657,$03 Set the print position.
  $865A,$1D "#STR$865A,$00,$1D"
B $8677,$03 Set the print position.
  $867A,$1C "#STR$867A,$00,$1C"
B $8696,$03 Set the print position.
  $8699,$19 "#STR$8699,$00,$19"
B $86B2,$03 Set the print position.
  $86B5,$14 "#STR$86B5,$00,$14"
B $86C9,$03 Set the print position.
  $86CC,$19 "#STR$86CC,$00,$19"
B $86E5,$01 Terminator.

t $86E6 Messaging: Here is your code to continue
@ $86E6 label=Messaging_HereIsYourCodeToContinue
D $86E6 Message #N$18 is printed using #R$74E8.
  $86E6,$1D "#STR$86E6,$00,$1D"
B $8703,$01 Newline.
B $8704,$01 Terminator.

t $8705 Messaging: You have however been warned
@ $8705 label=Messaging_YouHaveHoweverBeenWarned
D $8705 Message #N$19 is printed using #R$74E8.
  $8705,$1D "#STR$8705,$00,$1D"
B $8722,$01 Terminator.

b $8723 Leftover Text
@ $8723 label=Leftover_Text
D $8723 Part of two messages, which look like remains from an earlier build.
T $8723,$0F "#STR$8723,$00,$0F"
B $8732,$03 Set the print position.
T $8735,$14 "#STR$8735,$00,$14"
B $8749,$03 Set the print position.
T $874C,$19 "#STR$874C,$00,$19"
B $8765,$01
T $8766,$1A "#STR$8766,$00,$1A"
B $8780,$20

b $87A0 Graphics: Banana
@ $87A0 label=Graphics_Banana
N $87A0 #PICTURE($87A0)
  $87A0,$01 Width: #N(#PEEK(#PC)) bytes.
  $87A1,$01 Height: #N(#PEEK(#PC)) rows.
  $87A2,$01 #CELLCOLOUR(#PEEK(#PC))
  $87A3,$01 Tile: #N(#PEEK(#PC)).
L $87A2,$02,$09
  $87B4,$08 #UDG(#PC)
L $87B4,$08,$07

b $87EC Graphics: Blank Drawer
@ $87EC label=Graphics_Blank_Drawer
N $87EC #PICTURE($87EC)
  $87EC,$01 Width: #N(#PEEK(#PC)) bytes.
  $87ED,$01 Height: #N(#PEEK(#PC)) rows.
  $87EE,$01 #CELLCOLOUR(#PEEK(#PC))
  $87EF,$01 Tile: #N(#PEEK(#PC)).
L $87EE,$02,$04
  $87F6,$08 #UDG(#PC)

b $87FE Graphics: Blank Item
@ $87FE label=Graphics_Blank_Item
N $87FE #PICTURE($87FE)
  $87FE,$01 Width: #N(#PEEK(#PC)) bytes.
  $87FF,$01 Height: #N(#PEEK(#PC)) rows.
  $8800,$01 #CELLCOLOUR(#PEEK(#PC))
  $8801,$01 Tile: #N(#PEEK(#PC)).
L $8800,$02,$09
  $8812,$08 #UDG(#PC)

b $881A Graphics: Held Duffel Bag
@ $881A label=Graphics_Held_Duffel_Bag
N $881A #PICTURE($881A)
  $881A,$01 Width: #N(#PEEK(#PC)) bytes.
  $881B,$01 Height: #N(#PEEK(#PC)) rows.
  $881C,$01 #CELLCOLOUR(#PEEK(#PC))
  $881D,$01 Tile: #N(#PEEK(#PC)).
L $881C,$02,$09
  $882E,$08 #UDG(#PC)
L $882E,$08,$09

b $8876 Graphics: Distant Stairs Sign
@ $8876 label=Graphics_Distant_Stairs_Sign
N $8876 #PICTURE($8876)
  $8876,$01 Width: #N(#PEEK(#PC)) bytes.
  $8877,$01 Height: #N(#PEEK(#PC)) rows.
  $8878,$01 #CELLCOLOUR(#PEEK(#PC))
  $8879,$01 Tile: #N(#PEEK(#PC)).
L $8878,$02,$06
  $8884,$08 #UDG(#PC)
L $8884,$08,$06

b $88B4 Graphics: Distant Left Lift Door
@ $88B4 label=Graphics_Distant_Left_Lift_Door
N $88B4 #PICTURE($88B4)
  $88B4,$01 Width: #N(#PEEK(#PC)) bytes.
  $88B5,$01 Height: #N(#PEEK(#PC)) rows.
  $88B6,$01 #CELLCOLOUR(#PEEK(#PC))
  $88B7,$01 Tile: #N(#PEEK(#PC)).
L $88B6,$02,$16
  $88E2,$08 #UDG(#PC)
L $88E2,$08,$07

b $891A Graphics: Distant Right Stairs
@ $891A label=Graphics_Distant_Right_Stairs
N $891A #PICTURE($891A)
  $891A,$01 Width: #N(#PEEK(#PC)) bytes.
  $891B,$01 Height: #N(#PEEK(#PC)) rows.
  $891C,$01 #CELLCOLOUR(#PEEK(#PC))
  $891D,$01 Tile: #N(#PEEK(#PC)).
L $891C,$02,$24
  $8964,$08 #UDG(#PC)
L $8964,$08,$0F

b $89DC Graphics: Distant Entrance Doors
@ $89DC label=Graphics_Distant_Entrance_Doors
N $89DC #PICTURE($89DC)
  $89DC,$01 Width: #N(#PEEK(#PC)) bytes.
  $89DD,$01 Height: #N(#PEEK(#PC)) rows.
  $89DE,$01 #CELLCOLOUR(#PEEK(#PC))
  $89DF,$01 Tile: #N(#PEEK(#PC)).
L $89DE,$02,$1C
  $8A16,$08 #UDG(#PC)
L $8A16,$08,$09

b $8A5E Graphics: Kerb
@ $8A5E label=Graphics_Kerb
N $8A5E #PICTURE($8A5E)
  $8A5E,$01 Width: #N(#PEEK(#PC)) bytes.
  $8A5F,$01 Height: #N(#PEEK(#PC)) rows.
  $8A60,$01 #CELLCOLOUR(#PEEK(#PC))
  $8A61,$01 Tile: #N(#PEEK(#PC)).
L $8A60,$02,$09
  $8A72,$08 #UDG(#PC)
L $8A72,$08,$04

b $8A92 Graphics: Runway Fence
@ $8A92 label=Graphics_Runway_Fence
N $8A92 #PICTURE($8A92)
  $8A92,$01 Width: #N(#PEEK(#PC)) bytes.
  $8A93,$01 Height: #N(#PEEK(#PC)) rows.
  $8A94,$01 #CELLCOLOUR(#PEEK(#PC))
  $8A95,$01 Tile: #N(#PEEK(#PC)).
L $8A94,$02,$07
  $8AA2,$08 #UDG(#PC)

b $8AAA Graphics: Airport Terminal
@ $8AAA label=Graphics_Airport_Terminal
N $8AAA #PICTURE($8AAA)
  $8AAA,$01 Width: #N(#PEEK(#PC)) bytes.
  $8AAB,$01 Height: #N(#PEEK(#PC)) rows.
  $8AAC,$01 #CELLCOLOUR(#PEEK(#PC))
  $8AAD,$01 Tile: #N(#PEEK(#PC)).
L $8AAC,$02,$10
  $8ACC,$08 #UDG(#PC)
L $8ACC,$08,$0A

b $8B1C Graphics: Control Tower
@ $8B1C label=Graphics_Control_Tower
N $8B1C #PICTURE($8B1C)
  $8B1C,$01 Width: #N(#PEEK(#PC)) bytes.
  $8B1D,$01 Height: #N(#PEEK(#PC)) rows.
  $8B1E,$01 #CELLCOLOUR(#PEEK(#PC))
  $8B1F,$01 Tile: #N(#PEEK(#PC)).
L $8B1E,$02,$08
  $8B2E,$08 #UDG(#PC)
L $8B2E,$08,$07

b $8B66 Graphics: Aeroplane
@ $8B66 label=Graphics_Aeroplane
N $8B66 #PICTURE($8B66)
  $8B66,$01 Width: #N(#PEEK(#PC)) bytes.
  $8B67,$01 Height: #N(#PEEK(#PC)) rows.
  $8B68,$01 #CELLCOLOUR(#PEEK(#PC))
  $8B69,$01 Tile: #N(#PEEK(#PC)).
L $8B68,$02,$18
  $8B98,$08 #UDG(#PC)
L $8B98,$08,$11

b $8C20 Graphics: Taxi Front
@ $8C20 label=Graphics_Taxi_Front
N $8C20 #PICTURE($8C20)
  $8C20,$01 Width: #N(#PEEK(#PC)) bytes.
  $8C21,$01 Height: #N(#PEEK(#PC)) rows.
  $8C22,$01 #CELLCOLOUR(#PEEK(#PC))
  $8C23,$01 Tile: #N(#PEEK(#PC)).
L $8C22,$02,$54
  $8CCA,$08 #UDG(#PC)
L $8CCA,$08,$28

b $8E0A Graphics: Roses
@ $8E0A label=Graphics_Roses
N $8E0A #PICTURE($8E0A)
  $8E0A,$01 Width: #N(#PEEK(#PC)) bytes.
  $8E0B,$01 Height: #N(#PEEK(#PC)) rows.
  $8E0C,$01 #CELLCOLOUR(#PEEK(#PC))
  $8E0D,$01 Tile: #N(#PEEK(#PC)).
L $8E0C,$02,$04
  $8E14,$08 #UDG(#PC)
L $8E14,$08,$04

b $8E34 Graphics: Resident First Mouth
@ $8E34 label=Graphics_Resident_First_Mouth
N $8E34 #PICTURE($8E34)
  $8E34,$01 Width: #N(#PEEK(#PC)) bytes.
  $8E35,$01 Height: #N(#PEEK(#PC)) rows.
  $8E36,$01 #CELLCOLOUR(#PEEK(#PC))
  $8E37,$01 Tile: #N(#PEEK(#PC)).
L $8E36,$02,$1C
  $8E6E,$08 #UDG(#PC)
L $8E6E,$08,$0C

b $8ECE Graphics: Resident Second Mouth
@ $8ECE label=Graphics_Resident_Second_Mouth
N $8ECE #PICTURE($8ECE)
  $8ECE,$01 Width: #N(#PEEK(#PC)) bytes.
  $8ECF,$01 Height: #N(#PEEK(#PC)) rows.
  $8ED0,$01 #CELLCOLOUR(#PEEK(#PC))
  $8ED1,$01 Tile: #N(#PEEK(#PC)).
L $8ED0,$02,$1C
  $8F08,$08 #UDG(#PC)
L $8F08,$08,$0D

b $8F70 Graphics: Resident First Nose
@ $8F70 label=Graphics_Resident_First_Nose
N $8F70 #PICTURE($8F70)
  $8F70,$01 Width: #N(#PEEK(#PC)) bytes.
  $8F71,$01 Height: #N(#PEEK(#PC)) rows.
  $8F72,$01 #CELLCOLOUR(#PEEK(#PC))
  $8F73,$01 Tile: #N(#PEEK(#PC)).
L $8F72,$02,$15
  $8F9C,$08 #UDG(#PC)
L $8F9C,$08,$13

b $9034 Graphics: Resident Second Nose
@ $9034 label=Graphics_Resident_Second_Nose
N $9034 #PICTURE($9034)
  $9034,$01 Width: #N(#PEEK(#PC)) bytes.
  $9035,$01 Height: #N(#PEEK(#PC)) rows.
  $9036,$01 #CELLCOLOUR(#PEEK(#PC))
  $9037,$01 Tile: #N(#PEEK(#PC)).
L $9036,$02,$15
  $9060,$08 #UDG(#PC)
L $9060,$08,$11

b $90E8 Graphics: Resident Blue Hair
@ $90E8 label=Graphics_Resident_Blue_Hair
N $90E8 #PICTURE($90E8)
  $90E8,$01 Width: #N(#PEEK(#PC)) bytes.
  $90E9,$01 Height: #N(#PEEK(#PC)) rows.
  $90EA,$01 #CELLCOLOUR(#PEEK(#PC))
  $90EB,$01 Tile: #N(#PEEK(#PC)).
L $90EA,$02,$1C
  $9122,$08 #UDG(#PC)
L $9122,$08,$16

b $91D2 Graphics: Resident Black Hair
@ $91D2 label=Graphics_Resident_Black_Hair
N $91D2 #PICTURE($91D2)
  $91D2,$01 Width: #N(#PEEK(#PC)) bytes.
  $91D3,$01 Height: #N(#PEEK(#PC)) rows.
  $91D4,$01 #CELLCOLOUR(#PEEK(#PC))
  $91D5,$01 Tile: #N(#PEEK(#PC)).
L $91D4,$02,$1C
  $920C,$08 #UDG(#PC)
L $920C,$08,$14

b $92AC Graphics: Resident Spiky Hair
@ $92AC label=Graphics_Resident_Spiky_Hair
N $92AC #PICTURE($92AC)
  $92AC,$01 Width: #N(#PEEK(#PC)) bytes.
  $92AD,$01 Height: #N(#PEEK(#PC)) rows.
  $92AE,$01 #CELLCOLOUR(#PEEK(#PC))
  $92AF,$01 Tile: #N(#PEEK(#PC)).
L $92AE,$02,$1C
  $92E6,$08 #UDG(#PC)
L $92E6,$08,$14

b $9386 Graphics: Gangster First Mouth
@ $9386 label=Graphics_Gangster_First_Mouth
N $9386 #PICTURE($9386)
  $9386,$01 Width: #N(#PEEK(#PC)) bytes.
  $9387,$01 Height: #N(#PEEK(#PC)) rows.
  $9388,$01 #CELLCOLOUR(#PEEK(#PC))
  $9389,$01 Tile: #N(#PEEK(#PC)).
L $9388,$02,$02
  $938C,$08 #UDG(#PC)
L $938C,$08,$02

b $939C Graphics: Gangster Second Mouth
@ $939C label=Graphics_Gangster_Second_Mouth
N $939C #PICTURE($939C)
  $939C,$01 Width: #N(#PEEK(#PC)) bytes.
  $939D,$01 Height: #N(#PEEK(#PC)) rows.
  $939E,$01 #CELLCOLOUR(#PEEK(#PC))
  $939F,$01 Tile: #N(#PEEK(#PC)).
L $939E,$02,$02
  $93A2,$08 #UDG(#PC)
L $93A2,$08,$02

b $93B2 Graphics: Gangster Third Mouth
@ $93B2 label=Graphics_Gangster_Third_Mouth
N $93B2 #PICTURE($93B2)
  $93B2,$01 Width: #N(#PEEK(#PC)) bytes.
  $93B3,$01 Height: #N(#PEEK(#PC)) rows.
  $93B4,$01 #CELLCOLOUR(#PEEK(#PC))
  $93B5,$01 Tile: #N(#PEEK(#PC)).
L $93B4,$02,$02
  $93B8,$08 #UDG(#PC)
L $93B8,$08,$02

b $93C8 Graphics: Gangster Face
@ $93C8 label=Graphics_Gangster_Face
N $93C8 #PICTURE($93C8)
  $93C8,$01 Width: #N(#PEEK(#PC)) bytes.
  $93C9,$01 Height: #N(#PEEK(#PC)) rows.
  $93CA,$01 #CELLCOLOUR(#PEEK(#PC))
  $93CB,$01 Tile: #N(#PEEK(#PC)).
L $93CA,$02,$60
  $948A,$08 #UDG(#PC)
L $948A,$08,$36

b $963A Graphics: Cigar Smoker First Mouth
@ $963A label=Graphics_Cigar_Smoker_First_Mouth
N $963A #PICTURE($963A)
  $963A,$01 Width: #N(#PEEK(#PC)) bytes.
  $963B,$01 Height: #N(#PEEK(#PC)) rows.
  $963C,$01 #CELLCOLOUR(#PEEK(#PC))
  $963D,$01 Tile: #N(#PEEK(#PC)).
L $963C,$02,$04
  $9644,$08 #UDG(#PC)
L $9644,$08,$04

b $9664 Graphics: Cigar Smoker Second Mouth
@ $9664 label=Graphics_Cigar_Smoker_Second_Mouth
N $9664 #PICTURE($9664)
  $9664,$01 Width: #N(#PEEK(#PC)) bytes.
  $9665,$01 Height: #N(#PEEK(#PC)) rows.
  $9666,$01 #CELLCOLOUR(#PEEK(#PC))
  $9667,$01 Tile: #N(#PEEK(#PC)).
L $9666,$02,$04
  $966E,$08 #UDG(#PC)
L $966E,$08,$04

b $968E Graphics: Cigar Smoker Third Mouth
@ $968E label=Graphics_Cigar_Smoker_Third_Mouth
N $968E #PICTURE($968E)
  $968E,$01 Width: #N(#PEEK(#PC)) bytes.
  $968F,$01 Height: #N(#PEEK(#PC)) rows.
  $9690,$01 #CELLCOLOUR(#PEEK(#PC))
  $9691,$01 Tile: #N(#PEEK(#PC)).
L $9690,$02,$04
  $9698,$08 #UDG(#PC)
L $9698,$08,$04

b $96B8 Graphics: Cigar Smoker Face
@ $96B8 label=Graphics_Cigar_Smoker_Face
N $96B8 #PICTURE($96B8)
  $96B8,$01 Width: #N(#PEEK(#PC)) bytes.
  $96B9,$01 Height: #N(#PEEK(#PC)) rows.
  $96BA,$01 #CELLCOLOUR(#PEEK(#PC))
  $96BB,$01 Tile: #N(#PEEK(#PC)).
L $96BA,$02,$60
  $977A,$08 #UDG(#PC)
L $977A,$08,$32

b $990A Graphics: Straw Hat First Mouth
@ $990A label=Graphics_Straw_Hat_First_Mouth
N $990A #PICTURE($990A)
  $990A,$01 Width: #N(#PEEK(#PC)) bytes.
  $990B,$01 Height: #N(#PEEK(#PC)) rows.
  $990C,$01 #CELLCOLOUR(#PEEK(#PC))
  $990D,$01 Tile: #N(#PEEK(#PC)).
L $990C,$02,$06
  $9918,$08 #UDG(#PC)
L $9918,$08,$03

b $9930 Graphics: Straw Hat Second Mouth
@ $9930 label=Graphics_Straw_Hat_Second_Mouth
N $9930 #PICTURE($9930)
  $9930,$01 Width: #N(#PEEK(#PC)) bytes.
  $9931,$01 Height: #N(#PEEK(#PC)) rows.
  $9932,$01 #CELLCOLOUR(#PEEK(#PC))
  $9933,$01 Tile: #N(#PEEK(#PC)).
L $9932,$02,$06
  $993E,$08 #UDG(#PC)
L $993E,$08,$03

b $9956 Graphics: Straw Hat Face
@ $9956 label=Graphics_Straw_Hat_Face
N $9956 #PICTURE($9956)
  $9956,$01 Width: #N(#PEEK(#PC)) bytes.
  $9957,$01 Height: #N(#PEEK(#PC)) rows.
  $9958,$01 #CELLCOLOUR(#PEEK(#PC))
  $9959,$01 Tile: #N(#PEEK(#PC)).
L $9958,$02,$60
  $9A18,$08 #UDG(#PC)
L $9A18,$08,$3A

b $9BE8 Graphics: Top Hat First Mouth
@ $9BE8 label=Graphics_Top_Hat_First_Mouth
N $9BE8 #PICTURE($9BE8)
  $9BE8,$01 Width: #N(#PEEK(#PC)) bytes.
  $9BE9,$01 Height: #N(#PEEK(#PC)) rows.
  $9BEA,$01 #CELLCOLOUR(#PEEK(#PC))
  $9BEB,$01 Tile: #N(#PEEK(#PC)).
L $9BEA,$02,$02
  $9BEE,$08 #UDG(#PC)
L $9BEE,$08,$02

b $9BFE Graphics: Top Hat Second Mouth
@ $9BFE label=Graphics_Top_Hat_Second_Mouth
N $9BFE #PICTURE($9BFE)
  $9BFE,$01 Width: #N(#PEEK(#PC)) bytes.
  $9BFF,$01 Height: #N(#PEEK(#PC)) rows.
  $9C00,$01 #CELLCOLOUR(#PEEK(#PC))
  $9C01,$01 Tile: #N(#PEEK(#PC)).
L $9C00,$02,$02
  $9C04,$08 #UDG(#PC)
L $9C04,$08,$02

b $9C14 Graphics: Top Hat Third Mouth
@ $9C14 label=Graphics_Top_Hat_Third_Mouth
N $9C14 #PICTURE($9C14)
  $9C14,$01 Width: #N(#PEEK(#PC)) bytes.
  $9C15,$01 Height: #N(#PEEK(#PC)) rows.
  $9C16,$01 #CELLCOLOUR(#PEEK(#PC))
  $9C17,$01 Tile: #N(#PEEK(#PC)).
L $9C16,$02,$02
  $9C1A,$08 #UDG(#PC)
L $9C1A,$08,$02

b $9C2A Graphics: Top Hat Face
@ $9C2A label=Graphics_Top_Hat_Face
N $9C2A #PICTURE($9C2A)
  $9C2A,$01 Width: #N(#PEEK(#PC)) bytes.
  $9C2B,$01 Height: #N(#PEEK(#PC)) rows.
  $9C2C,$01 #CELLCOLOUR(#PEEK(#PC))
  $9C2D,$01 Tile: #N(#PEEK(#PC)).
L $9C2C,$02,$60
  $9CEC,$08 #UDG(#PC)
L $9CEC,$08,$36

b $9E9C Graphics: Pink Hair First Mouth
@ $9E9C label=Graphics_Pink_Hair_First_Mouth
N $9E9C #PICTURE($9E9C)
  $9E9C,$01 Width: #N(#PEEK(#PC)) bytes.
  $9E9D,$01 Height: #N(#PEEK(#PC)) rows.
  $9E9E,$01 #CELLCOLOUR(#PEEK(#PC))
  $9E9F,$01 Tile: #N(#PEEK(#PC)).
L $9E9E,$02,$04
  $9EA6,$08 #UDG(#PC)
L $9EA6,$08,$04

b $9EC6 Graphics: Pink Hair Second Mouth
@ $9EC6 label=Graphics_Pink_Hair_Second_Mouth
N $9EC6 #PICTURE($9EC6)
  $9EC6,$01 Width: #N(#PEEK(#PC)) bytes.
  $9EC7,$01 Height: #N(#PEEK(#PC)) rows.
  $9EC8,$01 #CELLCOLOUR(#PEEK(#PC))
  $9EC9,$01 Tile: #N(#PEEK(#PC)).
L $9EC8,$02,$04
  $9ED0,$08 #UDG(#PC)
L $9ED0,$08,$04

b $9EF0 Graphics: Pink Hair Third Mouth
@ $9EF0 label=Graphics_Pink_Hair_Third_Mouth
N $9EF0 #PICTURE($9EF0)
  $9EF0,$01 Width: #N(#PEEK(#PC)) bytes.
  $9EF1,$01 Height: #N(#PEEK(#PC)) rows.
  $9EF2,$01 #CELLCOLOUR(#PEEK(#PC))
  $9EF3,$01 Tile: #N(#PEEK(#PC)).
L $9EF2,$02,$04
  $9EFA,$08 #UDG(#PC)
L $9EFA,$08,$04

b $9F1A Graphics: Pink Hair Face
@ $9F1A label=Graphics_Pink_Hair_Face
N $9F1A #PICTURE($9F1A)
  $9F1A,$01 Width: #N(#PEEK(#PC)) bytes.
  $9F1B,$01 Height: #N(#PEEK(#PC)) rows.
  $9F1C,$01 #CELLCOLOUR(#PEEK(#PC))
  $9F1D,$01 Tile: #N(#PEEK(#PC)).
L $9F1C,$02,$60
  $9FDC,$08 #UDG(#PC)
L $9FDC,$08,$41

b $A1E4 Graphics: Pigtail First Mouth
@ $A1E4 label=Graphics_Pigtail_First_Mouth
N $A1E4 #PICTURE($A1E4)
  $A1E4,$01 Width: #N(#PEEK(#PC)) bytes.
  $A1E5,$01 Height: #N(#PEEK(#PC)) rows.
  $A1E6,$01 #CELLCOLOUR(#PEEK(#PC))
  $A1E7,$01 Tile: #N(#PEEK(#PC)).
L $A1E6,$02,$02
  $A1EA,$08 #UDG(#PC)
L $A1EA,$08,$02

b $A1FA Graphics: Pigtail Second Mouth
@ $A1FA label=Graphics_Pigtail_Second_Mouth
N $A1FA #PICTURE($A1FA)
  $A1FA,$01 Width: #N(#PEEK(#PC)) bytes.
  $A1FB,$01 Height: #N(#PEEK(#PC)) rows.
  $A1FC,$01 #CELLCOLOUR(#PEEK(#PC))
  $A1FD,$01 Tile: #N(#PEEK(#PC)).
L $A1FC,$02,$02
  $A200,$08 #UDG(#PC)
L $A200,$08,$02

b $A210 Graphics: Pigtail Third Mouth
@ $A210 label=Graphics_Pigtail_Third_Mouth
N $A210 #PICTURE($A210)
  $A210,$01 Width: #N(#PEEK(#PC)) bytes.
  $A211,$01 Height: #N(#PEEK(#PC)) rows.
  $A212,$01 #CELLCOLOUR(#PEEK(#PC))
  $A213,$01 Tile: #N(#PEEK(#PC)).
L $A212,$02,$02
  $A216,$08 #UDG(#PC)
L $A216,$08,$02

b $A226 Graphics: Pigtail Face
@ $A226 label=Graphics_Pigtail_Face
N $A226 #PICTURE($A226)
  $A226,$01 Width: #N(#PEEK(#PC)) bytes.
  $A227,$01 Height: #N(#PEEK(#PC)) rows.
  $A228,$01 #CELLCOLOUR(#PEEK(#PC))
  $A229,$01 Tile: #N(#PEEK(#PC)).
L $A228,$02,$60
  $A2E8,$08 #UDG(#PC)
L $A2E8,$08,$3B

b $A4C0 Graphics: Blue Moustache First Mouth
@ $A4C0 label=Graphics_Blue_Moustache_First_Mouth
N $A4C0 #PICTURE($A4C0)
  $A4C0,$01 Width: #N(#PEEK(#PC)) bytes.
  $A4C1,$01 Height: #N(#PEEK(#PC)) rows.
  $A4C2,$01 #CELLCOLOUR(#PEEK(#PC))
  $A4C3,$01 Tile: #N(#PEEK(#PC)).
L $A4C2,$02,$02
  $A4C6,$08 #UDG(#PC)
L $A4C6,$08,$02

b $A4D6 Graphics: Blue Moustache Second Mouth
@ $A4D6 label=Graphics_Blue_Moustache_Second_Mouth
N $A4D6 #PICTURE($A4D6)
  $A4D6,$01 Width: #N(#PEEK(#PC)) bytes.
  $A4D7,$01 Height: #N(#PEEK(#PC)) rows.
  $A4D8,$01 #CELLCOLOUR(#PEEK(#PC))
  $A4D9,$01 Tile: #N(#PEEK(#PC)).
L $A4D8,$02,$02
  $A4DC,$08 #UDG(#PC)
L $A4DC,$08,$02

b $A4EC Graphics: Blue Moustache Third Mouth
@ $A4EC label=Graphics_Blue_Moustache_Third_Mouth
N $A4EC #PICTURE($A4EC)
  $A4EC,$01 Width: #N(#PEEK(#PC)) bytes.
  $A4ED,$01 Height: #N(#PEEK(#PC)) rows.
  $A4EE,$01 #CELLCOLOUR(#PEEK(#PC))
  $A4EF,$01 Tile: #N(#PEEK(#PC)).
L $A4EE,$02,$02
  $A4F2,$08 #UDG(#PC)
L $A4F2,$08,$02

b $A502 Graphics: Blue Moustache Face
@ $A502 label=Graphics_Blue_Moustache_Face
N $A502 #PICTURE($A502)
  $A502,$01 Width: #N(#PEEK(#PC)) bytes.
  $A503,$01 Height: #N(#PEEK(#PC)) rows.
  $A504,$01 #CELLCOLOUR(#PEEK(#PC))
  $A505,$01 Tile: #N(#PEEK(#PC)).
L $A504,$02,$60
  $A5C4,$08 #UDG(#PC)
L $A5C4,$08,$3F

b $A7BC Graphics: Pink Lips First Mouth
@ $A7BC label=Graphics_Pink_Lips_First_Mouth
N $A7BC #PICTURE($A7BC)
  $A7BC,$01 Width: #N(#PEEK(#PC)) bytes.
  $A7BD,$01 Height: #N(#PEEK(#PC)) rows.
  $A7BE,$01 #CELLCOLOUR(#PEEK(#PC))
  $A7BF,$01 Tile: #N(#PEEK(#PC)).
L $A7BE,$02,$0C
  $A7D6,$08 #UDG(#PC)
L $A7D6,$08,$0B

b $A82E Graphics: Pink Lips Second Mouth
@ $A82E label=Graphics_Pink_Lips_Second_Mouth
N $A82E #PICTURE($A82E)
  $A82E,$01 Width: #N(#PEEK(#PC)) bytes.
  $A82F,$01 Height: #N(#PEEK(#PC)) rows.
  $A830,$01 #CELLCOLOUR(#PEEK(#PC))
  $A831,$01 Tile: #N(#PEEK(#PC)).
L $A830,$02,$0C
  $A848,$08 #UDG(#PC)
L $A848,$08,$0B

b $A8A0 Graphics: Pink Lips Third Mouth
@ $A8A0 label=Graphics_Pink_Lips_Third_Mouth
N $A8A0 #PICTURE($A8A0)
  $A8A0,$01 Width: #N(#PEEK(#PC)) bytes.
  $A8A1,$01 Height: #N(#PEEK(#PC)) rows.
  $A8A2,$01 #CELLCOLOUR(#PEEK(#PC))
  $A8A3,$01 Tile: #N(#PEEK(#PC)).
L $A8A2,$02,$0C
  $A8BA,$08 #UDG(#PC)
L $A8BA,$08,$0B

b $A912 Graphics: Pink Lips Face
@ $A912 label=Graphics_Pink_Lips_Face
N $A912 #PICTURE($A912)
  $A912,$01 Width: #N(#PEEK(#PC)) bytes.
  $A913,$01 Height: #N(#PEEK(#PC)) rows.
  $A914,$01 #CELLCOLOUR(#PEEK(#PC))
  $A915,$01 Tile: #N(#PEEK(#PC)).
L $A914,$02,$60
  $A9D4,$08 #UDG(#PC)
L $A9D4,$08,$3C

b $ABB4 Graphics: Long Black Hair First Mouth
@ $ABB4 label=Graphics_Long_Black_Hair_First_Mouth
N $ABB4 #PICTURE($ABB4)
  $ABB4,$01 Width: #N(#PEEK(#PC)) bytes.
  $ABB5,$01 Height: #N(#PEEK(#PC)) rows.
  $ABB6,$01 #CELLCOLOUR(#PEEK(#PC))
  $ABB7,$01 Tile: #N(#PEEK(#PC)).
L $ABB6,$02,$02
  $ABBA,$08 #UDG(#PC)
L $ABBA,$08,$02

b $ABCA Graphics: Long Black Hair Second Mouth
@ $ABCA label=Graphics_Long_Black_Hair_Second_Mouth
N $ABCA #PICTURE($ABCA)
  $ABCA,$01 Width: #N(#PEEK(#PC)) bytes.
  $ABCB,$01 Height: #N(#PEEK(#PC)) rows.
  $ABCC,$01 #CELLCOLOUR(#PEEK(#PC))
  $ABCD,$01 Tile: #N(#PEEK(#PC)).
L $ABCC,$02,$02
  $ABD0,$08 #UDG(#PC)
L $ABD0,$08,$02

b $ABE0 Graphics: Long Black Hair Third Mouth
@ $ABE0 label=Graphics_Long_Black_Hair_Third_Mouth
N $ABE0 #PICTURE($ABE0)
  $ABE0,$01 Width: #N(#PEEK(#PC)) bytes.
  $ABE1,$01 Height: #N(#PEEK(#PC)) rows.
  $ABE2,$01 #CELLCOLOUR(#PEEK(#PC))
  $ABE3,$01 Tile: #N(#PEEK(#PC)).
L $ABE2,$02,$02
  $ABE6,$08 #UDG(#PC)
L $ABE6,$08,$02

b $ABF6 Graphics: Long Black Hair Face
@ $ABF6 label=Graphics_Long_Black_Hair_Face
N $ABF6 #PICTURE($ABF6)
  $ABF6,$01 Width: #N(#PEEK(#PC)) bytes.
  $ABF7,$01 Height: #N(#PEEK(#PC)) rows.
  $ABF8,$01 #CELLCOLOUR(#PEEK(#PC))
  $ABF9,$01 Tile: #N(#PEEK(#PC)).
L $ABF8,$02,$60
  $ACB8,$08 #UDG(#PC)
L $ACB8,$08,$3D

b $AEA0 Graphics: Bow Tie First Mouth
@ $AEA0 label=Graphics_Bow_Tie_First_Mouth
N $AEA0 #PICTURE($AEA0)
  $AEA0,$01 Width: #N(#PEEK(#PC)) bytes.
  $AEA1,$01 Height: #N(#PEEK(#PC)) rows.
  $AEA2,$01 #CELLCOLOUR(#PEEK(#PC))
  $AEA3,$01 Tile: #N(#PEEK(#PC)).
L $AEA2,$02,$02
  $AEA6,$08 #UDG(#PC)
L $AEA6,$08,$02

b $AEB6 Graphics: Bow Tie Second Mouth
@ $AEB6 label=Graphics_Bow_Tie_Second_Mouth
N $AEB6 #PICTURE($AEB6)
  $AEB6,$01 Width: #N(#PEEK(#PC)) bytes.
  $AEB7,$01 Height: #N(#PEEK(#PC)) rows.
  $AEB8,$01 #CELLCOLOUR(#PEEK(#PC))
  $AEB9,$01 Tile: #N(#PEEK(#PC)).
L $AEB8,$02,$02
  $AEBC,$08 #UDG(#PC)
L $AEBC,$08,$02

b $AECC Graphics: Bow Tie Third Mouth
@ $AECC label=Graphics_Bow_Tie_Third_Mouth
N $AECC #PICTURE($AECC)
  $AECC,$01 Width: #N(#PEEK(#PC)) bytes.
  $AECD,$01 Height: #N(#PEEK(#PC)) rows.
  $AECE,$01 #CELLCOLOUR(#PEEK(#PC))
  $AECF,$01 Tile: #N(#PEEK(#PC)).
L $AECE,$02,$02
  $AED2,$08 #UDG(#PC)
L $AED2,$08,$02

b $AEE2 Graphics: Bow Tie Face
@ $AEE2 label=Graphics_Bow_Tie_Face
N $AEE2 #PICTURE($AEE2)
  $AEE2,$01 Width: #N(#PEEK(#PC)) bytes.
  $AEE3,$01 Height: #N(#PEEK(#PC)) rows.
  $AEE4,$01 #CELLCOLOUR(#PEEK(#PC))
  $AEE5,$01 Tile: #N(#PEEK(#PC)).
L $AEE4,$02,$60
  $AFA4,$08 #UDG(#PC)
L $AFA4,$08,$35

b $B14C Graphics: Blond Hair First Mouth
@ $B14C label=Graphics_Blond_Hair_First_Mouth
N $B14C #PICTURE($B14C)
  $B14C,$01 Width: #N(#PEEK(#PC)) bytes.
  $B14D,$01 Height: #N(#PEEK(#PC)) rows.
  $B14E,$01 #CELLCOLOUR(#PEEK(#PC))
  $B14F,$01 Tile: #N(#PEEK(#PC)).
L $B14E,$02,$02
  $B152,$08 #UDG(#PC)
L $B152,$08,$02

b $B162 Graphics: Blond Hair Second Mouth
@ $B162 label=Graphics_Blond_Hair_Second_Mouth
N $B162 #PICTURE($B162)
  $B162,$01 Width: #N(#PEEK(#PC)) bytes.
  $B163,$01 Height: #N(#PEEK(#PC)) rows.
  $B164,$01 #CELLCOLOUR(#PEEK(#PC))
  $B165,$01 Tile: #N(#PEEK(#PC)).
L $B164,$02,$02
  $B168,$08 #UDG(#PC)
L $B168,$08,$02

b $B178 Graphics: Blond Hair Third Mouth
@ $B178 label=Graphics_Blond_Hair_Third_Mouth
N $B178 #PICTURE($B178)
  $B178,$01 Width: #N(#PEEK(#PC)) bytes.
  $B179,$01 Height: #N(#PEEK(#PC)) rows.
  $B17A,$01 #CELLCOLOUR(#PEEK(#PC))
  $B17B,$01 Tile: #N(#PEEK(#PC)).
L $B17A,$02,$02
  $B17E,$08 #UDG(#PC)
L $B17E,$08,$02

b $B18E Graphics: Blond Hair Face
@ $B18E label=Graphics_Blond_Hair_Face
N $B18E #PICTURE($B18E)
  $B18E,$01 Width: #N(#PEEK(#PC)) bytes.
  $B18F,$01 Height: #N(#PEEK(#PC)) rows.
  $B190,$01 #CELLCOLOUR(#PEEK(#PC))
  $B191,$01 Tile: #N(#PEEK(#PC)).
L $B190,$02,$60
  $B250,$08 #UDG(#PC)
L $B250,$08,$3D

b $B438 Graphics: Police Officer First Mouth
@ $B438 label=Graphics_Police_Officer_First_Mouth
N $B438 #PICTURE($B438)
  $B438,$01 Width: #N(#PEEK(#PC)) bytes.
  $B439,$01 Height: #N(#PEEK(#PC)) rows.
  $B43A,$01 #CELLCOLOUR(#PEEK(#PC))
  $B43B,$01 Tile: #N(#PEEK(#PC)).
L $B43A,$02,$02
  $B43E,$08 #UDG(#PC)
L $B43E,$08,$02

b $B44E Graphics: Police Officer Second Mouth
@ $B44E label=Graphics_Police_Officer_Second_Mouth
N $B44E #PICTURE($B44E)
  $B44E,$01 Width: #N(#PEEK(#PC)) bytes.
  $B44F,$01 Height: #N(#PEEK(#PC)) rows.
  $B450,$01 #CELLCOLOUR(#PEEK(#PC))
  $B451,$01 Tile: #N(#PEEK(#PC)).
L $B450,$02,$02
  $B454,$08 #UDG(#PC)
L $B454,$08,$02

b $B464 Graphics: Police Officer Third Mouth
@ $B464 label=Graphics_Police_Officer_Third_Mouth
N $B464 #PICTURE($B464)
  $B464,$01 Width: #N(#PEEK(#PC)) bytes.
  $B465,$01 Height: #N(#PEEK(#PC)) rows.
  $B466,$01 #CELLCOLOUR(#PEEK(#PC))
  $B467,$01 Tile: #N(#PEEK(#PC)).
L $B466,$02,$02
  $B46A,$08 #UDG(#PC)
L $B46A,$08,$02

b $B47A Graphics: Police Officer Face
@ $B47A label=Graphics_Police_Officer_Face
N $B47A #PICTURE($B47A)
  $B47A,$01 Width: #N(#PEEK(#PC)) bytes.
  $B47B,$01 Height: #N(#PEEK(#PC)) rows.
  $B47C,$01 #CELLCOLOUR(#PEEK(#PC))
  $B47D,$01 Tile: #N(#PEEK(#PC)).
L $B47C,$02,$60
  $B53C,$08 #UDG(#PC)
L $B53C,$08,$3D

b $B724 Graphics: Pay Phone Shelf
@ $B724 label=Graphics_Pay_Phone_Shelf
N $B724 #PICTURE($B724)
  $B724,$01 Width: #N(#PEEK(#PC)) bytes.
  $B725,$01 Height: #N(#PEEK(#PC)) rows.
  $B726,$01 #CELLCOLOUR(#PEEK(#PC))
  $B727,$01 Tile: #N(#PEEK(#PC)).
L $B726,$02,$20
  $B766,$08 #UDG(#PC)
L $B766,$08,$0C

b $B7C6 Graphics: Pay Phone
@ $B7C6 label=Graphics_Pay_Phone
N $B7C6 #PICTURE($B7C6)
  $B7C6,$01 Width: #N(#PEEK(#PC)) bytes.
  $B7C7,$01 Height: #N(#PEEK(#PC)) rows.
  $B7C8,$01 #CELLCOLOUR(#PEEK(#PC))
  $B7C9,$01 Tile: #N(#PEEK(#PC)).
L $B7C8,$02,$D8
  $B978,$08 #UDG(#PC)
L $B978,$08,$48

b $BBB8 Graphics: Duffel Bag Bottom
@ $BBB8 label=Graphics_Duffel_Bag_Bottom
N $BBB8 #PICTURE($BBB8)
  $BBB8,$01 Width: #N(#PEEK(#PC)) bytes.
  $BBB9,$01 Height: #N(#PEEK(#PC)) rows.
  $BBBA,$01 #CELLCOLOUR(#PEEK(#PC))
  $BBBB,$01 Tile: #N(#PEEK(#PC)).
L $BBBA,$02,$0B
  $BBD0,$08 #UDG(#PC)
L $BBD0,$08,$09

b $BC18 Graphics: Duffel Bag Handle
@ $BC18 label=Graphics_Duffel_Bag_Handle
N $BC18 #PICTURE($BC18)
  $BC18,$01 Width: #N(#PEEK(#PC)) bytes.
  $BC19,$01 Height: #N(#PEEK(#PC)) rows.
  $BC1A,$01 #CELLCOLOUR(#PEEK(#PC))
  $BC1B,$01 Tile: #N(#PEEK(#PC)).
L $BC1A,$02,$2D
  $BC74,$08 #UDG(#PC)
L $BC74,$08,$2A

b $BDC4 Graphics: Duffel Bag Side
@ $BDC4 label=Graphics_Duffel_Bag_Side
N $BDC4 #PICTURE($BDC4)
  $BDC4,$01 Width: #N(#PEEK(#PC)) bytes.
  $BDC5,$01 Height: #N(#PEEK(#PC)) rows.
  $BDC6,$01 #CELLCOLOUR(#PEEK(#PC))
  $BDC7,$01 Tile: #N(#PEEK(#PC)).
L $BDC6,$02,$0F
  $BDE4,$08 #UDG(#PC)
L $BDE4,$08,$02

b $BDF4 Graphics: Duffel Bag Top
@ $BDF4 label=Graphics_Duffel_Bag_Top
N $BDF4 #PICTURE($BDF4)
  $BDF4,$01 Width: #N(#PEEK(#PC)) bytes.
  $BDF5,$01 Height: #N(#PEEK(#PC)) rows.
  $BDF6,$01 #CELLCOLOUR(#PEEK(#PC))
  $BDF7,$01 Tile: #N(#PEEK(#PC)).
L $BDF6,$02,$16
  $BE22,$08 #UDG(#PC)
L $BE22,$08,$12

b $BEB2 Graphics: Bicycle
@ $BEB2 label=Graphics_Bicycle
N $BEB2 #PICTURE($BEB2)
  $BEB2,$01 Width: #N(#PEEK(#PC)) bytes.
  $BEB3,$01 Height: #N(#PEEK(#PC)) rows.
  $BEB4,$01 #CELLCOLOUR(#PEEK(#PC))
  $BEB5,$01 Tile: #N(#PEEK(#PC)).
L $BEB4,$02,$54
  $BF5C,$08 #UDG(#PC)
L $BF5C,$08,$2D

b $C0C4 Graphics: Open Drawer
@ $C0C4 label=Graphics_Open_Drawer
N $C0C4 #PICTURE($C0C4)
  $C0C4,$01 Width: #N(#PEEK(#PC)) bytes.
  $C0C5,$01 Height: #N(#PEEK(#PC)) rows.
  $C0C6,$01 #CELLCOLOUR(#PEEK(#PC))
  $C0C7,$01 Tile: #N(#PEEK(#PC)).
L $C0C6,$02,$37
  $C134,$08 #UDG(#PC)
L $C134,$08,$0A

b $C184 Graphics: Hidden Money
@ $C184 label=Graphics_Hidden_Money
N $C184 #PICTURE($C184)
  $C184,$01 Width: #N(#PEEK(#PC)) bytes.
  $C185,$01 Height: #N(#PEEK(#PC)) rows.
  $C186,$01 #CELLCOLOUR(#PEEK(#PC))
  $C187,$01 Tile: #N(#PEEK(#PC)).
L $C186,$02,$09
  $C198,$08 #UDG(#PC)
L $C198,$08,$09

b $C1E0 Graphics: Empty Hiding Place
@ $C1E0 label=Graphics_Empty_Hiding_Place
N $C1E0 #PICTURE($C1E0)
  $C1E0,$01 Width: #N(#PEEK(#PC)) bytes.
  $C1E1,$01 Height: #N(#PEEK(#PC)) rows.
  $C1E2,$01 #CELLCOLOUR(#PEEK(#PC))
  $C1E3,$01 Tile: #N(#PEEK(#PC)).
L $C1E2,$02,$09
  $C1F4,$08 #UDG(#PC)
L $C1F4,$08,$09

b $C23C Graphics: Taxi Driver
@ $C23C label=Graphics_Taxi_Driver
N $C23C #PICTURE($C23C)
  $C23C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C23D,$01 Height: #N(#PEEK(#PC)) rows.
  $C23E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C23F,$01 Tile: #N(#PEEK(#PC)).
L $C23E,$02,$0C
  $C256,$08 #UDG(#PC)
L $C256,$08,$0C

b $C2B6 Graphics: Empty Duffel Bag Space
@ $C2B6 label=Graphics_Empty_Duffel_Bag_Space
N $C2B6 #PICTURE($C2B6)
  $C2B6,$01 Width: #N(#PEEK(#PC)) bytes.
  $C2B7,$01 Height: #N(#PEEK(#PC)) rows.
  $C2B8,$01 #CELLCOLOUR(#PEEK(#PC))
  $C2B9,$01 Tile: #N(#PEEK(#PC)).
L $C2B8,$02,$05
  $C2C2,$08 #UDG(#PC)
L $C2C2,$08,$04

b $C2E2 Graphics: Table
@ $C2E2 label=Graphics_Table
N $C2E2 #PICTURE($C2E2)
  $C2E2,$01 Width: #N(#PEEK(#PC)) bytes.
  $C2E3,$01 Height: #N(#PEEK(#PC)) rows.
  $C2E4,$01 #CELLCOLOUR(#PEEK(#PC))
  $C2E5,$01 Tile: #N(#PEEK(#PC)).
L $C2E4,$02,$20
  $C324,$08 #UDG(#PC)
L $C324,$08,$0F

b $C39C Graphics: Locker
@ $C39C label=Graphics_Locker
N $C39C #PICTURE($C39C)
  $C39C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C39D,$01 Height: #N(#PEEK(#PC)) rows.
  $C39E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C39F,$01 Tile: #N(#PEEK(#PC)).
L $C39E,$02,$10
  $C3BE,$08 #UDG(#PC)
L $C3BE,$08,$0C

b $C41E Graphics: Teapot
@ $C41E label=Graphics_Teapot
N $C41E #PICTURE($C41E)
  $C41E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C41F,$01 Height: #N(#PEEK(#PC)) rows.
  $C420,$01 #CELLCOLOUR(#PEEK(#PC))
  $C421,$01 Tile: #N(#PEEK(#PC)).
L $C420,$02,$09
  $C432,$08 #UDG(#PC)
L $C432,$08,$08

b $C472 Graphics: Axe
@ $C472 label=Graphics_Axe
N $C472 #PICTURE($C472)
  $C472,$01 Width: #N(#PEEK(#PC)) bytes.
  $C473,$01 Height: #N(#PEEK(#PC)) rows.
  $C474,$01 #CELLCOLOUR(#PEEK(#PC))
  $C475,$01 Tile: #N(#PEEK(#PC)).
L $C474,$02,$06
  $C480,$08 #UDG(#PC)
L $C480,$08,$06

b $C4B0 Graphics: Cat
@ $C4B0 label=Graphics_Cat
N $C4B0 #PICTURE($C4B0)
  $C4B0,$01 Width: #N(#PEEK(#PC)) bytes.
  $C4B1,$01 Height: #N(#PEEK(#PC)) rows.
  $C4B2,$01 #CELLCOLOUR(#PEEK(#PC))
  $C4B3,$01 Tile: #N(#PEEK(#PC)).
L $C4B2,$02,$09
  $C4C4,$08 #UDG(#PC)
L $C4C4,$08,$09

b $C50C Graphics: Typewriter
@ $C50C label=Graphics_Typewriter
N $C50C #PICTURE($C50C)
  $C50C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C50D,$01 Height: #N(#PEEK(#PC)) rows.
  $C50E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C50F,$01 Tile: #N(#PEEK(#PC)).
L $C50E,$02,$09
  $C520,$08 #UDG(#PC)
L $C520,$08,$09

b $C568 Graphics: Mirrored Boot
@ $C568 label=Graphics_Mirrored_Boot
D $C568 Nothing in the game draws this picture. It is a mirror image of
. #R$C69C. Its colours were chosen for a different table, so only the sole can
. be seen.
N $C568 #PICTURE($C568)
  $C568,$01 Width: #N(#PEEK(#PC)) bytes.
  $C569,$01 Height: #N(#PEEK(#PC)) rows.
  $C56A,$01 #CELLCOLOUR(#PEEK(#PC))
  $C56B,$01 Tile: #N(#PEEK(#PC)).
L $C56A,$02,$09
  $C57C,$08 #UDG(#PC)
L $C57C,$08,$09

b $C5C4 Graphics: Corkscrew
@ $C5C4 label=Graphics_Corkscrew
D $C5C4 Nothing in the game draws this picture.
N $C5C4 #PICTURE($C5C4)
  $C5C4,$01 Width: #N(#PEEK(#PC)) bytes.
  $C5C5,$01 Height: #N(#PEEK(#PC)) rows.
  $C5C6,$01 #CELLCOLOUR(#PEEK(#PC))
  $C5C7,$01 Tile: #N(#PEEK(#PC)).
L $C5C6,$02,$06
  $C5D2,$08 #UDG(#PC)
L $C5D2,$08,$06

b $C602 Graphics: Coffee Grinder
@ $C602 label=Graphics_Coffee_Grinder
D $C602 Nothing in the game draws this picture.
N $C602 #PICTURE($C602)
  $C602,$01 Width: #N(#PEEK(#PC)) bytes.
  $C603,$01 Height: #N(#PEEK(#PC)) rows.
  $C604,$01 #CELLCOLOUR(#PEEK(#PC))
  $C605,$01 Tile: #N(#PEEK(#PC)).
L $C604,$02,$09
  $C616,$08 #UDG(#PC)
L $C616,$08,$09

b $C65E Graphics: Glasses
@ $C65E label=Graphics_Glasses
D $C65E Nothing in the game draws this picture.
N $C65E #PICTURE($C65E)
  $C65E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C65F,$01 Height: #N(#PEEK(#PC)) rows.
  $C660,$01 #CELLCOLOUR(#PEEK(#PC))
  $C661,$01 Tile: #N(#PEEK(#PC)).
L $C660,$02,$06
  $C66C,$08 #UDG(#PC)
L $C66C,$08,$06

b $C69C Graphics: Boot
@ $C69C label=Graphics_Boot
N $C69C #PICTURE($C69C)
  $C69C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C69D,$01 Height: #N(#PEEK(#PC)) rows.
  $C69E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C69F,$01 Tile: #N(#PEEK(#PC)).
L $C69E,$02,$09
  $C6B0,$08 #UDG(#PC)
L $C6B0,$08,$09

b $C6F8 Graphics: Comb
@ $C6F8 label=Graphics_Comb
N $C6F8 #PICTURE($C6F8)
  $C6F8,$01 Width: #N(#PEEK(#PC)) bytes.
  $C6F9,$01 Height: #N(#PEEK(#PC)) rows.
  $C6FA,$01 #CELLCOLOUR(#PEEK(#PC))
  $C6FB,$01 Tile: #N(#PEEK(#PC)).
L $C6FA,$02,$06
  $C706,$08 #UDG(#PC)
L $C706,$08,$05

b $C72E Graphics: Horseshoe
@ $C72E label=Graphics_Horseshoe
N $C72E #PICTURE($C72E)
  $C72E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C72F,$01 Height: #N(#PEEK(#PC)) rows.
  $C730,$01 #CELLCOLOUR(#PEEK(#PC))
  $C731,$01 Tile: #N(#PEEK(#PC)).
L $C730,$02,$09
  $C742,$08 #UDG(#PC)
L $C742,$08,$08

b $C782 Graphics: Passport
@ $C782 label=Graphics_Passport
N $C782 #PICTURE($C782)
  $C782,$01 Width: #N(#PEEK(#PC)) bytes.
  $C783,$01 Height: #N(#PEEK(#PC)) rows.
  $C784,$01 #CELLCOLOUR(#PEEK(#PC))
  $C785,$01 Tile: #N(#PEEK(#PC)).
L $C784,$02,$06
  $C790,$08 #UDG(#PC)
L $C790,$08,$06

b $C7C0 Graphics: Beaver
@ $C7C0 label=Graphics_Beaver
N $C7C0 #PICTURE($C7C0)
  $C7C0,$01 Width: #N(#PEEK(#PC)) bytes.
  $C7C1,$01 Height: #N(#PEEK(#PC)) rows.
  $C7C2,$01 #CELLCOLOUR(#PEEK(#PC))
  $C7C3,$01 Tile: #N(#PEEK(#PC)).
L $C7C2,$02,$09
  $C7D4,$08 #UDG(#PC)
L $C7D4,$08,$08

b $C814 Graphics: Watch
@ $C814 label=Graphics_Watch
N $C814 #PICTURE($C814)
  $C814,$01 Width: #N(#PEEK(#PC)) bytes.
  $C815,$01 Height: #N(#PEEK(#PC)) rows.
  $C816,$01 #CELLCOLOUR(#PEEK(#PC))
  $C817,$01 Tile: #N(#PEEK(#PC)).
L $C816,$02,$03
  $C81C,$08 #UDG(#PC)
L $C81C,$08,$02

b $C82C Graphics: Saw
@ $C82C label=Graphics_Saw
N $C82C #PICTURE($C82C)
  $C82C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C82D,$01 Height: #N(#PEEK(#PC)) rows.
  $C82E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C82F,$01 Tile: #N(#PEEK(#PC)).
L $C82E,$02,$03
  $C834,$08 #UDG(#PC)
L $C834,$08,$03

b $C84C Graphics: Camera
@ $C84C label=Graphics_Camera
N $C84C #PICTURE($C84C)
  $C84C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C84D,$01 Height: #N(#PEEK(#PC)) rows.
  $C84E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C84F,$01 Tile: #N(#PEEK(#PC)).
L $C84E,$02,$06
  $C85A,$08 #UDG(#PC)
L $C85A,$08,$06

b $C88A Graphics: Pen
@ $C88A label=Graphics_Pen
N $C88A #PICTURE($C88A)
  $C88A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C88B,$01 Height: #N(#PEEK(#PC)) rows.
  $C88C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C88D,$01 Tile: #N(#PEEK(#PC)).
L $C88C,$02,$03
  $C892,$08 #UDG(#PC)
L $C892,$08,$03

b $C8AA Graphics: Necklace
@ $C8AA label=Graphics_Necklace
N $C8AA #PICTURE($C8AA)
  $C8AA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C8AB,$01 Height: #N(#PEEK(#PC)) rows.
  $C8AC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C8AD,$01 Tile: #N(#PEEK(#PC)).
L $C8AC,$02,$04
  $C8B4,$08 #UDG(#PC)
L $C8B4,$08,$04

b $C8D4 Graphics: Torch
@ $C8D4 label=Graphics_Torch
N $C8D4 #PICTURE($C8D4)
  $C8D4,$01 Width: #N(#PEEK(#PC)) bytes.
  $C8D5,$01 Height: #N(#PEEK(#PC)) rows.
  $C8D6,$01 #CELLCOLOUR(#PEEK(#PC))
  $C8D7,$01 Tile: #N(#PEEK(#PC)).
L $C8D6,$02,$06
  $C8E2,$08 #UDG(#PC)
L $C8E2,$08,$06

b $C912 Graphics: Knife
@ $C912 label=Graphics_Knife
N $C912 #PICTURE($C912)
  $C912,$01 Width: #N(#PEEK(#PC)) bytes.
  $C913,$01 Height: #N(#PEEK(#PC)) rows.
  $C914,$01 #CELLCOLOUR(#PEEK(#PC))
  $C915,$01 Tile: #N(#PEEK(#PC)).
L $C914,$02,$03
  $C91A,$08 #UDG(#PC)
L $C91A,$08,$03

b $C932 Graphics: Candlestick
@ $C932 label=Graphics_Candlestick
N $C932 #PICTURE($C932)
  $C932,$01 Width: #N(#PEEK(#PC)) bytes.
  $C933,$01 Height: #N(#PEEK(#PC)) rows.
  $C934,$01 #CELLCOLOUR(#PEEK(#PC))
  $C935,$01 Tile: #N(#PEEK(#PC)).
L $C934,$02,$09
  $C946,$08 #UDG(#PC)
L $C946,$08,$07

b $C97E Graphics: Bottle
@ $C97E label=Graphics_Bottle
N $C97E #PICTURE($C97E)
  $C97E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C97F,$01 Height: #N(#PEEK(#PC)) rows.
  $C980,$01 #CELLCOLOUR(#PEEK(#PC))
  $C981,$01 Tile: #N(#PEEK(#PC)).
L $C980,$02,$06
  $C98C,$08 #UDG(#PC)
L $C98C,$08,$06

b $C9BC Graphics: Iron
@ $C9BC label=Graphics_Iron
N $C9BC #PICTURE($C9BC)
  $C9BC,$01 Width: #N(#PEEK(#PC)) bytes.
  $C9BD,$01 Height: #N(#PEEK(#PC)) rows.
  $C9BE,$01 #CELLCOLOUR(#PEEK(#PC))
  $C9BF,$01 Tile: #N(#PEEK(#PC)).
L $C9BE,$02,$06
  $C9CA,$08 #UDG(#PC)
L $C9CA,$08,$06

b $C9FA Graphics: Key
@ $C9FA label=Graphics_Key
D $C9FA Nothing in the game draws this picture.
N $C9FA #PICTURE($C9FA)
  $C9FA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C9FB,$01 Height: #N(#PEEK(#PC)) rows.
  $C9FC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C9FD,$01 Tile: #N(#PEEK(#PC)).
L $C9FC,$02,$03
  $CA02,$08 #UDG(#PC)
L $CA02,$08,$03

b $CA1A Graphics: Cactus
@ $CA1A label=Graphics_Cactus
N $CA1A #PICTURE($CA1A)
  $CA1A,$01 Width: #N(#PEEK(#PC)) bytes.
  $CA1B,$01 Height: #N(#PEEK(#PC)) rows.
  $CA1C,$01 #CELLCOLOUR(#PEEK(#PC))
  $CA1D,$01 Tile: #N(#PEEK(#PC)).
L $CA1C,$02,$06
  $CA28,$08 #UDG(#PC)
L $CA28,$08,$06

b $CA58 Graphics: Trumpet
@ $CA58 label=Graphics_Trumpet
N $CA58 #PICTURE($CA58)
  $CA58,$01 Width: #N(#PEEK(#PC)) bytes.
  $CA59,$01 Height: #N(#PEEK(#PC)) rows.
  $CA5A,$01 #CELLCOLOUR(#PEEK(#PC))
  $CA5B,$01 Tile: #N(#PEEK(#PC)).
L $CA5A,$02,$06
  $CA66,$08 #UDG(#PC)
L $CA66,$08,$06

b $CA96 Graphics: Duffel Bag In Room
@ $CA96 label=Graphics_Duffel_Bag_In_Room
N $CA96 #PICTURE($CA96)
  $CA96,$01 Width: #N(#PEEK(#PC)) bytes.
  $CA97,$01 Height: #N(#PEEK(#PC)) rows.
  $CA98,$01 #CELLCOLOUR(#PEEK(#PC))
  $CA99,$01 Tile: #N(#PEEK(#PC)).
L $CA98,$02,$14
  $CAC0,$08 #UDG(#PC)
L $CAC0,$08,$13

b $CB58 Graphics: Open Right Cupboard Door
@ $CB58 label=Graphics_Open_Right_Cupboard_Door
N $CB58 #PICTURE($CB58)
  $CB58,$01 Width: #N(#PEEK(#PC)) bytes.
  $CB59,$01 Height: #N(#PEEK(#PC)) rows.
  $CB5A,$01 #CELLCOLOUR(#PEEK(#PC))
  $CB5B,$01 Tile: #N(#PEEK(#PC)).
L $CB5A,$02,$14
  $CB82,$08 #UDG(#PC)
L $CB82,$08,$06

b $CBB2 Graphics: Open Left Cupboard Door
@ $CBB2 label=Graphics_Open_Left_Cupboard_Door
N $CBB2 #PICTURE($CBB2)
  $CBB2,$01 Width: #N(#PEEK(#PC)) bytes.
  $CBB3,$01 Height: #N(#PEEK(#PC)) rows.
  $CBB4,$01 #CELLCOLOUR(#PEEK(#PC))
  $CBB5,$01 Tile: #N(#PEEK(#PC)).
L $CBB4,$02,$14
  $CBDC,$08 #UDG(#PC)
L $CBDC,$08,$06

b $CC0C Graphics: Closed Right Cupboard Door
@ $CC0C label=Graphics_Closed_Right_Cupboard_Door
N $CC0C #PICTURE($CC0C)
  $CC0C,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC0D,$01 Height: #N(#PEEK(#PC)) rows.
  $CC0E,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC0F,$01 Tile: #N(#PEEK(#PC)).
L $CC0E,$02,$14
  $CC36,$08 #UDG(#PC)
L $CC36,$08,$0A

b $CC86 Graphics: Closed Left Cupboard Door
@ $CC86 label=Graphics_Closed_Left_Cupboard_Door
N $CC86 #PICTURE($CC86)
  $CC86,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC87,$01 Height: #N(#PEEK(#PC)) rows.
  $CC88,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC89,$01 Tile: #N(#PEEK(#PC)).
L $CC88,$02,$14
  $CCB0,$08 #UDG(#PC)
L $CCB0,$08,$0A

b $CD00 Graphics: Closed Drawer
@ $CD00 label=Graphics_Closed_Drawer
N $CD00 #PICTURE($CD00)
  $CD00,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD01,$01 Height: #N(#PEEK(#PC)) rows.
  $CD02,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD03,$01 Tile: #N(#PEEK(#PC)).
L $CD02,$02,$04
  $CD0A,$08 #UDG(#PC)
L $CD0A,$08,$04

b $CD2A Graphics: Lift Wall
@ $CD2A label=Graphics_Lift_Wall
N $CD2A #PICTURE($CD2A)
  $CD2A,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD2B,$01 Height: #N(#PEEK(#PC)) rows.
  $CD2C,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD2D,$01 Tile: #N(#PEEK(#PC)).
L $CD2C,$02,$28
  $CD7C,$08 #UDG(#PC)

b $CD84 Graphics: Window
@ $CD84 label=Graphics_Window
N $CD84 #PICTURE($CD84)
  $CD84,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD85,$01 Height: #N(#PEEK(#PC)) rows.
  $CD86,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD87,$01 Tile: #N(#PEEK(#PC)).
L $CD86,$02,$10
  $CDA6,$08 #UDG(#PC)
L $CDA6,$08,$07

b $CDDE Graphics: Stairs Window
@ $CDDE label=Graphics_Stairs_Window
N $CDDE #PICTURE($CDDE)
  $CDDE,$01 Width: #N(#PEEK(#PC)) bytes.
  $CDDF,$01 Height: #N(#PEEK(#PC)) rows.
  $CDE0,$01 #CELLCOLOUR(#PEEK(#PC))
  $CDE1,$01 Tile: #N(#PEEK(#PC)).
L $CDE0,$02,$0A
  $CDF4,$08 #UDG(#PC)
L $CDF4,$08,$05

b $CE1C Graphics: Lower Lift Door
@ $CE1C label=Graphics_Lower_Lift_Door
N $CE1C #PICTURE($CE1C)
  $CE1C,$01 Width: #N(#PEEK(#PC)) bytes.
  $CE1D,$01 Height: #N(#PEEK(#PC)) rows.
  $CE1E,$01 #CELLCOLOUR(#PEEK(#PC))
  $CE1F,$01 Tile: #N(#PEEK(#PC)).
L $CE1E,$02,$06
  $CE2A,$08 #UDG(#PC)
L $CE2A,$08,$04

b $CE4A Graphics: Stairs Lift Door
@ $CE4A label=Graphics_Stairs_Lift_Door
N $CE4A #PICTURE($CE4A)
  $CE4A,$01 Width: #N(#PEEK(#PC)) bytes.
  $CE4B,$01 Height: #N(#PEEK(#PC)) rows.
  $CE4C,$01 #CELLCOLOUR(#PEEK(#PC))
  $CE4D,$01 Tile: #N(#PEEK(#PC)).
L $CE4C,$02,$28
  $CE9C,$08 #UDG(#PC)
L $CE9C,$08,$10

b $CF1C Graphics: Lift Wall And Floor
@ $CF1C label=Graphics_Lift_Wall_And_Floor
N $CF1C #PICTURE($CF1C)
  $CF1C,$01 Width: #N(#PEEK(#PC)) bytes.
  $CF1D,$01 Height: #N(#PEEK(#PC)) rows.
  $CF1E,$01 #CELLCOLOUR(#PEEK(#PC))
  $CF1F,$01 Tile: #N(#PEEK(#PC)).
L $CF1E,$02,$28
  $CF6E,$08 #UDG(#PC)

b $CF76 Graphics: Stairs Right Side
@ $CF76 label=Graphics_Stairs_Right_Side
N $CF76 #PICTURE($CF76)
  $CF76,$01 Width: #N(#PEEK(#PC)) bytes.
  $CF77,$01 Height: #N(#PEEK(#PC)) rows.
  $CF78,$01 #CELLCOLOUR(#PEEK(#PC))
  $CF79,$01 Tile: #N(#PEEK(#PC)).
L $CF78,$02,$50
  $D018,$08 #UDG(#PC)
L $D018,$08,$11

b $D0A0 Graphics: Staircase
@ $D0A0 label=Graphics_Staircase
N $D0A0 #PICTURE($D0A0)
  $D0A0,$01 Width: #N(#PEEK(#PC)) bytes.
  $D0A1,$01 Height: #N(#PEEK(#PC)) rows.
  $D0A2,$01 #CELLCOLOUR(#PEEK(#PC))
  $D0A3,$01 Tile: #N(#PEEK(#PC)).
L $D0A2,$02,$0140
  $D322,$08 #UDG(#PC)
L $D322,$08,$1F

b $D41A Graphics: Stairs Left Wall
@ $D41A label=Graphics_Stairs_Left_Wall
N $D41A #PICTURE($D41A)
  $D41A,$01 Width: #N(#PEEK(#PC)) bytes.
  $D41B,$01 Height: #N(#PEEK(#PC)) rows.
  $D41C,$01 #CELLCOLOUR(#PEEK(#PC))
  $D41D,$01 Tile: #N(#PEEK(#PC)).
L $D41C,$02,$54
  $D4C4,$08 #UDG(#PC)
L $D4C4,$08,$04

b $D4E4 Graphics: Room
@ $D4E4 label=Graphics_Room
N $D4E4 #PICTURE($D4E4)
  $D4E4,$01 Width: #N(#PEEK(#PC)) bytes.
  $D4E5,$01 Height: #N(#PEEK(#PC)) rows.
  $D4E6,$01 #CELLCOLOUR(#PEEK(#PC))
  $D4E7,$01 Tile: #N(#PEEK(#PC)).
L $D4E6,$02,$01F8
  $D8D6,$08 #UDG(#PC)
L $D8D6,$08,$6F

b $DC4E Graphics: Coffin
@ $DC4E label=Graphics_Coffin
N $DC4E #PICTURE($DC4E)
  $DC4E,$01 Width: #N(#PEEK(#PC)) bytes.
  $DC4F,$01 Height: #N(#PEEK(#PC)) rows.
  $DC50,$01 #CELLCOLOUR(#PEEK(#PC))
  $DC51,$01 Tile: #N(#PEEK(#PC)).
L $DC50,$02,$54
  $DCF8,$08 #UDG(#PC)
L $DCF8,$08,$28

b $DE38 Graphics: Coffin Top
@ $DE38 label=Graphics_Coffin_Top
N $DE38 #PICTURE($DE38)
  $DE38,$01 Width: #N(#PEEK(#PC)) bytes.
  $DE39,$01 Height: #N(#PEEK(#PC)) rows.
  $DE3A,$01 #CELLCOLOUR(#PEEK(#PC))
  $DE3B,$01 Tile: #N(#PEEK(#PC)).
L $DE3A,$02,$0E
  $DE56,$08 #UDG(#PC)
L $DE56,$08,$0B

b $DEAE Graphics: Cross
@ $DEAE label=Graphics_Cross
N $DEAE #PICTURE($DEAE)
  $DEAE,$01 Width: #N(#PEEK(#PC)) bytes.
  $DEAF,$01 Height: #N(#PEEK(#PC)) rows.
  $DEB0,$01 #CELLCOLOUR(#PEEK(#PC))
  $DEB1,$01 Tile: #N(#PEEK(#PC)).
L $DEB0,$02,$14
  $DED8,$08 #UDG(#PC)
L $DED8,$08,$05

b $DF00 Graphics: Grass
@ $DF00 label=Graphics_Grass
N $DF00 #PICTURE($DF00)
  $DF00,$01 Width: #N(#PEEK(#PC)) bytes.
  $DF01,$01 Height: #N(#PEEK(#PC)) rows.
  $DF02,$01 #CELLCOLOUR(#PEEK(#PC))
  $DF03,$01 Tile: #N(#PEEK(#PC)).
L $DF02,$02,$07
  $DF10,$08 #UDG(#PC)
L $DF10,$08,$05

b $DF38 Graphics: Straw Hat Third Mouth
@ $DF38 label=Graphics_Straw_Hat_Third_Mouth
N $DF38 #PICTURE($DF38)
  $DF38,$01 Width: #N(#PEEK(#PC)) bytes.
  $DF39,$01 Height: #N(#PEEK(#PC)) rows.
  $DF3A,$01 #CELLCOLOUR(#PEEK(#PC))
  $DF3B,$01 Tile: #N(#PEEK(#PC)).
L $DF3A,$02,$06
  $DF46,$08 #UDG(#PC)
L $DF46,$08,$06

b $DF76 Graphics: Entrance Doors
@ $DF76 label=Graphics_Entrance_Doors
N $DF76 #PICTURE($DF76)
  $DF76,$01 Width: #N(#PEEK(#PC)) bytes.
  $DF77,$01 Height: #N(#PEEK(#PC)) rows.
  $DF78,$01 #CELLCOLOUR(#PEEK(#PC))
  $DF79,$01 Tile: #N(#PEEK(#PC)).
L $DF78,$02,$60
  $E038,$08 #UDG(#PC)
L $E038,$08,$28

b $E178 Graphics: Cistern Pipe
@ $E178 label=Graphics_Cistern_Pipe
N $E178 #PICTURE($E178)
  $E178,$01 Width: #N(#PEEK(#PC)) bytes.
  $E179,$01 Height: #N(#PEEK(#PC)) rows.
  $E17A,$01 #CELLCOLOUR(#PEEK(#PC))
  $E17B,$01 Tile: #N(#PEEK(#PC)).
L $E17A,$02,$0D
  $E194,$08 #UDG(#PC)

b $E19C Graphics: Cistern Chain
@ $E19C label=Graphics_Cistern_Chain
N $E19C #PICTURE($E19C)
  $E19C,$01 Width: #N(#PEEK(#PC)) bytes.
  $E19D,$01 Height: #N(#PEEK(#PC)) rows.
  $E19E,$01 #CELLCOLOUR(#PEEK(#PC))
  $E19F,$01 Tile: #N(#PEEK(#PC)).
L $E19E,$02,$06
  $E1AA,$08 #UDG(#PC)
L $E1AA,$08,$04

b $E1CA Graphics: Cistern
@ $E1CA label=Graphics_Cistern
N $E1CA #PICTURE($E1CA)
  $E1CA,$01 Width: #N(#PEEK(#PC)) bytes.
  $E1CB,$01 Height: #N(#PEEK(#PC)) rows.
  $E1CC,$01 #CELLCOLOUR(#PEEK(#PC))
  $E1CD,$01 Tile: #N(#PEEK(#PC)).
L $E1CC,$02,$3C
  $E244,$08 #UDG(#PC)
L $E244,$08,$27

b $E37C Graphics: Toilet Seat
@ $E37C label=Graphics_Toilet_Seat
N $E37C #PICTURE($E37C)
  $E37C,$01 Width: #N(#PEEK(#PC)) bytes.
  $E37D,$01 Height: #N(#PEEK(#PC)) rows.
  $E37E,$01 #CELLCOLOUR(#PEEK(#PC))
  $E37F,$01 Tile: #N(#PEEK(#PC)).
L $E37E,$02,$0C
  $E396,$08 #UDG(#PC)
L $E396,$08,$0A

b $E3E6 Graphics: Cyan Strip
@ $E3E6 label=Graphics_Cyan_Strip
D $E3E6 Nothing in the game draws this picture.
N $E3E6 #PICTURE($E3E6)
  $E3E6,$01 Width: #N(#PEEK(#PC)) bytes.
  $E3E7,$01 Height: #N(#PEEK(#PC)) rows.
  $E3E8,$01 #CELLCOLOUR(#PEEK(#PC))
  $E3E9,$01 Tile: #N(#PEEK(#PC)).
L $E3E8,$02,$04
  $E3F0,$08 #UDG(#PC)

b $E3F8 Graphics: Alarm Panel
@ $E3F8 label=Graphics_Alarm_Panel
N $E3F8 #PICTURE($E3F8)
  $E3F8,$01 Width: #N(#PEEK(#PC)) bytes.
  $E3F9,$01 Height: #N(#PEEK(#PC)) rows.
  $E3FA,$01 #CELLCOLOUR(#PEEK(#PC))
  $E3FB,$01 Tile: #N(#PEEK(#PC)).
L $E3FA,$02,$06
  $E406,$08 #UDG(#PC)
L $E406,$08,$06

b $E436 Graphics: Floor Sign
@ $E436 label=Graphics_Floor_Sign
N $E436 #PICTURE($E436)
  $E436,$01 Width: #N(#PEEK(#PC)) bytes.
  $E437,$01 Height: #N(#PEEK(#PC)) rows.
  $E438,$01 #CELLCOLOUR(#PEEK(#PC))
  $E439,$01 Tile: #N(#PEEK(#PC)).
L $E438,$02,$07
  $E446,$08 #UDG(#PC)
L $E446,$08,$06

b $E476 Graphics: Keypad
@ $E476 label=Graphics_Keypad
N $E476 #PICTURE($E476)
  $E476,$01 Width: #N(#PEEK(#PC)) bytes.
  $E477,$01 Height: #N(#PEEK(#PC)) rows.
  $E478,$01 #CELLCOLOUR(#PEEK(#PC))
  $E479,$01 Tile: #N(#PEEK(#PC)).
L $E478,$02,$0C
  $E490,$08 #UDG(#PC)
L $E490,$08,$0C

b $E4F0 Graphics: Lift Threshold
@ $E4F0 label=Graphics_Lift_Threshold
N $E4F0 #PICTURE($E4F0)
  $E4F0,$01 Width: #N(#PEEK(#PC)) bytes.
  $E4F1,$01 Height: #N(#PEEK(#PC)) rows.
  $E4F2,$01 #CELLCOLOUR(#PEEK(#PC))
  $E4F3,$01 Tile: #N(#PEEK(#PC)).
L $E4F2,$02,$0E
  $E50E,$08 #UDG(#PC)
L $E50E,$08,$05

b $E536 Graphics: Lift Ceiling
@ $E536 label=Graphics_Lift_Ceiling
N $E536 #PICTURE($E536)
  $E536,$01 Width: #N(#PEEK(#PC)) bytes.
  $E537,$01 Height: #N(#PEEK(#PC)) rows.
  $E538,$01 #CELLCOLOUR(#PEEK(#PC))
  $E539,$01 Tile: #N(#PEEK(#PC)).
L $E538,$02,$10
  $E558,$08 #UDG(#PC)
L $E558,$08,$02

b $E568 Graphics: Lift Work Panel
@ $E568 label=Graphics_Lift_Work_Panel
N $E568 #PICTURE($E568)
  $E568,$01 Width: #N(#PEEK(#PC)) bytes.
  $E569,$01 Height: #N(#PEEK(#PC)) rows.
  $E56A,$01 #CELLCOLOUR(#PEEK(#PC))
  $E56B,$01 Tile: #N(#PEEK(#PC)).
L $E56A,$02,$20
  $E5AA,$08 #UDG(#PC)
L $E5AA,$08,$0E

b $E61A Graphics: Way Down Sign
@ $E61A label=Graphics_Way_Down_Sign
N $E61A #PICTURE($E61A)
  $E61A,$01 Width: #N(#PEEK(#PC)) bytes.
  $E61B,$01 Height: #N(#PEEK(#PC)) rows.
  $E61C,$01 #CELLCOLOUR(#PEEK(#PC))
  $E61D,$01 Tile: #N(#PEEK(#PC)).
L $E61C,$02,$0A
  $E630,$08 #UDG(#PC)
L $E630,$08,$0A

b $E680 Graphics: Left Wall Telephone
@ $E680 label=Graphics_Left_Wall_Telephone
N $E680 #PICTURE($E680)
  $E680,$01 Width: #N(#PEEK(#PC)) bytes.
  $E681,$01 Height: #N(#PEEK(#PC)) rows.
  $E682,$01 #CELLCOLOUR(#PEEK(#PC))
  $E683,$01 Tile: #N(#PEEK(#PC)).
L $E682,$02,$20
  $E6C2,$08 #UDG(#PC)
L $E6C2,$08,$18

b $E782 Graphics: Building Windows
@ $E782 label=Graphics_Building_Windows
N $E782 #PICTURE($E782)
  $E782,$01 Width: #N(#PEEK(#PC)) bytes.
  $E783,$01 Height: #N(#PEEK(#PC)) rows.
  $E784,$01 #CELLCOLOUR(#PEEK(#PC))
  $E785,$01 Tile: #N(#PEEK(#PC)).
L $E784,$02,$10
  $E7A4,$08 #UDG(#PC)
L $E7A4,$08,$06

b $E7D4 Graphics: Taxi Cab
@ $E7D4 label=Graphics_Taxi_Cab
N $E7D4 #PICTURE($E7D4)
  $E7D4,$01 Width: #N(#PEEK(#PC)) bytes.
  $E7D5,$01 Height: #N(#PEEK(#PC)) rows.
  $E7D6,$01 #CELLCOLOUR(#PEEK(#PC))
  $E7D7,$01 Tile: #N(#PEEK(#PC)).
L $E7D6,$02,$C0
  $E956,$08 #UDG(#PC)
L $E956,$08,$47

b $EB8E Graphics: Green Panel
@ $EB8E label=Graphics_Green_Panel
D $EB8E Nothing in the game draws this picture.
N $EB8E #PICTURE($EB8E)
  $EB8E,$01 Width: #N(#PEEK(#PC)) bytes.
  $EB8F,$01 Height: #N(#PEEK(#PC)) rows.
  $EB90,$01 #CELLCOLOUR(#PEEK(#PC))
  $EB91,$01 Tile: #N(#PEEK(#PC)).
L $EB90,$02,$14
  $EBB8,$08 #UDG(#PC)

b $EBC0 Graphics: Right Door Handle
@ $EBC0 label=Graphics_Right_Door_Handle
N $EBC0 #PICTURE($EBC0)
  $EBC0,$01 Width: #N(#PEEK(#PC)) bytes.
  $EBC1,$01 Height: #N(#PEEK(#PC)) rows.
  $EBC2,$01 #CELLCOLOUR(#PEEK(#PC))
  $EBC3,$01 Tile: #N(#PEEK(#PC)).
L $EBC2,$02,$18
  $EBF2,$08 #UDG(#PC)
L $EBF2,$08,$08

b $EC32 Graphics: Glass Door Frame
@ $EC32 label=Graphics_Glass_Door_Frame
N $EC32 #PICTURE($EC32)
  $EC32,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC33,$01 Height: #N(#PEEK(#PC)) rows.
  $EC34,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC35,$01 Tile: #N(#PEEK(#PC)).
L $EC34,$02,$28
  $EC84,$08 #UDG(#PC)

b $EC8C Graphics: Left Door Handle
@ $EC8C label=Graphics_Left_Door_Handle
N $EC8C #PICTURE($EC8C)
  $EC8C,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC8D,$01 Height: #N(#PEEK(#PC)) rows.
  $EC8E,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC8F,$01 Tile: #N(#PEEK(#PC)).
L $EC8E,$02,$18
  $ECBE,$08 #UDG(#PC)
L $ECBE,$08,$09

b $ED06 Graphics: Right Wall Telephone
@ $ED06 label=Graphics_Right_Wall_Telephone
N $ED06 #PICTURE($ED06)
  $ED06,$01 Width: #N(#PEEK(#PC)) bytes.
  $ED07,$01 Height: #N(#PEEK(#PC)) rows.
  $ED08,$01 #CELLCOLOUR(#PEEK(#PC))
  $ED09,$01 Tile: #N(#PEEK(#PC)).
L $ED08,$02,$20
  $ED48,$08 #UDG(#PC)
L $ED48,$08,$18

b $EE08 Graphics: Doorbell
@ $EE08 label=Graphics_Doorbell
N $EE08 #PICTURE($EE08)
  $EE08,$01 Width: #N(#PEEK(#PC)) bytes.
  $EE09,$01 Height: #N(#PEEK(#PC)) rows.
  $EE0A,$01 #CELLCOLOUR(#PEEK(#PC))
  $EE0B,$01 Tile: #N(#PEEK(#PC)).
L $EE0A,$02,$04
  $EE12,$08 #UDG(#PC)
L $EE12,$08,$04

b $EE32 Graphics: Door Knob And Lock
@ $EE32 label=Graphics_Door_Knob_And_Lock
N $EE32 #PICTURE($EE32)
  $EE32,$01 Width: #N(#PEEK(#PC)) bytes.
  $EE33,$01 Height: #N(#PEEK(#PC)) rows.
  $EE34,$01 #CELLCOLOUR(#PEEK(#PC))
  $EE35,$01 Tile: #N(#PEEK(#PC)).
L $EE34,$02,$08
  $EE44,$08 #UDG(#PC)
L $EE44,$08,$08

b $EE84 Graphics: Right Door Frame
@ $EE84 label=Graphics_Right_Door_Frame
N $EE84 #PICTURE($EE84)
  $EE84,$01 Width: #N(#PEEK(#PC)) bytes.
  $EE85,$01 Height: #N(#PEEK(#PC)) rows.
  $EE86,$01 #CELLCOLOUR(#PEEK(#PC))
  $EE87,$01 Tile: #N(#PEEK(#PC)).
L $EE86,$02,$14
  $EEAE,$08 #UDG(#PC)

b $EEB6 Graphics: Left Door Frame
@ $EEB6 label=Graphics_Left_Door_Frame
N $EEB6 #PICTURE($EEB6)
  $EEB6,$01 Width: #N(#PEEK(#PC)) bytes.
  $EEB7,$01 Height: #N(#PEEK(#PC)) rows.
  $EEB8,$01 #CELLCOLOUR(#PEEK(#PC))
  $EEB9,$01 Tile: #N(#PEEK(#PC)).
L $EEB8,$02,$14
  $EEE0,$08 #UDG(#PC)

b $EEE8 Graphics: Lift Call Panel
@ $EEE8 label=Graphics_Lift_Call_Panel
N $EEE8 #PICTURE($EEE8)
  $EEE8,$01 Width: #N(#PEEK(#PC)) bytes.
  $EEE9,$01 Height: #N(#PEEK(#PC)) rows.
  $EEEA,$01 #CELLCOLOUR(#PEEK(#PC))
  $EEEB,$01 Tile: #N(#PEEK(#PC)).
L $EEEA,$02,$03
  $EEF0,$08 #UDG(#PC)
L $EEF0,$08,$03

b $EF08 Graphics: Right Lift Door
@ $EF08 label=Graphics_Right_Lift_Door
N $EF08 #PICTURE($EF08)
  $EF08,$01 Width: #N(#PEEK(#PC)) bytes.
  $EF09,$01 Height: #N(#PEEK(#PC)) rows.
  $EF0A,$01 #CELLCOLOUR(#PEEK(#PC))
  $EF0B,$01 Tile: #N(#PEEK(#PC)).
L $EF0A,$02,$50
  $EFAA,$08 #UDG(#PC)
L $EFAA,$08,$11

b $F032 Graphics: Left Stairs
@ $F032 label=Graphics_Left_Stairs
N $F032 #PICTURE($F032)
  $F032,$01 Width: #N(#PEEK(#PC)) bytes.
  $F033,$01 Height: #N(#PEEK(#PC)) rows.
  $F034,$01 #CELLCOLOUR(#PEEK(#PC))
  $F035,$01 Tile: #N(#PEEK(#PC)).
L $F034,$02,$78
  $F124,$08 #UDG(#PC)
L $F124,$08,$0E

b $F194 Graphics: Distant Right Lift Door
@ $F194 label=Graphics_Distant_Right_Lift_Door
N $F194 #PICTURE($F194)
  $F194,$01 Width: #N(#PEEK(#PC)) bytes.
  $F195,$01 Height: #N(#PEEK(#PC)) rows.
  $F196,$01 #CELLCOLOUR(#PEEK(#PC))
  $F197,$01 Tile: #N(#PEEK(#PC)).
L $F196,$02,$16
  $F1C2,$08 #UDG(#PC)
L $F1C2,$08,$07

b $F1FA Graphics: Distant Left Stairs
@ $F1FA label=Graphics_Distant_Left_Stairs
N $F1FA #PICTURE($F1FA)
  $F1FA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F1FB,$01 Height: #N(#PEEK(#PC)) rows.
  $F1FC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F1FD,$01 Tile: #N(#PEEK(#PC)).
L $F1FC,$02,$24
  $F244,$08 #UDG(#PC)
L $F244,$08,$0F

b $F2BC Graphics: Far Lift Door
@ $F2BC label=Graphics_Far_Lift_Door
N $F2BC #PICTURE($F2BC)
  $F2BC,$01 Width: #N(#PEEK(#PC)) bytes.
  $F2BD,$01 Height: #N(#PEEK(#PC)) rows.
  $F2BE,$01 #CELLCOLOUR(#PEEK(#PC))
  $F2BF,$01 Tile: #N(#PEEK(#PC)).
L $F2BE,$02,$06
  $F2CA,$08 #UDG(#PC)
L $F2CA,$08,$04

b $F2EA Graphics: Far Stairs
@ $F2EA label=Graphics_Far_Stairs
N $F2EA #PICTURE($F2EA)
  $F2EA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F2EB,$01 Height: #N(#PEEK(#PC)) rows.
  $F2EC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F2ED,$01 Tile: #N(#PEEK(#PC)).
L $F2EC,$02,$07
  $F2FA,$08 #UDG(#PC)
L $F2FA,$08,$05

b $F322 Graphics: Near End Door
@ $F322 label=Graphics_Near_End_Door
N $F322 #PICTURE($F322)
  $F322,$01 Width: #N(#PEEK(#PC)) bytes.
  $F323,$01 Height: #N(#PEEK(#PC)) rows.
  $F324,$01 #CELLCOLOUR(#PEEK(#PC))
  $F325,$01 Tile: #N(#PEEK(#PC)).
L $F324,$02,$F0
  $F504,$08 #UDG(#PC)
L $F504,$08,$14

b $F5A4 Graphics: Middle End Door
@ $F5A4 label=Graphics_Middle_End_Door
N $F5A4 #PICTURE($F5A4)
  $F5A4,$01 Width: #N(#PEEK(#PC)) bytes.
  $F5A5,$01 Height: #N(#PEEK(#PC)) rows.
  $F5A6,$01 #CELLCOLOUR(#PEEK(#PC))
  $F5A7,$01 Tile: #N(#PEEK(#PC)).
L $F5A6,$02,$30
  $F606,$08 #UDG(#PC)
L $F606,$08,$0B

b $F65E Graphics: Right Door
@ $F65E label=Graphics_Right_Door
N $F65E #PICTURE($F65E)
  $F65E,$01 Width: #N(#PEEK(#PC)) bytes.
  $F65F,$01 Height: #N(#PEEK(#PC)) rows.
  $F660,$01 #CELLCOLOUR(#PEEK(#PC))
  $F661,$01 Tile: #N(#PEEK(#PC)).
L $F660,$02,$50
  $F700,$08 #UDG(#PC)
L $F700,$08,$11

b $F788 Graphics: Far End Door
@ $F788 label=Graphics_Far_End_Door
N $F788 #PICTURE($F788)
  $F788,$01 Width: #N(#PEEK(#PC)) bytes.
  $F789,$01 Height: #N(#PEEK(#PC)) rows.
  $F78A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F78B,$01 Tile: #N(#PEEK(#PC)).
L $F78A,$02,$0C
  $F7A2,$08 #UDG(#PC)
L $F7A2,$08,$09

b $F7EA Graphics: Left Door
@ $F7EA label=Graphics_Left_Door
N $F7EA #PICTURE($F7EA)
  $F7EA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F7EB,$01 Height: #N(#PEEK(#PC)) rows.
  $F7EC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F7ED,$01 Tile: #N(#PEEK(#PC)).
L $F7EC,$02,$50
  $F88C,$08 #UDG(#PC)
L $F88C,$08,$11

b $F914 Graphics: Right Stairs
@ $F914 label=Graphics_Right_Stairs
N $F914 #PICTURE($F914)
  $F914,$01 Width: #N(#PEEK(#PC)) bytes.
  $F915,$01 Height: #N(#PEEK(#PC)) rows.
  $F916,$01 #CELLCOLOUR(#PEEK(#PC))
  $F917,$01 Tile: #N(#PEEK(#PC)).
L $F916,$02,$78
  $FA06,$08 #UDG(#PC)
L $FA06,$08,$10

b $FA86 Graphics: Corridor
@ $FA86 label=Graphics_Corridor
N $FA86 #PICTURE($FA86)
  $FA86,$01 Width: #N(#PEEK(#PC)) bytes.
  $FA87,$01 Height: #N(#PEEK(#PC)) rows.
  $FA88,$01 #CELLCOLOUR(#PEEK(#PC))
  $FA89,$01 Tile: #N(#PEEK(#PC)).
L $FA88,$02,$F0
  $FC68,$08 #UDG(#PC)
L $FC68,$08,$24

b $FD88 Graphics: Left Lift Door
@ $FD88 label=Graphics_Left_Lift_Door
N $FD88 #PICTURE($FD88)
  $FD88,$01 Width: #N(#PEEK(#PC)) bytes.
  $FD89,$01 Height: #N(#PEEK(#PC)) rows.
  $FD8A,$01 #CELLCOLOUR(#PEEK(#PC))
  $FD8B,$01 Tile: #N(#PEEK(#PC)).
L $FD8A,$02,$50
  $FE2A,$08 #UDG(#PC)
L $FE2A,$08,$17

u $FEE2
  $FEE2,$9E,$08

b $FF80 Stack
@ $FF80 label=Stack
D $FF80 The stack grows down from #R$FFF0, so most of these values are left over
. from before the game was loaded.
  $FF80,$70,$08

b $FFF0 Stack Top
@ $FFF0 label=Stack_Top
D $FFF0 The stack starts just below here.
  $FFF0,$10,$08
