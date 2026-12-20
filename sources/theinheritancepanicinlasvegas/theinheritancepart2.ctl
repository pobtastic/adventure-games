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
. earlier, by #R$8000@loader(Show_Title_Pictures).
  $4000,$0100,$10

s $4100 Cleared Screen
  $4100,$1700 Pixels.
  $5800,$0300 Attributes.

c $5B00 Load Game
@ $5B00 label=Load_Game
D $5B00 Loads the last two blocks from the tape, then starts the game.
E $5B00 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$5B00 }
. { #INHERITANCE3,$5B00 }
. LIST#
N $5B00 The loader enters at #R$5B02, so this jump is not used. The first eight
. bytes are later overwritten by #R$647F.
  $5B00,$02 Jump to #R$5B39.
N $5B02 Load the main block.
@ $5B02 label=Load_Game_Main_Block
  $5B02,$07 Point #REGix at #R$5C7D(#N$5D00) and set the length to #N$A280
. bytes.
  $5B09,$03 Move the stack to #R$FFF0.
  $5B0C,$05 Call #SKOOLKID$0556(LD_BYTES).
N $5B11 Clear the screen.
  $5B11,$0D Write #N$00 to every byte from #N$4000 (screen buffer) to #N$5AFF
. (attribute buffer).
N $5B1E Load the game start block.
  $5B1E,$07 Point #REGix at #N$4000 (screen buffer) and set the length to
. #N$0100 bytes.
  $5B25,$05 Call #SKOOLKID$0556(LD_BYTES).
N $5B2A Move the game start block into place.
  $5B2A,$0B Copy #N$0100 bytes from #N$4000 (screen buffer) to #R$5C00.
  $5B35,$01 Disable interrupts.
  $5B36,$03 Jump to #R$5C00.

c $5B39 Load And Run Code
@ $5B39 label=Load_And_Run_Code
D $5B39 Loads a tape header to #N$4000 (screen buffer), then loads the code
. block it describes and jumps to it. Only reached from the unused jump at
. #R$5B00.
  $5B39,$2F Do nothing.

t $5B68 Messaging: Adaptation Credits
@ $5B68 label=Messaging_AdaptationCredits
  $5B68,$78 "#STR$5B68,$00,$78"

i $5BE0

c $5C00 Jump To Game Start
@ $5C00 label=Jump_To_Game_Start
D $5C00 Copied here from #N$4000 (screen buffer) by the tape loader.
E $5C00 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$5C00 }
. { #INHERITANCE3,$5C00 }
. LIST#
  $5C00,$03 Jump to #R$5C7D.

g $5C03 Exit Type
@ $5C03 label=Exit_Type
D $5C03 What happens when the player uses the exit which was found last. Any
. type over #N$05 goes through the passport control.
. #TABLE(default,centre)
. { =h Type | =h Meaning }
. { #N$00 | Nothing else }
. { #N$01 | Nothing else }
. { #N$02 | Nothing else }
. { #N$03 | Goes to the departure board }
. { #N$04 | Goes away from the departure board }
. { #N$05 | Goes back to the departure board }
. { #N$06 | Goes to the gate for Las Vegas }
. TABLE#
W $5C03,$02

g $5C05 Slot Position
@ $5C05 label=Slot_Position
D $5C05 Where to draw the chosen slot of the duffel bag.
  $5C05,$01 Row.
  $5C06,$01 Column.

g $5C07 Picture Base Address
@ $5C07 label=Picture_Base_Address
D $5C07 Every picture is stored as an offset from this address.
W $5C07,$02

g $5C09 Animation Address
@ $5C09 label=Animation_Address
D $5C09 The address of the record for the current animation.
W $5C09,$02

g $5C0B Amount
@ $5C0B label=Amount
D $5C0B An amount of money to add, in binary coded decimal.
  $5C0B,$02

g $5C0D Wait Length
@ $5C0D label=Wait_Length
D $5C0D How long to wait for the fourth timer.
W $5C0D,$02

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

g $5C17 Window Edges
@ $5C17 label=Window_Edges
D $5C17 The edges of the current window, copied from #R$5C59.
  $5C17,$01 Top.
  $5C18,$01 Left.
  $5C19,$01 Bottom.
  $5C1A,$01 Right.

u $5C1B
  $5C1B,$01

g $5C1C Flight Flags
@ $5C1C label=Flight_Flags
D $5C1C Keeps track of how far the player has got with the flight.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The officer has seen the passport }
. { #N$02 | The player has gone through the passport control }
. { #N$03 | The player has boarded the flight }
. { #N$04 | The hijacker has stopped talking }
. { #N$07 | The player has arrived in Las Vegas }
. TABLE#
  $5C1C,$01,b$01

g $5C1D Decoded Bytes
@ $5C1D label=Decoded_Bytes
D $5C1D The four bytes of the code from the previous part. The first three
. have one bit for each item, and the last one is for the money.
  $5C1D,$01 Items.
  $5C1E,$01 Items.
  $5C1F,$01 Items, and the check number.
  $5C20,$01 Money.

g $5C21 Airport Flags
@ $5C21 label=Airport_Flags
D $5C21 Keeps track of what has happened at the airport.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The current slot is in the right column of the duffel bag }
. { #N$01 | The passport has been stolen }
. { #N$02 | The passport has been stolen twice }
. { #N$03 | The departure board can be seen }
. { #N$04 | The stranger has been paid for the passport }
. { #N$05 | The stranger has been paid for the passport twice }
. { #N$06 | The player has eaten }
. TABLE#
  $5C21,$01,b$01

g $5C22 Scene Flags
@ $5C22 label=Scene_Flags
D $5C22 Keeps track of the bus, the hijack, the hospital and the duffel bag.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The doors of the bus are open }
. { #N$01 | The player was hurt by a stranger }
. { #N$02 | This is the right bus }
. { #N$03 | The plane is being hijacked }
. { #N$04 | The heart monitor is moving }
. { #N$05 | The duffel bag is open }
. TABLE#
  $5C22,$01,b$01

g $5C23 Code Bytes
@ $5C23 label=Code_Bytes
D $5C23 The four bytes of the code for the next part, before they are turned
. into letters.
  $5C23,$04

g $5C27 Choice Made
@ $5C27 label=Choice_Made
D $5C27 Set to #N$FF when the player has chosen something, and #N$00 when they
. have not.
  $5C27,$01

g $5C28 Binary Money
@ $5C28 label=Binary_Money
D $5C28 The amount of money in binary.
W $5C28,$02

g $5C2A Scene
@ $5C2A label=Scene
D $5C2A The number of the current scene.
W $5C2A,$02

g $5C2C Previous Scene
@ $5C2C label=Previous_Scene
D $5C2C The scene which the player has just come from.
  $5C2C,$01

u $5C2D
  $5C2D,$01

g $5C2E Pointer Position
@ $5C2E label=Pointer_Position
D $5C2E Where the pointer is.
  $5C2E,$01 Row.
  $5C2F,$01 Column.

g $5C30 Stranger Animation
@ $5C30 label=Stranger_Animation
D $5C30 The number of the animation for the stranger in the street.
  $5C30,$01

g $5C31 Bus Picture
@ $5C31 label=Bus_Picture
D $5C31 The sprite with the number of the current bus.
  $5C31,$01

u $5C32
  $5C32,$02

g $5C34 Wanted Item
@ $5C34 label=Wanted_Item
D $5C34 The number of the item which the stranger wants.
  $5C34,$01

g $5C35 Departure Board Page
@ $5C35 label=Departure_Board_Page
D $5C35 The page of the departure board which is being shown.
  $5C35,$01

g $5C36 Current Slot
@ $5C36 label=Current_Slot
D $5C36 The number of the slot being checked while the duffel bag is tidied.
  $5C36,$01

g $5C37 Position
@ $5C37 label=Position
D $5C37 The position of the player within the scene.
W $5C37,$02

g $5C39 Previous Position
@ $5C39 label=Previous_Position
D $5C39 The position which the player had in #R$5C2C.
  $5C39,$01

u $5C3A
  $5C3A,$01

g $5C3B Animation Position
@ $5C3B label=Animation_Position
D $5C3B Where the current animation is drawn.
  $5C3B,$01 Row.
  $5C3C,$01 Column.

g $5C3D Duffel Bag Slot
@ $5C3D label=Duffel_Bag_Slot
D $5C3D The number of the slot which was chosen, counting from one.
W $5C3D,$02

g $5C3F Direction
@ $5C3F label=Direction
D $5C3F The direction which the player is facing.
W $5C3F,$02

g $5C41 Previous Direction
@ $5C41 label=Previous_Direction
D $5C41 The direction which the player was facing in #R$5C2C.
  $5C41,$01

u $5C42
  $5C42,$01

g $5C43 Cost
@ $5C43 label=Cost
D $5C43 An amount to take away from the money, in binary coded decimal.
  $5C43,$02

u $5C45
  $5C45,$05

g $5C4A Previous Window
@ $5C4A label=Previous_Window
D $5C4A The window to select again after a message has been shown.
  $5C4A,$01

g $5C4B Duffel Bag Slots
@ $5C4B label=Duffel_Bag_Slots
D $5C4B The eight slots of the duffel bag. In each one, bits 0-4 are the item
. number, bit 6 is set if the item takes up two slots, and bit 7 is set if the
. slot is in use.
  $5C4B,$04 Left column.
  $5C4F,$04 Right column.

g $5C53 Heart Monitor Speed
@ $5C53 label=Heart_Monitor_Speed
D $5C53 The length of the delay between the pictures of the heart monitor.
W $5C53,$02

g $5C55 Saved Drawing Position
@ $5C55 label=Saved_Drawing_Position
D $5C55 Keeps #R$5C57 safe while an animation is being drawn.
  $5C55,$01 Column.
  $5C56,$01 Row.

g $5C57 Drawing Position
@ $5C57 label=Drawing_Position
D $5C57 Where the next row of a picture is drawn.
  $5C57,$01 Column.
  $5C58,$01 Row.

b $5C59 Window Table
@ $5C59 label=Window_Table
D $5C59 The edges of each text window.
  $5C59,$04 Window #N$00: top, left, bottom and right.
  $5C5D,$04 Window #N$01: top, left, bottom and right.
  $5C61,$04 Window #N$02: top, left, bottom and right.
  $5C65,$04 Window #N$03: top, left, bottom and right.
  $5C69,$04 Window #N$04: top, left, bottom and right.
  $5C6D,$04 Window #N$05: top, left, bottom and right.
  $5C71,$04 Window #N$06: top, left, bottom and right.
  $5C75,$04 Window #N$07: top, left, bottom and right.
  $5C79,$04 Window #N$08: top, left, bottom and right.

c $5C7D Start Game
@ $5C7D label=Start_Game
D $5C7D Asks for the code from the previous part, sets everything up, then
. starts the game.
E $5C7D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$5E45 }
. { #INHERITANCE3,$5C9D }
. LIST#
  $5C7D,$01 Disable interrupts.
  $5C7E,$0A Work out the base address for pictures, and store it at *#R$5C07.
. Every picture is stored as an offset from this.
  $5C88,$03 Set the stack pointer to the top of memory.
  $5C8B,$0D Clear the attribute buffer, so that nothing can be seen.
  $5C98,$03 Set the border to black.
N $5C9B Ask for the code which was given at the end of the first part.
@ $5C9B label=Start_Game_Ask_For_Code
  $5C9B,$05 Call #R$6DB7 to clear window #N$02.
  $5CA0,$06 Set the print position to column #N$00 of row #N$14.
  $5CA6,$05 Set the print colours to bright red on black.
  $5CAB,$05 Call #R$6E16 to print #R$8007.
  $5CB0,$06 Set the print position to column #N$13 of row #N$14.
  $5CB6,$03 Call #R$647F.
N $5CB9 Every character has to be a letter from A to P.
  $5CB9,$03 Point #REGhl at the code, at #R$5B00.
  $5CBC,$02 Set a counter in #REGb for #N$08 letters.
N $5CBE Make sure that every letter is from A to P.
@ $5CBE label=Start_Game_Check_Letter_Loop
  $5CBE,$05 Jump to #R$5C9B if this letter is before A.
  $5CC3,$04 Jump to #R$5C9B if this letter is after P.
  $5CC7,$01 Move to the next letter.
  $5CC8,$02 Decrease the counter and loop back to #R$5CBE until it is zero.
N $5CCA The game also restarts from here, using the code which has already
. been entered.
@ $5CCA label=Start_Game_Restart
  $5CCA,$03 Call #R$722E.
  $5CCD,$03 Set the stack pointer to #R$FFF0.
  $5CD0,$0D Clear the variables at #R$5C03.
  $5CDD,$0A Set the base address for pictures again, as it has just been
. cleared.
N $5CE7 Turn each pair of letters into one byte.
  $5CE7,$03 Point #REGhl at the code, at #R$5B00.
  $5CEA,$04 Point #REGix at the decoded bytes, at #R$5C1D.
  $5CEE,$02 Set a counter in #REGb for #N$04 pairs of letters.
N $5CF0 Turn each pair of letters back into one byte.
@ $5CF0 label=Start_Game_Decode_Loop
  $5CF0,$02 Fetch the first letter of the pair, and move on to the second.
  $5CF2,$02 Convert it to a number from #N$00 to #N$0F.
  $5CF4,$01 Keep this in #REGe, as the low four bits.
  $5CF5,$02 Fetch the second letter, and move on to the next pair.
  $5CF7,$02 Convert it to a number from #N$00 to #N$0F.
  $5CF9,$04 Move it to the high four bits.
  $5CFD,$01 Add the low four bits.
  $5CFE,$03 Store the decoded byte.
  $5D01,$02 Move to the next decoded byte.
  $5D03,$02 Decrease the counter and loop back to #R$5CF0 until it is zero.
N $5D05 Count the items in the code. The duffel bag only holds eight.
  $5D05,$03 Point #REGhl at the decoded bytes, which start with one bit for
. each item.
  $5D08,$02 Start with a count of zero in #REGe.
  $5D0A,$02 Set a counter in #REGb for #N$16 items.
N $5D0C Go through all of the items.
@ $5D0C label=Start_Game_Count_Items_Loop
  $5D0C,$01 Stash the counter on the stack.
  $5D0D,$02 The item number is one less than the counter.
  $5D0F,$03 Call #R$6D39 to find whether the item is being carried.
  $5D12,$02 Jump to #R$5D15 if it is not.
  $5D14,$01 Add one to the count.
N $5D15 Move on to the next item.
@ $5D15 label=Start_Game_Count_Items_Next
  $5D15,$01 Restore the counter from the stack.
  $5D16,$02 Decrease the counter and loop back to #R$5D0C until it is zero.
  $5D18,$06 Jump to #R$5C9B if there are more than eight items.
N $5D1E The top two bits of the third byte are a check on the amount of money.
  $5D1E,$03 Fetch the third byte.
  $5D21,$02,b$01 Keep only bits 6-7.
  $5D23,$02 Move them down to bits 0-1.
  $5D25,$01 Keep the check number in #REGb.
  $5D26,$09 Multiply the fourth byte by ten to find the amount of money.
  $5D2F,$04 Store the money at *#R$5C28.
  $5D33,$08 Divide the money by two hundred.
  $5D3B,$05 Jump to #R$5D42 if the result is less than three.
  $5D40,$02 Otherwise, use three.
N $5D42 Compare the result with the check number in the code.
@ $5D42 label=Start_Game_Check_Money
  $5D42,$04 Jump to #R$5C9B if this does not match the check number.
  $5D46,$07 Clear the check number, so that it is not mistaken for two items.
  $5D4D,$05 Call #R$6DB7 to clear window #N$02.
N $5D52 Put each item from the code into the duffel bag.
  $5D52,$04 Point #REGix at the first slot of the duffel bag, at #R$5C4B.
  $5D56,$03 Point #REGhl at the decoded bytes.
  $5D59,$02 Set a counter in #REGb for #N$18 items.
N $5D5B Go through all of the items.
@ $5D5B label=Start_Game_Add_Items_Loop
  $5D5B,$01 Stash the counter on the stack.
  $5D5C,$03 The item number is one less than the counter. Keep it in #REGe.
  $5D5F,$03 Call #R$6D39 to find whether the item is being carried.
  $5D62,$02 Jump to #R$5D6C if it is not.
  $5D64,$01 Fetch the item number.
  $5D65,$02,b$01 Set bit 7, to show that the slot is in use.
  $5D67,$03 Store the item in the slot.
  $5D6A,$02 Move to the next slot.
N $5D6C Move on to the next item.
@ $5D6C label=Start_Game_Add_Items_Next
  $5D6C,$01 Restore the counter from the stack.
  $5D6D,$02 Decrease the counter and loop back to #R$5D5B until it is zero.
  $5D6F,$03 Call #R$64AF.
  $5D72,$03 Call #R$71A9.
  $5D75,$0F Set the clock at #R$73F5 to 11:17:00.
  $5D84,$02 Jump to #R$5D8F, over the timed task.
@ $5D86 label=Clock_Task
W $5D86,$02 Link to the next task.
W $5D88,$02 Countdown.
W $5D8A,$02 Value used to reset the countdown.
W $5D8C,$02 Handler: #R$72FD.
B $5D8E,$01 Enabled flag.
N $5D8F Start the clock.
@ $5D8F label=Start_Game_Start_Clock
  $5D8F,$06 Clear the link to the next task.
  $5D95,$09 Set both the countdown and its reset value to #N($001E,$04,$04).
  $5D9E,$05 Enable the task.
  $5DA3,$06 Call #R$72B4 to add the task at #R$5D86 to the list.
  $5DA9,$05 Start with the first page of the departure board.
  $5DAE,$0C Start outside the airport, in scene number #N$00.
  $5DBA,$06 Set the position within the scene to #N$0F.
N $5DC0 Draw the new scene.
@ $5DC0 label=Enter_Scene
  $5DC0,$05 Call #R$6DF9 to select window #N$03.
  $5DC5,$06 Call #R$6FA6 to draw the current scene.
  $5DCB,$0C Move the pointer to the middle of the scene.
  $5DD7,$03 Call #R$64DA.
  $5DDA,$05 Call #R$6DB7 to clear window #N$01.
N $5DDF Some scenes have signs, which are printed over the picture.
  $5DDF,$07 Jump to #R$5F7E if this is the front of the airport.
  $5DE6,$04 Jump to #R$5F7E if this is the entrance.
  $5DEA,$04 Jump to #R$5E72 unless this is the departure board.
  $5DEE,$03 Call #R$6A0D.
  $5DF1,$06 Call #R$6A93 to print the current page.
  $5DF7,$06 Set the print position to column #N$04 of row #N$01.
  $5DFD,$05 Set the print colours to bright black on yellow.
  $5E02,$06 Print the heading at #R$5E0A.
  $5E08,$02 Jump to #R$5E1E, over the text.
T $5E0A,$13 "#STR$5E0A,$00,$13"
B $5E1D,$01 Terminator.
N $5E1E Print the sign for the gates.
@ $5E1E label=Print_Departure_Board_Gates
  $5E1E,$06 Set the print position to column #N$00 of row #N$14.
  $5E24,$05 Set the print colours to white on black.
  $5E29,$06 Print the text at #R$5E31.
  $5E2F,$02 Jump to #R$5E39, over the text.
T $5E31,$07 "#STR$5E31,$00,$07"
B $5E38,$01 Terminator.
N $5E39 Print the sign for the sandwiches.
@ $5E39 label=Print_Departure_Board_Signs
  $5E39,$06 Set the print position to column #N$0F of row #N$13.
  $5E3F,$06 Print the text at #R$5E47.
  $5E45,$02 Jump to #R$5E54, over the text.
T $5E47,$0C "#STR$5E47,$00,$0C"
B $5E53,$01 Terminator.
N $5E54 Print the sign for the newspapers.
@ $5E54 label=Print_Departure_Board_Second_Sign
  $5E54,$06 Set the print position to column #N$0F of row #N$14.
  $5E5A,$06 Print the text at #R$5E62.
  $5E60,$02 Jump to #R$5E6F, over the text.
T $5E62,$0C "#STR$5E62,$00,$0C"
B $5E6E,$01 Terminator.
N $5E6F The board is finished, so start playing.
@ $5E6F label=Print_Departure_Board_Return
  $5E6F,$03 Jump to #R$5F7E.
N $5E72 Print the price of a sandwich in the shop.
@ $5E72 label=Print_Sandwich_Sign
  $5E72,$03 Jump to #R$5E97 unless this is the shop.
  $5E75,$06 Set the print position to the top left corner.
  $5E7B,$05 Set the print colours to black on blue.
  $5E80,$06 Print the text at #R$5E88.
  $5E86,$02 Jump to #R$5E94, over the text.
T $5E88,$0B "#STR$5E88,$00,$0B"
B $5E93,$01 Terminator.
N $5E94 The sign is finished, so start playing.
@ $5E94 label=Print_Sandwich_Sign_Return
  $5E94,$03 Jump to #R$5F7E.
N $5E97 Print the signs over the airline desk.
@ $5E97 label=Print_Reception_Sign
  $5E97,$03 Jump to #R$5ED3 unless this is the airline desk.
  $5E9A,$06 Set the print position to column #N$0A of row #N$00.
  $5EA0,$05 Set the print colours to bright black on yellow.
  $5EA5,$06 Print the text at #R$5EAD.
  $5EAB,$02 Jump to #R$5EB7, over the text.
T $5EAD,$09 "#STR$5EAD,$00,$09"
B $5EB6,$01 Terminator.
N $5EB7 Print the second sign in this scene.
@ $5EB7 label=Print_Time_Table_Sign
  $5EB7,$06 Set the print position to column #N$0A of row #N$01.
  $5EBD,$06 Print the text at #R$5EC5.
  $5EC3,$02 Jump to #R$5ED0, over the text.
T $5EC5,$0A "#STR$5EC5,$00,$0A"
B $5ECF,$01 Terminator.
N $5ED0 The signs are finished, so start playing.
@ $5ED0 label=Print_Time_Table_Sign_Return
  $5ED0,$03 Jump to #R$5F7E.
N $5ED3 Print the signs at the passport control.
@ $5ED3 label=Print_Gate_Signs
  $5ED3,$04 Jump to #R$5F7E if this is the scene by the lavatory.
  $5ED7,$03 Jump to #R$5F4C unless this is the passport control.
  $5EDA,$06 Set the print position to column #N$00 of row #N$04.
  $5EE0,$05 Set the print colours to bright black on yellow.
  $5EE5,$06 Print the text at #R$5EED, which is the end of the sign for gate
. #N$03.
  $5EEB,$02 Jump to #R$5EF1, over the text.
T $5EED,$03 "#STR$5EED,$00,$03"
B $5EF0,$01 Terminator.
N $5EF1 Print the sign for the second gate.
@ $5EF1 label=Print_Second_Gate_Sign
  $5EF1,$06 Set the print position to column #N$05 of row #N$04.
  $5EF7,$06 Print the text at #R$5EFF.
  $5EFD,$02 Jump to #R$5F06, over the text.
T $5EFF,$06 "#STR$5EFF,$00,$06"
B $5F05,$01 Terminator.
N $5F06 Print the sign for the third gate.
@ $5F06 label=Print_Third_Gate_Sign
  $5F06,$06 Set the print position to column #N$0D of row #N$04.
  $5F0C,$06 Print the text at #R$5F14.
  $5F12,$02 Jump to #R$5F1B, over the text.
T $5F14,$06 "#STR$5F14,$00,$06"
B $5F1A,$01 Terminator.
N $5F1B Print the sign for the departures.
@ $5F1B label=Print_Departures_Sign
  $5F1B,$06 Set the print position to column #N$00 of row #N$02.
  $5F21,$06 Print the text at #R$5F29.
  $5F27,$02 Jump to #R$5F34, over the text.
T $5F29,$0A "#STR$5F29,$00,$0A"
B $5F33,$01 Terminator.
N $5F34 Print the sign for the control.
@ $5F34 label=Print_Control_Sign
  $5F34,$06 Set the print position to column #N$14 of row #N$02.
  $5F3A,$06 Print the text at #R$5F42.
  $5F40,$02 Jump to #R$5F4A, over the text.
T $5F42,$07 "#STR$5F42,$00,$07"
B $5F49,$01 Terminator.
N $5F4A The signs are finished, so start playing.
@ $5F4A label=Print_Control_Sign_Return
  $5F4A,$02 Jump to #R$5F7E.
N $5F4C The remaining scenes are in the gate and in Las Vegas.
@ $5F4C label=Enter_Road
  $5F4C,$03 Jump to #R$5F7E if this is the gate.
  $5F4F,$03 Jump to #R$5F73 unless this is the road.
  $5F52,$03 Point #REGhl at the flags at #R$5C1C.
  $5F55,$05 Jump to #R$656F if the player has been here before.
  $5F5A,$02 Set bit 7, to show that the player has arrived.
  $5F5C,$05 Call #R$6877 to show #R$7CF3.
  $5F61,$0F Set the clock at #R$73F5 to 20:15:00.
  $5F70,$03 Jump to #R$656F.
N $5F73 A stranger is waiting at each end of the street.
@ $5F73 label=Enter_Street
  $5F73,$04 Jump to #R$671A if this is the town end.
  $5F77,$03 Jump to #R$5F7E if this is the bus map.
  $5F7A,$04 Jump to #R$6721 if this is the airport end.

c $5F7E Run Main Loop
@ $5F7E label=Run_Main_Loop
D $5F7E Waits until the player chooses something, then runs the handler for
. the part of the scene which was chosen. The game ends if it is too late for
. the flight.
E $5F7E View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6047 }
. LIST#
  $5F7E,$03 Point #REGhl at the flags at #R$5C1C.
  $5F81,$05 Jump to #R$6304 if the player has boarded the flight.
  $5F86,$04 Jump to #R$5FA1 if the player has gone through the passport
. control.
  $5F8A,$07 Jump to #R$5FA1 if it is before 11:20.
  $5F91,$05 Call #R$6877 to show #R$7D5E.
  $5F96,$06 Call #R$6AFC to wait for a while.
  $5F9C,$05 Jump to #R$67D1 for the first ending.
N $5FA1 Keep everything up to date while waiting for the player.
@ $5FA1 label=Run_Main_Loop_Update
  $5FA1,$03 Call #R$6A60.
  $5FA4,$03 Call #R$6BED.
  $5FA7,$03 Call #R$6F72.
  $5FAA,$06 Jump back to #R$5F7E if nothing has been chosen.
  $5FB0,$06 Jump to #R$5FC0 if the pointer has gone over the edge of the
. window.
  $5FB6,$06 Call #R$70F9 to find what the pointer is on in this scene.
  $5FBC,$03 Jump back to #R$5F7E if it is not on anything.
  $5FBF,$01 Jump to the handler for this part of the scene.

c $5FC0 Use Exit
@ $5FC0 label=Use_Exit
D $5FC0 Finds where the chosen exit goes, then moves there.
E $5FC0 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$609F }
. LIST#
  $5FC0,$08 Jump to #R$60F6 if the duffel bag is open.
  $5FC8,$03 Call #R$604E.
  $5FCB,$02 Jump to #R$5F7E if there is no exit this way.
N $5FCD Some exits have an effect on the game as well.
  $5FCD,$07 Jump to #R$5DC0 if this exit has no effect.
  $5FD4,$03 Jump to #R$5FDA unless this is exit type #N$01.
  $5FD7,$03 Jump to #R$5DC0.
N $5FDA Exit type two has no effect of its own.
@ $5FDA label=Use_Exit_Check_Second_Type
  $5FDA,$03 Jump to #R$5FE0 unless this is exit type #N$02.
  $5FDD,$03 Jump to #R$5DC0.
N $5FE0 Going to the departure board is when the passport can be stolen.
@ $5FE0 label=Use_Exit_Check_Board
  $5FE0,$03 Jump to #R$6011 unless this exit leads to the departure board.
  $5FE3,$03 Point #REGhl at the flags at #R$5C21.
  $5FE6,$02 Set bit 3, to show that the departure board can be seen.
  $5FE8,$04 Jump to #R$6008 if the passport has already been stolen once.
N $5FEC Steal the passport while the player is looking at the board.
@ $5FEC label=Use_Exit_Steal_Passport
  $5FEC,$02 Set bit 1, to show that the passport has been stolen.
  $5FEE,$03 Point #REGhl just before the first slot of the duffel bag, at
. #R$5C4A.
  $5FF1,$02 Set a counter in #REGb for #N$08 slots.
N $5FF3 Look for the passport.
@ $5FF3 label=Use_Exit_Steal_Passport_Loop
  $5FF3,$01 Move to the next slot.
  $5FF4,$01 Fetch the item in this slot.
  $5FF5,$02,b$01 Keep only the item number.
  $5FF7,$04 Jump to #R$5FFD unless this is the passport.
  $5FFB,$02 Empty the slot.
N $5FFD Move on to the next slot.
@ $5FFD label=Use_Exit_Steal_Passport_Next
  $5FFD,$02 Decrease the counter and loop back to #R$5FF3 until it is zero.
  $5FFF,$03 Call #R$6911.
  $6002,$03 Call #R$689B.
  $6005,$03 Jump to #R$5DC0.
N $6008 The passport can be stolen a second time, but not a third.
@ $6008 label=Use_Exit_Check_Second_Theft
  $6008,$05 Jump to #R$5DC0 if it has already been stolen twice.
  $600D,$02 Set bit 2, to show that this is the second time.
  $600F,$02 Jump to #R$5FEC.
N $6011 Walking away from the departure board hides it.
@ $6011 label=Use_Exit_Check_Leaving_Board
  $6011,$03 Jump to #R$601C unless this exit leads away from the departure
. board.
  $6014,$05 Reset bit 3 of *#R$5C21, to show that the departure board cannot
. be seen.
  $6019,$03 Jump to #R$5DC0.
N $601C The departure board can also be reached from the other side.
@ $601C label=Use_Exit_Check_Return_To_Board
  $601C,$04 Jump to #R$6028 unless this exit leads back to the departure board
. from the other side.
  $6020,$05 Set bit 3 of *#R$5C21, to show that the departure board can be
. seen.
  $6025,$03 Jump to #R$5DC0.
N $6028 The player is going through the passport control.
@ $6028 label=Use_Exit_Pass_Control
  $6028,$05 Set bit 2 of *#R$5C1C, to show that the player has gone through.
  $602D,$04 Jump to #R$5DC0 unless this is the gate for Las Vegas.
  $6031,$08 Jump to #R$5DC0 if it is 11:19 or later, as the flight is ready to
. board.
N $6039 The plane at the gate is still the one before.
  $6039,$05 Call #R$6FA6 to draw scene number #N$07.
  $603E,$05 Call #R$6877 to show #R$7D87.
  $6043,$06 Call #R$6AFC to wait for a while.
  $6049,$05 Jump to #R$67D1 for the first ending.

c $604E Find Exit
@ $604E label=Find_Exit
D $604E Looks up the current scene and direction in the exit keys, then sets
. up the new scene.
R $604E O:F Zero flag set if there is no exit
E $604E View the equivalent code in;
. #LIST
. { #INHERITANCE1,$633F }
. LIST#
  $604E,$05 Put twice the direction which the player is facing into the high
. byte of #REGde.
  $6053,$02 Clear the low byte.
  $6055,$07 Multiply the scene number by sixteen.
  $605C,$01 Add the direction.
  $605D,$05 Add the position within the scene.
  $6062,$04 Point #REGix at #R$78E7.
  $6066,$01 Keep the key in #REGde.
  $6067,$03 Fetch the edge of the window which the pointer went over.
  $606A,$02 Set a counter in #REGb for #N$0C keys.
N $606C Look for this position in the table.
@ $606C label=Find_Exit_Loop
  $606C,$01 Stash the counter on the stack.
  $606D,$06 Jump to #R$6079 if the low byte of the key does not match.
  $6073,$06 Jump to #R$609B if the high byte matches too.
N $6079 This is not the right key, so try the next one.
@ $6079 label=Find_Exit_Next_Key
  $6079,$04 Move to the next key.
  $607D,$04 Each key has three destinations of two bytes, so move on by six
. bytes.
  $6081,$01 Restore the counter from the stack.
  $6082,$02 Decrease the counter and loop back to #R$606C until it is zero.
  $6084,$06 Print the text at #R$608C, which is French for "not found". This
. also sets the zero flag.
  $608A,$02 Jump to #R$6099, over the text.
B $608C,$0D
N $6099 There is no exit this way, so go straight back to the main loop.
@ $6099 label=Find_Exit_None
  $6099,$01 Discard the return address, so as to return to the routine before.
  $609A,$01 Return.
N $609B Fetch the destination.
@ $609B label=Find_Exit_Found
  $609B,$01 Discard the counter from the stack.
  $609C,$04 Add the address of #R$78FF.
  $60A0,$03 Point #REGix at the destination (using the stack).
  $60A3,$06 Fetch the destination.
  $60A9,$03 A position of #N$0F in scene number #N$00 means that there is no
. exit.
  $60AC,$01 Stash the destination on the stack.
  $60AD,$01 Fetch the low byte.
  $60AE,$02,b$01 Keep only the position.
  $60B0,$04 Compare the destination with this value.
  $60B4,$01 Restore the destination from the stack.
  $60B5,$01 Return with the zero flag set if there is no exit.
  $60B6,$01 Stash the destination on the stack.
  $60B7,$01 Fetch the low byte.
  $60B8,$02,b$01 Keep only the position.
  $60BA,$01 Combine it with the high byte.
  $60BB,$01 Restore the destination from the stack.
  $60BC,$02 Jump to #R$60C2 unless the destination is the front of the
. airport.
  $60BE,$04 Use position #N$0F there.
N $60C2 Remember where the player was, then store the new scene.
@ $60C2 label=Find_Exit_Store_Scene
  $60C2,$06 Copy the direction from *#R$5C3F to *#R$5C41.
  $60C8,$06 Copy the scene number from *#R$5C2A to *#R$5C2C.
  $60CE,$06 Copy the position from *#R$5C37 to *#R$5C39.
  $60D4,$04 Move the top three bits of the destination down to bits 0-2.
  $60D8,$02,b$01 Keep only the direction.
  $60DA,$03 Store the new direction at *#R$5C3F.
  $60DD,$01 Fetch the high byte of the destination.
  $60DE,$02,b$01 Keep only the scene number.
  $60E0,$03 Store the new scene number at *#R$5C2A.
  $60E3,$01 Fetch the low byte of the destination.
  $60E4,$02,b$01 Keep only the position.
  $60E6,$04 Move it down to bits 0-3.
  $60EA,$03 Store the new position at *#R$5C37.
  $60ED,$01 Fetch the low byte again.
  $60EE,$02,b$01 Keep only the exit type.
  $60F0,$03 Store the exit type at *#R$5C03.
  $60F3,$03 Return with the zero flag reset.

c $60F6 Drop Inventory Item
@ $60F6 label=Drop_Inventory_Item
D $60F6 Throws away the item which the pointer is on.
  $60F6,$07 Jump to #R$614D if the duffel bag is not open.
  $60FD,$08 Jump to #R$61ED if this is the passport control.
  $6105,$03 Call #R$68E9.
  $6108,$08 Point #REGhl at the slot which the pointer is on.
N $6110 Take the item out of this slot.
@ $6110 label=Drop_Inventory_Item_From_Slot
  $6110,$05 Jump to #R$614D if the slot is empty.
  $6115,$04 Jump to #R$6132 if this is a newspaper or magazine, which takes up
. two slots.
  $6119,$03 Fetch the item, and empty the slot.
  $611C,$02,b$01 Keep only the item number.
  $611E,$04 Jump to #R$6147 unless this is the watch.
N $6122 Without the watch, the time is no longer shown.
  $6122,$06 Call #R$6D65 to show that the watch is not being carried.
  $6128,$05 Call #R$6DB7 to clear window #N($07), where the time is shown.
  $612D,$03 Call #R$71A9.
  $6130,$02 Jump to #R$6147.
N $6132 Empty both of the slots.
@ $6132 label=Drop_Inventory_Item_Wide
  $6132,$02 Empty this slot.
  $6134,$07 Jump to #R$6141 if it is in the left-hand column.
  $613B,$04 The other slot is four before this one.
  $613F,$02 Jump to #R$6145.
N $6141 The item was chosen from the left-hand column.
@ $6141 label=Drop_Inventory_Item_Wide_Right
  $6141,$04 The other slot is four after this one.
N $6145 Both halves of the item have to go.
@ $6145 label=Drop_Inventory_Item_Wide_Clear
  $6145,$02 Empty the other slot.
N $6147 Close up the gap, and show what is left.
@ $6147 label=Drop_Inventory_Item_Tidy_Inventory
  $6147,$03 Call #R$6911.
  $614A,$03 Call #R$689B.
N $614D Go back to whatever the player was doing.
@ $614D label=Drop_Inventory_Item_Return
  $614D,$08 Jump to #R$635C if the plane is being hijacked.
  $6155,$03 Jump to #R$6999.

c $6158 Pay Stranger
@ $6158 label=Pay_Stranger
D $6158 Pays the man by the door, who gives back something which was lost.
. Paying again gets a message for his brother.
  $6158,$07 Jump to #R$619E if he has already been paid once.
  $615F,$09 The price is ten dollars.
  $6168,$06 Jump to #R$5F7E if there is not enough money.
  $616E,$03 Call #R$71E1.
N $6171 He gives back the stolen passport.
  $6171,$03 Point #REGhl just before the first slot of the duffel bag, at
. #R$5C4A.
  $6174,$02 Set a counter in #REGb for #N$08 slots.
N $6176 Look for an empty slot to put the passport in.
@ $6176 label=Pay_Stranger_Find_Slot_Loop
  $6176,$01 Move to the next slot.
  $6177,$05 Jump to #R$6181 if the slot is empty.
  $617C,$02 Decrease the counter and loop back to #R$6176 until it is zero.
  $617E,$03 Jump to #R$5F7E, as there is no room for it.
N $6181 There is room, so the player gets the passport back.
@ $6181 label=Pay_Stranger_Return_Passport
  $6181,$01 Stash the slot address on the stack.
  $6182,$05 Set bit 4 of *#R$5C21, to show that he has been paid.
  $6187,$01 Restore the slot address from the stack.
  $6188,$03 Put the passport in the slot.
  $618B,$03 Call #R$6911.
  $618E,$03 Call #R$69B7.
  $6191,$07 Call #R$685D to show #R$7B27, with animation number #N$01.
  $6198,$03 Call #R$69F3.
  $619B,$03 Jump to #R$5F7E.
N $619E Paying him again only gets a message for his brother.
@ $619E label=Pay_Stranger_Again
  $619E,$05 Jump to #R$5F7E if he has already been paid twice.
  $61A3,$09 The price is ten dollars.
  $61AC,$06 Jump to #R$5F7E if there is not enough money.
  $61B2,$03 Call #R$71E1.
  $61B5,$05 Set bit 5 of *#R$5C21, to show that he has been paid twice.
  $61BA,$07 Call #R$685D to show #R$7B4D, with animation number #N$01.
  $61C1,$03 Jump to #R$5F7E.

c $61C4 Ask About Flights
@ $61C4 label=Ask_About_Flights
D $61C4 Shows the answer from the airline desk.
  $61C4,$07 Call #R$685D to show #R$7A67, with animation number #N$00.
  $61CB,$03 Jump to #R$5F7E.

c $61CE Buy Food
@ $61CE label=Buy_Food
D $61CE Pays for something to eat. This is followed by the code for showing a
. document to the officer.
  $61CE,$09 The price is two dollars.
  $61D7,$06 Jump to #R$5F7E if there is not enough money.
  $61DD,$03 Call #R$71E1.
  $61E0,$05 Call #R$6877 to show #R$7A9A.
  $61E5,$05 Set bit 6 of *#R$5C21, to show that the player has eaten.
  $61EA,$03 Jump to #R$5F7E.
N $61ED At the passport control, choosing the passport shows it to the
. officer.
@ $61ED label=Show_Document
  $61ED,$03 Call #R$68E9.
  $61F0,$08 Point #REGhl at the slot which the pointer is on.
  $61F8,$01 Fetch the item in this slot.
  $61F9,$02,b$01 Keep only the item number.
  $61FB,$05 Jump to #R$6110 to throw the item away, unless it is the passport.
  $6200,$05 Set bit 0 of *#R$5C1C, to show that the officer has seen the
. passport.
  $6205,$09 Cover the passport with a blank picture while he looks at it.
  $620E,$03 Call #R$6F44.
  $6211,$07 Call #R$685D to show #R$7AC2, with animation number #N$02.
  $6218,$03 Call #R$6F39.
  $621B,$09 Draw the passport in its slot again.
  $6224,$03 Call #R$6F44.
  $6227,$03 Jump to #R$6999.

c $622A Board Other Flight
@ $622A label=Board_Other_Flight
D $622A Goes through one of the gates which does not lead to the Las Vegas
. flight.
  $622A,$08 Jump to #R$60F6 if the duffel bag is open.
  $6232,$07 Jump to #R$6245 if the officer has seen the passport.
N $6239 The player is arrested for not having shown their passport.
@ $6239 label=Show_Arrest
  $6239,$07 Call #R$685D to show #R$7AEE, with animation number #N$02.
  $6240,$05 Jump to #R$67D1 for the second ending, in prison.
N $6245 The player has boarded a flight to somewhere else.
@ $6245 label=Take_Other_Flight
  $6245,$05 Call #R$6FA6 to draw scene number #N$07.
  $624A,$05 Call #R$6877 to show #R$7D87.
  $624F,$06 Call #R$6AFC to wait for a while.
  $6255,$05 Jump to #R$67D1 for the first ending.

c $625A Board Las Vegas Flight
@ $625A label=Board_Las_Vegas_Flight
D $625A Goes through the gate for the Las Vegas flight. The player has to have
. shown their documents, and is taken ill if they have not eaten.
  $625A,$08 Jump to #R$60F6 if the duffel bag is open.
  $6262,$07 Jump to #R$6239 if the officer has not seen the passport.
  $6269,$08 Jump to #R$6279 if the player has not eaten.
  $6271,$05 Set bit 3 of *#R$5C1C, to show that the player has boarded the
. flight.
  $6276,$03 Jump to #R$5FC0.
N $6279 The player has to be taken off the flight.
@ $6279 label=Become_Ill
  $6279,$05 Call #R$6FA6 to draw scene number #N$07.
  $627E,$05 Call #R$6877 to show #R$7DB4.
  $6283,$06 Call #R$6AFC to wait for a while.
  $6289,$05 Jump to #R$67D1 for the third ending, in hospital.

c $628E Buy Newspaper
@ $628E label=Buy_Newspaper
D $628E Pays for the newspaper or magazine which the pointer is on. This is
. followed by the code for the flight and the hijack.
  $628E,$09 Every newspaper and magazine costs ten dollars.
  $6297,$06 Jump to #R$5F7E if there is not enough money.
N $629D Work out which one the pointer is on. There are four in the left-hand
. column and three in the right-hand one, each two rows high.
  $629D,$04 Start with the right-hand column, where the numbers begin at #N$04
. and the rows at #N$0D.
  $62A1,$07 Jump to #R$62AB if the pointer is in the right-hand column.
  $62A8,$03 In the left-hand column, the numbers begin at #N$00 and the rows
. at #N$0C.
N $62AB Find which newspaper the pointer is on.
@ $62AB label=Buy_Newspaper_Find_Row
  $62AB,$04 Subtract the first row from the row of the pointer.
  $62AF,$03 Jump to #R$5F7E if the pointer is above the first one.
  $62B2,$02 Divide by two, as each one is two rows high.
  $62B4,$01 Add the first number for this column.
  $62B5,$05 Jump to #R$5F7E if the pointer is below the last one.
N $62BA A newspaper needs two slots, one in each column of the duffel bag.
. Look for a free one in the left-hand column, starting at the bottom.
  $62BA,$03 Point #REGhl just after the fourth slot, at #R$5C4F.
  $62BD,$02 Set a counter in #REGb for #N$04 slots.
N $62BF Look for a row with nothing in its left-hand slot.
@ $62BF label=Buy_Newspaper_Find_Slot_Loop
  $62BF,$01 Move to the previous slot.
  $62C0,$04 Jump to #R$62C9 if it is empty.
  $62C4,$02 Decrease the counter and loop back to #R$62BF until it is zero.
  $62C6,$03 Jump to #R$5F7E, as there is no room for it.
N $62C9 There is room, so buy the newspaper.
@ $62C9 label=Buy_Newspaper_Store
  $62C9,$02 Newspapers start at item number #N$16. Bit 7 shows that the slot
. is in use, and bit 6 that the item takes up two slots.
  $62CB,$01 Store the item in this slot.
  $62CC,$05 Store it in the slot on the right as well.
  $62D1,$03 Call #R$71E1.
  $62D4,$03 Call #R$69B7.
  $62D7,$08 Leave the duffel bag on the screen for a moment.
  $62DF,$03 Call #R$69F3.
  $62E2,$06 Set the print position to the top left corner.
  $62E8,$05 Set the print colours to black on blue.
  $62ED,$06 Print the text at #R$62F5.
  $62F3,$02 Jump to #R$6301, over the text.
T $62F5,$0B "#STR$62F5,$00,$0B"
B $6300,$01 Terminator.
N $6301 The sign is finished, so carry on.
@ $6301 label=Buy_Newspaper_Return
  $6301,$03 Jump to #R$5F7E.
N $6304 The player has boarded the flight to Las Vegas.
@ $6304 label=Take_Las_Vegas_Flight
  $6304,$06 Call #R$6AFC to wait for a while.
  $630A,$05 Call #R$6FA6 to draw the hostess.
  $630F,$07 Call #R$685D to show #R$7B87, with animation number #N$04.
  $6316,$06 Call #R$6AFC to wait for a while.
  $631C,$07 Call #R$685D to show #R$7BE1, with animation number #N$04.
  $6323,$06 Call #R$6AFC to wait for a while.
  $6329,$05 Call #R$6FA6 to draw the hijacker.
  $632E,$07 Call #R$685D to show #R$7C0E, with animation number #N$03.
  $6335,$06 Call #R$6AFC to wait for a while.
  $633B,$05 Set bit 3 of *#R$5C22, to show that the plane is being hijacked.
  $6340,$04 Start with message number #N($3A), and set a counter in #REGb for
. #N$03 messages.
N $6344 The hijacker makes his demand, then loses his temper in two more
. messages.
@ $6344 label=Hijack_Demand_Loop
  $6344,$02 Stash the message counter and the message number on the stack.
  $6346,$05 Reset bit 4 of *#R$5C1C, to show that he is talking.
  $634B,$03 Call #R$6877 to show the message.
  $634E,$05 Call #R$6B77 for animation number #N$03.
  $6353,$09 Start the second timer, which is how long the player has before
. the next message.
N $635C Wait for the player to do something.
@ $635C label=Hijack_Wait
  $635C,$03 Call #R$6F72.
  $635F,$08 Jump to #R$63BF if the second timer has finished.
  $6367,$07 Jump to #R$6380 if he has already stopped talking.
  $636E,$07 Jump to #R$6380 if the first timer has not finished.
  $6375,$06 Call #R$72CE to stop the animation.
  $637B,$05 Set bit 4 of *#R$5C1C, to show that he has stopped talking.
N $6380 See what the player has chosen to do about the hijacker.
@ $6380 label=Hijack_Wait_Find_Hotspot
  $6380,$07 Jump back to #R$635C if nothing has been chosen.
  $6387,$06 Jump back to #R$635C if the pointer has gone over the edge of the
. window.
  $638D,$05 Call #R$70F9 to find what the pointer is on, using the areas for
. the hijack.
  $6392,$04 Jump back to #R$635C if it is not on anything.
  $6396,$01 Jump to the handler for this part of the scene.

c $6397 Open Inventory
@ $6397 label=Open_Inventory
D $6397 Shows what is being carried, then goes back to the main loop.
  $6397,$03 Call #R$69B7.
  $639A,$03 Jump to #R$635C.

c $639D Give Item To Hijacker
@ $639D label=Give_Item_To_Hijacker
D $639D Gives the chosen item to the hijacker, who wants something about
. knitting.
  $639D,$08 Jump to #R$635C if the duffel bag is not open.
  $63A5,$03 Call #R$68E9.
  $63A8,$08 Point #REGhl at the slot which the pointer is on.
  $63B0,$05 Jump to #R$635C if the slot is empty.
  $63B5,$01 Fetch the item in this slot.
  $63B6,$02,b$01 Keep only the item number.
  $63B8,$04 Jump to #R$63DE if this is the knitting magazine.
  $63BC,$03 Jump to #R$635C.
N $63BF The time for this message has run out.
@ $63BF label=Hijack_Time_Up
  $63BF,$02 Restore the message number and the message counter from the stack.
  $63C1,$01 Move to the next message.
  $63C2,$04 Decrease the counter and loop back to #R$6344 until it is zero.
  $63C6,$05 Call #R$6877 to show #R$7E07.
  $63CB,$06 Call #R$6AFC to wait for a while.
  $63D1,$02 Choose the first ending.
  $63D3,$08 Call #R$69F3 if the duffel bag is open.
  $63DB,$03 Jump to #R$67D1.
N $63DE The hijacker is delighted with the magazine.
@ $63DE label=Hijack_Accept_Item
  $63DE,$02 Discard the message number and the message counter from the stack.
  $63E0,$01 Stash the slot address on the stack.
  $63E1,$07 Jump to #R$63EE if he has already stopped talking.
  $63E8,$06 Call #R$72CE to stop the animation.
N $63EE Take the newspaper out of both of its slots.
@ $63EE label=Hijack_Accept_Item_Clear_Slots
  $63EE,$01 Restore the slot address from the stack.
  $63EF,$02 Empty the slot.
  $63F1,$03 Fetch the slot number.
  $63F4,$04 Point #REGhl at the slot four after this one.
  $63F8,$04 Jump to #R$6404 if the item was chosen from the left-hand column.
  $63FC,$08 Otherwise, the other slot is four before this one.
N $6404 The hijacker has what he wants, so the flight carries on.
@ $6404 label=Hijack_Accept_Item_Continue
  $6404,$02 Empty the other slot.
  $6406,$03 Call #R$6911.
  $6409,$03 Call #R$689B.
  $640C,$07 Call #R$685D to show #R$7D1A, with animation number #N$03.
  $6413,$05 Call #R$6FA6 to draw the hijacker without his guns.
  $6418,$06 Call #R$6AFC to wait for a while.
  $641E,$05 Call #R$6DF9 to select window #N$03.
  $6423,$0C Move the pointer to the middle of the scene.
  $642F,$05 Call #R$6FA6 to draw scene number #N$07.
  $6434,$03 Call #R$64DA.
  $6437,$05 Reset bit 5 of *#R$5C22, to show that the duffel bag is closed.
  $643C,$05 Call #R$6877 to show #R$7CC7.
  $6441,$06 Call #R$6AFC to wait for a while.
  $6447,$05 Reset bit 3 of *#R$5C1C, as the flight is over.
  $644C,$05 Start with the bus whose picture is number #N$1D.
  $6451,$02 Jump to #R$645C, over the timed task.
@ $6453 label=Bus_Task
W $6453,$02 Link to the next task.
W $6455,$02 Countdown.
W $6457,$02 Value used to reset the countdown.
W $6459,$02 Handler: #R$6561.
B $645B,$01 Enabled flag.
N $645C Start the timed task which changes the bus.
@ $645C label=Start_Bus_Task
  $645C,$06 Clear the link to the next task.
  $6462,$09 Set both the countdown and its reset value to #N($02EE,$04,$04).
  $646B,$05 Enable the task.
  $6470,$06 Call #R$72B4 to add the task at #R$6453 to the list.
  $6476,$06 Clear the edge which the pointer went over.
  $647C,$03 Jump to #R$5FC0 to leave the plane.

c $647F Enter Continue Code
@ $647F label=Enter_Continue_Code
D $647F Reads the eight letter code given by the previous part into #R$5B00.
E $647F View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6DAF }
. LIST#
  $647F,$02 Start with no letters entered.
  $6481,$03 Point #REGhl at the space for the code, at #R$5B00.
N $6484 Read one key at a time.
@ $6484 label=Enter_Continue_Code_Loop
  $6484,$04 Return once eight letters have been entered.
  $6488,$03 Call #R$73B7.
  $648B,$04 Jump to #R$64A5 unless this is the delete key.
  $648F,$04 Jump back to #R$6484 if there is nothing to delete.
N $6493 Delete the last letter.
  $6493,$02 Stash the number of letters and the code pointer on the stack.
  $6495,$04 Move the print position back by one column.
  $6499,$05 Call #R$6E93 to print a full stop over the letter.
  $649E,$01 Move the print position back again.
  $649F,$02 Restore the code pointer and the number of letters from the stack.
  $64A1,$01 Take one off the number of letters.
  $64A2,$01 Move the code pointer back.
  $64A3,$02 Jump to #R$6484.
N $64A5 Add this letter to the code.
@ $64A5 label=Enter_Continue_Code_Print_Character
  $64A5,$01 Store the letter.
  $64A6,$01 Stash the number of letters on the stack.
  $64A7,$03 Call #R$6E93.
  $64AA,$01 Restore the number of letters from the stack.
  $64AB,$01 Add one to the number of letters.
  $64AC,$01 Move to the next space.
  $64AD,$02 Jump to #R$6484.

c $64AF Convert Money To Decimal
@ $64AF label=Convert_Money_To_Decimal
D $64AF Converts the money from binary by counting down to zero.
E $64AF View the equivalent code in;
. #LIST
. { #INHERITANCE3,$8402 }
. LIST#
  $64AF,$03 Fetch the amount of money from *#R$5C28.
  $64B2,$04 Point #REGix at the decimal amount, at #R$5C11.
  $64B6,$08 Set the decimal amount to zero.
N $64BE Count the money down to zero, adding one to the decimal amount each
. time.
@ $64BE label=Convert_Money_To_Decimal_Loop
  $64BE,$03 Return if there is no more to count.
  $64C1,$01 Take one from the money.
  $64C2,$03 Call #R$64C7.
  $64C5,$02 Jump to #R$64BE.

c $64C7 Increase Decimal Number
@ $64C7 label=Increase_Decimal_Number
D $64C7 Adds one to a number stored as four decimal digits.
R $64C7 IX Address of the number
E $64C7 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$8412 }
. LIST#
  $64C7,$09 Add one to the last two digits.
  $64D0,$09 Add any carry to the first two digits.
  $64D9,$01 Return.

c $64DA Draw Panel Icon
@ $64DA label=Draw_Panel_Icon
D $64DA Draws the picture at #R$6519, which is three cells wide and three
. cells high, in blue.
E $64DA View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6DDF }
. LIST#
  $64DA,$06 Call #R$708A to find the position on the screen.
  $64E0,$03 Point #REGhl at the picture, at #R$6519.
  $64E3,$02 Set a counter in #REGc for #N$03 rows of cells.
N $64E5 Draw one row of cells.
@ $64E5 label=Draw_Panel_Icon_Row_Loop
  $64E5,$04 Stash the row counter, the screen address and the attribute
. address on the stack.
  $64E9,$02 Set a counter in #REGc for #N$03 cells.
N $64EB Draw one cell.
@ $64EB label=Draw_Panel_Icon_Cell_Loop
  $64EB,$02 Set a counter in #REGb for #N$08 pixel rows.
  $64ED,$01 Stash the screen address on the stack.
N $64EE Copy the pixels of the cell.
@ $64EE label=Draw_Panel_Icon_Pixel_Loop
  $64EE,$02 Copy one row of the cell to the screen buffer.
  $64F0,$02 Move to the next row of both.
  $64F2,$02 Decrease the counter and loop back to #R$64EE until it is zero.
  $64F4,$01 Restore the screen address from the stack.
  $64F5,$01 Move to the next cell in the screen buffer.
  $64F6,$03 Fetch the colours from the attribute buffer.
  $64F9,$02,b$01 Keep everything except the ink colour.
  $64FB,$02,b$01 Add blue ink.
  $64FD,$03 Write the colours back to the attribute buffer.
  $6500,$02 Move to the next cell in the attribute buffer.
  $6502,$03 Decrease the cell counter and loop back to #R$64EB until it is
. zero.
N $6505 Move to the next row of cells.
  $6505,$07 Restore the attribute address from the stack, and move it down by
. one row.
  $650C,$07 Restore the screen address from the stack, and move it down by one
. row.
  $6513,$01 Restore the row counter from the stack.
  $6514,$03 Decrease the row counter and loop back to #R$64E5 until it is
. zero.
  $6517,$01 Return.

c $6518 Do Nothing
@ $6518 label=Do_Nothing
D $6518 Returns straight away, so the calls to this routine have no effect.
E $6518 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6DAE }
. LIST#
  $6518,$01 Return.

b $6519 Graphics: Panel Icon
@ $6519 label=Graphics_Panel_Icon
D $6519 The picture drawn by #R$64DA, three cells wide and three cells high.
N $6519 #UDGTABLE(default,centre)
. { #UDGARRAY$03,attr=$39,scale=$04($6519-$6559-$08)(panel-icon) }
. UDGTABLE#
  $6519,$48,$08

c $6561 Change Bus
@ $6561 label=Change_Bus
D $6561 Called by a timed task. Moves on to the next bus. This is followed by
. the code for catching it, the code for the next part, and meeting a stranger
. in the street.
  $6561,$03 Fetch the picture number of the current bus.
  $6564,$01 Move on to the next one.
  $6565,$04 Jump to #R$656B unless this was the last one.
  $6569,$02 Go back to the first bus.
N $656B This is the next bus to come.
@ $656B label=Change_Bus_Store
  $656B,$03 Store the picture number at *#R$5C31.
  $656E,$01 Return.
N $656F The player has arrived at the bus stop.
@ $656F label=Arrive_In_Las_Vegas
  $656F,$06 Call #R$6AFC to wait for a while.
N $6575 A bus arrives. Start three timers, which open its doors, close them
. again, and bring the next bus.
@ $6575 label=Wait_For_Bus
  $6575,$09 Start the first timer, for the next bus.
  $657E,$09 Start the second timer, for closing the doors.
  $6587,$09 Start the third timer, for opening the doors.
  $6590,$05 Call #R$6FA6 to draw the bus.
  $6595,$03 Fetch the picture which has the number of the bus.
  $6598,$03 It is drawn in column #N($0B), from row #N$03.
  $659B,$04 Jump to #R$65A7 unless this is the last bus, which is the right
. one.
  $659F,$03 The number on the right bus is drawn three rows lower down.
  $65A2,$05 Set bit 2 of *#R$5C22, to show that this is the right bus.
N $65A7 Put the number on the bus.
@ $65A7 label=Wait_For_Bus_Draw
  $65A7,$03 Call #R$6B3C.
N $65AA Wait for a timer to finish, or for the player to choose something.
@ $65AA label=Wait_For_Bus_Loop
  $65AA,$03 Call #R$6F72.
  $65AD,$02 Stash the result on the stack.
  $65AF,$03 Call #R$6BED.
  $65B2,$03 Point #REGhl at the timer flags, at #R$732B.
  $65B5,$04 Jump to #R$65C7 if the third timer has not finished.
  $65B9,$02 Clear the flag for the third timer.
  $65BB,$05 Set bit 0 of *#R$5C22, to show that the doors are open.
  $65C0,$05 Call #R$6FA6 to draw the doors open.
  $65C5,$02 Jump to #R$65ED.
N $65C7 The bus has been here for a while, so see whether it has to leave.
@ $65C7 label=Wait_For_Bus_Check_Next
  $65C7,$04 Jump to #R$65D0 if the first timer has not finished.
  $65CB,$02 Discard the result from the stack.
  $65CD,$03 Jump to #R$6575 for the next bus.
N $65D0 The bus is still here, but its doors may have to close.
@ $65D0 label=Wait_For_Bus_Check_Doors
  $65D0,$04 Jump to #R$65ED if the second timer has not finished.
  $65D4,$02 Clear the flag for the second timer.
  $65D6,$05 Call #R$6FA6 to draw the doors closed.
  $65DB,$08 Wait for a moment.
  $65E3,$05 Call #R$6FA6 to draw the road without the bus.
  $65E8,$05 Reset bit 0 of *#R$5C22, to show that the doors are closed.
N $65ED See whether the player has chosen something.
@ $65ED label=Wait_For_Bus_Check_Choice
  $65ED,$02 Restore the result from the stack.
  $65EF,$02 Jump back to #R$65AA if nothing has been chosen.
  $65F1,$05 Jump back to #R$65AA if #REGc is #N$FF.
  $65F6,$07 Jump to #R$5FC0 if the pointer has gone over the edge of the
. window.
  $65FD,$05 Call #R$70F9 to find what the pointer is on in this scene.
  $6602,$03 Jump back to #R$65AA unless it is on the doors.
  $6605,$07 Jump back to #R$65AA if the doors are closed.
N $660C The player has caught a bus.
  $660C,$06 Call #R$72CE to stop changing the bus.
  $6612,$07 Jump to #R$6629 if this is the right bus.
  $6619,$05 Call #R$6877 to show #R$7F86.
  $661E,$06 Call #R$6AFC to wait for a while.
  $6624,$05 Jump to #R$67D1 for the first ending.
N $6629 This is the end of the airport, so make the code for the next part.
@ $6629 label=Catch_Right_Bus
  $6629,$03 Call #R$6518.
  $662C,$02 Reset bit 2 of *#R$5C22.
  $662E,$05 Call #R$6FA6 to draw the road without the bus.
  $6633,$09 Clear the four bytes of the code.
N $663C Only the passport and the watch are carried over to the next part.
  $663C,$03 Point #REGde at the first slot of the duffel bag, at #R$5C4B.
  $663F,$03 Point #REGhl at the bytes of the code, at #R$5C23.
  $6642,$02 Set a counter in #REGb for #N$08 slots.
N $6644 Go through the slots, looking for the two items which matter in the
. next part.
@ $6644 label=Create_Code_Item_Loop
  $6644,$01 Stash the counter on the stack.
  $6645,$05 Jump to #R$6657 if this slot is empty.
  $664A,$02,b$01 Keep only the item number.
  $664C,$04 Jump to #R$6654 if this is the watch.
  $6650,$04 Jump to #R$6657 unless this is the passport.
N $6654 This is one of the two items.
@ $6654 label=Create_Code_Add_Item
  $6654,$03 Call #R$6D55 to add the item to the code.
N $6657 Move on to the next slot.
@ $6657 label=Create_Code_Next_Item
  $6657,$01 Move to the next slot.
  $6658,$01 Restore the counter from the stack.
  $6659,$02 Decrease the counter and loop back to #R$6644 until it is zero.
N $665B The player always starts the next part with one hundred dollars. This
. is stored as a number of tens.
  $665B,$05 Write #N$5D to *#R$5C1D.
  $6660,$09 Divide one hundred by ten.
  $6669,$04 Store the result in the fourth byte of the code.
  $666D,$04 Take it away from two hundred, as a check on the amount.
  $6671,$03 Store the check in the first byte of the code.
  $6674,$09 Divide the money which the player has now by two hundred.
  $667D,$05 Jump to #R$6684 if the result is less than three.
  $6682,$02 Otherwise, use three.
N $6684 Store the result in the top two bits of the third byte.
@ $6684 label=Create_Code_Add_Check
  $6684,$03 Point #REGhl at the third byte, at #R$5C23(#N$5C25).
  $6687,$02 Clear bit 6.
  $6689,$04 Jump to #R$668F if bit 0 of the result is clear.
  $668D,$02 Set bit 6.
N $668F Put the other bit of the check in bit 7.
@ $668F label=Create_Code_Add_Second_Check
  $668F,$02 Clear bit 7.
  $6691,$04 Jump to #R$6697 if bit 1 of the result is clear.
  $6695,$02 Set bit 7.
N $6697 Turn each byte into two letters.
@ $6697 label=Create_Code_Letters
  $6697,$03 Point #REGhl just before the space for the letters.
  $669A,$04 Point #REGix at the bytes of the code, at #R$5C23.
  $669E,$02 Set a counter in #REGb for #N$04 bytes.
N $66A0 Turn each byte of the code into two letters.
@ $66A0 label=Create_Code_Letters_Loop
  $66A0,$03 Fetch the byte.
  $66A3,$01 Move to the space for the first letter.
  $66A4,$01 Fetch the byte again.
  $66A5,$02,b$01 Keep only the low four bits.
  $66A7,$02 Convert them to a letter from A to P.
  $66A9,$01 Store the letter.
  $66AA,$01 Move to the space for the second letter.
  $66AB,$09 Move the high four bits of the byte down to bits 0-3.
  $66B4,$02 Convert them to a letter from A to P.
  $66B6,$01 Store the letter.
  $66B7,$02 Move to the next byte.
  $66B9,$02 Decrease the counter and loop back to #R$66A0 until it is zero.
  $66BB,$03 Write a terminator after the letters.
  $66BE,$05 Call #R$6DB7 to clear window #N$01.
  $66C3,$05 Call #R$6DF9 to select window #N$01.
  $66C8,$05 Call #R$6E16 to print #R$7E28.
N $66CD Wait for S or C.
@ $66CD label=Wait_For_Continue_Choice
  $66CD,$03 Call #R$73B7.
  $66D0,$05 Jump to #R$6839 if S was pressed.
  $66D5,$04 Jump back to #R$66CD unless C was pressed.
N $66D9 Show the code, then load the next part.
  $66D9,$05 Call #R$6DB7 to clear window #N$01.
  $66DE,$05 Call #R$6E16 to print #R$7EC3.
  $66E3,$06 Set the print position to column #N$00 of row #N$16.
  $66E9,$06 Call #R$6D89 to print the code.
  $66EF,$03 Call #R$6DAB.
  $66F2,$05 Call #R$6E16 to print #R$7FE9.
  $66F7,$03 Call #R$73B7.
  $66FA,$05 Call #R$6DB7 to clear window #N$00.
  $66FF,$05 Call #R$6E16 to print #R$7E7A.
  $6704,$03 Call #R$73B7.
  $6707,$02 Set a counter in #REGb for #N$0100 checks of the space key.
N $6709 Make sure that SPACE has been let go before carrying on.
@ $6709 label=Wait_For_Tape_Loop
  $6709,$04 Read from the keyboard.
  $670D,$04 Jump back to #R$6709 if SPACE is still being pressed.
  $6711,$02 Decrease the counter and loop back to #R$6709 until it is zero.
  $6713,$04 Disable interrupts, whichever of the two sets of accumulator and
. flags is in use.
  $6717,$03 Jump to #R$5B39 to load the next part.
N $671A The stranger at the town end of the street wants a banana.
@ $671A label=Meet_First_Stranger
  $671A,$03 Stash the number of the item which he wants on the stack.
  $671D,$02 Use animation number #N$05.
  $671F,$02 Jump to #R$6726.
N $6721 The stranger at the airport end wants a comb, even though he is bald.
@ $6721 label=Meet_Second_Stranger
  $6721,$03 Stash the number of the item which he wants on the stack.
  $6724,$02 Use animation number #N$06.
N $6726 The rest is the same for every stranger.
@ $6726 label=Meet_Stranger
  $6726,$03 Store the animation number at *#R$5C30.
  $6729,$01 Restore the item number from the stack.
  $672A,$03 Store the item number at *#R$5C34.
  $672D,$05 Call #R$6877 to show #R$7EE4.
  $6732,$06 Call #R$6B82 to animate the stranger.
  $6738,$09 Start the first timer, which is how long he waits.
N $6741 Wait for the player to do something.
@ $6741 label=Meet_Stranger_Wait
  $6741,$03 Call #R$6F72.
  $6744,$07 Jump to #R$6751 if the first timer has not finished.
  $674B,$02 Discard the two values on the stack.
  $674D,$02 Choose #R$7F0C.
  $674F,$02 Jump to #R$67A0.
N $6751 There is still time, so see what the player has chosen.
@ $6751 label=Meet_Stranger_Check_Choice
  $6751,$06 Jump back to #R$6741 if nothing has been chosen.
  $6757,$07 Jump back to #R$6741 if the pointer has gone over the edge of the
. window.
  $675E,$05 Call #R$70F9 to find what the pointer is on, using the areas for
. the strangers.
  $6763,$03 Jump back to #R$6741 if it is not on anything.
  $6766,$01 Jump to the handler for this part of the scene.

c $6767 Open Inventory For Stranger
@ $6767 label=Open_Inventory_For_Stranger
D $6767 Shows what is being carried while a stranger is waiting.
  $6767,$03 Call #R$69B7.
  $676A,$02 Jump to #R$6741.

c $676C Give Item To Stranger
@ $676C label=Give_Item_To_Stranger
D $676C Gives the chosen item to the stranger in the street. This is followed
. by each way the game can end.
  $676C,$07 Jump to #R$6741 if the duffel bag is not open.
  $6773,$06 Call #R$72CE to stop the animation.
  $6779,$03 Call #R$68E9.
  $677C,$08 Point #REGhl at the slot which the pointer is on.
  $6784,$03 Fetch the item, and empty the slot.
  $6787,$01 Stash the item on the stack.
  $6788,$03 Call #R$6911.
  $678B,$03 Call #R$689B.
  $678E,$04 Fetch the number of the item which he wants.
  $6792,$01 Restore the chosen item from the stack.
  $6793,$02,b$01 Keep only the item number.
  $6795,$03 Jump to #R$67C2 if this is what he wants.
  $6798,$04 Use his animation again.
  $679C,$02 Choose #R$7FB0.
  $679E,$02 Jump to #R$67AC.
N $67A0 He has run out of patience.
@ $67A0 label=Anger_Stranger_Stop_Animation
  $67A0,$01 Stash the message number on the stack.
  $67A1,$06 Call #R$72CE to stop the animation.
  $67A7,$04 Use his animation again.
  $67AB,$01 Restore the message number from the stack.
N $67AC The stranger attacks the player, who ends up in hospital.
@ $67AC label=Anger_Stranger
  $67AC,$03 Call #R$685D.
  $67AF,$06 Call #R$6AFC to wait for a while.
  $67B5,$05 Set bit 1 of *#R$5C22, to show how the player was hurt.
  $67BA,$02 Choose the third ending.
  $67BC,$03 Call #R$69F3.
  $67BF,$03 Jump to #R$67D1.
N $67C2 He lets the player past.
@ $67C2 label=Please_Stranger
  $67C2,$09 Call #R$685D to show #R$7F55.
  $67CB,$03 Call #R$69F3.
  $67CE,$03 Jump to #R$5F7E.
N $67D1 The game is over. The ending is in the coffin for #N($01), in prison
. for #N($02), or in hospital for #N$03.
@ $67D1 label=End_Game
  $67D1,$01 Stash the number of the ending on the stack.
  $67D2,$05 Call #R$6DB7 to clear window #N$00.
  $67D7,$01 Restore the number of the ending from the stack.
  $67D8,$03 Jump to #R$67DF unless this is the first ending.
  $67DB,$02 Choose the scene with the coffin.
  $67DD,$02 Jump to #R$6829.
N $67DF This is not the ending with the coffin.
@ $67DF label=End_Game_Check_Prison
  $67DF,$03 Jump to #R$67E6 unless this is the second ending.
  $67E2,$02 Choose the scene in prison.
  $67E4,$02 Jump to #R$6829.
N $67E6 Show the player in hospital.
@ $67E6 label=End_Game_Hospital
  $67E6,$05 Call #R$6FA6 to draw the scene in hospital.
  $67EB,$03 Call #R$6F39.
  $67EE,$07 Jump to #R$67FA unless the player was hurt by a stranger.
  $67F5,$05 Call #R$6E16 to print #R$7F28.
N $67FA Show the player in hospital.
@ $67FA label=End_Game_Hospital_Animate
  $67FA,$06 Set the speed of the heart monitor to a slow one.
  $6800,$03 Call #R$6B16.
  $6803,$05 Call #R$6FA6 to draw the nurse.
  $6808,$03 Call #R$6F39.
N $680B The sight of the nurse makes the player's heart beat faster, and then
. stop.
  $680B,$06 Double the speed of the heart monitor.
  $6811,$03 Call #R$6B16.
  $6814,$0E Cover the trace with two blank pictures.
  $6822,$05 Call #R$6E16 to print #R$8023, which clears the message.
  $6827,$02 Jump to #R$682F.
N $6829 Draw the scene which goes with the ending.
@ $6829 label=End_Game_Draw_Scene
  $6829,$03 Call #R$6FA6 to draw the scene.
  $682C,$03 Call #R$6F39.
N $682F Wait for the player to start again.
@ $682F label=End_Game_Wait_For_Key
  $682F,$05 Call #R$6E16 to print #R$7E59.
  $6834,$03 Call #R$73B7.
  $6837,$02 Make the key upper case, although it is not used.
N $6839 Clear everything which the player has done, then start again.
@ $6839 label=End_Game_Restart
  $6839,$05 Clear the flags at #R$5C1C.
  $683E,$05 Clear the flags at #R$5C21.
  $6843,$05 Clear the flags at #R$5C22.
  $6848,$0D Empty the duffel bag.
  $6855,$05 Call #R$6DB7 to clear window #N$00.
  $685A,$03 Jump to #R$5CCA.

c $685D Show Message And Wait
@ $685D label=Show_Message_And_Wait
D $685D Shows message number #REGa with animation number #REGb, then waits for
. the first timer to finish.
R $685D A Message number
R $685D B Animation number
E $685D View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6B11 }
. LIST#
  $685D,$01 Stash the animation number on the stack.
  $685E,$03 Call #R$6877.
  $6861,$02 Restore the animation number from the stack.
  $6863,$03 Call #R$6B77.
N $6866 Wait for the first timer.
@ $6866 label=Show_Message_And_Wait_Loop
  $6866,$03 Call #R$6F72.
  $6869,$07 Jump back to #R$6866 if the first timer has not finished.
  $6870,$06 Call #R$72CE to stop the animation.
  $6876,$01 Return.

c $6877 Show Message
@ $6877 label=Show_Message
D $6877 Shows message number #REGa in its own window.
R $6877 A Message number
E $6877 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7348 }
. { #INHERITANCE3,$6B96 }
. LIST#
  $6877,$01 Stash the message number on the stack.
  $6878,$05 Call #R$6DB7 to clear window #N$01.
  $687D,$05 Call #R$6DF9 to select window #N$01.
  $6882,$03 Keep the number of the previous window at *#R$5C4A.
  $6885,$06 Set the print position to column #N$00 of row #N$14.
  $688B,$05 Set the print colours to bright red on black.
  $6890,$01 Restore the message number from the stack.
  $6891,$03 Call #R$6E16.
  $6894,$06 Call #R$6DF9 to select the previous window again.
  $689A,$01 Return.

c $689B Draw Inventory
@ $689B label=Draw_Inventory
D $689B Draws the items which are being carried in the duffel bag.
E $689B View the equivalent code in;
. #LIST
. { #INHERITANCE1,$660C }
. { #INHERITANCE3,$6BB0 }
. LIST#
  $689B,$05 Call #R$6DB7 to clear window #N$04.
  $68A0,$06 Return if the duffel bag is not open.
  $68A6,$03 The first slot is in column #N($02), from row #N$03.
  $68A9,$03 Point #REGhl at the first slot of the duffel bag, at #R$5C4B.
  $68AC,$02 Set a counter in #REGb for #N$08 slots.
N $68AE Draw the items which take up one slot.
@ $68AE label=Draw_Inventory_Loop
  $68AE,$05 Jump to #R$68B6 unless this is the first slot of the right-hand
. column.
  $68B3,$03 Move to the top of the right-hand column.
N $68B6 Draw the item in this slot, if it only takes up one.
@ $68B6 label=Draw_Inventory_Fetch_Item
  $68B6,$02 Fetch the item, and move to the next slot.
  $68B8,$04 Jump to #R$68C5 if the slot is empty.
  $68BC,$04 Jump to #R$68C5 if the item takes up two slots.
  $68C0,$02,b$01 Keep only the item number.
  $68C2,$03 Call #R$6B3C.
N $68C5 Move on to the next slot.
@ $68C5 label=Draw_Inventory_Next_Slot
  $68C5,$03 Move down by three rows.
  $68C8,$02 Decrease the counter and loop back to #R$68AE until it is zero.
N $68CA Draw the newspapers and magazines, which take up two slots, from the
. bottom row upwards.
  $68CA,$03 Point #REGhl just after the fourth slot, at #R$5C4F.
  $68CD,$03 Start in column #N($01), just below the last row.
  $68D0,$02 Set a counter in #REGb for #N$04 slots.
N $68D2 Draw the items which take up two slots, starting from the bottom.
@ $68D2 label=Draw_Inventory_Wide_Loop
  $68D2,$01 Move to the previous slot.
  $68D3,$03 Move up by three rows.
  $68D6,$01 Fetch the item.
  $68D7,$04 Jump to #R$68E4 if the slot is empty.
  $68DB,$04 Jump to #R$68E4 if the item only takes up one slot.
  $68DF,$02,b$01 Keep only the item number.
  $68E1,$03 Call #R$6B3C.
N $68E4 Move on to the slot above.
@ $68E4 label=Draw_Inventory_Wide_Next
  $68E4,$02 Decrease the counter and loop back to #R$68D2 until it is zero.
  $68E6,$03 Jump to #R$6F44.

c $68E9 Find Inventory Slot
@ $68E9 label=Find_Inventory_Slot
D $68E9 Finds which of the eight inventory slots the pointer is on. They are
. in two columns of four, and each is three cells high.
E $68E9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$67C9 }
. { #INHERITANCE3,$6BDC }
. LIST#
  $68E9,$03 Fetch the pointer position from *#R$5C2E.
  $68EC,$02 Start with the last row of the first slot, #N$05.
  $68EE,$02 Start with slot number #N$01.
  $68F0,$03 Start with the position of the first slot, which is column #N$02
. and row #N$03.
N $68F3 Find the row of slots.
@ $68F3 label=Find_Inventory_Slot_Loop
  $68F3,$03 Jump to #R$68FE if the pointer is in this row of slots.
  $68F6,$02 Move to the last row of the next slot.
  $68F8,$01 Add one to the slot number.
  $68F9,$03 Move the position down by three rows.
  $68FC,$02 Jump to #R$68F3.
N $68FE Find the column of slots.
@ $68FE label=Find_Inventory_Slot_Column
  $68FE,$03 Compare the column of the pointer with #N$05.
  $6901,$01 Copy the slot number to #REGa.
  $6902,$02 Jump to #R$6909 if the pointer is in the left column of slots.
  $6904,$02 Add four to the slot number.
  $6906,$03 Move the position right by three columns.
N $6909 Keep the slot number and its position for the routines which use them.
@ $6909 label=Find_Inventory_Slot_Store
  $6909,$03 Write the slot number to *#R$5C3D.
  $690C,$04 Write the position of the slot to *#R$5C05.
  $6910,$01 Return.

c $6911 Tidy Inventory
@ $6911 label=Tidy_Inventory
D $6911 Moves the items in the duffel bag so that there are no gaps between
. them.
E $6911 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6C04 }
. LIST#
  $6911,$05 Start before the first slot.
  $6916,$05 Set bit 0 of *#R$5C21, to show that this is the first call.
N $691B Find the first empty slot, going across each row in turn.
@ $691B label=Tidy_Inventory_Loop
  $691B,$03 Call #R$6977.
  $691E,$07 Jump to #R$694C if all of the slots have been checked.
  $6925,$04 Jump back to #R$691B if this slot is in use.
  $6929,$03 Point #REGiy at the empty slot (using the stack).
N $692C Find an item further on which can be moved into it.
@ $692C label=Tidy_Inventory_Find_Item_Loop
  $692C,$03 Call #R$6977.
  $692F,$07 Jump to #R$693C unless this is the last slot.
  $6936,$04 Jump to #R$694C if the last slot is empty.
  $693A,$02 Jump to #R$6944.
N $693C See whether this slot has an item which can be moved.
@ $693C label=Tidy_Inventory_Check_Item
  $693C,$04 Jump back to #R$692C if this slot is empty.
  $6940,$04 Jump to #R$694C if the item takes up two slots.
N $6944 Fill the gap with this item.
@ $6944 label=Tidy_Inventory_Move_Item
  $6944,$06 Move the item into the empty slot.
  $694A,$02 Jump to #R$6911 to look for another gap.
N $694C Now move the items which take up two slots down to the last empty
. rows.
@ $694C label=Tidy_Inventory_Wide
  $694C,$03 Point #REGhl just after the fourth slot, at #R$5C4F.
  $694F,$02 Set a counter in #REGb for #N$04 slots, plus one.
N $6951 Look for an empty row, starting from the bottom.
@ $6951 label=Tidy_Inventory_Find_Row_Loop
  $6951,$01 Move to the previous slot.
  $6952,$02 Return if all of the rows have been checked.
  $6954,$04 Jump back to #R$6951 if this slot is in use.
  $6958,$03 Point #REGix at the empty slot (using the stack).
N $695B Look above it for an item which takes up both slots of its row.
@ $695B label=Tidy_Inventory_Find_Wide_Loop
  $695B,$01 Move to the previous slot.
  $695C,$02 Return if all of the rows have been checked.
  $695E,$04 Jump back to #R$695B if this slot is empty.
  $6962,$04 Jump back to #R$695B if the item only takes up one slot.
  $6966,$07 Move both halves of the item into the empty row.
  $696D,$08 Empty both of the slots which it came from.
  $6975,$02 Jump to #R$694C to look for another empty row.

c $6977 Find Next Inventory Slot
@ $6977 label=Find_Next_Inventory_Slot
D $6977 Moves to the next inventory slot, going across each row of two slots
. in turn.
R $6977 O:HL Address of the slot
E $6977 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6C39 }
. LIST#
  $6977,$03 Fetch the slot number from *#R$5C36.
  $697A,$07 Jump to #R$6987 if it is in the left column, using bit 0 of
. *#R$5C21.
  $6981,$02 Move to the left of the next row.
  $6983,$02 Show that this slot is in the left column.
  $6985,$02 Jump to #R$698B.
N $6987 The last slot was in the left column.
@ $6987 label=Find_Next_Inventory_Slot_Right
  $6987,$02 Move to the slot on the right.
  $6989,$02 Show that this slot is in the right column.
N $698B Work out the address of the slot.
@ $698B label=Find_Next_Inventory_Slot_Store
  $698B,$03 Write the slot number to *#R$5C36.
  $698E,$05 Point #REGhl at the slot, counting from #R$5C4A.
  $6993,$01 Return if there is no carry to add to the high byte.
  $6994,$01 Add the carry to the high byte.
  $6995,$01 Return.

c $6996 Use Inventory
@ $6996 label=Use_Inventory
D $6996 Shows what is being carried, and waits for the player to choose
. something.
  $6996,$03 Call #R$69B7.
N $6999 Wait for the player to choose something.
@ $6999 label=Use_Inventory_Loop
  $6999,$03 Call #R$6A60.
  $699C,$03 Call #R$6BED.
  $699F,$03 Call #R$6F72.
  $69A2,$06 Jump back to #R$6999 if nothing has been chosen.
  $69A8,$06 Jump back to #R$6999 if the pointer has gone over the edge of the
. window.
  $69AE,$05 Call #R$70F9 to find what the pointer is on, using the areas for
. the duffel bag.
  $69B3,$03 Jump back to #R$6999 if it is not on anything.
  $69B6,$01 Jump to the handler for this part of the duffel bag.

c $69B7 Show Inventory
@ $69B7 label=Show_Inventory
D $69B7 Draws the duffel bag and its contents, and moves the pointer to it.
E $69B7 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$693F }
. LIST#
  $69B7,$05 Set bit 5 of *#R$5C22, to show that the duffel bag is open.
  $69BC,$03 Call #R$6518.
  $69BF,$05 Call #R$6DB7 to clear window #N$06.
  $69C4,$05 Call #R$6FA6 to draw the duffel bag.
  $69C9,$03 Call #R$6F39.
  $69CC,$03 Call #R$689B.
  $69CF,$03 Call #R$6F39.
  $69D2,$05 Call #R$6DF9 to select window #N$05.
  $69D7,$06 Move the pointer to row #N$02 of column #N$01.
  $69DD,$03 Jump to #R$6F44.

c $69E0 Close Inventory
@ $69E0 label=Close_Inventory
D $69E0 Closes the duffel bag and goes back to the scene, or to the hijack if
. that is happening.
E $69E0 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6A00 }
. LIST#
  $69E0,$07 Jump to #R$69ED if the plane is being hijacked.
  $69E7,$03 Call #R$6A04.
  $69EA,$03 Jump to #R$5DC0.
N $69ED The plane is being hijacked, so go back to that.
@ $69ED label=Close_Inventory_Restore_Scene
  $69ED,$03 Call #R$69F3.
  $69F0,$03 Jump to #R$635C.

c $69F3 Restore Scene
@ $69F3 label=Restore_Scene
D $69F3 Moves the pointer back to the scene and draws it again.
  $69F3,$05 Call #R$6DF9 to select window #N$03.
  $69F8,$06 Move the pointer to the middle of the scene.
  $69FE,$06 Call #R$6FA6 to draw the current scene.

c $6A04 Close Inventory Panel
@ $6A04 label=Close_Inventory_Panel
D $6A04 Draws the panel icon and shows that the duffel bag is closed.
  $6A04,$03 Call #R$64DA.
  $6A07,$05 Reset bit 5 of *#R$5C22, to show that the duffel bag is closed.
  $6A0C,$01 Return.

c $6A0D Print Departure Board Headings
@ $6A0D label=Print_Departure_Board_Headings
D $6A0D Prints the headings at the top of the departure board.
  $6A0D,$06 Set the print position to column #N$01 of row #N$03.
  $6A13,$06 Print the text at #R$6A1B, which is French for "flight".
  $6A19,$02 Jump to #R$6A1F, over the text.
T $6A1B,$03 "#STR$6A1B,$00,$03"
B $6A1E,$01 Terminator.
N $6A1F Print the heading for the times.
@ $6A1F label=Print_Departure_Board_Headings_Time
  $6A1F,$06 Set the print position to column #N$05 of row #N$03.
  $6A25,$06 Print the text at #R$6A2D.
  $6A2B,$02 Jump to #R$6A32, over the text.
T $6A2D,$04 "#STR$6A2D,$00,$04"
B $6A31,$01 Terminator.
N $6A32 Print the heading for the destinations.
@ $6A32 label=Print_Departure_Board_Headings_Destination
  $6A32,$06 Set the print position to column #N$0B of row #N$03.
  $6A38,$06 Print the text at #R$6A40.
  $6A3E,$02 Jump to #R$6A4C, over the text.
T $6A40,$0B "#STR$6A40,$00,$0B"
B $6A4B,$01 Terminator.
N $6A4C Print the heading for the gates.
@ $6A4C label=Print_Departure_Board_Headings_Gate
  $6A4C,$06 Set the print position to column #N$17 of row #N$03.
  $6A52,$06 Print the text at #R$6A5A.
  $6A58,$02 Jump to #R$6A5F, over the text.
T $6A5A,$04 "#STR$6A5A,$00,$04"
B $6A5E,$01 Terminator.
N $6A5F The headings are finished.
@ $6A5F label=Print_Departure_Board_Headings_Return
  $6A5F,$01 Return.

c $6A60 Choose Departure Board Page
@ $6A60 label=Choose_Departure_Board_Page
D $6A60 Chooses which flights to show on the departure board, depending on the
. time.
N $6A60 The board changes every twenty seconds, from 11:18 until 11:20.
  $6A60,$03 Fetch the minutes from *#R$73F6.
  $6A63,$03 Return if it is before 11:18.
  $6A66,$04 Jump to #R$6A6E if it is 11:19 or later.
  $6A6A,$02 The first page for 11:18 is number #N$01.
  $6A6C,$02 Jump to #R$6A73.
N $6A6E The board also changes during the minute after this.
@ $6A6E label=Choose_Departure_Board_Page_Second_Minute
  $6A6E,$03 Return if it is 11:20 or later.
  $6A71,$02 The first page for 11:19 is number #N$04.
N $6A73 There are three pages in each minute, which last for twenty seconds.
@ $6A73 label=Choose_Departure_Board_Page_Check_Seconds
  $6A73,$03 Fetch the seconds from *#R$73F7.
  $6A76,$03 Jump to #R$6A7C unless the minute has just started.
  $6A79,$01 Use the first page.
  $6A7A,$02 Jump to #R$6A89.
N $6A7C See whether it is time for the second page.
@ $6A7C label=Choose_Departure_Board_Page_Second_Page
  $6A7C,$04 Jump to #R$6A84 unless twenty seconds have gone by.
  $6A80,$02 Use the second page.
  $6A82,$02 Jump to #R$6A89.
N $6A84 See whether it is time for the third page.
@ $6A84 label=Choose_Departure_Board_Page_Third_Page
  $6A84,$03 Return unless forty seconds have gone by.
  $6A87,$02 Use the third page.
N $6A89 It is time for a new page, so print it if the player is looking at the
. board.
@ $6A89 label=Choose_Departure_Board_Page_Store
  $6A89,$01 Add the first page for this minute.
  $6A8A,$03 Store the page number at *#R$5C35.
  $6A8D,$06 Return if the departure board cannot be seen.

c $6A93 Print Departure Board
@ $6A93 label=Print_Departure_Board
D $6A93 Prints six flights from page number #REGa of the departure board.
R $6A93 A Page number
  $6A93,$02 Stash #REGix on the stack.
  $6A95,$06 Point #REGix at the top of the stack.
  $6A9B,$02 Make room for two variables below it.
  $6A9D,$03 Each page starts one flight after the previous one, and each
. flight has four messages.
  $6AA0,$03 Store the number of the message before the first one.
  $6AA3,$04 Start at row #N$07.
  $6AA7,$02 Set a counter in #REGb for #N$06 flights.
N $6AA9 Print one flight on each row.
@ $6AA9 label=Print_Departure_Board_Loop
  $6AA9,$01 Stash the counter on the stack.
  $6AAA,$08 Set the print position to column #N$01 of this row.
  $6AB2,$09 Call #R$6E16 to print the flight number.
  $6ABB,$08 Set the print position to column #N$05 of this row.
  $6AC3,$09 Call #R$6E16 to print the time.
  $6ACC,$08 Set the print position to column #N$0B of this row.
  $6AD4,$09 Call #R$6E16 to print the destination.
  $6ADD,$08 Set the print position to column #N$18 of this row.
  $6AE5,$09 Call #R$6E16 to print the gate.
  $6AEE,$06 Move down by two rows.
  $6AF4,$01 Restore the counter from the stack.
  $6AF5,$02 Decrease the counter and loop back to #R$6AA9 until it is zero.
  $6AF7,$02 Discard the two variables.
  $6AF9,$02 Restore #REGix from the stack.
  $6AFB,$01 Return.

c $6AFC Wait For Fourth Timer
@ $6AFC label=Wait_For_Fourth_Timer
D $6AFC Sets the fourth timer to #REGhl, then waits for it to finish.
R $6AFC HL Length of time to wait
  $6AFC,$09 Store the length of time at *#R$5C0D, then use it as the countdown
. of the fourth timer.
  $6B05,$03 Call #R$7390.
N $6B08 Keep the pointer and the clock going while waiting.
@ $6B08 label=Wait_For_Fourth_Timer_Loop
  $6B08,$03 Call #R$6F72.
  $6B0B,$03 Call #R$6BED.
  $6B0E,$07 Jump back to #R$6B08 if the fourth timer has not finished.
  $6B15,$01 Return.

c $6B16 Animate Heart Monitor
@ $6B16 label=Animate_Heart_Monitor
D $6B16 Moves the trace on the heart monitor in the hospital.
  $6B16,$05 Set bit 4 of *#R$5C22, to show that the heart monitor is moving.
  $6B1B,$03 The screen of the monitor is in column #N($09), from row #N$05.
  $6B1E,$02 Start with the blank picture before the four traces.
  $6B20,$02 Set a counter in #REGb for #N$24 pictures.
N $6B22 Go through the traces, over and over again.
@ $6B22 label=Animate_Heart_Monitor_Loop
  $6B22,$01 Move to the next picture.
  $6B23,$04 Jump to #R$6B29 unless this is after the last trace.
  $6B27,$02 Go back to the first trace.
N $6B29 Draw the trace, then wait.
@ $6B29 label=Animate_Heart_Monitor_Draw_Sprite
  $6B29,$03 Call #R$6B3C.
  $6B2C,$08 Wait for the length of time at *#R$5C53, keeping the value of
. #REGhl.
  $6B34,$02 Decrease the counter and loop back to #R$6B22 until it is zero.
  $6B36,$05 Reset bit 4 of *#R$5C22, to show that the heart monitor has
. stopped.
  $6B3B,$01 Return.

c $6B3C Draw Sprite
@ $6B3C label=Draw_Sprite
D $6B3C Draws sprite number #REGa at the position in #REGde.
R $6B3C A Sprite number
R $6B3C D Column
R $6B3C E Row
E $6B3C View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6A81 }
. { #INHERITANCE3,$6CAA }
. LIST#
  $6B3C,$04 Stash the registers on the stack.
  $6B40,$04 Each entry is two bytes, so double the sprite number.
  $6B44,$04 Point #REGhl at the entry for this sprite in #R$785F.
  $6B48,$02 Jump to #R$6B4E.

c $6B4A Draw Listed Picture
@ $6B4A label=Draw_Listed_Picture
D $6B4A Draws the picture whose offset is at #REGhl.
R $6B4A D Column
R $6B4A E Row
R $6B4A HL Address of the offset of the picture
E $6B4A View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6A90 }
. { #INHERITANCE3,$6CBF }
. LIST#
  $6B4A,$04 Stash the registers on the stack.
N $6B4E The rest is the same for a sprite and for any other picture.
@ $6B4E label=Draw_Listed_Picture_Draw_Picture
  $6B4E,$07 Swap the column and the row, then store them as the drawing
. position.
  $6B55,$03 Fetch the offset of the picture.
  $6B58,$04 Add the base address for pictures from *#R$5C07.
  $6B5C,$03 Call #R$7007.
  $6B5F,$04 Restore the registers from the stack.
  $6B63,$01 Return.

c $6B64 Restore Previous Scene
@ $6B64 label=Restore_Previous_Scene
D $6B64 Goes back to the scene number, and the two values which go with it,
. which were saved when the scene last changed.
E $6B64 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6AB2 }
. LIST#
  $6B64,$06 Copy the first saved value from *#R$5C41 to *#R$5C3F.
  $6B6A,$06 Copy the saved scene number from *#R$5C2C to *#R$5C2A.
  $6B70,$06 Copy the second saved value from *#R$5C39 to *#R$5C37.
  $6B76,$01 Return.

c $6B77 Start Timed Animation
@ $6B77 label=Start_Timed_Animation
D $6B77 Starts the first timer, then animation number #REGa.
R $6B77 A Animation number
E $6B77 View the equivalent code in;
. #LIST
. { #INHERITANCE3,$6CE9 }
. LIST#
  $6B77,$01 Stash the animation number on the stack.
  $6B78,$06 Set the countdown of the first timer to #N($00C8,$04,$04).
  $6B7E,$03 Call #R$7319.
  $6B81,$01 Restore the animation number from the stack.

c $6B82 Start Animation
@ $6B82 label=Start_Animation
D $6B82 Starts the timed task which draws animation number #REGa from #R$78AF.
R $6B82 A Animation number
E $6B82 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$72B9 }
. { #INHERITANCE3,$6D1E }
. LIST#
  $6B82,$0A Point #REGhl at the record for this animation in #R$78AF, which is
. eight bytes long.
  $6B8C,$03 Store the address of the record at *#R$5C09.
  $6B8F,$04 The position of the animation comes after the three pictures.
  $6B93,$03 Fetch the position.
  $6B96,$04 Store the position at *#R$5C3B.
  $6B9A,$02 Jump to #R$6BA5, over the timed task.
@ $6B9C label=Animation_Task
W $6B9C,$02 Link to the next task.
W $6B9E,$02 Countdown.
W $6BA0,$02 Value used to reset the countdown.
W $6BA2,$02 Handler: #R$6BC0.
B $6BA4,$01 Enabled flag.
N $6BA5 Start the timed task, which draws the pictures.
@ $6BA5 label=Start_Animation_Add_Task
  $6BA5,$06 Clear the link to the next task.
  $6BAB,$09 Set both the countdown and its reset value to #N($000A,$04,$04).
  $6BB4,$05 Enable the task.
  $6BB9,$06 Call #R$72B4 to add the task at #R$6B9C to the list.
  $6BBF,$01 Return.

c $6BC0 Animate Picture
@ $6BC0 label=Animate_Picture
D $6BC0 Called by the timed task at #R$6B9C. Draws a random picture from the
. current animation.
E $6BC0 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7311 }
. { #INHERITANCE3,$6D7C }
. LIST#
  $6BC0,$06 Keep the current drawing position at *#R$5C55, as this can happen
. in the middle of drawing something else.
  $6BC6,$03 Fetch the address of the current animation from *#R$5C09.
  $6BC9,$02 Pick a random number.
  $6BCB,$02,b$01 Keep only bits 0-1, for a number from #N$00 to #N$03.
  $6BCD,$02 Jump to #R$6BD6 to use the first picture if this is zero.
  $6BCF,$02 Move to the second picture.
  $6BD1,$03 Jump to #R$6BD6 if the number was one.
  $6BD4,$02 Move to the third picture for any other number.
N $6BD6 Draw the picture which was chosen.
@ $6BD6 label=Animate_Picture_Draw_Listed_Picture
  $6BD6,$04 Fetch the position of the animation from *#R$5C3B.
  $6BDA,$03 Call #R$6B4A.
  $6BDD,$06 Put back the previous drawing position.
  $6BE3,$01 Return.

c $6BE4 Set Print Position
@ $6BE4 label=Set_Print_Position
D $6BE4 Sets the print position from the column in #REGh and the row in #REGl.
R $6BE4 H Column
R $6BE4 L Row
  $6BE4,$01 Stash #REGaf on the stack.
  $6BE5,$03 Swap the column and the row.
  $6BE8,$03 Store them as the print position at *#R$5C13.
  $6BEB,$01 Restore #REGaf from the stack.
  $6BEC,$01 Return.

c $6BED Show Clock
@ $6BED label=Show_Clock
D $6BED Prints the clock, as long as the player is carrying it.
E $6BED View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7372 }
. { #INHERITANCE3,$6C58 }
. LIST#
  $6BED,$08 Call #R$6D39 to find whether the watch is being carried.
  $6BF5,$01 Return if it is not.
  $6BF6,$03 Call #R$70C9.
  $6BF9,$01 Return.

b $6BFA Hotspot Table
@ $6BFA label=Hotspot_Table
D $6BFA The areas of each scene which react to the pointer. Searched by the
. routine at #R$70F9.
N $6BFA Scene #N$00.
  $6BFA,$01 Number of hotspots: #N$02.
  $6BFB,$04 Left, top, right and bottom.
W $6BFF,$02 Handler: #R$6996.
  $6C01,$04 Left, top, right and bottom.
W $6C05,$02 Handler: #R$5FC0.
N $6C07 Scene #N$01.
  $6C07,$01 Number of hotspots: #N$03.
  $6C08,$04 Left, top, right and bottom.
W $6C0C,$02 Handler: #R$6996.
  $6C0E,$04 Left, top, right and bottom.
W $6C12,$02 Handler: #R$5FC0.
  $6C14,$04 Left, top, right and bottom.
W $6C18,$02 Handler: #R$5FC0.
N $6C1A Scene #N$02.
  $6C1A,$01 Number of hotspots: #N$01.
  $6C1B,$04 Left, top, right and bottom.
W $6C1F,$02 Handler: #R$5FC0.
N $6C21 Scene #N$03.
  $6C21,$01 Number of hotspots: #N$03.
  $6C22,$04 Left, top, right and bottom.
W $6C26,$02 Handler: #R$6996.
  $6C28,$04 Left, top, right and bottom.
W $6C2C,$02 Handler: #R$628E.
  $6C2E,$04 Left, top, right and bottom.
W $6C32,$02 Handler: #R$61CE.
N $6C34 Scene #N$04.
  $6C34,$01 Number of hotspots: #N$03.
  $6C35,$04 Left, top, right and bottom.
W $6C39,$02 Handler: #R$6996.
  $6C3B,$04 Left, top, right and bottom.
W $6C3F,$02 Handler: #R$61C4.
  $6C41,$04 Left, top, right and bottom.
W $6C45,$02 Handler: #R$5FC0.
N $6C47 Scene #N$05.
  $6C47,$01 Number of hotspots: #N$03.
  $6C48,$04 Left, top, right and bottom.
W $6C4C,$02 Handler: #R$6996.
  $6C4E,$04 Left, top, right and bottom.
W $6C52,$02 Handler: #R$5FC0.
  $6C54,$04 Left, top, right and bottom.
W $6C58,$02 Handler: #R$6158.
N $6C5A Scene #N$06.
  $6C5A,$01 Number of hotspots: #N$04.
  $6C5B,$04 Left, top, right and bottom.
W $6C5F,$02 Handler: #R$6996.
  $6C61,$04 Left, top, right and bottom.
W $6C65,$02 Handler: #R$622A.
  $6C67,$04 Left, top, right and bottom.
W $6C6B,$02 Handler: #R$625A.
  $6C6D,$04 Left, top, right and bottom.
W $6C71,$02 Handler: #R$622A.
N $6C73 Scene #N$07.
  $6C73,$01 Number of hotspots: #N$02.
  $6C74,$04 Left, top, right and bottom.
W $6C78,$02 Handler: #R$6397.
  $6C7A,$04 Left, top, right and bottom.
W $6C7E,$02 Handler: #R$639D.
N $6C80 Scene #N$08.
  $6C80,$01 Number of hotspots: #N$01.
  $6C81,$04 Left, top, right and bottom.
W $6C85,$02 Handler: #R$5F7E.
N $6C87 Scene #N$09.
  $6C87,$01 Number of hotspots: #N$02.
  $6C88,$04 Left, top, right and bottom.
W $6C8C,$02 Handler: #R$6767.
  $6C8E,$04 Left, top, right and bottom.
W $6C92,$02 Handler: #R$676C.
N $6C94 Scene #N$0A.
  $6C94,$01 Number of hotspots: #N$01.
  $6C95,$04 Left, top, right and bottom.
W $6C99,$02 Handler: #R$5FC0.
N $6C9B Scene #N$0B.
  $6C9B,$01 Number of hotspots: #N$01.
  $6C9C,$04 Left, top, right and bottom.
W $6CA0,$02 Handler: #R$5FC0.
N $6CA2 Scene #N$0C.
  $6CA2,$01 Number of hotspots: #N$02.
  $6CA3,$04 Left, top, right and bottom.
W $6CA7,$02 Handler: #R$60F6.
  $6CA9,$04 Left, top, right and bottom.
W $6CAD,$02 Handler: #R$69E0.

g $6CAF Drawing Flag
@ $6CAF label=Drawing_Flag
D $6CAF Set to #N$FF while a picture is being drawn, so that another one
. cannot be started.
  $6CAF,$01

g $6CB0 Current Window
@ $6CB0 label=Current_Window
D $6CB0 The number of the current window.
  $6CB0,$01

g $6CB1 Tile Address
@ $6CB1 label=Tile_Address
D $6CB1 The address of the tiles for the picture being drawn.
W $6CB1,$02

g $6CB3 Print Colours
@ $6CB3 label=Print_Colours
D $6CB3 The attribute byte for anything which is printed.
  $6CB3,$01

u $6CB4
  $6CB4,$06

g $6CBA Block Cell
@ $6CBA label=Block_Cell
D $6CBA Used in place of the cells of a picture, to fill a block with one
. colour.
  $6CBA,$01 Colours.
  $6CBB,$01 Tile.

b $6CBC Graphics: Blank Tile
@ $6CBC label=Graphics_Blank_Tile
D $6CBC The tile used to fill a block with one colour.
  $6CBC,$08

b $6CC4 Picture Paper Colours
@ $6CC4 label=Picture_Paper_Colours
D $6CC4 The paper colour for each of the sixteen colour codes used by
. pictures.
  $6CC4,$08
  $6CCC,$08

b $6CD4 Picture Ink Colours
@ $6CD4 label=Picture_Ink_Colours
D $6CD4 The ink colour for each of the sixteen colour codes used by pictures.
  $6CD4,$08
  $6CDC,$08

u $6CE4
  $6CE4,$08

b $6CEC Graphics: Pointer
@ $6CEC label=Graphics_Pointer
D $6CEC The picture of the pointer.
  $6CEC,$01 Colours.
  $6CED,$08 Pixels.

g $6CF5 Pointer Background
@ $6CF5 label=Pointer_Background
D $6CF5 The cell behind the pointer, which is put back when the pointer moves.
  $6CF5,$01 Colours.
  $6CF6,$08 Pixels.

u $6CFE
  $6CFE,$0B,$08

c $6D09 Divide Numbers
@ $6D09 label=Divide_Numbers
D $6D09 Divides #REGhl by #REGde, leaving the quotient in #REGde and the
. remainder in #REGhl.
R $6D09 DE Number to divide by
R $6D09 HL Number to divide
R $6D09 O:DE Quotient
R $6D09 O:HL Remainder
E $6D09 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$73DB }
. { #INHERITANCE3,$7EF7 }
. LIST#
  $6D09,$02 Stash #REGaf and #REGbc on the stack.
  $6D0B,$02 Copy the number which is being divided to #REGa and #REGc.
  $6D0D,$03 Clear the remainder.
  $6D10,$02 Set a counter in #REGb for #N$10 bits.
N $6D12 Move one bit at a time into the remainder, and see whether the divisor
. fits.
@ $6D12 label=Divide_Numbers_Loop
  $6D12,$03 Rotate the next bit out of the number, and the last bit of the
. result into it.
  $6D15,$02 Rotate the bit into the remainder.
  $6D17,$02 Subtract the divisor from the remainder.
  $6D19,$02 Jump to #R$6D1C if it fits.
  $6D1B,$01 Add the divisor back.
N $6D1C Keep this bit of the result, and move on to the next.
@ $6D1C label=Divide_Numbers_Next_Bit
  $6D1C,$01 Flip the carry flag, so that it holds the next bit of the result.
  $6D1D,$02 Decrease the counter and loop back to #R$6D12 until it is zero.
  $6D1F,$03 Rotate the last bit into the result.
  $6D22,$02 Copy the result to #REGde.
  $6D24,$02 Restore #REGbc and #REGaf from the stack.
  $6D26,$01 Return.

c $6D27 Multiply Numbers
@ $6D27 label=Multiply_Numbers
D $6D27 Multiplies #REGd by #REGe, leaving the product in #REGde.
R $6D27 D First number
R $6D27 E Second number
R $6D27 O:DE Product
E $6D27 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$73F9 }
. { #INHERITANCE3,$7F15 }
. LIST#
  $6D27,$02 Stash #REGbc and #REGhl on the stack.
  $6D29,$04 Move the first number to #REGh, and clear #REGd and #REGl.
  $6D2D,$02 Set a counter in #REGb for #N$08 bits.
N $6D2F The bits of the first number move out of the top of #REGhl as the
. result moves in at the bottom.
@ $6D2F label=Multiply_Numbers_Loop
  $6D2F,$01 Double the result, and fetch the next bit of the first number.
  $6D30,$02 Jump to #R$6D33 if the bit is clear.
  $6D32,$01 Add the second number to the result.
N $6D33 Move on to the next bit.
@ $6D33 label=Multiply_Numbers_Next_Bit
  $6D33,$02 Decrease the counter and loop back to #R$6D2F until it is zero.
  $6D35,$01 Move the result to #REGde.
  $6D36,$02 Restore #REGhl and #REGbc from the stack.
  $6D38,$01 Return.

c $6D39 Test Bit
@ $6D39 label=Test_Bit
D $6D39 Tests bit number #REGa of the bitmap at #REGhl. The carry flag holds the
. result.
R $6D39 A Bit number
R $6D39 HL Address of the flags
R $6D39 O:F Carry flag holds the state of the bit
E $6D39 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$740B }
. { #INHERITANCE3,$7F27 }
. LIST#
  $6D39,$02 Stash #REGbc and #REGhl on the stack.
  $6D3B,$03 Call #R$6D41.
  $6D3E,$02 Restore #REGhl and #REGbc from the stack.
  $6D40,$01 Return.

c $6D41 Find Bit
@ $6D41 label=Find_Bit
D $6D41 Finds one bit in an array of flags. The byte is returned rotated, so
. that the bit which was asked for is in the carry flag.
R $6D41 A Bit number
R $6D41 HL Address of the flags
R $6D41 O:C The byte, rotated right until the bit reached the carry flag
R $6D41 O:F Carry flag holds the state of the bit
R $6D41 O:HL Address of the byte which holds the bit
E $6D41 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7413 }
. { #INHERITANCE3,$7F2F }
. LIST#
  $6D41,$09 Divide the bit number by eight to find which byte it is in.
  $6D4A,$01 Point #REGhl at the byte.
  $6D4B,$01 Fetch the byte.
  $6D4C,$02,b$01 Keep only bits 0-2, which give the position within the byte.
  $6D4E,$02 Set a counter in #REGb to one more than this.
N $6D50 Rotate the bit into the carry flag.
@ $6D50 label=Find_Bit_Loop
  $6D50,$02 Rotate the byte right by one bit.
  $6D52,$02 Decrease the counter and loop back to #R$6D50 until it is zero.
  $6D54,$01 Return.

c $6D55 Set Bit
@ $6D55 label=Set_Bit
D $6D55 Sets bit number #REGa of the bitmap at #REGhl.
R $6D55 A Bit number
R $6D55 HL Address of the flags
E $6D55 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7427 }
. { #INHERITANCE3,$7F43 }
. LIST#
  $6D55,$02 Stash #REGbc and #REGhl on the stack.
  $6D57,$03 Call #R$6D41.
  $6D5A,$02 Set the bit, which is now at the top of the byte.
N $6D5C Rotate the byte back to how it was.
@ $6D5C label=Set_Bit_Store
  $6D5C,$01 Use the position of the bit as a counter.
N $6D5D Other routines which have changed a bit also use this loop.
@ $6D5D label=Set_Bit_Loop
  $6D5D,$02 Rotate the byte left by one bit.
  $6D5F,$02 Decrease the counter and loop back to #R$6D5D until it is zero.
  $6D61,$01 Store the byte.
  $6D62,$02 Restore #REGhl and #REGbc from the stack.
  $6D64,$01 Return.

c $6D65 Reset Bit
@ $6D65 label=Reset_Bit
D $6D65 Resets bit number #REGa of the bitmap at #REGhl.
R $6D65 A Bit number
R $6D65 HL Address of the flags
E $6D65 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7437 }
. { #INHERITANCE3,$7F53 }
. LIST#
  $6D65,$02 Stash #REGbc and #REGhl on the stack.
  $6D67,$03 Call #R$6D41.
N $6D6A This is also how a bit which was set gets flipped.
@ $6D6A label=Reset_Bit_Clear
  $6D6A,$02 Reset the bit, which is now at the top of the byte.
  $6D6C,$02 Jump to #R$6D5C.

c $6D6E Toggle Bit
@ $6D6E label=Toggle_Bit
D $6D6E Toggles bit number #REGa of the bitmap at #REGhl.
R $6D6E A Bit number
R $6D6E HL Address of the flags
E $6D6E View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7440 }
. { #INHERITANCE3,$7F5C }
. LIST#
  $6D6E,$02 Stash #REGbc and #REGhl on the stack.
  $6D70,$03 Call #R$6D41.
  $6D73,$02 Jump to #R$6D6A if the bit is set.
  $6D75,$02 Set the bit, which is now at the top of the byte.
  $6D77,$02 Jump to #R$6D5C.

c $6D79 Short Delay
@ $6D79 label=Short_Delay
D $6D79 Pauses for a length of time set by #REGhl.
R $6D79 HL Length of the delay
E $6D79 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$744B }
. { #INHERITANCE3,$7F77 }
. LIST#
  $6D79,$01 Stash #REGaf on the stack.
N $6D7A Count down to zero.
@ $6D7A label=Short_Delay_Loop
  $6D7A,$08 Waste some time, without changing anything.
  $6D82,$01 Decrease the length of the delay by one.
  $6D83,$04 Loop back to #R$6D7A until it is zero.
  $6D87,$01 Restore #REGaf from the stack.
  $6D88,$01 Return.

c $6D89 Print String
@ $6D89 label=Print_String
D $6D89 Prints the zero-terminated string at #REGhl.
R $6D89 HL Address of the string
E $6D89 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$745B }
. { #INHERITANCE3,$7F87 }
. LIST#
  $6D89,$02 Fetch the next character, and move the string pointer on.
  $6D8B,$02 Return if this is the terminator.
  $6D8D,$04 Jump to #R$6D99 unless this is a carriage return.
  $6D91,$06 Move the print position back to the left-hand edge of the window.
  $6D97,$02 Jump to #R$6D89.
N $6D99 This is not a carriage return, so see whether it is a line feed.
@ $6D99 label=Print_String_Check_Next_Row
  $6D99,$04 Jump to #R$6DA6 unless this is a line feed.
  $6D9D,$07 Move the print position down by one row.
  $6DA4,$02 Jump to #R$6D89.
N $6DA6 This is not a control code, so print it.
@ $6DA6 label=Print_String_Character
  $6DA6,$03 Call #R$6E93.
  $6DA9,$02 Jump to #R$6D89.

c $6DAB Print Newline
@ $6DAB label=Print_Newline
D $6DAB Moves the print position to the left edge of the window, one row down.
E $6DAB View the equivalent code in;
. #LIST
. { #INHERITANCE1,$747D }
. { #INHERITANCE3,$7FA9 }
. LIST#
  $6DAB,$01 Stash #REGhl on the stack.
  $6DAC,$03 Fetch the left-hand edge of the window.
  $6DAF,$04 Use it as the column of the print position.
  $6DB3,$02 Move the print position down by one row.
  $6DB5,$01 Restore #REGhl from the stack.
  $6DB6,$01 Return.

c $6DB7 Clear Window
@ $6DB7 label=Clear_Window
D $6DB7 Clears the colours of window number #REGa.
R $6DB7 A Window number
E $6DB7 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7489 }
. { #INHERITANCE3,$7FB5 }
. LIST#
  $6DB7,$03 Call #R$6DED.
  $6DBA,$04 Fetch the position of the top left corner.
  $6DBE,$04 Subtract the top row from the bottom one, to find the height of
. the window. Keep this in #REGc.
  $6DC2,$03 Subtract the left-hand column from the right-hand one, to find the
. width of the window. Keep this in #REGb.
  $6DC5,$02 The windows start two columns in from the edge of the screen.
  $6DC7,$03 Call #R$708A.
  $6DCA,$03 Point #REGhl at the attribute address (using the stack).
N $6DCD Only the attributes are cleared, so anything in the window is hidden
. by printing black on black.
@ $6DCD label=Clear_Window_Row_Loop
  $6DCD,$01 Keep the width of the window in #REGa.
  $6DCE,$01 Stash the attribute address on the stack.
N $6DCF Clear one row of cells.
@ $6DCF label=Clear_Window_Column_Loop
  $6DCF,$03 Clear this cell, and move to the next one.
  $6DD2,$02 Decrease the width counter and loop back to #R$6DCF until it is
. zero.
  $6DD4,$01 Reset the width counter.
  $6DD5,$01 Restore the attribute address from the stack.
  $6DD6,$04 Move down by one row.
  $6DDA,$03 Decrease the height counter and loop back to #R$6DCD until it is
. zero.
  $6DDD,$01 Return.

c $6DDE Define Window
@ $6DDE label=Define_Window
D $6DDE Writes new edges for window number #REGa. No code has been found which
. calls this.
R $6DDE A Window number
R $6DDE DE Bottom edge in E and right edge in D
R $6DDE HL Top edge in L and left edge in H
E $6DDE View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74B0 }
. { #INHERITANCE3,$7FDE }
. LIST#
  $6DDE,$02 Stash both of the corners on the stack.
  $6DE0,$03 Call #R$6DED.
  $6DE3,$01 Restore the first corner from the stack.
  $6DE4,$04 Store the first corner.
  $6DE8,$01 Restore the second corner from the stack.
  $6DE9,$03 Store the second corner.
  $6DEC,$01 Return.

c $6DED Find Window
@ $6DED label=Find_Window
D $6DED Points #REGhl at the edges of window number #REGa.
R $6DED A Window number
R $6DED O:HL Address of the entry for the window
E $6DED View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74BF }
. { #INHERITANCE3,$7FED }
. LIST#
  $6DED,$02 Set a counter in #REGb to one more than the window number.
  $6DEF,$03 Point #REGhl one entry before the start of the table.
  $6DF2,$03 Each entry is four bytes long.
N $6DF5 Step through the table until the counter runs out.
@ $6DF5 label=Find_Window_Loop
  $6DF5,$01 Move to the next entry.
  $6DF6,$02 Decrease the counter and loop back to #R$6DF5 until it is zero.
  $6DF8,$01 Return.

c $6DF9 Select Window
@ $6DF9 label=Select_Window
D $6DF9 Makes window number #REGa the current window.
R $6DF9 A Window number
R $6DF9 O:A Number of the window which was selected before
E $6DF9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74CB }
. { #INHERITANCE3,$7FF9 }
. LIST#
  $6DF9,$01 Stash the window number on the stack.
  $6DFA,$03 Point #REGhl at #R$5C59.
  $6DFD,$01 Set the zero flag if this is the first window.
N $6DFE Step through the table until the window number runs out.
@ $6DFE label=Select_Window_Loop
  $6DFE,$02 Jump to #R$6E07 if this is the right entry.
  $6E00,$04 Move to the next entry.
  $6E04,$01 Take one from the window number.
  $6E05,$02 Jump to #R$6DFE.
N $6E07 Make this the current window.
@ $6E07 label=Select_Window_Copy
  $6E07,$08 Copy the edges of the window to *#R$5C17.
  $6E0F,$01 Restore the window number from the stack.
  $6E10,$05 Swap the new window number with the previous one at *#R$6CB0,
. which is returned in #REGa.
  $6E15,$01 Return.

c $6E16 Print Message
@ $6E16 label=Print_Message
D $6E16 Prints message number #REGa, counting from one.
R $6E16 A Message number
E $6E16 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74E8 }
. { #INHERITANCE3,$8016 }
. LIST#
  $6E16,$03 Point #REGhl at the first message, at #R$7947.
  $6E19,$03 Jump to #R$6E25 if this is the one which is wanted.
  $6E1C,$01 Set a counter in #REGb to the number of messages to skip.
  $6E1D,$02 Every message ends with this byte.
N $6E1F Find the end of this message.
@ $6E1F label=Print_Message_Loop
  $6E1F,$02 Compare the next byte with the terminator, and move on.
  $6E21,$02 Jump back to #R$6E1F if it does not match.
  $6E23,$02 Decrease the counter and loop back to #R$6E1F until it is zero.

c $6E25 Print Message Characters
@ $6E25 label=Print_Message_Characters
D $6E25 Prints the characters of a message, and acts on its control codes,
. until the terminator is reached.
R $6E25 HL Address of the message
E $6E25 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74F7 }
. { #INHERITANCE3,$8025 }
. LIST#
  $6E25,$02 Fetch the next character, and move the message pointer on.
  $6E27,$03 Return if this is the terminator.
  $6E2A,$04 Jump to #R$6E46 if this is a newline.
  $6E2E,$04 Jump to #R$6E4B if this sets the colour.
  $6E32,$04 Jump to #R$6E82 if this sets the print position.
  $6E36,$04 Jump to #R$6E3E if this is any other control code.
  $6E3A,$04 Jump to #R$6E41 if this is a character which can be printed.
N $6E3E Ignore this control code, along with the byte after it.
@ $6E3E label=Print_Message_Characters_Skip_Code
  $6E3E,$01 Skip the byte after the control code.
  $6E3F,$02 Jump to #R$6E25.
N $6E41 This is an ordinary character.
@ $6E41 label=Print_Message_Characters_Print
  $6E41,$03 Call #R$6E93.
  $6E44,$02 Jump to #R$6E25.
N $6E46 Start a new line.
@ $6E46 label=Print_Message_Characters_Newline
  $6E46,$03 Call #R$6DAB.
  $6E49,$02 Jump to #R$6E25.
N $6E4B Set the colour. Values from #N$40 to #N$47 set the ink, and values
. from #N$50 to #N$57 set the paper.
@ $6E4B label=Print_Message_Characters_Colour
  $6E4B,$01 Fetch the colour.
  $6E4C,$04 Jump to #R$6E5C if it is less than #N$40.
  $6E50,$04 Jump to #R$6E5F if it is an ink colour.
  $6E54,$04 Jump to #R$6E5C if it is less than #N$50.
  $6E58,$04 Jump to #R$6E5F if it is a paper colour.
N $6E5C This is neither an ink nor a paper colour.
@ $6E5C label=Print_Message_Characters_Skip_Colour
  $6E5C,$01 Ignore the colour.
  $6E5D,$02 Jump to #R$6E25.
N $6E5F Change the ink or the paper, and leave the other as it is.
@ $6E5F label=Print_Message_Characters_Set_Colour
  $6E5F,$02,b$01 Keep only bits 0-2.
  $6E61,$03 Modify the instruction at #R$6E79 to use this colour number.
  $6E64,$03 Fetch the current colours from *#R$6CB3.
  $6E67,$04 Jump to #R$6E73 if this is a paper colour.
  $6E6B,$04 Point #REGix at the ink colours at #R$6CD4.
  $6E6F,$02,b$01 Keep only the paper bits.
  $6E71,$02 Jump to #R$6E79.
N $6E73 This is a paper colour, so it is the ink which has to be kept.
@ $6E73 label=Print_Message_Characters_Set_Paper
  $6E73,$04 Point #REGix at the paper colours at #R$6CC4.
  $6E77,$02,b$01 Keep only the ink bits.
N $6E79 The offset in this instruction is the colour number from earlier.
@ $6E79 label=Print_Message_Characters_Store_Colour
  $6E79,$03 Add the new colour.
  $6E7C,$03 Write the new colours to *#R$6CB3.
  $6E7F,$01 Move the message pointer on.
  $6E80,$02 Jump to #R$6E25.
N $6E82 Set the print position. The row and column have #N$40 and #N$41 added.
@ $6E82 label=Print_Message_Characters_Position
  $6E82,$04 Fetch the row and column, and move the message pointer on.
  $6E86,$07 Subtract #N$4041 from them, using #REGhl.
  $6E8D,$03 Write the new print position to *#R$5C13.
  $6E90,$01 Restore the message pointer.
  $6E91,$02 Jump to #R$6E25.

c $6E93 Print Character
@ $6E93 label=Print_Character
D $6E93 Prints the character in #REGa and moves the print position on.
R $6E93 A Character to print
E $6E93 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7565 }
. { #INHERITANCE3,$8093 }
. LIST#
  $6E93,$01 Stash the string pointer on the stack.
  $6E94,$07 Move the print position on by one column.
  $6E9B,$01 The windows start two columns in from the edge of the screen.
  $6E9C,$04 Call #R$708A.
  $6EA0,$0A Point #REGhl at the character in the ROM font. Each one is eight
. bytes long.
  $6EAA,$02 Set a counter in #REGb for #N$08 pixel rows.
N $6EAC Draw the character.
@ $6EAC label=Print_Character_Loop
  $6EAC,$02 Copy one row of the character to the screen buffer.
  $6EAE,$02 Move to the next row of both.
  $6EB0,$02 Decrease the counter and loop back to #R$6EAC until it is zero.
  $6EB2,$06 Set the colours of the cell.
  $6EB8,$01 Restore the string pointer from the stack.
  $6EB9,$01 Return.

c $6EBA Read Movement Keys
@ $6EBA label=Read_Movement_Keys
D $6EBA Reads the cursor keys (5, 6, 7 and 8) into #REGde, and limits the
. pointer to the current window.
R $6EBA O:D Number of columns to move, which is negative for left
R $6EBA O:E Number of rows to move, which is negative for up
E $6EBA View the equivalent code in;
. #LIST
. { #INHERITANCE1,$758C }
. { #INHERITANCE3,$80BA }
. LIST#
  $6EBA,$03 Start with no movement.
N $6EBD Read the cursor keys, which are 5 for left, 8 for right, 7 for up and
. 6 for down.
  $6EBD,$04 Read from the keyboard.
  $6EC1,$04 Jump to #R$6EC8 unless 5 is being pressed.
  $6EC5,$01 Move left by one column.
  $6EC6,$02 Jump to #R$6ED1.
N $6EC8 5 is not being pressed, so check for moving right.
@ $6EC8 label=Read_Movement_Keys_Check_Right
  $6EC8,$04 Read from the keyboard.
  $6ECC,$04 Jump to #R$6ED1 unless 8 is being pressed.
  $6ED0,$01 Move right by one column.
N $6ED1 Check for moving up.
@ $6ED1 label=Read_Movement_Keys_Check_Up
  $6ED1,$04 Read from the keyboard.
  $6ED5,$04 Jump to #R$6EDC unless 7 is being pressed.
  $6ED9,$01 Move up by one row.
  $6EDA,$02 Jump to #R$6EE5.
N $6EDC 7 is not being pressed, so check for moving down.
@ $6EDC label=Read_Movement_Keys_Check_Down
  $6EDC,$04 Read from the keyboard.
  $6EE0,$04 Jump to #R$6EE5 unless 6 is being pressed.
  $6EE4,$01 Move down by one row.
N $6EE5 Do not let the pointer leave the window.
@ $6EE5 label=Read_Movement_Keys_Check_Window
  $6EE5,$07 Fetch the edges of the window.
  $6EEC,$04 Find the new row of the pointer.
  $6EF0,$04 Jump to #R$6EF7 if it is above the top of the window.
  $6EF4,$03 Jump to #R$6EF9 if it is still inside the window.
N $6EF7 The pointer cannot go over the top or the bottom of the window.
@ $6EF7 label=Read_Movement_Keys_Stop_Row
  $6EF7,$02 Do not move up or down.
N $6EF9 Going over either side of the window is how the player moves to
. another scene.
@ $6EF9 label=Read_Movement_Keys_Check_Column
  $6EF9,$04 Find the new column of the pointer.
  $6EFD,$04 Jump to #R$6F05 if it is not past the left-hand edge of the
. window.
  $6F01,$02 Show that the pointer has gone over the left-hand edge.
  $6F03,$02 Jump to #R$6F09.
N $6F05 The left-hand edge is clear, so check the right-hand one.
@ $6F05 label=Read_Movement_Keys_Check_Right_Edge
  $6F05,$02 Return if it is still inside the window.
  $6F07,$02 Show that the pointer has gone over the right-hand edge.
N $6F09 The pointer has gone over one side, so leave it where it is.
@ $6F09 label=Read_Movement_Keys_Store_Edge
  $6F09,$03 Store the edge at *#R$5C15.
  $6F0C,$02 Do not move left or right.
  $6F0E,$01 Return.

c $6F0F Read Select Key
@ $6F0F label=Read_Select_Key
D $6F0F Reads the "0" key.
R $6F0F O:A Not zero if the key has just been pressed
E $6F0F View the equivalent code in;
. #LIST
. { #INHERITANCE1,$75E1 }
. { #INHERITANCE3,$810F }
. LIST#
  $6F0F,$04 Read from the keyboard.
  $6F13,$02 Test the key for 0.
  $6F15,$03 Return with #REGa holding zero if it is not being pressed.
N $6F18 Wait for the key to be released.
@ $6F18 label=Read_Select_Key_Loop
  $6F18,$04 Read from the keyboard.
  $6F1C,$04 Jump back to #R$6F18 if 0 is still being pressed.
  $6F20,$03 Return with #REGa holding #N$FF.

c $6F23 Move Pointer
@ $6F23 label=Move_Pointer
D $6F23 Moves the pointer by the column and row offsets in #REGde.
R $6F23 D Number of columns to move
R $6F23 E Number of rows to move
E $6F23 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$75FD }
. { #INHERITANCE3,$812B }
. LIST#
  $6F23,$03 Return if there is no movement.
  $6F26,$01 Stash the movement on the stack.
  $6F27,$03 Call #R$6F39.
  $6F2A,$01 Restore the movement from the stack.
  $6F2B,$03 Fetch the position of the pointer.
  $6F2E,$03 Add the movement to the column.
  $6F31,$03 Add the movement to the row.
  $6F34,$03 Store the new position.
  $6F37,$02 Jump to #R$6F44.

c $6F39 Remove Pointer
@ $6F39 label=Remove_Pointer
D $6F39 Swaps the pointer for the background which was behind it.
E $6F39 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7613 }
. { #INHERITANCE3,$8141 }
. LIST#
  $6F39,$05 Fetch the position of the pointer, with the row in #REGd and the
. column in #REGe.
  $6F3E,$04 Point #REGix at whatever was saved from behind the pointer.
  $6F42,$02 Jump to #R$6F4D.

c $6F44 Draw Pointer
@ $6F44 label=Draw_Pointer
D $6F44 Draws the pointer, keeping a copy of the background behind it.
E $6F44 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$761E }
. { #INHERITANCE3,$814C }
. LIST#
  $6F44,$05 Fetch the position of the pointer, with the row in #REGd and the
. column in #REGe.
  $6F49,$04 Point #REGix at the picture of the pointer.
N $6F4D Draw one cell, saving whatever it replaces. When the pointer is being
. removed, what is saved is not used.
@ $6F4D label=Draw_Pointer_Calculate_Screen_Address
  $6F4D,$02 The windows start two columns in from the edge of the screen.
  $6F4F,$03 Call #R$708A.
  $6F52,$06 Save the colours which are on the screen.
  $6F58,$06 Set the new colours.
  $6F5E,$02 Move on to the pixels.
  $6F60,$01 Stash #REGbc on the stack.
  $6F61,$02 Set a counter in #REGb for #N$08 pixel rows.
N $6F63 Draw the pointer, saving what is underneath so that it can be put back.
@ $6F63 label=Draw_Pointer_Loop
  $6F63,$04 Save one row from the screen buffer.
  $6F67,$04 Draw the new row.
  $6F6B,$03 Move to the next row of both.
  $6F6E,$02 Decrease the counter and loop back to #R$6F63 until it is zero.
  $6F70,$01 Restore #REGbc from the stack.
  $6F71,$01 Return.

c $6F72 Handle Inputs
@ $6F72 label=Handle_Inputs
D $6F72 Runs the timed tasks, then reads the keys and moves the pointer.
R $6F72 O:F Zero flag set if nothing has been chosen
E $6F72 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$764D }
. { #INHERITANCE3,$817B }
. LIST#
  $6F72,$03 Call #R$7235.
  $6F75,$08 Wait for a moment, keeping the value of #REGhl.
  $6F7D,$04 Clear the edge which the pointer went over.
  $6F81,$03 Call #R$6EBA.
N $6F84 The pointer only moves on every other call.
  $6F84,$03 Fetch the toggle from #R$6FA5.
  $6F87,$02,b$01 Flip it.
  $6F89,$03 Store it again.
  $6F8C,$03 Call #R$6F23 if it is now set.
  $6F8F,$06 Jump to #R$6F9F if the pointer has gone over the edge of the
. window.
  $6F95,$03 Call #R$6F0F.
  $6F98,$03 Jump to #R$6F9F if 0 was pressed.
  $6F9B,$03 Write #N$00 to *#R$5C27, to show that nothing has been chosen.
  $6F9E,$01 Return.
N $6F9F The player has chosen something, or has gone over the edge of the
. window.
@ $6F9F label=Handle_Inputs_Chosen
  $6F9F,$05 Write #N$FF to *#R$5C27, to show that something has been chosen.
  $6FA4,$01 Return.

g $6FA5 Pointer Movement State
@ $6FA5 label=Pointer_Movement_State
D $6FA5 Flipped each time that the inputs are handled, so that the pointer
. only moves every other time.
  $6FA5,$01,$08

c $6FA6 Draw Scene
@ $6FA6 label=Draw_Scene
D $6FA6 Draws scene number #REGa from the table at #R$7420.
R $6FA6 A Scene number
E $6FA6 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7680 }
. { #INHERITANCE3,$81AE }
. LIST#
  $6FA6,$01 Add one to the scene number, so that it can be used as a counter.
  $6FA7,$03 Point #REGhl at #R$7420.
  $6FAA,$02 Clear the high byte of #REGde.
N $6FAC Find the entry for this scene.
@ $6FAC label=Draw_Scene_Find_Loop
  $6FAC,$01 Fetch the number of pictures in this entry.
  $6FAD,$03 Jump to #R$6FB8 if this is the right entry.
  $6FB0,$06 Each picture has four bytes, so skip four times as many.
  $6FB6,$02 Jump to #R$6FAC.
N $6FB8 The entry for this scene has been found, so draw its pictures.
@ $6FB8 label=Draw_Scene_Found
  $6FB8,$01 Stash the address of the entry on the stack.
  $6FB9,$03 Call #R$6F39.
  $6FBC,$01 Restore the address of the entry from the stack.
  $6FBD,$01 Set a counter in #REGb for the number of pictures.
N $6FBE Draw each picture in the scene.
@ $6FBE label=Draw_Scene_Component_Loop
  $6FBE,$01 Stash the counter on the stack.
  $6FBF,$04 Fetch the position of the picture.
  $6FC3,$04 Store it as the drawing position.
  $6FC7,$04 Fetch the two bytes of the offset.
  $6FCB,$04 Jump to #R$6FF5 if this is a real picture.
N $6FCF If the first byte is less than #N($10), this is a block of one colour,
. and the second byte holds its size.
  $6FCF,$03 Use the first byte as the colours of the block.
  $6FD2,$01 Keep a copy of the size.
  $6FD3,$07 Bits 3-7 hold the height.
  $6FDA,$01 Fetch the size again.
  $6FDB,$02,b$01 Keep only bits 0-2.
  $6FDD,$04 Add one and double it, to find the width.
  $6FE1,$01 Stash the scene pointer on the stack.
  $6FE2,$06 Change the instructions at #R$7034 so that the same cell is used
. every time.
  $6FE8,$06 Point the routine at the blank tile at #R$6CBC.
  $6FEE,$02 The colours come just before the tile.
  $6FF0,$03 Call #R$7027.
  $6FF3,$02 Jump to #R$7000.
N $6FF5 This is an ordinary picture, with its size stored at the start.
@ $6FF5 label=Draw_Scene_Picture
  $6FF5,$01 Put the offset together.
  $6FF6,$01 Stash the scene pointer on the stack.
  $6FF7,$06 Add the base address for pictures.
  $6FFD,$03 Call #R$7007.
N $7000 Move on to the next picture.
@ $7000 label=Draw_Scene_Next_Component
  $7000,$02 Restore the scene pointer and the counter from the stack.
  $7002,$02 Decrease the counter and loop back to #R$6FBE until it is zero.
  $7004,$03 Jump to #R$6F44.

c $7007 Draw Picture
@ $7007 label=Draw_Picture
D $7007 Draws the picture at #REGhl. Each picture has its width, its height,
. two bytes for each cell and then its tiles. The first byte of a cell holds its
. ink code in bits 4-7 and its paper code in bits 0-3, which are positions in
. the tables at #R$6CD4 and #R$6CC4. The second byte is its tile number.
R $7007 HL Address of the picture
E $7007 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$76E1 }
. { #INHERITANCE3,$820F }
. LIST#
N $7007 Only one picture can be drawn at a time, as the timed tasks also draw
. pictures.
  $7007,$05 Return if a picture is already being drawn.
  $700C,$04 Write #N$FF to *#R$6CAF, to show that one is being drawn now.
  $7010,$02 Fetch the width of the picture.
  $7012,$03 Fetch the height of the picture.
  $7015,$01 Move on to the cells.
  $7016,$05 Each cell has two bytes, so multiply the width by twice the
. height.
  $701B,$01 Stash the address of the cells on the stack.
  $701C,$04 The tiles come straight after the cells. Store their address at
. *#R$6CB1.
  $7020,$06 Set the instructions at #R$7034 to move on by one cell each time.
  $7026,$01 Restore the address of the cells from the stack.

c $7027 Draw Picture Rows
@ $7027 label=Draw_Picture_Rows
D $7027 Draws each row of cells in a picture.
R $7027 B Width
R $7027 C Height
R $7027 HL Address of the cells
E $7027 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7701 }
. { #INHERITANCE3,$822F }
. LIST#
  $7027,$04 Fetch the position from *#R$5C57.
  $702B,$02 Add two columns for the left margin.
  $702D,$03 Call #R$708A.
  $7030,$01 Stash the width and the row counter on the stack.
N $7031 Draw one row of cells.
@ $7031 label=Draw_Picture_Rows_Cell_Loop
  $7031,$03 Call #R$704A.
  $7034,$02 Move the cell pointer on by two bytes.
  $7036,$02 Decrease the width counter and loop back to #R$7031 until it is
. zero.
  $7038,$01 Restore the width and the row counter from the stack.
  $7039,$03 Decrease the row counter and jump to #R$7045 if it is zero.
  $703C,$07 Move the position down by one row.
  $7043,$02 Jump to #R$7027.
N $7045 The whole picture has been drawn.
@ $7045 label=Draw_Picture_Rows_Finish
  $7045,$04 Write #N$00 to *#R$6CAF.
  $7049,$01 Return.

c $704A Draw Picture Cell
@ $704A label=Draw_Picture_Cell
D $704A Draws one character cell of a picture, with its colours.
R $704A DE Address in the screen buffer
R $704A HL Address of the cell
R $704A IY Address in the attribute buffer
R $704A O:DE Address of the next cell in the screen buffer
R $704A O:IY Address of the next cell in the attribute buffer
E $704A View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7724 }
. { #INHERITANCE3,$8252 }
. LIST#
  $704A,$03 Stash the registers on the stack.
  $704D,$01 Clear #REGa, ready to take each half of the byte.
  $704E,$05 Fetch the ink code, and change the instruction at #R$7074 to look
. it up.
  $7053,$05 Fetch the paper code, and change the instruction at #R$707C to
. look it up.
  $7058,$02 Put the byte back as it was.
  $705A,$01 Move on to the tile number.
  $705B,$03 Fetch the tile number.
  $705E,$03 Each tile is eight bytes long.
  $7061,$05 Add the address of the tiles.
  $7066,$02 Restore the screen address from the stack, and keep a copy there.
  $7068,$02 Set a counter in #REGb for #N$08 pixel rows.
N $706A Draw the tile.
@ $706A label=Draw_Picture_Cell_Loop
  $706A,$02 Copy one row of the tile to the screen buffer.
  $706C,$02 Move to the next row of both.
  $706E,$02 Decrease the counter and loop back to #R$706A until it is zero.
  $7070,$07 Fetch the ink colour from #R$6CD4.
  $7077,$01 Keep the ink colour in #REGc.
  $7078,$07 Fetch the paper colour from #R$6CC4.
  $707F,$01 Combine them.
  $7080,$03 Write the colours to the attribute buffer.
  $7083,$02 Move to the next cell in the attribute buffer.
  $7085,$02 Restore the screen address from the stack, and move to the next
. cell.
  $7087,$02 Restore #REGhl and #REGbc from the stack.
  $7089,$01 Return.

c $708A Calculate Screen Address
@ $708A label=Calculate_Screen_Address
D $708A Converts the row in #REGd and the column in #REGe into a screen buffer
. address in #REGde and an attribute buffer address in #REGiy.
R $708A D Row
R $708A E Column
R $708A O:DE Address in the screen buffer
R $708A O:IY Address in the attribute buffer
E $708A View the equivalent code in;
. #LIST
. { #INHERITANCE1,$776A }
. { #INHERITANCE3,$8298 }
. LIST#
  $708A,$02 Stash #REGaf and #REGhl on the stack.
N $708C Find the attribute address first. Each row is #N$20 cells.
  $708C,$08 Multiply the row by thirty-two.
  $7094,$01 Stash the position on the stack.
  $7095,$03 Add the column and the start of the attribute buffer.
  $7098,$03 Point #REGiy at the attribute address (using the stack).
  $709B,$02 Restore the position and #REGhl from the stack.
N $709D Now find which third of the screen the row is in.
  $709D,$01 Fetch the row.
  $709E,$02 Start with the top third.
  $70A0,$04 Jump to #R$70AE if the row is in this third.
  $70A4,$02 Move to the middle third.
  $70A6,$04 Jump to #R$70AE if the row is in this third.
  $70AA,$02 Move to the bottom third.
  $70AC,$02 Subtract another #N$08 rows.
N $70AE The third of the screen is known, so work out the low byte.
@ $70AE label=Calculate_Screen_Address_Low
  $70AE,$02 Put back the last #N$08 rows, to leave the row within this third.
  $70B0,$03 Move it up to bits 5-7.
  $70B3,$01 Add the column.
  $70B4,$01 Store the low byte of the screen address.
  $70B5,$01 Restore #REGaf from the stack.
  $70B6,$01 Return.

g $70B7 Leading Zero Flag
@ $70B7 label=Leading_Zero_Flag
D $70B7 Not zero once any digit of a number has been printed, so that zeroes
. are no longer skipped.
  $70B7,$01

g $70B8 Money Digits
@ $70B8 label=Money_Digits
D $70B8 The four digits of the money, as characters.
  $70B8,$04

g $70BC Money Text
@ $70BC label=Money_Text
D $70BC The text for the amount of money, with its position and colours.
  $70BC,$07 Control codes.
  $70C3,$04 Digits.
  $70C7,$01 Dollar sign.
  $70C8,$01 Terminator.

c $70C9 Print Clock
@ $70C9 label=Print_Clock
D $70C9 Prints the time held at #R$73F5.
E $70C9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$77A9 }
. { #INHERITANCE3,$8425 }
. LIST#
  $70C9,$03 Point #REGde at the first digit of the text at #R$70F0.
  $70CC,$03 Point #REGhl at the hours, at #R$73F5.
  $70CF,$02 The digits in the font start at this character.
  $70D1,$02 Set a counter in #REGb for the hours, the minutes and the seconds.
N $70D3 Put the digits into the text, two at a time.
@ $70D3 label=Print_Clock_Loop
  $70D3,$01 Disable interrupts, as the byte is changed while its digits are
. being read.
  $70D4,$02 Move the first digit into #REGa, as a character.
  $70D6,$01 Store the character.
  $70D7,$01 Move on to the next space.
  $70D8,$02 Move the second digit into #REGa, as a character.
  $70DA,$01 Store the character.
  $70DB,$02 Put the byte back as it was.
  $70DD,$02 Skip the colon in the text.
  $70DF,$01 Move on to the next byte of the clock.
  $70E0,$02 Decrease the counter and loop back to #R$70D3 until it is zero.
  $70E2,$06 Call #R$6E25 to print the text at #R$70E9.
  $70E8,$01 Return.

g $70E9 Clock Text
@ $70E9 label=Clock_Text
D $70E9 The text for the clock, with its position and colours.
  $70E9,$07 Control codes.
  $70F0,$08 The time.
  $70F8,$01 Terminator.

c $70F9 Find Hotspot
@ $70F9 label=Find_Hotspot
D $70F9 Searches the hotspots for scene number #REGa in the table at #R$6BFA. If
. the pointer is inside one, #REGhl returns its handler.
R $70F9 A Number of the list of areas to check
R $70F9 O:A Number of the area which the pointer is on, counting from one, or zero if there is none
R $70F9 O:F Zero flag set if the pointer is not on an area
R $70F9 O:HL Address of the handler for the area
E $70F9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$77DE }
. { #INHERITANCE3,$82D6 }
. LIST#
  $70F9,$04 Point #REGix at #R$6BFA.
  $70FD,$03 Jump to #R$710F if this is the first scene.
  $7100,$01 Set a counter in #REGb for the number of scenes to skip.
N $7101 Skip the areas of the scenes before this one.
@ $7101 label=Find_Hotspot_Scene_Loop
  $7101,$03 Fetch the number of areas in this scene.
  $7104,$02 Move on to the areas.
  $7106,$07 Each area has six bytes, so skip six times as many.
  $710D,$02 Decrease the counter and loop back to #R$7101 until it is zero.
N $710F This is the right scene, so check each of its areas.
@ $710F label=Find_Hotspot_Scene_Found
  $710F,$04 Fetch the number of areas, and keep a copy in #REGc.
  $7113,$02 Move on to the areas.
  $7115,$03 Each area has six bytes.
  $7118,$03 Fetch the position of the pointer.
N $711B See whether the pointer is inside this area.
@ $711B label=Find_Hotspot_Loop
  $711B,$06 Jump to #R$713B if it is to the left of the area.
  $7121,$05 Jump to #R$713B if it is to the right of the area.
  $7126,$06 Jump to #R$713B if it is above the area.
  $712C,$05 Jump to #R$713B if it is below the area.
  $7131,$06 Fetch the address of the handler.
  $7137,$03 Work out the number of this area, counting from one.
  $713A,$01 Return.
N $713B The pointer is not on this area, so try the next one.
@ $713B label=Find_Hotspot_Next
  $713B,$02 Move to the next area.
  $713D,$02 Decrease the counter and loop back to #R$711B until it is zero.
  $713F,$02 Return with #REGa holding zero, as the pointer is not on anything.

c $7141 Print Number
@ $7141 label=Print_Number
D $7141 Prints #REGhl as a decimal number.
R $7141 HL Number to print
E $7141 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7826 }
. { #INHERITANCE3,$831E }
. LIST#
  $7141,$04 Stash the registers on the stack.
  $7145,$02 Copy the number to #REGde.
  $7147,$04 Clear the flag at #R$70B7, so that leading zeroes are not printed.
  $714B,$06 Call #R$7173 for the ten thousands.
  $7151,$06 Call #R$7173 for the thousands.
  $7157,$06 Call #R$7173 for the hundreds.
  $715D,$06 Call #R$7173 for the tens.
  $7163,$05 Set the flag, so that the last digit is always printed.
  $7168,$06 Call #R$7173 for the units.
  $716E,$04 Restore the registers from the stack.
  $7172,$01 Return.

c $7173 Print Digit
@ $7173 label=Print_Digit
D $7173 Prints one digit of a number, unless it is a zero at the start.
R $7173 BC Amount which the digit counts, as a negative number
R $7173 DE Number to print
R $7173 O:DE What is left of the number
E $7173 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7858 }
. { #INHERITANCE3,$8350 }
. LIST#
  $7173,$02 Start with the character before zero.
  $7175,$02 Copy the number to #REGhl.
N $7177 Count how many times the amount can be taken from the number.
@ $7177 label=Print_Digit_Loop
  $7177,$01 Move to the next digit.
  $7178,$01 Take the amount from the number, by adding a negative value.
  $7179,$02 Jump back to #R$7177 if it fitted.
  $717B,$02 Undo the last subtraction.
  $717D,$01 Keep what is left in #REGde.
  $717E,$04 Jump to #R$7189 unless the digit is zero.
  $7182,$01 Keep the digit in #REGb.
  $7183,$05 Return if this is a leading zero.
  $7188,$01 Fetch the digit again.
N $7189 This digit has to be printed.
@ $7189 label=Print_Digit_Print_Character
  $7189,$05 Set the flag, so that any more zeroes are printed.
  $718E,$01 Stash the rest of the number on the stack.
  $718F,$03 Call #R$6E93.
  $7192,$01 Restore the rest of the number from the stack.
  $7193,$01 Return.

c $7194 Add Money
@ $7194 label=Add_Money
D $7194 Adds the decimal amount at #R$5C0B to the money, #REGa times.
R $7194 A Number of times to add the amount
E $7194 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7879 }
. { #INHERITANCE3,$83A3 }
. LIST#
  $7194,$01 Use the number of times to add the amount as a counter, in #REGc.
N $7195 Add the whole amount each time.
@ $7195 label=Add_Money_Loop
  $7195,$03 Point #REGde at the last byte of the amount, at #R$5C0B(#N$5C0C).
  $7198,$03 Point #REGhl at the last byte of the money, at #R$5C11(#N$5C12).
  $719B,$01 Clear the carry flag.
  $719C,$02 Set a counter in #REGb for #N$02 bytes.
N $719E Add the amount, starting with the lowest digits.
@ $719E label=Add_Money_Digits_Loop
  $719E,$04 Add two digits of the amount to the money.
  $71A2,$02 Move to the next two digits of both.
  $71A4,$02 Decrease the counter and loop back to #R$719E until it is zero.
  $71A6,$03 Decrease the number of times and loop back to #R$7195 until it is
. zero.

c $71A9 Print Money
@ $71A9 label=Print_Money
D $71A9 Prints the amount of money, with spaces in place of any zeroes at the
. start.
E $71A9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$788E }
. { #INHERITANCE3,$8371 }
. LIST#
  $71A9,$02 The digits in the font start at this character.
  $71AB,$03 Point #REGhl at the money, at #R$5C11.
  $71AE,$03 Point #REGde at the space for the digits, at #R$70B8.
  $71B1,$02 Set a counter in #REGb for #N$02 bytes.
N $71B3 Turn each digit into a character.
@ $71B3 label=Print_Money_Digits_Loop
  $71B3,$03 Move the first digit into #REGa, and store it.
  $71B6,$01 Move on to the next space.
  $71B7,$03 Move the second digit into #REGa, and store it.
  $71BA,$01 Move on to the next space.
  $71BB,$02 Put the byte back as it was.
  $71BD,$01 Move to the next byte of the money.
  $71BE,$02 Decrease the counter and loop back to #R$71B3 until it is zero.
N $71C0 Copy the digits to the text, with spaces in place of any leading
. zeroes.
  $71C0,$03 Point #REGhl at the digits, at #R$70B8.
  $71C3,$03 Point #REGde at the space in the text, at #R$70C3.
  $71C6,$02 Set a counter in #REGb for #N$03 digits, as the last one is always
. printed.
N $71C8 Replace any zeroes at the start with spaces.
@ $71C8 label=Print_Money_Skip_Zeroes_Loop
  $71C8,$05 Jump to #R$71D4 unless this digit is zero.
  $71CD,$03 Store a space in the text.
  $71D0,$02 Move to the next digit.
  $71D2,$02 Decrease the counter and loop back to #R$71C8 until it is zero.
N $71D4 Only the digits which matter are left, so print the amount.
@ $71D4 label=Print_Money_Print
  $71D4,$06 Copy the rest of the digits to the text.
  $71DA,$06 Call #R$6E25 to print the text at #R$70BC.
  $71E0,$01 Return.

c $71E1 Subtract Money
@ $71E1 label=Subtract_Money
D $71E1 Takes the amount at #R$5C43 away from the money.
E $71E1 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$78CB }
. { #INHERITANCE3,$83B7 }
. LIST#
  $71E1,$03 Point #REGde at the last byte of the money, at #R$5C11(#N$5C12).
  $71E4,$03 Point #REGhl at the last byte of the cost, at #R$5C43(#N$5C44).
  $71E7,$01 Clear the carry flag.
  $71E8,$02 Set a counter in #REGb for #N$02 bytes.
N $71EA Subtract the cost, starting with the lowest digits.
@ $71EA label=Subtract_Money_Loop
  $71EA,$04 Subtract two digits of the cost from the money.
  $71EE,$02 Move to the next two digits of both.
  $71F0,$02 Decrease the counter and loop back to #R$71EA until it is zero.
  $71F2,$03 Jump to #R$71A9.

c $71F5 Compare Money
@ $71F5 label=Compare_Money
D $71F5 Checks whether there is enough money to pay an amount, without
. changing either of them. Both are stored as four decimal digits.
R $71F5 O:F Carry flag set if there is not enough money
E $71F5 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$78DF }
. { #INHERITANCE3,$83C4 }
. LIST#
  $71F5,$02 Set a counter in #REGb for #N$02 bytes.
  $71F7,$03 Point #REGde at the last byte of the money, at #R$5C11(#N$5C12).
  $71FA,$03 Point #REGhl at the last byte of the amount, at #R$5C0F(#N$5C10).
  $71FD,$01 Clear the carry flag.
N $71FE Subtract the amount, starting with the lowest digits. Only the carry
. flag is kept.
@ $71FE label=Compare_Money_Loop
  $71FE,$03 Subtract two digits of the amount from the money.
  $7201,$02 Move to the next two digits of both.
  $7203,$02 Decrease the counter and loop back to #R$71FE until it is zero.
  $7205,$01 Return.

c $7206 Install Interrupt Hook
@ $7206 label=Install_Interrupt_Hook
D $7206 Writes a jump to the timed tasks at #N($0038,$04,$04). This is in the
. ROM, so the write has no effect on a Spectrum. No code has been found which
. calls this.
E $7206 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$78F0 }
. { #INHERITANCE3,$8445 }
. LIST#
  $7206,$03 Call #R$722E.
  $7209,$01 Disable interrupts.
  $720A,$0B Save the five bytes at #N($0038,$04,$04), where the interrupt
. routine starts.
  $7215,$0B Write a jump to #R$7235 there instead.
  $7220,$01 Return.

c $7221 Remove Interrupt Hook
@ $7221 label=Remove_Interrupt_Hook
D $7221 Reverses #R$7206. No code has been found which calls this.
E $7221 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$790B }
. { #INHERITANCE3,$8460 }
. LIST#
  $7221,$01 Disable interrupts.
  $7222,$0B Put back the five bytes at #N($0038,$04,$04).
  $722D,$01 Return.

c $722E Clear Tasks
@ $722E label=Clear_Tasks
D $722E Empties the list of timed tasks.
E $722E View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7918 }
. { #INHERITANCE3,$846D }
. LIST#
  $722E,$06 Write #N($0000,$04,$04) to *#R$72EC, so that there are no tasks.
  $7234,$01 Return.

c $7235 Run Tasks
@ $7235 label=Run_Tasks
D $7235 Counts down each timed task in the list, and calls the handler of any
. which reach zero.
E $7235 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$791F }
. { #INHERITANCE3,$8474 }
. LIST#
  $7235,$08 Stash the registers on the stack.
  $723D,$03 Call #R$7249.
  $7240,$08 Restore the registers from the stack.
  $7248,$01 Return.

c $7249 Count Down Tasks
@ $7249 label=Count_Down_Tasks
D $7249 Counts down each timed task in the list, and calls the handler of any
. which reach zero. A handler can take longer than one interrupt, so any calls
. made in the meantime are counted and caught up with at the end.
E $7249 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7933 }
. { #INHERITANCE3,$8488 }
. LIST#
  $7249,$05 Write #N$FF to *#R$72FA.
  $724E,$06 Jump to #R$7259 if the task list is not already being worked
. through.
  $7254,$04 Add one to the number of missed calls at *#R$72FB.
  $7258,$01 Return.
N $7259 The list is free, so start working through it.
@ $7259 label=Count_Down_Tasks_Start
  $7259,$05 Write #N$FF to *#R$72FC, to show that the list is being worked
. through.
N $725E Calls which were missed also start again from here.
@ $725E label=Count_Down_Tasks_First
  $725E,$04 Point #REGix at the start of the task list, at #R$72EC.
N $7262 Count down this task.
@ $7262 label=Count_Down_Tasks_Loop
  $7262,$06 Jump to #R$7292 if this task is not enabled.
  $7268,$06 Fetch the countdown.
  $726E,$01 Decrease it by one.
  $726F,$06 Store the new countdown.
  $7275,$04 Jump to #R$7292 if the countdown is not zero.
N $7279 The countdown has finished, so reset it and call the handler.
  $7279,$0C Copy the reset value to the countdown.
  $7285,$06 Fetch the address of the handler.
  $728B,$02 Stash the task pointer on the stack.
  $728D,$03 Call #R$72A1.
  $7290,$02 Restore the task pointer from the stack.
N $7292 Move to the next task.
@ $7292 label=Count_Down_Tasks_Next
  $7292,$06 Fetch the link to the next task.
  $7298,$04 Jump to #R$72A2 if this is the end of the list.
  $729C,$03 Point #REGix at the next task (using the stack).
  $729F,$02 Jump to #R$7262.

c $72A1 Call Task Handler
@ $72A1 label=Call_Task_Handler
D $72A1 Jumps to the handler of a timed task. This is followed by the end of
. #R$7249, which catches up with any missed calls.
R $72A1 HL Address of the handler
E $72A1 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$798B }
. { #INHERITANCE3,$84E0 }
. LIST#
  $72A1,$01 Jump to the handler.
N $72A2 The end of the list has been reached.
@ $72A2 label=Count_Down_Tasks_Finish
  $72A2,$06 Jump to #R$72AF if no calls were missed.
  $72A8,$04 Take one from the number of missed calls at *#R$72FB.
  $72AC,$03 Jump to #R$725E.
N $72AF No calls were missed, so this is finished.
@ $72AF label=Count_Down_Tasks_Return
  $72AF,$04 Write #N$00 to *#R$72FC, to show that the list is finished with.
  $72B3,$01 Return.

c $72B4 Add Task
@ $72B4 label=Add_Task
D $72B4 Adds the timed task at #REGde to the list, unless it is already there.
R $72B4 DE Address of the task
R $72B4 O:F Carry flag set if the task was added
E $72B4 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$799E }
. { #INHERITANCE3,$84F3 }
. LIST#
  $72B4,$03 Point #REGhl at #R$72EC.
N $72B7 See whether the task is already in the list.
@ $72B7 label=Add_Task_Loop
  $72B7,$04 Jump to #R$72BE if this is not the new task.
  $72BB,$03 Return if it is, as it cannot be added twice.
N $72BE Look for the end of the list.
@ $72BE label=Add_Task_Next
  $72BE,$04 Fetch the link to the next task.
  $72C2,$02 Jump to #R$72C8 if this is the end of the list.
  $72C4,$02 Move to the next task.
  $72C6,$02 Jump to #R$72B7.
N $72C8 This is the end of the list, so add the task here.
@ $72C8 label=Add_Task_Store
  $72C8,$01 Disable interrupts.
  $72C9,$03 Link the last task to the new one.
  $72CC,$01 Set the carry flag, to show that the task was added.
  $72CD,$01 Return.

c $72CE Remove Task
@ $72CE label=Remove_Task
D $72CE Removes the timed task at #REGde from the list.
R $72CE DE Address of the task
R $72CE O:F Carry flag set if the task was removed
E $72CE View the equivalent code in;
. #LIST
. { #INHERITANCE1,$79B8 }
. { #INHERITANCE3,$850D }
. LIST#
  $72CE,$03 Point #REGhl at #R$72EC.
N $72D1 Look for the task which links to this one.
@ $72D1 label=Remove_Task_Loop
  $72D1,$03 Fetch the link to the next task.
  $72D4,$03 Return if this is the end of the list, as the task was not found.
  $72D7,$08 Jump to #R$72E8 if the next task is not the one to remove.
  $72DF,$01 Move back to the start of the link.
  $72E0,$01 Swap the two addresses, to copy from the task to the link.
  $72E1,$01 Disable interrupts.
  $72E2,$04 Replace the link with the one from the task which is being
. removed.
  $72E6,$01 Set the carry flag, to show that the task was removed.
  $72E7,$01 Return.
N $72E8 This is not the one, so move along the list.
@ $72E8 label=Remove_Task_Next
  $72E8,$02 Move to the next task.
  $72EA,$02 Jump to #R$72D1.

g $72EC Task List
@ $72EC label=Task_List
D $72EC The start of the list of timed tasks, with nothing in it except for
. the link.
W $72EC,$02 Link to the first task.
  $72EE,$07

g $72F5 Saved Interrupt Code
@ $72F5 label=Saved_Interrupt_Code
D $72F5 The five bytes at #N($0038,$04,$04), where the interrupt routine
. starts. They are put back when the hook is removed.
  $72F5,$05

g $72FA Interrupt Flag
@ $72FA label=Interrupt_Flag
D $72FA Set to #N$FF each time that the tasks are counted down. Nothing reads
. this.
  $72FA,$01

g $72FB Missed Calls
@ $72FB label=Missed_Calls
D $72FB How many times the tasks should have been counted down while the list
. was busy.
  $72FB,$01

g $72FC Task List Busy Flag
@ $72FC label=Task_List_Busy_Flag
D $72FC Set to #N$FF while the list of tasks is being worked through.
  $72FC,$01

c $72FD Update Clock
@ $72FD label=Update_Clock
D $72FD Moves the clock at #R$73F5 on by one second.
E $72FD View the equivalent code in;
. #LIST
. { #INHERITANCE1,$79E7 }
. { #INHERITANCE3,$853C }
. LIST#
  $72FD,$03 Point #REGhl at the seconds, at #R$73F7.
  $7300,$03 Set a counter in #REGb for the seconds and the minutes, and an
. amount to add of one in #REGc.
N $7303 Add one to the seconds, and carry on to the minutes if they reach sixty.
@ $7303 label=Update_Clock_Loop
  $7303,$03 Add one to this part of the clock.
  $7306,$04 Jump to #R$7317 if it is less than sixty.
  $730A,$02 Set it back to zero.
  $730C,$01 Move to the next part of the clock.
  $730D,$02 Decrease the counter and loop back to #R$7303 until it is zero.
  $730F,$03 Add one to the hours.
  $7312,$04 Jump to #R$7317 if it is before midnight.
  $7316,$01 Set the hours back to zero.
N $7317 Nothing more has to be carried.
@ $7317 label=Update_Clock_Store
  $7317,$01 Store this part of the clock.
  $7318,$01 Return.

c $7319 Start First Timer
@ $7319 label=Start_First_Timer
D $7319 Starts the first of the four timers, using the timed task at #R$7339.
. The countdown must already be set.
E $7319 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A03 }
. { #INHERITANCE3,$8558 }
. LIST#
  $7319,$05 Reset bit 1 of *#R$732B, to show that the timer has not finished.
  $731E,$06 Clear the link to the next task.
  $7324,$06 Call #R$72B4 to add the task to the list.
  $732A,$01 Return.

g $732B Timer Flags
@ $732B label=Timer_Flags
D $732B Bits 1 to 4 are set when the first to fourth timers finish.
  $732B,$02,$01

c $732D Finish First Timer
@ $732D label=Finish_First_Timer
D $732D Called when the first timer reaches zero.
E $732D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A17 }
. { #INHERITANCE3,$856C }
. LIST#
  $732D,$06 Call #R$72CE to take the task at #R$7339 off the list.
  $7333,$05 Set bit 1 of *#R$732B, to show that the timer has finished.
  $7338,$01 Return.

g $7339 First Timer Task
@ $7339 label=First_Timer_Task
D $7339 Added to the task list by #R$72B4 and counted down by #R$7235.
W $7339,$02 Link to the next task.
W $733B,$02 Countdown.
W $733D,$02 Value used to reset the countdown.
W $733F,$02 Handler: #R$732D.
B $7341,$01 Enabled flag.

c $7342 Start Second Timer
@ $7342 label=Start_Second_Timer
D $7342 Starts the second of the four timers, using the timed task at #R$7360.
. The countdown must already be set.
E $7342 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A2C }
. { #INHERITANCE3,$8581 }
. LIST#
  $7342,$05 Reset bit 2 of *#R$732B, to show that the timer has not finished.
  $7347,$06 Clear the link to the next task.
  $734D,$06 Call #R$72B4 to add the task to the list.
  $7353,$01 Return.

c $7354 Finish Second Timer
@ $7354 label=Finish_Second_Timer
D $7354 Called when the second timer reaches zero.
E $7354 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A3E }
. { #INHERITANCE3,$8593 }
. LIST#
  $7354,$06 Call #R$72CE to take the task at #R$7360 off the list.
  $735A,$05 Set bit 2 of *#R$732B, to show that the timer has finished.
  $735F,$01 Return.

g $7360 Second Timer Task
@ $7360 label=Second_Timer_Task
D $7360 Added to the task list by #R$72B4 and counted down by #R$7235.
W $7360,$02 Link to the next task.
W $7362,$02 Countdown.
W $7364,$02 Value used to reset the countdown.
W $7366,$02 Handler: #R$7354.
B $7368,$01 Enabled flag.

c $7369 Start Third Timer
@ $7369 label=Start_Third_Timer
D $7369 Starts the third of the four timers, using the timed task at #R$7387.
. The countdown must already be set.
E $7369 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A53 }
. { #INHERITANCE3,$85A8 }
. LIST#
  $7369,$05 Reset bit 3 of *#R$732B, to show that the timer has not finished.
  $736E,$06 Clear the link to the next task.
  $7374,$06 Call #R$72B4 to add the task to the list.
  $737A,$01 Return.

c $737B Finish Third Timer
@ $737B label=Finish_Third_Timer
D $737B Called when the third timer reaches zero.
E $737B View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A65 }
. { #INHERITANCE3,$85BA }
. LIST#
  $737B,$06 Call #R$72CE to take the task at #R$7387 off the list.
  $7381,$05 Set bit 3 of *#R$732B, to show that the timer has finished.
  $7386,$01 Return.

g $7387 Third Timer Task
@ $7387 label=Third_Timer_Task
D $7387 Added to the task list by #R$72B4 and counted down by #R$7235.
W $7387,$02 Link to the next task.
W $7389,$02 Countdown.
W $738B,$02 Value used to reset the countdown.
W $738D,$02 Handler: #R$737B.
B $738F,$01 Enabled flag.

c $7390 Start Fourth Timer
@ $7390 label=Start_Fourth_Timer
D $7390 Starts the fourth of the four timers, using the timed task at #R$73AE.
. The countdown must already be set.
E $7390 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A7A }
. { #INHERITANCE3,$85CF }
. LIST#
  $7390,$05 Reset bit 4 of *#R$732B, to show that the timer has not finished.
  $7395,$06 Clear the link to the next task.
  $739B,$06 Call #R$72B4 to add the task to the list.
  $73A1,$01 Return.

c $73A2 Finish Fourth Timer
@ $73A2 label=Finish_Fourth_Timer
D $73A2 Called when the fourth timer reaches zero.
E $73A2 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A8C }
. { #INHERITANCE3,$85E1 }
. LIST#
  $73A2,$06 Call #R$72CE to take the task at #R$73AE off the list.
  $73A8,$05 Set bit 4 of *#R$732B, to show that the timer has finished.
  $73AD,$01 Return.

g $73AE Fourth Timer Task
@ $73AE label=Fourth_Timer_Task
D $73AE Added to the task list by #R$72B4 and counted down by #R$7235.
W $73AE,$02 Link to the next task.
W $73B0,$02 Countdown.
W $73B2,$02 Value used to reset the countdown.
W $73B4,$02 Handler: #R$73A2.
B $73B6,$01 Enabled flag.

c $73B7 Wait For Key
@ $73B7 label=Wait_For_Key
D $73B7 Waits for all keys to be released, then for a new key press.
R $73B7 O:A Character for the key
E $73B7 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7AA1 }
. { #INHERITANCE3,$85F6 }
. LIST#
N $73B7 Wait until no keys are being pressed.
  $73B7,$03 Call #R$73C2.
  $73BA,$02 Jump back to #R$73B7 if a key is being pressed.
N $73BC Wait for a new key.
@ $73BC label=Wait_For_Key_Loop
  $73BC,$03 Call #R$73C2.
  $73BF,$02 Jump back to #R$73BC if nothing is being pressed.
  $73C1,$01 Return.

c $73C2 Scan Keyboard
@ $73C2 label=Scan_Keyboard
D $73C2 Returns the character for the key being pressed in #REGa, or zero if
. there is none.
R $73C2 O:A Character for the key, or zero if nothing is being pressed
R $73C2 O:F Zero flag set if nothing is being pressed
E $73C2 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7AAC }
. { #INHERITANCE3,$8601 }
. LIST#
  $73C2,$01 Stash #REGbc on the stack.
  $73C3,$03 Set a counter in #REGb for #N$08 rows of keys, and start with the
. first one in #REGc.
N $73C6 Read one row of keys at a time, until one is being pressed.
@ $73C6 label=Scan_Keyboard_Row_Loop
  $73C6,$03 Read this row of keys.
  $73C9,$02 Move on to the next row.
  $73CB,$02,b$01 Keep only bits 0-4, which are the five keys.
  $73CD,$02,b$01 Flip them, so that a key which is being pressed is set.
  $73CF,$02 Jump to #R$73D6 if any of them are being pressed.
  $73D1,$02 Decrease the counter and loop back to #R$73C6 until it is zero.
  $73D3,$03 Return with #REGa holding zero, as no keys are being pressed.
N $73D6 Work out which key it is.
@ $73D6 label=Scan_Keyboard_Key_Found
  $73D6,$02 Start with the first key of the row.
N $73D8 Find which of the five keys in this row it is.
@ $73D8 label=Scan_Keyboard_Key_Loop
  $73D8,$01 Rotate the next key into the carry flag.
  $73D9,$02 Jump to #R$73DE if this is the one.
  $73DB,$01 Move on to the next key.
  $73DC,$02 Jump to #R$73D8.
N $73DE Turn the row and the key into a character.
@ $73DE label=Scan_Keyboard_Convert
  $73DE,$04 Work out the number of the row, and keep it in #REGb.
  $73E2,$06 Multiply it by five, and add the number of the key.
  $73E8,$03 Change the instruction at #R$73EF to use this as an offset.
  $73EB,$07 Fetch the character for this key from #R$73F8.
  $73F2,$02 Set the flags, and restore #REGbc from the stack.
  $73F4,$01 Return.

g $73F5 Clock
@ $73F5 label=Clock
D $73F5 The time of day in the game, in binary coded decimal.
B $73F5,$01 Hours.
B $73F6,$01 Minutes.
B $73F7,$01 Seconds.

b $73F8 Keyboard Table
@ $73F8 label=Keyboard_Table
D $73F8 The character for each key, with five keys to each port. Zero means that
. the key is ignored.
  $73F8,$05 Port #N$FE.
  $73FD,$05 Port #N$FD.
  $7402,$05 Port #N$FB.
  $7407,$05 Port #N$F7.
  $740C,$05 Port #N$EF.
  $7411,$05 Port #N$DF.
  $7416,$05 Port #N$BF.
  $741B,$05 Port #N$7F.

b $7420 Scene Table
@ $7420 label=Scene_Table
D $7420 The pictures and filled areas which make up each scene. Drawn by the
. routine at #R$6FA6.
N $7420 Scene #N$00.
N $7420 #UDGTABLE(default,centre)
. { #SCENE($00) }
. UDGTABLE#
  $7420,$01 Number of components: #N$2C.
  $7421,$04 Draw #R$DA60.
  $7425,$04 Draw #R$DA60.
  $7429,$04 Draw #R$DA60.
  $742D,$04 Draw #R$DA60.
  $7431,$04 Draw #R$DA60.
  $7435,$04 Draw #R$DA60.
  $7439,$04 Draw #R$DA60.
  $743D,$04 Draw #R$DA60.
  $7441,$04 Draw #R$DA60.
  $7445,$04 Draw #R$DA60.
  $7449,$04 Draw #R$DA60.
  $744D,$04 Draw #R$DA60.
  $7451,$04 Draw #R$DA60.
  $7455,$04 Draw #R$DA60.
  $7459,$04 Draw #R$DA60.
  $745D,$04 Draw #R$DA60.
  $7461,$04 Draw #R$DA60.
  $7465,$04 Draw #R$DA60.
  $7469,$04 Draw #R$DA60.
  $746D,$04 Draw #R$DA60.
  $7471,$04 Draw #R$DA60.
  $7475,$04 Draw #R$DA60.
  $7479,$04 Draw #R$DA60.
  $747D,$04 Draw #R$DA60.
  $7481,$04 Draw #R$DA60.
  $7485,$04 Draw #R$DA60.
  $7489,$04 Draw #R$DA60.
  $748D,$04 Draw #R$DA60.
  $7491,$04 Draw #R$F5EA.
  $7495,$04 Draw #R$DA60.
  $7499,$04 Draw #R$DA60.
  $749D,$04 Draw #R$D8EA.
  $74A1,$04 Draw #R$D8A0.
  $74A5,$04 Draw #R$D82E.
  $74A9,$04 Draw #R$D82E.
  $74AD,$04 Draw #R$D82E.
  $74B1,$04 Draw #R$D74C.
  $74B5,$04 Draw #R$D74C.
  $74B9,$04 Draw #R$D74C.
  $74BD,$04 Draw #R$D672.
  $74C1,$04 Draw #R$D672.
  $74C5,$04 Draw #R$D672.
  $74C9,$04 Filled area.
  $74CD,$04 Filled area.
N $74D1 Scene #N$01.
N $74D1 #UDGTABLE(default,centre)
. { #SCENE($01) }
. UDGTABLE#
  $74D1,$01 Number of components: #N$06.
  $74D2,$04 Filled area.
  $74D6,$04 Filled area.
  $74DA,$04 Draw #R$D5F8.
  $74DE,$04 Draw #R$D586.
  $74E2,$04 Draw #R$D52C.
  $74E6,$04 Draw #R$D52C.
N $74EA Scene #N$02.
N $74EA #UDGTABLE(default,centre)
. { #SCENE($02) }
. UDGTABLE#
  $74EA,$01 Number of components: #N$0C.
  $74EB,$04 Filled area.
  $74EF,$04 Filled area.
  $74F3,$04 Draw #R$CCD8.
  $74F7,$04 Draw #R$CCD8.
  $74FB,$04 Draw #R$CC98.
  $74FF,$04 Draw #R$CD84.
  $7503,$04 Draw #R$CD52.
  $7507,$04 Draw #R$CD52.
  $750B,$04 Draw #R$CD52.
  $750F,$04 Draw #R$CD28.
  $7513,$04 Filled area.
  $7517,$04 Filled area.
N $751B Scene #N$03.
N $751B #UDGTABLE(default,centre)
. { #SCENE($03) }
. UDGTABLE#
  $751B,$01 Number of components: #N$21.
  $751C,$04 Filled area.
  $7520,$04 Filled area.
  $7524,$04 Draw #R$E1E4.
  $7528,$04 Draw #R$E0F2.
  $752C,$04 Draw #R$E0F2.
  $7530,$04 Draw #R$E0F2.
  $7534,$04 Draw #R$E0F2.
  $7538,$04 Draw #R$E0C8.
  $753C,$04 Draw #R$E0C8.
  $7540,$04 Draw #R$E096.
  $7544,$04 Draw #R$E096.
  $7548,$04 Draw #R$E096.
  $754C,$04 Draw #R$E096.
  $7550,$04 Draw #R$E07C.
  $7554,$04 Draw #R$E07C.
  $7558,$04 Draw #R$E07C.
  $755C,$04 Draw #R$E07C.
  $7560,$04 Draw #R$DFF2.
  $7564,$04 Draw #R$DF50.
  $7568,$04 Draw #R$DEAE.
  $756C,$04 Draw #R$DE0C.
  $7570,$04 Draw #R$DD6A.
  $7574,$04 Draw #R$DCC8.
  $7578,$04 Draw #R$DC26.
  $757C,$04 Draw #R$DB84.
  $7580,$04 Draw #R$DB32.
  $7584,$04 Draw #R$DAE0.
  $7588,$04 Draw #R$DAAA.
  $758C,$04 Draw #R$DAAA.
  $7590,$04 Draw #R$DAAA.
  $7594,$04 Draw #R$DAAA.
  $7598,$04 Draw #R$DAAA.
  $759C,$04 Draw #R$DAAA.
N $75A0 Scene #N$04.
N $75A0 #UDGTABLE(default,centre)
. { #SCENE($04) }
. UDGTABLE#
  $75A0,$01 Number of components: #N$0B.
  $75A1,$04 Filled area.
  $75A5,$04 Filled area.
  $75A9,$04 Filled area.
  $75AD,$04 Filled area.
  $75B1,$04 Draw #R$F218.
  $75B5,$04 Draw #R$EC78.
  $75B9,$04 Draw #R$E8F6.
  $75BD,$04 Draw #R$F5EA.
  $75C1,$04 Filled area.
  $75C5,$04 Draw #R$E858.
  $75C9,$04 Draw #R$E858.
N $75CD Scene #N$05.
N $75CD #UDGTABLE(default,centre)
. { #SCENE($05) }
. UDGTABLE#
  $75CD,$01 Number of components: #N$08.
  $75CE,$04 Filled area.
  $75D2,$04 Filled area.
  $75D6,$04 Filled area.
  $75DA,$04 Draw #R$D4AE.
  $75DE,$04 Draw #R$D52C.
  $75E2,$04 Draw #R$D52C.
  $75E6,$04 Draw #R$D586.
  $75EA,$04 Draw #R$D1B4.
N $75EE Scene #N$06.
N $75EE #UDGTABLE(default,centre)
. { #SCENE($06) }
. UDGTABLE#
  $75EE,$01 Number of components: #N$0C.
  $75EF,$04 Filled area.
  $75F3,$04 Filled area.
  $75F7,$04 Filled area.
  $75FB,$04 Filled area.
  $75FF,$04 Filled area.
  $7603,$04 Draw #R$D672.
  $7607,$04 Draw #R$D74C.
  $760B,$04 Draw #R$D672.
  $760F,$04 Draw #R$D74C.
  $7613,$04 Draw #R$D672.
  $7617,$04 Draw #R$CEF2.
  $761B,$04 Draw #R$CEB2.
N $761F Scene #N$07.
N $761F #UDGTABLE(default,centre)
. { #SCENE($07) }
. UDGTABLE#
  $761F,$01 Number of components: #N$11.
  $7620,$04 Filled area.
  $7624,$04 Filled area.
  $7628,$04 Filled area.
  $762C,$04 Filled area.
  $7630,$04 Draw #R$F9D8.
  $7634,$04 Draw #R$F97E.
  $7638,$04 Draw #R$F948.
  $763C,$04 Draw #R$F912.
  $7640,$04 Draw #R$F904.
  $7644,$04 Draw #R$F8F6.
  $7648,$04 Draw #R$F8C4.
  $764C,$04 Draw #R$F8AA.
  $7650,$04 Draw #R$F878.
  $7654,$04 Draw #R$F862.
  $7658,$04 Draw #R$F82E.
  $765C,$04 Draw #R$F71C.
  $7660,$04 Draw #R$F5EA.
N $7664 Scene #N$08.
N $7664 #UDGTABLE(default,centre)
. { #SCENE($08) }
. UDGTABLE#
  $7664,$01 Number of components: #N$15.
  $7665,$04 Filled area.
  $7669,$04 Filled area.
  $766D,$04 Filled area.
  $7671,$04 Filled area.
  $7675,$04 Filled area.
  $7679,$04 Filled area.
  $767D,$04 Draw #R$C874.
  $7681,$04 Draw #R$C82A.
  $7685,$04 Draw #R$C7B8.
  $7689,$04 Filled area.
  $768D,$04 Filled area.
  $7691,$04 Draw #R$C7A0.
  $7695,$04 Draw #R$C7A0.
  $7699,$04 Draw #R$C7A0.
  $769D,$04 Draw #R$C7A0.
  $76A1,$04 Draw #R$C76C.
  $76A5,$04 Draw #R$C76C.
  $76A9,$04 Draw #R$C76C.
  $76AD,$04 Draw #R$C76C.
  $76B1,$04 Filled area.
  $76B5,$04 Filled area.
N $76B9 Scene #N$09.
N $76B9 #UDGTABLE(default,centre)
. { #SCENE($09) }
. UDGTABLE#
  $76B9,$01 Number of components: #N$0F.
  $76BA,$04 Filled area.
  $76BE,$04 Filled area.
  $76C2,$04 Draw #R$8678.
  $76C6,$04 Draw #R$8678.
  $76CA,$04 Draw #R$8678.
  $76CE,$04 Draw #R$8678.
  $76D2,$04 Draw #R$8678.
  $76D6,$04 Draw #R$8678.
  $76DA,$04 Draw #R$8678.
  $76DE,$04 Draw #R$8678.
  $76E2,$04 Draw #R$8678.
  $76E6,$04 Draw #R$8678.
  $76EA,$04 Draw #R$86EA.
  $76EE,$04 Draw #R$8816.
  $76F2,$04 Draw #R$8970.
N $76F6 Scene #N$0A.
N $76F6 #UDGTABLE(default,centre)
. { #SCENE($0A) }
. UDGTABLE#
  $76F6,$01 Number of components: #N$0F.
  $76F7,$04 Draw #R$8678.
  $76FB,$04 Draw #R$8678.
  $76FF,$04 Draw #R$8678.
  $7703,$04 Draw #R$8678.
  $7707,$04 Draw #R$8678.
  $770B,$04 Draw #R$8678.
  $770F,$04 Draw #R$8678.
  $7713,$04 Draw #R$8678.
  $7717,$04 Draw #R$8678.
  $771B,$04 Draw #R$8678.
  $771F,$04 Draw #R$8678.
  $7723,$04 Draw #R$8678.
  $7727,$04 Draw #R$8678.
  $772B,$04 Draw #R$8678.
  $772F,$04 Draw #R$92D4.
N $7733 Scene #N$0B.
N $7733 #UDGTABLE(default,centre)
. { #SCENE($0B) }
. UDGTABLE#
  $7733,$01 Number of components: #N$0F.
  $7734,$04 Draw #R$8C8A.
  $7738,$04 Draw #R$8DE4.
  $773C,$04 Draw #R$8DE4.
  $7740,$04 Draw #R$8DE4.
  $7744,$04 Draw #R$8DE4.
  $7748,$04 Draw #R$8DE4.
  $774C,$04 Draw #R$8DE4.
  $7750,$04 Draw #R$8DE4.
  $7754,$04 Draw #R$8DE4.
  $7758,$04 Draw #R$8DE4.
  $775C,$04 Draw #R$8DE4.
  $7760,$04 Draw #R$8E56.
  $7764,$04 Draw #R$8F82.
  $7768,$04 Filled area.
  $776C,$04 Filled area.
N $7770 Scene #N$0C.
N $7770 #UDGTABLE(default,centre)
. { #SCENE($0C) }
. UDGTABLE#
  $7770,$01 Number of components: #N$04.
  $7771,$04 Draw #R$E79A.
  $7775,$04 Draw #R$E76A.
  $7779,$04 Draw #R$E5BE.
  $777D,$04 Draw #R$E55E.
N $7781 Scene #N$0D.
N $7781 #UDGTABLE(default,centre)
. { #SCENE($0D) }
. UDGTABLE#
  $7781,$01 Number of components: #N$01.
  $7782,$04 Draw #R$F218.
N $7786 Scene #N$0E.
N $7786 #UDGTABLE(default,centre)
. { #SCENE($0E) }
. UDGTABLE#
  $7786,$01 Number of components: #N$07.
  $7787,$04 Draw #R$F1BE.
  $778B,$04 Draw #R$F158.
  $778F,$04 Draw #R$F0DE.
  $7793,$04 Draw #R$F01A.
  $7797,$04 Draw #R$EF98.
  $779B,$04 Draw #R$EEF2.
  $779F,$04 Draw #R$EE4C.
N $77A3 Scene #N$0F.
N $77A3 #UDGTABLE(default,centre)
. { #SCENE($0F) }
. UDGTABLE#
  $77A3,$01 Number of components: #N$02.
  $77A4,$04 Draw #R$CE34.
  $77A8,$04 Draw #R$CDB6.
N $77AC Scene #N$10.
N $77AC #UDGTABLE(default,centre)
. { #SCENE($10) }
. UDGTABLE#
  $77AC,$01 Number of components: #N$0E.
  $77AD,$04 Filled area.
  $77B1,$04 Filled area.
  $77B5,$04 Filled area.
  $77B9,$04 Filled area.
  $77BD,$04 Draw #R$CBB8.
  $77C1,$04 Draw #R$CC0A.
  $77C5,$04 Draw #R$CC0A.
  $77C9,$04 Draw #R$CC0A.
  $77CD,$04 Draw #R$CC0A.
  $77D1,$04 Draw #R$CB42.
  $77D5,$04 Draw #R$C958.
  $77D9,$04 Draw #R$C92E.
  $77DD,$04 Draw #R$C92E.
  $77E1,$04 Draw #R$C92E.
N $77E5 Scene #N$11.
N $77E5 #UDGTABLE(default,centre)
. { #SCENE($11) }
. UDGTABLE#
  $77E5,$01 Number of components: #N$09.
  $77E6,$04 Filled area.
  $77EA,$04 Filled area.
  $77EE,$04 Draw #R$9F36.
  $77F2,$04 Draw #R$A002.
  $77F6,$04 Draw #R$A540.
  $77FA,$04 Draw #R$A55C.
  $77FE,$04 Draw #R$A714.
  $7802,$04 Draw #R$A540.
  $7806,$04 Draw #R$A812.
N $780A Scene #N$12.
N $780A #UDGTABLE(default,centre)
. { #SCENE($12) }
. UDGTABLE#
  $780A,$01 Number of components: #N$05.
  $780B,$04 Draw #R$AA30.
  $780F,$04 Filled area.
  $7813,$04 Filled area.
  $7817,$04 Draw #R$B53E.
  $781B,$04 Draw #R$B26C.
N $781F Scene #N$13.
N $781F #UDGTABLE(default,centre)
. { #SCENE($13) }
. UDGTABLE#
  $781F,$01 Number of components: #N$0C.
  $7820,$04 Filled area.
  $7824,$04 Filled area.
  $7828,$04 Filled area.
  $782C,$04 Draw #R$B610.
  $7830,$04 Draw #R$B722.
  $7834,$04 Draw #R$B894.
  $7838,$04 Draw #R$BC4E.
  $783C,$04 Draw #R$BC60.
  $7840,$04 Draw #R$BCA2.
  $7844,$04 Draw #R$BEE4.
  $7848,$04 Draw #R$C00A.
  $784C,$04 Draw #R$C038.
N $7850 Scene #N$14.
N $7850 #UDGTABLE(default,centre)
. { #SCENE($14) }
. UDGTABLE#
  $7850,$01 Number of components: #N$01.
  $7851,$04 Draw #R$A860.
N $7855 Scene #N$15.
N $7855 #UDGTABLE(default,centre)
. { #SCENE($15) }
. UDGTABLE#
  $7855,$01 Number of components: #N$01.
  $7856,$04 Draw #R$C180.
N $785A Scene #N$16.
N $785A #UDGTABLE(default,centre)
. { #SCENE($16) }
. UDGTABLE#
  $785A,$01 Number of components: #N$01.
  $785B,$04 Draw #R$A55C.

b $785F Sprite Table
@ $785F label=Sprite_Table
D $785F Pictures which are drawn individually. Read by the routine at #R$6B3C.
W $785F,$02 Offset to #R$863A.
W $7861,$02 Offset to #R$85BE.
W $7863,$02 Offset to #R$8534.
W $7865,$02 Offset to #R$85FC.
W $7867,$02 Offset to #R$84D6.
W $7869,$02 Offset to #R$84AC.
W $786B,$02 Offset to #R$844E.
W $786D,$02 Offset to #R$842E.
W $786F,$02 Offset to #R$8580.
W $7871,$02 Offset to #R$82E4.
W $7873,$02 Offset to #R$82AE.
W $7875,$02 Offset to #R$8252.
W $7877,$02 Offset to #R$819A.
W $7879,$02 Offset to #R$813E.
W $787B,$02 Offset to #R$8100.
W $787D,$02 Offset to #R$80AC.
W $787F,$02 Offset to #R$83C2.
W $7881,$02 Offset to #R$8416.
W $7883,$02 Offset to #R$8384.
W $7885,$02 Offset to #R$8338.
W $7887,$02 Offset to #R$8514.
W $7889,$02 Offset to #R$848C.
W $788B,$02 Offset to #R$DF50.
W $788D,$02 Offset to #R$DEAE.
W $788F,$02 Offset to #R$DE0C.
W $7891,$02 Offset to #R$DD6A.
W $7893,$02 Offset to #R$DCC8.
W $7895,$02 Offset to #R$DC26.
W $7897,$02 Offset to #R$DB84.
W $7899,$02 Offset to #R$9EF8.
W $789B,$02 Offset to #R$9E3E.
W $789D,$02 Offset to #R$9E00.
W $789F,$02 Offset to #R$9EBA.
W $78A1,$02 Offset to #R$9E7C.
W $78A3,$02 Offset to #R$9E00.
W $78A5,$02 Offset to #R$8090.
W $78A7,$02 Offset to #R$C038.
W $78A9,$02 Offset to #R$C08E.
W $78AB,$02 Offset to #R$C0DC.
W $78AD,$02 Offset to #R$C132.

b $78AF Animation Table
@ $78AF label=Animation_Table
D $78AF Seven records, each with three pictures. Read by the routine at
. #R$6B77.
W $78AF,$02 Offset to #R$ED18.
W $78B1,$02 Offset to #R$ECDA.
W $78B3,$02 Offset to #R$EC9C.
  $78B5,$02 Position.
W $78B7,$02 Offset to #R$C756.
W $78B9,$02 Offset to #R$C740.
W $78BB,$02 Offset to #R$C72A.
  $78BD,$02 Position.
W $78BF,$02 Offset to #R$C70A.
W $78C1,$02 Offset to #R$C6EA.
W $78C3,$02 Offset to #R$C6CA.
  $78C5,$02 Position.
W $78C7,$02 Offset to #R$EDFA.
W $78C9,$02 Offset to #R$EDA8.
W $78CB,$02 Offset to #R$ED56.
  $78CD,$02 Position.
W $78CF,$02 Offset to #R$ED18.
W $78D1,$02 Offset to #R$ECDA.
W $78D3,$02 Offset to #R$EC9C.
  $78D5,$02 Position.
W $78D7,$02 Offset to #R$9D2E.
W $78D9,$02 Offset to #R$9D58.
W $78DB,$02 Offset to #R$9D58.
  $78DD,$02 Position.
W $78DF,$02 Offset to #R$9D82.
W $78E1,$02 Offset to #R$9DAC.
W $78E3,$02 Offset to #R$9DD6.
  $78E5,$02 Position.

b $78E7 Exit Keys
@ $78E7 label=Exit_Keys
D $78E7 Searched by the routine at #R$604E, which uses the matching entry in
. #R$78FF. Each key is one word, which packs together where the player is and
. which way they are facing:
. #TABLE(default,centre)
. { =h Bits | =h Meaning }
. { 0-3 | Position (see #R$5C37) }
. { 4-8 | Scene number (see #R$5C2A) }
. { 9-11 | Direction (see #R$5C3F) }
. TABLE#
W $78E7,$18,$02

b $78FF Exit Destinations
@ $78FF label=Exit_Destinations
D $78FF Three words for each entry in #R$78E7, which are where the player goes
. by choosing the exit straight ahead, or by moving the pointer over the
. right-hand or the left-hand edge of the window (see #R$5C15). Each word is
. unpacked by the routine at #R$604E:
. #TABLE(default,centre)
. { =h Bits | =h Meaning }
. { 0-3 | Exit type (see #R$5C03) }
. { 4-7 | New position }
. { 8-12 | New scene number }
. { 13-15 | New direction }
. TABLE#
. Position #N$0F of scene #N$00 in direction #N$00 means that there is no exit,
. so position #N$00 is used for the front of the airport instead. The position
. is only given below when it is not #N$0F.
W $78FF,$06,$06 From scene #N($00): ahead to scene #N($01); right has no exit;
. left has no exit.
W $7905,$06,$06 From scene #N($01): ahead to scene #N($02) (type #N($03)); right
. has no exit; left has no exit.
W $790B,$06,$06 From scene #N($02): ahead has no exit; right to scene #N($03)
. (type #N($04)); left to scene #N($06) (type #N($04)).
W $7911,$06,$06 From scene #N($06): ahead to scene #N($07) (type #N($06)); right
. to scene #N($02) (type #N($05)); left to scene #N($05).
W $7917,$06,$06 From scene #N($05): ahead to scene #N($00); right to scene
. #N($06); left to scene #N($04).
W $791D,$06,$06 From scene #N($04): ahead has no exit; right to scene #N($05);
. left to scene #N($03).
W $7923,$06,$06 From scene #N($03): ahead has no exit; right to scene #N($04);
. left to scene #N($02) (type #N($05)).
W $7929,$06,$06 From scene #N($07): ahead to scene #N($08); right has no exit;
. left has no exit.
W $792F,$06,$06 From scene #N($08): ahead has no exit; right to scene #N($09);
. left to scene #N($0B).
W $7935,$06,$06 From scene #N($0B): ahead has no exit; right to scene #N($08);
. left to scene #N($0A).
W $793B,$06,$06 From scene #N($0A): ahead has no exit; right to scene #N($0B);
. left to scene #N($09).
W $7941,$06,$06 From scene #N($09): ahead has no exit; right to scene #N($0A);
. left to scene #N($08).

t $7947 Messaging: Departure Board
@ $7947 label=Messaging_DepartureBoard
D $7947 Flight numbers, times, destinations and gates. Printed using #R$6E16.
N $7947 Message #N$01.
  $7947,$03 "#STR$7947,$00,$03"
B $794A,$01 Terminator.
N $794B Message #N$02.
  $794B,$05 "#STR$794B,$00,$05"
B $7950,$01 Terminator.
N $7951 Message #N$03.
  $7951,$0B "#STR$7951,$00,$0B"
B $795C,$01 Terminator.
N $795D Message #N$04.
  $795D,$01 "#STR$795D,$00,$01"
B $795E,$01 Terminator.
N $795F Message #N$05.
  $795F,$03 "#STR$795F,$00,$03"
B $7962,$01 Terminator.
N $7963 Message #N$06.
  $7963,$05 "#STR$7963,$00,$05"
B $7968,$01 Terminator.
N $7969 Message #N$07.
  $7969,$0B "#STR$7969,$00,$0B"
B $7974,$01 Terminator.
N $7975 Message #N$08.
  $7975,$01 "#STR$7975,$00,$01"
B $7976,$01 Terminator.
N $7977 Message #N$09.
  $7977,$03 "#STR$7977,$00,$03"
B $797A,$01 Terminator.
N $797B Message #N$0A.
  $797B,$05 "#STR$797B,$00,$05"
B $7980,$01 Terminator.
N $7981 Message #N$0B.
  $7981,$0B "#STR$7981,$00,$0B"
B $798C,$01 Terminator.
N $798D Message #N$0C.
  $798D,$01 "#STR$798D,$00,$01"
B $798E,$01 Terminator.
N $798F Message #N$0D.
  $798F,$03 "#STR$798F,$00,$03"
B $7992,$01 Terminator.
N $7993 Message #N$0E.
  $7993,$05 "#STR$7993,$00,$05"
B $7998,$01 Terminator.
N $7999 Message #N$0F.
  $7999,$0B "#STR$7999,$00,$0B"
B $79A4,$01 Terminator.
N $79A5 Message #N$10.
  $79A5,$01 "#STR$79A5,$00,$01"
B $79A6,$01 Terminator.
N $79A7 Message #N$11.
  $79A7,$03 "#STR$79A7,$00,$03"
B $79AA,$01 Terminator.
N $79AB Message #N$12.
  $79AB,$05 "#STR$79AB,$00,$05"
B $79B0,$01 Terminator.
N $79B1 Message #N$13.
  $79B1,$0B "#STR$79B1,$00,$0B"
B $79BC,$01 Terminator.
N $79BD Message #N$14.
  $79BD,$01 "#STR$79BD,$00,$01"
B $79BE,$01 Terminator.
N $79BF Message #N$15.
  $79BF,$03 "#STR$79BF,$00,$03"
B $79C2,$01 Terminator.
N $79C3 Message #N$16.
  $79C3,$05 "#STR$79C3,$00,$05"
B $79C8,$01 Terminator.
N $79C9 Message #N$17.
  $79C9,$0B "#STR$79C9,$00,$0B"
B $79D4,$01 Terminator.
N $79D5 Message #N$18.
  $79D5,$01 "#STR$79D5,$00,$01"
B $79D6,$01 Terminator.
N $79D7 Message #N$19.
  $79D7,$03 "#STR$79D7,$00,$03"
B $79DA,$01 Terminator.
N $79DB Message #N$1A.
  $79DB,$05 "#STR$79DB,$00,$05"
B $79E0,$01 Terminator.
N $79E1 Message #N$1B.
  $79E1,$0B "#STR$79E1,$00,$0B"
B $79EC,$01 Terminator.
N $79ED Message #N$1C.
  $79ED,$01 "#STR$79ED,$00,$01"
B $79EE,$01 Terminator.
N $79EF Message #N$1D.
  $79EF,$03 "#STR$79EF,$00,$03"
B $79F2,$01 Terminator.
N $79F3 Message #N$1E.
  $79F3,$05 "#STR$79F3,$00,$05"
B $79F8,$01 Terminator.
N $79F9 Message #N$1F.
  $79F9,$0B "#STR$79F9,$00,$0B"
B $7A04,$01 Terminator.
N $7A05 Message #N$20.
  $7A05,$01 "#STR$7A05,$00,$01"
B $7A06,$01 Terminator.
N $7A07 Message #N$21.
  $7A07,$03 "#STR$7A07,$00,$03"
B $7A0A,$01 Terminator.
N $7A0B Message #N$22.
  $7A0B,$05 "#STR$7A0B,$00,$05"
B $7A10,$01 Terminator.
N $7A11 Message #N$23.
  $7A11,$0B "#STR$7A11,$00,$0B"
B $7A1C,$01 Terminator.
N $7A1D Message #N$24.
  $7A1D,$01 "#STR$7A1D,$00,$01"
B $7A1E,$01 Terminator.
N $7A1F Message #N$25.
  $7A1F,$03 "#STR$7A1F,$00,$03"
B $7A22,$01 Terminator.
N $7A23 Message #N$26.
  $7A23,$05 "#STR$7A23,$00,$05"
B $7A28,$01 Terminator.
N $7A29 Message #N$27.
  $7A29,$0B "#STR$7A29,$00,$0B"
B $7A34,$01 Terminator.
N $7A35 Message #N$28.
  $7A35,$01 "#STR$7A35,$00,$01"
B $7A36,$01 Terminator.
N $7A37 Message #N$29.
  $7A37,$03 "#STR$7A37,$00,$03"
B $7A3A,$01 Terminator.
N $7A3B Message #N$2A.
  $7A3B,$05 "#STR$7A3B,$00,$05"
B $7A40,$01 Terminator.
N $7A41 Message #N$2B.
  $7A41,$0B "#STR$7A41,$00,$0B"
B $7A4C,$01 Terminator.
N $7A4D Message #N$2C.
  $7A4D,$01 "#STR$7A4D,$00,$01"
B $7A4E,$01 Terminator.
N $7A4F Message #N$2D.
  $7A4F,$03 "#STR$7A4F,$00,$03"
B $7A52,$01 Terminator.
N $7A53 Message #N$2E.
  $7A53,$05 "#STR$7A53,$00,$05"
B $7A58,$01 Terminator.
N $7A59 Message #N$2F.
  $7A59,$0B "#STR$7A59,$00,$0B"
B $7A64,$01 Terminator.
N $7A65 Message #N$30.
  $7A65,$01 "#STR$7A65,$00,$01"
B $7A66,$01 Terminator.

t $7A67 Messaging: You have a direct flight to
@ $7A67 label=Messaging_YouHaveADirectFlightTo
D $7A67 Message #N$31 is printed using #R$6E16.
B $7A67,$03 Set the print position.
  $7A6A,$1B "#STR$7A6A,$00,$1B"
B $7A85,$01 Newline.
  $7A86,$13 "#STR$7A86,$00,$13"
B $7A99,$01 Terminator.

t $7A9A Messaging: It feels good to have a bite
@ $7A9A label=Messaging_ItFeelsGoodToHaveA
D $7A9A Message #N$32 is printed using #R$6E16.
B $7A9A,$03 Set the print position.
  $7A9D,$1C "#STR$7A9D,$00,$1C"
B $7AB9,$01 Newline.
  $7ABA,$07 "#STR$7ABA,$00,$07"
B $7AC1,$01 Terminator.

t $7AC2 Messaging: You may pass
@ $7AC2 label=Messaging_YouMayPass
D $7AC2 Message #N$33 is printed using #R$6E16.
B $7AC2,$03 Set the print position.
  $7AC5,$10 "#STR$7AC5,$00,$10"
B $7AD5,$01 Newline.
  $7AD6,$17 "#STR$7AD6,$00,$17"
B $7AED,$01 Terminator.

t $7AEE Messaging: Hey! You there! I'm taking
@ $7AEE label=Messaging_HeyYouThereImTaking
D $7AEE Message #N$34 is printed using #R$6E16.
B $7AEE,$03 Set the print position.
  $7AF1,$1A "#STR$7AF1,$00,$1A"
B $7B0B,$01 Newline.
  $7B0C,$1A "#STR$7B0C,$00,$1A"
B $7B26,$01 Terminator.

t $7B27 Messaging: Thank-you sir, look you lost
@ $7B27 label=Messaging_ThankyouSirLookYouLost
D $7B27 Message #N$35 is printed using #R$6E16.
B $7B27,$03 Set the print position.
  $7B2A,$1C "#STR$7B2A,$00,$1C"
B $7B46,$01 Newline.
  $7B47,$05 "#STR$7B47,$00,$05"
B $7B4C,$01 Terminator.

t $7B4D Messaging: If you are going to Las Vegas
@ $7B4D label=Messaging_IfYouAreGoingToLas
D $7B4D Message #N$36 is printed using #R$6E16.
B $7B4D,$03 Set the print position.
  $7B50,$1D "#STR$7B50,$00,$1D"
B $7B6D,$01 Newline.
  $7B6E,$18 "#STR$7B6E,$00,$18"
B $7B86,$01 Terminator.

t $7B87 Messaging: Ladies and Gentlemen, good
@ $7B87 label=Messaging_LadiesAndGentlemenGood
D $7B87 Message #N$37 is printed using #R$6E16.
B $7B87,$03 Set the print position.
  $7B8A,$1A "#STR$7B8A,$00,$1A"
B $7BA4,$01 Newline.
  $7BA5,$1D "#STR$7BA5,$00,$1D"
B $7BC2,$01 Newline.
  $7BC3,$1D "#STR$7BC3,$00,$1D"
B $7BE0,$01 Terminator.

t $7BE1 Messaging: Fasten your seat-belts,we are
@ $7BE1 label=Messaging_FastenYourSeatbeltsWeAre
D $7BE1 Message #N$38 is printed using #R$6E16.
B $7BE1,$03 Set the print position.
  $7BE4,$1D "#STR$7BE4,$00,$1D"
B $7C01,$01 Newline.
  $7C02,$0B "#STR$7C02,$00,$0B"
B $7C0D,$01 Terminator.

t $7C0E Messaging: Nobody move, this is a hijack
@ $7C0E label=Messaging_NobodyMoveThisIsAHijack
D $7C0E Message #N$39 is printed using #R$6E16.
B $7C0E,$03 Set the print position.
  $7C11,$1E "#STR$7C11,$00,$1E"
B $7C2F,$01 Terminator.

t $7C30 Messaging: I want 10 balls of moss green
@ $7C30 label=Messaging_IWantBallsOfMossGreenWool
D $7C30 Message #N$3A is printed using #R$6E16.
B $7C30,$03 Set the print position.
  $7C33,$1D "#STR$7C33,$00,$1D"
B $7C50,$01 Newline.
  $7C51,$1A "#STR$7C51,$00,$1A"
B $7C6B,$01 Newline.
  $7C6C,$1A "#STR$7C6C,$00,$1A"
B $7C86,$01 Terminator.

t $7C87 Messaging: Hurry up,I'm getting annoyed
@ $7C87 label=Messaging_HurryUpImGettingAnnoyed
D $7C87 Message #N$3B is printed using #R$6E16.
B $7C87,$03 Set the print position.
  $7C8A,$1D "#STR$7C8A,$00,$1D"
B $7CA7,$01 Terminator.

t $7CA8 Messaging: That's it, I'm annoyed now
@ $7CA8 label=Messaging_ThatsItImAnnoyedNow
D $7CA8 Message #N$3C is printed using #R$6E16.
B $7CA8,$03 Set the print position.
  $7CAB,$1B "#STR$7CAB,$00,$1B"
B $7CC6,$01 Terminator.

t $7CC7 Messaging: After an otherwise uneventful
@ $7CC7 label=Messaging_AfterAnOtherwiseUneventful
D $7CC7 Message #N$3D is printed using #R$6E16.
B $7CC7,$03 Set the print position.
  $7CCA,$1D "#STR$7CCA,$00,$1D"
B $7CE7,$01 Newline.
  $7CE8,$0A "#STR$7CE8,$00,$0A"
B $7CF2,$01 Terminator.

t $7CF3 Messaging: Here you are in Las Vegas
@ $7CF3 label=Messaging_HereYouAreInLasVegas
D $7CF3 Message #N$3E is printed using #R$6E16.
B $7CF3,$03 Set the print position.
  $7CF6,$19 "#STR$7CF6,$00,$19"
B $7D0F,$01 Newline.
  $7D10,$09 "#STR$7D10,$00,$09"
B $7D19,$01 Terminator.

t $7D1A Messaging: Heavens!My favourite newspaper
@ $7D1A label=Messaging_HeavensMyFavouriteNewspaper
D $7D1A Message #N$3F is printed using #R$6E16.
B $7D1A,$03 Set the print position.
  $7D1D,$1E "#STR$7D1D,$00,$1E"
B $7D3B,$01 Newline.
  $7D3C,$1A "#STR$7D3C,$00,$1A"
B $7D56,$01 Newline.
  $7D57,$06 "#STR$7D57,$00,$06"
B $7D5D,$01 Terminator.

t $7D5E Messaging: You've missed the time of the
@ $7D5E label=Messaging_YouveMissedTheTimeOfThe
D $7D5E Message #N$40 is printed using #R$6E16.
B $7D5E,$03 Set the print position.
  $7D61,$1D "#STR$7D61,$00,$1D"
B $7D7E,$01 Newline.
  $7D7F,$07 "#STR$7D7F,$00,$07"
B $7D86,$01 Terminator.

t $7D87 Messaging: What a shame,you caught the
@ $7D87 label=Messaging_WhatAShameYouCaughtThe
D $7D87 Message #N$41 is printed using #R$6E16.
B $7D87,$03 Set the print position.
  $7D8A,$1B "#STR$7D8A,$00,$1B"
B $7DA5,$01 Newline.
  $7DA6,$0D "#STR$7DA6,$00,$0D"
B $7DB3,$01 Terminator.

t $7DB4 Messaging: What a shame you were taken
@ $7DB4 label=Messaging_WhatAShameYouWereTaken
D $7DB4 Message #N$42 is printed using #R$6E16.
B $7DB4,$03 Set the print position.
  $7DB7,$1B "#STR$7DB7,$00,$1B"
B $7DD2,$01 Newline.
  $7DD3,$16 "#STR$7DD3,$00,$16"
B $7DE9,$01 Terminator.

t $7DEA Messaging: Ah! These civil servants
@ $7DEA label=Messaging_AhTheseCivilServants
D $7DEA Message #N$43 is printed using #R$6E16.
B $7DEA,$03 Set the print position.
  $7DED,$19 "#STR$7DED,$00,$19"
B $7E06,$01 Terminator.

t $7E07 Messaging: You shouldn't annoy a madman
@ $7E07 label=Messaging_YouShouldntAnnoyAMadman
D $7E07 Message #N$44 is printed using #R$6E16.
B $7E07,$03 Set the print position.
  $7E0A,$1D "#STR$7E0A,$00,$1D"
B $7E27,$01 Terminator.

t $7E28 Messaging: Type 'S' to start again
@ $7E28 label=Messaging_TypeSToStartAgain
D $7E28 Message #N$45 is printed using #R$6E16.
B $7E28,$03 Set the print position.
  $7E2B,$17 "#STR$7E2B,$00,$17"
B $7E42,$01 Newline.
  $7E43,$15 "#STR$7E43,$00,$15"
B $7E58,$01 Terminator.

t $7E59 Messaging: Press any key to start again
@ $7E59 label=Messaging_PressAnyKeyToStartAgain
D $7E59 Message #N$46 is printed using #R$6E16.
B $7E59,$03 Set the print position.
  $7E5C,$1D "#STR$7E5C,$00,$1D"
B $7E79,$01 Terminator.

t $7E7A Messaging: Put the 2nd side of the tape
@ $7E7A label=Messaging_PutTheSecondSideOfTheTape
D $7E7A Message #N$47 is printed using #R$6E16.
B $7E7A,$03 Set the print position.
  $7E7D,$1C "#STR$7E7D,$00,$1C"
B $7E99,$01 Newline.
  $7E9A,$1B "#STR$7E9A,$00,$1B"
B $7EB5,$01 Newline.
  $7EB6,$0C "#STR$7EB6,$00,$0C"
B $7EC2,$01 Terminator.

t $7EC3 Messaging: Here is your code to continue
@ $7EC3 label=Messaging_HereIsYourCodeToContinue
D $7EC3 Message #N$48 is printed using #R$6E16.
B $7EC3,$03 Set the print position.
  $7EC6,$1D "#STR$7EC6,$00,$1D"
B $7EE3,$01 Terminator.

t $7EE4 Messaging: Why are you staring at me like
@ $7EE4 label=Messaging_WhyAreYouStaringAtMe
D $7EE4 Message #N$49 is printed using #R$6E16.
B $7EE4,$03 Set the print position.
  $7EE7,$1E "#STR$7EE7,$00,$1E"
B $7F05,$01 Newline.
  $7F06,$05 "#STR$7F06,$00,$05"
B $7F0B,$01 Terminator.

t $7F0C Messaging: Hard luck, I warned you
@ $7F0C label=Messaging_HardLuckIWarnedYou
D $7F0C Message #N$4A is printed using #R$6E16.
B $7F0C,$03 Set the print position.
  $7F0F,$18 "#STR$7F0F,$00,$18"
B $7F27,$01 Terminator.

t $7F28 Messaging: These Californians are so
@ $7F28 label=Messaging_TheseCaliforniansAreSo
D $7F28 Message #N$4B is printed using #R$6E16.
B $7F28,$03 Set the print position.
  $7F2B,$19 "#STR$7F2B,$00,$19"
B $7F44,$01 Newline.
  $7F45,$0F "#STR$7F45,$00,$0F"
B $7F54,$01 Terminator.

t $7F55 Messaging: Ah, I like people who have a
@ $7F55 label=Messaging_AhILikePeopleWhoHave
D $7F55 Message #N$4C is printed using #R$6E16.
B $7F55,$03 Set the print position.
  $7F58,$1C "#STR$7F58,$00,$1C"
B $7F74,$01 Newline.
  $7F75,$10 "#STR$7F75,$00,$10"
B $7F85,$01 Terminator.

t $7F86 Messaging: What a shame you caught the
@ $7F86 label=Messaging_WhatAShameYouCaughtThe_Second
D $7F86 Message #N$4D is printed using #R$6E16.
B $7F86,$03 Set the print position.
  $7F89,$1B "#STR$7F89,$00,$1B"
B $7FA4,$01 Newline.
  $7FA5,$0A "#STR$7FA5,$00,$0A"
B $7FAF,$01 Terminator.

t $7FB0 Messaging: And what's more, you are
@ $7FB0 label=Messaging_AndWhatsMoreYouAre
D $7FB0 Message #N$4E is printed using #R$6E16.
B $7FB0,$03 Set the print position.
  $7FB3,$18 "#STR$7FB3,$00,$18"
B $7FCB,$01 Newline.
  $7FCC,$1C "#STR$7FCC,$00,$1C"
B $7FE8,$01 Terminator.

t $7FE9 Messaging: Press any key to continue
@ $7FE9 label=Messaging_PressAnyKeyToContinue
D $7FE9 Message #N$4F is printed using #R$6E16.
B $7FE9,$03 Set the print position.
  $7FEC,$1A "#STR$7FEC,$00,$1A"
B $8006,$01 Terminator.

t $8007 Messaging: Enter your code
@ $8007 label=Messaging_EnterYourCode
D $8007 Message #N$50 is printed using #R$6E16.
  $8007,$1B "#STR$8007,$00,$1B"
B $8022,$01 Terminator.

t $8023 Messaging: Blank Line
@ $8023 label=Messaging_BlankLine
D $8023 Message #N$51 is printed using #R$6E16.
B $8023,$03 Set the print position.
  $8026,$1E "#STR$8026,$00,$1E"
B $8044,$01 Terminator.

b $8045 Leftover Data
@ $8045 label=Leftover_Data
D $8045 Part of two messages and a piece of the tape loader, which look like
. remains from an earlier build.
T $8045,$06 "#STR$8045,$00,$06"
B $804B,$01 Newline.
T $804C,$1C "#STR$804C,$00,$1C"
B $8068,$01
B $8069,$03 Set the print position.
T $806C,$14 "#STR$806C,$00,$14"
B $8080,$02
T $8082,$01 "#STR$8082,$00,$01"
B $8083,$01
T $8084,$01 "#STR$8084,$00,$01"
B $8085,$01
T $8086,$01 "#STR$8086,$00,$01"
B $8087,$03
T $808A,$01 "#STR$808A,$00,$01"
B $808B,$02
T $808D,$01 "#STR$808D,$00,$01"
B $808E,$02

b $8090 Graphics: Blank Item
@ $8090 label=Graphics_Blank_Item
N $8090 #PICTURE($8090)
  $8090,$01 Width: #N(#PEEK(#PC)) bytes.
  $8091,$01 Height: #N(#PEEK(#PC)) rows.
  $8092,$01 #CELLCOLOUR(#PEEK(#PC))
  $8093,$01 Tile: #N(#PEEK(#PC)).
L $8092,$02,$09
  $80A4,$08 #UDG(#PC)

b $80AC Graphics: Teapot
@ $80AC label=Graphics_Teapot
N $80AC #PICTURE($80AC)
  $80AC,$01 Width: #N(#PEEK(#PC)) bytes.
  $80AD,$01 Height: #N(#PEEK(#PC)) rows.
  $80AE,$01 #CELLCOLOUR(#PEEK(#PC))
  $80AF,$01 Tile: #N(#PEEK(#PC)).
L $80AE,$02,$09
  $80C0,$08 #UDG(#PC)
L $80C0,$08,$08

b $8100 Graphics: Axe
@ $8100 label=Graphics_Axe
N $8100 #PICTURE($8100)
  $8100,$01 Width: #N(#PEEK(#PC)) bytes.
  $8101,$01 Height: #N(#PEEK(#PC)) rows.
  $8102,$01 #CELLCOLOUR(#PEEK(#PC))
  $8103,$01 Tile: #N(#PEEK(#PC)).
L $8102,$02,$06
  $810E,$08 #UDG(#PC)
L $810E,$08,$06

b $813E Graphics: Cat
@ $813E label=Graphics_Cat
N $813E #PICTURE($813E)
  $813E,$01 Width: #N(#PEEK(#PC)) bytes.
  $813F,$01 Height: #N(#PEEK(#PC)) rows.
  $8140,$01 #CELLCOLOUR(#PEEK(#PC))
  $8141,$01 Tile: #N(#PEEK(#PC)).
L $8140,$02,$09
  $8152,$08 #UDG(#PC)
L $8152,$08,$09

b $819A Graphics: Typewriter
@ $819A label=Graphics_Typewriter
N $819A #PICTURE($819A)
  $819A,$01 Width: #N(#PEEK(#PC)) bytes.
  $819B,$01 Height: #N(#PEEK(#PC)) rows.
  $819C,$01 #CELLCOLOUR(#PEEK(#PC))
  $819D,$01 Tile: #N(#PEEK(#PC)).
L $819C,$02,$09
  $81AE,$08 #UDG(#PC)
L $81AE,$08,$09

b $81F6 Graphics: Mirrored Boot
@ $81F6 label=Graphics_Mirrored_Boot
D $81F6 Nothing in the game draws this picture. It is a mirror image of
. #R$8252.
N $81F6 #PICTURE($81F6)
  $81F6,$01 Width: #N(#PEEK(#PC)) bytes.
  $81F7,$01 Height: #N(#PEEK(#PC)) rows.
  $81F8,$01 #CELLCOLOUR(#PEEK(#PC))
  $81F9,$01 Tile: #N(#PEEK(#PC)).
L $81F8,$02,$09
  $820A,$08 #UDG(#PC)
L $820A,$08,$09

b $8252 Graphics: Boot
@ $8252 label=Graphics_Boot
N $8252 #PICTURE($8252)
  $8252,$01 Width: #N(#PEEK(#PC)) bytes.
  $8253,$01 Height: #N(#PEEK(#PC)) rows.
  $8254,$01 #CELLCOLOUR(#PEEK(#PC))
  $8255,$01 Tile: #N(#PEEK(#PC)).
L $8254,$02,$09
  $8266,$08 #UDG(#PC)
L $8266,$08,$09

b $82AE Graphics: Comb
@ $82AE label=Graphics_Comb
N $82AE #PICTURE($82AE)
  $82AE,$01 Width: #N(#PEEK(#PC)) bytes.
  $82AF,$01 Height: #N(#PEEK(#PC)) rows.
  $82B0,$01 #CELLCOLOUR(#PEEK(#PC))
  $82B1,$01 Tile: #N(#PEEK(#PC)).
L $82B0,$02,$06
  $82BC,$08 #UDG(#PC)
L $82BC,$08,$05

b $82E4 Graphics: Horseshoe
@ $82E4 label=Graphics_Horseshoe
N $82E4 #PICTURE($82E4)
  $82E4,$01 Width: #N(#PEEK(#PC)) bytes.
  $82E5,$01 Height: #N(#PEEK(#PC)) rows.
  $82E6,$01 #CELLCOLOUR(#PEEK(#PC))
  $82E7,$01 Tile: #N(#PEEK(#PC)).
L $82E6,$02,$09
  $82F8,$08 #UDG(#PC)
L $82F8,$08,$08

b $8338 Graphics: Banana
@ $8338 label=Graphics_Banana
N $8338 #PICTURE($8338)
  $8338,$01 Width: #N(#PEEK(#PC)) bytes.
  $8339,$01 Height: #N(#PEEK(#PC)) rows.
  $833A,$01 #CELLCOLOUR(#PEEK(#PC))
  $833B,$01 Tile: #N(#PEEK(#PC)).
L $833A,$02,$09
  $834C,$08 #UDG(#PC)
L $834C,$08,$07

b $8384 Graphics: Passport
@ $8384 label=Graphics_Passport
N $8384 #PICTURE($8384)
  $8384,$01 Width: #N(#PEEK(#PC)) bytes.
  $8385,$01 Height: #N(#PEEK(#PC)) rows.
  $8386,$01 #CELLCOLOUR(#PEEK(#PC))
  $8387,$01 Tile: #N(#PEEK(#PC)).
L $8386,$02,$06
  $8392,$08 #UDG(#PC)
L $8392,$08,$06

b $83C2 Graphics: Beaver
@ $83C2 label=Graphics_Beaver
N $83C2 #PICTURE($83C2)
  $83C2,$01 Width: #N(#PEEK(#PC)) bytes.
  $83C3,$01 Height: #N(#PEEK(#PC)) rows.
  $83C4,$01 #CELLCOLOUR(#PEEK(#PC))
  $83C5,$01 Tile: #N(#PEEK(#PC)).
L $83C4,$02,$09
  $83D6,$08 #UDG(#PC)
L $83D6,$08,$08

b $8416 Graphics: Watch
@ $8416 label=Graphics_Watch
N $8416 #PICTURE($8416)
  $8416,$01 Width: #N(#PEEK(#PC)) bytes.
  $8417,$01 Height: #N(#PEEK(#PC)) rows.
  $8418,$01 #CELLCOLOUR(#PEEK(#PC))
  $8419,$01 Tile: #N(#PEEK(#PC)).
L $8418,$02,$03
  $841E,$08 #UDG(#PC)
L $841E,$08,$02

b $842E Graphics: Saw
@ $842E label=Graphics_Saw
N $842E #PICTURE($842E)
  $842E,$01 Width: #N(#PEEK(#PC)) bytes.
  $842F,$01 Height: #N(#PEEK(#PC)) rows.
  $8430,$01 #CELLCOLOUR(#PEEK(#PC))
  $8431,$01 Tile: #N(#PEEK(#PC)).
L $8430,$02,$03
  $8436,$08 #UDG(#PC)
L $8436,$08,$03

b $844E Graphics: Camera
@ $844E label=Graphics_Camera
N $844E #PICTURE($844E)
  $844E,$01 Width: #N(#PEEK(#PC)) bytes.
  $844F,$01 Height: #N(#PEEK(#PC)) rows.
  $8450,$01 #CELLCOLOUR(#PEEK(#PC))
  $8451,$01 Tile: #N(#PEEK(#PC)).
L $8450,$02,$06
  $845C,$08 #UDG(#PC)
L $845C,$08,$06

b $848C Graphics: Pen
@ $848C label=Graphics_Pen
N $848C #PICTURE($848C)
  $848C,$01 Width: #N(#PEEK(#PC)) bytes.
  $848D,$01 Height: #N(#PEEK(#PC)) rows.
  $848E,$01 #CELLCOLOUR(#PEEK(#PC))
  $848F,$01 Tile: #N(#PEEK(#PC)).
L $848E,$02,$03
  $8494,$08 #UDG(#PC)
L $8494,$08,$03

b $84AC Graphics: Necklace
@ $84AC label=Graphics_Necklace
N $84AC #PICTURE($84AC)
  $84AC,$01 Width: #N(#PEEK(#PC)) bytes.
  $84AD,$01 Height: #N(#PEEK(#PC)) rows.
  $84AE,$01 #CELLCOLOUR(#PEEK(#PC))
  $84AF,$01 Tile: #N(#PEEK(#PC)).
L $84AE,$02,$04
  $84B6,$08 #UDG(#PC)
L $84B6,$08,$04

b $84D6 Graphics: Torch
@ $84D6 label=Graphics_Torch
N $84D6 #PICTURE($84D6)
  $84D6,$01 Width: #N(#PEEK(#PC)) bytes.
  $84D7,$01 Height: #N(#PEEK(#PC)) rows.
  $84D8,$01 #CELLCOLOUR(#PEEK(#PC))
  $84D9,$01 Tile: #N(#PEEK(#PC)).
L $84D8,$02,$06
  $84E4,$08 #UDG(#PC)
L $84E4,$08,$06

b $8514 Graphics: Knife
@ $8514 label=Graphics_Knife
N $8514 #PICTURE($8514)
  $8514,$01 Width: #N(#PEEK(#PC)) bytes.
  $8515,$01 Height: #N(#PEEK(#PC)) rows.
  $8516,$01 #CELLCOLOUR(#PEEK(#PC))
  $8517,$01 Tile: #N(#PEEK(#PC)).
L $8516,$02,$03
  $851C,$08 #UDG(#PC)
L $851C,$08,$03

b $8534 Graphics: Candlestick
@ $8534 label=Graphics_Candlestick
N $8534 #PICTURE($8534)
  $8534,$01 Width: #N(#PEEK(#PC)) bytes.
  $8535,$01 Height: #N(#PEEK(#PC)) rows.
  $8536,$01 #CELLCOLOUR(#PEEK(#PC))
  $8537,$01 Tile: #N(#PEEK(#PC)).
L $8536,$02,$09
  $8548,$08 #UDG(#PC)
L $8548,$08,$07

b $8580 Graphics: Bottle
@ $8580 label=Graphics_Bottle
N $8580 #PICTURE($8580)
  $8580,$01 Width: #N(#PEEK(#PC)) bytes.
  $8581,$01 Height: #N(#PEEK(#PC)) rows.
  $8582,$01 #CELLCOLOUR(#PEEK(#PC))
  $8583,$01 Tile: #N(#PEEK(#PC)).
L $8582,$02,$06
  $858E,$08 #UDG(#PC)
L $858E,$08,$06

b $85BE Graphics: Iron
@ $85BE label=Graphics_Iron
N $85BE #PICTURE($85BE)
  $85BE,$01 Width: #N(#PEEK(#PC)) bytes.
  $85BF,$01 Height: #N(#PEEK(#PC)) rows.
  $85C0,$01 #CELLCOLOUR(#PEEK(#PC))
  $85C1,$01 Tile: #N(#PEEK(#PC)).
L $85C0,$02,$06
  $85CC,$08 #UDG(#PC)
L $85CC,$08,$06

b $85FC Graphics: Cactus
@ $85FC label=Graphics_Cactus
N $85FC #PICTURE($85FC)
  $85FC,$01 Width: #N(#PEEK(#PC)) bytes.
  $85FD,$01 Height: #N(#PEEK(#PC)) rows.
  $85FE,$01 #CELLCOLOUR(#PEEK(#PC))
  $85FF,$01 Tile: #N(#PEEK(#PC)).
L $85FE,$02,$06
  $860A,$08 #UDG(#PC)
L $860A,$08,$06

b $863A Graphics: Trumpet
@ $863A label=Graphics_Trumpet
N $863A #PICTURE($863A)
  $863A,$01 Width: #N(#PEEK(#PC)) bytes.
  $863B,$01 Height: #N(#PEEK(#PC)) rows.
  $863C,$01 #CELLCOLOUR(#PEEK(#PC))
  $863D,$01 Tile: #N(#PEEK(#PC)).
L $863C,$02,$06
  $8648,$08 #UDG(#PC)
L $8648,$08,$06

b $8678 Graphics: Left Fence Planks
@ $8678 label=Graphics_Left_Fence_Planks
N $8678 #PICTURE($8678)
  $8678,$01 Width: #N(#PEEK(#PC)) bytes.
  $8679,$01 Height: #N(#PEEK(#PC)) rows.
  $867A,$01 #CELLCOLOUR(#PEEK(#PC))
  $867B,$01 Tile: #N(#PEEK(#PC)).
L $867A,$02,$28
  $86CA,$08 #UDG(#PC)
L $86CA,$08,$04

b $86EA Graphics: Town Center Sign
@ $86EA label=Graphics_Town_Center_Sign
N $86EA #PICTURE($86EA)
  $86EA,$01 Width: #N(#PEEK(#PC)) bytes.
  $86EB,$01 Height: #N(#PEEK(#PC)) rows.
  $86EC,$01 #CELLCOLOUR(#PEEK(#PC))
  $86ED,$01 Tile: #N(#PEEK(#PC)).
L $86EC,$02,$2D
  $8746,$08 #UDG(#PC)
L $8746,$08,$1A

b $8816 Graphics: Right Fence End
@ $8816 label=Graphics_Right_Fence_End
N $8816 #PICTURE($8816)
  $8816,$01 Width: #N(#PEEK(#PC)) bytes.
  $8817,$01 Height: #N(#PEEK(#PC)) rows.
  $8818,$01 #CELLCOLOUR(#PEEK(#PC))
  $8819,$01 Tile: #N(#PEEK(#PC)).
L $8818,$02,$64
  $88E0,$08 #UDG(#PC)
L $88E0,$08,$12

b $8970 Graphics: First Stranger Face
@ $8970 label=Graphics_First_Stranger_Face
N $8970 #PICTURE($8970)
  $8970,$01 Width: #N(#PEEK(#PC)) bytes.
  $8971,$01 Height: #N(#PEEK(#PC)) rows.
  $8972,$01 #CELLCOLOUR(#PEEK(#PC))
  $8973,$01 Tile: #N(#PEEK(#PC)).
L $8972,$02,$60
  $8A32,$08 #UDG(#PC)
L $8A32,$08,$4B

b $8C8A Graphics: Left Fence End
@ $8C8A label=Graphics_Left_Fence_End
N $8C8A #PICTURE($8C8A)
  $8C8A,$01 Width: #N(#PEEK(#PC)) bytes.
  $8C8B,$01 Height: #N(#PEEK(#PC)) rows.
  $8C8C,$01 #CELLCOLOUR(#PEEK(#PC))
  $8C8D,$01 Tile: #N(#PEEK(#PC)).
L $8C8C,$02,$64
  $8D54,$08 #UDG(#PC)
L $8D54,$08,$12

b $8DE4 Graphics: Right Fence Planks
@ $8DE4 label=Graphics_Right_Fence_Planks
N $8DE4 #PICTURE($8DE4)
  $8DE4,$01 Width: #N(#PEEK(#PC)) bytes.
  $8DE5,$01 Height: #N(#PEEK(#PC)) rows.
  $8DE6,$01 #CELLCOLOUR(#PEEK(#PC))
  $8DE7,$01 Tile: #N(#PEEK(#PC)).
L $8DE6,$02,$28
  $8E36,$08 #UDG(#PC)
L $8E36,$08,$04

b $8E56 Graphics: Airport Sign
@ $8E56 label=Graphics_Airport_Sign
N $8E56 #PICTURE($8E56)
  $8E56,$01 Width: #N(#PEEK(#PC)) bytes.
  $8E57,$01 Height: #N(#PEEK(#PC)) rows.
  $8E58,$01 #CELLCOLOUR(#PEEK(#PC))
  $8E59,$01 Tile: #N(#PEEK(#PC)).
L $8E58,$02,$2D
  $8EB2,$08 #UDG(#PC)
L $8EB2,$08,$1A

b $8F82 Graphics: Second Stranger Face
@ $8F82 label=Graphics_Second_Stranger_Face
N $8F82 #PICTURE($8F82)
  $8F82,$01 Width: #N(#PEEK(#PC)) bytes.
  $8F83,$01 Height: #N(#PEEK(#PC)) rows.
  $8F84,$01 #CELLCOLOUR(#PEEK(#PC))
  $8F85,$01 Tile: #N(#PEEK(#PC)).
L $8F84,$02,$60
  $9044,$08 #UDG(#PC)
L $9044,$08,$52

b $92D4 Graphics: Bus Map
@ $92D4 label=Graphics_Bus_Map
N $92D4 #PICTURE($92D4)
  $92D4,$01 Width: #N(#PEEK(#PC)) bytes.
  $92D5,$01 Height: #N(#PEEK(#PC)) rows.
  $92D6,$01 #CELLCOLOUR(#PEEK(#PC))
  $92D7,$01 Tile: #N(#PEEK(#PC)).
L $92D6,$02,$0160
  $9596,$08 #UDG(#PC)
L $9596,$08,$F3

b $9D2E Graphics: First Stranger First Mouth
@ $9D2E label=Graphics_First_Stranger_First_Mouth
N $9D2E #PICTURE($9D2E)
  $9D2E,$01 Width: #N(#PEEK(#PC)) bytes.
  $9D2F,$01 Height: #N(#PEEK(#PC)) rows.
  $9D30,$01 #CELLCOLOUR(#PEEK(#PC))
  $9D31,$01 Tile: #N(#PEEK(#PC)).
L $9D30,$02,$04
  $9D38,$08 #UDG(#PC)
L $9D38,$08,$04

b $9D58 Graphics: First Stranger Second Mouth
@ $9D58 label=Graphics_First_Stranger_Second_Mouth
N $9D58 #PICTURE($9D58)
  $9D58,$01 Width: #N(#PEEK(#PC)) bytes.
  $9D59,$01 Height: #N(#PEEK(#PC)) rows.
  $9D5A,$01 #CELLCOLOUR(#PEEK(#PC))
  $9D5B,$01 Tile: #N(#PEEK(#PC)).
L $9D5A,$02,$04
  $9D62,$08 #UDG(#PC)
L $9D62,$08,$04

b $9D82 Graphics: Second Stranger First Mouth
@ $9D82 label=Graphics_Second_Stranger_First_Mouth
N $9D82 #PICTURE($9D82)
  $9D82,$01 Width: #N(#PEEK(#PC)) bytes.
  $9D83,$01 Height: #N(#PEEK(#PC)) rows.
  $9D84,$01 #CELLCOLOUR(#PEEK(#PC))
  $9D85,$01 Tile: #N(#PEEK(#PC)).
L $9D84,$02,$04
  $9D8C,$08 #UDG(#PC)
L $9D8C,$08,$04

b $9DAC Graphics: Second Stranger Second Mouth
@ $9DAC label=Graphics_Second_Stranger_Second_Mouth
N $9DAC #PICTURE($9DAC)
  $9DAC,$01 Width: #N(#PEEK(#PC)) bytes.
  $9DAD,$01 Height: #N(#PEEK(#PC)) rows.
  $9DAE,$01 #CELLCOLOUR(#PEEK(#PC))
  $9DAF,$01 Tile: #N(#PEEK(#PC)).
L $9DAE,$02,$04
  $9DB6,$08 #UDG(#PC)
L $9DB6,$08,$04

b $9DD6 Graphics: Second Stranger Third Mouth
@ $9DD6 label=Graphics_Second_Stranger_Third_Mouth
N $9DD6 #PICTURE($9DD6)
  $9DD6,$01 Width: #N(#PEEK(#PC)) bytes.
  $9DD7,$01 Height: #N(#PEEK(#PC)) rows.
  $9DD8,$01 #CELLCOLOUR(#PEEK(#PC))
  $9DD9,$01 Tile: #N(#PEEK(#PC)).
L $9DD8,$02,$04
  $9DE0,$08 #UDG(#PC)
L $9DE0,$08,$04

b $9E00 Graphics: Bus Number Nine
@ $9E00 label=Graphics_Bus_Number_Nine
N $9E00 #PICTURE($9E00)
  $9E00,$01 Width: #N(#PEEK(#PC)) bytes.
  $9E01,$01 Height: #N(#PEEK(#PC)) rows.
  $9E02,$01 #CELLCOLOUR(#PEEK(#PC))
  $9E03,$01 Tile: #N(#PEEK(#PC)).
L $9E02,$02,$06
  $9E0E,$08 #UDG(#PC)
L $9E0E,$08,$06

b $9E3E Graphics: Bus Number Three
@ $9E3E label=Graphics_Bus_Number_Three
N $9E3E #PICTURE($9E3E)
  $9E3E,$01 Width: #N(#PEEK(#PC)) bytes.
  $9E3F,$01 Height: #N(#PEEK(#PC)) rows.
  $9E40,$01 #CELLCOLOUR(#PEEK(#PC))
  $9E41,$01 Tile: #N(#PEEK(#PC)).
L $9E40,$02,$06
  $9E4C,$08 #UDG(#PC)
L $9E4C,$08,$06

b $9E7C Graphics: Bus Number Seven
@ $9E7C label=Graphics_Bus_Number_Seven
N $9E7C #PICTURE($9E7C)
  $9E7C,$01 Width: #N(#PEEK(#PC)) bytes.
  $9E7D,$01 Height: #N(#PEEK(#PC)) rows.
  $9E7E,$01 #CELLCOLOUR(#PEEK(#PC))
  $9E7F,$01 Tile: #N(#PEEK(#PC)).
L $9E7E,$02,$06
  $9E8A,$08 #UDG(#PC)
L $9E8A,$08,$06

b $9EBA Graphics: Bus Number Two
@ $9EBA label=Graphics_Bus_Number_Two
N $9EBA #PICTURE($9EBA)
  $9EBA,$01 Width: #N(#PEEK(#PC)) bytes.
  $9EBB,$01 Height: #N(#PEEK(#PC)) rows.
  $9EBC,$01 #CELLCOLOUR(#PEEK(#PC))
  $9EBD,$01 Tile: #N(#PEEK(#PC)).
L $9EBC,$02,$06
  $9EC8,$08 #UDG(#PC)
L $9EC8,$08,$06

b $9EF8 Graphics: Bus Number Four
@ $9EF8 label=Graphics_Bus_Number_Four
N $9EF8 #PICTURE($9EF8)
  $9EF8,$01 Width: #N(#PEEK(#PC)) bytes.
  $9EF9,$01 Height: #N(#PEEK(#PC)) rows.
  $9EFA,$01 #CELLCOLOUR(#PEEK(#PC))
  $9EFB,$01 Tile: #N(#PEEK(#PC)).
L $9EFA,$02,$06
  $9F06,$08 #UDG(#PC)
L $9F06,$08,$06

b $9F36 Graphics: Bus Bumper
@ $9F36 label=Graphics_Bus_Bumper
N $9F36 #PICTURE($9F36)
  $9F36,$01 Width: #N(#PEEK(#PC)) bytes.
  $9F37,$01 Height: #N(#PEEK(#PC)) rows.
  $9F38,$01 #CELLCOLOUR(#PEEK(#PC))
  $9F39,$01 Tile: #N(#PEEK(#PC)).
L $9F38,$02,$21
  $9F7A,$08 #UDG(#PC)
L $9F7A,$08,$11

b $A002 Graphics: Bus Cab
@ $A002 label=Graphics_Bus_Cab
N $A002 #PICTURE($A002)
  $A002,$01 Width: #N(#PEEK(#PC)) bytes.
  $A003,$01 Height: #N(#PEEK(#PC)) rows.
  $A004,$01 #CELLCOLOUR(#PEEK(#PC))
  $A005,$01 Tile: #N(#PEEK(#PC)).
L $A004,$02,$BE
  $A180,$08 #UDG(#PC)
L $A180,$08,$78

b $A540 Graphics: Bus Roof
@ $A540 label=Graphics_Bus_Roof
N $A540 #PICTURE($A540)
  $A540,$01 Width: #N(#PEEK(#PC)) bytes.
  $A541,$01 Height: #N(#PEEK(#PC)) rows.
  $A542,$01 #CELLCOLOUR(#PEEK(#PC))
  $A543,$01 Tile: #N(#PEEK(#PC)).
L $A542,$02,$09
  $A554,$08 #UDG(#PC)

b $A55C Graphics: Closed Bus Doors
@ $A55C label=Graphics_Closed_Bus_Doors
N $A55C #PICTURE($A55C)
  $A55C,$01 Width: #N(#PEEK(#PC)) bytes.
  $A55D,$01 Height: #N(#PEEK(#PC)) rows.
  $A55E,$01 #CELLCOLOUR(#PEEK(#PC))
  $A55F,$01 Tile: #N(#PEEK(#PC)).
L $A55E,$02,$87
  $A66C,$08 #UDG(#PC)
L $A66C,$08,$15

b $A714 Graphics: Bus Window
@ $A714 label=Graphics_Bus_Window
N $A714 #PICTURE($A714)
  $A714,$01 Width: #N(#PEEK(#PC)) bytes.
  $A715,$01 Height: #N(#PEEK(#PC)) rows.
  $A716,$01 #CELLCOLOUR(#PEEK(#PC))
  $A717,$01 Tile: #N(#PEEK(#PC)).
L $A716,$02,$42
  $A79A,$08 #UDG(#PC)
L $A79A,$08,$0F

b $A812 Graphics: Bus Step
@ $A812 label=Graphics_Bus_Step
N $A812 #PICTURE($A812)
  $A812,$01 Width: #N(#PEEK(#PC)) bytes.
  $A813,$01 Height: #N(#PEEK(#PC)) rows.
  $A814,$01 #CELLCOLOUR(#PEEK(#PC))
  $A815,$01 Tile: #N(#PEEK(#PC)).
L $A814,$02,$0E
  $A830,$08 #UDG(#PC)
L $A830,$08,$06

b $A860 Graphics: Open Bus Doors
@ $A860 label=Graphics_Open_Bus_Doors
N $A860 #PICTURE($A860)
  $A860,$01 Width: #N(#PEEK(#PC)) bytes.
  $A861,$01 Height: #N(#PEEK(#PC)) rows.
  $A862,$01 #CELLCOLOUR(#PEEK(#PC))
  $A863,$01 Tile: #N(#PEEK(#PC)).
L $A862,$02,$87
  $A970,$08 #UDG(#PC)
L $A970,$08,$18

b $AA30 Graphics: Prison Window
@ $AA30 label=Graphics_Prison_Window
N $AA30 #PICTURE($AA30)
  $AA30,$01 Width: #N(#PEEK(#PC)) bytes.
  $AA31,$01 Height: #N(#PEEK(#PC)) rows.
  $AA32,$01 #CELLCOLOUR(#PEEK(#PC))
  $AA33,$01 Tile: #N(#PEEK(#PC)).
L $AA32,$02,$0159
  $ACE4,$08 #UDG(#PC)
L $ACE4,$08,$B1

b $B26C Graphics: Prison Jug
@ $B26C label=Graphics_Prison_Jug
N $B26C #PICTURE($B26C)
  $B26C,$01 Width: #N(#PEEK(#PC)) bytes.
  $B26D,$01 Height: #N(#PEEK(#PC)) rows.
  $B26E,$01 #CELLCOLOUR(#PEEK(#PC))
  $B26F,$01 Tile: #N(#PEEK(#PC)).
L $B26E,$02,$60
  $B32E,$08 #UDG(#PC)
L $B32E,$08,$42

b $B53E Graphics: Spider Web
@ $B53E label=Graphics_Spider_Web
N $B53E #PICTURE($B53E)
  $B53E,$01 Width: #N(#PEEK(#PC)) bytes.
  $B53F,$01 Height: #N(#PEEK(#PC)) rows.
  $B540,$01 #CELLCOLOUR(#PEEK(#PC))
  $B541,$01 Tile: #N(#PEEK(#PC)).
L $B540,$02,$20
  $B580,$08 #UDG(#PC)
L $B580,$08,$12

b $B610 Graphics: Medicine Bottles
@ $B610 label=Graphics_Medicine_Bottles
N $B610 #PICTURE($B610)
  $B610,$01 Width: #N(#PEEK(#PC)) bytes.
  $B611,$01 Height: #N(#PEEK(#PC)) rows.
  $B612,$01 #CELLCOLOUR(#PEEK(#PC))
  $B613,$01 Tile: #N(#PEEK(#PC)).
L $B612,$02,$24
  $B65A,$08 #UDG(#PC)
L $B65A,$08,$19

b $B722 Graphics: Heart Monitor
@ $B722 label=Graphics_Heart_Monitor
N $B722 #PICTURE($B722)
  $B722,$01 Width: #N(#PEEK(#PC)) bytes.
  $B723,$01 Height: #N(#PEEK(#PC)) rows.
  $B724,$01 #CELLCOLOUR(#PEEK(#PC))
  $B725,$01 Tile: #N(#PEEK(#PC)).
L $B724,$02,$40
  $B7A4,$08 #UDG(#PC)
L $B7A4,$08,$1E

b $B894 Graphics: Hospital Bed
@ $B894 label=Graphics_Hospital_Bed
N $B894 #PICTURE($B894)
  $B894,$01 Width: #N(#PEEK(#PC)) bytes.
  $B895,$01 Height: #N(#PEEK(#PC)) rows.
  $B896,$01 #CELLCOLOUR(#PEEK(#PC))
  $B897,$01 Tile: #N(#PEEK(#PC)).
L $B896,$02,$84
  $B99E,$08 #UDG(#PC)
L $B99E,$08,$56

b $BC4E Graphics: Heart Monitor Cable
@ $BC4E label=Graphics_Heart_Monitor_Cable
N $BC4E #PICTURE($BC4E)
  $BC4E,$01 Width: #N(#PEEK(#PC)) bytes.
  $BC4F,$01 Height: #N(#PEEK(#PC)) rows.
  $BC50,$01 #CELLCOLOUR(#PEEK(#PC))
  $BC51,$01 Tile: #N(#PEEK(#PC)).
L $BC50,$02,$04
  $BC58,$08 #UDG(#PC)

b $BC60 Graphics: Traction Pulley
@ $BC60 label=Graphics_Traction_Pulley
N $BC60 #PICTURE($BC60)
  $BC60,$01 Width: #N(#PEEK(#PC)) bytes.
  $BC61,$01 Height: #N(#PEEK(#PC)) rows.
  $BC62,$01 #CELLCOLOUR(#PEEK(#PC))
  $BC63,$01 Tile: #N(#PEEK(#PC)).
L $BC62,$02,$08
  $BC72,$08 #UDG(#PC)
L $BC72,$08,$06

b $BCA2 Graphics: Bandaged Leg
@ $BCA2 label=Graphics_Bandaged_Leg
N $BCA2 #PICTURE($BCA2)
  $BCA2,$01 Width: #N(#PEEK(#PC)) bytes.
  $BCA3,$01 Height: #N(#PEEK(#PC)) rows.
  $BCA4,$01 #CELLCOLOUR(#PEEK(#PC))
  $BCA5,$01 Tile: #N(#PEEK(#PC)).
L $BCA4,$02,$60
  $BD64,$08 #UDG(#PC)
L $BD64,$08,$30

b $BEE4 Graphics: Drip Bottle
@ $BEE4 label=Graphics_Drip_Bottle
N $BEE4 #PICTURE($BEE4)
  $BEE4,$01 Width: #N(#PEEK(#PC)) bytes.
  $BEE5,$01 Height: #N(#PEEK(#PC)) rows.
  $BEE6,$01 #CELLCOLOUR(#PEEK(#PC))
  $BEE7,$01 Tile: #N(#PEEK(#PC)).
L $BEE6,$02,$32
  $BF4A,$08 #UDG(#PC)
L $BF4A,$08,$18

b $C00A Graphics: Drip Tube
@ $C00A label=Graphics_Drip_Tube
N $C00A #PICTURE($C00A)
  $C00A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C00B,$01 Height: #N(#PEEK(#PC)) rows.
  $C00C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C00D,$01 Tile: #N(#PEEK(#PC)).
L $C00C,$02,$06
  $C018,$08 #UDG(#PC)
L $C018,$08,$04

b $C038 Graphics: First Heart Trace
@ $C038 label=Graphics_First_Heart_Trace
N $C038 #PICTURE($C038)
  $C038,$01 Width: #N(#PEEK(#PC)) bytes.
  $C039,$01 Height: #N(#PEEK(#PC)) rows.
  $C03A,$01 #CELLCOLOUR(#PEEK(#PC))
  $C03B,$01 Tile: #N(#PEEK(#PC)).
L $C03A,$02,$12
  $C05E,$08 #UDG(#PC)
L $C05E,$08,$06

b $C08E Graphics: Second Heart Trace
@ $C08E label=Graphics_Second_Heart_Trace
N $C08E #PICTURE($C08E)
  $C08E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C08F,$01 Height: #N(#PEEK(#PC)) rows.
  $C090,$01 #CELLCOLOUR(#PEEK(#PC))
  $C091,$01 Tile: #N(#PEEK(#PC)).
L $C090,$02,$12
  $C0B4,$08 #UDG(#PC)
L $C0B4,$08,$05

b $C0DC Graphics: Third Heart Trace
@ $C0DC label=Graphics_Third_Heart_Trace
N $C0DC #PICTURE($C0DC)
  $C0DC,$01 Width: #N(#PEEK(#PC)) bytes.
  $C0DD,$01 Height: #N(#PEEK(#PC)) rows.
  $C0DE,$01 #CELLCOLOUR(#PEEK(#PC))
  $C0DF,$01 Tile: #N(#PEEK(#PC)).
L $C0DE,$02,$12
  $C102,$08 #UDG(#PC)
L $C102,$08,$06

b $C132 Graphics: Fourth Heart Trace
@ $C132 label=Graphics_Fourth_Heart_Trace
N $C132 #PICTURE($C132)
  $C132,$01 Width: #N(#PEEK(#PC)) bytes.
  $C133,$01 Height: #N(#PEEK(#PC)) rows.
  $C134,$01 #CELLCOLOUR(#PEEK(#PC))
  $C135,$01 Tile: #N(#PEEK(#PC)).
L $C134,$02,$12
  $C158,$08 #UDG(#PC)
L $C158,$08,$05

b $C180 Graphics: Nurse
@ $C180 label=Graphics_Nurse
N $C180 #PICTURE($C180)
  $C180,$01 Width: #N(#PEEK(#PC)) bytes.
  $C181,$01 Height: #N(#PEEK(#PC)) rows.
  $C182,$01 #CELLCOLOUR(#PEEK(#PC))
  $C183,$01 Tile: #N(#PEEK(#PC)).
L $C182,$02,$C6
  $C30E,$08 #UDG(#PC)
L $C30E,$08,$71

u $C696
  $C696,$34,$08

b $C6CA Graphics: Airport Officer First Mouth
@ $C6CA label=Graphics_Airport_Officer_First_Mouth
N $C6CA #PICTURE($C6CA)
  $C6CA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C6CB,$01 Height: #N(#PEEK(#PC)) rows.
  $C6CC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C6CD,$01 Tile: #N(#PEEK(#PC)).
L $C6CC,$02,$03
  $C6D2,$08 #UDG(#PC)
L $C6D2,$08,$03

b $C6EA Graphics: Airport Officer Second Mouth
@ $C6EA label=Graphics_Airport_Officer_Second_Mouth
N $C6EA #PICTURE($C6EA)
  $C6EA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C6EB,$01 Height: #N(#PEEK(#PC)) rows.
  $C6EC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C6ED,$01 Tile: #N(#PEEK(#PC)).
L $C6EC,$02,$03
  $C6F2,$08 #UDG(#PC)
L $C6F2,$08,$03

b $C70A Graphics: Airport Officer Third Mouth
@ $C70A label=Graphics_Airport_Officer_Third_Mouth
N $C70A #PICTURE($C70A)
  $C70A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C70B,$01 Height: #N(#PEEK(#PC)) rows.
  $C70C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C70D,$01 Tile: #N(#PEEK(#PC)).
L $C70C,$02,$03
  $C712,$08 #UDG(#PC)
L $C712,$08,$03

b $C72A Graphics: Doorman First Mouth
@ $C72A label=Graphics_Doorman_First_Mouth
N $C72A #PICTURE($C72A)
  $C72A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C72B,$01 Height: #N(#PEEK(#PC)) rows.
  $C72C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C72D,$01 Tile: #N(#PEEK(#PC)).
L $C72C,$02,$02
  $C730,$08 #UDG(#PC)
L $C730,$08,$02

b $C740 Graphics: Doorman Second Mouth
@ $C740 label=Graphics_Doorman_Second_Mouth
N $C740 #PICTURE($C740)
  $C740,$01 Width: #N(#PEEK(#PC)) bytes.
  $C741,$01 Height: #N(#PEEK(#PC)) rows.
  $C742,$01 #CELLCOLOUR(#PEEK(#PC))
  $C743,$01 Tile: #N(#PEEK(#PC)).
L $C742,$02,$02
  $C746,$08 #UDG(#PC)
L $C746,$08,$02

b $C756 Graphics: Doorman Third Mouth
@ $C756 label=Graphics_Doorman_Third_Mouth
N $C756 #PICTURE($C756)
  $C756,$01 Width: #N(#PEEK(#PC)) bytes.
  $C757,$01 Height: #N(#PEEK(#PC)) rows.
  $C758,$01 #CELLCOLOUR(#PEEK(#PC))
  $C759,$01 Tile: #N(#PEEK(#PC)).
L $C758,$02,$02
  $C75C,$08 #UDG(#PC)
L $C75C,$08,$02

b $C76C Graphics: Kerb
@ $C76C label=Graphics_Kerb
N $C76C #PICTURE($C76C)
  $C76C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C76D,$01 Height: #N(#PEEK(#PC)) rows.
  $C76E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C76F,$01 Tile: #N(#PEEK(#PC)).
L $C76E,$02,$09
  $C780,$08 #UDG(#PC)
L $C780,$08,$04

b $C7A0 Graphics: Runway Fence
@ $C7A0 label=Graphics_Runway_Fence
N $C7A0 #PICTURE($C7A0)
  $C7A0,$01 Width: #N(#PEEK(#PC)) bytes.
  $C7A1,$01 Height: #N(#PEEK(#PC)) rows.
  $C7A2,$01 #CELLCOLOUR(#PEEK(#PC))
  $C7A3,$01 Tile: #N(#PEEK(#PC)).
L $C7A2,$02,$07
  $C7B0,$08 #UDG(#PC)

b $C7B8 Graphics: Airport Terminal
@ $C7B8 label=Graphics_Airport_Terminal
N $C7B8 #PICTURE($C7B8)
  $C7B8,$01 Width: #N(#PEEK(#PC)) bytes.
  $C7B9,$01 Height: #N(#PEEK(#PC)) rows.
  $C7BA,$01 #CELLCOLOUR(#PEEK(#PC))
  $C7BB,$01 Tile: #N(#PEEK(#PC)).
L $C7BA,$02,$10
  $C7DA,$08 #UDG(#PC)
L $C7DA,$08,$0A

b $C82A Graphics: Control Tower
@ $C82A label=Graphics_Control_Tower
N $C82A #PICTURE($C82A)
  $C82A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C82B,$01 Height: #N(#PEEK(#PC)) rows.
  $C82C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C82D,$01 Tile: #N(#PEEK(#PC)).
L $C82C,$02,$08
  $C83C,$08 #UDG(#PC)
L $C83C,$08,$07

b $C874 Graphics: Aeroplane
@ $C874 label=Graphics_Aeroplane
N $C874 #PICTURE($C874)
  $C874,$01 Width: #N(#PEEK(#PC)) bytes.
  $C875,$01 Height: #N(#PEEK(#PC)) rows.
  $C876,$01 #CELLCOLOUR(#PEEK(#PC))
  $C877,$01 Tile: #N(#PEEK(#PC)).
L $C876,$02,$18
  $C8A6,$08 #UDG(#PC)
L $C8A6,$08,$11

b $C92E Graphics: Roses
@ $C92E label=Graphics_Roses
N $C92E #PICTURE($C92E)
  $C92E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C92F,$01 Height: #N(#PEEK(#PC)) rows.
  $C930,$01 #CELLCOLOUR(#PEEK(#PC))
  $C931,$01 Tile: #N(#PEEK(#PC)).
L $C930,$02,$04
  $C938,$08 #UDG(#PC)
L $C938,$08,$04

b $C958 Graphics: Coffin
@ $C958 label=Graphics_Coffin
N $C958 #PICTURE($C958)
  $C958,$01 Width: #N(#PEEK(#PC)) bytes.
  $C959,$01 Height: #N(#PEEK(#PC)) rows.
  $C95A,$01 #CELLCOLOUR(#PEEK(#PC))
  $C95B,$01 Tile: #N(#PEEK(#PC)).
L $C95A,$02,$54
  $CA02,$08 #UDG(#PC)
L $CA02,$08,$28

b $CB42 Graphics: Coffin Top
@ $CB42 label=Graphics_Coffin_Top
N $CB42 #PICTURE($CB42)
  $CB42,$01 Width: #N(#PEEK(#PC)) bytes.
  $CB43,$01 Height: #N(#PEEK(#PC)) rows.
  $CB44,$01 #CELLCOLOUR(#PEEK(#PC))
  $CB45,$01 Tile: #N(#PEEK(#PC)).
L $CB44,$02,$0E
  $CB60,$08 #UDG(#PC)
L $CB60,$08,$0B

b $CBB8 Graphics: Cross
@ $CBB8 label=Graphics_Cross
N $CBB8 #PICTURE($CBB8)
  $CBB8,$01 Width: #N(#PEEK(#PC)) bytes.
  $CBB9,$01 Height: #N(#PEEK(#PC)) rows.
  $CBBA,$01 #CELLCOLOUR(#PEEK(#PC))
  $CBBB,$01 Tile: #N(#PEEK(#PC)).
L $CBBA,$02,$14
  $CBE2,$08 #UDG(#PC)
L $CBE2,$08,$05

b $CC0A Graphics: Grass
@ $CC0A label=Graphics_Grass
N $CC0A #PICTURE($CC0A)
  $CC0A,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC0B,$01 Height: #N(#PEEK(#PC)) rows.
  $CC0C,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC0D,$01 Tile: #N(#PEEK(#PC)).
L $CC0C,$02,$07
  $CC1A,$08 #UDG(#PC)
L $CC1A,$08,$05

b $CC42 Graphics: Black Passport
@ $CC42 label=Graphics_Black_Passport
D $CC42 Nothing in the game draws this picture. It is the same as #R$8384, but
. its colours were chosen for a different table, so it is all black.
N $CC42 #PICTURE($CC42)
  $CC42,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC43,$01 Height: #N(#PEEK(#PC)) rows.
  $CC44,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC45,$01 Tile: #N(#PEEK(#PC)).
L $CC44,$02,$06
  $CC50,$08 #UDG(#PC)
L $CC50,$08,$06

b $CC80 Graphics: Black Strap Watch
@ $CC80 label=Graphics_Black_Strap_Watch
D $CC80 Nothing in the game draws this picture. It is the same as #R$8416, but
. with a black strap.
N $CC80 #PICTURE($CC80)
  $CC80,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC81,$01 Height: #N(#PEEK(#PC)) rows.
  $CC82,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC83,$01 Tile: #N(#PEEK(#PC)).
L $CC82,$02,$03
  $CC88,$08 #UDG(#PC)
L $CC88,$08,$02

b $CC98 Graphics: Departure Board Bottom
@ $CC98 label=Graphics_Departure_Board_Bottom
N $CC98 #PICTURE($CC98)
  $CC98,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC99,$01 Height: #N(#PEEK(#PC)) rows.
  $CC9A,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC9B,$01 Tile: #N(#PEEK(#PC)).
L $CC9A,$02,$1B
  $CCD0,$08 #UDG(#PC)

b $CCD8 Graphics: Departure Board Rows
@ $CCD8 label=Graphics_Departure_Board_Rows
N $CCD8 #PICTURE($CCD8)
  $CCD8,$01 Width: #N(#PEEK(#PC)) bytes.
  $CCD9,$01 Height: #N(#PEEK(#PC)) rows.
  $CCDA,$01 #CELLCOLOUR(#PEEK(#PC))
  $CCDB,$01 Tile: #N(#PEEK(#PC)).
L $CCDA,$02,$1B
  $CD10,$08 #UDG(#PC)
L $CD10,$08,$03

b $CD28 Graphics: Departure Board Right Edge
@ $CD28 label=Graphics_Departure_Board_Right_Edge
N $CD28 #PICTURE($CD28)
  $CD28,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD29,$01 Height: #N(#PEEK(#PC)) rows.
  $CD2A,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD2B,$01 Tile: #N(#PEEK(#PC)).
L $CD2A,$02,$10
  $CD4A,$08 #UDG(#PC)

b $CD52 Graphics: Departure Board Divider
@ $CD52 label=Graphics_Departure_Board_Divider
N $CD52 #PICTURE($CD52)
  $CD52,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD53,$01 Height: #N(#PEEK(#PC)) rows.
  $CD54,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD55,$01 Tile: #N(#PEEK(#PC)).
L $CD54,$02,$10
  $CD74,$08 #UDG(#PC)
L $CD74,$08,$02

b $CD84 Graphics: Departure Board Left Edge
@ $CD84 label=Graphics_Departure_Board_Left_Edge
N $CD84 #PICTURE($CD84)
  $CD84,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD85,$01 Height: #N(#PEEK(#PC)) rows.
  $CD86,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD87,$01 Tile: #N(#PEEK(#PC)).
L $CD86,$02,$10
  $CDA6,$08 #UDG(#PC)
L $CDA6,$08,$02

b $CDB6 Graphics: Hijacker Right Sleeve
@ $CDB6 label=Graphics_Hijacker_Right_Sleeve
N $CDB6 #PICTURE($CDB6)
  $CDB6,$01 Width: #N(#PEEK(#PC)) bytes.
  $CDB7,$01 Height: #N(#PEEK(#PC)) rows.
  $CDB8,$01 #CELLCOLOUR(#PEEK(#PC))
  $CDB9,$01 Tile: #N(#PEEK(#PC)).
L $CDB8,$02,$12
  $CDDC,$08 #UDG(#PC)
L $CDDC,$08,$0B

b $CE34 Graphics: Hijacker Left Sleeve
@ $CE34 label=Graphics_Hijacker_Left_Sleeve
N $CE34 #PICTURE($CE34)
  $CE34,$01 Width: #N(#PEEK(#PC)) bytes.
  $CE35,$01 Height: #N(#PEEK(#PC)) rows.
  $CE36,$01 #CELLCOLOUR(#PEEK(#PC))
  $CE37,$01 Tile: #N(#PEEK(#PC)).
L $CE36,$02,$12
  $CE5A,$08 #UDG(#PC)
L $CE5A,$08,$0B

b $CEB2 Graphics: Officer Counter
@ $CEB2 label=Graphics_Officer_Counter
N $CEB2 #PICTURE($CEB2)
  $CEB2,$01 Width: #N(#PEEK(#PC)) bytes.
  $CEB3,$01 Height: #N(#PEEK(#PC)) rows.
  $CEB4,$01 #CELLCOLOUR(#PEEK(#PC))
  $CEB5,$01 Tile: #N(#PEEK(#PC)).
L $CEB4,$02,$0F
  $CED2,$08 #UDG(#PC)
L $CED2,$08,$04

b $CEF2 Graphics: Airport Officer Face
@ $CEF2 label=Graphics_Airport_Officer_Face
N $CEF2 #PICTURE($CEF2)
  $CEF2,$01 Width: #N(#PEEK(#PC)) bytes.
  $CEF3,$01 Height: #N(#PEEK(#PC)) rows.
  $CEF4,$01 #CELLCOLOUR(#PEEK(#PC))
  $CEF5,$01 Tile: #N(#PEEK(#PC)).
L $CEF4,$02,$54
  $CF9C,$08 #UDG(#PC)
L $CF9C,$08,$43

b $D1B4 Graphics: Doorman Face
@ $D1B4 label=Graphics_Doorman_Face
N $D1B4 #PICTURE($D1B4)
  $D1B4,$01 Width: #N(#PEEK(#PC)) bytes.
  $D1B5,$01 Height: #N(#PEEK(#PC)) rows.
  $D1B6,$01 #CELLCOLOUR(#PEEK(#PC))
  $D1B7,$01 Tile: #N(#PEEK(#PC)).
L $D1B6,$02,$60
  $D276,$08 #UDG(#PC)
L $D276,$08,$47

b $D4AE Graphics: Lavatory Sign
@ $D4AE label=Graphics_Lavatory_Sign
N $D4AE #PICTURE($D4AE)
  $D4AE,$01 Width: #N(#PEEK(#PC)) bytes.
  $D4AF,$01 Height: #N(#PEEK(#PC)) rows.
  $D4B0,$01 #CELLCOLOUR(#PEEK(#PC))
  $D4B1,$01 Tile: #N(#PEEK(#PC)).
L $D4B0,$02,$0E
  $D4CC,$08 #UDG(#PC)
L $D4CC,$08,$0C

b $D52C Graphics: Glass Door Frame
@ $D52C label=Graphics_Glass_Door_Frame
N $D52C #PICTURE($D52C)
  $D52C,$01 Width: #N(#PEEK(#PC)) bytes.
  $D52D,$01 Height: #N(#PEEK(#PC)) rows.
  $D52E,$01 #CELLCOLOUR(#PEEK(#PC))
  $D52F,$01 Tile: #N(#PEEK(#PC)).
L $D52E,$02,$28
  $D57E,$08 #UDG(#PC)

b $D586 Graphics: Right Door Handle
@ $D586 label=Graphics_Right_Door_Handle
N $D586 #PICTURE($D586)
  $D586,$01 Width: #N(#PEEK(#PC)) bytes.
  $D587,$01 Height: #N(#PEEK(#PC)) rows.
  $D588,$01 #CELLCOLOUR(#PEEK(#PC))
  $D589,$01 Tile: #N(#PEEK(#PC)).
L $D588,$02,$18
  $D5B8,$08 #UDG(#PC)
L $D5B8,$08,$08

b $D5F8 Graphics: Left Door Handle
@ $D5F8 label=Graphics_Left_Door_Handle
N $D5F8 #PICTURE($D5F8)
  $D5F8,$01 Width: #N(#PEEK(#PC)) bytes.
  $D5F9,$01 Height: #N(#PEEK(#PC)) rows.
  $D5FA,$01 #CELLCOLOUR(#PEEK(#PC))
  $D5FB,$01 Tile: #N(#PEEK(#PC)).
L $D5FA,$02,$18
  $D62A,$08 #UDG(#PC)
L $D62A,$08,$09

b $D672 Graphics: Right Entrance Door
@ $D672 label=Graphics_Right_Entrance_Door
N $D672 #PICTURE($D672)
  $D672,$01 Width: #N(#PEEK(#PC)) bytes.
  $D673,$01 Height: #N(#PEEK(#PC)) rows.
  $D674,$01 #CELLCOLOUR(#PEEK(#PC))
  $D675,$01 Tile: #N(#PEEK(#PC)).
L $D674,$02,$24
  $D6BC,$08 #UDG(#PC)
L $D6BC,$08,$12

b $D74C Graphics: Left Entrance Door
@ $D74C label=Graphics_Left_Entrance_Door
N $D74C #PICTURE($D74C)
  $D74C,$01 Width: #N(#PEEK(#PC)) bytes.
  $D74D,$01 Height: #N(#PEEK(#PC)) rows.
  $D74E,$01 #CELLCOLOUR(#PEEK(#PC))
  $D74F,$01 Tile: #N(#PEEK(#PC)).
L $D74E,$02,$24
  $D796,$08 #UDG(#PC)
L $D796,$08,$13

b $D82E Graphics: Entrance Door Top
@ $D82E label=Graphics_Entrance_Door_Top
N $D82E #PICTURE($D82E)
  $D82E,$01 Width: #N(#PEEK(#PC)) bytes.
  $D82F,$01 Height: #N(#PEEK(#PC)) rows.
  $D830,$01 #CELLCOLOUR(#PEEK(#PC))
  $D831,$01 Tile: #N(#PEEK(#PC)).
L $D830,$02,$18
  $D860,$08 #UDG(#PC)
L $D860,$08,$08

b $D8A0 Graphics: Entrance Sign
@ $D8A0 label=Graphics_Entrance_Sign
N $D8A0 #PICTURE($D8A0)
  $D8A0,$01 Width: #N(#PEEK(#PC)) bytes.
  $D8A1,$01 Height: #N(#PEEK(#PC)) rows.
  $D8A2,$01 #CELLCOLOUR(#PEEK(#PC))
  $D8A3,$01 Tile: #N(#PEEK(#PC)).
L $D8A2,$02,$08
  $D8B2,$08 #UDG(#PC)
L $D8B2,$08,$07

b $D8EA Graphics: Airport Name
@ $D8EA label=Graphics_Airport_Name
N $D8EA #PICTURE($D8EA)
  $D8EA,$01 Width: #N(#PEEK(#PC)) bytes.
  $D8EB,$01 Height: #N(#PEEK(#PC)) rows.
  $D8EC,$01 #CELLCOLOUR(#PEEK(#PC))
  $D8ED,$01 Tile: #N(#PEEK(#PC)).
L $D8EC,$02,$2A
  $D940,$08 #UDG(#PC)
L $D940,$08,$24

b $DA60 Graphics: Brick Wall
@ $DA60 label=Graphics_Brick_Wall
N $DA60 #PICTURE($DA60)
  $DA60,$01 Width: #N(#PEEK(#PC)) bytes.
  $DA61,$01 Height: #N(#PEEK(#PC)) rows.
  $DA62,$01 #CELLCOLOUR(#PEEK(#PC))
  $DA63,$01 Tile: #N(#PEEK(#PC)).
L $DA62,$02,$14
  $DA8A,$08 #UDG(#PC)
L $DA8A,$08,$04

b $DAAA Graphics: Shop Counter
@ $DAAA label=Graphics_Shop_Counter
N $DAAA #PICTURE($DAAA)
  $DAAA,$01 Width: #N(#PEEK(#PC)) bytes.
  $DAAB,$01 Height: #N(#PEEK(#PC)) rows.
  $DAAC,$01 #CELLCOLOUR(#PEEK(#PC))
  $DAAD,$01 Tile: #N(#PEEK(#PC)).
L $DAAC,$02,$06
  $DAB8,$08 #UDG(#PC)
L $DAB8,$08,$05

b $DAE0 Graphics: Travel Magazine
@ $DAE0 label=Graphics_Travel_Magazine
N $DAE0 #PICTURE($DAE0)
  $DAE0,$01 Width: #N(#PEEK(#PC)) bytes.
  $DAE1,$01 Height: #N(#PEEK(#PC)) rows.
  $DAE2,$01 #CELLCOLOUR(#PEEK(#PC))
  $DAE3,$01 Tile: #N(#PEEK(#PC)).
L $DAE2,$02,$08
  $DAF2,$08 #UDG(#PC)
L $DAF2,$08,$08

b $DB32 Graphics: Day Star Newspaper
@ $DB32 label=Graphics_Day_Star_Newspaper
N $DB32 #PICTURE($DB32)
  $DB32,$01 Width: #N(#PEEK(#PC)) bytes.
  $DB33,$01 Height: #N(#PEEK(#PC)) rows.
  $DB34,$01 #CELLCOLOUR(#PEEK(#PC))
  $DB35,$01 Tile: #N(#PEEK(#PC)).
L $DB34,$02,$08
  $DB44,$08 #UDG(#PC)
L $DB44,$08,$08

b $DB84 Graphics: The Car Magazine
@ $DB84 label=Graphics_The_Car_Magazine
N $DB84 #PICTURE($DB84)
  $DB84,$01 Width: #N(#PEEK(#PC)) bytes.
  $DB85,$01 Height: #N(#PEEK(#PC)) rows.
  $DB86,$01 #CELLCOLOUR(#PEEK(#PC))
  $DB87,$01 Tile: #N(#PEEK(#PC)).
L $DB86,$02,$10
  $DBA6,$08 #UDG(#PC)
L $DBA6,$08,$10

b $DC26 Graphics: Garden Magazine
@ $DC26 label=Graphics_Garden_Magazine
N $DC26 #PICTURE($DC26)
  $DC26,$01 Width: #N(#PEEK(#PC)) bytes.
  $DC27,$01 Height: #N(#PEEK(#PC)) rows.
  $DC28,$01 #CELLCOLOUR(#PEEK(#PC))
  $DC29,$01 Tile: #N(#PEEK(#PC)).
L $DC28,$02,$10
  $DC48,$08 #UDG(#PC)
L $DC48,$08,$10

b $DCC8 Graphics: Morning News Newspaper
@ $DCC8 label=Graphics_Morning_News_Newspaper
N $DCC8 #PICTURE($DCC8)
  $DCC8,$01 Width: #N(#PEEK(#PC)) bytes.
  $DCC9,$01 Height: #N(#PEEK(#PC)) rows.
  $DCCA,$01 #CELLCOLOUR(#PEEK(#PC))
  $DCCB,$01 Tile: #N(#PEEK(#PC)).
L $DCCA,$02,$10
  $DCEA,$08 #UDG(#PC)
L $DCEA,$08,$10

b $DD6A Graphics: Mon Tricot Magazine
@ $DD6A label=Graphics_Mon_Tricot_Magazine
N $DD6A #PICTURE($DD6A)
  $DD6A,$01 Width: #N(#PEEK(#PC)) bytes.
  $DD6B,$01 Height: #N(#PEEK(#PC)) rows.
  $DD6C,$01 #CELLCOLOUR(#PEEK(#PC))
  $DD6D,$01 Tile: #N(#PEEK(#PC)).
L $DD6C,$02,$10
  $DD8C,$08 #UDG(#PC)
L $DD8C,$08,$10

b $DE0C Graphics: Play Girl Magazine
@ $DE0C label=Graphics_Play_Girl_Magazine
N $DE0C #PICTURE($DE0C)
  $DE0C,$01 Width: #N(#PEEK(#PC)) bytes.
  $DE0D,$01 Height: #N(#PEEK(#PC)) rows.
  $DE0E,$01 #CELLCOLOUR(#PEEK(#PC))
  $DE0F,$01 Tile: #N(#PEEK(#PC)).
L $DE0E,$02,$10
  $DE2E,$08 #UDG(#PC)
L $DE2E,$08,$10

b $DEAE Graphics: The Tatou Magazine
@ $DEAE label=Graphics_The_Tatou_Magazine
N $DEAE #PICTURE($DEAE)
  $DEAE,$01 Width: #N(#PEEK(#PC)) bytes.
  $DEAF,$01 Height: #N(#PEEK(#PC)) rows.
  $DEB0,$01 #CELLCOLOUR(#PEEK(#PC))
  $DEB1,$01 Tile: #N(#PEEK(#PC)).
L $DEB0,$02,$10
  $DED0,$08 #UDG(#PC)
L $DED0,$08,$10

b $DF50 Graphics: Paris Moche Magazine
@ $DF50 label=Graphics_Paris_Moche_Magazine
N $DF50 #PICTURE($DF50)
  $DF50,$01 Width: #N(#PEEK(#PC)) bytes.
  $DF51,$01 Height: #N(#PEEK(#PC)) rows.
  $DF52,$01 #CELLCOLOUR(#PEEK(#PC))
  $DF53,$01 Tile: #N(#PEEK(#PC)).
L $DF52,$02,$10
  $DF72,$08 #UDG(#PC)
L $DF72,$08,$10

b $DFF2 Graphics: Newspapers Sign
@ $DFF2 label=Graphics_Newspapers_Sign
N $DFF2 #PICTURE($DFF2)
  $DFF2,$01 Width: #N(#PEEK(#PC)) bytes.
  $DFF3,$01 Height: #N(#PEEK(#PC)) rows.
  $DFF4,$01 #CELLCOLOUR(#PEEK(#PC))
  $DFF5,$01 Tile: #N(#PEEK(#PC)).
L $DFF4,$02,$10
  $E014,$08 #UDG(#PC)
L $E014,$08,$0D

b $E07C Graphics: Cups
@ $E07C label=Graphics_Cups
N $E07C #PICTURE($E07C)
  $E07C,$01 Width: #N(#PEEK(#PC)) bytes.
  $E07D,$01 Height: #N(#PEEK(#PC)) rows.
  $E07E,$01 #CELLCOLOUR(#PEEK(#PC))
  $E07F,$01 Tile: #N(#PEEK(#PC)).
L $E07E,$02,$04
  $E086,$08 #UDG(#PC)
L $E086,$08,$02

b $E096 Graphics: Glasses
@ $E096 label=Graphics_Glasses
N $E096 #PICTURE($E096)
  $E096,$01 Width: #N(#PEEK(#PC)) bytes.
  $E097,$01 Height: #N(#PEEK(#PC)) rows.
  $E098,$01 #CELLCOLOUR(#PEEK(#PC))
  $E099,$01 Tile: #N(#PEEK(#PC)).
L $E098,$02,$08
  $E0A8,$08 #UDG(#PC)
L $E0A8,$08,$04

b $E0C8 Graphics: Shop Shelf
@ $E0C8 label=Graphics_Shop_Shelf
N $E0C8 #PICTURE($E0C8)
  $E0C8,$01 Width: #N(#PEEK(#PC)) bytes.
  $E0C9,$01 Height: #N(#PEEK(#PC)) rows.
  $E0CA,$01 #CELLCOLOUR(#PEEK(#PC))
  $E0CB,$01 Tile: #N(#PEEK(#PC)).
L $E0CA,$02,$10
  $E0EA,$08 #UDG(#PC)

b $E0F2 Graphics: Bottles
@ $E0F2 label=Graphics_Bottles
N $E0F2 #PICTURE($E0F2)
  $E0F2,$01 Width: #N(#PEEK(#PC)) bytes.
  $E0F3,$01 Height: #N(#PEEK(#PC)) rows.
  $E0F4,$01 #CELLCOLOUR(#PEEK(#PC))
  $E0F5,$01 Tile: #N(#PEEK(#PC)).
L $E0F4,$02,$18
  $E124,$08 #UDG(#PC)
L $E124,$08,$18

b $E1E4 Graphics: Shopkeeper
@ $E1E4 label=Graphics_Shopkeeper
N $E1E4 #PICTURE($E1E4)
  $E1E4,$01 Width: #N(#PEEK(#PC)) bytes.
  $E1E5,$01 Height: #N(#PEEK(#PC)) rows.
  $E1E6,$01 #CELLCOLOUR(#PEEK(#PC))
  $E1E7,$01 Tile: #N(#PEEK(#PC)).
L $E1E6,$02,$78
  $E2D6,$08 #UDG(#PC)
L $E2D6,$08,$51

b $E55E Graphics: Duffel Bag Bottom
@ $E55E label=Graphics_Duffel_Bag_Bottom
N $E55E #PICTURE($E55E)
  $E55E,$01 Width: #N(#PEEK(#PC)) bytes.
  $E55F,$01 Height: #N(#PEEK(#PC)) rows.
  $E560,$01 #CELLCOLOUR(#PEEK(#PC))
  $E561,$01 Tile: #N(#PEEK(#PC)).
L $E560,$02,$0B
  $E576,$08 #UDG(#PC)
L $E576,$08,$09

b $E5BE Graphics: Duffel Bag Handle
@ $E5BE label=Graphics_Duffel_Bag_Handle
N $E5BE #PICTURE($E5BE)
  $E5BE,$01 Width: #N(#PEEK(#PC)) bytes.
  $E5BF,$01 Height: #N(#PEEK(#PC)) rows.
  $E5C0,$01 #CELLCOLOUR(#PEEK(#PC))
  $E5C1,$01 Tile: #N(#PEEK(#PC)).
L $E5C0,$02,$2D
  $E61A,$08 #UDG(#PC)
L $E61A,$08,$2A

b $E76A Graphics: Duffel Bag Side
@ $E76A label=Graphics_Duffel_Bag_Side
N $E76A #PICTURE($E76A)
  $E76A,$01 Width: #N(#PEEK(#PC)) bytes.
  $E76B,$01 Height: #N(#PEEK(#PC)) rows.
  $E76C,$01 #CELLCOLOUR(#PEEK(#PC))
  $E76D,$01 Tile: #N(#PEEK(#PC)).
L $E76C,$02,$0F
  $E78A,$08 #UDG(#PC)
L $E78A,$08,$02

b $E79A Graphics: Duffel Bag Top
@ $E79A label=Graphics_Duffel_Bag_Top
N $E79A #PICTURE($E79A)
  $E79A,$01 Width: #N(#PEEK(#PC)) bytes.
  $E79B,$01 Height: #N(#PEEK(#PC)) rows.
  $E79C,$01 #CELLCOLOUR(#PEEK(#PC))
  $E79D,$01 Tile: #N(#PEEK(#PC)).
L $E79C,$02,$16
  $E7C8,$08 #UDG(#PC)
L $E7C8,$08,$12

b $E858 Graphics: Hostess Desk
@ $E858 label=Graphics_Hostess_Desk
N $E858 #PICTURE($E858)
  $E858,$01 Width: #N(#PEEK(#PC)) bytes.
  $E859,$01 Height: #N(#PEEK(#PC)) rows.
  $E85A,$01 #CELLCOLOUR(#PEEK(#PC))
  $E85B,$01 Tile: #N(#PEEK(#PC)).
L $E85A,$02,$1E
  $E896,$08 #UDG(#PC)
L $E896,$08,$0C

b $E8F6 Graphics: Second Hostess
@ $E8F6 label=Graphics_Second_Hostess
N $E8F6 #PICTURE($E8F6)
  $E8F6,$01 Width: #N(#PEEK(#PC)) bytes.
  $E8F7,$01 Height: #N(#PEEK(#PC)) rows.
  $E8F8,$01 #CELLCOLOUR(#PEEK(#PC))
  $E8F9,$01 Tile: #N(#PEEK(#PC)).
L $E8F8,$02,$78
  $E9E8,$08 #UDG(#PC)
L $E9E8,$08,$52

b $EC78 Graphics: Reception Sign
@ $EC78 label=Graphics_Reception_Sign
N $EC78 #PICTURE($EC78)
  $EC78,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC79,$01 Height: #N(#PEEK(#PC)) rows.
  $EC7A,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC7B,$01 Tile: #N(#PEEK(#PC)).
L $EC7A,$02,$09
  $EC8C,$08 #UDG(#PC)
L $EC8C,$08,$02

b $EC9C Graphics: Hostess First Mouth
@ $EC9C label=Graphics_Hostess_First_Mouth
N $EC9C #PICTURE($EC9C)
  $EC9C,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC9D,$01 Height: #N(#PEEK(#PC)) rows.
  $EC9E,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC9F,$01 Tile: #N(#PEEK(#PC)).
L $EC9E,$02,$06
  $ECAA,$08 #UDG(#PC)
L $ECAA,$08,$06

b $ECDA Graphics: Hostess Second Mouth
@ $ECDA label=Graphics_Hostess_Second_Mouth
N $ECDA #PICTURE($ECDA)
  $ECDA,$01 Width: #N(#PEEK(#PC)) bytes.
  $ECDB,$01 Height: #N(#PEEK(#PC)) rows.
  $ECDC,$01 #CELLCOLOUR(#PEEK(#PC))
  $ECDD,$01 Tile: #N(#PEEK(#PC)).
L $ECDC,$02,$06
  $ECE8,$08 #UDG(#PC)
L $ECE8,$08,$06

b $ED18 Graphics: Hostess Third Mouth
@ $ED18 label=Graphics_Hostess_Third_Mouth
N $ED18 #PICTURE($ED18)
  $ED18,$01 Width: #N(#PEEK(#PC)) bytes.
  $ED19,$01 Height: #N(#PEEK(#PC)) rows.
  $ED1A,$01 #CELLCOLOUR(#PEEK(#PC))
  $ED1B,$01 Tile: #N(#PEEK(#PC)).
L $ED1A,$02,$06
  $ED26,$08 #UDG(#PC)
L $ED26,$08,$06

b $ED56 Graphics: Hijacker First Mouth
@ $ED56 label=Graphics_Hijacker_First_Mouth
N $ED56 #PICTURE($ED56)
  $ED56,$01 Width: #N(#PEEK(#PC)) bytes.
  $ED57,$01 Height: #N(#PEEK(#PC)) rows.
  $ED58,$01 #CELLCOLOUR(#PEEK(#PC))
  $ED59,$01 Tile: #N(#PEEK(#PC)).
L $ED58,$02,$08
  $ED68,$08 #UDG(#PC)
L $ED68,$08,$08

b $EDA8 Graphics: Hijacker Second Mouth
@ $EDA8 label=Graphics_Hijacker_Second_Mouth
N $EDA8 #PICTURE($EDA8)
  $EDA8,$01 Width: #N(#PEEK(#PC)) bytes.
  $EDA9,$01 Height: #N(#PEEK(#PC)) rows.
  $EDAA,$01 #CELLCOLOUR(#PEEK(#PC))
  $EDAB,$01 Tile: #N(#PEEK(#PC)).
L $EDAA,$02,$08
  $EDBA,$08 #UDG(#PC)
L $EDBA,$08,$08

b $EDFA Graphics: Hijacker Third Mouth
@ $EDFA label=Graphics_Hijacker_Third_Mouth
N $EDFA #PICTURE($EDFA)
  $EDFA,$01 Width: #N(#PEEK(#PC)) bytes.
  $EDFB,$01 Height: #N(#PEEK(#PC)) rows.
  $EDFC,$01 #CELLCOLOUR(#PEEK(#PC))
  $EDFD,$01 Tile: #N(#PEEK(#PC)).
L $EDFC,$02,$08
  $EE0C,$08 #UDG(#PC)
L $EE0C,$08,$08

b $EE4C Graphics: Hijacker Right Gun
@ $EE4C label=Graphics_Hijacker_Right_Gun
N $EE4C #PICTURE($EE4C)
  $EE4C,$01 Width: #N(#PEEK(#PC)) bytes.
  $EE4D,$01 Height: #N(#PEEK(#PC)) rows.
  $EE4E,$01 #CELLCOLOUR(#PEEK(#PC))
  $EE4F,$01 Tile: #N(#PEEK(#PC)).
L $EE4E,$02,$12
  $EE72,$08 #UDG(#PC)
L $EE72,$08,$10

b $EEF2 Graphics: Hijacker Left Gun
@ $EEF2 label=Graphics_Hijacker_Left_Gun
N $EEF2 #PICTURE($EEF2)
  $EEF2,$01 Width: #N(#PEEK(#PC)) bytes.
  $EEF3,$01 Height: #N(#PEEK(#PC)) rows.
  $EEF4,$01 #CELLCOLOUR(#PEEK(#PC))
  $EEF5,$01 Tile: #N(#PEEK(#PC)).
L $EEF4,$02,$12
  $EF18,$08 #UDG(#PC)
L $EF18,$08,$10

b $EF98 Graphics: Hijacker Jumper
@ $EF98 label=Graphics_Hijacker_Jumper
N $EF98 #PICTURE($EF98)
  $EF98,$01 Width: #N(#PEEK(#PC)) bytes.
  $EF99,$01 Height: #N(#PEEK(#PC)) rows.
  $EF9A,$01 #CELLCOLOUR(#PEEK(#PC))
  $EF9B,$01 Tile: #N(#PEEK(#PC)).
L $EF9A,$02,$18
  $EFCA,$08 #UDG(#PC)
L $EFCA,$08,$0A

b $F01A Graphics: Hijacker Beard
@ $F01A label=Graphics_Hijacker_Beard
N $F01A #PICTURE($F01A)
  $F01A,$01 Width: #N(#PEEK(#PC)) bytes.
  $F01B,$01 Height: #N(#PEEK(#PC)) rows.
  $F01C,$01 #CELLCOLOUR(#PEEK(#PC))
  $F01D,$01 Tile: #N(#PEEK(#PC)).
L $F01C,$02,$15
  $F046,$08 #UDG(#PC)
L $F046,$08,$13

b $F0DE Graphics: Hijacker Nose
@ $F0DE label=Graphics_Hijacker_Nose
N $F0DE #PICTURE($F0DE)
  $F0DE,$01 Width: #N(#PEEK(#PC)) bytes.
  $F0DF,$01 Height: #N(#PEEK(#PC)) rows.
  $F0E0,$01 #CELLCOLOUR(#PEEK(#PC))
  $F0E1,$01 Tile: #N(#PEEK(#PC)).
L $F0E0,$02,$0C
  $F0F8,$08 #UDG(#PC)
L $F0F8,$08,$0C

b $F158 Graphics: Hijacker Eyes
@ $F158 label=Graphics_Hijacker_Eyes
N $F158 #PICTURE($F158)
  $F158,$01 Width: #N(#PEEK(#PC)) bytes.
  $F159,$01 Height: #N(#PEEK(#PC)) rows.
  $F15A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F15B,$01 Tile: #N(#PEEK(#PC)).
L $F15A,$02,$0A
  $F16E,$08 #UDG(#PC)
L $F16E,$08,$0A

b $F1BE Graphics: Hijacker Hat
@ $F1BE label=Graphics_Hijacker_Hat
N $F1BE #PICTURE($F1BE)
  $F1BE,$01 Width: #N(#PEEK(#PC)) bytes.
  $F1BF,$01 Height: #N(#PEEK(#PC)) rows.
  $F1C0,$01 #CELLCOLOUR(#PEEK(#PC))
  $F1C1,$01 Tile: #N(#PEEK(#PC)).
L $F1C0,$02,$0C
  $F1D8,$08 #UDG(#PC)
L $F1D8,$08,$08

b $F218 Graphics: First Hostess
@ $F218 label=Graphics_First_Hostess
N $F218 #PICTURE($F218)
  $F218,$01 Width: #N(#PEEK(#PC)) bytes.
  $F219,$01 Height: #N(#PEEK(#PC)) rows.
  $F21A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F21B,$01 Tile: #N(#PEEK(#PC)).
L $F21A,$02,$78
  $F30A,$08 #UDG(#PC)
L $F30A,$08,$5C

b $F5EA Graphics: Air Line Sign
@ $F5EA label=Graphics_Air_Line_Sign
N $F5EA #PICTURE($F5EA)
  $F5EA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F5EB,$01 Height: #N(#PEEK(#PC)) rows.
  $F5EC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F5ED,$01 Tile: #N(#PEEK(#PC)).
L $F5EC,$02,$28
  $F63C,$08 #UDG(#PC)
L $F63C,$08,$1C

b $F71C Graphics: Honolulu Poster
@ $F71C label=Graphics_Honolulu_Poster
N $F71C #PICTURE($F71C)
  $F71C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F71D,$01 Height: #N(#PEEK(#PC)) rows.
  $F71E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F71F,$01 Tile: #N(#PEEK(#PC)).
L $F71E,$02,$28
  $F76E,$08 #UDG(#PC)
L $F76E,$08,$18

b $F82E Graphics: Admittance Sign
@ $F82E label=Graphics_Admittance_Sign
N $F82E #PICTURE($F82E)
  $F82E,$01 Width: #N(#PEEK(#PC)) bytes.
  $F82F,$01 Height: #N(#PEEK(#PC)) rows.
  $F830,$01 #CELLCOLOUR(#PEEK(#PC))
  $F831,$01 Tile: #N(#PEEK(#PC)).
L $F830,$02,$05
  $F83A,$08 #UDG(#PC)
L $F83A,$08,$05

b $F862 Graphics: No Sign
@ $F862 label=Graphics_No_Sign
N $F862 #PICTURE($F862)
  $F862,$01 Width: #N(#PEEK(#PC)) bytes.
  $F863,$01 Height: #N(#PEEK(#PC)) rows.
  $F864,$01 #CELLCOLOUR(#PEEK(#PC))
  $F865,$01 Tile: #N(#PEEK(#PC)).
L $F864,$02,$02
  $F868,$08 #UDG(#PC)
L $F868,$08,$02

b $F878 Graphics: Gate Door Right Edge
@ $F878 label=Graphics_Gate_Door_Right_Edge
N $F878 #PICTURE($F878)
  $F878,$01 Width: #N(#PEEK(#PC)) bytes.
  $F879,$01 Height: #N(#PEEK(#PC)) rows.
  $F87A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F87B,$01 Tile: #N(#PEEK(#PC)).
L $F87A,$02,$10
  $F89A,$08 #UDG(#PC)
L $F89A,$08,$02

b $F8AA Graphics: Gate Door Top
@ $F8AA label=Graphics_Gate_Door_Top
N $F8AA #PICTURE($F8AA)
  $F8AA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F8AB,$01 Height: #N(#PEEK(#PC)) rows.
  $F8AC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F8AD,$01 Tile: #N(#PEEK(#PC)).
L $F8AC,$02,$08
  $F8BC,$08 #UDG(#PC)

b $F8C4 Graphics: Gate Door Left Edge
@ $F8C4 label=Graphics_Gate_Door_Left_Edge
N $F8C4 #PICTURE($F8C4)
  $F8C4,$01 Width: #N(#PEEK(#PC)) bytes.
  $F8C5,$01 Height: #N(#PEEK(#PC)) rows.
  $F8C6,$01 #CELLCOLOUR(#PEEK(#PC))
  $F8C7,$01 Tile: #N(#PEEK(#PC)).
L $F8C6,$02,$10
  $F8E6,$08 #UDG(#PC)
L $F8E6,$08,$02

b $F8F6 Graphics: Gate Sign Right Edge
@ $F8F6 label=Graphics_Gate_Sign_Right_Edge
N $F8F6 #PICTURE($F8F6)
  $F8F6,$01 Width: #N(#PEEK(#PC)) bytes.
  $F8F7,$01 Height: #N(#PEEK(#PC)) rows.
  $F8F8,$01 #CELLCOLOUR(#PEEK(#PC))
  $F8F9,$01 Tile: #N(#PEEK(#PC)).
L $F8F8,$02,$02
  $F8FC,$08 #UDG(#PC)

b $F904 Graphics: Gate Sign Left Edge
@ $F904 label=Graphics_Gate_Sign_Left_Edge
N $F904 #PICTURE($F904)
  $F904,$01 Width: #N(#PEEK(#PC)) bytes.
  $F905,$01 Height: #N(#PEEK(#PC)) rows.
  $F906,$01 #CELLCOLOUR(#PEEK(#PC))
  $F907,$01 Tile: #N(#PEEK(#PC)).
L $F906,$02,$02
  $F90A,$08 #UDG(#PC)

b $F912 Graphics: Gate Sign Bottom
@ $F912 label=Graphics_Gate_Sign_Bottom
N $F912 #PICTURE($F912)
  $F912,$01 Width: #N(#PEEK(#PC)) bytes.
  $F913,$01 Height: #N(#PEEK(#PC)) rows.
  $F914,$01 #CELLCOLOUR(#PEEK(#PC))
  $F915,$01 Tile: #N(#PEEK(#PC)).
L $F914,$02,$0E
  $F930,$08 #UDG(#PC)
L $F930,$08,$03

b $F948 Graphics: Gate Sign Top
@ $F948 label=Graphics_Gate_Sign_Top
N $F948 #PICTURE($F948)
  $F948,$01 Width: #N(#PEEK(#PC)) bytes.
  $F949,$01 Height: #N(#PEEK(#PC)) rows.
  $F94A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F94B,$01 Tile: #N(#PEEK(#PC)).
L $F94A,$02,$0E
  $F966,$08 #UDG(#PC)
L $F966,$08,$03

b $F97E Graphics: Gate Right Corner
@ $F97E label=Graphics_Gate_Right_Corner
N $F97E #PICTURE($F97E)
  $F97E,$01 Width: #N(#PEEK(#PC)) bytes.
  $F97F,$01 Height: #N(#PEEK(#PC)) rows.
  $F980,$01 #CELLCOLOUR(#PEEK(#PC))
  $F981,$01 Tile: #N(#PEEK(#PC)).
L $F980,$02,$10
  $F9A0,$08 #UDG(#PC)
L $F9A0,$08,$07

b $F9D8 Graphics: Gate Left Corner
@ $F9D8 label=Graphics_Gate_Left_Corner
N $F9D8 #PICTURE($F9D8)
  $F9D8,$01 Width: #N(#PEEK(#PC)) bytes.
  $F9D9,$01 Height: #N(#PEEK(#PC)) rows.
  $F9DA,$01 #CELLCOLOUR(#PEEK(#PC))
  $F9DB,$01 Tile: #N(#PEEK(#PC)).
L $F9DA,$02,$10
  $F9FA,$08 #UDG(#PC)
L $F9FA,$08,$07

u $FA32
  $FA32,$054E,$08

b $FF80 Stack
@ $FF80 label=Stack
D $FF80 The stack grows down from #R$FFF0, so most of these values are left over
. from before the game was loaded.
  $FF80,$70,$08

b $FFF0 Stack Top
@ $FFF0 label=Stack_Top
D $FFF0 The stack starts just below here.
  $FFF0,$10,$08
