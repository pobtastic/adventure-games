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
. { #INHERITANCE1,$5B00 }
. { #INHERITANCE2,$5B00 }
. LIST#
N $5B00 Load the main block.
  $5B00,$07 Point #REGix at #R$5C9D(#N$5D00) and set the length to #N$A280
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
. { #INHERITANCE1,$5C00 }
. { #INHERITANCE2,$5C00 }
. LIST#
  $5C00,$03 Jump to #R$5C9D.

g $5C03 Slot Position
@ $5C03 label=Slot_Position
D $5C03 Where to draw the chosen slot of the duffel bag.
  $5C03,$01 Row.
  $5C04,$01 Column.

g $5C05 Picture Base Address
@ $5C05 label=Picture_Base_Address
D $5C05 Every picture is stored as an offset from this address.
W $5C05,$02

g $5C07 Animation Address
@ $5C07 label=Animation_Address
D $5C07 The address of the record for the current animation.
W $5C07,$02

g $5C09 Message Numbers
@ $5C09 label=Message_Numbers
D $5C09 The three numbers which can be put into a message, each with eight
. digits in binary coded decimal.
  $5C09,$04 First number.
  $5C0D,$04 Second number.
  $5C11,$04 Third number.

g $5C15 Next Message Number
@ $5C15 label=Next_Message_Number
D $5C15 Which of the numbers at #R$5C09 is printed next, counting from zero.
  $5C15,$01

g $5C16 Tray Tokens
@ $5C16 label=Tray_Tokens
D $5C16 How many tokens are in the tray of the slot machine.
  $5C16,$01

u $5C17
  $5C17,$03

g $5C1A Print Position
@ $5C1A label=Print_Position
D $5C1A Where the next character is printed.
  $5C1A,$01 Column.
  $5C1B,$01 Row.

g $5C1C Dice Odds
@ $5C1C label=Dice_Odds
D $5C1C How many times the stake is paid for winning at craps.
W $5C1C,$02

g $5C1E Pointer Edge
@ $5C1E label=Pointer_Edge
D $5C1E Which edge of the window the pointer has gone over.
. #TABLE(default,centre)
. { =h Value | =h Meaning }
. { #N$00 | Neither edge }
. { #N$02 | The right-hand edge }
. { #N$04 | The left-hand edge }
. TABLE#
  $5C1E,$01

u $5C1F
  $5C1F,$01

g $5C20 Window Edges
@ $5C20 label=Window_Edges
D $5C20 The edges of the current window, copied from #R$5C75.
  $5C20,$01 Top.
  $5C21,$01 Left.
  $5C22,$01 Bottom.
  $5C23,$01 Right.

u $5C24
  $5C24,$01

g $5C25 Decoded Bytes
@ $5C25 label=Decoded_Bytes
D $5C25 The four bytes of the code from the previous part. The first three
. have one bit for each item, and the last one is for the money.
  $5C25,$01 Items.
  $5C26,$01 Items.
  $5C27,$01 Items, and the check number.
  $5C28,$01 Money.

g $5C29 Visit Flags
@ $5C29 label=Visit_Flags
D $5C29 Keeps track of what the player has done in each of the buildings.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The current slot is in the right column of the duffel bag }
. { #N$01 | The croupier has fixed the next throw }
. { #N$02 | The croupier has been tipped }
. { #N$03 | The player has been to the notary }
. { #N$04 | The player has been paid to stay away from the bar }
. TABLE#
  $5C29,$01,b$01

g $5C2A Item Flags
@ $5C2A label=Item_Flags
D $5C2A Keeps track of the notary's items, the gun, the bar and the drawing
. routines.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | The first item is on the notary's shelves }
. { #N$01 | The second item is on the notary's shelves }
. { #N$02 | The third item is on the notary's shelves }
. { #N$03 | The fourth item is on the notary's shelves }
. { #N$04 | The player has the gun }
. { #N$05 | The act in the bar has started }
. { #N$06 | Something is being drawn }
. TABLE#
  $5C2A,$01,b$01

g $5C2B Bullet Flags
@ $5C2B label=Bullet_Flags
D $5C2B One bit for each of the six bullets, which is set until the bullet is
. taken. Bits 2 and 3 do not stand for a bullet.
  $5C2B,$01,b$01

g $5C2C Pending Flags
@ $5C2C label=Pending_Flags
D $5C2C Anything which has to wait because something else is being drawn is
. kept here for later.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | An animation is due }
. { #N$01 | The notary is due to move }
. { #N$02 | The bar is due to take some money }
. { #N$03 | An animation is running }
. TABLE#
  $5C2C,$01,b$01

u $5C2D
  $5C2D,$01

g $5C2E Choice Made
@ $5C2E label=Choice_Made
D $5C2E Set to #N$FF when the player has chosen something, and #N$00 when they
. have not.
  $5C2E,$01

g $5C2F Printing Number Flag
@ $5C2F label=Printing_Number_Flag
D $5C2F Not zero while a number in a message is being printed. Nothing reads
. this.
  $5C2F,$01

g $5C30 Money
@ $5C30 label=Money
D $5C30 The amount of money which the player has, in binary coded decimal.
  $5C30,$04

g $5C34 Reel Delay
@ $5C34 label=Reel_Delay
D $5C34 The length of the delay between changes of the reels, which goes up as
. they slow down.
  $5C34,$01

u $5C35
  $5C35,$01

g $5C36 Pointer Position
@ $5C36 label=Pointer_Position
D $5C36 Where the pointer is.
  $5C36,$01 Row.
  $5C37,$01 Column.

g $5C38 Scene
@ $5C38 label=Scene
D $5C38 The number of the current scene.
  $5C38,$01

u $5C39
  $5C39,$01

g $5C3A Stake
@ $5C3A label=Stake
D $5C3A How much the player is betting, in binary coded decimal.
  $5C3A,$04

g $5C3E Winnings
@ $5C3E label=Winnings
D $5C3E How much the player wins at craps, in binary coded decimal.
  $5C3E,$04

g $5C42 Message Width
@ $5C42 label=Message_Width
D $5C42 How many characters there are in the longest line of the message.
  $5C42,$01

g $5C43 Message Height
@ $5C43 label=Message_Height
D $5C43 How many lines there are in the message.
  $5C43,$01

g $5C44 Tokens
@ $5C44 label=Tokens
D $5C44 How many tokens the player has.
  $5C44,$01

g $5C45 Machine Tokens
@ $5C45 label=Machine_Tokens
D $5C45 How many tokens have been put in the slot machine.
  $5C45,$01

g $5C46 Loaded Bullets
@ $5C46 label=Loaded_Bullets
D $5C46 How many bullets are in the gun.
  $5C46,$01

u $5C47
  $5C47,$01

g $5C48 Message Animation
@ $5C48 label=Message_Animation
D $5C48 The number of the animation to run while a message box is being shown.
  $5C48,$01

u $5C49
  $5C49,$02

g $5C4B Notary Item
@ $5C4B label=Notary_Item
D $5C4B The number of the item being taken from the notary's shelves.
  $5C4B,$01

g $5C4C Winning Number
@ $5C4C label=Winning_Number
D $5C4C The winning number at roulette, or the total to match at craps. The
. slot machine uses this to work out its delay.
W $5C4C,$02

u $5C4E
  $5C4E,$02

g $5C50 Notary Sprite
@ $5C50 label=Notary_Sprite
D $5C50 The number of the sprite showing which way the notary is looking.
  $5C50,$01

g $5C51 Sold Item
@ $5C51 label=Sold_Item
D $5C51 The number of the item being sold.
  $5C51,$01

g $5C52 Roulette Bet
@ $5C52 label=Roulette_Bet
D $5C52 What the player has bet on. For one number, this is the number itself
. until the wheel has stopped.
. #TABLE(default,centre)
. { =h Value | =h Meaning }
. { #N$00 | The first half of the table at *#R$7664 }
. { #N$01 | The second half of the table at *#R$7664 }
. { #N$FF | One number }
. TABLE#
  $5C52,$01

g $5C53 Current Slot
@ $5C53 label=Current_Slot
D $5C53 The number of the slot being checked while the duffel bag is tidied.
  $5C53,$01

g $5C54 Message End Address
@ $5C54 label=Message_End_Address
D $5C54 Where the next piece of text is added to #R$79C0.
W $5C54,$02

g $5C56 Message Tail Side
@ $5C56 label=Message_Tail_Side
D $5C56 Which side of the message box the tail is on.
  $5C56,$01

g $5C57 Animation Position
@ $5C57 label=Animation_Position
D $5C57 Where the current animation is drawn.
  $5C57,$01 Row.
  $5C58,$01 Column.

g $5C59 Duffel Bag Slot
@ $5C59 label=Duffel_Bag_Slot
D $5C59 The number of the slot which was chosen, counting from one.
W $5C59,$02

u $5C5B
  $5C5B,$05

g $5C60 Duffel Bag Slot Base
@ $5C60 label=Duffel_Bag_Slot_Base
D $5C60 The byte before the first slot, as the slots are counted from one.
  $5C60,$01

g $5C61 Duffel Bag Slots
@ $5C61 label=Duffel_Bag_Slots
D $5C61 The eight slots of the duffel bag. In each one, bits 0-4 are the item
. number, and bit 7 is set if the slot is in use.
  $5C61,$08

g $5C69 Message Delay
@ $5C69 label=Message_Delay
D $5C69 How long to show the message, which depends on the size of its box.
W $5C69,$02

g $5C6B Amount
@ $5C6B label=Amount
D $5C6B An amount of money to add or take away, in binary coded decimal.
  $5C6B,$04

g $5C6F Message Position
@ $5C6F label=Message_Position
D $5C6F Where the text of the message starts.
  $5C6F,$01 Column.
  $5C70,$01 Row.

g $5C71 Saved Drawing Position
@ $5C71 label=Saved_Drawing_Position
D $5C71 Keeps #R$5C73 safe while an animation is being drawn.
  $5C71,$01 Column.
  $5C72,$01 Row.

g $5C73 Drawing Position
@ $5C73 label=Drawing_Position
D $5C73 Where the next row of a picture is drawn.
  $5C73,$01 Column.
  $5C74,$01 Row.

b $5C75 Window Table
@ $5C75 label=Window_Table
D $5C75 The edges of each text window.
  $5C75,$04 Window #N$00: top, left, bottom and right.
  $5C79,$04 Window #N$01: top, left, bottom and right.
  $5C7D,$04 Window #N$02: top, left, bottom and right.
  $5C81,$04 Window #N$03: top, left, bottom and right.
  $5C85,$04 Window #N$04: top, left, bottom and right.
  $5C89,$04 Window #N$05: top, left, bottom and right.
  $5C8D,$04 Window #N$06: top, left, bottom and right.
  $5C91,$04 Window #N$07: top, left, bottom and right.
  $5C95,$04 Window #N$08: top, left, bottom and right.

g $5C99 Message Box Window
@ $5C99 label=Message_Box_Window
D $5C99 Window #N$09 is written by #R$6E65.
  $5C99,$04 Left, top, right and bottom.

c $5C9D Start Game
@ $5C9D label=Start_Game
D $5C9D Asks for the code from the previous part, sets everything up, then
. starts the game.
E $5C9D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$5E45 }
. { #INHERITANCE2,$5C7D }
. LIST#
  $5C9D,$01 Disable interrupts.
  $5C9E,$0A Work out the base address for pictures, and store it at *#R$5C05.
. Every picture is stored as an offset from this.
  $5CA8,$03 Set the stack pointer to the space just below the code at #R$FFF0.
  $5CAB,$0D Clear the screen and everything else below the start of the
. program.
  $5CB8,$02 Set the border to black.
N $5CBA Ask for the code which was given at the end of the previous part.
@ $5CBA label=Start_Game_Ask_For_Code
  $5CBA,$05 Call #R$7FB5 to clear window #N$02.
  $5CBF,$06 Set the print position to column #N$00 of row #N$14.
  $5CC5,$05 Set the print colours to red on black.
  $5CCA,$05 Call #R$8016 to print #R$7E72.
  $5CCF,$06 Set the print position to column #N$13 of row #N$14.
  $5CD5,$03 Call #R$6DAF.
N $5CD8 Every character has to be a letter from A to P.
  $5CD8,$03 Point #REGhl at the code, at #R$FFF0.
  $5CDB,$02 Set a counter in #REGb for #N$08 letters.
N $5CDD Make sure that every letter is from A to P.
@ $5CDD label=Start_Game_Check_Letter_Loop
  $5CDD,$05 Jump to #R$5CBA if this letter is before A.
  $5CE2,$04 Jump to #R$5CBA if this letter is after P.
  $5CE6,$01 Move to the next letter.
  $5CE7,$02 Decrease the counter and loop back to #R$5CDD until it is zero.
N $5CE9 The game also restarts from here, using the code which has already
. been entered.
@ $5CE9 label=Start_Game_Restart
  $5CE9,$03 Call #R$846D.
  $5CEC,$0D Clear the variables at #R$5C03.
  $5CF9,$0A Set the base address for pictures again, as it has just been
. cleared.
  $5D03,$05 Set bits 0-3 of *#R$5C2A, to put all four items on the notary's
. shelves.
N $5D08 Turn each pair of letters into one byte.
  $5D08,$03 Point #REGhl at the code, at #R$FFF0.
  $5D0B,$04 Point #REGix at the decoded bytes, at #R$5C25.
  $5D0F,$02 Set a counter in #REGb for #N$04 pairs of letters.
N $5D11 Turn each pair of letters back into one byte.
@ $5D11 label=Start_Game_Decode_Loop
  $5D11,$02 Fetch the first letter of the pair, and move on to the second.
  $5D13,$02 Convert it to a number from #N$00 to #N$0F.
  $5D15,$01 Keep this in #REGe, as the low four bits.
  $5D16,$02 Fetch the second letter, and move on to the next pair.
  $5D18,$02 Convert it to a number from #N$00 to #N$0F.
  $5D1A,$04 Move it to the high four bits.
  $5D1E,$01 Add the low four bits.
  $5D1F,$03 Store the decoded byte.
  $5D22,$02 Move to the next decoded byte.
  $5D24,$02 Decrease the counter and loop back to #R$5D11 until it is zero.
N $5D26 Count the items in the code. The duffel bag only holds eight.
  $5D26,$03 Point #REGhl at the decoded bytes, which start with one bit for
. each item.
  $5D29,$02 Start with a count of zero in #REGe.
  $5D2B,$02 Set a counter in #REGb for #N$16 items.
N $5D2D Go through all of the items.
@ $5D2D label=Start_Game_Count_Items_Loop
  $5D2D,$01 Stash the counter on the stack.
  $5D2E,$02 The item number is one less than the counter.
  $5D30,$03 Call #R$7F27 to find whether the item is being carried.
  $5D33,$02 Jump to #R$5D36 if it is not.
  $5D35,$01 Add one to the count.
N $5D36 Move on to the next item.
@ $5D36 label=Start_Game_Count_Items_Next
  $5D36,$01 Restore the counter from the stack.
  $5D37,$02 Decrease the counter and loop back to #R$5D2D until it is zero.
  $5D39,$06 Jump to #R$5CBA if there are more than eight items.
N $5D3F The first byte is a check on the fourth one, which holds the money as
. a number of tens. They have to add up to two hundred.
  $5D3F,$04 Add the fourth byte to the first.
  $5D43,$05 Jump to #R$5CBA if the total is wrong.
N $5D48 The top two bits of the third byte are another check on the money.
  $5D48,$03 Fetch the third byte.
  $5D4B,$02,b$01 Keep only bits 6-7.
  $5D4D,$02 Move them down to bits 0-1.
  $5D4F,$01 Keep the check number in #REGb.
  $5D50,$09 Multiply the fourth byte by ten to find the amount of money.
  $5D59,$04 Store the money at *#R$5C30.
  $5D5D,$06 Divide the money by two hundred.
  $5D63,$05 Jump to #R$5D6A if the result is less than three.
  $5D68,$02 Otherwise, use three.
N $5D6A Compare the result with the check number in the code.
@ $5D6A label=Start_Game_Check_Money
  $5D6A,$04 Jump to #R$5CBA if this does not match the check number.
  $5D6E,$07 Clear the check number from the third byte.
  $5D75,$05 Call #R$7FB5 to clear window #N$02.
N $5D7A Only the watch and the passport can be brought into this part.
  $5D7A,$04 Point #REGix at the first slot of the duffel bag, at #R$5C61.
  $5D7E,$03 Point #REGhl at the decoded bytes.
  $5D81,$05 Call #R$7F27 to find whether the watch is being carried.
  $5D86,$02 Jump to #R$5D8C if it is not.
  $5D88,$04 Put the watch in the first slot.
N $5D8C The passport is the only other item which matters from here on.
@ $5D8C label=Start_Game_Check_Passport
  $5D8C,$05 Call #R$7F27 to find whether the passport is being carried.
  $5D91,$02 Jump to #R$5D97 if it is not.
  $5D93,$04 Put the passport in the second slot.
N $5D97 The items are in place, so set up the clock.
@ $5D97 label=Start_Game_Set_Clock
  $5D97,$03 Call #R$6C04.
  $5D9A,$0F Set the clock at #R$8634 to 20:31:00.
  $5DA9,$02 Jump to #R$5DB4, over the timed task.
@ $5DAB label=Clock_Task
W $5DAB,$02 Link to the next task.
W $5DAD,$02 Countdown.
W $5DAF,$02 Value used to reset the countdown.
W $5DB1,$02 Handler: #R$853C.
B $5DB3,$01 Enabled flag.
N $5DB4 Start the clock.
@ $5DB4 label=Start_Game_Start_Clock
  $5DB4,$06 Clear the link to the next task.
  $5DBA,$09 Set both the countdown and its reset value to #N($001E,$04,$04).
  $5DC3,$05 Enable the task.
  $5DC8,$06 Call #R$84F3 to add the task at #R$5DAB to the list.
N $5DCE From here on, money is stored as eight decimal digits.
  $5DCE,$03 Fetch the amount of money.
  $5DD1,$07 Clear it from the space at *#R$5C30.
  $5DD8,$07 Call #R$8402 to store it again as the last four digits.
N $5DDF The map of the casino has a place to go to on each part of it.
@ $5DDF label=Show_Map
  $5DDF,$05 Call #R$7FF9 to select window #N$03.
  $5DE4,$05 Call #R$7FB5 to clear window #N$00.
  $5DE9,$03 Call #R$5EFE.
  $5DEC,$04 Choose scene number #N($00), which is the map.
  $5DF0,$06 Move the pointer to the middle of the scene.
  $5DF6,$06 Call #R$6DA7 to draw the map.
N $5DFC Wait for the player to choose somewhere.
@ $5DFC label=Show_Map_Loop
  $5DFC,$03 Call #R$5E12.
  $5DFF,$03 Call #R$6C58.
  $5E02,$03 Call #R$817B.
  $5E05,$06 Jump back to #R$5DFC if nothing has been chosen.
  $5E0B,$04 Call #R$82D6 to find what the pointer is on.
  $5E0F,$02 Jump back to #R$5DFC if it is not on anything.
  $5E11,$01 Jump to the handler for this part of the map.

c $5E12 Check Time Limit
@ $5E12 label=Check_Time_Limit
D $5E12 Ends the game if it is 8 o'clock.
  $5E12,$06 Return if it is not 8 o'clock yet.
  $5E18,$02 Discard the return address, as the game is over.
  $5E1A,$05 Jump to #R$6B2B to show #R$7CDB.

c $5E1F Enter Craps Table
@ $5E1F label=Enter_Craps_Table
D $5E1F Goes to the craps table and asks for a bet.
  $5E1F,$08 Call #R$6DA7 to draw scene number #N$04.
  $5E27,$03 Call #R$6651.
  $5E2A,$03 Call #R$5EE6.
  $5E2D,$06 Call #R$6E65 to show #R$782E.

c $5E33 Play Craps
@ $5E33 label=Play_Craps
D $5E33 Waits for the player to change their stake, or to choose something at
. the craps table.
  $5E33,$03 Call #R$5E12.
  $5E36,$03 Call #R$6C58.
  $5E39,$06 Call #R$82D6 to find what the pointer is on.
  $5E3F,$04 Jump to #R$5E48 unless it is on the stake.
  $5E43,$03 Call #R$5E75.
  $5E46,$02 Jump to #R$5E33.
N $5E48 No stake has been changed, so see whether the player has chosen
. something.
@ $5E48 label=Play_Craps_Handle_Inputs
  $5E48,$03 Call #R$817B.
  $5E4B,$06 Jump back to #R$5E33 if nothing has been chosen.
  $5E51,$06 Call #R$82D6 to find what the pointer is on.
  $5E57,$02 Jump back to #R$5E33 if it is not on anything.
  $5E59,$01 Jump to the handler for this part of the scene.

c $5E5A Tip Croupier
@ $5E5A label=Tip_Croupier
D $5E5A Thanks the player for a tip. The first time, the next throw of the
. dice is certain to win.
  $5E5A,$06 Call #R$6E65 to show #R$7842.
N $5E60 Only the first tip makes any difference.
  $5E60,$03 Point #REGhl at the flags at #R$5C29.
  $5E63,$05 Jump to #R$5E33 if the croupier has already been tipped.
  $5E68,$02 Set bit 1, to show that the next throw is certain to win.
  $5E6A,$02 Set bit 2, to show that the croupier has been tipped.
  $5E6C,$03 Jump to #R$5E33.

c $5E6F Return To Map
@ $5E6F label=Return_To_Map
D $5E6F Clears the stake, then goes back to the map.
  $5E6F,$03 Call #R$6651.
  $5E72,$03 Jump to #R$5DDF.

c $5E75 Read Stake Keys
@ $5E75 label=Read_Stake_Keys
D $5E75 Reads the keys which raise and lower the stake, and stops it going
. over the amount of money.
N $5E75 With the pointer on the stake, holding down 0 and pressing 7 raises
. it, and pressing 6 lowers it.
  $5E75,$04 Read from the keyboard.
  $5E79,$05 Jump to #R$817B unless 0 is being pressed.
  $5E7E,$04 Read from the keyboard.
  $5E82,$04 Jump to #R$5EAE if 7 is being pressed.
  $5E86,$04 Read from the keyboard.
  $5E8A,$04 Jump to #R$5E91 if 6 is being pressed.
  $5E8E,$03 Jump to #R$817B.
N $5E91 Lower the stake by ten dollars.
@ $5E91 label=Read_Stake_Keys_Lower
  $5E91,$08 Wait for a moment, keeping the value of #REGhl.
  $5E99,$0A Return if the stake is already zero.
  $5EA3,$09 Take ten dollars from the stake.
  $5EAC,$02 Jump to #R$5EE2.
N $5EAE Raise the stake by ten dollars.
@ $5EAE label=Read_Stake_Keys_Raise
  $5EAE,$08 Wait for a moment, keeping the value of #REGhl.
  $5EB6,$0B Jump to #R$5EC2 unless the stake is over the limit at #R$7090.
  $5EC1,$01 Return.
N $5EC2 The stake can go up, as long as there is enough money.
@ $5EC2 label=Read_Stake_Keys_Add
  $5EC2,$0B Add ten dollars to the stake.
  $5ECD,$0B Jump to #R$5EE2 if there is enough money for this.
  $5ED8,$09 Otherwise, take the ten dollars away again.
  $5EE1,$01 Return.
N $5EE2 The stake has changed, so show the new one.
@ $5EE2 label=Read_Stake_Keys_Show_Stake
  $5EE2,$03 Call #R$5EE6.
  $5EE5,$01 Return.

c $5EE6 Print Stake
@ $5EE6 label=Print_Stake
D $5EE6 Prints the stake.
  $5EE6,$06 Set the print position to column #N$13 of row #N$00.
  $5EEC,$05 Call #R$8016 to print #R$7E8E.
  $5EF1,$06 Set the print position to column #N$18 of row #N$00.
  $5EF7,$06 Call #R$8371 to print the stake.
  $5EFD,$01 Return.

c $5EFE Show Money
@ $5EFE label=Show_Money
D $5EFE Prints the amount of money.
  $5EFE,$03 Call #R$6C74.
  $5F01,$05 Call #R$7FB5 to clear window #N$07.
  $5F06,$03 Call #R$6C58.
  $5F09,$06 Set the print position to column #N$11 of row #N$17.
  $5F0F,$05 Set the print colours to white on black.
  $5F14,$06 Print the dollar sign at #R$5F1C.
  $5F1A,$02 Jump to #R$5F1E, over the text.
T $5F1C,$01 "#STR$5F1C,$00,$01"
B $5F1D,$01 Terminator.
N $5F1E Print the amount after the dollar sign.
@ $5F1E label=Show_Money_Print_Amount
  $5F1E,$06 Call #R$8371 to print the amount of money.
  $5F24,$03 Call #R$6C7C.
  $5F27,$01 Return.

c $5F28 Throw Dice
@ $5F28 label=Throw_Dice
D $5F28 Plays a game of craps. A first throw of two, three or twelve loses, and
. seven or eleven wins. After anything else, the player wins by throwing the
. same total twice in a row, and loses on any of those five.
  $5F28,$0B Jump to #R$5F56 if the stake is more than zero.
N $5F33 The dice cannot be thrown without a stake. Choose the message which
. says why there is not one.
  $5F33,$05 Jump to #R$5F3D if the player has any money.
  $5F38,$03 Choose #R$792B.
  $5F3B,$02 Jump to #R$5F50.
N $5F3D The player has some money, but it may not be enough.
@ $5F3D label=Throw_Dice_Check_Money
  $5F3D,$0B Jump to #R$5F4D if the player has at least ten dollars.
  $5F48,$03 Choose #R$7964.
  $5F4B,$02 Jump to #R$5F50.
N $5F4D The player has enough money, but has not chosen a stake.
@ $5F4D label=Throw_Dice_Stake_Too_Low
  $5F4D,$03 Choose #R$78E5.
N $5F50 The dice are not thrown without a stake.
@ $5F50 label=Throw_Dice_Refuse_Bet
  $5F50,$03 Call #R$6E65 to show the message.
  $5F53,$03 Jump to #R$5E33.
N $5F56 Throw the dice for the first time.
@ $5F56 label=Throw_Dice_First_Throw
  $5F56,$06 Call #R$6E65 to show #R$7886.
  $5F5C,$05 Start with odds of one to one.
  $5F61,$03 Call #R$60B5.
  $5F64,$04 Store the total of the two dice at *#R$5C4C.
  $5F68,$01 Stash the result on the stack.
  $5F69,$03 Call #R$6035.
  $5F6C,$0A Convert the total to decimal, as the number in the message.
  $5F76,$06 Call #R$6E65 to show #R$789B.
  $5F7C,$0B Keep a copy of the stake, for adding up the winnings.
  $5F87,$01 Restore the result from the stack.
  $5F88,$04 Jump to #R$5FB3 unless the total is two, three or twelve.
N $5F8C The player has lost.
@ $5F8C label=Lose_Dice_Bet
  $5F8C,$09 Take the stake from the money.
  $5F95,$03 Call #R$6651.
  $5F98,$03 Call #R$5EE6.
  $5F9B,$03 Call #R$5EFE.
  $5F9E,$06 Call #R$6E65 to show #R$79A2.
  $5FA4,$06 Jump to #R$5E33 if there is any money left.
  $5FAA,$06 Call #R$6E65 to show #R$792B.
  $5FB0,$03 Jump to #R$5E33.
N $5FB3 Check the first throw.
@ $5FB3 label=Throw_Dice_Check_Win
  $5FB3,$04 Jump to #R$6009 if the total is seven or eleven.
N $5FB7 The dice are thrown again. The player wins if the total is the same as
. the one before, and loses if it is two, three, seven, eleven or twelve. After
. anything else, the odds go up by one and the new total is the one to match.
@ $5FB7 label=Throw_Dice_Again
  $5FB7,$03 Call #R$6035.
  $5FBA,$0A Convert the last total to decimal, as the first number in the
. message.
  $5FC4,$0A Convert the odds to decimal, as the second number.
  $5FCE,$06 Call #R$6E65 to show #R$78B0.
  $5FD4,$03 Call #R$60B5.
  $5FD7,$02 Stash the result and the new total on the stack.
  $5FD9,$03 Call #R$6035.
  $5FDC,$09 Convert the new total to decimal, as the number in the message.
  $5FE5,$06 Call #R$6E65 to show #R$789B.
  $5FEB,$02 Restore the new total and the result from the stack.
  $5FED,$03 Fetch the last total.
  $5FF0,$03 Stash it on the stack, then fetch it again, which has no effect.
  $5FF3,$03 Compare it with the new total.
  $5FF6,$01 Restore the last total from the stack.
  $5FF7,$02 Jump to #R$6009 if they are the same.
  $5FF9,$04 Store the new total as the one to match.
  $5FFD,$05 Jump to #R$5F8C if the new total is one which loses.
  $6002,$04 Add one to the odds.
  $6006,$03 Jump to #R$5FB7.
N $6009 The player has won.
@ $6009 label=Win_Dice_Bet
  $6009,$03 Call #R$6035.
  $600C,$0C Multiply the stake by the odds to find the winnings.
  $6018,$06 Call #R$6E65 to show #R$7994.
  $601E,$0B Add the winnings to the money.
  $6029,$03 Call #R$6651.
  $602C,$03 Call #R$5EE6.
  $602F,$03 Call #R$5EFE.
  $6032,$03 Jump to #R$5E33.

c $6035 Clear Message Numbers
@ $6035 label=Clear_Message_Numbers
D $6035 Clears the numbers which are printed inside messages.
  $6035,$04 Stash the registers on the stack.
  $6039,$04 Start again with the first number.
  $603D,$0B Clear the space for three numbers.
  $6048,$04 Restore the registers from the stack.
  $604C,$01 Return.

c $604D Print Message Number
@ $604D label=Print_Message_Number
D $604D Prints the next number which belongs inside a message.
  $604D,$03 Fetch which of the numbers is next.
  $6050,$04 Move on to the one after, ready for the next time.
  $6054,$03 Show that a number is being printed. Nothing reads this.
  $6057,$06 Each number is four bytes long.
  $605D,$04 Point #REGhl at the number.
  $6061,$03 Call #R$8371.
  $6064,$01 Return the number of digits in #REGb.
  $6065,$04 Show that the number has been printed.
  $6069,$01 Return.

c $606A Animate Dice
@ $606A label=Animate_Dice
D $606A Shows the dice being shaken and thrown.
  $606A,$01 Stash #REGhl on the stack.
  $606B,$05 Call #R$81AE to draw scene number #N$12.
N $6070 Shake the dice.
  $6070,$02 Set a counter in #REGb for #N$04 shakes.
N $6072 Switch between the two pictures.
@ $6072 label=Animate_Dice_Loop
  $6072,$08 Draw sprite number #N$01 in column #N($0F), from row #N$11.
  $607A,$08 Wait for a moment, keeping the value of #REGhl.
  $6082,$07 Draw sprite number #N$00 in the same place.
  $6089,$08 Wait for a moment, keeping the value of #REGhl.
  $6091,$02 Decrease the counter and loop back to #R$6072 until it is zero.
N $6093 Throw them across the table.
  $6093,$08 Draw sprite number #N$02 in column #N($0D), from row #N$0F.
  $609B,$03 Point #REGhl at #R$924F.
  $609E,$02 Set a counter in #REGb for #N$08 pictures.
N $60A0 Draw each picture of the throw in turn.
@ $60A0 label=Animate_Dice_Throw_Loop
  $60A0,$04 Fetch the position of the picture.
  $60A4,$03 Call #R$6CBF.
  $60A7,$08 Wait for a moment, keeping the value of #REGhl.
  $60AF,$02 Move to the next entry.
  $60B1,$02 Decrease the counter and loop back to #R$60A0 until it is zero.
  $60B3,$01 Restore #REGhl from the stack.
  $60B4,$01 Return.

c $60B5 Roll Dice
@ $60B5 label=Roll_Dice
D $60B5 Throws two dice at random, draws them, and looks up the result. If the
. croupier has been tipped, the result is always a win.
R $60B5 O:A Place of the result in the tables of totals
R $60B5 O:DE Total of the two dice
  $60B5,$07 Jump to #R$6118 if the croupier has fixed this throw.
  $60BC,$05 Pick a random number from one to #N$D8.
  $60C1,$02 Subtract one, so that it starts from zero.
  $60C3,$03 Call #R$606A.
  $60C6,$08 Divide the number by six. The remainder stands for the first die.
  $60CE,$01 Keep the first remainder in #REGc.
  $60CF,$07 Divide the result by six again, for the second die.
N $60D6 The two remainders are added together to give a result from #N$00 to
. #N($0A), which is looked up in a table of totals. The numbers on the dice are
. only chosen afterwards.
  $60D6,$02 Add the two remainders together.
  $60D8,$07 Point #REGhl at the entry for this result in #R$768A.
  $60DF,$01 Fetch the total.
  $60E0,$02 Stash the result and the total on the stack.
  $60E2,$04 The numbers on the two dice are in another table, #N$0B bytes
. further on.
  $60E6,$01 Fetch the two numbers, which are four bits each.
  $60E7,$05 Move the first number down to bits 0-3.
  $60EC,$02,b$01 Keep only bits 0-3.
  $60EE,$04 Each entry is two bytes, so double the number.
  $60F2,$0A Draw this side of the first die in column #N($0E), from row #N$14.
  $60FC,$01 Fetch the two numbers again.
  $60FD,$02,b$01 Keep only the second one.
  $60FF,$04 Each entry is two bytes, so double the number.
  $6103,$0A Draw this side of the second die in column #N($12), from row
. #N$14.
  $610D,$08 Wait for a moment, keeping the value of #REGhl.
  $6115,$02 Restore the total and the result from the stack.
  $6117,$01 Return.
N $6118 The croupier is returning a favour, so this throw is either seven or
. eleven.
@ $6118 label=Roll_Loaded_Dice
  $6118,$02 Clear the flag, as this only happens once.
  $611A,$03 Call #R$606A.
  $611D,$06 Jump to #R$613B half of the time.
  $6123,$09 Draw a three in column #N($0E), from row #N$14.
  $612C,$09 Draw a four in column #N($12), from row #N$14.
  $6135,$05 Return the result in #REGa, and a total of seven in #REGde.
  $613A,$01 Return.
N $613B The other loaded throw is a six and a five.
@ $613B label=Roll_Loaded_Eleven
  $613B,$09 Draw a six in column #N($0E), from row #N$14.
  $6144,$09 Draw a five in column #N($12), from row #N$14.
  $614D,$05 Return the result in #REGa, and a total of eleven in #REGde.
  $6152,$01 Return.

c $6153 Enter Roulette Table
@ $6153 label=Enter_Roulette_Table
D $6153 Goes to the roulette table and asks for a bet.
  $6153,$08 Call #R$6DA7 to draw scene number #N$01.
  $615B,$03 Call #R$6651.
  $615E,$03 Call #R$5EE6.
  $6161,$06 Call #R$6E65 to show #R$7AB0.

c $6167 Play Roulette
@ $6167 label=Play_Roulette
D $6167 Waits for the player to change their stake, or to choose a bet.
  $6167,$03 Call #R$5E12.
  $616A,$03 Call #R$6C58.
  $616D,$05 Call #R$82D6 to find what the pointer is on.
  $6172,$04 Jump to #R$617B unless it is on the stake.
  $6176,$03 Call #R$5E75.
  $6179,$02 Jump to #R$6167.
N $617B No stake has been changed, so see whether the player has chosen
. something.
@ $617B label=Play_Roulette_Handle_Inputs
  $617B,$03 Call #R$817B.
  $617E,$06 Jump back to #R$6167 if nothing has been chosen.
  $6184,$05 Call #R$82D6 to find what the pointer is on.
  $6189,$02 Jump back to #R$6167 if it is not on anything.
  $618B,$01 Jump to the handler for this part of the table.

c $618C Bet On Low Numbers
@ $618C label=Bet_On_Low_Numbers
D $618C Bets on the numbers from one to four.
  $618C,$01 Use #N$00 for the low numbers.
  $618D,$02 Jump to #R$6191.

c $618F Bet On High Numbers
@ $618F label=Bet_On_High_Numbers
D $618F Bets on the numbers from six to nine.
  $618F,$02 Use #N$01 for the high numbers.
N $6191 Both halves of the numbers use the same table.
@ $6191 label=Bet_On_High_Numbers_Place
  $6191,$03 Store the bet at *#R$5C52.
  $6194,$03 Point #REGhl at #R$7678.
  $6197,$03 Jump to #R$6232.

c $619A Bet On Black
@ $619A label=Bet_On_Black
D $619A Bets on the black numbers.
  $619A,$01 Use #N$00 for black.
  $619B,$02 Jump to #R$619F.

c $619D Bet On Red
@ $619D label=Bet_On_Red
D $619D Bets on the red numbers.
  $619D,$02 Use #N$01 for red.
N $619F Both colours use the same table.
@ $619F label=Bet_On_Red_Place
  $619F,$03 Store the bet at *#R$5C52.
  $61A2,$03 Point #REGhl at #R$7666.
  $61A5,$03 Jump to #R$6232.

c $61A8 Bet On Odd Numbers
@ $61A8 label=Bet_On_Odd_Numbers
D $61A8 Bets on the odd numbers.
  $61A8,$02 Use #N$01 for the odd numbers.
  $61AA,$02 Jump to #R$61AD.

c $61AC Bet On Even Numbers
@ $61AC label=Bet_On_Even_Numbers
D $61AC Bets on the even numbers.
  $61AC,$01 Use #N$00 for the even numbers.
N $61AD Odd and even numbers use the same table.
@ $61AD label=Bet_On_Even_Numbers_Place
  $61AD,$03 Store the bet at *#R$5C52.
  $61B0,$03 Point #REGhl at #R$766F.
  $61B3,$03 Jump to #R$6232.

c $61B6 Bet On Number
@ $61B6 label=Bet_On_Number
D $61B6 Bets on the single number which was chosen, then spins the wheel.
R $61B6 A Number of the area which was chosen, counting from one
  $61B6,$05 Work out the number from which part of the table was chosen, and
. store it at *#R$5C52.
  $61BB,$03 Call #R$61E4.
  $61BE,$0B Pick a random number from one to nine, and store it at *#R$5C4C.
  $61C9,$03 Call #R$62BE.
  $61CC,$06 Point #REGde at the stake and #REGhl at the money. These are not
. used.
  $61D2,$0A Compare the winning number with the one which was chosen.
  $61DC,$05 Write #N$FF to *#R$5C52, to show that this is a bet on one number.
  $61E1,$03 Jump to #R$625D.

c $61E4 Spin Roulette Wheel
@ $61E4 label=Spin_Roulette_Wheel
D $61E4 Closes the betting and spins the wheel, unless there is no stake. This
. is followed by the code for paying out or taking the stake.
N $61E4 See whether any of the digits of the stake are not zero.
  $61E4,$03 Point #REGhl at the stake, at #R$5C3A.
  $61E7,$01 Start with nothing in #REGa.
  $61E8,$02 Set a counter in #REGb for #N$04 bytes.
N $61EA See whether every byte of the stake is zero.
@ $61EA label=Spin_Roulette_Wheel_Loop
  $61EA,$01 Combine this byte with the ones before.
  $61EB,$01 Move to the next byte.
  $61EC,$02 Decrease the counter and loop back to #R$61EA until it is zero.
  $61EE,$02 Jump to #R$61FB if there is a stake.
  $61F0,$06 Call #R$6E65 to show #R$7AC4.
  $61F6,$04 Change the return address, to go back to #R$6167 and not to the
. bet.
  $61FA,$01 Return.
N $61FB There is a stake, so spin the wheel.
@ $61FB label=Spin_Roulette_Wheel_Start
  $61FB,$06 Call #R$6E65 to show #R$7AF4.
  $6201,$05 Call #R$6DA7 to draw the wheel.
  $6206,$02 Set a counter in #REGb for #N$04 turns.
N $6208 Switch between the two pictures.
@ $6208 label=Spin_Roulette_Wheel_Turn_Loop
  $6208,$07 Draw sprite number #N$00 in column #N($0F), from row #N$13.
  $620F,$08 Wait for a moment, keeping the value of #REGhl.
  $6217,$08 Draw sprite number #N$01 in the same place.
  $621F,$08 Wait for a moment, keeping the value of #REGhl.
  $6227,$02 Decrease the counter and loop back to #R$6208 until it is zero.
  $6229,$08 Draw sprite number #N$02 in column #N($0E), from row #N$11.
  $6231,$01 Return.
N $6232 This is for every bet except one on a single number. The table at
. #REGhl starts with the four numbers which win for a bet of #N($00), then has
. the five, then the four numbers which win for a bet of #N$01.
@ $6232 label=Place_Roulette_Bet
  $6232,$03 Store the address of the table at *#R$7664.
  $6235,$03 Call #R$61E4.
  $6238,$06 Pick a random position in the table, from #N$00 to #N$08.
  $623E,$08 Fetch the number at this position.
  $6246,$05 Store the winning number at *#R$5C4C.
  $624B,$03 Call #R$62BE.
  $624E,$03 Call #R$6035.
N $6251 The five is at position #N($04), but this takes it to be at position
. #N$05. A five pays out on black, even and low bets, and the number after it
. always loses.
  $6251,$04 Jump to #R$6290 if this is position #N$05.
  $6255,$03 Jump to #R$62B7 if this is one of the positions before it.
  $6258,$05 See whether the bet is on the second half of the table.
N $625D The zero flag shows whether the bet has won.
@ $625D label=Check_Roulette_Bet
  $625D,$02 Jump to #R$6290 if the bet has lost.
  $625F,$05 See whether this is a bet on one number.
  $6264,$02 Use odds of one to one.
  $6266,$02 Jump to #R$626A if it is not.
  $6268,$02 Use odds of seven to one.
N $626A Pay the player.
@ $626A label=Win_Roulette_Bet
  $626A,$09 Multiply the stake by the odds to find the winnings.
  $6273,$06 Call #R$6E65 to show #R$7B05.
  $6279,$0B Add the winnings to the money.
  $6284,$03 Call #R$6651.
  $6287,$03 Call #R$5EE6.
  $628A,$03 Call #R$5EFE.
  $628D,$03 Jump to #R$6153.
N $6290 The player has lost.
@ $6290 label=Lose_Roulette_Bet
  $6290,$09 Take the stake from the money.
  $6299,$06 Call #R$6E65 to show #R$7B13.
  $629F,$03 Call #R$6651.
  $62A2,$03 Call #R$5EE6.
  $62A5,$03 Call #R$5EFE.
  $62A8,$06 Jump to #R$6153 if there is any money left.
  $62AE,$06 Call #R$6E65 to show #R$7B31.
  $62B4,$03 Jump to #R$6153.
N $62B7 The winning number is in the first half of the table.
@ $62B7 label=Check_Low_Roulette_Bet
  $62B7,$04 See whether the bet is on the first half of the table.
  $62BB,$03 Jump to #R$625D.

c $62BE Show Winning Number
@ $62BE label=Show_Winning_Number
D $62BE Shows a message with the winning number and the bets which it wins.
  $62BE,$01 Stash #REGaf on the stack.
  $62BF,$03 Call #R$6035.
  $62C2,$08 Jump to #R$62D2 unless the winning number is five.
  $62CA,$06 Call #R$6E65 to show #R$7B53.
  $62D0,$01 Restore #REGaf from the stack.
  $62D1,$01 Return.
N $62D2 Build a message from the name of the number, followed by each bet
. which it belongs to.
@ $62D2 label=Show_Winning_Number_Build_Message
  $62D2,$01 Stash the winning number on the stack.
  $62D3,$01 Use the number as a counter in #REGb.
  $62D4,$03 Point #REGde at the text of the message being built.
  $62D7,$03 Point #REGhl at the name of the first number, at #R$7BBC.
N $62DA Find the name of the winning number.
@ $62DA label=Show_Winning_Number_Find_Name_Loop
  $62DA,$03 Jump to #R$62E4 if this is the right name.
N $62DD Skip the rest of this name.
@ $62DD label=Show_Winning_Number_Skip_Name_Loop
  $62DD,$02 Fetch the next character of this name, and move on.
  $62DF,$03 Jump back to #R$62DD if this is not the terminator.
  $62E2,$02 Jump to #R$62DA.
N $62E4 Copy the name to the message.
@ $62E4 label=Show_Winning_Number_Copy_Name_Loop
  $62E4,$02 Fetch the next character of the name, and move on.
  $62E6,$03 Jump to #R$62ED if this is the terminator.
  $62E9,$02 Copy the character to the message.
  $62EB,$02 Jump to #R$62E4.
N $62ED Add the kinds of bet which this number wins.
@ $62ED label=Show_Winning_Number_Add_Bets
  $62ED,$04 Store the end of the message at *#R$5C54.
  $62F1,$01 Restore the winning number from the stack.
  $62F2,$05 Fetch the flags for this number from #R$7681.
  $62F7,$05 Call #R$631D if the number is black.
  $62FC,$05 Call #R$6330 if it is red.
  $6301,$05 Call #R$6343 if it is even.
  $6306,$05 Call #R$6356 if it is odd.
  $630B,$05 Call #R$6369 if it is from one to four.
  $6310,$05 Call #R$6378 if it is from six to nine.
  $6315,$06 Call #R$6E65 to show the message.
  $631B,$01 Restore #REGaf from the stack.
  $631C,$01 Return.

c $631D Add Black Text
@ $631D label=Add_Black_Text
D $631D Adds the word "black" to the message being built.
  $631D,$01 Stash the flags on the stack.
  $631E,$0C Copy the text to the end of the message.
  $632A,$04 Store the new end of the message.
  $632E,$01 Restore the flags from the stack.
  $632F,$01 Return.

c $6330 Add Red Text
@ $6330 label=Add_Red_Text
D $6330 Adds the word "red" to the message being built.
  $6330,$01 Stash the flags on the stack.
  $6331,$0C Copy the text to the end of the message.
  $633D,$04 Store the new end of the message.
  $6341,$01 Restore the flags from the stack.
  $6342,$01 Return.

c $6343 Add Evens Text
@ $6343 label=Add_Evens_Text
D $6343 Adds the word "evens" to the message being built.
  $6343,$01 Stash the flags on the stack.
  $6344,$0C Copy the text to the end of the message.
  $6350,$04 Store the new end of the message.
  $6354,$01 Restore the flags from the stack.
  $6355,$01 Return.

c $6356 Add Odds Text
@ $6356 label=Add_Odds_Text
D $6356 Adds the word "odds" to the message being built.
  $6356,$01 Stash the flags on the stack.
  $6357,$0C Copy the text to the end of the message.
  $6363,$04 Store the new end of the message.
  $6367,$01 Restore the flags from the stack.
  $6368,$01 Return.

c $6369 Add Win Text
@ $6369 label=Add_Win_Text
D $6369 Adds "and win" to the message being built, for a number from one to
. four.
  $6369,$01 Stash the flags on the stack.
  $636A,$0C Copy the text to the end of the message, with its terminator.
  $6376,$01 Restore the flags from the stack.
  $6377,$01 Return.

c $6378 Add Lost Text
@ $6378 label=Add_Lost_Text
D $6378 Adds "and lost" to the message being built, for a number from six to
. nine.
  $6378,$01 Stash the flags on the stack.
  $6379,$0C Copy the text to the end of the message, with its terminator.
  $6385,$01 Restore the flags from the stack.
  $6386,$01 Return.

c $6387 Enter Slot Machine
@ $6387 label=Enter_Slot_Machine
D $6387 Goes to the slot machine and changes money into tokens.
  $6387,$06 Clear the number of tokens, and the number which are in the
. machine.
  $638D,$08 Call #R$6DA7 to draw scene number #N$02.
  $6395,$03 Call #R$5EFE.
  $6398,$03 Call #R$63E5.
  $639B,$03 Call #R$641F if any were bought.
  $639E,$05 Call #R$81AE to draw scene number #N$0C.
  $63A3,$03 Call #R$5EFE.
N $63A6 Wait for the player to choose something.
@ $63A6 label=Enter_Slot_Machine_Loop
  $63A6,$03 Call #R$5E12.
  $63A9,$03 Call #R$6C58.
  $63AC,$03 Call #R$817B.
  $63AF,$06 Jump back to #R$63A6 if nothing has been chosen.
  $63B5,$05 Call #R$82D6 to find what the pointer is on.
  $63BA,$02 Jump back to #R$63A6 if it is not on anything.
  $63BC,$01 Jump to the handler for this part of the machine.

c $63BD Leave Slot Machine
@ $63BD label=Leave_Slot_Machine
D $63BD Changes any unused tokens back into money, then goes back to the map.
  $63BD,$03 Call #R$665D.
  $63C0,$0C Convert the number of tokens to decimal. Each one is worth a
. dollar.
  $63CC,$0B Add them to the money.
  $63D7,$03 Call #R$5EFE.
  $63DA,$03 Jump to #R$5DDF.

c $63DD Get Random Reel Symbol
@ $63DD label=Get_Random_Reel_Symbol
D $63DD Picks a random symbol to show while the reels are spinning.
R $63DD O:A Sprite number of the symbol
  $63DD,$05 Pick a random number from one to six.
  $63E2,$02 Add two, as the symbols start at sprite number #N$03.
  $63E4,$01 Return.

c $63E5 Buy Tokens
@ $63E5 label=Buy_Tokens
D $63E5 Changes up to sixty dollars into tokens, unless there is no money.
R $63E5 O:A Number of tokens
R $63E5 O:F Carry flag set if there is no money
  $63E5,$05 Call #R$81AE to draw scene number #N$0D.
  $63EA,$05 Jump to #R$63F7 if the player has any money.
  $63EF,$06 Call #R$6E65 to show #R$7B6A.
  $63F5,$01 Set the carry flag, to show that there are no tokens.
  $63F6,$01 Return.
N $63F7 The player has some money, so change it.
@ $63F7 label=Buy_Tokens_Change_Money
  $63F7,$06 Call #R$6E65 to show #R$79EC.
  $63FD,$03 Call #R$665D.
  $6400,$08 Set the amount to sixty dollars.
  $6408,$06 Jump to #R$6415 if there is less money than this.
  $640E,$03 Take sixty dollars from the money.
  $6411,$02 Return sixty tokens.
  $6413,$02 Jump to #R$641D.
N $6415 Change whatever is left. Converting it to binary also sets the money
. to zero.
@ $6415 label=Buy_Tokens_Change_Last_Money
  $6415,$08 Call #R$83E2 to find the number of tokens.
N $641D The tokens have been bought.
@ $641D label=Buy_Tokens_Return
  $641D,$01 Clear the carry flag, to show that there are tokens.
  $641E,$01 Return.

c $641F Draw Tokens
@ $641F label=Draw_Tokens
D $641F Draws the pile of tokens one at a time.
R $641F A Number of tokens
  $641F,$03 Store the number of tokens at *#R$5C44.
  $6422,$01 Keep the number of tokens in #REGb.
  $6423,$02 Start with the first token.
N $6425 Draw one token at a time, as if they were being counted out.
@ $6425 label=Draw_Tokens_Loop
  $6425,$08 Wait for a moment, keeping the value of #REGhl.
  $642D,$02 Stash the token number and the number of tokens on the stack.
  $642F,$01 Stash the token number again.
  $6430,$04 Call #R$64C8, counting from zero.
  $6434,$01 Restore the token number from the stack.
N $6435 Two tokens fit into each row. The second one always uses sprite number
. #N($0C), and the first one is picked at random from two.
  $6435,$02 See whether the token number is odd.
  $6437,$02 Choose sprite number #N$0C.
  $6439,$02 Jump to #R$6444 if the token number is odd.
  $643B,$02 Choose sprite number #N$0A.
  $643D,$06 Jump to #R$6444 half of the time.
  $6443,$01 Choose sprite number #N$0B.
N $6444 Put the token on the pile.
@ $6444 label=Draw_Tokens_Draw_Sprite
  $6444,$04 Call #R$6CAA.
  $6448,$02 Restore the number of tokens and the token number from the stack.
  $644A,$02 Return if this was the last one.
  $644C,$01 Move to the next token.
  $644D,$02 Jump to #R$6425.

c $644F Insert Token
@ $644F label=Insert_Token
D $644F Puts a token into the slot machine, which takes up to five. If there
. are none left, more are bought.
  $644F,$04 Point #REGix at the number of tokens, at #R$5C44.
  $6453,$06 Jump to #R$64A3 if there are none left.
  $6459,$08 Jump to #R$63A6 if there are already five in the machine.
  $6461,$03 Add one to the number in the machine.
  $6464,$03 Take one from the number of tokens.
  $6467,$08 Draw the token going in, in column #N$0E from row #N$0B.
  $646F,$08 Wait for a moment, keeping the value of #REGhl.
  $6477,$08 Draw the slot without the token.
  $647F,$08 Wait for a moment, keeping the value of #REGhl.
  $6487,$06 Set the print position to column #N$0E of row #N$0C.
  $648D,$06 Print the spaces at #R$6495.
  $6493,$02 Jump to #R$6498, over the text.
T $6495,$02 "#STR$6495,$00,$02"
B $6497,$01 Terminator.
N $6498 The number of tokens in the machine has been printed.
@ $6498 label=Insert_Token_Update_Pile
  $6498,$08 Call #R$64B4 to take the token off the pile.
  $64A0,$03 Jump to #R$63A6.
N $64A3 There are no tokens left, so buy some more.
@ $64A3 label=Insert_Token_Buy_Tokens
  $64A3,$03 Call #R$63E5.
  $64A6,$03 Call #R$641F if any were bought.
  $64A9,$05 Call #R$81AE to draw scene number #N$0C.
  $64AE,$03 Call #R$5EFE.
  $64B1,$03 Jump to #R$63A6.

c $64B4 Draw Top Token
@ $64B4 label=Draw_Top_Token
D $64B4 Draws the top of the pile after a token has been taken.
R $64B4 A Number of tokens left
R $64B4 F Zero flag set if this is an even number
  $64B4,$02 Jump to #R$64BF if there is an even number of tokens left.
  $64B6,$03 Call #R$64C8.
  $64B9,$05 Draw sprite number #N($0C), which leaves one token in the row.
  $64BE,$01 Return.
N $64BF This is the only token left in its row.
@ $64BF label=Draw_Top_Token_Clear_Row
  $64BF,$03 Call #R$64C8.
  $64C2,$05 Draw sprite number #N($0D), which leaves the row empty.
  $64C7,$01 Return.

c $64C8 Find Token Position
@ $64C8 label=Find_Token_Position
D $64C8 Finds where a token is drawn in the pile.
R $64C8 A Token number, counting from zero
R $64C8 O:D Column
R $64C8 O:E Row
  $64C8,$09 Divide the token number by #N($14), which is how many fit in each
. pile.
  $64D1,$06 The piles are three columns apart, starting at column #N$14.
  $64D7,$04 Two tokens fit in each row, so halve the position in the pile.
  $64DB,$04 Count the rows upwards from row #N$16.
  $64DF,$01 Return.

c $64E0 Pull Lever
@ $64E0 label=Pull_Lever
D $64E0 Spins the reels, then pays out if the three symbols are a winning set.
  $64E0,$07 Jump to #R$63A6 if there are no tokens in the machine.
  $64E7,$05 Call #R$81AE to draw scene number #N$0B.
  $64EC,$08 Draw sprite number #N$09 in column #N($12), from row #N$0A.
N $64F4 Spin the reels, slowing down as they go.
  $64F4,$05 Start with a short delay, at *#R$5C34.
  $64F9,$02 Set a counter in #REGb for #N$1C changes of the reels.
N $64FB Show random symbols, slowing down until the reels stop.
@ $64FB label=Pull_Lever_Spin_Loop
  $64FB,$01 Stash the counter on the stack.
  $64FC,$05 Call #R$7FB5 to clear window #N($08), where the reels are.
  $6501,$09 Draw a random symbol on the first reel.
  $650A,$09 Draw a random symbol on the second reel.
  $6513,$09 Draw a random symbol on the third reel.
  $651C,$0A Make the delay longer, and use half of it.
  $6526,$08 Wait for this length of time, keeping the value of #REGhl.
  $652E,$01 Restore the counter from the stack.
  $652F,$02 Decrease the counter and loop back to #R$64FB until it is zero.
N $6531 Pick where the reels stop.
  $6531,$09 Pick a random number from #N$00 to #N$D7.
  $653A,$09 Divide it by six. The remainder is the symbol on the second reel.
  $6543,$0A Divide the result by six again. The remainder is the symbol on the
. third reel, and the result is the symbol on the first.
  $654D,$01 Stash the first symbol on the stack.
  $654E,$09 Draw the first symbol.
  $6557,$0B Draw the second symbol.
  $6562,$0B Draw the third symbol.
N $656D Count how many there are of each symbol.
  $656D,$0C Clear the six counts.
  $6579,$05 Count the first symbol.
  $657E,$06 Count the third symbol.
  $6584,$06 Count the second symbol.
N $658A Compare the counts with each winning set. A set has five counts, where
. #N$FF matches anything, followed by the number of dollars it pays for each
. token.
  $658A,$04 Point #REGix at #R$76A4.
  $658E,$03 Point #REGhl at #R$76AA.
  $6591,$02 Set a counter in #REGb for #N$0A sets.
N $6593 Compare the symbols with each set which wins.
@ $6593 label=Pull_Lever_Check_Set_Loop
  $6593,$01 Stash the set counter on the stack.
  $6594,$02 Set a counter in #REGb for #N$05 symbols.
  $6596,$03 Stash the address of the counts and the address of this set on the
. stack.
N $6599 Compare the count of each symbol.
@ $6599 label=Pull_Lever_Check_Symbol_Loop
  $6599,$05 Jump to #R$65A3 if any number of this symbol will do.
  $659E,$05 Jump to #R$65AD if this count does not match.
N $65A3 This count is right, so check the next one.
@ $65A3 label=Pull_Lever_Symbol_Matches
  $65A3,$03 Move to the next symbol.
  $65A6,$02 Decrease the counter and loop back to #R$6599 until it is zero.
  $65A8,$03 Discard the two addresses and the set counter from the stack.
  $65AB,$02 Jump to #R$65B9, as this is a winning set.
N $65AD This is not the set, so try the next one.
@ $65AD label=Pull_Lever_Next_Set
  $65AD,$03 Restore the address of this set and the address of the counts from
. the stack.
  $65B0,$04 Move to the next set, which is six bytes further on.
  $65B4,$01 Restore the set counter from the stack.
  $65B5,$02 Decrease the counter and loop back to #R$6593 until it is zero.
  $65B7,$02 Jump to #R$65EB, as the player has not won.
N $65B9 The player has won, so work out how much.
@ $65B9 label=Pull_Lever_Win
  $65B9,$05 Call #R$6651, keeping the value of #REGhl.
  $65BE,$08 Multiply the payout by the number of tokens in the machine.
  $65C6,$01 Stash the winnings on the stack.
  $65C7,$08 Convert the winnings to decimal, using the space for the stake.
  $65CF,$0B Add the winnings to the money.
  $65DA,$01 Restore the winnings from the stack.
  $65DB,$04 Start with an empty tray.
N $65DF Pay the tokens out one at a time.
@ $65DF label=Pull_Lever_Pay_Out_Loop
  $65DF,$04 Jump to #R$65EB if all of the winnings have been paid out.
  $65E3,$01 Take one from the winnings.
  $65E4,$05 Call #R$6603, keeping the value of #REGde.
  $65E9,$02 Jump to #R$65DF.
N $65EB Get the machine ready for the next go.
@ $65EB label=Pull_Lever_Finish
  $65EB,$08 Wait for a moment, keeping the value of #REGhl.
  $65F3,$05 Clear the number of tokens in the machine.
  $65F8,$05 Call #R$81AE to draw scene number #N$0C.
  $65FD,$03 Call #R$5EFE.
  $6600,$03 Jump to #R$63A6.

c $6603 Pay Out Token
@ $6603 label=Pay_Out_Token
D $6603 Drops one token into the tray.
  $6603,$06 Return if the tray already has #N$24 tokens in it, which is all
. that can be shown.
N $6609 #HTML(#AUDIO0(token.wav)(#INCLUDE(Token)))
  $6609,$03 Call #R$6640.
  $660C,$05 Fetch the number of tokens in the tray, then add one to it.
  $6611,$09 Divide the number by six, which is how many fit in each pile.
  $661A,$04 The piles are three columns apart, starting at column #N$00.
  $661E,$02 Two tokens fit in each row, so halve the position in the pile.
  $6620,$04 Count the rows upwards from row #N$15.
  $6624,$04 Jump to #R$662E if this is the first token in the row.
  $6628,$05 Draw sprite number #N$12 for the second one.
  $662D,$01 Return.
N $662E This token is the first in its row.
@ $662E label=Pay_Out_Token_First_In_Row
  $662E,$05 Draw sprite number #N$11.
  $6633,$01 Return.

c $6634 Count Reel Symbol
@ $6634 label=Count_Reel_Symbol
D $6634 Adds one to the number of times a symbol appears on the reels.
R $6634 A Symbol number
  $6634,$03 Return if this is symbol number #N($05), as it is not part of any
. winning set.
  $6637,$08 Add one to the count for this symbol.
  $663F,$01 Return.

c $6640 Play Token Sound
@ $6640 label=Play_Token_Sound
D $6640 Plays the sound of a token falling.
E $6640 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6420 }
. LIST#
  $6640,$02 Stash #REGaf and #REGbc on the stack.
  $6642,$02 Set a counter in #REGc for #N$1E changes of the speaker.
  $6644,$01 Start with the speaker off.
N $6645 Make the sound, by holding the speaker in one state and then the other.
@ $6645 label=Play_Token_Sound_Loop
  $6645,$02 Keep sending the same value to the speaker.
  $6647,$02 Decrease the length counter and loop back to #R$6645 until it is
. zero.
  $6649,$02,b$01 Flip the speaker bit.
  $664B,$03 Decrease the counter and loop back to #R$6645 until it is zero.
  $664E,$02 Restore #REGbc and #REGaf from the stack.
  $6650,$01 Return.

c $6651 Clear Stake
@ $6651 label=Clear_Stake
D $6651 Sets the stake to zero.
  $6651,$0B Copy the zero at #R$7098 to the stake, at #R$5C3A.
  $665C,$01 Return.

c $665D Clear Amount
@ $665D label=Clear_Amount
D $665D Sets the amount used for adding and subtracting money to zero.
  $665D,$03 Stash the registers on the stack.
  $6660,$0B Copy the zero at #R$7098 to the amount, at #R$5C6B.
  $666B,$03 Restore the registers from the stack.
  $666E,$01 Return.

c $666F Check For Money
@ $666F label=Check_For_Money
D $666F Checks whether there is any money left.
R $666F O:F Zero flag set if there is no money
  $666F,$09 Call #R$83C4 to compare the money with zero.
  $6678,$01 Return.

c $6679 Enter Strip Bar
@ $6679 label=Enter_Strip_Bar
D $6679 Goes to the strip bar and shows the act. The player is thrown out if
. they have no money, or have been paid to stay away.
  $6679,$08 Call #R$6DA7 to draw scene number #N$05.
  $6681,$05 Jump to #R$668F if the player has any money.
N $6686 The player has no money, so cannot stay.
@ $6686 label=Enter_Strip_Bar_Throw_Out
  $6686,$06 Call #R$6E65 to show #R$7A59.
  $668C,$03 Jump to #R$5DDF.
N $668F The player has some money, but may have been paid to stay away.
@ $668F label=Enter_Strip_Bar_Check_Banned
  $668F,$07 Jump to #R$669F unless the player has been paid to stay away.
  $6696,$06 Call #R$6E65 to show #R$7A76.
  $669C,$03 Jump to #R$5DDF.
N $669F The player can come in, so start the act.
@ $669F label=Enter_Strip_Bar_Start_Act
  $669F,$08 Wait for a while, keeping the value of #REGhl.
  $66A7,$05 Call #R$81AE to draw scene number #N$11.
  $66AC,$05 Set bit 5 of *#R$5C2A, to show that the act has started.
  $66B1,$02 Jump to #R$66BC, over the timed task.
@ $66B3 label=Strip_Bar_Task
W $66B3,$02 Link to the next task.
W $66B5,$02 Countdown.
W $66B7,$02 Value used to reset the countdown.
W $66B9,$02 Handler: #R$672D.
B $66BB,$01 Enabled flag.
N $66BC Start the timed task which takes money while the player is watching.
@ $66BC label=Enter_Strip_Bar_Add_Task
  $66BC,$06 Clear the link to the next task.
  $66C2,$09 Set both the countdown and its reset value to #N($0064,$04,$04).
  $66CB,$05 Enable the task.
  $66D0,$06 Call #R$84F3 to add the task at #R$66B3 to the list.
  $66D6,$08 Wait for a while, keeping the value of #REGhl.
N $66DE Show the act, for as long as there is money to pay for it.
  $66DE,$02 Start with sprite number #N$13.
  $66E0,$02 Set a counter in #REGb for #N$06 pictures.
N $66E2 Draw the next picture, unless the money has run out.
@ $66E2 label=Enter_Strip_Bar_Act_Loop
  $66E2,$02 Stash the counter and the sprite number on the stack.
  $66E4,$03 Call #R$666F.
  $66E7,$01 Restore the sprite number from the stack, into #REGb.
  $66E8,$02 Jump to #R$66FA if there is no money left.
  $66EA,$07 Draw the sprite in column #N($0E), from row #N$03.
  $66F1,$01 Move to the next sprite.
  $66F2,$08 Wait for a while, keeping the value of #REGhl.
N $66FA Move on to the next picture.
@ $66FA label=Enter_Strip_Bar_Next_Picture
  $66FA,$01 Restore the counter from the stack.
  $66FB,$02 Decrease the counter and loop back to #R$66E2 until it is zero.
N $66FD Wait for the player to leave, or to run out of money.
@ $66FD label=Enter_Strip_Bar_Wait_Loop
  $66FD,$03 Call #R$5E12.
  $6700,$05 Jump to #R$6719 if there is any money left.
  $6705,$06 Call #R$850D to stop taking money.
  $670B,$05 Reset bit 2 of *#R$5C2C, to cancel any charge which is still due.
  $6710,$06 Call #R$6DA7 to draw the bar without the act.
  $6716,$03 Jump to #R$6686.
N $6719 The player still has some money, so can choose what to do.
@ $6719 label=Enter_Strip_Bar_Show_Clock
  $6719,$03 Call #R$6C58.
  $671C,$03 Call #R$817B.
  $671F,$06 Jump back to #R$66FD if nothing has been chosen.
  $6725,$05 Call #R$82D6 to find what the pointer is on.
  $672A,$02 Jump back to #R$66FD if it is not on anything.
  $672C,$01 Jump to the handler for this part of the bar.

c $672D Charge Strip Bar
@ $672D label=Charge_Strip_Bar
D $672D Called by the timed task at #R$66B3. Takes some money, or leaves that
. until the current drawing has finished.
  $672D,$07 Jump to #R$673A if nothing is being drawn.
  $6734,$05 Set bit 2 of *#R$5C2C, to take the money later.
  $6739,$01 Return.

c $673A Take Strip Bar Charge
@ $673A label=Take_Strip_Bar_Charge
D $673A Takes five dollars from the player, or whatever they have left.
  $673A,$05 Reset bit 2 of *#R$5C2C, as the money is being taken now.
  $673F,$03 Call #R$665D.
  $6742,$05 Set the amount to five dollars.
  $6747,$0B Jump to #R$6757 if there is less money than this.
  $6752,$03 Take five dollars from the money.
  $6755,$02 Jump to #R$675B.
N $6757 There are less than five dollars left, so take all of it.
@ $6757 label=Take_Strip_Bar_Charge_Last_Money
  $6757,$04 Clear the last two digits of the money.
N $675B Show what is left.
@ $675B label=Take_Strip_Bar_Charge_Show_Money
  $675B,$03 Call #R$5EFE.
  $675E,$01 Return.

c $675F Leave Strip Bar
@ $675F label=Leave_Strip_Bar
D $675F Stops taking money and goes back to the map.
  $675F,$08 Jump to #R$66FD if the act has not started.
N $6767 The player can leave, so stop taking money.
@ $6767 label=Leave_Strip_Bar_Remove_Task
  $6767,$06 Call #R$850D to stop taking money.
  $676D,$05 Reset bit 2 of *#R$5C2C, to cancel any charge which is still due.
  $6772,$03 Jump to #R$5DDF.

c $6775 Accept Strip Bar Money
@ $6775 label=Accept_Strip_Bar_Money
D $6775 Takes the money offered to the player for keeping quiet, after which
. they cannot come back.
  $6775,$08 Jump to #R$66FD if the act has not started.
  $677D,$02 Show that the act is over.
  $677F,$06 Call #R$6DA7 to draw the bar without the act.
  $6785,$06 Call #R$6E65 to show #R$7A04.
  $678B,$03 Call #R$665D.
  $678E,$10 Add fifteen hundred dollars to the money.
  $679E,$03 Call #R$5EFE.
  $67A1,$05 Set bit 4 of *#R$5C29, to show that the player has been paid to
. stay away.
  $67A6,$02 Jump to #R$6767.

c $67A8 Enter Street
@ $67A8 label=Enter_Street
D $67A8 Goes to the street, and waits for the player to choose a building.
  $67A8,$08 Call #R$6DA7 to draw scene number #N$03.
N $67B0 Wait for the player to choose something.
@ $67B0 label=Enter_Street_Loop
  $67B0,$03 Call #R$5E12.
  $67B3,$03 Call #R$6C58.
  $67B6,$03 Call #R$817B.
  $67B9,$06 Jump back to #R$67B0 if nothing has been chosen.
  $67BF,$05 Call #R$82D6 to find what the pointer is on.
  $67C4,$02 Jump back to #R$67B0 if it is not on anything.
  $67C6,$01 Jump to the handler for this part of the street.

c $67C7 Leave Street
@ $67C7 label=Leave_Street
D $67C7 Goes back to the map.
  $67C7,$03 Jump to #R$5DDF.

c $67CA Enter Notary
@ $67CA label=Enter_Notary
D $67CA Goes to see the notary, and draws whatever is still on the shelves.
. The player wins if they have $1,000,000.
  $67CA,$05 Call #R$6DA7 to draw scene number #N$06.
N $67CF Draw the items which have not been taken yet.
  $67CF,$03 Start in column #N($01), from row #N$04.
  $67D2,$03 Point #REGhl at the flags for the items, at #R$5C2A.
  $67D5,$02 Set a counter in #REGb for #N$04 items.
N $67D7 Draw each item which has not been taken.
@ $67D7 label=Enter_Notary_Item_Loop
  $67D7,$04 Work out the number of the item, counting from zero.
  $67DB,$03 Call #R$7F27 to find whether it is still there.
  $67DE,$02 Jump to #R$67E6 if it is not.
  $67E0,$06 Draw the item, whose sprites start at number #N$19.
N $67E6 Move on to the place for the next item.
@ $67E6 label=Enter_Notary_Next_Item
  $67E6,$04 Move across by four columns.
  $67EA,$02 Decrease the counter and loop back to #R$67D7 until it is zero.
N $67EC The inheritance goes to anybody who comes here with a million dollars.
  $67EC,$03 Call #R$665D.
  $67EF,$05 Set the amount to $1,000,000.
  $67F4,$0C Jump to #R$6902 if there is at least this much money.
  $6800,$09 Start the first timer, which is how long the notary will wait.
  $6809,$09 Start the second timer, for wishing the player good luck.
  $6812,$05 Start with the sprite before the first one of the notary.
  $6817,$02 Jump to #R$6822, over the timed task.
@ $6819 label=Notary_Task
W $6819,$02 Link to the next task.
W $681B,$02 Countdown.
W $681D,$02 Value used to reset the countdown.
W $681F,$02 Handler: #R$6B6E.
B $6821,$01 Enabled flag.
N $6822 Start the timed task which moves the notary.
@ $6822 label=Enter_Notary_Add_Task
  $6822,$06 Clear the link to the next task.
  $6828,$09 Set both the countdown and its reset value to #N($0064,$04,$04).
  $6831,$05 Enable the task.
  $6836,$06 Call #R$84F3 to add the task at #R$6819 to the list.
  $683C,$05 Call #R$6D1E for animation number #N$06.
  $6841,$02 Choose #R$7C5D.
  $6843,$07 Jump to #R$684E if the player has been here before.
  $684A,$02 Set bit 3, to show that the player has been here.
  $684C,$02 Choose #R$7BF2 for the first visit.
N $684E Show the message which was chosen.
@ $684E label=Enter_Notary_Show_Message
  $684E,$03 Call #R$6B96.
N $6851 Wait for the player to choose something, or for the notary to run out
. of time.
@ $6851 label=Enter_Notary_Wait_Loop
  $6851,$03 Call #R$6C58.
  $6854,$03 Call #R$817B.
  $6857,$07 Jump to #R$68D9 if the first timer has finished.
  $685E,$04 Jump to #R$6869 if the second timer has not finished.
  $6862,$02 Clear the flag for the second timer.
  $6864,$05 Call #R$6B96 to show #R$7CCC.
N $6869 See what the player has chosen.
@ $6869 label=Enter_Notary_Find_Hotspot
  $6869,$06 Jump back to #R$6851 if nothing has been chosen.
  $686F,$05 Call #R$82D6 to find what the pointer is on.
  $6874,$02 Jump back to #R$6851 if it is not on anything.
  $6876,$01 Jump to the handler for this part of the room.

c $6877 Take First Notary Item
@ $6877 label=Take_First_Notary_Item
D $6877 Tries to take the first item from the notary's shelves.
  $6877,$06 Use item number #N($19), in column #N$01 from row #N$04.
  $687D,$02 Jump to #R$6895.

c $687F Take Second Notary Item
@ $687F label=Take_Second_Notary_Item
D $687F Tries to take the second item from the notary's shelves.
  $687F,$06 Use item number #N($1A), in column #N$05 from row #N$04.
  $6885,$02 Jump to #R$6895.

c $6887 Take Third Notary Item
@ $6887 label=Take_Third_Notary_Item
D $6887 Tries to take the third item from the notary's shelves.
  $6887,$06 Use item number #N($1B), in column #N$09 from row #N$04.
  $688D,$02 Jump to #R$6895.

c $688F Take Fourth Notary Item
@ $688F label=Take_Fourth_Notary_Item
D $688F Tries to take the fourth item from the notary's shelves. The game ends
. if the notary sees this.
  $688F,$06 Use item number #N($1C), in column #N$0D from row #N$04.
N $6895 The rest is the same for all four of the items.
@ $6895 label=Take_Notary_Item
  $6895,$03 Store the item number at *#R$5C4B.
  $6898,$03 Work out which of the four items this is, counting from zero.
  $689B,$08 Jump to #R$6851 if it has already been taken.
  $68A3,$07 Jump to #R$68DF unless the notary is looking away.
  $68AA,$04 Call #R$7F53 to show that the item has been taken.
  $68AE,$03 Copy the position of the item to #REGde (using the stack).
  $68B1,$05 Call #R$8141, keeping the value of #REGde.
  $68B6,$05 Draw the empty shelf over the item.
  $68BB,$03 Call #R$814C.
N $68BE Put the item in the first empty slot of the duffel bag.
  $68BE,$03 Point #REGhl just before the first slot, at #R$5C60.
  $68C1,$02 Set a counter in #REGb for #N$08 slots.
N $68C3 Look for a slot with nothing in it.
@ $68C3 label=Take_Notary_Item_Find_Slot_Loop
  $68C3,$01 Move to the next slot.
  $68C4,$05 Jump to #R$68D1 if this slot is in use.
  $68C9,$03 Fetch the item number.
  $68CC,$02,b$01 Set bits 5-7. Bit 7 shows that the slot is in use.
  $68CE,$01 Store the item in the slot.
  $68CF,$02 Jump to #R$68D3.
N $68D1 This slot is in use, so try the next one.
@ $68D1 label=Take_Notary_Item_Next_Slot
  $68D1,$02 Decrease the counter and loop back to #R$68C3 until it is zero.
N $68D3 Close up any gaps, and carry on with the visit.
@ $68D3 label=Take_Notary_Item_Finish
  $68D3,$03 Call #R$6C04.
  $68D6,$03 Jump to #R$6851.
N $68D9 The notary has had enough, and sends the player out.
@ $68D9 label=Leave_Notary
  $68D9,$03 Call #R$68EE.
  $68DC,$03 Jump to #R$67A8.
N $68DF The notary has seen the player taking something.
@ $68DF label=Catch_Notary_Thief
  $68DF,$03 Call #R$68EE.
  $68E2,$07 Call #R$6B11 to show #R$7C9C, with animation number #N$06.
  $68E9,$05 Jump to #R$6B2B to show #R$7E2F.

c $68EE Stop Notary Tasks
@ $68EE label=Stop_Notary_Tasks
D $68EE Stops the timed tasks used at the notary's. This is followed by the
. code for winning the game.
  $68EE,$06 Call #R$850D to stop moving the notary.
  $68F4,$06 Call #R$850D to stop the animation.
  $68FA,$07 Cancel any drawing which is still due.
  $6901,$01 Return.
N $6902 The player has won a million dollars.
@ $6902 label=Win_Game
  $6902,$07 Call #R$6B11 to show #R$7C41, with animation number #N$06.
  $6909,$05 Call #R$7FF9 to select window #N$00.
  $690E,$05 Call #R$7FB5 to clear window #N$00.
  $6913,$05 Jump to #R$6B42 to show #R$7D1F.

c $6918 Enter Loan Office
@ $6918 label=Enter_Loan_Office
D $6918 Goes into the loan office, where the player can sell items or play
. Russian roulette.
  $6918,$05 Call #R$6DA7 to draw scene number #N$07.
  $691D,$03 Call #R$6DDF.
  $6920,$04 Start with no bullets in the gun.
  $6924,$07 Call #R$6B22 to show #R$7D6F, with animation number #N$05.
N $692B Wait for the player to choose something.
@ $692B label=Enter_Loan_Office_Loop
  $692B,$03 Call #R$6C58.
  $692E,$03 Call #R$817B.
  $6931,$06 Jump back to #R$692B if nothing has been chosen.
  $6937,$05 Call #R$82D6 to find what the pointer is on.
  $693C,$02 Jump back to #R$692B if it is not on anything.
  $693E,$01 Jump to the handler for this part of the room.

c $693F Show Inventory
@ $693F label=Show_Inventory
D $693F Shows what is being carried, and waits for the player to choose
. something to sell.
E $693F View the equivalent code in;
. #LIST
. { #INHERITANCE2,$69B7 }
. LIST#
  $693F,$08 Call #R$6D5D if an animation is running.
  $6947,$03 Call #R$6DAE.
  $694A,$05 Call #R$7FB5 to clear window #N$06.
  $694F,$05 Call #R$81AE to draw the duffel bag.
  $6954,$03 Call #R$6BB0.
  $6957,$05 Call #R$7FF9 to select window #N$05.
  $695C,$03 Call #R$8141.
  $695F,$06 Move the pointer to row #N$02 of column #N$01.
  $6965,$03 Call #R$814C.
N $6968 Wait for the player to choose something.
@ $6968 label=Show_Inventory_Loop
  $6968,$03 Call #R$6C58.
  $696B,$03 Call #R$817B.
  $696E,$06 Jump back to #R$6968 if nothing has been chosen.
  $6974,$05 Call #R$82D6 to find what the pointer is on.
  $6979,$03 Jump back to #R$6968 if it is not on anything.
  $697C,$01 Jump to the handler for this part of the duffel bag.

c $697D Sell Inventory Item
@ $697D label=Sell_Inventory_Item
D $697D Sells the item which the pointer is on.
  $697D,$03 Call #R$6BDC.
  $6980,$08 Point #REGhl at the slot which the pointer is on.
  $6988,$05 Jump to #R$6968 if the slot is empty.
  $698D,$01 Fetch the item in this slot.
  $698E,$02,b$01 Keep only the item number.
  $6990,$04 Jump to #R$69A8 unless this is the watch.
N $6994 Without the watch, the time is no longer shown.
  $6994,$02 Stash the slot address and the item number on the stack.
  $6996,$08 Call #R$7F53 to show that the watch is not being carried.
  $699E,$05 Call #R$7FB5 to clear window #N($07), where the time is shown.
  $69A3,$03 Call #R$5EFE.
  $69A6,$02 Restore the item number and the slot address from the stack.
N $69A8 The player no longer has the item.
@ $69A8 label=Sell_Inventory_Item_Remove
  $69A8,$03 Store the item number at *#R$5C51.
  $69AB,$02 Empty the slot.
  $69AD,$03 Call #R$6C04.
  $69B0,$03 Call #R$6BB0.
  $69B3,$05 Call #R$6B96 to show #R$7D98.
N $69B8 Print the price after the message, then pay it.
  $69B8,$0D Point #REGhl at the price of this item in #R$927B. The items start
. at number #N$19.
  $69C5,$08 Set the print position to column #N$0A of row #N($14), keeping the
. value of #REGhl.
  $69CD,$03 Call #R$665D.
  $69D0,$07 Fetch the price, and store it as the last four digits of the
. amount.
  $69D7,$06 Print the dollar sign at #R$69DF.
  $69DD,$02 Jump to #R$69E1, over the text.
T $69DF,$01 "#STR$69DF,$00,$01"
B $69E0,$01 Terminator.
N $69E1 Print the price after the dollar sign, then pay the player.
@ $69E1 label=Sell_Inventory_Item_Print_Price
  $69E1,$06 Call #R$8371 to print the price.
  $69E7,$05 Call #R$6CE9 for animation number #N$05.
  $69EC,$03 Call #R$6B14.
  $69EF,$0B Add the price to the money.
  $69FA,$03 Call #R$5EFE.
  $69FD,$03 Jump to #R$6968.

c $6A00 Close Inventory
@ $6A00 label=Close_Inventory
D $6A00 Closes the duffel bag and goes back to the loan office.
E $6A00 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$69E0 }
. LIST#
  $6A00,$05 Call #R$7FF9 to select window #N$03.
  $6A05,$03 Call #R$8141.
  $6A08,$06 Move the pointer to the middle of the scene.
  $6A0E,$03 Call #R$814C.
  $6A11,$05 Call #R$6DA7 to draw scene number #N$07.
  $6A16,$03 Call #R$6DDF.
  $6A19,$05 Reset bit 4 of *#R$5C2A, to show that the gun has been put back.
  $6A1E,$03 Jump to #R$692B.

c $6A21 Take Gun
@ $6A21 label=Take_Gun
D $6A21 Takes the gun from the wall, with no bullets in it.
  $6A21,$08 Jump to #R$692B if the player already has the gun.
  $6A29,$02 Set bit 4, to show that the player has the gun.
  $6A2B,$05 Call #R$81AE to draw scene number #N$10.
  $6A30,$05 Call #R$81AE to draw scene number #N$0E.
  $6A35,$05 Set a bit for each of the six bullets which can be taken.
  $6A3A,$04 Start with no bullets in the gun.
  $6A3E,$03 Jump to #R$692B.

c $6A41 Take Bullet
@ $6A41 label=Take_Bullet
D $6A41 Loads the bullet which the pointer is on, as long as the gun has been
. taken.
  $6A41,$07 Jump to #R$6A5A if the player has the gun.
  $6A48,$07 Call #R$6B22 to show #R$7DA6, with animation number #N$05.
  $6A4F,$08 Wait for a while, keeping the value of #REGhl.
  $6A57,$03 Jump to #R$692B.
N $6A5A Work out which bullet this is. There are four columns from column
. #N($0A), and two rows from row #N($09), but the last two columns of the first
. row are empty.
@ $6A5A label=Take_Bullet_Find_Bullet
  $6A5A,$0B Multiply the row by four, counting from zero.
  $6A65,$08 Add the column, counting from zero.
  $6A6D,$09 Jump to #R$692B if this bullet has already been taken.
  $6A76,$04 Call #R$7F53 to show that it has been taken.
  $6A7A,$05 Call #R$8141, keeping the value of #REGde.
  $6A7F,$05 Draw an empty space over the bullet.
  $6A84,$03 Call #R$814C.
  $6A87,$04 Add one to the number of bullets in the gun.
  $6A8B,$07 Call #R$6B22 to show #R$7DC4, with animation number #N$05.
  $6A92,$03 Jump to #R$692B.

c $6A95 Pull Trigger
@ $6A95 label=Pull_Trigger
D $6A95 Fires the gun. The player is paid for each bullet if they survive.
  $6A95,$08 Jump to #R$692B if the player does not have the gun.
  $6A9D,$06 Jump to #R$6AB5 if there are any bullets in the gun.
  $6AA3,$07 Call #R$6B22 to show #R$7DF9, with animation number #N$05.
  $6AAA,$08 Wait for a while, keeping the value of #REGhl.
  $6AB2,$03 Jump to #R$692B.
N $6AB5 Pick one of the six bullets at random. The gun goes off if it is one
. which has been taken.
@ $6AB5 label=Pull_Trigger_Fire
  $6AB5,$07 Set the two bits which do not stand for a bullet.
N $6ABC Keep trying until the number stands for a bullet.
@ $6ABC label=Pull_Trigger_Pick_Bullet_Loop
  $6ABC,$02 Pick a random number.
  $6ABE,$02,b$01 Keep only bits 0-2, for a number from #N$00 to #N$07.
  $6AC0,$04 Jump back to #R$6ABC if this does not stand for a bullet.
  $6AC4,$04 Jump back to #R$6ABC if this does not stand for a bullet either.
  $6AC8,$05 Jump to #R$6AED if this bullet has been taken.
  $6ACD,$07 Call #R$6B11 to show #R$7DE7, with animation number #N$05.
  $6AD4,$03 Call #R$665D.
  $6AD7,$05 Set the amount to $30,000.
  $6ADC,$0C Add this to the money for each bullet in the gun.
  $6AE8,$03 Call #R$5EFE.
  $6AEB,$02 Jump to #R$6AFE.
N $6AED The player has been shot.
@ $6AED label=Pull_Trigger_Lose
  $6AED,$05 Call #R$81AE to draw scene number #N$0F.
  $6AF2,$07 Call #R$6B11 to show #R$7E18, with animation number #N$05.
  $6AF9,$05 Jump to #R$6B2B to show #R$7E2F.

c $6AFE Leave Loan Office
@ $6AFE label=Leave_Loan_Office
D $6AFE Puts the gun back and goes out to the street.
  $6AFE,$05 Reset bit 4 of *#R$5C2A, to show that the gun has been put back.
  $6B03,$08 Call #R$6D5D if an animation is running.
  $6B0B,$03 Call #R$6DAE.
  $6B0E,$03 Jump to #R$67A8.

c $6B11 Show Message And Wait
@ $6B11 label=Show_Message_And_Wait
D $6B11 Shows message number #REGa with animation number #REGb, then waits for
. it to finish.
R $6B11 A Message number
R $6B11 B Animation number
E $6B11 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$685D }
. LIST#
  $6B11,$03 Call #R$6B22.

c $6B14 Wait For Animation
@ $6B14 label=Wait_For_Animation
D $6B14 Waits until the current animation has finished.
  $6B14,$03 Call #R$6C58.
  $6B17,$03 Call #R$817B.
  $6B1A,$07 Jump back to #R$6B14 if the animation is still running.
  $6B21,$01 Return.

c $6B22 Show Animated Message
@ $6B22 label=Show_Animated_Message
D $6B22 Shows message number #REGa with animation number #REGb. This is
. followed by the code for the end of the game.
R $6B22 A Message number
R $6B22 B Animation number
  $6B22,$01 Stash the animation number on the stack.
  $6B23,$03 Call #R$6B96.
  $6B26,$01 Restore the animation number from the stack, into #REGa.
  $6B27,$03 Call #R$6CE9.
  $6B2A,$01 Return.
N $6B2B The game is over. #REGa holds the number of the message which says
. why.
@ $6B2B label=End_Game
  $6B2B,$01 Stash the message number on the stack.
  $6B2C,$06 Call #R$6DAE twice.
  $6B32,$05 Call #R$7FF9 to select window #N$00.
  $6B37,$05 Call #R$7FB5 to clear window #N$00.
  $6B3C,$05 Call #R$81AE to draw scene number #N$08.
  $6B41,$01 Restore the message number from the stack.
N $6B42 Show the message for this ending, then start again.
@ $6B42 label=End_Game_Show_Message
  $6B42,$05 Call #R$8141, keeping the message number.
  $6B47,$03 Call #R$8016 to print the message.
  $6B4A,$05 Call #R$8016 to print #R$7CFE.
  $6B4F,$03 Call #R$85F6.
  $6B52,$02 Make the key upper case, although it is not used.
N $6B54 Clear everything which the player has done, then start again.
  $6B54,$05 Clear the flags at #R$5C29.
  $6B59,$0D Empty the duffel bag.
  $6B66,$05 Call #R$7FB5 to clear window #N$00.
  $6B6B,$03 Jump to #R$5CE9.

c $6B6E Update Notary
@ $6B6E label=Update_Notary
D $6B6E Called by the timed task at #R$6819. Moves the notary, or leaves that
. until the current drawing has finished.
  $6B6E,$07 Jump to #R$6B7B if nothing is being drawn.
  $6B75,$05 Set bit 1 of *#R$5C2C, to draw the notary later.
  $6B7A,$01 Return.

c $6B7B Draw Notary
@ $6B7B label=Draw_Notary
D $6B7B Draws the next picture of the notary, who looks away in one of the
. three.
  $6B7B,$05 Reset bit 1 of *#R$5C2C, as the notary is being drawn now.
  $6B80,$01 Stash #REGaf on the stack.
  $6B81,$04 Move to the next of the three sprites.
  $6B85,$04 Jump to #R$6B8B unless this is after the last one.
  $6B89,$02 Go back to the first sprite.
N $6B8B Draw the sprite which was chosen.
@ $6B8B label=Draw_Notary_Draw_Sprite
  $6B8B,$03 Store the sprite number at *#R$5C50.
  $6B8E,$06 Draw the sprite in column #N($15), from row #N$03.
  $6B94,$01 Restore #REGaf from the stack.
  $6B95,$01 Return.

c $6B96 Show Message
@ $6B96 label=Show_Message
D $6B96 Shows message number #REGa in its own window.
R $6B96 A Message number
E $6B96 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7348 }
. { #INHERITANCE2,$6877 }
. LIST#
  $6B96,$03 Stash #REGaf and #REGix on the stack.
  $6B99,$06 Point #REGix at the top of the stack.
  $6B9F,$05 Call #R$7FB5 to clear window #N$01.
  $6BA4,$03 Fetch the message number from the stack.
  $6BA7,$03 Call #R$8016.
  $6BAA,$02 Put the stack pointer back.
  $6BAC,$03 Restore #REGix and #REGaf from the stack.
  $6BAF,$01 Return.

c $6BB0 Draw Inventory
@ $6BB0 label=Draw_Inventory
D $6BB0 Draws the items which are being carried in the duffel bag.
E $6BB0 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$660C }
. { #INHERITANCE2,$689B }
. LIST#
  $6BB0,$03 Call #R$8141.
  $6BB3,$05 Call #R$7FB5 to clear window #N$04.
  $6BB8,$03 The first slot is in column #N($02), from row #N$03.
  $6BBB,$03 Point #REGhl at the first slot of the duffel bag, at #R$5C61.
  $6BBE,$02 Set a counter in #REGb for #N$08 slots.
N $6BC0 Work down the left-hand column, then the right-hand one.
@ $6BC0 label=Draw_Inventory_Loop
  $6BC0,$05 Jump to #R$6BC8 unless this is the first slot of the right-hand
. column.
  $6BC5,$03 Move to the top of the right-hand column.
N $6BC8 Draw the item in this slot, if it only takes up one.
@ $6BC8 label=Draw_Inventory_Fetch_Item
  $6BC8,$02 Fetch the item, and move to the next slot.
  $6BCA,$04 Jump to #R$6BD3 if the slot is empty.
  $6BCE,$02,b$01 Keep only the item number.
  $6BD0,$03 Call #R$6CAA.
N $6BD3 Move on to the next slot.
@ $6BD3 label=Draw_Inventory_Next_Slot
  $6BD3,$03 Move down by three rows.
  $6BD6,$02 Decrease the counter and loop back to #R$6BC0 until it is zero.
  $6BD8,$03 Call #R$814C.
  $6BDB,$01 Return.

c $6BDC Find Inventory Slot
@ $6BDC label=Find_Inventory_Slot
D $6BDC Finds which of the eight inventory slots the pointer is on. They are
. in two columns of four, and each is three cells high.
E $6BDC View the equivalent code in;
. #LIST
. { #INHERITANCE1,$67C9 }
. { #INHERITANCE2,$68E9 }
. LIST#
  $6BDC,$03 Fetch the pointer position from *#R$5C36.
  $6BDF,$02 Start with the last row of the first slot, #N$05.
  $6BE1,$02 Start with slot number #N$01.
  $6BE3,$03 Start with the position of the first slot, which is column #N$02
. and row #N$03.
N $6BE6 Find the row of slots.
@ $6BE6 label=Find_Inventory_Slot_Loop
  $6BE6,$03 Jump to #R$6BF1 if the pointer is in this row of slots.
  $6BE9,$02 Move to the last row of the next slot.
  $6BEB,$01 Add one to the slot number.
  $6BEC,$03 Move the position down by three rows.
  $6BEF,$02 Jump to #R$6BE6.
N $6BF1 Find the column of slots.
@ $6BF1 label=Find_Inventory_Slot_Column
  $6BF1,$03 Compare the column of the pointer with #N$05.
  $6BF4,$01 Copy the slot number to #REGa.
  $6BF5,$02 Jump to #R$6BFC if the pointer is in the left column of slots.
  $6BF7,$02 Add four to the slot number.
  $6BF9,$03 Move the position right by three columns.
N $6BFC Keep the slot number and its position for the routines which use them.
@ $6BFC label=Find_Inventory_Slot_Store
  $6BFC,$03 Write the slot number to *#R$5C59.
  $6BFF,$04 Write the position of the slot to *#R$5C03.
  $6C03,$01 Return.

c $6C04 Tidy Inventory
@ $6C04 label=Tidy_Inventory
D $6C04 Moves the items in the duffel bag so that there are no gaps between
. them.
E $6C04 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6911 }
. LIST#
  $6C04,$05 Start before the first slot.
  $6C09,$05 Set bit 0 of *#R$5C29, to show that this is the first call.
N $6C0E Find the first empty slot, going across each row in turn.
@ $6C0E label=Tidy_Inventory_Find_Gap_Loop
  $6C0E,$03 Call #R$6C39.
  $6C11,$06 Return if all of the slots have been checked.
  $6C17,$04 Jump back to #R$6C0E if this slot is in use.
  $6C1B,$03 Point #REGiy at the empty slot (using the stack).
N $6C1E Find an item further on which can be moved into it.
@ $6C1E label=Tidy_Inventory_Find_Item_Loop
  $6C1E,$03 Call #R$6C39.
  $6C21,$07 Jump to #R$6C2D unless this is the last slot.
  $6C28,$03 Return if the last slot is empty.
  $6C2B,$02 Jump to #R$6C31.
N $6C2D See whether this slot has an item which can be moved.
@ $6C2D label=Tidy_Inventory_Check_Item
  $6C2D,$04 Jump back to #R$6C1E if this slot is empty.
N $6C31 Fill the gap with this item.
@ $6C31 label=Tidy_Inventory_Move_Item
  $6C31,$06 Move the item into the empty slot.
  $6C37,$02 Jump to #R$6C04 to look for another gap.

c $6C39 Find Next Inventory Slot
@ $6C39 label=Find_Next_Inventory_Slot
D $6C39 Moves to the next inventory slot, going across each row of two slots
. in turn.
R $6C39 O:HL Address of the slot
E $6C39 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6977 }
. LIST#
  $6C39,$03 Fetch the slot number from *#R$5C53.
  $6C3C,$07 Jump to #R$6C49 if it is in the left column, using bit 0 of
. *#R$5C29.
  $6C43,$02 Move to the left of the next row.
  $6C45,$02 Show that this slot is in the left column.
  $6C47,$02 Jump to #R$6C4D.
N $6C49 The last slot was in the left column.
@ $6C49 label=Find_Next_Inventory_Slot_Right
  $6C49,$02 Move to the slot on the right.
  $6C4B,$02 Show that this slot is in the right column.
N $6C4D Work out the address of the slot.
@ $6C4D label=Find_Next_Inventory_Slot_Store
  $6C4D,$03 Write the slot number to *#R$5C53.
  $6C50,$05 Point #REGhl at the slot, counting from #R$5C60.
  $6C55,$01 Return if there is no carry to add to the high byte.
  $6C56,$01 Add the carry to the high byte.
  $6C57,$01 Return.

c $6C58 Show Clock
@ $6C58 label=Show_Clock
D $6C58 Prints the clock, as long as the player is carrying it.
E $6C58 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7372 }
. { #INHERITANCE2,$6BED }
. LIST#
  $6C58,$08 Call #R$7F27 to find whether the watch is being carried.
  $6C60,$01 Return if it is not.
  $6C61,$03 Call #R$6C74.
  $6C64,$03 Call #R$8425.
  $6C67,$03 Call #R$6C7C.
  $6C6A,$01 Return.

c $6C6B Print Leading Zero
@ $6C6B label=Print_Leading_Zero
D $6C6B Prints a zero before a number which has only one digit.
R $6C6B A Number which is about to be printed
  $6C6B,$03 Return if the number has two digits.
  $6C6E,$05 Call #R$8093 to print a zero.
  $6C73,$01 Return.

c $6C74 Start Drawing
@ $6C74 label=Start_Drawing
D $6C74 Shows that something is being drawn, so that timed tasks do not draw
. at the same time.
  $6C74,$01 Stash #REGhl on the stack.
  $6C75,$05 Set bit 6 of *#R$5C2A, to show that something is being drawn.
  $6C7A,$01 Restore #REGhl from the stack.
  $6C7B,$01 Return.

c $6C7C Finish Drawing
@ $6C7C label=Finish_Drawing
D $6C7C Runs any timed tasks which were put off while something was being
. drawn.
  $6C7C,$08 Stash the registers on the stack.
  $6C84,$08 Call #R$6D7C if an animation is due.
  $6C8C,$08 Call #R$6B7B if the notary is due to move.
  $6C94,$08 Call #R$673A if the bar is due to take some money.
  $6C9C,$05 Reset bit 6 of *#R$5C2A, to show that nothing is being drawn.
  $6CA1,$08 Restore the registers from the stack.
  $6CA9,$01 Return.

c $6CAA Draw Sprite
@ $6CAA label=Draw_Sprite
D $6CAA Draws sprite number #REGa at the position in #REGde.
R $6CAA A Sprite number
R $6CAA D Column
R $6CAA E Row
E $6CAA View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6A81 }
. { #INHERITANCE2,$6B3C }
. LIST#
  $6CAA,$08 Stash the registers on the stack.
  $6CB2,$03 Call #R$6C74.
  $6CB5,$08 Point #REGhl at the entry for this sprite in #R$9207. Each entry
. is two bytes.
  $6CBD,$02 Jump to #R$6CCA.

c $6CBF Draw Listed Picture
@ $6CBF label=Draw_Listed_Picture
D $6CBF Draws the picture whose offset is at #REGhl.
R $6CBF D Column
R $6CBF E Row
R $6CBF HL Address of the offset of the picture
E $6CBF View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6A90 }
. { #INHERITANCE2,$6B4A }
. LIST#
  $6CBF,$08 Stash the registers on the stack.
  $6CC7,$03 Call #R$6C74.
N $6CCA The rest is the same for a sprite and for any other picture.
@ $6CCA label=Draw_Listed_Picture_Draw_Picture
  $6CCA,$07 Swap the column and the row, then store them as the drawing
. position.
  $6CD1,$03 Fetch the offset of the picture.
  $6CD4,$04 Add the base address for pictures from *#R$5C05.
  $6CD8,$03 Call #R$820F.
  $6CDB,$05 Reset bit 6 of *#R$5C2A, to show that nothing is being drawn.
  $6CE0,$08 Restore the registers from the stack.
  $6CE8,$01 Return.

c $6CE9 Start Timed Animation
@ $6CE9 label=Start_Timed_Animation
D $6CE9 Starts the timed task which stops the animation, then carries on into
. #R$6D1E.
R $6CE9 A Animation number
E $6CE9 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6B77 }
. LIST#
  $6CE9,$01 Stash the animation number on the stack.
  $6CEA,$07 Jump to #R$6CF6 if no animation is running.
  $6CF1,$05 Call #R$6D5D, keeping the value of #REGhl.
N $6CF6 Nothing else is moving, so this animation can start.
@ $6CF6 label=Start_Timed_Animation_Set_Flag
  $6CF6,$02 Set bit 3 of *#R$5C2C, to show that an animation is running.
  $6CF8,$02 Jump to #R$6D03, over the timed task.
@ $6CFA label=Animation_Timeout_Task
W $6CFA,$02 Link to the next task.
W $6CFC,$02 Countdown.
W $6CFE,$02 Value used to reset the countdown.
W $6D00,$02 Handler: #R$6D5D.
B $6D02,$01 Enabled flag.
N $6D03 Start the timed task, which stops the animation.
@ $6D03 label=Start_Timed_Animation_Add_Task
  $6D03,$06 Clear the link to the next task.
  $6D09,$09 Set both the countdown and its reset value to #N($0096,$04,$04).
  $6D12,$05 Enable the task.
  $6D17,$06 Call #R$84F3 to add the task at #R$6CFA to the list.
  $6D1D,$01 Restore the animation number from the stack.

c $6D1E Start Animation
@ $6D1E label=Start_Animation
D $6D1E Starts the timed task which draws animation number #REGa.
R $6D1E A Animation number
E $6D1E View the equivalent code in;
. #LIST
. { #INHERITANCE1,$72B9 }
. { #INHERITANCE2,$6B82 }
. LIST#
  $6D1E,$0A Point #REGhl at the record for this animation, which is eight
. bytes long. They are numbered from one.
  $6D28,$03 Store the address of the record at *#R$5C07.
  $6D2B,$04 The position of the animation comes after the three pictures.
  $6D2F,$04 Fetch the position. The row in the record is one too many.
  $6D33,$04 Store the position at *#R$5C57.
  $6D37,$02 Jump to #R$6D42, over the timed task.
@ $6D39 label=Animation_Task
W $6D39,$02 Link to the next task.
W $6D3B,$02 Countdown.
W $6D3D,$02 Value used to reset the countdown.
W $6D3F,$02 Handler: #R$6D6F.
B $6D41,$01 Enabled flag.
N $6D42 Start the timed task, which draws the pictures.
@ $6D42 label=Start_Animation_Add_Task
  $6D42,$06 Clear the link to the next task.
  $6D48,$09 Set both the countdown and its reset value to #N($0005,$04,$04).
  $6D51,$05 Enable the task.
  $6D56,$06 Call #R$84F3 to add the task at #R$6D39 to the list.
  $6D5C,$01 Return.

c $6D5D Stop Animation
@ $6D5D label=Stop_Animation
D $6D5D Called by the timed task at #R$6CFA. Stops the current animation.
E $6D5D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$733B }
. LIST#
  $6D5D,$06 Call #R$850D to stop the animation.
  $6D63,$06 Call #R$850D to stop the task which would have stopped it.
  $6D69,$05 Reset bit 3 of *#R$5C2C, to show that no animation is running.
  $6D6E,$01 Return.

c $6D6F Update Animation
@ $6D6F label=Update_Animation
D $6D6F Called by the timed task at #R$6D39. Draws the animation, or leaves
. that until the current drawing has finished.
  $6D6F,$07 Jump to #R$6D7C if nothing is being drawn.
  $6D76,$05 Set bit 0 of *#R$5C2C, to draw the animation later.
  $6D7B,$01 Return.

c $6D7C Animate Picture
@ $6D7C label=Animate_Picture
D $6D7C Draws a random picture from the current animation.
E $6D7C View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7311 }
. { #INHERITANCE2,$6BC0 }
. LIST#
  $6D7C,$05 Reset bit 0 of *#R$5C2C, as the animation is being drawn now.
  $6D81,$06 Keep the current drawing position at *#R$5C71, as this can happen
. in the middle of drawing something else.
  $6D87,$01 Stash #REGaf on the stack.
  $6D88,$03 Fetch the address of the current animation from *#R$5C07.
  $6D8B,$02 Pick a random number.
  $6D8D,$02,b$01 Keep only bits 0-1, for a number from #N$00 to #N$03.
  $6D8F,$02 Jump to #R$6D98 to use the first picture if this is zero.
  $6D91,$02 Move to the second picture.
  $6D93,$03 Jump to #R$6D98 if the number was one.
  $6D96,$02 Move to the third picture for any other number.
N $6D98 Draw the picture which was chosen.
@ $6D98 label=Animate_Picture_Draw
  $6D98,$07 Call #R$6CBF to draw it at the position at *#R$5C57.
  $6D9F,$01 Restore #REGaf from the stack.
  $6DA0,$06 Put back the previous drawing position.
  $6DA6,$01 Return.

c $6DA7 Show Scene
@ $6DA7 label=Show_Scene
D $6DA7 Draws scene number #REGa, then prints the amount of money.
R $6DA7 A Scene number
  $6DA7,$03 Call #R$81AE.
  $6DAA,$03 Call #R$5EFE.
  $6DAD,$01 Return.

c $6DAE Do Nothing
@ $6DAE label=Do_Nothing
D $6DAE Returns straight away, so the calls to this routine have no effect.
E $6DAE View the equivalent code in;
. #LIST
. { #INHERITANCE2,$6518 }
. LIST#
  $6DAE,$01 Return.

c $6DAF Enter Continue Code
@ $6DAF label=Enter_Continue_Code
D $6DAF Reads the eight letter code given by the previous part into
. #R$FFF0.
E $6DAF View the equivalent code in;
. #LIST
. { #INHERITANCE2,$647F }
. LIST#
  $6DAF,$02 Start with no letters entered.
  $6DB1,$03 Point #REGhl at the space for the code, at #R$FFF0.
N $6DB4 Read one key at a time.
@ $6DB4 label=Enter_Continue_Code_Loop
  $6DB4,$04 Return once eight letters have been entered.
  $6DB8,$03 Call #R$85F6.
  $6DBB,$04 Jump to #R$6DD5 unless this is the delete key.
  $6DBF,$04 Jump back to #R$6DB4 if there is nothing to delete.
N $6DC3 Delete the last letter.
  $6DC3,$02 Stash the number of letters and the code pointer on the stack.
  $6DC5,$04 Move the print position back by one column.
  $6DC9,$05 Call #R$8093 to print a full stop over the letter.
  $6DCE,$01 Move the print position back again.
  $6DCF,$02 Restore the code pointer and the number of letters from the stack.
  $6DD1,$01 Take one off the number of letters.
  $6DD2,$01 Move the code pointer back.
  $6DD3,$02 Jump to #R$6DB4.
N $6DD5 Add this letter to the code.
@ $6DD5 label=Enter_Continue_Code_Print_Character
  $6DD5,$01 Store the letter.
  $6DD6,$01 Stash the number of letters on the stack.
  $6DD7,$03 Call #R$8093.
  $6DDA,$01 Restore the number of letters from the stack.
  $6DDB,$01 Add one to the number of letters.
  $6DDC,$01 Move to the next space.
  $6DDD,$02 Jump to #R$6DB4.

c $6DDF Draw Panel Icon
@ $6DDF label=Draw_Panel_Icon
D $6DDF Draws the picture at #R$6E1D, which is three cells wide and three
. cells high, in blue.
E $6DDF View the equivalent code in;
. #LIST
. { #INHERITANCE2,$64DA }
. LIST#
  $6DDF,$06 Call #R$8298 to find the position on the screen.
  $6DE5,$03 Point #REGhl at the picture, at #R$6E1D.
  $6DE8,$02 Set a counter in #REGc for #N$03 rows of cells.
N $6DEA Draw one row of cells.
@ $6DEA label=Draw_Panel_Icon_Row_Loop
  $6DEA,$04 Stash the row counter, the screen address and the attribute
. address on the stack.
  $6DEE,$02 Set a counter in #REGc for #N$03 cells.
N $6DF0 Draw one cell.
@ $6DF0 label=Draw_Panel_Icon_Cell_Loop
  $6DF0,$02 Set a counter in #REGb for #N$08 pixel rows.
  $6DF2,$01 Stash the screen address on the stack.
N $6DF3 Copy the pixels of the cell.
@ $6DF3 label=Draw_Panel_Icon_Pixel_Loop
  $6DF3,$02 Copy one row of the cell to the screen buffer.
  $6DF5,$02 Move to the next row of both.
  $6DF7,$02 Decrease the counter and loop back to #R$6DF3 until it is zero.
  $6DF9,$01 Restore the screen address from the stack.
  $6DFA,$01 Move to the next cell in the screen buffer.
  $6DFB,$03 Fetch the colours from the attribute buffer.
  $6DFE,$02,b$01 Keep everything except the ink colour.
  $6E00,$02,b$01 Add blue ink.
  $6E02,$03 Write the colours back to the attribute buffer.
  $6E05,$02 Move to the next cell in the attribute buffer.
  $6E07,$03 Decrease the cell counter and loop back to #R$6DF0 until it is
. zero.
N $6E0A Move to the next row of cells.
  $6E0A,$07 Restore the attribute address from the stack, and move it down by
. one row.
  $6E11,$07 Restore the screen address from the stack, and move it down by one
. row.
  $6E18,$01 Restore the row counter from the stack.
  $6E19,$03 Decrease the row counter and loop back to #R$6DEA until it is
. zero.
  $6E1C,$01 Return.

b $6E1D Graphics: Panel Icon
@ $6E1D label=Graphics_Panel_Icon
D $6E1D The picture drawn by #R$6DDF, three cells wide and three cells high.
N $6E1D #UDGTABLE(default,centre)
. { #UDGARRAY$03,attr=$39,scale=$04($6E1D-$6E5D-$08)(panel-icon) }
. UDGTABLE#
  $6E1D,$48,$08

c $6E65 Show Message Box
@ $6E65 label=Show_Message_Box
D $6E65 Shows the message at #REGhl in a box, then restores the screen behind
. it.
R $6E65 HL Address of the message
  $6E65,$08 Stash the registers on the stack.
  $6E6D,$03 Call #R$6DAE.
N $6E70 Each message starts with four bytes, which come before its text.
  $6E70,$05 Fetch which side the tail is on, and store it at *#R$5C56.
  $6E75,$05 Fetch the animation number, and store it at *#R$5C48.
  $6E7A,$05 Fetch the column of the text, and store it at *#R$5C6F.
  $6E7F,$05 Fetch the row of the text, and store it at *#R$5C70.
  $6E84,$05 Call #R$8141, keeping the message pointer.
  $6E89,$01 Stash the message pointer on the stack.
  $6E8A,$03 Call #R$6F1F.
  $6E8D,$03 Call #R$6F51.
  $6E90,$03 Call #R$6FC1.
  $6E93,$03 Call #R$6EFB.
  $6E96,$06 Set the print position to column #N$01 of row #N$01.
  $6E9C,$05 Set the print colours to black on white.
  $6EA1,$01 Restore the message pointer from the stack.
  $6EA2,$03 Call #R$705A.
  $6EA5,$06 Set the print position to column #N$01 of row #N$01.
  $6EAB,$05 Set the print colours to white on black.
  $6EB0,$03 Call #R$814C.
N $6EB3 The longer the message, the longer it stays on the screen.
  $6EB3,$0F Multiply the width by the height, then by four, and store this at
. *#R$5C69 as the length of the delay.
  $6EC2,$06 Jump to #R$6EE1 if nobody is animated while the message is shown.
  $6EC8,$03 Call #R$6CE9.
  $6ECB,$03 Point #REGhl at the flags at #R$5C2C.
N $6ECE Keep the message on the screen until the animation has finished.
@ $6ECE label=Show_Message_Box_Animation_Loop
  $6ECE,$05 Call #R$817B, keeping the value of #REGhl.
  $6ED3,$04 Jump back to #R$6ECE if the animation is still running.
  $6ED7,$08 Wait for the length of the delay, keeping the value of #REGhl.
  $6EDF,$02 Jump to #R$6EE9.
N $6EE1 There is no animation, so only the delay matters.
@ $6EE1 label=Show_Message_Box_Wait
  $6EE1,$08 Wait for the length of the delay, keeping the value of #REGhl.
N $6EE9 Take the message away again.
@ $6EE9 label=Show_Message_Box_Close
  $6EE9,$03 Call #R$8141.
  $6EEC,$03 Call #R$6F8F.
  $6EEF,$03 Call #R$814C.
  $6EF2,$08 Restore the registers from the stack.
  $6EFA,$01 Return.

c $6EFB Open Message Box
@ $6EFB label=Open_Message_Box
D $6EFB Works out the edges of the message box from the size of its text, and
. clears it.
  $6EFB,$04 Fetch the top left corner of the text.
  $6EFF,$04 Add the width and the height to find the bottom right corner.
  $6F03,$06 Swap the column and the row of both corners.
  $6F09,$07 Store the corners as the edges of window #N$09.
  $6F10,$0A Clear the window to white.
  $6F1A,$04 Go back to clearing windows to black.
  $6F1E,$01 Return.

c $6F1F Measure Message
@ $6F1F label=Measure_Message
D $6F1F Finds the width and height of a message.
R $6F1F HL Address of the text
  $6F1F,$03 Start with one line in #REGb, and a width of zero in #REGc.
  $6F22,$01 Start counting the characters in this line, in #REGd.
N $6F23 Count the characters in each line.
@ $6F23 label=Measure_Message_Loop
  $6F23,$02 Fetch the next character, and move on.
  $6F25,$03 Jump to #R$6F41 if this is the end of the message.
  $6F28,$04 Jump to #R$6F3B if this is the end of the line.
  $6F2C,$04 Jump to #R$6F33 if this marks a number.
  $6F30,$01 Count this character.
  $6F31,$02 Jump to #R$6F23.
N $6F33 The mark is followed by a digit, which is how much space the number
. needs.
@ $6F33 label=Measure_Message_Add_Number
  $6F33,$02 Fetch the digit, and move on.
  $6F35,$04 Add this many characters to the line.
  $6F39,$02 Jump to #R$6F23.
N $6F3B This is the end of a line.
@ $6F3B label=Measure_Message_End_Line
  $6F3B,$01 Count another line.
  $6F3C,$03 Call #R$6F49.
  $6F3F,$02 Jump to #R$6F23.
N $6F41 This is the end of the message, so the last line is finished as well.
@ $6F41 label=Measure_Message_End
  $6F41,$03 Call #R$6F49.
  $6F44,$04 Store the width at *#R$5C42 and the height at *#R$5C43.
  $6F48,$01 Return.

c $6F49 Update Message Width
@ $6F49 label=Update_Message_Width
D $6F49 Keeps the width of the longest line found so far.
R $6F49 C Longest line so far
R $6F49 D Length of this line
R $6F49 O:C Longest line so far
R $6F49 O:D Zero, ready to count the next line
  $6F49,$04 Jump to #R$6F4E if this line is not the longest so far.
  $6F4D,$01 Keep its length as the width.
N $6F4E Get ready for the next line.
@ $6F4E label=Update_Message_Width_Clear_Count
  $6F4E,$02 Start counting the next line from zero.
  $6F50,$01 Return.

c $6F51 Save Box Background
@ $6F51 label=Save_Box_Background
D $6F51 Saves the part of the screen which a message box is about to cover.
  $6F51,$04 Fetch the width and the height of the text.
  $6F55,$03 Add three rows, for the border and the tail.
  $6F58,$03 Point #REGde at the space for the cells, at #R$70E8.
  $6F5B,$04 Start one row above the text.
  $6F5F,$03 Store the position at *#R$70E4.
  $6F62,$04 Store the size at *#R$70E6.
  $6F66,$02 The windows start two columns in from the edge of the screen.
N $6F68 Save one row of cells.
@ $6F68 label=Save_Box_Background_Row_Loop
  $6F68,$01 Stash the position on the stack.
  $6F69,$05 Call #R$8298, with the position in #REGde.
N $6F6E Save the colours of the cell, then its pixels.
@ $6F6E label=Save_Box_Background_Cell_Loop
  $6F6E,$01 Stash the size on the stack.
  $6F6F,$05 Save the colours of this cell.
  $6F74,$02 Move to the next cell in the attribute buffer.
  $6F76,$01 Stash the screen address on the stack.
  $6F77,$02 Set a counter in #REGb for #N$08 pixel rows.
N $6F79 Save the pixels of the cell.
@ $6F79 label=Save_Box_Background_Pixel_Loop
  $6F79,$02 Save one row from the screen buffer.
  $6F7B,$02 Move to the next row of both.
  $6F7D,$02 Decrease the counter and loop back to #R$6F79 until it is zero.
  $6F7F,$02 Restore the screen address from the stack, and move to the next
. cell.
  $6F81,$01 Restore the size from the stack.
  $6F82,$03 Decrease the width counter and loop back to #R$6F6E until it is
. zero.
  $6F85,$01 Restore the position from the stack.
  $6F86,$02 Return if this was the last row.
  $6F88,$04 Reset the width counter.
  $6F8C,$01 Move down by one row.
  $6F8D,$02 Jump to #R$6F68.

c $6F8F Restore Box Background
@ $6F8F label=Restore_Box_Background
D $6F8F Puts back the part of the screen which a message box covered.
  $6F8F,$03 Point #REGhl at the saved cells, at #R$70E8.
  $6F92,$04 Fetch the position from *#R$70E4.
  $6F96,$04 Fetch the size from *#R$70E6.
  $6F9A,$02 The windows start two columns in from the edge of the screen.
N $6F9C Put back one row of cells.
@ $6F9C label=Restore_Box_Background_Row_Loop
  $6F9C,$01 Stash the position on the stack.
  $6F9D,$03 Call #R$8298.
N $6FA0 Put back the colours of the cell, then its pixels.
@ $6FA0 label=Restore_Box_Background_Cell_Loop
  $6FA0,$01 Stash the size on the stack.
  $6FA1,$04 Put back the colours of this cell.
  $6FA5,$03 Move to the next cell of both.
  $6FA8,$02 Set a counter in #REGb for #N$08 pixel rows.
  $6FAA,$01 Stash the screen address on the stack.
N $6FAB Put back the pixels of the cell.
@ $6FAB label=Restore_Box_Background_Pixel_Loop
  $6FAB,$02 Put back one row of the screen buffer.
  $6FAD,$02 Move to the next row of both.
  $6FAF,$02 Decrease the counter and loop back to #R$6FAB until it is zero.
  $6FB1,$02 Restore the screen address from the stack, and move to the next
. cell.
  $6FB3,$01 Restore the size from the stack.
  $6FB4,$03 Decrease the width counter and loop back to #R$6FA0 until it is
. zero.
  $6FB7,$01 Restore the position from the stack.
  $6FB8,$02 Return if this was the last row.
  $6FBA,$01 Move down by one row.
  $6FBB,$04 Reset the width counter.
  $6FBF,$02 Jump to #R$6F9C.

c $6FC1 Draw Message Box Border
@ $6FC1 label=Draw_Message_Box_Border
D $6FC1 Draws the border of the message box, and the tail which points to
. whoever is speaking.
  $6FC1,$06 Start one row above the text, and two columns in from the edge of
. the screen.
  $6FC7,$05 Call #R$8298, with the position in #REGde.
  $6FCC,$07 Call #R$700F to draw the top row, using #R$709C.
  $6FD3,$0A Find the row below the text.
  $6FDD,$05 Call #R$8298, with the position in #REGde.
  $6FE2,$07 Call #R$700F to draw the bottom row, using #R$70B7.
N $6FE9 Draw the tail under the box.
  $6FE9,$04 Point #REGix at the tail for the right-hand side.
  $6FED,$03 Start from the position of the text.
  $6FF0,$06 The tail goes near the right-hand end of the box.
  $6FF6,$06 Jump to #R$7002 if this is the side which is wanted.
  $6FFC,$06 Use the other tail, near the left-hand end of the box.
N $7002 Draw whichever tail was chosen.
@ $7002 label=Draw_Message_Box_Border_Draw_Tail
  $7002,$04 Find the position of the tail, which is one row below the border.
  $7006,$05 Call #R$8298, with the position in #REGde.
  $700B,$03 Call #R$702D.
  $700E,$01 Return.

c $700F Draw Border Row
@ $700F label=Draw_Border_Row
D $700F Draws one row of the border of the message box.
R $700F HL Address in the screen buffer
R $700F IX Address of the first piece of the border
R $700F IY Address in the attribute buffer
  $700F,$03 Call #R$702D to draw the left-hand corner.
  $7012,$05 Move on to the middle piece. Each piece is nine bytes long.
  $7017,$06 Set a counter in #REGb for the width, without the two corners.
N $701D Repeat the middle piece between the two corners.
@ $701D label=Draw_Border_Row_Loop
  $701D,$05 Call #R$702D to draw the middle piece, keeping the counter.
  $7022,$02 Decrease the counter and loop back to #R$701D until it is zero.
  $7024,$05 Move on to the last piece.
  $7029,$03 Call #R$702D to draw the right-hand corner.
  $702C,$01 Return.

c $702D Draw Border Cell
@ $702D label=Draw_Border_Cell
D $702D Saves one cell of the screen, then draws a cell of the border over it.
R $702D HL Address in the screen buffer
R $702D IX Address of the piece of the border
R $702D IY Address in the attribute buffer
R $702D O:HL Address of the next cell in the screen buffer
R $702D O:IY Address of the next cell in the attribute buffer
  $702D,$02 Stash the address of the piece on the stack.
N $702F Copy whatever is on the screen to #R$765C. Nothing reads it from
. there.
  $702F,$03 Point #REGde at #R$765C.
  $7032,$02 Set a counter in #REGb for #N$08 pixel rows.
  $7034,$01 Stash the screen address on the stack.
N $7035 Copy the cell.
@ $7035 label=Draw_Border_Cell_Loop
  $7035,$02 Copy one row of the cell.
  $7037,$02 Move to the next row of both.
  $7039,$02 Decrease the counter and loop back to #R$7035 until it is zero.
  $703B,$01 Restore the screen address from the stack.
N $703C The border only has an ink colour, so the paper colour stays as it
. was.
  $703C,$03 Fetch the colours of this cell.
  $703F,$02,b$01 Keep only the paper colour, with its bright and flash bits.
  $7041,$03 Add the ink colour of the piece.
  $7044,$03 Store the new colours.
  $7047,$02 Set a counter in #REGb for #N$08 pixel rows.
  $7049,$01 Stash the screen address on the stack.
N $704A Draw the piece.
@ $704A label=Draw_Border_Cell_Draw_Loop
  $704A,$06 Draw one row of the piece.
  $7050,$01 Move down by one pixel row.
  $7051,$02 Decrease the counter and loop back to #R$704A until it is zero.
  $7053,$03 Restore the screen address and the address of the piece from the
. stack.
  $7056,$03 Move to the next cell on the screen.
  $7059,$01 Return.

c $705A Print Box Message
@ $705A label=Print_Box_Message
D $705A Prints the text of a message in its box.
R $705A HL Address of the text
  $705A,$08 Set the print position to the start of the text.
N $7062 Print one character at a time.
@ $7062 label=Print_Box_Message_Loop
  $7062,$02 Fetch the next character, and move on.
  $7064,$03 Jump to #R$708B if this is the end of the message.
  $7067,$04 Jump to #R$707C if this is the end of the line.
  $706B,$04 Jump to #R$7074 if this marks a number.
  $706F,$03 Call #R$8093.
  $7072,$02 Jump to #R$7062.
N $7074 This is a place for a number.
@ $7074 label=Print_Box_Message_Number
  $7074,$05 Call #R$604D, keeping the message pointer.
  $7079,$01 Skip the digit which follows the mark.
  $707A,$02 Jump to #R$7062.
N $707C This is the end of a line.
@ $707C label=Print_Box_Message_New_Line
  $707C,$0D Move the print position to the start of the next line.
  $7089,$02 Jump to #R$7062.
N $708B The whole message has been printed.
@ $708B label=Print_Box_Message_Return
  $708B,$01 Return.

b $708C Stake Limits
@ $708C label=Stake_Limits
D $708C Decimal numbers of eight digits, used when a stake is being chosen. Most
. of the code which reads them points at the last byte.
N $708C The smallest stake, which is also the amount that each key press adds
. or takes away.
  $708C,$04
N $7090 The largest stake which can still be added to.
@ $7090 label=Largest_Stake
  $7090,$04
N $7094 Not used.
  $7094,$04
N $7098 Zero, for clearing the stake and for checking whether there is any
. money left.
@ $7098 label=Zero_Amount
  $7098,$04

b $709C Message Box Border
@ $709C label=Message_Box_Border
D $709C The cells which make up the border of a message box. Each one has its
. ink colour, then its pixels. The paper already on the screen is kept.
N $709C Top left corner.
  $709C,$01 Ink: #N(#PEEK(#PC)).
  $709D,$08 #UDG(#PC,attr=#PEEK($709C))
N $70A5 Top edge.
  $70A5,$01 Ink: #N(#PEEK(#PC)).
  $70A6,$08 #UDG(#PC,attr=#PEEK($70A5))
N $70AE Top right corner.
  $70AE,$01 Ink: #N(#PEEK(#PC)).
  $70AF,$08 #UDG(#PC,attr=#PEEK($70AE))
N $70B7 Bottom left corner.
@ $70B7 label=Message_Box_Border_Bottom
  $70B7,$01 Ink: #N(#PEEK(#PC)).
  $70B8,$08 #UDG(#PC,attr=#PEEK($70B7))
N $70C0 Bottom edge.
  $70C0,$01 Ink: #N(#PEEK(#PC)).
  $70C1,$08 #UDG(#PC,attr=#PEEK($70C0))
N $70C9 Bottom right corner.
  $70C9,$01 Ink: #N(#PEEK(#PC)).
  $70CA,$08 #UDG(#PC,attr=#PEEK($70C9))
N $70D2 Tail at the left end of the box.
@ $70D2 label=Message_Box_Left_Tail
  $70D2,$01 Ink: #N(#PEEK(#PC)).
  $70D3,$08 #UDG(#PC,attr=#PEEK($70D2))
N $70DB Tail at the right end of the box.
@ $70DB label=Message_Box_Right_Tail
  $70DB,$01 Ink: #N(#PEEK(#PC)).
  $70DC,$08 #UDG(#PC,attr=#PEEK($70DB))

g $70E4 Message Box Background
@ $70E4 label=Message_Box_Background
D $70E4 Where #R$6F51 keeps whatever is behind a message box, so that
. #R$6F8F can put it back. Until the first box is shown, it holds leftovers
. from the programmer's disk, including the file names PROG.REL, PROG.PRN and
. PROG.MAC.
N $70E4 The position of the box.
W $70E4,$02
N $70E6 The size of the box.
@ $70E6 label=Message_Box_Background_Size
W $70E6,$02
N $70E8 The colours and pixels of each cell.
@ $70E8 label=Message_Box_Background_Cells
  $70E8,$0488,$08

b $7570 Leftover Source Code
@ $7570 label=Leftover_Source_Code
D $7570 Fragments of the original assembler source code, with a French comment.
B $7570,$04
T $7574,$01 "#STR$7574,$00,$01"
B $7575,$01
T $7576,$05 "#STR$7576,$00,$05"
B $757B,$01 Newline.
B $757C,$01
T $757D,$13 "#STR$757D,$00,$13"
B $7590,$01 Newline.
B $7591,$01
T $7592,$13 "#STR$7592,$00,$13"
B $75A5,$01 Newline.
B $75A6,$01
T $75A7,$12 "#STR$75A7,$00,$12"
B $75B9,$01 Newline.
B $75BA,$01
B $75BB,$01 Newline.
B $75BC,$01
T $75BD,$09 "#STR$75BD,$00,$09"
B $75C6,$01 Newline.
B $75C7,$01
B $75C8,$01 Newline.
B $75C9,$01
B $75CA,$01 Newline.
B $75CB,$01
B $75CC,$01 Newline.
B $75CD,$02
T $75CF,$01 "#STR$75CF,$00,$01"
B $75D0,$01 Newline.
B $75D1,$02
T $75D3,$0C "#STR$75D3,$00,$0C"
B $75DF,$01 Newline.
B $75E0,$03
T $75E3,$01 "#STR$75E3,$00,$01"
B $75E4,$01 Newline.
B $75E5,$01
B $75E6,$01 Newline.
B $75E7,$01
T $75E8,$0E "#STR$75E8,$00,$0E"
B $75F6,$01
T $75F7,$0E "#STR$75F7,$00,$0E"
B $7605,$01 Newline.
B $7606,$01
T $7607,$46 "#STR$7607,$00,$46"
B $764D,$01 Newline.
B $764E,$01
B $764F,$01 Newline.
B $7650,$01
B $7651,$01 Newline.
B $7652,$01
T $7653,$04 "#STR$7653,$00,$04"
B $7657,$01 Newline.
B $7658,$01
B $7659,$01 Newline.
B $765A,$01
T $765B,$01 "#STR$765B,$00,$01"

g $765C Border Cell Workspace
@ $765C label=Border_Cell_Workspace
D $765C Where #R$702D copies the pixels of each cell before drawing over it.
. Until then, it holds the end of the leftover source code.
  $765C,$08

g $7664 Roulette Table Address
@ $7664 label=Roulette_Table_Address
D $7664 The address of the table for the current roulette bet.
W $7664,$02

b $7666 Roulette Black And Red Numbers
@ $7666 label=Roulette_Black_And_Red_Numbers
D $7666 The nine roulette numbers for a bet on black or red. The first four
. win for black, the last four win for red, and the five is in between.
  $7666,$04 Black.
  $766A,$01 The five.
  $766B,$04 Red.

b $766F Roulette Even And Odd Numbers
@ $766F label=Roulette_Even_And_Odd_Numbers
D $766F The nine roulette numbers for a bet on even or odd. The first four win
. for even, the last four win for odd, and the five is in between.
  $766F,$04 Even.
  $7673,$01 The five.
  $7674,$04 Odd.

b $7678 Roulette Low And High Numbers
@ $7678 label=Roulette_Low_And_High_Numbers
D $7678 The nine roulette numbers for a bet on low or high. The first four win
. for low, the last four win for high, and the five is in between.
  $7678,$04 Low.
  $767C,$01 The five.
  $767D,$04 High.

b $7681 Roulette Number Flags
@ $7681 label=Roulette_Number_Flags
D $7681 The bets which each number belongs to.
. #TABLE(default,centre)
. { =h Bit | =h Meaning }
. { #N$00 | Black }
. { #N$01 | Red }
. { #N$02 | Low }
. { #N$03 | High }
. { #N$04 | Even }
. { #N$05 | Odd }
. TABLE#
  $7681,$09,b$01

b $768A Dice Totals
@ $768A label=Dice_Totals
D $768A The total of the two dice for each result. The first three lose, and
. the next two win.
  $768A,$0B,$08

b $7695 Dice Numbers
@ $7695 label=Dice_Numbers
D $7695 The numbers on the two dice for each result, with four bits for each.
  $7695,$0B,$08

g $76A0 Second Reel Symbol
@ $76A0 label=Second_Reel_Symbol
D $76A0 Where the second reel of the slot machine has stopped.
W $76A0,$02

g $76A2 Third Reel Symbol
@ $76A2 label=Third_Reel_Symbol
D $76A2 Where the third reel of the slot machine has stopped.
W $76A2,$02

g $76A4 Reel Symbol Counts
@ $76A4 label=Reel_Symbol_Counts
D $76A4 How many there are of each symbol.
  $76A4,$06

b $76AA Winning Reel Sets
@ $76AA label=Winning_Reel_Sets
D $76AA The winning sets. Each one has how many of the first five symbols are
. needed, where #N$FF matches anything, then the number of dollars it pays for
. each token.
  $76AA,$3C,$06

u $76E6
  $76E6,$0D,$08

b $76F3 Hotspot Table
@ $76F3 label=Hotspot_Table
D $76F3 The areas of each scene which react to the pointer. Searched by the
. routine at #R$82D6.
N $76F3 Scene #N$00.
  $76F3,$01 Number of hotspots: #N$08.
  $76F4,$04 Left, top, right and bottom.
W $76F8,$02 Handler: #R$67A8.
  $76FA,$04 Left, top, right and bottom.
W $76FE,$02 Handler: #R$5E1F.
  $7700,$04 Left, top, right and bottom.
W $7704,$02 Handler: #R$6153.
  $7706,$04 Left, top, right and bottom.
W $770A,$02 Handler: #R$6387.
  $770C,$04 Left, top, right and bottom.
W $7710,$02 Handler: #R$6679.
  $7712,$04 Left, top, right and bottom.
W $7716,$02 Handler: #R$6153.
  $7718,$04 Left, top, right and bottom.
W $771C,$02 Handler: #R$6387.
  $771E,$04 Left, top, right and bottom.
W $7722,$02 Handler: #R$5E1F.
N $7724 Scene #N$01.
  $7724,$01 Number of hotspots: #N$11.
  $7725,$04 Left, top, right and bottom.
W $7729,$02 Handler: #R$618C.
  $772B,$04 Left, top, right and bottom.
W $772F,$02 Handler: #R$6167.
  $7731,$04 Left, top, right and bottom.
W $7735,$02 Handler: #R$618F.
  $7737,$04 Left, top, right and bottom.
W $773B,$02 Handler: #R$619A.
  $773D,$04 Left, top, right and bottom.
W $7741,$02 Handler: #R$619D.
  $7743,$04 Left, top, right and bottom.
W $7747,$02 Handler: #R$61B6.
  $7749,$04 Left, top, right and bottom.
W $774D,$02 Handler: #R$61B6.
  $774F,$04 Left, top, right and bottom.
W $7753,$02 Handler: #R$61B6.
  $7755,$04 Left, top, right and bottom.
W $7759,$02 Handler: #R$61B6.
  $775B,$04 Left, top, right and bottom.
W $775F,$02 Handler: #R$61B6.
  $7761,$04 Left, top, right and bottom.
W $7765,$02 Handler: #R$61B6.
  $7767,$04 Left, top, right and bottom.
W $776B,$02 Handler: #R$61B6.
  $776D,$04 Left, top, right and bottom.
W $7771,$02 Handler: #R$61B6.
  $7773,$04 Left, top, right and bottom.
W $7777,$02 Handler: #R$61B6.
  $7779,$04 Left, top, right and bottom.
W $777D,$02 Handler: #R$61A8.
  $777F,$04 Left, top, right and bottom.
W $7783,$02 Handler: #R$61AC.
  $7785,$04 Left, top, right and bottom.
W $7789,$02 Handler: #R$5E6F.
N $778B Scene #N$02.
  $778B,$01 Number of hotspots: #N$03.
  $778C,$04 Left, top, right and bottom.
W $7790,$02 Handler: #R$64E0.
  $7792,$04 Left, top, right and bottom.
W $7796,$02 Handler: #R$644F.
  $7798,$04 Left, top, right and bottom.
W $779C,$02 Handler: #R$63BD.
N $779E Scene #N$03.
  $779E,$01 Number of hotspots: #N$03.
  $779F,$04 Left, top, right and bottom.
W $77A3,$02 Handler: #R$67CA.
  $77A5,$04 Left, top, right and bottom.
W $77A9,$02 Handler: #R$6918.
  $77AB,$04 Left, top, right and bottom.
W $77AF,$02 Handler: #R$67C7.
N $77B1 Scene #N$04.
  $77B1,$01 Number of hotspots: #N$04.
  $77B2,$04 Left, top, right and bottom.
W $77B6,$02 Handler: #R$5E5A.
  $77B8,$04 Left, top, right and bottom.
W $77BC,$02 Handler: #R$5E33.
  $77BE,$04 Left, top, right and bottom.
W $77C2,$02 Handler: #R$5E6F.
  $77C4,$04 Left, top, right and bottom.
W $77C8,$02 Handler: #R$5F28.
N $77CA Scene #N$05.
  $77CA,$01 Number of hotspots: #N$02.
  $77CB,$04 Left, top, right and bottom.
W $77CF,$02 Handler: #R$6775.
  $77D1,$04 Left, top, right and bottom.
W $77D5,$02 Handler: #R$675F.
N $77D7 Scene #N$06.
  $77D7,$01 Number of hotspots: #N$04.
  $77D8,$04 Left, top, right and bottom.
W $77DC,$02 Handler: #R$6877.
  $77DE,$04 Left, top, right and bottom.
W $77E2,$02 Handler: #R$687F.
  $77E4,$04 Left, top, right and bottom.
W $77E8,$02 Handler: #R$6887.
  $77EA,$04 Left, top, right and bottom.
W $77EE,$02 Handler: #R$688F.
N $77F0 Scene #N$07.
  $77F0,$01 Number of hotspots: #N$08.
  $77F1,$04 Left, top, right and bottom.
W $77F5,$02 Handler: #R$6AFE.
  $77F7,$04 Left, top, right and bottom.
W $77FB,$02 Handler: #R$6A21.
  $77FD,$04 Left, top, right and bottom.
W $7801,$02 Handler: #R$6A21.
  $7803,$04 Left, top, right and bottom.
W $7807,$02 Handler: #R$6A21.
  $7809,$04 Left, top, right and bottom.
W $780D,$02 Handler: #R$6A41.
  $780F,$04 Left, top, right and bottom.
W $7813,$02 Handler: #R$6A41.
  $7815,$04 Left, top, right and bottom.
W $7819,$02 Handler: #R$6A95.
  $781B,$04 Left, top, right and bottom.
W $781F,$02 Handler: #R$693F.
N $7821 Scene #N$08.
  $7821,$01 Number of hotspots: #N$02.
  $7822,$04 Left, top, right and bottom.
W $7826,$02 Handler: #R$697D.
  $7828,$04 Left, top, right and bottom.
W $782C,$02 Handler: #R$6A00.

t $782E Messaging: Place your bets
@ $782E label=Messaging_CrapsPlaceYourBets
D $782E Shown using #R$6E65.
B $782E,$04 Message box header.
  $7832,$0F "#STR$7832,$00,$0F"
B $7841,$01 Terminator.

t $7842 Messaging: It is very kind of
@ $7842 label=Messaging_ItIsVeryKindOf
D $7842 Shown using #R$6E65.
B $7842,$04 Message box header.
  $7846,$12 "#STR$7846,$00,$12"
B $7858,$01 Newline.
  $7859,$12 "#STR$7859,$00,$12"
B $786B,$01 Newline.
  $786C,$12 "#STR$786C,$00,$12"
B $787E,$01 Newline.
  $787F,$06 "#STR$787F,$00,$06"
B $7885,$01 Terminator.

t $7886 Messaging: I throw the dice
@ $7886 label=Messaging_IThrowTheDice
D $7886 Shown using #R$6E65.
B $7886,$04 Message box header.
  $788A,$10 "#STR$788A,$00,$10"
B $789A,$01 Terminator.

t $789B Messaging: The number is *2
@ $789B label=Messaging_TheNumberIs
D $789B Shown using #R$6E65.
B $789B,$04 Message box header.
  $789F,$10 "#STR$789F,$00,$10"
B $78AF,$01 Terminator.

t $78B0 Messaging: I throw the dice
@ $78B0 label=Messaging_IThrowTheDiceAgain
D $78B0 Shown using #R$6E65.
B $78B0,$04 Message box header.
  $78B4,$10 "#STR$78B4,$00,$10"
B $78C4,$01 Newline.
  $78C5,$11 "#STR$78C5,$00,$11"
B $78D6,$01 Newline.
  $78D7,$0D "#STR$78D7,$00,$0D"
B $78E4,$01 Terminator.

t $78E5 Messaging: Your stake is too
@ $78E5 label=Messaging_YourStakeIsToo
D $78E5 Shown using #R$6E65.
B $78E5,$04 Message box header.
  $78E9,$11 "#STR$78E9,$00,$11"
B $78FA,$01 Newline.
  $78FB,$11 "#STR$78FB,$00,$11"
B $790C,$01 Newline.
  $790D,$0C "#STR$790D,$00,$0C"
B $7919,$01 Terminator.

t $791A Messaging: No more bets
@ $791A label=Messaging_CrapsNoMoreBets
D $791A Shown using #R$6E65.
B $791A,$04 Message box header.
  $791E,$0C "#STR$791E,$00,$0C"
B $792A,$01 Terminator.

t $792B Messaging: Sorry Sir, you
@ $792B label=Messaging_CrapsNoMoney
D $792B Shown using #R$6E65.
B $792B,$04 Message box header.
  $792F,$0E "#STR$792F,$00,$0E"
B $793D,$01 Newline.
  $793E,$0E "#STR$793E,$00,$0E"
B $794C,$01 Terminator.

t $794D Messaging: Winning number: *2
@ $794D label=Messaging_WinningNumber
D $794D Shown using #R$6E65.
B $794D,$04 Message box header.
  $7951,$12 "#STR$7951,$00,$12"
B $7963,$01 Terminator.

t $7964 Messaging: I'm sorry, you
@ $7964 label=Messaging_CrapsStakeNeeded
D $7964 Shown using #R$6E65.
B $7964,$04 Message box header.
  $7968,$0E "#STR$7968,$00,$0E"
B $7976,$01 Newline.
  $7977,$0E "#STR$7977,$00,$0E"
B $7985,$01 Newline.
  $7986,$0D "#STR$7986,$00,$0D"
B $7993,$01 Terminator.

t $7994 Messaging: Win
@ $7994 label=Messaging_CrapsWin
D $7994 Shown using #R$6E65.
B $7994,$04 Message box header.
  $7998,$06 "#STR$7998,$00,$06"
B $799E,$01 Newline.
  $799F,$02 "#STR$799F,$00,$02"
B $79A1,$01 Terminator.

t $79A2 Messaging: You have lost
@ $79A2 label=Messaging_CrapsYouHaveLost
D $79A2 Shown using #R$6E65.
B $79A2,$04 Message box header.
  $79A6,$0D "#STR$79A6,$00,$0D"
B $79B3,$01 Newline.
  $79B4,$0B "#STR$79B4,$00,$0B"
B $79BF,$01 Terminator.

g $79C0 Winning Number Message
@ $79C0 label=Winning_Number_Message
D $79C0 The message box which shows the winning number at roulette. The text
. is put together here, and replaces what is left of the source code.
  $79C0,$04 Message box header.
  $79C4,$08
  $79CC,$08
  $79D4,$08
  $79DC,$08
  $79E4,$08

t $79EC Messaging: Here is your
@ $79EC label=Messaging_HereIsYour
D $79EC Shown using #R$6E65.
B $79EC,$04 Message box header.
  $79F0,$0C "#STR$79F0,$00,$0C"
B $79FC,$01 Newline.
  $79FD,$06 "#STR$79FD,$00,$06"
B $7A03,$01 Terminator.

t $7A04 Messaging: Ok! You recognized me
@ $7A04 label=Messaging_OkYouRecognizedMe
D $7A04 Shown using #R$6E65.
B $7A04,$04 Message box header.
  $7A08,$16 "#STR$7A08,$00,$16"
B $7A1E,$01 Newline.
  $7A1F,$16 "#STR$7A1F,$00,$16"
B $7A35,$01 Newline.
  $7A36,$16 "#STR$7A36,$00,$16"
B $7A4C,$01 Newline.
  $7A4D,$0B "#STR$7A4D,$00,$0B"
B $7A58,$01 Terminator.

t $7A59 Messaging: Get out of here
@ $7A59 label=Messaging_GetOutOfHere
D $7A59 Shown using #R$6E65.
B $7A59,$04 Message box header.
  $7A5D,$10 "#STR$7A5D,$00,$10"
B $7A6D,$01 Newline.
  $7A6E,$07 "#STR$7A6E,$00,$07"
B $7A75,$01 Terminator.

t $7A76 Messaging: I thought I told you
@ $7A76 label=Messaging_IThoughtIToldYou
D $7A76 Shown using #R$6E65.
B $7A76,$04 Message box header.
  $7A7A,$14 "#STR$7A7A,$00,$14"
B $7A8E,$01 Newline.
  $7A8F,$14 "#STR$7A8F,$00,$14"
B $7AA3,$01 Newline.
  $7AA4,$0B "#STR$7AA4,$00,$0B"
B $7AAF,$01 Terminator.

t $7AB0 Messaging: Place your bets
@ $7AB0 label=Messaging_RoulettePlaceYourBets
D $7AB0 Shown using #R$6E65.
B $7AB0,$04 Message box header.
  $7AB4,$0F "#STR$7AB4,$00,$0F"
B $7AC3,$01 Terminator.

t $7AC4 Messaging: I'm sorry, you
@ $7AC4 label=Messaging_RouletteStakeNeeded
D $7AC4 Shown using #R$6E65.
B $7AC4,$04 Message box header.
  $7AC8,$0E "#STR$7AC8,$00,$0E"
B $7AD6,$01 Newline.
  $7AD7,$0E "#STR$7AD7,$00,$0E"
B $7AE5,$01 Newline.
  $7AE6,$0D "#STR$7AE6,$00,$0D"
B $7AF3,$01 Terminator.

t $7AF4 Messaging: No more bets
@ $7AF4 label=Messaging_RouletteNoMoreBets
D $7AF4 Shown using #R$6E65.
B $7AF4,$04 Message box header.
  $7AF8,$0C "#STR$7AF8,$00,$0C"
B $7B04,$01 Terminator.

t $7B05 Messaging: Win
@ $7B05 label=Messaging_RouletteWin
D $7B05 Shown using #R$6E65.
B $7B05,$04 Message box header.
  $7B09,$06 "#STR$7B09,$00,$06"
B $7B0F,$01 Newline.
  $7B10,$02 "#STR$7B10,$00,$02"
B $7B12,$01 Terminator.

t $7B13 Messaging: You have lost
@ $7B13 label=Messaging_RouletteYouHaveLost
D $7B13 Shown using #R$6E65.
B $7B13,$04 Message box header.
  $7B17,$0D "#STR$7B17,$00,$0D"
B $7B24,$01 Newline.
  $7B25,$0B "#STR$7B25,$00,$0B"
B $7B30,$01 Terminator.

t $7B31 Messaging: Sorry Sir, you
@ $7B31 label=Messaging_RouletteNoMoney
D $7B31 Shown using #R$6E65.
B $7B31,$04 Message box header.
  $7B35,$0E "#STR$7B35,$00,$0E"
B $7B43,$01 Newline.
  $7B44,$0E "#STR$7B44,$00,$0E"
B $7B52,$01 Terminator.

t $7B53 Messaging: The number is five
@ $7B53 label=Messaging_TheNumberIsFive
D $7B53 Shown using #R$6E65.
B $7B53,$04 Message box header.
  $7B57,$12 "#STR$7B57,$00,$12"
B $7B69,$01 Terminator.

t $7B6A Messaging: Sorry Sir, you
@ $7B6A label=Messaging_SlotMachineNoMoney
D $7B6A Shown using #R$6E65.
B $7B6A,$04 Message box header.
  $7B6E,$0E "#STR$7B6E,$00,$0E"
B $7B7C,$01 Newline.
  $7B7D,$0E "#STR$7B7D,$00,$0E"
B $7B8B,$01 Terminator.

t $7B8C Messaging: Winning And Losing Bets
@ $7B8C label=Messaging_BetNames
D $7B8C Phrases which are joined together to describe a bet.
  $7B8C,$13 "#STR$7B8C,$00,$13"
B $7B9F,$01 Newline.
  $7BA0,$06 "#STR$7BA0,$00,$06"
B $7BA6,$01 Newline.
  $7BA7,$09 "#STR$7BA7,$00,$09"
B $7BB0,$01 Terminator.
  $7BB1,$0A "#STR$7BB1,$00,$0A"
B $7BBB,$01 Terminator.
  $7BBC,$04 "#STR$7BBC,$00,$04"
B $7BC0,$01 Terminator.
  $7BC1,$04 "#STR$7BC1,$00,$04"
B $7BC5,$01 Terminator.
  $7BC6,$06 "#STR$7BC6,$00,$06"
B $7BCC,$01 Terminator.
  $7BCD,$05 "#STR$7BCD,$00,$05"
B $7BD2,$01 Terminator.
  $7BD3,$05 "#STR$7BD3,$00,$05"
B $7BD8,$01 Terminator.
  $7BD9,$04 "#STR$7BD9,$00,$04"
B $7BDD,$01 Terminator.
  $7BDE,$06 "#STR$7BDE,$00,$06"
B $7BE4,$01 Terminator.
  $7BE5,$06 "#STR$7BE5,$00,$06"
B $7BEB,$01 Terminator.
  $7BEC,$05 "#STR$7BEC,$00,$05"
B $7BF1,$01 Terminator.

t $7BF2 Messaging: You have until 8 o'clock
@ $7BF2 label=Messaging_YouHaveUntilEightOclock
D $7BF2 Message #N$01 is printed using #R$8016.
B $7BF2,$03 Set the print position.
  $7BF5,$18 "#STR$7BF5,$00,$18"
B $7C0D,$01 Newline.
  $7C0E,$18 "#STR$7C0E,$00,$18"
B $7C26,$01 Newline.
  $7C27,$19 "#STR$7C27,$00,$19"
B $7C40,$01 Terminator.

t $7C41 Messaging: You have won, Well done
@ $7C41 label=Messaging_YouHaveWonWellDone
D $7C41 Message #N$02 is printed using #R$8016.
B $7C41,$03 Set the print position.
  $7C44,$18 "#STR$7C44,$00,$18"
B $7C5C,$01 Terminator.

t $7C5D Messaging: You still have some time left
@ $7C5D label=Messaging_YouStillHaveSomeTimeLeft
D $7C5D Message #N$03 is printed using #R$8016.
B $7C5D,$03 Set the print position.
  $7C60,$1E "#STR$7C60,$00,$1E"
B $7C7E,$01 Newline.
  $7C7F,$1C "#STR$7C7F,$00,$1C"
B $7C9B,$01 Terminator.

t $7C9C Messaging: After this attempted robbery
@ $7C9C label=Messaging_AfterThisAttemptedRobbery
D $7C9C Message #N$04 is printed using #R$8016.
B $7C9C,$03 Set the print position.
  $7C9F,$1C "#STR$7C9F,$00,$1C"
B $7CBB,$01 Newline.
  $7CBC,$0F "#STR$7CBC,$00,$0F"
B $7CCB,$01 Terminator.

t $7CCC Messaging: Good luck !
@ $7CCC label=Messaging_GoodLuck
D $7CCC Message #N$05 is printed using #R$8016.
B $7CCC,$03 Set the print position.
  $7CCF,$0B "#STR$7CCF,$00,$0B"
B $7CDA,$01 Terminator.

t $7CDB Messaging: Time has run out, you have lost
@ $7CDB label=Messaging_TimeHasRunOutYouHave
D $7CDB Message #N$06 is printed using #R$8016.
B $7CDB,$03 Set the print position.
  $7CDE,$1F "#STR$7CDE,$00,$1F"
B $7CFD,$01 Terminator.

t $7CFE Messaging: Press any key to start again
@ $7CFE label=Messaging_PressAnyKeyToStartAgain
D $7CFE Message #N$07 is printed using #R$8016.
B $7CFE,$03 Set the print position.
  $7D01,$1D "#STR$7D01,$00,$1D"
B $7D1E,$01 Terminator.

t $7D1F Messaging: You have passed the first test
@ $7D1F label=Messaging_YouHavePassedTheFirstTest
D $7D1F Message #N$08 is printed using #R$8016.
B $7D1F,$03 Set the print position.
  $7D22,$1E "#STR$7D22,$00,$1E"
B $7D40,$01 Newline.
  $7D41,$11 "#STR$7D41,$00,$11"
B $7D52,$01 Newline.
  $7D53,$1B "#STR$7D53,$00,$1B"
B $7D6E,$01 Terminator.

t $7D6F Messaging: You know the rule $30,000 per
@ $7D6F label=Messaging_YouKnowTheRule
D $7D6F Message #N$09 is printed using #R$8016.
B $7D6F,$03 Set the print position.
  $7D72,$1D "#STR$7D72,$00,$1D"
B $7D8F,$01 Newline.
  $7D90,$07 "#STR$7D90,$00,$07"
B $7D97,$01 Terminator.

t $7D98 Messaging: I'm buying
@ $7D98 label=Messaging_ImBuying
D $7D98 Message #N$0A is printed using #R$8016.
B $7D98,$03 Set the print position.
  $7D9B,$0A "#STR$7D9B,$00,$0A"
B $7DA5,$01 Terminator.

t $7DA6 Messaging: You haven't taken the gun
@ $7DA6 label=Messaging_YouHaventTakenTheGun
D $7DA6 Message #N$0B is printed using #R$8016.
B $7DA6,$03 Set the print position.
  $7DA9,$1A "#STR$7DA9,$00,$1A"
B $7DC3,$01 Terminator.

t $7DC4 Messaging: Pull the trigger when you
@ $7DC4 label=Messaging_PullTheTriggerWhenYou
D $7DC4 Message #N$0C is printed using #R$8016.
B $7DC4,$03 Set the print position.
  $7DC7,$19 "#STR$7DC7,$00,$19"
B $7DE0,$01 Newline.
  $7DE1,$05 "#STR$7DE1,$00,$05"
B $7DE6,$01 Terminator.

t $7DE7 Messaging: You have won !
@ $7DE7 label=Messaging_YouHaveWon
D $7DE7 Message #N$0D is printed using #R$8016.
B $7DE7,$03 Set the print position.
  $7DEA,$0E "#STR$7DEA,$00,$0E"
B $7DF8,$01 Terminator.

t $7DF9 Messaging: You haven't taken a bullet
@ $7DF9 label=Messaging_YouHaventTakenABullet
D $7DF9 Message #N$0E is printed using #R$8016.
B $7DF9,$03 Set the print position.
  $7DFC,$1B "#STR$7DFC,$00,$1B"
B $7E17,$01 Terminator.

t $7E18 Messaging: Good bye, Mr Stone
@ $7E18 label=Messaging_GoodByeMrStone
D $7E18 Message #N$0F is printed using #R$8016.
B $7E18,$03 Set the print position.
  $7E1B,$13 "#STR$7E1B,$00,$13"
B $7E2E,$01 Terminator.

t $7E2F Messaging: When a person is unlucky
@ $7E2F label=Messaging_WhenAPersonIsUnlucky
D $7E2F Message #N$10 is printed using #R$8016.
B $7E2F,$03 Set the print position.
  $7E32,$19 "#STR$7E32,$00,$19"
B $7E4B,$01 Newline.
  $7E4C,$1A "#STR$7E4C,$00,$1A"
B $7E66,$01 Newline.
  $7E67,$0A "#STR$7E67,$00,$0A"
B $7E71,$01 Terminator.

t $7E72 Messaging: Enter your code
@ $7E72 label=Messaging_EnterYourCode
D $7E72 Message #N$11 is printed using #R$8016.
  $7E72,$1B "#STR$7E72,$00,$1B"
B $7E8D,$01 Terminator.

t $7E8E Messaging: Stake
@ $7E8E label=Messaging_Stake
D $7E8E Message #N$12 is printed using #R$8016.
B $7E8E,$03 Set the print position.
  $7E91,$0A "#STR$7E91,$00,$0A"
B $7E9B,$01 Terminator.

g $7E9C Drawing Flag
@ $7E9C label=Drawing_Flag
D $7E9C Set to #N$FF while a picture is being drawn, so that another one
. cannot be started.
  $7E9C,$01

g $7E9D Current Window
@ $7E9D label=Current_Window
D $7E9D The number of the current window.
  $7E9D,$01

g $7E9E Tile Address
@ $7E9E label=Tile_Address
D $7E9E The address of the tiles for the picture being drawn.
W $7E9E,$02

g $7EA0 Print Colours
@ $7EA0 label=Print_Colours
D $7EA0 The attribute byte for anything which is printed.
  $7EA0,$01

u $7EA1
  $7EA1,$06

g $7EA7 Block Cell
@ $7EA7 label=Block_Cell
D $7EA7 Used in place of the cells of a picture, to fill a block with one
. colour.
  $7EA7,$01 Colours.
  $7EA8,$01 Tile.

b $7EA9 Graphics: Blank Tile
@ $7EA9 label=Graphics_Blank_Tile
D $7EA9 The tile used to fill a block with one colour.
  $7EA9,$08

b $7EB1 Picture Paper Colours
@ $7EB1 label=Picture_Paper_Colours
D $7EB1 The paper colour for each of the sixteen colour codes used by
. pictures.
  $7EB1,$08
  $7EB9,$08

b $7EC1 Picture Ink Colours
@ $7EC1 label=Picture_Ink_Colours
D $7EC1 The ink colour for each of the sixteen colour codes used by pictures.
  $7EC1,$08
  $7EC9,$08

u $7ED1
  $7ED1,$08

g $7ED9 Clear Window Colour
@ $7ED9 label=Clear_Window_Colour
D $7ED9 The attribute byte which windows are cleared to.
  $7ED9,$01

b $7EDA Graphics: Pointer
@ $7EDA label=Graphics_Pointer
D $7EDA The picture of the pointer.
  $7EDA,$01 Colours.
  $7EDB,$08 Pixels.

g $7EE3 Pointer Background
@ $7EE3 label=Pointer_Background
D $7EE3 The cell behind the pointer, which is put back when the pointer moves.
  $7EE3,$01 Colours.
  $7EE4,$08 Pixels.

u $7EEC
  $7EEC,$0B,$08

c $7EF7 Divide Numbers
@ $7EF7 label=Divide_Numbers
D $7EF7 Divides #REGhl by #REGde, leaving the quotient in #REGde and the
. remainder in #REGhl.
R $7EF7 DE Number to divide by
R $7EF7 HL Number to divide
R $7EF7 O:DE Quotient
R $7EF7 O:HL Remainder
E $7EF7 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$73DB }
. { #INHERITANCE2,$6D09 }
. LIST#
  $7EF7,$02 Stash #REGaf and #REGbc on the stack.
  $7EF9,$02 Copy the number which is being divided to #REGa and #REGc.
  $7EFB,$03 Clear the remainder.
  $7EFE,$02 Set a counter in #REGb for #N$10 bits.
N $7F00 Move one bit at a time into the remainder, and see whether the divisor
. fits.
@ $7F00 label=Divide_Numbers_Loop
  $7F00,$03 Rotate the next bit out of the number, and the last bit of the
. result into it.
  $7F03,$02 Rotate the bit into the remainder.
  $7F05,$02 Subtract the divisor from the remainder.
  $7F07,$02 Jump to #R$7F0A if it fits.
  $7F09,$01 Add the divisor back.
N $7F0A Keep this bit of the result, and move on to the next.
@ $7F0A label=Divide_Numbers_Next_Bit
  $7F0A,$01 Flip the carry flag, so that it holds the next bit of the result.
  $7F0B,$02 Decrease the counter and loop back to #R$7F00 until it is zero.
  $7F0D,$03 Rotate the last bit into the result.
  $7F10,$02 Copy the result to #REGde.
  $7F12,$02 Restore #REGbc and #REGaf from the stack.
  $7F14,$01 Return.

c $7F15 Multiply Numbers
@ $7F15 label=Multiply_Numbers
D $7F15 Multiplies #REGd by #REGe, leaving the product in #REGde.
R $7F15 D First number
R $7F15 E Second number
R $7F15 O:DE Product
E $7F15 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$73F9 }
. { #INHERITANCE2,$6D27 }
. LIST#
  $7F15,$02 Stash #REGbc and #REGhl on the stack.
  $7F17,$04 Move the first number to #REGh, and clear #REGd and #REGl.
  $7F1B,$02 Set a counter in #REGb for #N$08 bits.
N $7F1D The bits of the first number move out of the top of #REGhl as the
. result moves in at the bottom.
@ $7F1D label=Multiply_Numbers_Loop
  $7F1D,$01 Double the result, and fetch the next bit of the first number.
  $7F1E,$02 Jump to #R$7F21 if the bit is clear.
  $7F20,$01 Add the second number to the result.
N $7F21 Move on to the next bit.
@ $7F21 label=Multiply_Numbers_Next_Bit
  $7F21,$02 Decrease the counter and loop back to #R$7F1D until it is zero.
  $7F23,$01 Move the result to #REGde.
  $7F24,$02 Restore #REGhl and #REGbc from the stack.
  $7F26,$01 Return.

c $7F27 Test Bit
@ $7F27 label=Test_Bit
D $7F27 Tests bit number #REGa of the bitmap at #REGhl. The carry flag holds the
. result.
R $7F27 A Bit number
R $7F27 HL Address of the flags
R $7F27 O:F Carry flag holds the state of the bit
E $7F27 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$740B }
. { #INHERITANCE2,$6D39 }
. LIST#
  $7F27,$02 Stash #REGbc and #REGhl on the stack.
  $7F29,$03 Call #R$7F2F.
  $7F2C,$02 Restore #REGhl and #REGbc from the stack.
  $7F2E,$01 Return.

c $7F2F Find Bit
@ $7F2F label=Find_Bit
D $7F2F Finds one bit in an array of flags. The byte is returned rotated, so
. that the bit which was asked for is in the carry flag.
R $7F2F A Bit number
R $7F2F HL Address of the flags
R $7F2F O:C The byte, rotated right until the bit reached the carry flag
R $7F2F O:F Carry flag holds the state of the bit
R $7F2F O:HL Address of the byte which holds the bit
E $7F2F View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7413 }
. { #INHERITANCE2,$6D41 }
. LIST#
  $7F2F,$09 Divide the bit number by eight to find which byte it is in.
  $7F38,$01 Point #REGhl at the byte.
  $7F39,$01 Fetch the byte.
  $7F3A,$02,b$01 Keep only bits 0-2, which give the position within the byte.
  $7F3C,$02 Set a counter in #REGb to one more than this.
N $7F3E Rotate the bit into the carry flag.
@ $7F3E label=Find_Bit_Loop
  $7F3E,$02 Rotate the byte right by one bit.
  $7F40,$02 Decrease the counter and loop back to #R$7F3E until it is zero.
  $7F42,$01 Return.

c $7F43 Set Bit
@ $7F43 label=Set_Bit
D $7F43 Sets bit number #REGa of the bitmap at #REGhl.
R $7F43 A Bit number
R $7F43 HL Address of the flags
E $7F43 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7427 }
. { #INHERITANCE2,$6D55 }
. LIST#
  $7F43,$02 Stash #REGbc and #REGhl on the stack.
  $7F45,$03 Call #R$7F2F.
  $7F48,$02 Set the bit, which is now at the top of the byte.
N $7F4A Rotate the byte back to how it was.
@ $7F4A label=Set_Bit_Store
  $7F4A,$01 Use the position of the bit as a counter.
N $7F4B Other routines which have changed a bit also use this loop.
@ $7F4B label=Set_Bit_Loop
  $7F4B,$02 Rotate the byte left by one bit.
  $7F4D,$02 Decrease the counter and loop back to #R$7F4B until it is zero.
  $7F4F,$01 Store the byte.
  $7F50,$02 Restore #REGhl and #REGbc from the stack.
  $7F52,$01 Return.

c $7F53 Reset Bit
@ $7F53 label=Reset_Bit
D $7F53 Resets bit number #REGa of the bitmap at #REGhl.
R $7F53 A Bit number
R $7F53 HL Address of the flags
E $7F53 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7437 }
. { #INHERITANCE2,$6D65 }
. LIST#
  $7F53,$02 Stash #REGbc and #REGhl on the stack.
  $7F55,$03 Call #R$7F2F.
N $7F58 This is also how a bit which was set gets flipped.
@ $7F58 label=Reset_Bit_Clear
  $7F58,$02 Reset the bit, which is now at the top of the byte.
  $7F5A,$02 Jump to #R$7F4A.

c $7F5C Toggle Bit
@ $7F5C label=Toggle_Bit
D $7F5C Toggles bit number #REGa of the bitmap at #REGhl.
R $7F5C A Bit number
R $7F5C HL Address of the flags
E $7F5C View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7440 }
. { #INHERITANCE2,$6D6E }
. LIST#
  $7F5C,$02 Stash #REGbc and #REGhl on the stack.
  $7F5E,$03 Call #R$7F2F.
  $7F61,$02 Jump to #R$7F58 if the bit is set.
  $7F63,$02 Set the bit, which is now at the top of the byte.
  $7F65,$02 Jump to #R$7F4A.

c $7F67 Long Delay
@ $7F67 label=Long_Delay
D $7F67 Runs the delay at #R$7F77 #REGhl times.
R $7F67 HL Length of the delay
  $7F67,$01 Stash #REGaf on the stack.
N $7F68 Count down to zero.
@ $7F68 label=Long_Delay_Loop
  $7F68,$08 Call #R$7F77 with a length of #N($0200), keeping the value of
. #REGhl.
  $7F70,$01 Decrease the length of the delay by one.
  $7F71,$04 Loop back to #R$7F68 until it is zero.
  $7F75,$01 Restore #REGaf from the stack.
  $7F76,$01 Return.

c $7F77 Short Delay
@ $7F77 label=Short_Delay
D $7F77 Pauses for a length of time set by #REGhl.
R $7F77 HL Length of the delay
E $7F77 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$744B }
. { #INHERITANCE2,$6D79 }
. LIST#
  $7F77,$01 Stash #REGaf on the stack.
N $7F78 Count down to zero.
@ $7F78 label=Short_Delay_Loop
  $7F78,$08 Waste some time, without changing anything.
  $7F80,$01 Decrease the length of the delay by one.
  $7F81,$04 Loop back to #R$7F78 until it is zero.
  $7F85,$01 Restore #REGaf from the stack.
  $7F86,$01 Return.

c $7F87 Print String
@ $7F87 label=Print_String
D $7F87 Prints the zero-terminated string at #REGhl.
R $7F87 HL Address of the string
E $7F87 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$745B }
. { #INHERITANCE2,$6D89 }
. LIST#
  $7F87,$02 Fetch the next character, and move the string pointer on.
  $7F89,$02 Return if this is the terminator.
  $7F8B,$04 Jump to #R$7F97 unless this is a carriage return.
  $7F8F,$06 Move the print position back to the left-hand edge of the window.
  $7F95,$02 Jump to #R$7F87.
N $7F97 This is not a carriage return, so see whether it is a line feed.
@ $7F97 label=Print_String_Check_Next_Row
  $7F97,$04 Jump to #R$7FA4 unless this is a line feed.
  $7F9B,$07 Move the print position down by one row.
  $7FA2,$02 Jump to #R$7F87.
N $7FA4 This is not a control code, so print it.
@ $7FA4 label=Print_String_Character
  $7FA4,$03 Call #R$8093.
  $7FA7,$02 Jump to #R$7F87.

c $7FA9 Print Newline
@ $7FA9 label=Print_Newline
D $7FA9 Moves the print position to the left edge of the window, one row down.
E $7FA9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$747D }
. { #INHERITANCE2,$6DAB }
. LIST#
  $7FA9,$01 Stash #REGhl on the stack.
  $7FAA,$03 Fetch the left-hand edge of the window.
  $7FAD,$04 Use it as the column of the print position.
  $7FB1,$02 Move the print position down by one row.
  $7FB3,$01 Restore #REGhl from the stack.
  $7FB4,$01 Return.

c $7FB5 Clear Window
@ $7FB5 label=Clear_Window
D $7FB5 Clears the colours of window number #REGa.
R $7FB5 A Window number
E $7FB5 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7489 }
. { #INHERITANCE2,$6DB7 }
. LIST#
  $7FB5,$03 Call #R$7FED.
  $7FB8,$04 Fetch the position of the top left corner.
  $7FBC,$04 Subtract the top row from the bottom one, to find the height of
. the window. Keep this in #REGc.
  $7FC0,$03 Subtract the left-hand column from the right-hand one, to find the
. width of the window. Keep this in #REGb.
  $7FC3,$02 The windows start two columns in from the edge of the screen.
  $7FC5,$03 Call #R$8298.
  $7FC8,$03 Point #REGhl at the attribute address (using the stack).
  $7FCB,$03 Fetch the colour to clear the window to.
N $7FCE Only the attributes are cleared, so anything in the window is hidden
. by printing the ink and the paper in the same colour.
@ $7FCE label=Clear_Window_Row_Loop
  $7FCE,$01 Keep the width of the window in #REGe.
  $7FCF,$01 Stash the attribute address on the stack.
N $7FD0 Clear one row of cells.
@ $7FD0 label=Clear_Window_Column_Loop
  $7FD0,$02 Clear this cell, and move to the next one.
  $7FD2,$02 Decrease the width counter and loop back to #R$7FD0 until it is
. zero.
  $7FD4,$01 Reset the width counter.
  $7FD5,$01 Restore the attribute address from the stack.
  $7FD6,$04 Move down by one row.
  $7FDA,$03 Decrease the height counter and loop back to #R$7FCE until it is
. zero.
  $7FDD,$01 Return.

c $7FDE Define Window
@ $7FDE label=Define_Window
D $7FDE Writes new edges for window number #REGa. No code has been found which
. calls this.
R $7FDE A Window number
R $7FDE DE Bottom edge in E and right edge in D
R $7FDE HL Top edge in L and left edge in H
E $7FDE View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74B0 }
. { #INHERITANCE2,$6DDE }
. LIST#
  $7FDE,$02 Stash both of the corners on the stack.
  $7FE0,$03 Call #R$7FED.
  $7FE3,$01 Restore the first corner from the stack.
  $7FE4,$04 Store the first corner.
  $7FE8,$01 Restore the second corner from the stack.
  $7FE9,$03 Store the second corner.
  $7FEC,$01 Return.

c $7FED Find Window
@ $7FED label=Find_Window
D $7FED Points #REGhl at the edges of window number #REGa.
R $7FED A Window number
R $7FED O:HL Address of the entry for the window
E $7FED View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74BF }
. { #INHERITANCE2,$6DED }
. LIST#
  $7FED,$02 Set a counter in #REGb to one more than the window number.
  $7FEF,$03 Point #REGhl one entry before the start of the table.
  $7FF2,$03 Each entry is four bytes long.
N $7FF5 Step through the table until the counter runs out.
@ $7FF5 label=Find_Window_Loop
  $7FF5,$01 Move to the next entry.
  $7FF6,$02 Decrease the counter and loop back to #R$7FF5 until it is zero.
  $7FF8,$01 Return.

c $7FF9 Select Window
@ $7FF9 label=Select_Window
D $7FF9 Makes window number #REGa the current window.
R $7FF9 A Window number
R $7FF9 O:A Number of the window which was selected before
E $7FF9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74CB }
. { #INHERITANCE2,$6DF9 }
. LIST#
  $7FF9,$01 Stash the window number on the stack.
  $7FFA,$03 Point #REGhl at #R$5C75.
  $7FFD,$01 Set the zero flag if this is the first window.
N $7FFE Step through the table until the window number runs out.
@ $7FFE label=Select_Window_Loop
  $7FFE,$02 Jump to #R$8007 if this is the right entry.
  $8000,$04 Move to the next entry.
  $8004,$01 Take one from the window number.
  $8005,$02 Jump to #R$7FFE.
N $8007 Make this the current window.
@ $8007 label=Select_Window_Copy
  $8007,$08 Copy the edges of the window to *#R$5C20.
  $800F,$01 Restore the window number from the stack.
  $8010,$05 Swap the new window number with the previous one at *#R$7E9D,
. which is returned in #REGa.
  $8015,$01 Return.

c $8016 Print Message
@ $8016 label=Print_Message
D $8016 Prints message number #REGa, counting from one.
R $8016 A Message number
E $8016 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74E8 }
. { #INHERITANCE2,$6E16 }
. LIST#
  $8016,$03 Point #REGhl at the first message, at #R$7BF2.
  $8019,$03 Jump to #R$8025 if this is the one which is wanted.
  $801C,$01 Set a counter in #REGb to the number of messages to skip.
  $801D,$02 Every message ends with this byte.
N $801F Find the end of this message.
@ $801F label=Print_Message_Loop
  $801F,$02 Compare the next byte with the terminator, and move on.
  $8021,$02 Jump back to #R$801F if it does not match.
  $8023,$02 Decrease the counter and loop back to #R$801F until it is zero.

c $8025 Print Message Characters
@ $8025 label=Print_Message_Characters
D $8025 Prints the characters of a message, and acts on its control codes,
. until the terminator is reached.
R $8025 HL Address of the message
E $8025 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$74F7 }
. { #INHERITANCE2,$6E25 }
. LIST#
  $8025,$02 Fetch the next character, and move the message pointer on.
  $8027,$03 Return if this is the terminator.
  $802A,$04 Jump to #R$8046 if this is a newline.
  $802E,$04 Jump to #R$804B if this sets the colour.
  $8032,$04 Jump to #R$8082 if this sets the print position.
  $8036,$04 Jump to #R$803E if this is any other control code.
  $803A,$04 Jump to #R$8041 if this is a character which can be printed.
N $803E Ignore this control code, along with the byte after it.
@ $803E label=Print_Message_Characters_Skip_Code
  $803E,$01 Skip the byte after the control code.
  $803F,$02 Jump to #R$8025.
N $8041 This is an ordinary character.
@ $8041 label=Print_Message_Characters_Print
  $8041,$03 Call #R$8093.
  $8044,$02 Jump to #R$8025.
N $8046 Start a new line.
@ $8046 label=Print_Message_Characters_Newline
  $8046,$03 Call #R$7FA9.
  $8049,$02 Jump to #R$8025.
N $804B Set the colour. Values from #N$40 to #N$47 set the ink, and values
. from #N$50 to #N$57 set the paper.
@ $804B label=Print_Message_Characters_Colour
  $804B,$01 Fetch the colour.
  $804C,$04 Jump to #R$805C if it is less than #N$40.
  $8050,$04 Jump to #R$805F if it is an ink colour.
  $8054,$04 Jump to #R$805C if it is less than #N$50.
  $8058,$04 Jump to #R$805F if it is a paper colour.
N $805C This is neither an ink nor a paper colour.
@ $805C label=Print_Message_Characters_Skip_Colour
  $805C,$01 Ignore the colour.
  $805D,$02 Jump to #R$8025.
N $805F Change the ink or the paper, and leave the other as it is.
@ $805F label=Print_Message_Characters_Set_Colour
  $805F,$02,b$01 Keep only bits 0-2.
  $8061,$03 Modify the instruction at #R$8079 to use this colour number.
  $8064,$03 Fetch the current colours from *#R$7EA0.
  $8067,$04 Jump to #R$8073 if this is a paper colour.
  $806B,$04 Point #REGix at the ink colours at #R$7EC1.
  $806F,$02,b$01 Keep only the paper bits.
  $8071,$02 Jump to #R$8079.
N $8073 This is a paper colour, so it is the ink which has to be kept.
@ $8073 label=Print_Message_Characters_Set_Paper
  $8073,$04 Point #REGix at the paper colours at #R$7EB1.
  $8077,$02,b$01 Keep only the ink bits.
N $8079 The offset in this instruction is the colour number from earlier.
@ $8079 label=Print_Message_Characters_Store_Colour
  $8079,$03 Add the new colour.
  $807C,$03 Write the new colours to *#R$7EA0.
  $807F,$01 Move the message pointer on.
  $8080,$02 Jump to #R$8025.
N $8082 Set the print position. The row and column have #N$40 and #N$41 added.
@ $8082 label=Print_Message_Characters_Position
  $8082,$04 Fetch the row and column, and move the message pointer on.
  $8086,$07 Subtract #N$4041 from them, using #REGhl.
  $808D,$03 Write the new print position to *#R$5C1A.
  $8090,$01 Restore the message pointer.
  $8091,$02 Jump to #R$8025.

c $8093 Print Character
@ $8093 label=Print_Character
D $8093 Prints the character in #REGa and moves the print position on.
R $8093 A Character to print
E $8093 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7565 }
. { #INHERITANCE2,$6E93 }
. LIST#
  $8093,$01 Stash the string pointer on the stack.
  $8094,$07 Move the print position on by one column.
  $809B,$01 The windows start two columns in from the edge of the screen.
  $809C,$04 Call #R$8298, with the position in #REGde.
  $80A0,$0A Point #REGhl at the character in the font at #R$8690. Each one is
. eight bytes long.
  $80AA,$02 Set a counter in #REGb for #N$08 pixel rows.
N $80AC Draw the character.
@ $80AC label=Print_Character_Loop
  $80AC,$02 Copy one row of the character to the screen buffer.
  $80AE,$02 Move to the next row of both.
  $80B0,$02 Decrease the counter and loop back to #R$80AC until it is zero.
  $80B2,$06 Set the colours of the cell.
  $80B8,$01 Restore the string pointer from the stack.
  $80B9,$01 Return.

c $80BA Read Movement Keys
@ $80BA label=Read_Movement_Keys
D $80BA Reads the cursor keys (5, 6, 7 and 8) into #REGde, and limits the
. pointer to the current window.
R $80BA O:D Number of columns to move, which is negative for left
R $80BA O:E Number of rows to move, which is negative for up
E $80BA View the equivalent code in;
. #LIST
. { #INHERITANCE1,$758C }
. { #INHERITANCE2,$6EBA }
. LIST#
  $80BA,$03 Start with no movement.
N $80BD Read the cursor keys, which are 5 for left, 8 for right, 7 for up and
. 6 for down.
  $80BD,$04 Read from the keyboard.
  $80C1,$04 Jump to #R$80C8 unless 5 is being pressed.
  $80C5,$01 Move left by one column.
  $80C6,$02 Jump to #R$80D1.
N $80C8 5 is not being pressed, so check for moving right.
@ $80C8 label=Read_Movement_Keys_Check_Right
  $80C8,$04 Read from the keyboard.
  $80CC,$04 Jump to #R$80D1 unless 8 is being pressed.
  $80D0,$01 Move right by one column.
N $80D1 Check for moving up.
@ $80D1 label=Read_Movement_Keys_Check_Up
  $80D1,$04 Read from the keyboard.
  $80D5,$04 Jump to #R$80DC unless 7 is being pressed.
  $80D9,$01 Move up by one row.
  $80DA,$02 Jump to #R$80E5.
N $80DC 7 is not being pressed, so check for moving down.
@ $80DC label=Read_Movement_Keys_Check_Down
  $80DC,$04 Read from the keyboard.
  $80E0,$04 Jump to #R$80E5 unless 6 is being pressed.
  $80E4,$01 Move down by one row.
N $80E5 Do not let the pointer leave the window.
@ $80E5 label=Read_Movement_Keys_Check_Window
  $80E5,$07 Fetch the edges of the window.
  $80EC,$04 Find the new row of the pointer.
  $80F0,$04 Jump to #R$80F7 if it is above the top of the window.
  $80F4,$03 Jump to #R$80F9 if it is still inside the window.
N $80F7 The pointer cannot go over the top or the bottom of the window.
@ $80F7 label=Read_Movement_Keys_Stop_Row
  $80F7,$02 Do not move up or down.
N $80F9 Going over either side of the window is how the player moves to
. another scene.
@ $80F9 label=Read_Movement_Keys_Check_Column
  $80F9,$04 Find the new column of the pointer.
  $80FD,$04 Jump to #R$8105 if it is not past the left-hand edge of the
. window.
  $8101,$02 Show that the pointer has gone over the left-hand edge.
  $8103,$02 Jump to #R$8109.
N $8105 The left-hand edge is clear, so check the right-hand one.
@ $8105 label=Read_Movement_Keys_Check_Right_Edge
  $8105,$02 Return if it is still inside the window.
  $8107,$02 Show that the pointer has gone over the right-hand edge.
N $8109 The pointer has gone over one side, so leave it where it is.
@ $8109 label=Read_Movement_Keys_Store_Edge
  $8109,$03 Store the edge at *#R$5C1E.
  $810C,$02 Do not move left or right.
  $810E,$01 Return.

c $810F Read Select Key
@ $810F label=Read_Select_Key
D $810F Reads the "0" key.
R $810F O:A Not zero if the key has just been pressed
E $810F View the equivalent code in;
. #LIST
. { #INHERITANCE1,$75E1 }
. { #INHERITANCE2,$6F0F }
. LIST#
  $810F,$04 Read from the keyboard.
  $8113,$02 Test the key for 0.
  $8115,$02 Set #REGa to zero, without changing the flags.
  $8117,$02 Jump to #R$811D if 0 is being pressed.
  $8119,$03 Write #N$00 to *#R$812A, to show that the key has been released.
  $811C,$01 Return.
N $811D Holding the key down only counts once.
@ $811D label=Read_Select_Key_Pressed
  $811D,$03 Fetch the state from the last time.
  $8120,$02,b$01 Flip it, so that the result is zero if the key was already
. being pressed.
  $8122,$01 Stash the result on the stack.
  $8123,$05 Write #N$FF to *#R$812A, to show that the key is being pressed.
  $8128,$01 Restore the result from the stack.
  $8129,$01 Return.

g $812A Select Key State
@ $812A label=Select_Key_State
D $812A Set to #N$FF while the select key is being pressed, and #N$00 when it
. has been let go.
  $812A,$01,$08

c $812B Move Pointer
@ $812B label=Move_Pointer
D $812B Moves the pointer by the column and row offsets in #REGde.
R $812B D Number of columns to move
R $812B E Number of rows to move
E $812B View the equivalent code in;
. #LIST
. { #INHERITANCE1,$75FD }
. { #INHERITANCE2,$6F23 }
. LIST#
  $812B,$03 Return if there is no movement.
  $812E,$01 Stash the movement on the stack.
  $812F,$03 Call #R$8141.
  $8132,$01 Restore the movement from the stack.
  $8133,$03 Fetch the position of the pointer.
  $8136,$03 Add the movement to the column.
  $8139,$03 Add the movement to the row.
  $813C,$03 Store the new position.
  $813F,$02 Jump to #R$814C.

c $8141 Remove Pointer
@ $8141 label=Remove_Pointer
D $8141 Swaps the pointer for the background which was behind it.
E $8141 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7613 }
. { #INHERITANCE2,$6F39 }
. LIST#
  $8141,$05 Fetch the position of the pointer, with the row in #REGd and the
. column in #REGe.
  $8146,$04 Point #REGix at whatever was saved from behind the pointer.
  $814A,$02 Jump to #R$8155.

c $814C Draw Pointer
@ $814C label=Draw_Pointer
D $814C Draws the pointer, keeping a copy of the background behind it.
E $814C View the equivalent code in;
. #LIST
. { #INHERITANCE1,$761E }
. { #INHERITANCE2,$6F44 }
. LIST#
  $814C,$05 Fetch the position of the pointer, with the row in #REGd and the
. column in #REGe.
  $8151,$04 Point #REGix at the picture of the pointer.
N $8155 Draw one cell, saving whatever it replaces. When the pointer is being
. removed, what is saved is not used.
@ $8155 label=Draw_Pointer_Calculate_Screen_Address
  $8155,$02 The windows start two columns in from the edge of the screen.
  $8157,$03 Call #R$8298.
  $815A,$06 Save the colours which are on the screen.
  $8160,$06 Set the new colours.
  $8166,$02 Move on to the pixels.
  $8168,$01 Stash #REGbc on the stack.
  $8169,$02 Set a counter in #REGb for #N$08 pixel rows.
N $816B Draw the pointer, saving what is underneath so that it can be put back.
@ $816B label=Draw_Pointer_Loop
  $816B,$04 Save one row from the screen buffer.
  $816F,$04 Draw the new row.
  $8173,$03 Move to the next row of both.
  $8176,$02 Decrease the counter and loop back to #R$816B until it is zero.
  $8178,$01 Restore #REGbc from the stack.
  $8179,$01 Return.

g $817A Pointer Movement State
@ $817A label=Pointer_Movement_State
D $817A Flipped each time that the inputs are handled, so that the pointer
. only moves every other time.
  $817A,$01,$08

c $817B Handle Inputs
@ $817B label=Handle_Inputs
D $817B Runs the timed tasks, then reads the keys and moves the pointer.
R $817B O:F Zero flag set if nothing has been chosen
E $817B View the equivalent code in;
. #LIST
. { #INHERITANCE1,$764D }
. { #INHERITANCE2,$6F72 }
. LIST#
  $817B,$03 Call #R$8474.
  $817E,$08 Wait for a moment, keeping the value of #REGhl.
  $8186,$04 Clear the edge which the pointer went over.
  $818A,$03 Call #R$80BA.
N $818D The pointer only moves on every other call.
  $818D,$03 Fetch the toggle from #R$817A.
  $8190,$02,b$01 Flip it.
  $8192,$03 Store it again.
  $8195,$03 Call #R$812B if it is now set.
  $8198,$06 Jump to #R$81A8 if the pointer has gone over the edge of the
. window.
  $819E,$03 Call #R$810F.
  $81A1,$03 Jump to #R$81A8 if 0 was pressed.
  $81A4,$03 Write #N$00 to *#R$5C2E, to show that nothing has been chosen.
  $81A7,$01 Return.
N $81A8 The player has chosen something, or has gone over the edge of the
. window.
@ $81A8 label=Handle_Inputs_Chosen
  $81A8,$05 Write #N$FF to *#R$5C2E, to show that something has been chosen.
  $81AD,$01 Return.

c $81AE Draw Scene
@ $81AE label=Draw_Scene
D $81AE Draws scene number #REGa from the table at #R$8E98.
R $81AE A Scene number
E $81AE View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7680 }
. { #INHERITANCE2,$6FA6 }
. LIST#
  $81AE,$01 Add one to the scene number, so that it can be used as a counter.
  $81AF,$03 Point #REGhl at #R$8E98.
  $81B2,$02 Clear the high byte of #REGde.
N $81B4 Find the entry for this scene.
@ $81B4 label=Draw_Scene_Find_Loop
  $81B4,$01 Fetch the number of pictures in this entry.
  $81B5,$03 Jump to #R$81C0 if this is the right entry.
  $81B8,$06 Each picture has four bytes, so skip four times as many.
  $81BE,$02 Jump to #R$81B4.
N $81C0 The entry for this scene has been found, so draw its pictures.
@ $81C0 label=Draw_Scene_Found
  $81C0,$05 Call #R$8141, keeping the address of the entry.
  $81C5,$01 Set a counter in #REGb for the number of pictures.
N $81C6 Draw each picture in the scene.
@ $81C6 label=Draw_Scene_Component_Loop
  $81C6,$01 Stash the counter on the stack.
  $81C7,$04 Fetch the position of the picture.
  $81CB,$04 Store it as the drawing position.
  $81CF,$04 Fetch the two bytes of the offset.
  $81D3,$04 Jump to #R$81FD if this is a real picture.
N $81D7 If the last byte is less than #N($10), this is a block of one colour,
. and the byte before it holds its size.
  $81D7,$03 Use the last byte as the colours of the block.
  $81DA,$01 Keep a copy of the size.
  $81DB,$07 Bits 3-7 hold the height.
  $81E2,$01 Fetch the size again.
  $81E3,$02,b$01 Keep only bits 0-2.
  $81E5,$04 Add one and double it, to find the width.
  $81E9,$01 Stash the scene pointer on the stack.
  $81EA,$06 Change the instructions at #R$823C so that the same cell is used
. every time.
  $81F0,$06 Point the routine at the blank tile at #R$7EA9.
  $81F6,$02 The colours come just before the tile.
  $81F8,$03 Call #R$822F.
  $81FB,$02 Jump to #R$8208.
N $81FD This is an ordinary picture, with its size stored at the start.
@ $81FD label=Draw_Scene_Picture
  $81FD,$01 Put the offset together.
  $81FE,$01 Stash the scene pointer on the stack.
  $81FF,$06 Add the base address for pictures.
  $8205,$03 Call #R$820F.
N $8208 Move on to the next picture.
@ $8208 label=Draw_Scene_Next_Component
  $8208,$02 Restore the scene pointer and the counter from the stack.
  $820A,$02 Decrease the counter and loop back to #R$81C6 until it is zero.
  $820C,$03 Jump to #R$814C.

c $820F Draw Picture
@ $820F label=Draw_Picture
D $820F Draws the picture at #REGhl. Each picture has its width, its height,
. two bytes for each cell and then its tiles. The first byte of a cell holds its
. ink code in bits 4-7 and its paper code in bits 0-3, which are positions in
. the tables at #R$7EC1 and #R$7EB1. The second byte is its tile number.
R $820F HL Address of the picture
E $820F View the equivalent code in;
. #LIST
. { #INHERITANCE1,$76E1 }
. { #INHERITANCE2,$7007 }
. LIST#
N $820F Only one picture can be drawn at a time, as the timed tasks also draw
. pictures.
  $820F,$05 Return if a picture is already being drawn.
  $8214,$04 Write #N$FF to *#R$7E9C, to show that one is being drawn now.
  $8218,$02 Fetch the width of the picture.
  $821A,$03 Fetch the height of the picture.
  $821D,$01 Move on to the cells.
  $821E,$05 Each cell has two bytes, so multiply the width by twice the
. height.
  $8223,$01 Stash the address of the cells on the stack.
  $8224,$04 The tiles come straight after the cells. Store their address at
. *#R$7E9E.
  $8228,$06 Set the instructions at #R$823C to move on by one cell each time.
  $822E,$01 Restore the address of the cells from the stack.

c $822F Draw Picture Rows
@ $822F label=Draw_Picture_Rows
D $822F Draws each row of cells in a picture.
R $822F B Width
R $822F C Height
R $822F HL Address of the cells
E $822F View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7701 }
. { #INHERITANCE2,$7027 }
. LIST#
  $822F,$04 Fetch the position from *#R$5C73.
  $8233,$02 Add two columns for the left margin.
  $8235,$03 Call #R$8298.
  $8238,$01 Stash the width and the row counter on the stack.
N $8239 Draw one row of cells.
@ $8239 label=Draw_Picture_Rows_Cell_Loop
  $8239,$03 Call #R$8252.
  $823C,$02 Move the cell pointer on by two bytes.
  $823E,$02 Decrease the width counter and loop back to #R$8239 until it is
. zero.
  $8240,$01 Restore the width and the row counter from the stack.
  $8241,$03 Decrease the row counter and jump to #R$824D if it is zero.
  $8244,$07 Move the position down by one row.
  $824B,$02 Jump to #R$822F.
N $824D The whole picture has been drawn.
@ $824D label=Draw_Picture_Rows_Finish
  $824D,$04 Write #N$00 to *#R$7E9C.
  $8251,$01 Return.

c $8252 Draw Picture Cell
@ $8252 label=Draw_Picture_Cell
D $8252 Draws one character cell of a picture, with its colours.
R $8252 DE Address in the screen buffer
R $8252 HL Address of the cell
R $8252 IY Address in the attribute buffer
R $8252 O:DE Address of the next cell in the screen buffer
R $8252 O:IY Address of the next cell in the attribute buffer
E $8252 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7724 }
. { #INHERITANCE2,$704A }
. LIST#
  $8252,$03 Stash the registers on the stack.
  $8255,$01 Clear #REGa, ready to take each half of the byte.
  $8256,$05 Fetch the ink code, and change the instruction at #R$827C to look
. it up.
  $825B,$05 Fetch the paper code, and change the instruction at #R$8286 to
. look it up.
  $8260,$02 Put the byte back as it was.
  $8262,$01 Move on to the tile number.
  $8263,$03 Fetch the tile number.
  $8266,$03 Each tile is eight bytes long.
  $8269,$05 Add the address of the tiles.
  $826E,$02 Restore the screen address from the stack, and keep a copy there.
  $8270,$02 Set a counter in #REGb for #N$08 pixel rows.
N $8272 Draw the tile.
@ $8272 label=Draw_Picture_Cell_Loop
  $8272,$02 Copy one row of the tile to the screen buffer.
  $8274,$02 Move to the next row of both.
  $8276,$02 Decrease the counter and loop back to #R$8272 until it is zero.
N $8278 The cell is only bright if both of its colours are. The bright bit is
. flipped in each colour, then flipped back after they have been combined.
  $8278,$07 Fetch the ink colour from #R$7EC1.
  $827F,$02,b$01 Flip the bright bit.
  $8281,$01 Keep the ink colour in #REGc.
  $8282,$07 Fetch the paper colour from #R$7EB1.
  $8289,$02,b$01 Flip the bright bit.
  $828B,$01 Combine the two colours.
  $828C,$02,b$01 Flip the bright bit back.
  $828E,$03 Write the colours to the attribute buffer.
  $8291,$02 Move to the next cell in the attribute buffer.
  $8293,$02 Restore the screen address from the stack, and move to the next
. cell.
  $8295,$02 Restore #REGhl and #REGbc from the stack.
  $8297,$01 Return.

c $8298 Calculate Screen Address
@ $8298 label=Calculate_Screen_Address
D $8298 Converts the row in #REGd and the column in #REGe into a screen buffer
. address in #REGde and an attribute buffer address in #REGiy.
R $8298 D Row
R $8298 E Column
R $8298 O:DE Address in the screen buffer
R $8298 O:IY Address in the attribute buffer
E $8298 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$776A }
. { #INHERITANCE2,$708A }
. LIST#
  $8298,$02 Stash #REGaf and #REGhl on the stack.
N $829A Find the attribute address first. Each row is #N$20 cells.
  $829A,$08 Multiply the row by thirty-two.
  $82A2,$01 Stash the position on the stack.
  $82A3,$03 Add the column and the start of the attribute buffer.
  $82A6,$03 Point #REGiy at the attribute address (using the stack).
  $82A9,$02 Restore the position and #REGhl from the stack.
N $82AB Now find which third of the screen the row is in.
  $82AB,$01 Fetch the row.
  $82AC,$02 Start with the top third.
  $82AE,$04 Jump to #R$82BC if the row is in this third.
  $82B2,$02 Move to the middle third.
  $82B4,$04 Jump to #R$82BC if the row is in this third.
  $82B8,$02 Move to the bottom third.
  $82BA,$02 Subtract another #N$08 rows.
N $82BC The third of the screen is known, so work out the low byte.
@ $82BC label=Calculate_Screen_Address_Low
  $82BC,$02 Put back the last #N$08 rows, to leave the row within this third.
  $82BE,$03 Move it up to bits 5-7.
  $82C1,$01 Add the column.
  $82C2,$01 Store the low byte of the screen address.
  $82C3,$01 Restore #REGaf from the stack.
  $82C4,$01 Return.

g $82C5 Leading Zero Flag
@ $82C5 label=Leading_Zero_Flag
D $82C5 Not zero once any digit of a number has been printed, so that zeroes
. are no longer skipped.
  $82C5,$01

g $82C6 Clock Text
@ $82C6 label=Clock_Text
D $82C6 The text for the clock, with its position and colours.
  $82C6,$07 Control codes.
  $82CD,$08 The time.
  $82D5,$01 Terminator.

c $82D6 Find Hotspot
@ $82D6 label=Find_Hotspot
D $82D6 Searches the hotspots for scene number #REGa in the table at #R$76F3. If
. the pointer is inside one, #REGhl returns its handler.
R $82D6 A Number of the list of areas to check
R $82D6 O:A Number of the area which the pointer is on, counting from one, or zero if there is none
R $82D6 O:F Zero flag set if the pointer is not on an area
R $82D6 O:HL Address of the handler for the area
E $82D6 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$77DE }
. { #INHERITANCE2,$70F9 }
. LIST#
  $82D6,$04 Point #REGix at #R$76F3.
  $82DA,$03 Jump to #R$82EC if this is the first scene.
  $82DD,$01 Set a counter in #REGb for the number of scenes to skip.
N $82DE Skip the areas of the scenes before this one.
@ $82DE label=Find_Hotspot_Scene_Loop
  $82DE,$03 Fetch the number of areas in this scene.
  $82E1,$02 Move on to the areas.
  $82E3,$07 Each area has six bytes, so skip six times as many.
  $82EA,$02 Decrease the counter and loop back to #R$82DE until it is zero.
N $82EC This is the right scene, so check each of its areas.
@ $82EC label=Find_Hotspot_Scene_Found
  $82EC,$04 Fetch the number of areas, and keep a copy in #REGc.
  $82F0,$02 Move on to the areas.
  $82F2,$03 Each area has six bytes.
  $82F5,$03 Fetch the position of the pointer.
N $82F8 See whether the pointer is inside this area.
@ $82F8 label=Find_Hotspot_Loop
  $82F8,$06 Jump to #R$8318 if it is to the left of the area.
  $82FE,$05 Jump to #R$8318 if it is to the right of the area.
  $8303,$06 Jump to #R$8318 if it is above the area.
  $8309,$05 Jump to #R$8318 if it is below the area.
  $830E,$06 Fetch the address of the handler.
  $8314,$03 Work out the number of this area, counting from one.
  $8317,$01 Return.
N $8318 The pointer is not on this area, so try the next one.
@ $8318 label=Find_Hotspot_Next
  $8318,$02 Move to the next area.
  $831A,$02 Decrease the counter and loop back to #R$82F8 until it is zero.
  $831C,$02 Return with #REGa holding zero, as the pointer is not on anything.

c $831E Print Number
@ $831E label=Print_Number
D $831E Prints #REGhl as a decimal number.
R $831E HL Number to print
E $831E View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7826 }
. { #INHERITANCE2,$7141 }
. LIST#
  $831E,$04 Stash the registers on the stack.
  $8322,$02 Copy the number to #REGde.
  $8324,$04 Clear the flag at #R$82C5, so that leading zeroes are not printed.
  $8328,$06 Call #R$8350 for the ten thousands.
  $832E,$06 Call #R$8350 for the thousands.
  $8334,$06 Call #R$8350 for the hundreds.
  $833A,$06 Call #R$8350 for the tens.
  $8340,$05 Set the flag, so that the last digit is always printed.
  $8345,$06 Call #R$8350 for the units.
  $834B,$04 Restore the registers from the stack.
  $834F,$01 Return.

c $8350 Print Digit
@ $8350 label=Print_Digit
D $8350 Prints one digit of a number, unless it is a zero at the start.
R $8350 BC Amount which the digit counts, as a negative number
R $8350 DE Number to print
R $8350 O:DE What is left of the number
E $8350 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7858 }
. { #INHERITANCE2,$7173 }
. LIST#
  $8350,$02 Start with the character before zero.
  $8352,$02 Copy the number to #REGhl.
N $8354 Count how many times the amount can be taken from the number.
@ $8354 label=Print_Digit_Loop
  $8354,$01 Move to the next digit.
  $8355,$01 Take the amount from the number, by adding a negative value.
  $8356,$02 Jump back to #R$8354 if it fitted.
  $8358,$02 Undo the last subtraction.
  $835A,$01 Keep what is left in #REGde.
  $835B,$04 Jump to #R$8366 unless the digit is zero.
  $835F,$01 Keep the digit in #REGb.
  $8360,$05 Return if this is a leading zero.
  $8365,$01 Fetch the digit again.
N $8366 This digit has to be printed.
@ $8366 label=Print_Digit_Print_Character
  $8366,$05 Set the flag, so that any more zeroes are printed.
  $836B,$01 Stash the rest of the number on the stack.
  $836C,$03 Call #R$8093.
  $836F,$01 Restore the rest of the number from the stack.
  $8370,$01 Return.

c $8371 Print Decimal Number
@ $8371 label=Print_Decimal_Number
D $8371 Prints a number stored as eight decimal digits, without any zeroes at
. the start.
R $8371 HL Address of the number
R $8371 O:A Number of digits which were printed
E $8371 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$788E }
. { #INHERITANCE2,$71A9 }
. LIST#
  $8371,$02 The digits in the font start at this character.
  $8373,$03 Point #REGde at #R$839A.
  $8376,$02 Set a counter in #REGb for #N$04 bytes.
N $8378 Turn each digit into a character.
@ $8378 label=Print_Decimal_Number_Loop
  $8378,$03 Move the first digit into #REGa, and store it.
  $837B,$01 Move on to the next space.
  $837C,$03 Move the second digit into #REGa, and store it.
  $837F,$01 Move on to the next space.
  $8380,$02 Put the byte back as it was.
  $8382,$01 Move to the next byte of the number.
  $8383,$02 Decrease the counter and loop back to #R$8378 until it is zero.
N $8385 Skip the zeroes at the start.
  $8385,$03 Point #REGhl at the first character.
  $8388,$02 Set a counter in #REGb for #N$07 digits, as the last one is always
. printed.
N $838A Skip any zeroes at the start.
@ $838A label=Print_Decimal_Number_Skip_Zero_Loop
  $838A,$05 Jump to #R$8392 unless this digit is zero.
  $838F,$01 Move to the next digit.
  $8390,$02 Decrease the counter and loop back to #R$838A until it is zero.
N $8392 Print from the first digit which is not zero.
@ $8392 label=Print_Decimal_Number_Print_Digits
  $8392,$02 Work out how many digits are left.
  $8394,$05 Call #R$8025, keeping the number of digits.
  $8399,$01 Return.

g $839A Decimal Number Buffer
@ $839A label=Decimal_Number_Buffer
D $839A Where #R$8371 puts the text of a number before printing it.
  $839A,$09,$08

c $83A3 Add Decimal
@ $83A3 label=Add_Decimal
D $83A3 Adds the four byte decimal number at #REGde to the one at #REGhl, #REGa
. times.
R $83A3 A Number of times to add the amount
R $83A3 DE Address of the last byte of the amount
R $83A3 HL Address of the last byte of the total
E $83A3 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7879 }
. { #INHERITANCE2,$7194 }
. LIST#
  $83A3,$01 Use the number of times to add the amount as a counter, in #REGc.
N $83A4 Add the whole amount each time.
@ $83A4 label=Add_Decimal_Loop
  $83A4,$02 Stash the addresses of the last digits on the stack.
  $83A6,$01 Clear the carry flag.
  $83A7,$02 Set a counter in #REGb for #N$04 bytes.
N $83A9 Work from the last two digits to the first two, carrying as needed.
@ $83A9 label=Add_Decimal_Digits_Loop
  $83A9,$04 Add two digits of the amount to the total.
  $83AD,$02 Move to the next two digits of both.
  $83AF,$02 Decrease the counter and loop back to #R$83A9 until it is zero.
  $83B1,$02 Restore the addresses of the last digits from the stack.
  $83B3,$03 Decrease the number of times and loop back to #R$83A4 until it is
. zero.
  $83B6,$01 Return.

c $83B7 Subtract Decimal
@ $83B7 label=Subtract_Decimal
D $83B7 Subtracts one four byte decimal number from another.
R $83B7 DE Address of the last byte of the amount
R $83B7 HL Address of the last byte of the total
E $83B7 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$78CB }
. { #INHERITANCE2,$71E1 }
. LIST#
  $83B7,$01 Clear the carry flag.
  $83B8,$02 Set a counter in #REGb for #N$04 bytes.
  $83BA,$01 Swap the two addresses.
N $83BB Work from the last two digits to the first two, borrowing as needed.
@ $83BB label=Subtract_Decimal_Loop
  $83BB,$04 Subtract two digits of the amount from the total.
  $83BF,$02 Move to the next two digits of both.
  $83C1,$02 Decrease the counter and loop back to #R$83BB until it is zero.
  $83C3,$01 Return.

c $83C4 Compare Decimal
@ $83C4 label=Compare_Decimal
D $83C4 Compares two four byte decimal numbers.
R $83C4 DE Address of the last byte of the second number
R $83C4 HL Address of the last byte of the first number
R $83C4 O:F Carry flag set if the first number is less than the second, and zero flag set if they are the same
E $83C4 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$78DF }
. { #INHERITANCE2,$71F5 }
. LIST#
  $83C4,$03 Stash the registers on the stack.
  $83C7,$01 Swap the two addresses.
  $83C8,$02 Set a counter in #REGb for #N$04 bytes.
  $83CA,$01 Clear the carry flag.
N $83CB Subtract the second number from the first, without storing the result.
@ $83CB label=Compare_Decimal_Subtract_Loop
  $83CB,$03 Subtract two digits.
  $83CE,$02 Move to the next two digits of both.
  $83D0,$02 Decrease the counter and loop back to #R$83CB until it is zero.
  $83D2,$02 Jump to #R$83DE if the numbers are different.
N $83D4 Only the first two digits have been checked so far, so see whether the
. rest are the same.
  $83D4,$02 Set a counter in #REGb for #N$04 bytes.
N $83D6 Compare two digits at a time.
@ $83D6 label=Compare_Decimal_Equal_Loop
  $83D6,$02 Move to the next two digits of both.
  $83D8,$04 Jump to #R$83DE if they are different.
  $83DC,$02 Decrease the counter and loop back to #R$83D6 until it is zero.
@ $83DE label=Compare_Decimal_Return
  $83DE,$03 Restore the registers from the stack.
  $83E1,$01 Return.

c $83E2 Convert Decimal To Binary
@ $83E2 label=Convert_Decimal_To_Binary
D $83E2 Converts a number stored as four decimal digits into binary, by
. counting down to zero.
R $83E2 IX Address of the number, which is set to zero
R $83E2 O:HL Number in binary
E $83E2 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$6CA9 }
. LIST#
  $83E2,$03 Start with a result of zero.
  $83E5,$01 Clear #REGa, which is not needed.
N $83E6 Count how many times one can be taken from the number.
@ $83E6 label=Convert_Decimal_To_Binary_Loop
  $83E6,$07 Return if there is nothing left of the decimal number.
  $83ED,$01 Add one to the result.
  $83EE,$09 Take one from the last two digits.
  $83F7,$09 Take any borrow from the first two digits.
  $8400,$02 Jump to #R$83E6.

c $8402 Convert Binary To Decimal
@ $8402 label=Convert_Binary_To_Decimal
D $8402 Converts #REGhl into a two byte decimal number at #REGix.
R $8402 HL Number to convert
R $8402 IX Address to store the decimal number at
E $8402 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$64AF }
. LIST#
  $8402,$07 Set the decimal number to zero.
N $8409 Move the number across, one at a time.
@ $8409 label=Convert_Binary_To_Decimal_Loop
  $8409,$03 Return if there is nothing left of the binary number.
  $840C,$01 Take one from it.
  $840D,$03 Call #R$8412.
  $8410,$02 Jump to #R$8409.

c $8412 Increase Decimal Number
@ $8412 label=Increase_Decimal_Number
D $8412 Adds one to a number stored as four decimal digits.
R $8412 IX Address of the number
E $8412 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$64C7 }
. LIST#
  $8412,$09 Add one to the last two digits.
  $841B,$09 Add any carry to the first two digits.
  $8424,$01 Return.

c $8425 Print Clock
@ $8425 label=Print_Clock
D $8425 Prints the time held at #R$8634.
E $8425 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$77A9 }
. { #INHERITANCE2,$70C9 }
. LIST#
  $8425,$03 Point #REGde at the first digit of the text at #R$82CD.
  $8428,$03 Point #REGhl at the hours, at #R$8634.
  $842B,$02 The digits in the font start at this character.
  $842D,$02 Set a counter in #REGb for the hours, the minutes and the seconds.
N $842F Put the digits into the text, two at a time.
@ $842F label=Print_Clock_Loop
  $842F,$01 Disable interrupts, as the byte is changed while its digits are
. being read.
  $8430,$02 Move the first digit into #REGa, as a character.
  $8432,$01 Store the character.
  $8433,$01 Move on to the next space.
  $8434,$02 Move the second digit into #REGa, as a character.
  $8436,$01 Store the character.
  $8437,$02 Put the byte back as it was.
  $8439,$02 Skip the colon in the text.
  $843B,$01 Move on to the next byte of the clock.
  $843C,$02 Decrease the counter and loop back to #R$842F until it is zero.
  $843E,$06 Call #R$8025 to print the text at #R$82C6.
  $8444,$01 Return.

c $8445 Install Interrupt Hook
@ $8445 label=Install_Interrupt_Hook
D $8445 Writes a jump to the timed tasks at #N($0038,$04,$04). This is in the
. ROM, so the write has no effect on a Spectrum. No code has been found which
. calls this.
E $8445 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$78F0 }
. { #INHERITANCE2,$7206 }
. LIST#
  $8445,$03 Call #R$846D.
  $8448,$01 Disable interrupts.
  $8449,$0B Save the five bytes at #N($0038,$04,$04), where the interrupt
. routine starts.
  $8454,$0B Write a jump to #R$8474 there instead.
  $845F,$01 Return.

c $8460 Remove Interrupt Hook
@ $8460 label=Remove_Interrupt_Hook
D $8460 Reverses #R$8445. No code has been found which calls this.
E $8460 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$790B }
. { #INHERITANCE2,$7221 }
. LIST#
  $8460,$01 Disable interrupts.
  $8461,$0B Put back the five bytes at #N($0038,$04,$04).
  $846C,$01 Return.

c $846D Clear Tasks
@ $846D label=Clear_Tasks
D $846D Empties the list of timed tasks.
E $846D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7918 }
. { #INHERITANCE2,$722E }
. LIST#
  $846D,$06 Write #N($0000,$04,$04) to *#R$852B, so that there are no tasks.
  $8473,$01 Return.

c $8474 Run Tasks
@ $8474 label=Run_Tasks
D $8474 Counts down each timed task in the list, and calls the handler of any
. which reach zero.
E $8474 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$791F }
. { #INHERITANCE2,$7235 }
. LIST#
  $8474,$08 Stash the registers on the stack.
  $847C,$03 Call #R$8488.
  $847F,$08 Restore the registers from the stack.
  $8487,$01 Return.

c $8488 Count Down Tasks
@ $8488 label=Count_Down_Tasks
D $8488 Counts down each timed task in the list, and calls the handler of any
. which reach zero. A handler can take longer than one interrupt, so any calls
. made in the meantime are counted and caught up with at the end.
E $8488 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7933 }
. { #INHERITANCE2,$7249 }
. LIST#
  $8488,$05 Write #N$FF to *#R$8539.
  $848D,$06 Jump to #R$8498 if the task list is not already being worked
. through.
  $8493,$04 Add one to the number of missed calls at *#R$853A.
  $8497,$01 Return.
N $8498 The list is free, so start working through it.
@ $8498 label=Count_Down_Tasks_Start
  $8498,$05 Write #N$FF to *#R$853B, to show that the list is being worked
. through.
N $849D Calls which were missed also start again from here.
@ $849D label=Count_Down_Tasks_First
  $849D,$04 Point #REGix at the start of the task list, at #R$852B.
N $84A1 Count down this task.
@ $84A1 label=Count_Down_Tasks_Loop
  $84A1,$06 Jump to #R$84D1 if this task is not enabled.
  $84A7,$06 Fetch the countdown.
  $84AD,$01 Decrease it by one.
  $84AE,$06 Store the new countdown.
  $84B4,$04 Jump to #R$84D1 if the countdown is not zero.
N $84B8 The countdown has finished, so reset it and call the handler.
  $84B8,$0C Copy the reset value to the countdown.
  $84C4,$06 Fetch the address of the handler.
  $84CA,$02 Stash the task pointer on the stack.
  $84CC,$03 Call #R$84E0.
  $84CF,$02 Restore the task pointer from the stack.
N $84D1 Move to the next task.
@ $84D1 label=Count_Down_Tasks_Next
  $84D1,$06 Fetch the link to the next task.
  $84D7,$04 Jump to #R$84E1 if this is the end of the list.
  $84DB,$03 Point #REGix at the next task (using the stack).
  $84DE,$02 Jump to #R$84A1.

c $84E0 Call Task Handler
@ $84E0 label=Call_Task_Handler
D $84E0 Jumps to the handler of a timed task. This is followed by the end of
. #R$8488, which catches up with any missed calls.
R $84E0 HL Address of the handler
E $84E0 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$798B }
. { #INHERITANCE2,$72A1 }
. LIST#
  $84E0,$01 Jump to the handler.
N $84E1 The end of the list has been reached.
@ $84E1 label=Count_Down_Tasks_Finish
  $84E1,$06 Jump to #R$84EE if no calls were missed.
  $84E7,$04 Take one from the number of missed calls at *#R$853A.
  $84EB,$03 Jump to #R$849D.
N $84EE No calls were missed, so this is finished.
@ $84EE label=Count_Down_Tasks_Return
  $84EE,$04 Write #N$00 to *#R$853B, to show that the list is finished with.
  $84F2,$01 Return.

c $84F3 Add Task
@ $84F3 label=Add_Task
D $84F3 Adds the timed task at #REGde to the list, unless it is already there.
R $84F3 DE Address of the task
R $84F3 O:F Carry flag set if the task was added
E $84F3 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$799E }
. { #INHERITANCE2,$72B4 }
. LIST#
  $84F3,$03 Point #REGhl at #R$852B.
N $84F6 See whether the task is already in the list.
@ $84F6 label=Add_Task_Loop
  $84F6,$04 Jump to #R$84FD if this is not the new task.
  $84FA,$03 Return if it is, as it cannot be added twice.
N $84FD Look for the end of the list.
@ $84FD label=Add_Task_Next
  $84FD,$04 Fetch the link to the next task.
  $8501,$02 Jump to #R$8507 if this is the end of the list.
  $8503,$02 Move to the next task.
  $8505,$02 Jump to #R$84F6.
N $8507 This is the end of the list, so add the task here.
@ $8507 label=Add_Task_Store
  $8507,$01 Disable interrupts.
  $8508,$03 Link the last task to the new one.
  $850B,$01 Set the carry flag, to show that the task was added.
  $850C,$01 Return.

c $850D Remove Task
@ $850D label=Remove_Task
D $850D Removes the timed task at #REGde from the list.
R $850D DE Address of the task
R $850D O:F Carry flag set if the task was removed
E $850D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$79B8 }
. { #INHERITANCE2,$72CE }
. LIST#
  $850D,$03 Point #REGhl at #R$852B.
N $8510 Look for the task which links to this one.
@ $8510 label=Remove_Task_Loop
  $8510,$03 Fetch the link to the next task.
  $8513,$03 Return if this is the end of the list, as the task was not found.
  $8516,$08 Jump to #R$8527 if the next task is not the one to remove.
  $851E,$01 Move back to the start of the link.
  $851F,$01 Swap the two addresses, to copy from the task to the link.
  $8520,$01 Disable interrupts.
  $8521,$04 Replace the link with the one from the task which is being
. removed.
  $8525,$01 Set the carry flag, to show that the task was removed.
  $8526,$01 Return.
N $8527 This is not the one, so move along the list.
@ $8527 label=Remove_Task_Next
  $8527,$02 Move to the next task.
  $8529,$02 Jump to #R$8510.

g $852B Task List
@ $852B label=Task_List
D $852B The start of the list of timed tasks, with nothing in it except for
. the link.
W $852B,$02 Link to the first task.
  $852D,$07

g $8534 Saved Interrupt Code
@ $8534 label=Saved_Interrupt_Code
D $8534 The five bytes at #N($0038,$04,$04), where the interrupt routine
. starts. They are put back when the hook is removed.
  $8534,$05

g $8539 Interrupt Flag
@ $8539 label=Interrupt_Flag
D $8539 Set to #N$FF each time that the tasks are counted down. Nothing reads
. this.
  $8539,$01

g $853A Missed Calls
@ $853A label=Missed_Calls
D $853A How many times the tasks should have been counted down while the list
. was busy.
  $853A,$01

g $853B Task List Busy Flag
@ $853B label=Task_List_Busy_Flag
D $853B Set to #N$FF while the list of tasks is being worked through.
  $853B,$01

c $853C Update Clock
@ $853C label=Update_Clock
D $853C Moves the clock at #R$8634 on by one second.
E $853C View the equivalent code in;
. #LIST
. { #INHERITANCE1,$79E7 }
. { #INHERITANCE2,$72FD }
. LIST#
  $853C,$03 Point #REGhl at the seconds, at #R$8636.
  $853F,$03 Set a counter in #REGb for the seconds and the minutes, and an
. amount to add of one in #REGc.
N $8542 Add one to the seconds, and carry on to the minutes if they reach sixty.
@ $8542 label=Update_Clock_Loop
  $8542,$03 Add one to this part of the clock.
  $8545,$04 Jump to #R$8556 if it is less than sixty.
  $8549,$02 Set it back to zero.
  $854B,$01 Move to the next part of the clock.
  $854C,$02 Decrease the counter and loop back to #R$8542 until it is zero.
  $854E,$03 Add one to the hours.
  $8551,$04 Jump to #R$8556 if it is before midnight.
  $8555,$01 Set the hours back to zero.
N $8556 Nothing more has to be carried.
@ $8556 label=Update_Clock_Store
  $8556,$01 Store this part of the clock.
  $8557,$01 Return.

c $8558 Start First Timer
@ $8558 label=Start_First_Timer
D $8558 Starts the first of the four timers, using the timed task at #R$8578.
. The countdown must already be set.
E $8558 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A03 }
. { #INHERITANCE2,$7319 }
. LIST#
  $8558,$05 Reset bit 1 of *#R$856A, to show that the timer has not finished.
  $855D,$06 Clear the link to the next task.
  $8563,$06 Call #R$84F3 to add the task to the list.
  $8569,$01 Return.

g $856A Timer Flags
@ $856A label=Timer_Flags
D $856A Bits 1 to 4 are set when the first to fourth timers finish.
  $856A,$02,$01

c $856C Finish First Timer
@ $856C label=Finish_First_Timer
D $856C Called when the first timer reaches zero.
E $856C View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A17 }
. { #INHERITANCE2,$732D }
. LIST#
  $856C,$06 Call #R$850D to take the task at #R$8578 off the list.
  $8572,$05 Set bit 1 of *#R$856A, to show that the timer has finished.
  $8577,$01 Return.

g $8578 First Timer Task
@ $8578 label=First_Timer_Task
D $8578 Added to the task list by #R$84F3 and counted down by #R$8474.
W $8578,$02 Link to the next task.
W $857A,$02 Countdown.
W $857C,$02 Value used to reset the countdown.
W $857E,$02 Handler: #R$856C.
B $8580,$01 Enabled flag.

c $8581 Start Second Timer
@ $8581 label=Start_Second_Timer
D $8581 Starts the second of the four timers, using the timed task at #R$859F.
. The countdown must already be set.
E $8581 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A2C }
. { #INHERITANCE2,$7342 }
. LIST#
  $8581,$05 Reset bit 2 of *#R$856A, to show that the timer has not finished.
  $8586,$06 Clear the link to the next task.
  $858C,$06 Call #R$84F3 to add the task to the list.
  $8592,$01 Return.

c $8593 Finish Second Timer
@ $8593 label=Finish_Second_Timer
D $8593 Called when the second timer reaches zero.
E $8593 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A3E }
. { #INHERITANCE2,$7354 }
. LIST#
  $8593,$06 Call #R$850D to take the task at #R$859F off the list.
  $8599,$05 Set bit 2 of *#R$856A, to show that the timer has finished.
  $859E,$01 Return.

g $859F Second Timer Task
@ $859F label=Second_Timer_Task
D $859F Added to the task list by #R$84F3 and counted down by #R$8474.
W $859F,$02 Link to the next task.
W $85A1,$02 Countdown.
W $85A3,$02 Value used to reset the countdown.
W $85A5,$02 Handler: #R$8593.
B $85A7,$01 Enabled flag.

c $85A8 Start Third Timer
@ $85A8 label=Start_Third_Timer
D $85A8 Starts the third of the four timers, using the timed task at #R$85C6.
. The countdown must already be set.
E $85A8 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A53 }
. { #INHERITANCE2,$7369 }
. LIST#
  $85A8,$05 Reset bit 3 of *#R$856A, to show that the timer has not finished.
  $85AD,$06 Clear the link to the next task.
  $85B3,$06 Call #R$84F3 to add the task to the list.
  $85B9,$01 Return.

c $85BA Finish Third Timer
@ $85BA label=Finish_Third_Timer
D $85BA Called when the third timer reaches zero.
E $85BA View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A65 }
. { #INHERITANCE2,$737B }
. LIST#
  $85BA,$06 Call #R$850D to take the task at #R$85C6 off the list.
  $85C0,$05 Set bit 3 of *#R$856A, to show that the timer has finished.
  $85C5,$01 Return.

g $85C6 Third Timer Task
@ $85C6 label=Third_Timer_Task
D $85C6 Added to the task list by #R$84F3 and counted down by #R$8474.
W $85C6,$02 Link to the next task.
W $85C8,$02 Countdown.
W $85CA,$02 Value used to reset the countdown.
W $85CC,$02 Handler: #R$85BA.
B $85CE,$01 Enabled flag.

c $85CF Start Fourth Timer
@ $85CF label=Start_Fourth_Timer
D $85CF Starts the fourth of the four timers, using the timed task at #R$85ED.
. The countdown must already be set.
E $85CF View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A7A }
. { #INHERITANCE2,$7390 }
. LIST#
  $85CF,$05 Reset bit 4 of *#R$856A, to show that the timer has not finished.
  $85D4,$06 Clear the link to the next task.
  $85DA,$06 Call #R$84F3 to add the task to the list.
  $85E0,$01 Return.

c $85E1 Finish Fourth Timer
@ $85E1 label=Finish_Fourth_Timer
D $85E1 Called when the fourth timer reaches zero.
E $85E1 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7A8C }
. { #INHERITANCE2,$73A2 }
. LIST#
  $85E1,$06 Call #R$850D to take the task at #R$85ED off the list.
  $85E7,$05 Set bit 4 of *#R$856A, to show that the timer has finished.
  $85EC,$01 Return.

g $85ED Fourth Timer Task
@ $85ED label=Fourth_Timer_Task
D $85ED Added to the task list by #R$84F3 and counted down by #R$8474.
W $85ED,$02 Link to the next task.
W $85EF,$02 Countdown.
W $85F1,$02 Value used to reset the countdown.
W $85F3,$02 Handler: #R$85E1.
B $85F5,$01 Enabled flag.

c $85F6 Wait For Key
@ $85F6 label=Wait_For_Key
D $85F6 Waits for all keys to be released, then for a new key press.
R $85F6 O:A Character for the key
E $85F6 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7AA1 }
. { #INHERITANCE2,$73B7 }
. LIST#
N $85F6 Wait until no keys are being pressed.
  $85F6,$03 Call #R$8601.
  $85F9,$02 Jump back to #R$85F6 if a key is being pressed.
N $85FB Wait for a new key.
@ $85FB label=Wait_For_Key_Loop
  $85FB,$03 Call #R$8601.
  $85FE,$02 Jump back to #R$85FB if nothing is being pressed.
  $8600,$01 Return.

c $8601 Scan Keyboard
@ $8601 label=Scan_Keyboard
D $8601 Returns the character for the key being pressed in #REGa, or zero if
. there is none.
R $8601 O:A Character for the key, or zero if nothing is being pressed
R $8601 O:F Zero flag set if nothing is being pressed
E $8601 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$7AAC }
. { #INHERITANCE2,$73C2 }
. LIST#
  $8601,$01 Stash #REGbc on the stack.
  $8602,$03 Set a counter in #REGb for #N$08 rows of keys, and start with the
. first one in #REGc.
N $8605 Read one row of keys at a time, until one is being pressed.
@ $8605 label=Scan_Keyboard_Row_Loop
  $8605,$03 Read this row of keys.
  $8608,$02 Move on to the next row.
  $860A,$02,b$01 Keep only bits 0-4, which are the five keys.
  $860C,$02,b$01 Flip them, so that a key which is being pressed is set.
  $860E,$02 Jump to #R$8615 if any of them are being pressed.
  $8610,$02 Decrease the counter and loop back to #R$8605 until it is zero.
  $8612,$03 Return with #REGa holding zero, as no keys are being pressed.
N $8615 Work out which key it is.
@ $8615 label=Scan_Keyboard_Key_Found
  $8615,$02 Start with the first key of the row.
N $8617 Find which of the five keys in this row it is.
@ $8617 label=Scan_Keyboard_Key_Loop
  $8617,$01 Rotate the next key into the carry flag.
  $8618,$02 Jump to #R$861D if this is the one.
  $861A,$01 Move on to the next key.
  $861B,$02 Jump to #R$8617.
N $861D Turn the row and the key into a character.
@ $861D label=Scan_Keyboard_Convert
  $861D,$04 Work out the number of the row, and keep it in #REGb.
  $8621,$06 Multiply it by five, and add the number of the key.
  $8627,$03 Change the instruction at #R$862E to use this as an offset.
  $862A,$07 Fetch the character for this key from #R$8637.
  $8631,$02 Set the flags, and restore #REGbc from the stack.
  $8633,$01 Return.

g $8634 Clock
@ $8634 label=Clock
D $8634 The time of day in the game, in binary coded decimal.
B $8634,$01 Hours.
B $8635,$01 Minutes.
B $8636,$01 Seconds.

b $8637 Keyboard Table
@ $8637 label=Keyboard_Table
D $8637 The character for each key, with five keys to each port. Zero means that
. the key is ignored.
  $8637,$05 Port #N$FE.
  $863C,$05 Port #N$FD.
  $8641,$05 Port #N$FB.
  $8646,$05 Port #N$F7.
  $864B,$05 Port #N$EF.
  $8650,$05 Port #N$DF.
  $8655,$05 Port #N$BF.
  $865A,$05 Port #N$7F.

c $865F Get Random Number
@ $865F label=Get_Random_Number
D $865F Returns a random number from one to #REGa in #REGa.
R $865F A Highest number which can be picked
R $865F O:A Random number, from one up to the highest
  $865F,$03 Stash the registers on the stack.
N $8662 Move the seed along by one bit. The new bit is set if bits 8 and 15
. are different.
  $8662,$03 Fetch the seed from *#R$868E.
  $8665,$04 Jump to #R$866F if bit 15 is clear.
  $8669,$04 Jump to #R$8673 if bit 8 is clear.
  $866D,$02 Jump to #R$8676.
N $866F Bit 15 is clear, so only bit 8 matters.
@ $866F label=Get_Random_Number_Check_Low_Bit
  $866F,$04 Jump to #R$8676 if bit 8 is clear.
N $8673 The two bits are different.
@ $8673 label=Get_Random_Number_Set_Carry
  $8673,$01 Set the carry flag.
  $8674,$02 Jump to #R$8677.
N $8676 The two bits are the same.
@ $8676 label=Get_Random_Number_Clear_Carry
  $8676,$01 Clear the carry flag.
N $8677 Make the new seed, then bring it down to the range which was asked for.
@ $8677 label=Get_Random_Number_Rotate
  $8677,$04 Rotate the new bit into the seed.
  $867B,$04 Mix in the refresh register, which is always changing.
  $867F,$03 Store the new seed.
  $8682,$01 Restore the size of the range from the stack.
  $8683,$06 Divide the seed by the size of the range.
  $8689,$02 Add one to the remainder, so that it starts from one.
  $868B,$02 Restore #REGhl and #REGde from the stack.
  $868D,$01 Return.

g $868E Random Number Seed
@ $868E label=Random_Number_Seed
D $868E Updated by the routine at #R$865F.
W $868E,$02

b $8690 Font
@ $8690 label=Font
D $8690 Eight bytes for each of 256 characters. Read by the routine at #R$8093.
  $8690,$0800,$08

u $8E90
  $8E90,$08,$08

b $8E98 Scene Table
@ $8E98 label=Scene_Table
D $8E98 The pictures and filled areas which make up each scene. Drawn by the
. routine at #R$81AE.
N $8E98 Scene #N$00.
N $8E98 #UDGTABLE(default,centre)
. { #SCENE($00) }
. UDGTABLE#
  $8E98,$01 Number of components: #N$05.
  $8E99,$04 Draw #R$E16C.
  $8E9D,$04 Filled area.
  $8EA1,$04 Filled area.
  $8EA5,$04 Filled area.
  $8EA9,$04 Filled area.
N $8EAD Scene #N$01.
N $8EAD #UDGTABLE(default,centre)
. { #SCENE($01) }
. UDGTABLE#
  $8EAD,$01 Number of components: #N$0A.
  $8EAE,$04 Draw #R$94BA.
  $8EB2,$04 Filled area.
  $8EB6,$04 Draw #R$998C.
  $8EBA,$04 Draw #R$A9E4.
  $8EBE,$04 Filled area.
  $8EC2,$04 Filled area.
  $8EC6,$04 Draw #R$9E5A.
  $8ECA,$04 Draw #R$FAE8.
  $8ECE,$04 Draw #R$FD40.
  $8ED2,$04 Draw #R$E110.
N $8ED6 Scene #N$02.
N $8ED6 #UDGTABLE(default,centre)
. { #SCENE($02) }
. UDGTABLE#
  $8ED6,$01 Number of components: #N$0A.
  $8ED7,$04 Draw #R$A3C6.
  $8EDB,$04 Filled area.
  $8EDF,$04 Draw #R$9C6A.
  $8EE3,$04 Draw #R$FAA4.
  $8EE7,$04 Draw #R$FA94.
  $8EEB,$04 Draw #R$FA5E.
  $8EEF,$04 Draw #R$FA02.
  $8EF3,$04 Draw #R$F9A6.
  $8EF7,$04 Draw #R$F94A.
  $8EFB,$04 Draw #R$E110.
N $8EFF Scene #N$03.
N $8EFF #UDGTABLE(default,centre)
. { #SCENE($03) }
. UDGTABLE#
  $8EFF,$01 Number of components: #N$25.
  $8F00,$04 Filled area.
  $8F04,$04 Filled area.
  $8F08,$04 Draw #R$B478.
  $8F0C,$04 Draw #R$B43C.
  $8F10,$04 Draw #R$B3FA.
  $8F14,$04 Draw #R$B0BE.
  $8F18,$04 Draw #R$AFE2.
  $8F1C,$04 Draw #R$B0BE.
  $8F20,$04 Draw #R$B0BE.
  $8F24,$04 Draw #R$B0BE.
  $8F28,$04 Draw #R$B0BE.
  $8F2C,$04 Draw #R$B0BE.
  $8F30,$04 Draw #R$B0BE.
  $8F34,$04 Draw #R$B0BE.
  $8F38,$04 Draw #R$B0BE.
  $8F3C,$04 Draw #R$B0BE.
  $8F40,$04 Draw #R$B1E0.
  $8F44,$04 Draw #R$AFEE.
  $8F48,$04 Draw #R$B36A.
  $8F4C,$04 Draw #R$B36A.
  $8F50,$04 Draw #R$B36A.
  $8F54,$04 Draw #R$B36A.
  $8F58,$04 Draw #R$B36A.
  $8F5C,$04 Draw #R$B36A.
  $8F60,$04 Draw #R$B36A.
  $8F64,$04 Draw #R$B36A.
  $8F68,$04 Draw #R$B36A.
  $8F6C,$04 Draw #R$B36A.
  $8F70,$04 Draw #R$B36A.
  $8F74,$04 Draw #R$B36A.
  $8F78,$04 Draw #R$B36A.
  $8F7C,$04 Draw #R$B36A.
  $8F80,$04 Draw #R$B3BC.
  $8F84,$04 Draw #R$B0EE.
  $8F88,$04 Draw #R$FDAC.
  $8F8C,$04 Filled area.
  $8F90,$04 Filled area.
N $8F94 Scene #N$04.
N $8F94 #UDGTABLE(default,centre)
. { #SCENE($04) }
. UDGTABLE#
  $8F94,$01 Number of components: #N$0A.
  $8F95,$04 Filled area.
  $8F99,$04 Filled area.
  $8F9D,$04 Filled area.
  $8FA1,$04 Filled area.
  $8FA5,$04 Draw #R$A124.
  $8FA9,$04 Draw #R$AC2A.
  $8FAD,$04 Draw #R$9F5C.
  $8FB1,$04 Draw #R$A9E4.
  $8FB5,$04 Draw #R$9E5A.
  $8FB9,$04 Draw #R$E110.
N $8FBD Scene #N$05.
N $8FBD #UDGTABLE(default,centre)
. { #SCENE($05) }
. UDGTABLE#
  $8FBD,$01 Number of components: #N$10.
  $8FBE,$04 Draw #R$AE50.
  $8FC2,$04 Draw #R$D62A.
  $8FC6,$04 Draw #R$DB40.
  $8FCA,$04 Filled area.
  $8FCE,$04 Filled area.
  $8FD2,$04 Draw #R$E0D2.
  $8FD6,$04 Draw #R$E0D2.
  $8FDA,$04 Filled area.
  $8FDE,$04 Filled area.
  $8FE2,$04 Draw #R$9400.
  $8FE6,$04 Draw #R$9400.
  $8FEA,$04 Draw #R$9400.
  $8FEE,$04 Draw #R$9400.
  $8FF2,$04 Draw #R$9400.
  $8FF6,$04 Draw #R$9400.
  $8FFA,$04 Draw #R$9400.
N $8FFE Scene #N$06.
N $8FFE #UDGTABLE(default,centre)
. { #SCENE($06) }
. UDGTABLE#
  $8FFE,$01 Number of components: #N$19.
  $8FFF,$04 Filled area.
  $9003,$04 Filled area.
  $9007,$04 Filled area.
  $900B,$04 Filled area.
  $900F,$04 Filled area.
  $9013,$04 Draw #R$CC7A.
  $9017,$04 Draw #R$CC7A.
  $901B,$04 Draw #R$CC7A.
  $901F,$04 Draw #R$CC7A.
  $9023,$04 Draw #R$CC7A.
  $9027,$04 Draw #R$CC7A.
  $902B,$04 Draw #R$CC7A.
  $902F,$04 Draw #R$CC7A.
  $9033,$04 Draw #R$CC7A.
  $9037,$04 Draw #R$CC7A.
  $903B,$04 Draw #R$CC7A.
  $903F,$04 Draw #R$CC7A.
  $9043,$04 Draw #R$CC4C.
  $9047,$04 Draw #R$CC4C.
  $904B,$04 Draw #R$CC4C.
  $904F,$04 Draw #R$CC22.
  $9053,$04 Draw #R$CA08.
  $9057,$04 Draw #R$C7BE.
  $905B,$04 Filled area.
  $905F,$04 Filled area.
N $9063 Scene #N$07.
N $9063 #UDGTABLE(default,centre)
. { #SCENE($07) }
. UDGTABLE#
  $9063,$01 Number of components: #N$39.
  $9064,$04 Draw #R$C05C.
  $9068,$04 Draw #R$C05C.
  $906C,$04 Draw #R$C05C.
  $9070,$04 Draw #R$C05C.
  $9074,$04 Draw #R$C05C.
  $9078,$04 Draw #R$C05C.
  $907C,$04 Draw #R$C05C.
  $9080,$04 Draw #R$C05C.
  $9084,$04 Draw #R$C05C.
  $9088,$04 Draw #R$C05C.
  $908C,$04 Draw #R$C05C.
  $9090,$04 Draw #R$C05C.
  $9094,$04 Draw #R$C05C.
  $9098,$04 Draw #R$C05C.
  $909C,$04 Draw #R$C05C.
  $90A0,$04 Draw #R$C05C.
  $90A4,$04 Draw #R$C05C.
  $90A8,$04 Draw #R$C05C.
  $90AC,$04 Draw #R$C05C.
  $90B0,$04 Draw #R$C05C.
  $90B4,$04 Filled area.
  $90B8,$04 Draw #R$C050.
  $90BC,$04 Draw #R$C026.
  $90C0,$04 Draw #R$BFD4.
  $90C4,$04 Draw #R$C19E.
  $90C8,$04 Draw #R$C136.
  $90CC,$04 Draw #R$C136.
  $90D0,$04 Draw #R$C136.
  $90D4,$04 Draw #R$C136.
  $90D8,$04 Draw #R$C136.
  $90DC,$04 Draw #R$C136.
  $90E0,$04 Draw #R$C136.
  $90E4,$04 Draw #R$C136.
  $90E8,$04 Draw #R$C136.
  $90EC,$04 Draw #R$C0E8.
  $90F0,$04 Draw #R$BD82.
  $90F4,$04 Draw #R$BB08.
  $90F8,$04 Draw #R$BFBE.
  $90FC,$04 Draw #R$BFBE.
  $9100,$04 Draw #R$B938.
  $9104,$04 Draw #R$B926.
  $9108,$04 Draw #R$B914.
  $910C,$04 Filled area.
  $9110,$04 Filled area.
  $9114,$04 Filled area.
  $9118,$04 Draw #R$BA18.
  $911C,$04 Draw #R$BA06.
  $9120,$04 Draw #R$B9F4.
  $9124,$04 Draw #R$B9CA.
  $9128,$04 Draw #R$BA42.
  $912C,$04 Draw #R$BAFC.
  $9130,$04 Draw #R$BAFC.
  $9134,$04 Draw #R$BAFC.
  $9138,$04 Draw #R$BAFC.
  $913C,$04 Draw #R$BAFC.
  $9140,$04 Draw #R$BAFC.
  $9144,$04 Draw #R$E110.
N $9148 Scene #N$08.
N $9148 #UDGTABLE(default,centre)
. { #SCENE($08) }
. UDGTABLE#
  $9148,$01 Number of components: #N$10.
  $9149,$04 Filled area.
  $914D,$04 Filled area.
  $9151,$04 Filled area.
  $9155,$04 Filled area.
  $9159,$04 Draw #R$D0DC.
  $915D,$04 Draw #R$D12E.
  $9161,$04 Draw #R$D12E.
  $9165,$04 Draw #R$D12E.
  $9169,$04 Draw #R$D12E.
  $916D,$04 Draw #R$D066.
  $9171,$04 Draw #R$CE7C.
  $9175,$04 Draw #R$CE52.
  $9179,$04 Draw #R$CE52.
  $917D,$04 Draw #R$CE52.
  $9181,$04 Filled area.
  $9185,$04 Filled area.
N $9189 Scene #N$09.
N $9189 #UDGTABLE(default,centre)
. { #SCENE($09) }
. UDGTABLE#
  $9189,$01 Number of components: #N$04.
  $918A,$04 Draw #R$C636.
  $918E,$04 Draw #R$C606.
  $9192,$04 Draw #R$C45A.
  $9196,$04 Draw #R$C3FA.
N $919A Scene #N$0A.
N $919A #UDGTABLE(default,centre)
. { #SCENE($0A) }
. UDGTABLE#
  $919A,$01 Number of components: #N$01.
  $919B,$04 Filled area.
N $919F Scene #N$0B.
N $919F #UDGTABLE(default,centre)
. { #SCENE($0B) }
. UDGTABLE#
  $919F,$01 Number of components: #N$02.
  $91A0,$04 Filled area.
  $91A4,$04 Draw #R$E110.
N $91A8 Scene #N$0C.
N $91A8 #UDGTABLE(default,centre)
. { #SCENE($0C) }
. UDGTABLE#
  $91A8,$01 Number of components: #N$06.
  $91A9,$04 Filled area.
  $91AD,$04 Draw #R$9C6A.
  $91B1,$04 Draw #R$FAA4.
  $91B5,$04 Draw #R$FA94.
  $91B9,$04 Draw #R$FA5E.
  $91BD,$04 Draw #R$E110.
N $91C1 Scene #N$0D.
N $91C1 #UDGTABLE(default,centre)
. { #SCENE($0D) }
. UDGTABLE#
  $91C1,$01 Number of components: #N$02.
  $91C2,$04 Filled area.
  $91C6,$04 Draw #R$F57C.
N $91CA Scene #N$0E.
N $91CA #UDGTABLE(default,centre)
. { #SCENE($0E) }
. UDGTABLE#
  $91CA,$01 Number of components: #N$04.
  $91CB,$04 Draw #R$B87C.
  $91CF,$04 Draw #R$B83E.
  $91D3,$04 Draw #R$B7B0.
  $91D7,$04 Draw #R$B74A.
N $91DB Scene #N$0F.
N $91DB #UDGTABLE(default,centre)
. { #SCENE($0F) }
. UDGTABLE#
  $91DB,$01 Number of components: #N$02.
  $91DC,$04 Filled area.
  $91E0,$04 Draw #R$B5F0.
N $91E4 Scene #N$10.
N $91E4 #UDGTABLE(default,centre)
. { #SCENE($10) }
. UDGTABLE#
  $91E4,$01 Number of components: #N$03.
  $91E5,$04 Filled area.
  $91E9,$04 Filled area.
  $91ED,$04 Filled area.
N $91F1 Scene #N$11.
N $91F1 #UDGTABLE(default,centre)
. { #SCENE($11) }
. UDGTABLE#
  $91F1,$01 Number of components: #N$03.
  $91F2,$04 Filled area.
  $91F6,$04 Filled area.
  $91FA,$04 Draw #R$DA56.
N $91FE Scene #N$12.
N $91FE #UDGTABLE(default,centre)
. { #SCENE($12) }
. UDGTABLE#
  $91FE,$01 Number of components: #N$02.
  $91FF,$04 Filled area.
  $9203,$04 Filled area.

b $9207 Sprite Table
@ $9207 label=Sprite_Table
D $9207 Pictures which are drawn individually. Read by the routine at #R$6CAA.
W $9207,$02 Offset to #R$ECE8.
W $9209,$02 Offset to #R$9E5A.
W $920B,$02 Offset to #R$FC1A.
W $920D,$02 Offset to #R$F856.
W $920F,$02 Offset to #R$FA02.
W $9211,$02 Offset to #R$F9A6.
W $9213,$02 Offset to #R$F8EE.
W $9215,$02 Offset to #R$F94A.
W $9217,$02 Offset to #R$F892.
W $9219,$02 Offset to #R$FAA4.
W $921B,$02 Offset to #R$F7DE.
W $921D,$02 Offset to #R$F7C8.
W $921F,$02 Offset to #R$F7F4.
W $9221,$02 Offset to #R$EBDE.
W $9223,$02 Offset to #R$F82C.
W $9225,$02 Offset to #R$F80A.
W $9227,$02 Offset to #R$EBEC.
W $9229,$02 Offset to #R$EC3E.
W $922B,$02 Offset to #R$EC28.
W $922D,$02 Offset to #R$D560.
W $922F,$02 Offset to #R$D496.
W $9231,$02 Offset to #R$D3CC.
W $9233,$02 Offset to #R$D302.
W $9235,$02 Offset to #R$D238.
W $9237,$02 Offset to #R$D166.
W $9239,$02 Offset to #R$CDF6.
W $923B,$02 Offset to #R$CD9A.
W $923D,$02 Offset to #R$CD4E.
W $923F,$02 Offset to #R$CCF2.
W $9241,$02 Offset to #R$C732.
W $9243,$02 Offset to #R$C6F4.
W $9245,$02 Offset to #R$C39A.
W $9247,$02 Offset to #R$C3BA.
W $9249,$02 Offset to #R$C3DA.
W $924B,$02 Offset to #R$FE3E.
W $924D,$02 Offset to #R$FE5A.

b $924F Sprite Positions
@ $924F label=Dice_Throw_Positions
  $924F,$02
W $9251,$02 Offset to #R$ECDC.
  $9253,$02
W $9255,$02 Offset to #R$ECDC.
  $9257,$02
W $9259,$02 Offset to #R$ECD0.
  $925B,$02
W $925D,$02 Offset to #R$ECD0.
  $925F,$02
W $9261,$02 Offset to #R$EC92.
  $9263,$02
W $9265,$02 Offset to #R$EC92.
  $9267,$02
W $9269,$02 Offset to #R$EC54.
  $926B,$02

b $926D Sprite Offsets
@ $926D label=Dice_Face_Pictures
W $926D,$02 Offset to #R$EC54.
W $926F,$02 Offset to #R$EF7E.
W $9271,$02 Offset to #R$EF22.
W $9273,$02 Offset to #R$EEC6.
W $9275,$02 Offset to #R$EE6A.
W $9277,$02 Offset to #R$EE0E.
W $9279,$02 Offset to #R$EDB2.

b $927B Inventory Item Prices
@ $927B label=Inventory_Item_Prices
  $927B,$0C

b $9287 Animation Table
@ $9287 label=Animation_Table
D $9287 Six records, each with three pictures.
W $9287,$02 Offset to #R$EFDA.
W $9289,$02 Offset to #R$F018.
W $928B,$02 Offset to #R$F056.
  $928D,$02
W $928F,$02 Offset to #R$EFDA.
W $9291,$02 Offset to #R$F018.
W $9293,$02 Offset to #R$F056.
  $9295,$02
W $9297,$02 Offset to #R$F51C.
W $9299,$02 Offset to #R$F53C.
W $929B,$02 Offset to #R$F55C.
  $929D,$02
W $929F,$02 Offset to #R$C2E0.
W $92A1,$02 Offset to #R$C31E.
W $92A3,$02 Offset to #R$C35C.
  $92A5,$02
W $92A7,$02 Offset to #R$B98A.
W $92A9,$02 Offset to #R$B96A.
W $92AB,$02 Offset to #R$B9AA.
  $92AD,$02
W $92AF,$02 Offset to #R$C780.
W $92B1,$02 Offset to #R$C74A.
W $92B3,$02 Offset to #R$C780.
  $92B5,$02

u $92B7
  $92B7,$0149,$08

b $9400 Graphics: Bar Counter
@ $9400 label=Graphics_Bar_Counter
N $9400 #PICTURE($9400)
  $9400,$01 Width: #N(#PEEK(#PC)) bytes.
  $9401,$01 Height: #N(#PEEK(#PC)) rows.
  $9402,$01 #CELLCOLOUR(#PEEK(#PC))
  $9403,$01 Tile: #N(#PEEK(#PC)).
L $9402,$02,$14
  $942A,$08 #UDG(#PC)
L $942A,$08,$12

b $94BA Graphics: Roulette Table
@ $94BA label=Graphics_Roulette_Table
N $94BA #PICTURE($94BA)
  $94BA,$01 Width: #N(#PEEK(#PC)) bytes.
  $94BB,$01 Height: #N(#PEEK(#PC)) rows.
  $94BC,$01 #CELLCOLOUR(#PEEK(#PC))
  $94BD,$01 Tile: #N(#PEEK(#PC)).
L $94BC,$02,$0134
  $9724,$08 #UDG(#PC)
L $9724,$08,$4D

b $998C Graphics: Roulette Croupier Face
@ $998C label=Graphics_Roulette_Croupier_Face
N $998C #PICTURE($998C)
  $998C,$01 Width: #N(#PEEK(#PC)) bytes.
  $998D,$01 Height: #N(#PEEK(#PC)) rows.
  $998E,$01 #CELLCOLOUR(#PEEK(#PC))
  $998F,$01 Tile: #N(#PEEK(#PC)).
L $998E,$02,$32
  $99F2,$08 #UDG(#PC)
L $99F2,$08,$2B

b $9B4A Graphics: Croupier Hand
@ $9B4A label=Graphics_Croupier_Hand
D $9B4A Nothing in the game draws this picture.
N $9B4A #PICTURE($9B4A)
  $9B4A,$01 Width: #N(#PEEK(#PC)) bytes.
  $9B4B,$01 Height: #N(#PEEK(#PC)) rows.
  $9B4C,$01 #CELLCOLOUR(#PEEK(#PC))
  $9B4D,$01 Tile: #N(#PEEK(#PC)).
L $9B4C,$02,$2A
  $9BA0,$08 #UDG(#PC)
L $9BA0,$08,$15

b $9C48 Graphics: Table Edge
@ $9C48 label=Graphics_Table_Edge
D $9C48 Nothing in the game draws this picture.
N $9C48 #PICTURE($9C48)
  $9C48,$01 Width: #N(#PEEK(#PC)) bytes.
  $9C49,$01 Height: #N(#PEEK(#PC)) rows.
  $9C4A,$01 #CELLCOLOUR(#PEEK(#PC))
  $9C4B,$01 Tile: #N(#PEEK(#PC)).
L $9C4A,$02,$04
  $9C52,$08 #UDG(#PC)
L $9C52,$08,$03

b $9C6A Graphics: Slot Machine Tray
@ $9C6A label=Graphics_Slot_Machine_Tray
N $9C6A #PICTURE($9C6A)
  $9C6A,$01 Width: #N(#PEEK(#PC)) bytes.
  $9C6B,$01 Height: #N(#PEEK(#PC)) rows.
  $9C6C,$01 #CELLCOLOUR(#PEEK(#PC))
  $9C6D,$01 Tile: #N(#PEEK(#PC)).
L $9C6C,$02,$AB
  $9DC2,$08 #UDG(#PC)
L $9DC2,$08,$13

b $9E5A Graphics: Croupier Fist
@ $9E5A label=Graphics_Croupier_Fist
N $9E5A #PICTURE($9E5A)
  $9E5A,$01 Width: #N(#PEEK(#PC)) bytes.
  $9E5B,$01 Height: #N(#PEEK(#PC)) rows.
  $9E5C,$01 #CELLCOLOUR(#PEEK(#PC))
  $9E5D,$01 Tile: #N(#PEEK(#PC)).
L $9E5C,$02,$1C
  $9E94,$08 #UDG(#PC)
L $9E94,$08,$19

b $9F5C Graphics: Craps Croupier Face
@ $9F5C label=Graphics_Craps_Croupier_Face
N $9F5C #PICTURE($9F5C)
  $9F5C,$01 Width: #N(#PEEK(#PC)) bytes.
  $9F5D,$01 Height: #N(#PEEK(#PC)) rows.
  $9F5E,$01 #CELLCOLOUR(#PEEK(#PC))
  $9F5F,$01 Tile: #N(#PEEK(#PC)).
L $9F5E,$02,$37
  $9FCC,$08 #UDG(#PC)
L $9FCC,$08,$2B

b $A124 Graphics: Craps Gambler Face
@ $A124 label=Graphics_Craps_Gambler_Face
N $A124 #PICTURE($A124)
  $A124,$01 Width: #N(#PEEK(#PC)) bytes.
  $A125,$01 Height: #N(#PEEK(#PC)) rows.
  $A126,$01 #CELLCOLOUR(#PEEK(#PC))
  $A127,$01 Tile: #N(#PEEK(#PC)).
L $A126,$02,$54
  $A1CE,$08 #UDG(#PC)
L $A1CE,$08,$3F

b $A3C6 Graphics: Slot Machine
@ $A3C6 label=Graphics_Slot_Machine
N $A3C6 #PICTURE($A3C6)
  $A3C6,$01 Width: #N(#PEEK(#PC)) bytes.
  $A3C7,$01 Height: #N(#PEEK(#PC)) rows.
  $A3C8,$01 #CELLCOLOUR(#PEEK(#PC))
  $A3C9,$01 Tile: #N(#PEEK(#PC)).
L $A3C8,$02,$010E
  $A5E4,$08 #UDG(#PC)
L $A5E4,$08,$80

b $A9E4 Graphics: Croupier Body
@ $A9E4 label=Graphics_Croupier_Body
N $A9E4 #PICTURE($A9E4)
  $A9E4,$01 Width: #N(#PEEK(#PC)) bytes.
  $A9E5,$01 Height: #N(#PEEK(#PC)) rows.
  $A9E6,$01 #CELLCOLOUR(#PEEK(#PC))
  $A9E7,$01 Tile: #N(#PEEK(#PC)).
L $A9E6,$02,$42
  $AA6A,$08 #UDG(#PC)
L $AA6A,$08,$38

b $AC2A Graphics: Craps Sign
@ $AC2A label=Graphics_Craps_Sign
N $AC2A #PICTURE($AC2A)
  $AC2A,$01 Width: #N(#PEEK(#PC)) bytes.
  $AC2B,$01 Height: #N(#PEEK(#PC)) rows.
  $AC2C,$01 #CELLCOLOUR(#PEEK(#PC))
  $AC2D,$01 Tile: #N(#PEEK(#PC)).
L $AC2C,$02,$4E
  $ACC8,$08 #UDG(#PC)
L $ACC8,$08,$31

b $AE50 Graphics: Bar Shelves
@ $AE50 label=Graphics_Bar_Shelves
N $AE50 #PICTURE($AE50)
  $AE50,$01 Width: #N(#PEEK(#PC)) bytes.
  $AE51,$01 Height: #N(#PEEK(#PC)) rows.
  $AE52,$01 #CELLCOLOUR(#PEEK(#PC))
  $AE53,$01 Tile: #N(#PEEK(#PC)).
L $AE52,$02,$40
  $AED2,$08 #UDG(#PC)
L $AED2,$08,$22

b $AFE2 Graphics: Street Corner
@ $AFE2 label=Graphics_Street_Corner
N $AFE2 #PICTURE($AFE2)
  $AFE2,$01 Width: #N(#PEEK(#PC)) bytes.
  $AFE3,$01 Height: #N(#PEEK(#PC)) rows.
  $AFE4,$01 #CELLCOLOUR(#PEEK(#PC))
  $AFE5,$01 Tile: #N(#PEEK(#PC)).
  $AFE6,$08 #UDG(#PC)

b $AFEE Graphics: Loan Sign
@ $AFEE label=Graphics_Loan_Sign
N $AFEE #PICTURE($AFEE)
  $AFEE,$01 Width: #N(#PEEK(#PC)) bytes.
  $AFEF,$01 Height: #N(#PEEK(#PC)) rows.
  $AFF0,$01 #CELLCOLOUR(#PEEK(#PC))
  $AFF1,$01 Tile: #N(#PEEK(#PC)).
L $AFF0,$02,$06
  $AFFC,$08 #UDG(#PC)
L $AFFC,$08,$06

b $B02C Graphics: Yellow Door
@ $B02C label=Graphics_Yellow_Door
D $B02C Nothing in the game draws this picture. It is a yellow version of
. #R$FDAC.
N $B02C #PICTURE($B02C)
  $B02C,$01 Width: #N(#PEEK(#PC)) bytes.
  $B02D,$01 Height: #N(#PEEK(#PC)) rows.
  $B02E,$01 #CELLCOLOUR(#PEEK(#PC))
  $B02F,$01 Tile: #N(#PEEK(#PC)).
L $B02E,$02,$1C
  $B066,$08 #UDG(#PC)
L $B066,$08,$0B

b $B0BE Graphics: Street Wall Edge
@ $B0BE label=Graphics_Street_Wall_Edge
N $B0BE #PICTURE($B0BE)
  $B0BE,$01 Width: #N(#PEEK(#PC)) bytes.
  $B0BF,$01 Height: #N(#PEEK(#PC)) rows.
  $B0C0,$01 #CELLCOLOUR(#PEEK(#PC))
  $B0C1,$01 Tile: #N(#PEEK(#PC)).
L $B0C0,$02,$0F
  $B0DE,$08 #UDG(#PC)
L $B0DE,$08,$02

b $B0EE Graphics: Dustbin
@ $B0EE label=Graphics_Dustbin
N $B0EE #PICTURE($B0EE)
  $B0EE,$01 Width: #N(#PEEK(#PC)) bytes.
  $B0EF,$01 Height: #N(#PEEK(#PC)) rows.
  $B0F0,$01 #CELLCOLOUR(#PEEK(#PC))
  $B0F1,$01 Tile: #N(#PEEK(#PC)).
L $B0F0,$02,$18
  $B120,$08 #UDG(#PC)
L $B120,$08,$18

b $B1E0 Graphics: Notary Doorway
@ $B1E0 label=Graphics_Notary_Doorway
N $B1E0 #PICTURE($B1E0)
  $B1E0,$01 Width: #N(#PEEK(#PC)) bytes.
  $B1E1,$01 Height: #N(#PEEK(#PC)) rows.
  $B1E2,$01 #CELLCOLOUR(#PEEK(#PC))
  $B1E3,$01 Tile: #N(#PEEK(#PC)).
L $B1E2,$02,$60
  $B2A2,$08 #UDG(#PC)
L $B2A2,$08,$19

b $B36A Graphics: Stone Wall
@ $B36A label=Graphics_Stone_Wall
N $B36A #PICTURE($B36A)
  $B36A,$01 Width: #N(#PEEK(#PC)) bytes.
  $B36B,$01 Height: #N(#PEEK(#PC)) rows.
  $B36C,$01 #CELLCOLOUR(#PEEK(#PC))
  $B36D,$01 Tile: #N(#PEEK(#PC)).
L $B36C,$02,$08
  $B37C,$08 #UDG(#PC)
L $B37C,$08,$08

b $B3BC Graphics: Bank Sign
@ $B3BC label=Graphics_Bank_Sign
N $B3BC #PICTURE($B3BC)
  $B3BC,$01 Width: #N(#PEEK(#PC)) bytes.
  $B3BD,$01 Height: #N(#PEEK(#PC)) rows.
  $B3BE,$01 #CELLCOLOUR(#PEEK(#PC))
  $B3BF,$01 Tile: #N(#PEEK(#PC)).
L $B3BE,$02,$06
  $B3CA,$08 #UDG(#PC)
L $B3CA,$08,$06

b $B3FA Graphics: Street Grating
@ $B3FA label=Graphics_Street_Grating
N $B3FA #PICTURE($B3FA)
  $B3FA,$01 Width: #N(#PEEK(#PC)) bytes.
  $B3FB,$01 Height: #N(#PEEK(#PC)) rows.
  $B3FC,$01 #CELLCOLOUR(#PEEK(#PC))
  $B3FD,$01 Tile: #N(#PEEK(#PC)).
L $B3FC,$02,$08
  $B40C,$08 #UDG(#PC)
L $B40C,$08,$06

b $B43C Graphics: Bank Door Bottom
@ $B43C label=Graphics_Bank_Door_Bottom
N $B43C #PICTURE($B43C)
  $B43C,$01 Width: #N(#PEEK(#PC)) bytes.
  $B43D,$01 Height: #N(#PEEK(#PC)) rows.
  $B43E,$01 #CELLCOLOUR(#PEEK(#PC))
  $B43F,$01 Tile: #N(#PEEK(#PC)).
L $B43E,$02,$09
  $B450,$08 #UDG(#PC)
L $B450,$08,$05

b $B478 Graphics: Bank Door
@ $B478 label=Graphics_Bank_Door
N $B478 #PICTURE($B478)
  $B478,$01 Width: #N(#PEEK(#PC)) bytes.
  $B479,$01 Height: #N(#PEEK(#PC)) rows.
  $B47A,$01 #CELLCOLOUR(#PEEK(#PC))
  $B47B,$01 Tile: #N(#PEEK(#PC)).
L $B47A,$02,$4B
  $B510,$08 #UDG(#PC)
L $B510,$08,$1C

b $B5F0 Graphics: Gunshot
@ $B5F0 label=Graphics_Gunshot
N $B5F0 #PICTURE($B5F0)
  $B5F0,$01 Width: #N(#PEEK(#PC)) bytes.
  $B5F1,$01 Height: #N(#PEEK(#PC)) rows.
  $B5F2,$01 #CELLCOLOUR(#PEEK(#PC))
  $B5F3,$01 Tile: #N(#PEEK(#PC)).
L $B5F2,$02,$28
  $B642,$08 #UDG(#PC)
L $B642,$08,$21

b $B74A Graphics: Gun Hand Bottom
@ $B74A label=Graphics_Gun_Hand_Bottom
N $B74A #PICTURE($B74A)
  $B74A,$01 Width: #N(#PEEK(#PC)) bytes.
  $B74B,$01 Height: #N(#PEEK(#PC)) rows.
  $B74C,$01 #CELLCOLOUR(#PEEK(#PC))
  $B74D,$01 Tile: #N(#PEEK(#PC)).
L $B74C,$02,$0A
  $B760,$08 #UDG(#PC)
L $B760,$08,$0A

b $B7B0 Graphics: Gun Hand Top
@ $B7B0 label=Graphics_Gun_Hand_Top
N $B7B0 #PICTURE($B7B0)
  $B7B0,$01 Width: #N(#PEEK(#PC)) bytes.
  $B7B1,$01 Height: #N(#PEEK(#PC)) rows.
  $B7B2,$01 #CELLCOLOUR(#PEEK(#PC))
  $B7B3,$01 Tile: #N(#PEEK(#PC)).
L $B7B2,$02,$0E
  $B7CE,$08 #UDG(#PC)
L $B7CE,$08,$0E

b $B83E Graphics: Gun Muzzle
@ $B83E label=Graphics_Gun_Muzzle
N $B83E #PICTURE($B83E)
  $B83E,$01 Width: #N(#PEEK(#PC)) bytes.
  $B83F,$01 Height: #N(#PEEK(#PC)) rows.
  $B840,$01 #CELLCOLOUR(#PEEK(#PC))
  $B841,$01 Tile: #N(#PEEK(#PC)).
L $B840,$02,$06
  $B84C,$08 #UDG(#PC)
L $B84C,$08,$06

b $B87C Graphics: Gun Cylinder
@ $B87C label=Graphics_Gun_Cylinder
N $B87C #PICTURE($B87C)
  $B87C,$01 Width: #N(#PEEK(#PC)) bytes.
  $B87D,$01 Height: #N(#PEEK(#PC)) rows.
  $B87E,$01 #CELLCOLOUR(#PEEK(#PC))
  $B87F,$01 Tile: #N(#PEEK(#PC)).
L $B87E,$02,$0F
  $B89C,$08 #UDG(#PC)
L $B89C,$08,$0F

b $B914 Graphics: Loan Desk Panel Right Edge
@ $B914 label=Graphics_Loan_Desk_Panel_Right_Edge
N $B914 #PICTURE($B914)
  $B914,$01 Width: #N(#PEEK(#PC)) bytes.
  $B915,$01 Height: #N(#PEEK(#PC)) rows.
  $B916,$01 #CELLCOLOUR(#PEEK(#PC))
  $B917,$01 Tile: #N(#PEEK(#PC)).
L $B916,$02,$04
  $B91E,$08 #UDG(#PC)

b $B926 Graphics: Loan Desk Panel Left Edge
@ $B926 label=Graphics_Loan_Desk_Panel_Left_Edge
N $B926 #PICTURE($B926)
  $B926,$01 Width: #N(#PEEK(#PC)) bytes.
  $B927,$01 Height: #N(#PEEK(#PC)) rows.
  $B928,$01 #CELLCOLOUR(#PEEK(#PC))
  $B929,$01 Tile: #N(#PEEK(#PC)).
L $B928,$02,$04
  $B930,$08 #UDG(#PC)

b $B938 Graphics: Loan Desk Panel Top
@ $B938 label=Graphics_Loan_Desk_Panel_Top
N $B938 #PICTURE($B938)
  $B938,$01 Width: #N(#PEEK(#PC)) bytes.
  $B939,$01 Height: #N(#PEEK(#PC)) rows.
  $B93A,$01 #CELLCOLOUR(#PEEK(#PC))
  $B93B,$01 Tile: #N(#PEEK(#PC)).
L $B93A,$02,$0C
  $B952,$08 #UDG(#PC)
L $B952,$08,$03

b $B96A Graphics: Loan Shark First Mouth
@ $B96A label=Graphics_Loan_Shark_First_Mouth
N $B96A #PICTURE($B96A)
  $B96A,$01 Width: #N(#PEEK(#PC)) bytes.
  $B96B,$01 Height: #N(#PEEK(#PC)) rows.
  $B96C,$01 #CELLCOLOUR(#PEEK(#PC))
  $B96D,$01 Tile: #N(#PEEK(#PC)).
L $B96C,$02,$03
  $B972,$08 #UDG(#PC)
L $B972,$08,$03

b $B98A Graphics: Loan Shark Second Mouth
@ $B98A label=Graphics_Loan_Shark_Second_Mouth
N $B98A #PICTURE($B98A)
  $B98A,$01 Width: #N(#PEEK(#PC)) bytes.
  $B98B,$01 Height: #N(#PEEK(#PC)) rows.
  $B98C,$01 #CELLCOLOUR(#PEEK(#PC))
  $B98D,$01 Tile: #N(#PEEK(#PC)).
L $B98C,$02,$03
  $B992,$08 #UDG(#PC)
L $B992,$08,$03

b $B9AA Graphics: Loan Shark Third Mouth
@ $B9AA label=Graphics_Loan_Shark_Third_Mouth
N $B9AA #PICTURE($B9AA)
  $B9AA,$01 Width: #N(#PEEK(#PC)) bytes.
  $B9AB,$01 Height: #N(#PEEK(#PC)) rows.
  $B9AC,$01 #CELLCOLOUR(#PEEK(#PC))
  $B9AD,$01 Tile: #N(#PEEK(#PC)).
L $B9AC,$02,$03
  $B9B2,$08 #UDG(#PC)
L $B9B2,$08,$03

b $B9CA Graphics: Gun Case Bottom
@ $B9CA label=Graphics_Gun_Case_Bottom
N $B9CA #PICTURE($B9CA)
  $B9CA,$01 Width: #N(#PEEK(#PC)) bytes.
  $B9CB,$01 Height: #N(#PEEK(#PC)) rows.
  $B9CC,$01 #CELLCOLOUR(#PEEK(#PC))
  $B9CD,$01 Tile: #N(#PEEK(#PC)).
L $B9CC,$02,$08
  $B9DC,$08 #UDG(#PC)
L $B9DC,$08,$03

b $B9F4 Graphics: Gun Case Right Edge
@ $B9F4 label=Graphics_Gun_Case_Right_Edge
N $B9F4 #PICTURE($B9F4)
  $B9F4,$01 Width: #N(#PEEK(#PC)) bytes.
  $B9F5,$01 Height: #N(#PEEK(#PC)) rows.
  $B9F6,$01 #CELLCOLOUR(#PEEK(#PC))
  $B9F7,$01 Tile: #N(#PEEK(#PC)).
L $B9F6,$02,$04
  $B9FE,$08 #UDG(#PC)

b $BA06 Graphics: Gun Case Left Edge
@ $BA06 label=Graphics_Gun_Case_Left_Edge
N $BA06 #PICTURE($BA06)
  $BA06,$01 Width: #N(#PEEK(#PC)) bytes.
  $BA07,$01 Height: #N(#PEEK(#PC)) rows.
  $BA08,$01 #CELLCOLOUR(#PEEK(#PC))
  $BA09,$01 Tile: #N(#PEEK(#PC)).
L $BA08,$02,$04
  $BA10,$08 #UDG(#PC)

b $BA18 Graphics: Gun Case Top
@ $BA18 label=Graphics_Gun_Case_Top
N $BA18 #PICTURE($BA18)
  $BA18,$01 Width: #N(#PEEK(#PC)) bytes.
  $BA19,$01 Height: #N(#PEEK(#PC)) rows.
  $BA1A,$01 #CELLCOLOUR(#PEEK(#PC))
  $BA1B,$01 Tile: #N(#PEEK(#PC)).
L $BA1A,$02,$08
  $BA2A,$08 #UDG(#PC)
L $BA2A,$08,$03

b $BA42 Graphics: Gun
@ $BA42 label=Graphics_Gun
N $BA42 #PICTURE($BA42)
  $BA42,$01 Width: #N(#PEEK(#PC)) bytes.
  $BA43,$01 Height: #N(#PEEK(#PC)) rows.
  $BA44,$01 #CELLCOLOUR(#PEEK(#PC))
  $BA45,$01 Tile: #N(#PEEK(#PC)).
L $BA44,$02,$18
  $BA74,$08 #UDG(#PC)
L $BA74,$08,$11

b $BAFC Graphics: Bullet
@ $BAFC label=Graphics_Bullet
N $BAFC #PICTURE($BAFC)
  $BAFC,$01 Width: #N(#PEEK(#PC)) bytes.
  $BAFD,$01 Height: #N(#PEEK(#PC)) rows.
  $BAFE,$01 #CELLCOLOUR(#PEEK(#PC))
  $BAFF,$01 Tile: #N(#PEEK(#PC)).
  $BB00,$08 #UDG(#PC)

b $BB08 Graphics: Loan Shark Body
@ $BB08 label=Graphics_Loan_Shark_Body
N $BB08 #PICTURE($BB08)
  $BB08,$01 Width: #N(#PEEK(#PC)) bytes.
  $BB09,$01 Height: #N(#PEEK(#PC)) rows.
  $BB0A,$01 #CELLCOLOUR(#PEEK(#PC))
  $BB0B,$01 Tile: #N(#PEEK(#PC)).
L $BB0A,$02,$48
  $BB9A,$08 #UDG(#PC)
L $BB9A,$08,$3D

b $BD82 Graphics: Loan Shark Face
@ $BD82 label=Graphics_Loan_Shark_Face
N $BD82 #PICTURE($BD82)
  $BD82,$01 Width: #N(#PEEK(#PC)) bytes.
  $BD83,$01 Height: #N(#PEEK(#PC)) rows.
  $BD84,$01 #CELLCOLOUR(#PEEK(#PC))
  $BD85,$01 Tile: #N(#PEEK(#PC)).
L $BD84,$02,$4D
  $BE1E,$08 #UDG(#PC)
L $BE1E,$08,$34

b $BFBE Graphics: Loan Desk Dial
@ $BFBE label=Graphics_Loan_Desk_Dial
N $BFBE #PICTURE($BFBE)
  $BFBE,$01 Width: #N(#PEEK(#PC)) bytes.
  $BFBF,$01 Height: #N(#PEEK(#PC)) rows.
  $BFC0,$01 #CELLCOLOUR(#PEEK(#PC))
  $BFC1,$01 Tile: #N(#PEEK(#PC)).
L $BFC0,$02,$02
  $BFC4,$08 #UDG(#PC)
L $BFC4,$08,$02

b $BFD4 Graphics: Loan Desk Badge
@ $BFD4 label=Graphics_Loan_Desk_Badge
N $BFD4 #PICTURE($BFD4)
  $BFD4,$01 Width: #N(#PEEK(#PC)) bytes.
  $BFD5,$01 Height: #N(#PEEK(#PC)) rows.
  $BFD6,$01 #CELLCOLOUR(#PEEK(#PC))
  $BFD7,$01 Tile: #N(#PEEK(#PC)).
L $BFD6,$02,$08
  $BFE6,$08 #UDG(#PC)
L $BFE6,$08,$08

b $C026 Graphics: Loan Desk Right Corner
@ $C026 label=Graphics_Loan_Desk_Right_Corner
N $C026 #PICTURE($C026)
  $C026,$01 Width: #N(#PEEK(#PC)) bytes.
  $C027,$01 Height: #N(#PEEK(#PC)) rows.
  $C028,$01 #CELLCOLOUR(#PEEK(#PC))
  $C029,$01 Tile: #N(#PEEK(#PC)).
L $C028,$02,$04
  $C030,$08 #UDG(#PC)
L $C030,$08,$04

b $C050 Graphics: Loan Desk Left Corner
@ $C050 label=Graphics_Loan_Desk_Left_Corner
N $C050 #PICTURE($C050)
  $C050,$01 Width: #N(#PEEK(#PC)) bytes.
  $C051,$01 Height: #N(#PEEK(#PC)) rows.
  $C052,$01 #CELLCOLOUR(#PEEK(#PC))
  $C053,$01 Tile: #N(#PEEK(#PC)).
  $C054,$08 #UDG(#PC)

b $C05C Graphics: Wood Panel
@ $C05C label=Graphics_Wood_Panel
N $C05C #PICTURE($C05C)
  $C05C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C05D,$01 Height: #N(#PEEK(#PC)) rows.
  $C05E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C05F,$01 Tile: #N(#PEEK(#PC)).
L $C05E,$02,$15
  $C088,$08 #UDG(#PC)
L $C088,$08,$0C

b $C0E8 Graphics: Narrow Green Binder
@ $C0E8 label=Graphics_Narrow_Green_Binder
N $C0E8 #PICTURE($C0E8)
  $C0E8,$01 Width: #N(#PEEK(#PC)) bytes.
  $C0E9,$01 Height: #N(#PEEK(#PC)) rows.
  $C0EA,$01 #CELLCOLOUR(#PEEK(#PC))
  $C0EB,$01 Tile: #N(#PEEK(#PC)).
L $C0EA,$02,$0A
  $C0FE,$08 #UDG(#PC)
L $C0FE,$08,$07

b $C136 Graphics: Green Binder
@ $C136 label=Graphics_Green_Binder
N $C136 #PICTURE($C136)
  $C136,$01 Width: #N(#PEEK(#PC)) bytes.
  $C137,$01 Height: #N(#PEEK(#PC)) rows.
  $C138,$01 #CELLCOLOUR(#PEEK(#PC))
  $C139,$01 Tile: #N(#PEEK(#PC)).
L $C138,$02,$0F
  $C156,$08 #UDG(#PC)
L $C156,$08,$09

b $C19E Graphics: Cash Flow Chart
@ $C19E label=Graphics_Cash_Flow_Chart
N $C19E #PICTURE($C19E)
  $C19E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C19F,$01 Height: #N(#PEEK(#PC)) rows.
  $C1A0,$01 #CELLCOLOUR(#PEEK(#PC))
  $C1A1,$01 Tile: #N(#PEEK(#PC)).
L $C1A0,$02,$30
  $C200,$08 #UDG(#PC)
L $C200,$08,$1C

b $C2E0 Graphics: Barmaid First Mouth
@ $C2E0 label=Graphics_Barmaid_First_Mouth
N $C2E0 #PICTURE($C2E0)
  $C2E0,$01 Width: #N(#PEEK(#PC)) bytes.
  $C2E1,$01 Height: #N(#PEEK(#PC)) rows.
  $C2E2,$01 #CELLCOLOUR(#PEEK(#PC))
  $C2E3,$01 Tile: #N(#PEEK(#PC)).
L $C2E2,$02,$06
  $C2EE,$08 #UDG(#PC)
L $C2EE,$08,$06

b $C31E Graphics: Barmaid Second Mouth
@ $C31E label=Graphics_Barmaid_Second_Mouth
N $C31E #PICTURE($C31E)
  $C31E,$01 Width: #N(#PEEK(#PC)) bytes.
  $C31F,$01 Height: #N(#PEEK(#PC)) rows.
  $C320,$01 #CELLCOLOUR(#PEEK(#PC))
  $C321,$01 Tile: #N(#PEEK(#PC)).
L $C320,$02,$06
  $C32C,$08 #UDG(#PC)
L $C32C,$08,$06

b $C35C Graphics: Barmaid Third Mouth
@ $C35C label=Graphics_Barmaid_Third_Mouth
N $C35C #PICTURE($C35C)
  $C35C,$01 Width: #N(#PEEK(#PC)) bytes.
  $C35D,$01 Height: #N(#PEEK(#PC)) rows.
  $C35E,$01 #CELLCOLOUR(#PEEK(#PC))
  $C35F,$01 Tile: #N(#PEEK(#PC)).
L $C35E,$02,$06
  $C36A,$08 #UDG(#PC)
L $C36A,$08,$06

b $C39A Graphics: Notary First Eyes
@ $C39A label=Graphics_Notary_First_Eyes
N $C39A #PICTURE($C39A)
  $C39A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C39B,$01 Height: #N(#PEEK(#PC)) rows.
  $C39C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C39D,$01 Tile: #N(#PEEK(#PC)).
L $C39C,$02,$03
  $C3A2,$08 #UDG(#PC)
L $C3A2,$08,$03

b $C3BA Graphics: Notary Second Eyes
@ $C3BA label=Graphics_Notary_Second_Eyes
N $C3BA #PICTURE($C3BA)
  $C3BA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C3BB,$01 Height: #N(#PEEK(#PC)) rows.
  $C3BC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C3BD,$01 Tile: #N(#PEEK(#PC)).
L $C3BC,$02,$03
  $C3C2,$08 #UDG(#PC)
L $C3C2,$08,$03

b $C3DA Graphics: Notary Third Eyes
@ $C3DA label=Graphics_Notary_Third_Eyes
N $C3DA #PICTURE($C3DA)
  $C3DA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C3DB,$01 Height: #N(#PEEK(#PC)) rows.
  $C3DC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C3DD,$01 Tile: #N(#PEEK(#PC)).
L $C3DC,$02,$03
  $C3E2,$08 #UDG(#PC)
L $C3E2,$08,$03

b $C3FA Graphics: Duffel Bag Bottom
@ $C3FA label=Graphics_Duffel_Bag_Bottom
N $C3FA #PICTURE($C3FA)
  $C3FA,$01 Width: #N(#PEEK(#PC)) bytes.
  $C3FB,$01 Height: #N(#PEEK(#PC)) rows.
  $C3FC,$01 #CELLCOLOUR(#PEEK(#PC))
  $C3FD,$01 Tile: #N(#PEEK(#PC)).
L $C3FC,$02,$0B
  $C412,$08 #UDG(#PC)
L $C412,$08,$09

b $C45A Graphics: Duffel Bag Handle
@ $C45A label=Graphics_Duffel_Bag_Handle
N $C45A #PICTURE($C45A)
  $C45A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C45B,$01 Height: #N(#PEEK(#PC)) rows.
  $C45C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C45D,$01 Tile: #N(#PEEK(#PC)).
L $C45C,$02,$2D
  $C4B6,$08 #UDG(#PC)
L $C4B6,$08,$2A

b $C606 Graphics: Duffel Bag Side
@ $C606 label=Graphics_Duffel_Bag_Side
N $C606 #PICTURE($C606)
  $C606,$01 Width: #N(#PEEK(#PC)) bytes.
  $C607,$01 Height: #N(#PEEK(#PC)) rows.
  $C608,$01 #CELLCOLOUR(#PEEK(#PC))
  $C609,$01 Tile: #N(#PEEK(#PC)).
L $C608,$02,$0F
  $C626,$08 #UDG(#PC)
L $C626,$08,$02

b $C636 Graphics: Duffel Bag Top
@ $C636 label=Graphics_Duffel_Bag_Top
N $C636 #PICTURE($C636)
  $C636,$01 Width: #N(#PEEK(#PC)) bytes.
  $C637,$01 Height: #N(#PEEK(#PC)) rows.
  $C638,$01 #CELLCOLOUR(#PEEK(#PC))
  $C639,$01 Tile: #N(#PEEK(#PC)).
L $C638,$02,$16
  $C664,$08 #UDG(#PC)
L $C664,$08,$12

b $C6F4 Graphics: Passport
@ $C6F4 label=Graphics_Passport
N $C6F4 #PICTURE($C6F4)
  $C6F4,$01 Width: #N(#PEEK(#PC)) bytes.
  $C6F5,$01 Height: #N(#PEEK(#PC)) rows.
  $C6F6,$01 #CELLCOLOUR(#PEEK(#PC))
  $C6F7,$01 Tile: #N(#PEEK(#PC)).
L $C6F6,$02,$06
  $C702,$08 #UDG(#PC)
L $C702,$08,$06

b $C732 Graphics: Watch
@ $C732 label=Graphics_Watch
N $C732 #PICTURE($C732)
  $C732,$01 Width: #N(#PEEK(#PC)) bytes.
  $C733,$01 Height: #N(#PEEK(#PC)) rows.
  $C734,$01 #CELLCOLOUR(#PEEK(#PC))
  $C735,$01 Tile: #N(#PEEK(#PC)).
L $C734,$02,$03
  $C73A,$08 #UDG(#PC)
L $C73A,$08,$02

b $C74A Graphics: Notary First Mouth
@ $C74A label=Graphics_Notary_First_Mouth
N $C74A #PICTURE($C74A)
  $C74A,$01 Width: #N(#PEEK(#PC)) bytes.
  $C74B,$01 Height: #N(#PEEK(#PC)) rows.
  $C74C,$01 #CELLCOLOUR(#PEEK(#PC))
  $C74D,$01 Tile: #N(#PEEK(#PC)).
L $C74C,$02,$06
  $C758,$08 #UDG(#PC)
L $C758,$08,$05

b $C780 Graphics: Notary Second Mouth
@ $C780 label=Graphics_Notary_Second_Mouth
N $C780 #PICTURE($C780)
  $C780,$01 Width: #N(#PEEK(#PC)) bytes.
  $C781,$01 Height: #N(#PEEK(#PC)) rows.
  $C782,$01 #CELLCOLOUR(#PEEK(#PC))
  $C783,$01 Tile: #N(#PEEK(#PC)).
L $C782,$02,$06
  $C78E,$08 #UDG(#PC)
L $C78E,$08,$06

b $C7BE Graphics: Notary Body
@ $C7BE label=Graphics_Notary_Body
N $C7BE #PICTURE($C7BE)
  $C7BE,$01 Width: #N(#PEEK(#PC)) bytes.
  $C7BF,$01 Height: #N(#PEEK(#PC)) rows.
  $C7C0,$01 #CELLCOLOUR(#PEEK(#PC))
  $C7C1,$01 Tile: #N(#PEEK(#PC)).
L $C7C0,$02,$40
  $C840,$08 #UDG(#PC)
L $C840,$08,$39

b $CA08 Graphics: Notary Face
@ $CA08 label=Graphics_Notary_Face
N $CA08 #PICTURE($CA08)
  $CA08,$01 Width: #N(#PEEK(#PC)) bytes.
  $CA09,$01 Height: #N(#PEEK(#PC)) rows.
  $CA0A,$01 #CELLCOLOUR(#PEEK(#PC))
  $CA0B,$01 Tile: #N(#PEEK(#PC)).
L $CA0A,$02,$50
  $CAAA,$08 #UDG(#PC)
L $CAAA,$08,$2F

b $CC22 Graphics: Notary Floor
@ $CC22 label=Graphics_Notary_Floor
N $CC22 #PICTURE($CC22)
  $CC22,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC23,$01 Height: #N(#PEEK(#PC)) rows.
  $CC24,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC25,$01 Tile: #N(#PEEK(#PC)).
L $CC24,$02,$10
  $CC44,$08 #UDG(#PC)

b $CC4C Graphics: Notary Shelf
@ $CC4C label=Graphics_Notary_Shelf
N $CC4C #PICTURE($CC4C)
  $CC4C,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC4D,$01 Height: #N(#PEEK(#PC)) rows.
  $CC4E,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC4F,$01 Tile: #N(#PEEK(#PC)).
L $CC4E,$02,$12
  $CC72,$08 #UDG(#PC)

b $CC7A Graphics: Blue Binder
@ $CC7A label=Graphics_Blue_Binder
N $CC7A #PICTURE($CC7A)
  $CC7A,$01 Width: #N(#PEEK(#PC)) bytes.
  $CC7B,$01 Height: #N(#PEEK(#PC)) rows.
  $CC7C,$01 #CELLCOLOUR(#PEEK(#PC))
  $CC7D,$01 Tile: #N(#PEEK(#PC)).
L $CC7C,$02,$0F
  $CC9A,$08 #UDG(#PC)
L $CC9A,$08,$0B

b $CCF2 Graphics: Yellow Statuette
@ $CCF2 label=Graphics_Yellow_Statuette
N $CCF2 #PICTURE($CCF2)
  $CCF2,$01 Width: #N(#PEEK(#PC)) bytes.
  $CCF3,$01 Height: #N(#PEEK(#PC)) rows.
  $CCF4,$01 #CELLCOLOUR(#PEEK(#PC))
  $CCF5,$01 Tile: #N(#PEEK(#PC)).
L $CCF4,$02,$09
  $CD06,$08 #UDG(#PC)
L $CD06,$08,$09

b $CD4E Graphics: Green Statuette
@ $CD4E label=Graphics_Green_Statuette
N $CD4E #PICTURE($CD4E)
  $CD4E,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD4F,$01 Height: #N(#PEEK(#PC)) rows.
  $CD50,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD51,$01 Tile: #N(#PEEK(#PC)).
L $CD50,$02,$09
  $CD62,$08 #UDG(#PC)
L $CD62,$08,$07

b $CD9A Graphics: Elephant
@ $CD9A label=Graphics_Elephant
N $CD9A #PICTURE($CD9A)
  $CD9A,$01 Width: #N(#PEEK(#PC)) bytes.
  $CD9B,$01 Height: #N(#PEEK(#PC)) rows.
  $CD9C,$01 #CELLCOLOUR(#PEEK(#PC))
  $CD9D,$01 Tile: #N(#PEEK(#PC)).
L $CD9C,$02,$09
  $CDAE,$08 #UDG(#PC)
L $CDAE,$08,$09

b $CDF6 Graphics: Jewelled Box
@ $CDF6 label=Graphics_Jewelled_Box
N $CDF6 #PICTURE($CDF6)
  $CDF6,$01 Width: #N(#PEEK(#PC)) bytes.
  $CDF7,$01 Height: #N(#PEEK(#PC)) rows.
  $CDF8,$01 #CELLCOLOUR(#PEEK(#PC))
  $CDF9,$01 Tile: #N(#PEEK(#PC)).
L $CDF8,$02,$09
  $CE0A,$08 #UDG(#PC)
L $CE0A,$08,$09

b $CE52 Graphics: Roses
@ $CE52 label=Graphics_Roses
N $CE52 #PICTURE($CE52)
  $CE52,$01 Width: #N(#PEEK(#PC)) bytes.
  $CE53,$01 Height: #N(#PEEK(#PC)) rows.
  $CE54,$01 #CELLCOLOUR(#PEEK(#PC))
  $CE55,$01 Tile: #N(#PEEK(#PC)).
L $CE54,$02,$04
  $CE5C,$08 #UDG(#PC)
L $CE5C,$08,$04

b $CE7C Graphics: Coffin
@ $CE7C label=Graphics_Coffin
N $CE7C #PICTURE($CE7C)
  $CE7C,$01 Width: #N(#PEEK(#PC)) bytes.
  $CE7D,$01 Height: #N(#PEEK(#PC)) rows.
  $CE7E,$01 #CELLCOLOUR(#PEEK(#PC))
  $CE7F,$01 Tile: #N(#PEEK(#PC)).
L $CE7E,$02,$54
  $CF26,$08 #UDG(#PC)
L $CF26,$08,$28

b $D066 Graphics: Coffin Top
@ $D066 label=Graphics_Coffin_Top
N $D066 #PICTURE($D066)
  $D066,$01 Width: #N(#PEEK(#PC)) bytes.
  $D067,$01 Height: #N(#PEEK(#PC)) rows.
  $D068,$01 #CELLCOLOUR(#PEEK(#PC))
  $D069,$01 Tile: #N(#PEEK(#PC)).
L $D068,$02,$0E
  $D084,$08 #UDG(#PC)
L $D084,$08,$0B

b $D0DC Graphics: Cross
@ $D0DC label=Graphics_Cross
N $D0DC #PICTURE($D0DC)
  $D0DC,$01 Width: #N(#PEEK(#PC)) bytes.
  $D0DD,$01 Height: #N(#PEEK(#PC)) rows.
  $D0DE,$01 #CELLCOLOUR(#PEEK(#PC))
  $D0DF,$01 Tile: #N(#PEEK(#PC)).
L $D0DE,$02,$14
  $D106,$08 #UDG(#PC)
L $D106,$08,$05

b $D12E Graphics: Grass
@ $D12E label=Graphics_Grass
N $D12E #PICTURE($D12E)
  $D12E,$01 Width: #N(#PEEK(#PC)) bytes.
  $D12F,$01 Height: #N(#PEEK(#PC)) rows.
  $D130,$01 #CELLCOLOUR(#PEEK(#PC))
  $D131,$01 Tile: #N(#PEEK(#PC)).
L $D130,$02,$07
  $D13E,$08 #UDG(#PC)
L $D13E,$08,$05

b $D166 Graphics: Dancer Sixth Pose
@ $D166 label=Graphics_Dancer_Sixth_Pose
N $D166 #PICTURE($D166)
  $D166,$01 Width: #N(#PEEK(#PC)) bytes.
  $D167,$01 Height: #N(#PEEK(#PC)) rows.
  $D168,$01 #CELLCOLOUR(#PEEK(#PC))
  $D169,$01 Tile: #N(#PEEK(#PC)).
L $D168,$02,$1C
  $D1A0,$08 #UDG(#PC)
L $D1A0,$08,$13

b $D238 Graphics: Dancer Fifth Pose
@ $D238 label=Graphics_Dancer_Fifth_Pose
N $D238 #PICTURE($D238)
  $D238,$01 Width: #N(#PEEK(#PC)) bytes.
  $D239,$01 Height: #N(#PEEK(#PC)) rows.
  $D23A,$01 #CELLCOLOUR(#PEEK(#PC))
  $D23B,$01 Tile: #N(#PEEK(#PC)).
L $D23A,$02,$1C
  $D272,$08 #UDG(#PC)
L $D272,$08,$12

b $D302 Graphics: Dancer Fourth Pose
@ $D302 label=Graphics_Dancer_Fourth_Pose
N $D302 #PICTURE($D302)
  $D302,$01 Width: #N(#PEEK(#PC)) bytes.
  $D303,$01 Height: #N(#PEEK(#PC)) rows.
  $D304,$01 #CELLCOLOUR(#PEEK(#PC))
  $D305,$01 Tile: #N(#PEEK(#PC)).
L $D304,$02,$1C
  $D33C,$08 #UDG(#PC)
L $D33C,$08,$12

b $D3CC Graphics: Dancer Third Pose
@ $D3CC label=Graphics_Dancer_Third_Pose
N $D3CC #PICTURE($D3CC)
  $D3CC,$01 Width: #N(#PEEK(#PC)) bytes.
  $D3CD,$01 Height: #N(#PEEK(#PC)) rows.
  $D3CE,$01 #CELLCOLOUR(#PEEK(#PC))
  $D3CF,$01 Tile: #N(#PEEK(#PC)).
L $D3CE,$02,$1C
  $D406,$08 #UDG(#PC)
L $D406,$08,$12

b $D496 Graphics: Dancer Second Pose
@ $D496 label=Graphics_Dancer_Second_Pose
N $D496 #PICTURE($D496)
  $D496,$01 Width: #N(#PEEK(#PC)) bytes.
  $D497,$01 Height: #N(#PEEK(#PC)) rows.
  $D498,$01 #CELLCOLOUR(#PEEK(#PC))
  $D499,$01 Tile: #N(#PEEK(#PC)).
L $D498,$02,$1C
  $D4D0,$08 #UDG(#PC)
L $D4D0,$08,$12

b $D560 Graphics: Dancer First Pose
@ $D560 label=Graphics_Dancer_First_Pose
N $D560 #PICTURE($D560)
  $D560,$01 Width: #N(#PEEK(#PC)) bytes.
  $D561,$01 Height: #N(#PEEK(#PC)) rows.
  $D562,$01 #CELLCOLOUR(#PEEK(#PC))
  $D563,$01 Tile: #N(#PEEK(#PC)).
L $D562,$02,$1C
  $D59A,$08 #UDG(#PC)
L $D59A,$08,$12

b $D62A Graphics: Barmaid
@ $D62A label=Graphics_Barmaid
N $D62A #PICTURE($D62A)
  $D62A,$01 Width: #N(#PEEK(#PC)) bytes.
  $D62B,$01 Height: #N(#PEEK(#PC)) rows.
  $D62C,$01 #CELLCOLOUR(#PEEK(#PC))
  $D62D,$01 Tile: #N(#PEEK(#PC)).
L $D62C,$02,$80
  $D72C,$08 #UDG(#PC)
L $D72C,$08,$60

b $DA2C Graphics: Wall Strip
@ $DA2C label=Graphics_Wall_Strip
D $DA2C Nothing in the game draws this picture.
N $DA2C #PICTURE($DA2C)
  $DA2C,$01 Width: #N(#PEEK(#PC)) bytes.
  $DA2D,$01 Height: #N(#PEEK(#PC)) rows.
  $DA2E,$01 #CELLCOLOUR(#PEEK(#PC))
  $DA2F,$01 Tile: #N(#PEEK(#PC)).
L $DA2E,$02,$10
  $DA4E,$08 #UDG(#PC)

b $DA56 Graphics: Stage Curtain
@ $DA56 label=Graphics_Stage_Curtain
N $DA56 #PICTURE($DA56)
  $DA56,$01 Width: #N(#PEEK(#PC)) bytes.
  $DA57,$01 Height: #N(#PEEK(#PC)) rows.
  $DA58,$01 #CELLCOLOUR(#PEEK(#PC))
  $DA59,$01 Tile: #N(#PEEK(#PC)).
L $DA58,$02,$20
  $DA98,$08 #UDG(#PC)
L $DA98,$08,$15

b $DB40 Graphics: Strip Bar Stage
@ $DB40 label=Graphics_Strip_Bar_Stage
N $DB40 #PICTURE($DB40)
  $DB40,$01 Width: #N(#PEEK(#PC)) bytes.
  $DB41,$01 Height: #N(#PEEK(#PC)) rows.
  $DB42,$01 #CELLCOLOUR(#PEEK(#PC))
  $DB43,$01 Tile: #N(#PEEK(#PC)).
L $DB42,$02,$0100
  $DD42,$08 #UDG(#PC)
L $DD42,$08,$72

b $E0D2 Graphics: Cocktail Glass
@ $E0D2 label=Graphics_Cocktail_Glass
N $E0D2 #PICTURE($E0D2)
  $E0D2,$01 Width: #N(#PEEK(#PC)) bytes.
  $E0D3,$01 Height: #N(#PEEK(#PC)) rows.
  $E0D4,$01 #CELLCOLOUR(#PEEK(#PC))
  $E0D5,$01 Tile: #N(#PEEK(#PC)).
L $E0D4,$02,$06
  $E0E0,$08 #UDG(#PC)
L $E0E0,$08,$06

b $E110 Graphics: Exit Sign
@ $E110 label=Graphics_Exit_Sign
N $E110 #PICTURE($E110)
  $E110,$01 Width: #N(#PEEK(#PC)) bytes.
  $E111,$01 Height: #N(#PEEK(#PC)) rows.
  $E112,$01 #CELLCOLOUR(#PEEK(#PC))
  $E113,$01 Tile: #N(#PEEK(#PC)).
L $E112,$02,$09
  $E124,$08 #UDG(#PC)
L $E124,$08,$09

b $E16C Graphics: Las Vegas Map
@ $E16C label=Graphics_Las_Vegas_Map
N $E16C #PICTURE($E16C)
  $E16C,$01 Width: #N(#PEEK(#PC)) bytes.
  $E16D,$01 Height: #N(#PEEK(#PC)) rows.
  $E16E,$01 #CELLCOLOUR(#PEEK(#PC))
  $E16F,$01 Tile: #N(#PEEK(#PC)).
L $E16E,$02,$0214
  $E596,$08 #UDG(#PC)
L $E596,$08,$C9

b $EBDE Graphics: Blank Token
@ $EBDE label=Graphics_Blank_Token
N $EBDE #PICTURE($EBDE)
  $EBDE,$01 Width: #N(#PEEK(#PC)) bytes.
  $EBDF,$01 Height: #N(#PEEK(#PC)) rows.
  $EBE0,$01 #CELLCOLOUR(#PEEK(#PC))
  $EBE1,$01 Tile: #N(#PEEK(#PC)).
L $EBE0,$02,$02
  $EBE4,$08 #UDG(#PC)

b $EBEC Graphics: Blank Tray Token
@ $EBEC label=Graphics_Blank_Tray_Token
N $EBEC #PICTURE($EBEC)
  $EBEC,$01 Width: #N(#PEEK(#PC)) bytes.
  $EBED,$01 Height: #N(#PEEK(#PC)) rows.
  $EBEE,$01 #CELLCOLOUR(#PEEK(#PC))
  $EBEF,$01 Tile: #N(#PEEK(#PC)).
L $EBEE,$02,$04
  $EBF6,$08 #UDG(#PC)

b $EBFE Graphics: First Token
@ $EBFE label=Graphics_First_Token
D $EBFE Nothing in the game draws this picture.
N $EBFE #PICTURE($EBFE)
  $EBFE,$01 Width: #N(#PEEK(#PC)) bytes.
  $EBFF,$01 Height: #N(#PEEK(#PC)) rows.
  $EC00,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC01,$01 Tile: #N(#PEEK(#PC)).
L $EC00,$02,$04
  $EC08,$08 #UDG(#PC)
L $EC08,$08,$04

b $EC28 Graphics: Tray Token
@ $EC28 label=Graphics_Tray_Token
N $EC28 #PICTURE($EC28)
  $EC28,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC29,$01 Height: #N(#PEEK(#PC)) rows.
  $EC2A,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC2B,$01 Tile: #N(#PEEK(#PC)).
L $EC2A,$02,$02
  $EC2E,$08 #UDG(#PC)
L $EC2E,$08,$02

b $EC3E Graphics: Top Tray Token
@ $EC3E label=Graphics_Top_Tray_Token
N $EC3E #PICTURE($EC3E)
  $EC3E,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC3F,$01 Height: #N(#PEEK(#PC)) rows.
  $EC40,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC41,$01 Tile: #N(#PEEK(#PC)).
L $EC40,$02,$02
  $EC44,$08 #UDG(#PC)
L $EC44,$08,$02

b $EC54 Graphics: Large Dice Corner
@ $EC54 label=Graphics_Large_Dice_Corner
N $EC54 #PICTURE($EC54)
  $EC54,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC55,$01 Height: #N(#PEEK(#PC)) rows.
  $EC56,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC57,$01 Tile: #N(#PEEK(#PC)).
L $EC56,$02,$06
  $EC62,$08 #UDG(#PC)
L $EC62,$08,$06

b $EC92 Graphics: Large Dice Side
@ $EC92 label=Graphics_Large_Dice_Side
N $EC92 #PICTURE($EC92)
  $EC92,$01 Width: #N(#PEEK(#PC)) bytes.
  $EC93,$01 Height: #N(#PEEK(#PC)) rows.
  $EC94,$01 #CELLCOLOUR(#PEEK(#PC))
  $EC95,$01 Tile: #N(#PEEK(#PC)).
L $EC94,$02,$06
  $ECA0,$08 #UDG(#PC)
L $ECA0,$08,$06

b $ECD0 Graphics: Small Dice Corner
@ $ECD0 label=Graphics_Small_Dice_Corner
N $ECD0 #PICTURE($ECD0)
  $ECD0,$01 Width: #N(#PEEK(#PC)) bytes.
  $ECD1,$01 Height: #N(#PEEK(#PC)) rows.
  $ECD2,$01 #CELLCOLOUR(#PEEK(#PC))
  $ECD3,$01 Tile: #N(#PEEK(#PC)).
  $ECD4,$08 #UDG(#PC)

b $ECDC Graphics: Small Dice Side
@ $ECDC label=Graphics_Small_Dice_Side
N $ECDC #PICTURE($ECDC)
  $ECDC,$01 Width: #N(#PEEK(#PC)) bytes.
  $ECDD,$01 Height: #N(#PEEK(#PC)) rows.
  $ECDE,$01 #CELLCOLOUR(#PEEK(#PC))
  $ECDF,$01 Tile: #N(#PEEK(#PC)).
  $ECE0,$08 #UDG(#PC)

b $ECE8 Graphics: Croupier Hand Shaking
@ $ECE8 label=Graphics_Croupier_Hand_Shaking
N $ECE8 #PICTURE($ECE8)
  $ECE8,$01 Width: #N(#PEEK(#PC)) bytes.
  $ECE9,$01 Height: #N(#PEEK(#PC)) rows.
  $ECEA,$01 #CELLCOLOUR(#PEEK(#PC))
  $ECEB,$01 Tile: #N(#PEEK(#PC)).
L $ECEA,$02,$14
  $ED12,$08 #UDG(#PC)
L $ED12,$08,$14

b $EDB2 Graphics: Dice Six
@ $EDB2 label=Graphics_Dice_Six
N $EDB2 #PICTURE($EDB2)
  $EDB2,$01 Width: #N(#PEEK(#PC)) bytes.
  $EDB3,$01 Height: #N(#PEEK(#PC)) rows.
  $EDB4,$01 #CELLCOLOUR(#PEEK(#PC))
  $EDB5,$01 Tile: #N(#PEEK(#PC)).
L $EDB4,$02,$09
  $EDC6,$08 #UDG(#PC)
L $EDC6,$08,$09

b $EE0E Graphics: Dice Five
@ $EE0E label=Graphics_Dice_Five
N $EE0E #PICTURE($EE0E)
  $EE0E,$01 Width: #N(#PEEK(#PC)) bytes.
  $EE0F,$01 Height: #N(#PEEK(#PC)) rows.
  $EE10,$01 #CELLCOLOUR(#PEEK(#PC))
  $EE11,$01 Tile: #N(#PEEK(#PC)).
L $EE10,$02,$09
  $EE22,$08 #UDG(#PC)
L $EE22,$08,$09

b $EE6A Graphics: Dice Four
@ $EE6A label=Graphics_Dice_Four
N $EE6A #PICTURE($EE6A)
  $EE6A,$01 Width: #N(#PEEK(#PC)) bytes.
  $EE6B,$01 Height: #N(#PEEK(#PC)) rows.
  $EE6C,$01 #CELLCOLOUR(#PEEK(#PC))
  $EE6D,$01 Tile: #N(#PEEK(#PC)).
L $EE6C,$02,$09
  $EE7E,$08 #UDG(#PC)
L $EE7E,$08,$09

b $EEC6 Graphics: Dice Three
@ $EEC6 label=Graphics_Dice_Three
N $EEC6 #PICTURE($EEC6)
  $EEC6,$01 Width: #N(#PEEK(#PC)) bytes.
  $EEC7,$01 Height: #N(#PEEK(#PC)) rows.
  $EEC8,$01 #CELLCOLOUR(#PEEK(#PC))
  $EEC9,$01 Tile: #N(#PEEK(#PC)).
L $EEC8,$02,$09
  $EEDA,$08 #UDG(#PC)
L $EEDA,$08,$09

b $EF22 Graphics: Dice Two
@ $EF22 label=Graphics_Dice_Two
N $EF22 #PICTURE($EF22)
  $EF22,$01 Width: #N(#PEEK(#PC)) bytes.
  $EF23,$01 Height: #N(#PEEK(#PC)) rows.
  $EF24,$01 #CELLCOLOUR(#PEEK(#PC))
  $EF25,$01 Tile: #N(#PEEK(#PC)).
L $EF24,$02,$09
  $EF36,$08 #UDG(#PC)
L $EF36,$08,$09

b $EF7E Graphics: Dice One
@ $EF7E label=Graphics_Dice_One
N $EF7E #PICTURE($EF7E)
  $EF7E,$01 Width: #N(#PEEK(#PC)) bytes.
  $EF7F,$01 Height: #N(#PEEK(#PC)) rows.
  $EF80,$01 #CELLCOLOUR(#PEEK(#PC))
  $EF81,$01 Tile: #N(#PEEK(#PC)).
L $EF80,$02,$09
  $EF92,$08 #UDG(#PC)
L $EF92,$08,$09

b $EFDA Graphics: Croupier First Mouth
@ $EFDA label=Graphics_Croupier_First_Mouth
N $EFDA #PICTURE($EFDA)
  $EFDA,$01 Width: #N(#PEEK(#PC)) bytes.
  $EFDB,$01 Height: #N(#PEEK(#PC)) rows.
  $EFDC,$01 #CELLCOLOUR(#PEEK(#PC))
  $EFDD,$01 Tile: #N(#PEEK(#PC)).
L $EFDC,$02,$06
  $EFE8,$08 #UDG(#PC)
L $EFE8,$08,$06

b $F018 Graphics: Croupier Second Mouth
@ $F018 label=Graphics_Croupier_Second_Mouth
N $F018 #PICTURE($F018)
  $F018,$01 Width: #N(#PEEK(#PC)) bytes.
  $F019,$01 Height: #N(#PEEK(#PC)) rows.
  $F01A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F01B,$01 Tile: #N(#PEEK(#PC)).
L $F01A,$02,$06
  $F026,$08 #UDG(#PC)
L $F026,$08,$06

b $F056 Graphics: Croupier Third Mouth
@ $F056 label=Graphics_Croupier_Third_Mouth
N $F056 #PICTURE($F056)
  $F056,$01 Width: #N(#PEEK(#PC)) bytes.
  $F057,$01 Height: #N(#PEEK(#PC)) rows.
  $F058,$01 #CELLCOLOUR(#PEEK(#PC))
  $F059,$01 Tile: #N(#PEEK(#PC)).
L $F058,$02,$06
  $F064,$08 #UDG(#PC)
L $F064,$08,$06

b $F094 Graphics: Mouth
@ $F094 label=Graphics_Mouth
D $F094 Nothing in the game draws this picture.
N $F094 #PICTURE($F094)
  $F094,$01 Width: #N(#PEEK(#PC)) bytes.
  $F095,$01 Height: #N(#PEEK(#PC)) rows.
  $F096,$01 #CELLCOLOUR(#PEEK(#PC))
  $F097,$01 Tile: #N(#PEEK(#PC)).
L $F096,$02,$06
  $F0A2,$08 #UDG(#PC)
L $F0A2,$08,$05

b $F0CA Graphics: First Eyes
@ $F0CA label=Graphics_First_Eyes
D $F0CA Nothing in the game draws this picture.
N $F0CA #PICTURE($F0CA)
  $F0CA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F0CB,$01 Height: #N(#PEEK(#PC)) rows.
  $F0CC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F0CD,$01 Tile: #N(#PEEK(#PC)).
L $F0CC,$02,$06
  $F0D8,$08 #UDG(#PC)
L $F0D8,$08,$06

b $F108 Graphics: Second Eyes
@ $F108 label=Graphics_Second_Eyes
D $F108 Nothing in the game draws this picture.
N $F108 #PICTURE($F108)
  $F108,$01 Width: #N(#PEEK(#PC)) bytes.
  $F109,$01 Height: #N(#PEEK(#PC)) rows.
  $F10A,$01 #CELLCOLOUR(#PEEK(#PC))
  $F10B,$01 Tile: #N(#PEEK(#PC)).
L $F10A,$02,$06
  $F116,$08 #UDG(#PC)
L $F116,$08,$06

b $F146 Graphics: Third Eyes
@ $F146 label=Graphics_Third_Eyes
D $F146 Nothing in the game draws this picture.
N $F146 #PICTURE($F146)
  $F146,$01 Width: #N(#PEEK(#PC)) bytes.
  $F147,$01 Height: #N(#PEEK(#PC)) rows.
  $F148,$01 #CELLCOLOUR(#PEEK(#PC))
  $F149,$01 Tile: #N(#PEEK(#PC)).
L $F148,$02,$06
  $F154,$08 #UDG(#PC)
L $F154,$08,$06

b $F184 Graphics: Fourth Eyes
@ $F184 label=Graphics_Fourth_Eyes
D $F184 Nothing in the game draws this picture.
N $F184 #PICTURE($F184)
  $F184,$01 Width: #N(#PEEK(#PC)) bytes.
  $F185,$01 Height: #N(#PEEK(#PC)) rows.
  $F186,$01 #CELLCOLOUR(#PEEK(#PC))
  $F187,$01 Tile: #N(#PEEK(#PC)).
L $F186,$02,$06
  $F192,$08 #UDG(#PC)
L $F192,$08,$06

b $F1C2 Graphics: First Wide Eyes
@ $F1C2 label=Graphics_First_Wide_Eyes
D $F1C2 Nothing in the game draws this picture.
N $F1C2 #PICTURE($F1C2)
  $F1C2,$01 Width: #N(#PEEK(#PC)) bytes.
  $F1C3,$01 Height: #N(#PEEK(#PC)) rows.
  $F1C4,$01 #CELLCOLOUR(#PEEK(#PC))
  $F1C5,$01 Tile: #N(#PEEK(#PC)).
L $F1C4,$02,$06
  $F1D0,$08 #UDG(#PC)
L $F1D0,$08,$06

b $F200 Graphics: Second Wide Eyes
@ $F200 label=Graphics_Second_Wide_Eyes
D $F200 Nothing in the game draws this picture.
N $F200 #PICTURE($F200)
  $F200,$01 Width: #N(#PEEK(#PC)) bytes.
  $F201,$01 Height: #N(#PEEK(#PC)) rows.
  $F202,$01 #CELLCOLOUR(#PEEK(#PC))
  $F203,$01 Tile: #N(#PEEK(#PC)).
L $F202,$02,$06
  $F20E,$08 #UDG(#PC)
L $F20E,$08,$06

b $F23E Graphics: Third Wide Eyes
@ $F23E label=Graphics_Third_Wide_Eyes
D $F23E Nothing in the game draws this picture.
N $F23E #PICTURE($F23E)
  $F23E,$01 Width: #N(#PEEK(#PC)) bytes.
  $F23F,$01 Height: #N(#PEEK(#PC)) rows.
  $F240,$01 #CELLCOLOUR(#PEEK(#PC))
  $F241,$01 Tile: #N(#PEEK(#PC)).
L $F240,$02,$06
  $F24C,$08 #UDG(#PC)
L $F24C,$08,$06

b $F27C Graphics: Fourth Wide Eyes
@ $F27C label=Graphics_Fourth_Wide_Eyes
D $F27C Nothing in the game draws this picture.
N $F27C #PICTURE($F27C)
  $F27C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F27D,$01 Height: #N(#PEEK(#PC)) rows.
  $F27E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F27F,$01 Tile: #N(#PEEK(#PC)).
L $F27E,$02,$06
  $F28A,$08 #UDG(#PC)
L $F28A,$08,$06

b $F2BA Graphics: Fifth Wide Eyes
@ $F2BA label=Graphics_Fifth_Wide_Eyes
D $F2BA Nothing in the game draws this picture.
N $F2BA #PICTURE($F2BA)
  $F2BA,$01 Width: #N(#PEEK(#PC)) bytes.
  $F2BB,$01 Height: #N(#PEEK(#PC)) rows.
  $F2BC,$01 #CELLCOLOUR(#PEEK(#PC))
  $F2BD,$01 Tile: #N(#PEEK(#PC)).
L $F2BC,$02,$06
  $F2C8,$08 #UDG(#PC)
L $F2C8,$08,$06

b $F2F8 Graphics: Chips
@ $F2F8 label=Graphics_Chips
D $F2F8 Nothing in the game draws this picture.
N $F2F8 #PICTURE($F2F8)
  $F2F8,$01 Width: #N(#PEEK(#PC)) bytes.
  $F2F9,$01 Height: #N(#PEEK(#PC)) rows.
  $F2FA,$01 #CELLCOLOUR(#PEEK(#PC))
  $F2FB,$01 Tile: #N(#PEEK(#PC)).
L $F2FA,$02,$06
  $F306,$08 #UDG(#PC)
L $F306,$08,$05

b $F32E Graphics: Rake Head
@ $F32E label=Graphics_Rake_Head
D $F32E Nothing in the game draws this picture.
N $F32E #PICTURE($F32E)
  $F32E,$01 Width: #N(#PEEK(#PC)) bytes.
  $F32F,$01 Height: #N(#PEEK(#PC)) rows.
  $F330,$01 #CELLCOLOUR(#PEEK(#PC))
  $F331,$01 Tile: #N(#PEEK(#PC)).
L $F330,$02,$09
  $F342,$08 #UDG(#PC)
L $F342,$08,$05

b $F36A Graphics: Rake Handle
@ $F36A label=Graphics_Rake_Handle
D $F36A Nothing in the game draws this picture.
N $F36A #PICTURE($F36A)
  $F36A,$01 Width: #N(#PEEK(#PC)) bytes.
  $F36B,$01 Height: #N(#PEEK(#PC)) rows.
  $F36C,$01 #CELLCOLOUR(#PEEK(#PC))
  $F36D,$01 Tile: #N(#PEEK(#PC)).
L $F36C,$02,$15
  $F396,$08 #UDG(#PC)
L $F396,$08,$02

b $F3A6 Graphics: Rake With Banknotes
@ $F3A6 label=Graphics_Rake_With_Banknotes
D $F3A6 Nothing in the game draws this picture.
N $F3A6 #PICTURE($F3A6)
  $F3A6,$01 Width: #N(#PEEK(#PC)) bytes.
  $F3A7,$01 Height: #N(#PEEK(#PC)) rows.
  $F3A8,$01 #CELLCOLOUR(#PEEK(#PC))
  $F3A9,$01 Tile: #N(#PEEK(#PC)).
L $F3A8,$02,$12
  $F3CC,$08 #UDG(#PC)
L $F3CC,$08,$0F

b $F444 Graphics: Banknotes
@ $F444 label=Graphics_Banknotes
D $F444 Nothing in the game draws this picture.
N $F444 #PICTURE($F444)
  $F444,$01 Width: #N(#PEEK(#PC)) bytes.
  $F445,$01 Height: #N(#PEEK(#PC)) rows.
  $F446,$01 #CELLCOLOUR(#PEEK(#PC))
  $F447,$01 Tile: #N(#PEEK(#PC)).
L $F446,$02,$0F
  $F464,$08 #UDG(#PC)
L $F464,$08,$0F

b $F4DC Graphics: First Small Eyes
@ $F4DC label=Graphics_First_Small_Eyes
D $F4DC Nothing in the game draws this picture.
N $F4DC #PICTURE($F4DC)
  $F4DC,$01 Width: #N(#PEEK(#PC)) bytes.
  $F4DD,$01 Height: #N(#PEEK(#PC)) rows.
  $F4DE,$01 #CELLCOLOUR(#PEEK(#PC))
  $F4DF,$01 Tile: #N(#PEEK(#PC)).
L $F4DE,$02,$03
  $F4E4,$08 #UDG(#PC)
L $F4E4,$08,$03

b $F4FC Graphics: Second Small Eyes
@ $F4FC label=Graphics_Second_Small_Eyes
D $F4FC Nothing in the game draws this picture.
N $F4FC #PICTURE($F4FC)
  $F4FC,$01 Width: #N(#PEEK(#PC)) bytes.
  $F4FD,$01 Height: #N(#PEEK(#PC)) rows.
  $F4FE,$01 #CELLCOLOUR(#PEEK(#PC))
  $F4FF,$01 Tile: #N(#PEEK(#PC)).
L $F4FE,$02,$03
  $F504,$08 #UDG(#PC)
L $F504,$08,$03

b $F51C Graphics: Token Seller First Mouth
@ $F51C label=Graphics_Token_Seller_First_Mouth
N $F51C #PICTURE($F51C)
  $F51C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F51D,$01 Height: #N(#PEEK(#PC)) rows.
  $F51E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F51F,$01 Tile: #N(#PEEK(#PC)).
L $F51E,$02,$03
  $F524,$08 #UDG(#PC)
L $F524,$08,$03

b $F53C Graphics: Token Seller Second Mouth
@ $F53C label=Graphics_Token_Seller_Second_Mouth
N $F53C #PICTURE($F53C)
  $F53C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F53D,$01 Height: #N(#PEEK(#PC)) rows.
  $F53E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F53F,$01 Tile: #N(#PEEK(#PC)).
L $F53E,$02,$03
  $F544,$08 #UDG(#PC)
L $F544,$08,$03

b $F55C Graphics: Token Seller Third Mouth
@ $F55C label=Graphics_Token_Seller_Third_Mouth
N $F55C #PICTURE($F55C)
  $F55C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F55D,$01 Height: #N(#PEEK(#PC)) rows.
  $F55E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F55F,$01 Tile: #N(#PEEK(#PC)).
L $F55E,$02,$03
  $F564,$08 #UDG(#PC)
L $F564,$08,$03

b $F57C Graphics: Token Seller Face
@ $F57C label=Graphics_Token_Seller_Face
N $F57C #PICTURE($F57C)
  $F57C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F57D,$01 Height: #N(#PEEK(#PC)) rows.
  $F57E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F57F,$01 Tile: #N(#PEEK(#PC)).
L $F57E,$02,$58
  $F62E,$08 #UDG(#PC)
L $F62E,$08,$2E

b $F79E Graphics: Second Token
@ $F79E label=Graphics_Second_Token
D $F79E Nothing in the game draws this picture.
N $F79E #PICTURE($F79E)
  $F79E,$01 Width: #N(#PEEK(#PC)) bytes.
  $F79F,$01 Height: #N(#PEEK(#PC)) rows.
  $F7A0,$01 #CELLCOLOUR(#PEEK(#PC))
  $F7A1,$01 Tile: #N(#PEEK(#PC)).
L $F7A0,$02,$04
  $F7A8,$08 #UDG(#PC)
L $F7A8,$08,$04

b $F7C8 Graphics: First Pile Token
@ $F7C8 label=Graphics_First_Pile_Token
N $F7C8 #PICTURE($F7C8)
  $F7C8,$01 Width: #N(#PEEK(#PC)) bytes.
  $F7C9,$01 Height: #N(#PEEK(#PC)) rows.
  $F7CA,$01 #CELLCOLOUR(#PEEK(#PC))
  $F7CB,$01 Tile: #N(#PEEK(#PC)).
L $F7CA,$02,$02
  $F7CE,$08 #UDG(#PC)
L $F7CE,$08,$02

b $F7DE Graphics: Second Pile Token
@ $F7DE label=Graphics_Second_Pile_Token
N $F7DE #PICTURE($F7DE)
  $F7DE,$01 Width: #N(#PEEK(#PC)) bytes.
  $F7DF,$01 Height: #N(#PEEK(#PC)) rows.
  $F7E0,$01 #CELLCOLOUR(#PEEK(#PC))
  $F7E1,$01 Tile: #N(#PEEK(#PC)).
L $F7E0,$02,$02
  $F7E4,$08 #UDG(#PC)
L $F7E4,$08,$02

b $F7F4 Graphics: Top Pile Token
@ $F7F4 label=Graphics_Top_Pile_Token
N $F7F4 #PICTURE($F7F4)
  $F7F4,$01 Width: #N(#PEEK(#PC)) bytes.
  $F7F5,$01 Height: #N(#PEEK(#PC)) rows.
  $F7F6,$01 #CELLCOLOUR(#PEEK(#PC))
  $F7F7,$01 Tile: #N(#PEEK(#PC)).
L $F7F6,$02,$02
  $F7FA,$08 #UDG(#PC)
L $F7FA,$08,$02

b $F80A Graphics: Token In Slot
@ $F80A label=Graphics_Token_In_Slot
N $F80A #PICTURE($F80A)
  $F80A,$01 Width: #N(#PEEK(#PC)) bytes.
  $F80B,$01 Height: #N(#PEEK(#PC)) rows.
  $F80C,$01 #CELLCOLOUR(#PEEK(#PC))
  $F80D,$01 Tile: #N(#PEEK(#PC)).
L $F80C,$02,$04
  $F814,$08 #UDG(#PC)
L $F814,$08,$03

b $F82C Graphics: Token Above Slot
@ $F82C label=Graphics_Token_Above_Slot
N $F82C #PICTURE($F82C)
  $F82C,$01 Width: #N(#PEEK(#PC)) bytes.
  $F82D,$01 Height: #N(#PEEK(#PC)) rows.
  $F82E,$01 #CELLCOLOUR(#PEEK(#PC))
  $F82F,$01 Tile: #N(#PEEK(#PC)).
L $F82E,$02,$04
  $F836,$08 #UDG(#PC)
L $F836,$08,$04

b $F856 Graphics: Reel Bar
@ $F856 label=Graphics_Reel_Bar
N $F856 #PICTURE($F856)
  $F856,$01 Width: #N(#PEEK(#PC)) bytes.
  $F857,$01 Height: #N(#PEEK(#PC)) rows.
  $F858,$01 #CELLCOLOUR(#PEEK(#PC))
  $F859,$01 Tile: #N(#PEEK(#PC)).
L $F858,$02,$09
  $F86A,$08 #UDG(#PC)
L $F86A,$08,$05

b $F892 Graphics: Reel Orange
@ $F892 label=Graphics_Reel_Orange
N $F892 #PICTURE($F892)
  $F892,$01 Width: #N(#PEEK(#PC)) bytes.
  $F893,$01 Height: #N(#PEEK(#PC)) rows.
  $F894,$01 #CELLCOLOUR(#PEEK(#PC))
  $F895,$01 Tile: #N(#PEEK(#PC)).
L $F894,$02,$09
  $F8A6,$08 #UDG(#PC)
L $F8A6,$08,$09

b $F8EE Graphics: Reel Plum
@ $F8EE label=Graphics_Reel_Plum
N $F8EE #PICTURE($F8EE)
  $F8EE,$01 Width: #N(#PEEK(#PC)) bytes.
  $F8EF,$01 Height: #N(#PEEK(#PC)) rows.
  $F8F0,$01 #CELLCOLOUR(#PEEK(#PC))
  $F8F1,$01 Tile: #N(#PEEK(#PC)).
L $F8F0,$02,$09
  $F902,$08 #UDG(#PC)
L $F902,$08,$09

b $F94A Graphics: Reel Cherries
@ $F94A label=Graphics_Reel_Cherries
N $F94A #PICTURE($F94A)
  $F94A,$01 Width: #N(#PEEK(#PC)) bytes.
  $F94B,$01 Height: #N(#PEEK(#PC)) rows.
  $F94C,$01 #CELLCOLOUR(#PEEK(#PC))
  $F94D,$01 Tile: #N(#PEEK(#PC)).
L $F94C,$02,$09
  $F95E,$08 #UDG(#PC)
L $F95E,$08,$09

b $F9A6 Graphics: Reel Lemon
@ $F9A6 label=Graphics_Reel_Lemon
N $F9A6 #PICTURE($F9A6)
  $F9A6,$01 Width: #N(#PEEK(#PC)) bytes.
  $F9A7,$01 Height: #N(#PEEK(#PC)) rows.
  $F9A8,$01 #CELLCOLOUR(#PEEK(#PC))
  $F9A9,$01 Tile: #N(#PEEK(#PC)).
L $F9A8,$02,$09
  $F9BA,$08 #UDG(#PC)
L $F9BA,$08,$09

b $FA02 Graphics: Reel Bell
@ $FA02 label=Graphics_Reel_Bell
N $FA02 #PICTURE($FA02)
  $FA02,$01 Width: #N(#PEEK(#PC)) bytes.
  $FA03,$01 Height: #N(#PEEK(#PC)) rows.
  $FA04,$01 #CELLCOLOUR(#PEEK(#PC))
  $FA05,$01 Tile: #N(#PEEK(#PC)).
L $FA04,$02,$09
  $FA16,$08 #UDG(#PC)
L $FA16,$08,$09

b $FA5E Graphics: Lever Bottom
@ $FA5E label=Graphics_Lever_Bottom
N $FA5E #PICTURE($FA5E)
  $FA5E,$01 Width: #N(#PEEK(#PC)) bytes.
  $FA5F,$01 Height: #N(#PEEK(#PC)) rows.
  $FA60,$01 #CELLCOLOUR(#PEEK(#PC))
  $FA61,$01 Tile: #N(#PEEK(#PC)).
L $FA60,$02,$06
  $FA6C,$08 #UDG(#PC)
L $FA6C,$08,$05

b $FA94 Graphics: Lever Middle
@ $FA94 label=Graphics_Lever_Middle
N $FA94 #PICTURE($FA94)
  $FA94,$01 Width: #N(#PEEK(#PC)) bytes.
  $FA95,$01 Height: #N(#PEEK(#PC)) rows.
  $FA96,$01 #CELLCOLOUR(#PEEK(#PC))
  $FA97,$01 Tile: #N(#PEEK(#PC)).
L $FA96,$02,$03
  $FA9C,$08 #UDG(#PC)

b $FAA4 Graphics: Lever Knob
@ $FAA4 label=Graphics_Lever_Knob
N $FAA4 #PICTURE($FAA4)
  $FAA4,$01 Width: #N(#PEEK(#PC)) bytes.
  $FAA5,$01 Height: #N(#PEEK(#PC)) rows.
  $FAA6,$01 #CELLCOLOUR(#PEEK(#PC))
  $FAA7,$01 Tile: #N(#PEEK(#PC)).
L $FAA6,$02,$09
  $FAB8,$08 #UDG(#PC)
L $FAB8,$08,$06

b $FAE8 Graphics: Croupier Hand With Ball
@ $FAE8 label=Graphics_Croupier_Hand_With_Ball
N $FAE8 #PICTURE($FAE8)
  $FAE8,$01 Width: #N(#PEEK(#PC)) bytes.
  $FAE9,$01 Height: #N(#PEEK(#PC)) rows.
  $FAEA,$01 #CELLCOLOUR(#PEEK(#PC))
  $FAEB,$01 Tile: #N(#PEEK(#PC)).
L $FAEA,$02,$24
  $FB32,$08 #UDG(#PC)
L $FB32,$08,$1D

b $FC1A Graphics: Croupier Hand Open
@ $FC1A label=Graphics_Croupier_Hand_Open
N $FC1A #PICTURE($FC1A)
  $FC1A,$01 Width: #N(#PEEK(#PC)) bytes.
  $FC1B,$01 Height: #N(#PEEK(#PC)) rows.
  $FC1C,$01 #CELLCOLOUR(#PEEK(#PC))
  $FC1D,$01 Tile: #N(#PEEK(#PC)).
L $FC1C,$02,$2A
  $FC70,$08 #UDG(#PC)
L $FC70,$08,$1A

b $FD40 Graphics: Roulette Wheel Edge
@ $FD40 label=Graphics_Roulette_Wheel_Edge
N $FD40 #PICTURE($FD40)
  $FD40,$01 Width: #N(#PEEK(#PC)) bytes.
  $FD41,$01 Height: #N(#PEEK(#PC)) rows.
  $FD42,$01 #CELLCOLOUR(#PEEK(#PC))
  $FD43,$01 Tile: #N(#PEEK(#PC)).
L $FD42,$02,$11
  $FD64,$08 #UDG(#PC)
L $FD64,$08,$09

b $FDAC Graphics: Loan Office Door
@ $FDAC label=Graphics_Loan_Office_Door
N $FDAC #PICTURE($FDAC)
  $FDAC,$01 Width: #N(#PEEK(#PC)) bytes.
  $FDAD,$01 Height: #N(#PEEK(#PC)) rows.
  $FDAE,$01 #CELLCOLOUR(#PEEK(#PC))
  $FDAF,$01 Tile: #N(#PEEK(#PC)).
L $FDAE,$02,$1C
  $FDE6,$08 #UDG(#PC)
L $FDE6,$08,$0B

b $FE3E Graphics: Blank Item
@ $FE3E label=Graphics_Blank_Item
N $FE3E #PICTURE($FE3E)
  $FE3E,$01 Width: #N(#PEEK(#PC)) bytes.
  $FE3F,$01 Height: #N(#PEEK(#PC)) rows.
  $FE40,$01 #CELLCOLOUR(#PEEK(#PC))
  $FE41,$01 Tile: #N(#PEEK(#PC)).
L $FE40,$02,$09
  $FE52,$08 #UDG(#PC)

b $FE5A Graphics: Blank Bullet
@ $FE5A label=Graphics_Blank_Bullet
N $FE5A #PICTURE($FE5A)
  $FE5A,$01 Width: #N(#PEEK(#PC)) bytes.
  $FE5B,$01 Height: #N(#PEEK(#PC)) rows.
  $FE5C,$01 #CELLCOLOUR(#PEEK(#PC))
  $FE5D,$01 Tile: #N(#PEEK(#PC)).
  $FE5E,$08 #UDG(#PC)

u $FE66
  $FE66,$011A,$08

b $FF80 Stack
@ $FF80 label=Stack
D $FF80 The stack grows down from #R$FFF0, so most of these values are left over
. from before the game was loaded.
  $FF80,$70,$08

b $FFF0 Continue Code
@ $FFF0 label=Continue_Code
D $FFF0 The eight letter code is stored here by #R$6DAF as it is typed.
  $FFF0,$10,$08
