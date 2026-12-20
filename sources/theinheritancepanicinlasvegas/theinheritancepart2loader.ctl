; Copyright Infogrames 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $8000 @start
> $8000 @org=$8000
> $8000 @remote=main:$5B00,$5B02
> $8000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $8000 @expand=#IF({asm})(#DEF(#INHERITANCE(part,addr) The Inheritance: Panic in Las Vegas: Part $part))

c $8000 Show Title Pictures
@ $8000 rom
@ $8000 label=Show_Title_Pictures
D $8000 Draws the Infogrames picture, waits, then draws the title picture over
. it with the name of this part of the game underneath. Finishes by running
. the code which loads the game.
E $8000 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B000 }
. { #INHERITANCE3,$B000 }
. LIST#
N $8000 Clear the screen.
  $8000,$01 Disable interrupts.
  $8001,$02 Stash #REGiy on the stack.
  $8003,$03 Set the border to black.
  $8006,$0D Write #N$00 to every byte from #N$4000 (screen buffer) to #N$5B00.
N $8013 Show the first picture.
  $8013,$03 Call #R$811D.
  $8016,$06 Call #R$81BB with a delay of #N($FF00).
N $801C Show the title picture.
  $801C,$06 Call #R$827A to draw the picture at #R$A000.
N $8022 Print the name of this part.
  $8022,$05 Write #N$07 (white ink on black paper) to *#R$8329.
  $8027,$05 Call #R$81D6 to print message #N$02.
N $802C #PUSHS #SIM(start=$8003,stop=$802C,sp=$FFF0)
. #UDGTABLE(default,centre)
. { #SCR$02(loading) }
. UDGTABLE#
. #POPS
  $802C,$02 Restore #REGiy from the stack.
N $802E Copy the code which loads the game into place, and run it.
  $802E,$0B Copy #N($00E1,$04,$04) bytes from #R$803C to
. #R$5B00@main(Load_Game).
  $8039,$03 Jump to #R$5B02@main(Load_Game_Main_Block).

b $803C Game Loading Code
@ $803C label=Game_Loading_Code
D $803C Copied to #R$5B00@main(Load_Game), where it is documented.
  $803C,$E1,$08

c $811D Unpack Picture
@ $811D label=Unpack_Picture
D $811D Unpacks the Infogrames picture straight onto the screen. The pixels are
. stored as pairs of bytes: a count, then the byte to repeat. They fill each
. character cell from top to bottom before moving to the next cell.
E $811D View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B074 }
. { #INHERITANCE3,$B074 }
. LIST#
N $811D #PUSHS #SIM(start=$8003,stop=$8016,sp=$FFF0)
. #UDGTABLE(default,centre)
. { #SCR$02(presents) }
. UDGTABLE#
. #POPS
  $811D,$03 Point #REGhl at #N$4000 (screen buffer).
  $8120,$03 Point #REGde at #R$9000.
@ $8123 label=Unpack_Picture_Pixels_Loop
  $8123,$02 Fetch the next count, and move the data pointer on.
  $8125,$03 Jump to #R$8149 if this is the end of the pixel data.
  $8128,$01 Store the count in #REGb.
  $8129,$02 Fetch the byte to repeat, and move the data pointer on.
N $812B Write the byte to the screen, and find the address of the next one.
@ $812B label=Unpack_Picture_Write_Byte
  $812B,$01 Stash the byte on the stack.
  $812C,$01 Write the byte to the screen buffer.
  $812D,$01 Move down one pixel row.
  $812E,$01 Fetch the high byte of the screen address.
  $812F,$02,b$01 Keep only bits 0-2.
  $8131,$02 Jump to #R$8144 if this is still the same character cell.
  $8133,$04 Move back to the top of the cell.
  $8137,$03 Move to the next cell, and jump to #R$8144 if it is in the same
. third of the screen.
  $813A,$04 Move to the next third of the screen.
  $813E,$04 Jump to #R$8144 unless this is the end of the screen buffer.
  $8142,$02 Go back to the start of the screen buffer.
@ $8144 label=Unpack_Picture_Next_Byte
  $8144,$01 Restore the byte from the stack.
  $8145,$02 Decrease the count and loop back to #R$812B until it is zero.
  $8147,$02 Jump to #R$8123.
N $8149 Unpack the colours. Each pair of bytes holds a count in the top five
. bits of the first byte, and the colours in the second.
@ $8149 label=Unpack_Picture_Colours
  $8149,$01 Point #REGhl at the colour data.
  $814A,$03 Point #REGde at #N$5800 (attribute buffer).
@ $814D label=Unpack_Picture_Colours_Loop
  $814D,$02 Fetch the next count, and move the data pointer on.
  $814F,$02 Return if this is the end of the colour data.
  $8151,$06 Move the count down into bits 0-4.
  $8157,$03 This has no effect, as both paths continue at #R$815A.
@ $815A label=Unpack_Picture_Get_Colours
  $815A,$01 Store the count in #REGb.
  $815B,$03 Call #R$816B.
  $815E,$01 Move the data pointer on.
@ $815F label=Unpack_Picture_Write_Colours
  $815F,$02 Write the colours to the attribute buffer, and move to the next
. cell.
  $8161,$01 Switch to the shadow #REGaf register.
  $8162,$04 Return if this is the end of the attribute buffer.
  $8166,$01 Switch back to the normal #REGaf register.
  $8167,$02 Decrease the count and loop back to #R$815F until it is zero.
  $8169,$02 Jump to #R$814D.

c $816B Convert Colours
@ $816B label=Convert_Colours
D $816B Converts the two colour numbers in one byte of picture data into an
. attribute byte.
R $816B HL Address of the colour numbers
R $816B O:A Attribute byte
E $816B View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B0C2 }
. { #INHERITANCE3,$B0C2 }
. LIST#
  $816B,$01 Set #REGa to #N$00.
  $816C,$05 Modify the instruction at #R$817C to use the top four bits.
  $8171,$05 Modify the instruction at #R$8184 to use the bottom four bits.
  $8176,$02 Rotate once more, which restores the picture data.
  $8178,$04 Point #REGix at #R$8199.
  $817C,$03 Fetch the ink colour.
  $817F,$01 Store the ink colour in #REGc.
  $8180,$04 Point #REGix at #R$8189.
  $8184,$03 Fetch the paper colour.
  $8187,$01 Combine it with the ink colour.
  $8188,$01 Return.

b $8189 Paper Colours
@ $8189 label=Paper_Colours
D $8189 The paper bits for each colour number in the Infogrames picture. Colour
. numbers #N$00 and #N$01 are the other way round in #R$833A.
  $8189,$10,$08

b $8199 Ink Colours
@ $8199 label=Ink_Colours
D $8199 The ink bits for each colour number in the Infogrames picture. Colour
. numbers #N$00 and #N$01 are the other way round in #R$834A.
  $8199,$10,$08

c $81A9 Multiply Numbers
@ $81A9 label=Multiply_Numbers
D $81A9 Multiplies two eight bit numbers.
R $81A9 D First number
R $81A9 E Second number
R $81A9 O:DE Product
E $81A9 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B100 }
. { #INHERITANCE3,$B100 }
. LIST#
  $81A9,$02 Stash #REGbc and #REGhl on the stack.
  $81AB,$04 Move the first number to the top half of #REGhl, and clear #REGd.
. #REGde now holds the second number.
  $81AF,$02 Set a counter in #REGb for #N$08 bits.
@ $81B1 label=Multiply_Numbers_Loop
  $81B1,$03 Double the total, and jump to #R$81B5 if no bit was shifted out.
  $81B4,$01 Add the second number to the total.
@ $81B5 label=Multiply_Numbers_Next
  $81B5,$02 Decrease the counter and loop back to #R$81B1 until it is zero.
  $81B7,$01 Move the product into #REGde.
  $81B8,$02 Restore #REGhl and #REGbc from the stack.
  $81BA,$01 Return.

c $81BB Short Delay
@ $81BB label=Short_Delay
D $81BB Pauses for a length of time set by #REGhl.
R $81BB HL Length of the delay
E $81BB View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B112 }
. { #INHERITANCE3,$B112 }
. LIST#
  $81BB,$01 Stash #REGaf on the stack.
@ $81BC label=Short_Delay_Loop
  $81BC,$08 Waste some time, leaving everything unchanged.
  $81C4,$05 Decrease the delay and loop back to #R$81BC until it is zero.
  $81C9,$01 Restore #REGaf from the stack.
  $81CA,$01 Return.

c $81CB Print Newline
@ $81CB label=Print_Newline
D $81CB Moves the print position to column #N$02 of the next row.
E $81CB View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B122 }
. { #INHERITANCE3,$B122 }
. LIST#
  $81CB,$01 Stash #REGhl on the stack.
  $81CC,$06 Write #N$02 to the column in *#R$835A.
  $81D2,$02 Move to the next row.
  $81D4,$01 Restore #REGhl from the stack.
  $81D5,$01 Return.

c $81D6 Print Message
@ $81D6 label=Print_Message
D $81D6 Prints one of the messages at #R$835E. The game has its own copy of
. this routine.
R $81D6 A Message number, counting from one
E $81D6 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B12D }
. { #INHERITANCE3,$B12D }
. LIST#
N $81D6 Find the message.
  $81D6,$03 Point #REGhl at #R$835E.
  $81D9,$03 Jump to #R$81E5 if this is the first message.
  $81DC,$01 Store the number of messages to skip in #REGb.
  $81DD,$02 Set #REGa to the terminator, #N$7F.
@ $81DF label=Print_Message_Skip_Loop
  $81DF,$04 Keep looping back to #R$81DF until the terminator is found.
  $81E3,$02 Decrease the number of messages to skip and loop back to #R$81DF
. until it is zero.
N $81E5 Print each character until the terminator is reached.
@ $81E5 label=Print_Message_Loop
  $81E5,$02 Fetch the next character, and move the message pointer on.
  $81E7,$03 Return if this is the terminator.
  $81EA,$04 Jump to #R$8206 if this is a newline.
  $81EE,$04 Jump to #R$820B if this sets the colour.
  $81F2,$04 Jump to #R$8242 if this sets the print position.
  $81F6,$04 Jump to #R$81FE if this is any other control code.
  $81FA,$04 Jump to #R$8201 if this is a character which can be printed.
@ $81FE label=Print_Message_Skip_Code
  $81FE,$01 Skip the byte after the control code.
  $81FF,$02 Jump to #R$81E5.
@ $8201 label=Print_Message_Character
  $8201,$03 Call #R$8253.
  $8204,$02 Jump to #R$81E5.
@ $8206 label=Print_Message_Newline
  $8206,$03 Call #R$81CB.
  $8209,$02 Jump to #R$81E5.
N $820B Set the colour. Values from #N$40 to #N$47 set the ink, and values
. from #N$50 to #N$57 set the paper.
@ $820B label=Print_Message_Colour
  $820B,$01 Fetch the colour.
  $820C,$04 Jump to #R$821C if it is less than #N$40.
  $8210,$04 Jump to #R$821F if it is an ink colour.
  $8214,$04 Jump to #R$821C if it is less than #N$50.
  $8218,$04 Jump to #R$821F if it is a paper colour.
@ $821C label=Print_Message_Skip_Colour
  $821C,$01 Ignore the colour.
  $821D,$02 Jump to #R$81E5.
@ $821F label=Print_Message_Set_Colour
  $821F,$02,b$01 Keep only bits 0-2.
  $8221,$03 Modify the instruction at #R$8239 to use this colour number.
  $8224,$03 Fetch the current colours from *#R$8329.
  $8227,$04 Jump to #R$8233 if this is a paper colour.
  $822B,$04 Point #REGix at #R$834A.
  $822F,$02,b$01 Keep only the paper bits.
  $8231,$02 Jump to #R$8239.
@ $8233 label=Print_Message_Set_Paper
  $8233,$04 Point #REGix at #R$833A.
  $8237,$02,b$01 Keep only the ink bits.
@ $8239 label=Print_Message_Store_Colour
  $8239,$03 Add the new colour.
  $823C,$03 Write the new colours to *#R$8329.
  $823F,$01 Move the message pointer on.
  $8240,$02 Jump to #R$81E5.
N $8242 Set the print position. The row and column have #N$40 and #N$41 added.
@ $8242 label=Print_Message_Position
  $8242,$04 Fetch the row and column, and move the message pointer on.
  $8246,$07 Subtract #N$4041 from them, using #REGhl.
  $824D,$03 Write the new print position to *#R$835A.
  $8250,$01 Restore the message pointer.
  $8251,$02 Jump to #R$81E5.

c $8253 Print Character
@ $8253 label=Print_Character
D $8253 Prints a character using the font in the ROM, and moves the print
. position on.
R $8253 A Character to print
E $8253 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B1AA }
. { #INHERITANCE3,$B1AA }
. LIST#
  $8253,$01 Stash #REGhl on the stack.
  $8254,$07 Move the print position on by one column.
  $825B,$02 Add one more column for the left margin, and move the position to
. #REGde.
  $825D,$03 Call #R$82F8.
  $8260,$0A Point #REGhl at the character in the ROM font.
  $826A,$02 Set a counter in #REGb for #N$08 pixel rows.
@ $826C label=Print_Character_Loop
  $826C,$02 Copy one row of the character to the screen buffer.
  $826E,$02 Move to the next row of both.
  $8270,$02 Decrease the counter and loop back to #R$826C until it is zero.
  $8272,$06 Write the current colours to the attribute buffer.
  $8278,$01 Restore #REGhl from the stack.
  $8279,$01 Return.

c $827A Draw Picture
@ $827A label=Draw_Picture
D $827A Draws a picture made from character cells. The game uses the same
. picture format.
R $827A HL Address of the picture
E $827A View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B1D1 }
. { #INHERITANCE3,$B1D1 }
. LIST#
N $827A Find the picture data.
  $827A,$07 Set the position in *#R$835C to the top left of the screen.
  $8281,$03 Fetch the width, and move the picture pointer on.
  $8284,$02 Fetch the height.
  $8286,$01 Draw one row less than this.
  $8287,$01 Move the picture pointer on to the cells.
  $8288,$05 Call #R$81A9 to find the size of the cell data.
  $828D,$01 Stash the cell pointer on the stack.
  $828E,$04 Write the address of the tiles, which follow the cells, to *#R$8327.
  $8292,$06 Write two INC HL instructions to #R$82A6. They are already there.
  $8298,$01 Restore the cell pointer from the stack.
N $8299 Draw each row of cells.
@ $8299 label=Draw_Picture_Row_Loop
  $8299,$04 Fetch the position from *#R$835C.
  $829D,$02 Add two columns for the left margin.
  $829F,$03 Call #R$82F8.
  $82A2,$01 Stash the width and the row counter on the stack.
@ $82A3 label=Draw_Picture_Cell_Loop
  $82A3,$03 Call #R$82B8.
@ $82A6 label=Draw_Picture_Next_Cell
  $82A6,$02 Move the cell pointer on by two bytes.
  $82A8,$02 Decrease the width counter and loop back to #R$82A3 until it is
. zero.
  $82AA,$01 Restore the width and the row counter from the stack.
  $82AB,$03 Decrease the row counter and jump to #R$82B7 if it is zero.
  $82AE,$07 Move the position down by one row.
  $82B5,$02 Jump to #R$8299.
@ $82B7 label=Draw_Picture_Return
  $82B7,$01 Return.

c $82B8 Draw Picture Cell
@ $82B8 label=Draw_Picture_Cell
D $82B8 Draws one character cell of a picture, with its colours.
R $82B8 DE Address in the screen buffer
R $82B8 HL Address of the cell
R $82B8 IY Address in the attribute buffer
E $82B8 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B20F }
. { #INHERITANCE3,$B20F }
. LIST#
  $82B8,$03 Stash #REGbc, #REGhl and #REGde on the stack.
  $82BB,$01 Set #REGa to #N$00.
  $82BC,$05 Modify the instruction at #R$82E2 to use the top four bits.
  $82C1,$05 Modify the instruction at #R$82EA to use the bottom four bits.
  $82C6,$02 Rotate once more, which restores the picture data.
  $82C8,$0C Point #REGhl at the tile for this cell.
  $82D4,$02 Restore the screen address from the stack, but keep a copy there.
  $82D6,$02 Set a counter in #REGb for #N$08 pixel rows.
@ $82D8 label=Draw_Picture_Cell_Loop_Rows
  $82D8,$02 Copy one row of the tile to the screen buffer.
  $82DA,$02 Move to the next row of both.
  $82DC,$02 Decrease the counter and loop back to #R$82D8 until it is zero.
  $82DE,$04 Point #REGix at #R$834A.
  $82E2,$03 Fetch the ink colour.
  $82E5,$01 Store the ink colour in #REGc.
  $82E6,$04 Point #REGix at #R$833A.
  $82EA,$03 Fetch the paper colour.
  $82ED,$01 Combine it with the ink colour.
  $82EE,$03 Write the colours to the attribute buffer.
  $82F1,$02 Move to the next cell in the attribute buffer.
  $82F3,$02 Move to the next cell in the screen buffer.
  $82F5,$02 Restore #REGhl and #REGbc from the stack.
  $82F7,$01 Return.

c $82F8 Calculate Screen Address
@ $82F8 label=Calculate_Screen_Address
D $82F8 Converts a row and column into addresses in the screen buffer and the
. attribute buffer.
R $82F8 D Row
R $82F8 E Column
R $82F8 O:DE Address in the screen buffer
R $82F8 O:IY Address in the attribute buffer
E $82F8 View the equivalent code in;
. #LIST
. { #INHERITANCE1,$B24F }
. { #INHERITANCE3,$B24F }
. LIST#
  $82F8,$02 Stash #REGaf and #REGhl on the stack.
N $82FA Calculate the attribute buffer address.
  $82FA,$08 Set #REGhl to the row multiplied by #N$20.
  $8302,$01 Stash the row and column on the stack.
  $8303,$03 Add the column and #N$5800 (attribute buffer).
  $8306,$03 Copy the address to #REGiy (using the stack).
  $8309,$02 Restore the row and column, and #REGhl, from the stack.
N $830B Calculate the screen buffer address.
  $830B,$01 Copy the row to #REGa.
  $830C,$06 Jump to #R$831C with #REGd set to #N$40 if the row is in the top
. third of the screen.
  $8312,$06 Jump to #R$831C with #REGd set to #N$48 if the row is in the middle
. third of the screen.
  $8318,$04 Set #REGd to #N$50 for the bottom third of the screen.
@ $831C label=Calculate_Screen_Address_Low
  $831C,$02 Restore the row within this third.
  $831E,$03 Multiply it by #N$20.
  $8321,$02 Add the column, and store the result in #REGe.
  $8323,$01 Restore #REGaf from the stack.
  $8324,$01 Return.

b $8325 Display Workspace
@ $8325 label=Display_Workspace
D $8325 Holds the state of the printing and drawing routines.
  $8325,$02
W $8327,$02 Address of the tiles for the picture being drawn.
  $8329,$01 Current print colours.
  $832A,$10,$08

b $833A Cell Paper Colours
@ $833A label=Cell_Paper_Colours
D $833A The paper bits for each colour number, used for messages and the title
. picture.
  $833A,$10,$08

b $834A Cell Ink Colours
@ $834A label=Cell_Ink_Colours
D $834A The ink bits for each colour number, used for messages and the title
. picture.
  $834A,$10,$08

g $835A Print Position
@ $835A label=Print_Position
D $835A The column, then the row, where the next character is printed.
B $835A,$02,$01

g $835C Picture Position
@ $835C label=Picture_Position
D $835C The column, then the row, where the next row of the picture is drawn.
B $835C,$02,$01

t $835E Messaging: Part Names
@ $835E label=Messaging_Part_Names
N $835E Message #N$01.
B $835E,$03 Set the print position.
  $8361,$0F "#STR$8361,$00,$0F"
B $8370,$01 Terminator.
N $8371 Message #N$02.
B $8371,$03 Set the print position.
  $8374,$0E "#STR$8374,$00,$0E"
B $8382,$01 Terminator.
N $8383 Message #N$03.
B $8383,$03 Set the print position.
  $8386,$0C "#STR$8386,$00,$0C"
B $8392,$01 Terminator.

b $8393 Leftover Code
@ $8393 label=Leftover_Code
D $8393 A second copy of the end of #R$82F8. It is never used.
  $8393,$12,$08
N $83A5 An incomplete second copy of the data from #R$8325 onwards.
  $83A5,$5B,$08

u $8400
S $8400,$0C00

b $9000 Infogrames Picture
@ $9000 label=Infogrames_Picture
D $9000 Unpacked by #R$811D, which shows the finished picture.
N $9000 #PUSHS #SIM(start=$8003,stop=$8016,sp=$FFF0)
. #UDGTABLE(default,centre)
. { #SCR$02(presents) }
. UDGTABLE#
. #POPS
N $9000 The pixels, as pairs of bytes: a count, then the byte to repeat.
  $9000,$049A,$10
  $949A,$01 Terminator.
N $949B The colours, as pairs of bytes: a count in the top five bits, then the
. ink and paper colour numbers.
  $949B,$66,$10
  $9501,$01 Terminator.

u $9502
S $9502,$0AFE

b $A000 Title Picture
@ $A000 label=Title_Picture
D $A000 Drawn by #R$827A. The bottom row of cells is never drawn.
N $A000 #PUSHS #SIM(start=$8003,stop=$8022,sp=$FFF0)
. #UDGTABLE(default,centre)
. { #SCR$02(title-picture) }
. UDGTABLE#
. #POPS
  $A000,$01 Width.
  $A001,$01 Height.
N $A002 The cells. Each has the ink and paper colour numbers, then the tile
. number.
  $A002,$0540,$1C
N $A542 The tiles.
  $A542,$06BE,$08

i $AC00
