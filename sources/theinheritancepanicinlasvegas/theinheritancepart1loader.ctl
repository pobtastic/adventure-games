; Copyright Infogrames 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $9000 @start
> $9000 @org=$9000
> $9000 @remote=main:$5B00
> $9000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $9000 @expand=#IF({asm})(#DEF(#INHERITANCE(part,addr) The Inheritance: Panic in Las Vegas: Part $part))

b $9000 Infogrames Picture
@ $9000 rom
@ $9000 label=Infogrames_Picture
D $9000 Unpacked by #R$B074, which shows the finished picture.
N $9000 #PUSHS #SIM(start=$B003,stop=$B016,sp=$FFF0)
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
D $A000 Drawn by #R$B1D1. The bottom row of cells is never drawn.
N $A000 #PUSHS #SIM(start=$B003,stop=$B022,sp=$FFF0)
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
  $A542,$06F8,$08

u $AC3A
S $AC3A,$0346

b $AF80 Leftover Copying Code
@ $AF80 label=Leftover_Copying_Code
D $AF80 Code written to run from address #N$0100 which copies #N$02EC bytes to
. #R$B000 and then runs them. It is never used here.
  $AF80,$1A,$08

u $AF9A
S $AF9A,$66

c $B000 Show Title Pictures
@ $B000 label=Show_Title_Pictures
D $B000 Draws the Infogrames picture, waits, then draws the title picture over
. it with the name of this part of the game underneath. Finishes by running
. the code which loads the game.
E $B000 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$8000 }
. { #INHERITANCE3,$B000 }
. LIST#
N $B000 Clear the screen.
  $B000,$01 Disable interrupts.
  $B001,$02 Stash #REGiy on the stack.
  $B003,$03 Set the border to black.
  $B006,$0D Write #N$00 to every byte from #N$4000 (screen buffer) to #N$5B00.
N $B013 Show the first picture.
  $B013,$03 Call #R$B074.
  $B016,$06 Call #R$B112 with a delay of #N($FF00).
N $B01C Show the title picture.
  $B01C,$06 Call #R$B1D1 to draw the picture at #R$A000.
N $B022 Print the name of this part.
  $B022,$05 Write #N$07 (white ink on black paper) to *#R$B280.
  $B027,$05 Call #R$B12D to print message #N$01.
N $B02C #PUSHS #SIM(start=$B003,stop=$B02C,sp=$FFF0)
. #UDGTABLE(default,centre)
. { #SCR$02(loading) }
. UDGTABLE#
. #POPS
  $B02C,$02 Restore #REGiy from the stack.
N $B02E Copy the code which loads the game into place, and run it.
  $B02E,$0B Copy #N($0038,$04,$04) bytes from #R$B03C to
. #R$5B00@main(Load_Game).
  $B039,$03 Jump to #R$5B00@main(Load_Game).

b $B03C Game Loading Code
@ $B03C label=Game_Loading_Code
D $B03C Copied to #R$5B00@main(Load_Game), where it is documented.
  $B03C,$38,$08

c $B074 Unpack Picture
@ $B074 label=Unpack_Picture
D $B074 Unpacks the Infogrames picture straight onto the screen. The pixels are
. stored as pairs of bytes: a count, then the byte to repeat. They fill each
. character cell from top to bottom before moving to the next cell.
E $B074 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$811D }
. { #INHERITANCE3,$B074 }
. LIST#
N $B074 #PUSHS #SIM(start=$B003,stop=$B016,sp=$FFF0)
. #UDGTABLE(default,centre)
. { #SCR$02(presents) }
. UDGTABLE#
. #POPS
  $B074,$03 Point #REGhl at #N$4000 (screen buffer).
  $B077,$03 Point #REGde at #R$9000.
@ $B07A label=Unpack_Picture_Pixels_Loop
  $B07A,$02 Fetch the next count, and move the data pointer on.
  $B07C,$03 Jump to #R$B0A0 if this is the end of the pixel data.
  $B07F,$01 Store the count in #REGb.
  $B080,$02 Fetch the byte to repeat, and move the data pointer on.
N $B082 Write the byte to the screen, and find the address of the next one.
@ $B082 label=Unpack_Picture_Write_Byte
  $B082,$01 Stash the byte on the stack.
  $B083,$01 Write the byte to the screen buffer.
  $B084,$01 Move down one pixel row.
  $B085,$01 Fetch the high byte of the screen address.
  $B086,$02,b$01 Keep only bits 0-2.
  $B088,$02 Jump to #R$B09B if this is still the same character cell.
  $B08A,$04 Move back to the top of the cell.
  $B08E,$03 Move to the next cell, and jump to #R$B09B if it is in the same
. third of the screen.
  $B091,$04 Move to the next third of the screen.
  $B095,$04 Jump to #R$B09B unless this is the end of the screen buffer.
  $B099,$02 Go back to the start of the screen buffer.
@ $B09B label=Unpack_Picture_Next_Byte
  $B09B,$01 Restore the byte from the stack.
  $B09C,$02 Decrease the count and loop back to #R$B082 until it is zero.
  $B09E,$02 Jump to #R$B07A.
N $B0A0 Unpack the colours. Each pair of bytes holds a count in the top five
. bits of the first byte, and the colours in the second.
@ $B0A0 label=Unpack_Picture_Colours
  $B0A0,$01 Point #REGhl at the colour data.
  $B0A1,$03 Point #REGde at #N$5800 (attribute buffer).
@ $B0A4 label=Unpack_Picture_Colours_Loop
  $B0A4,$02 Fetch the next count, and move the data pointer on.
  $B0A6,$02 Return if this is the end of the colour data.
  $B0A8,$06 Move the count down into bits 0-4.
  $B0AE,$03 This has no effect, as both paths continue at #R$B0B1.
@ $B0B1 label=Unpack_Picture_Get_Colours
  $B0B1,$01 Store the count in #REGb.
  $B0B2,$03 Call #R$B0C2.
  $B0B5,$01 Move the data pointer on.
@ $B0B6 label=Unpack_Picture_Write_Colours
  $B0B6,$02 Write the colours to the attribute buffer, and move to the next
. cell.
  $B0B8,$01 Switch to the shadow #REGaf register.
  $B0B9,$04 Return if this is the end of the attribute buffer.
  $B0BD,$01 Switch back to the normal #REGaf register.
  $B0BE,$02 Decrease the count and loop back to #R$B0B6 until it is zero.
  $B0C0,$02 Jump to #R$B0A4.

c $B0C2 Convert Colours
@ $B0C2 label=Convert_Colours
D $B0C2 Converts the two colour numbers in one byte of picture data into an
. attribute byte.
R $B0C2 HL Address of the colour numbers
R $B0C2 O:A Attribute byte
E $B0C2 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$816B }
. { #INHERITANCE3,$B0C2 }
. LIST#
  $B0C2,$01 Set #REGa to #N$00.
  $B0C3,$05 Modify the instruction at #R$B0D3 to use the top four bits.
  $B0C8,$05 Modify the instruction at #R$B0DB to use the bottom four bits.
  $B0CD,$02 Rotate once more, which restores the picture data.
  $B0CF,$04 Point #REGix at #R$B0F0.
  $B0D3,$03 Fetch the ink colour.
  $B0D6,$01 Store the ink colour in #REGc.
  $B0D7,$04 Point #REGix at #R$B0E0.
  $B0DB,$03 Fetch the paper colour.
  $B0DE,$01 Combine it with the ink colour.
  $B0DF,$01 Return.

b $B0E0 Paper Colours
@ $B0E0 label=Paper_Colours
D $B0E0 The paper bits for each colour number in the Infogrames picture. Colour
. numbers #N$00 and #N$01 are the other way round in #R$B291.
  $B0E0,$10,$08

b $B0F0 Ink Colours
@ $B0F0 label=Ink_Colours
D $B0F0 The ink bits for each colour number in the Infogrames picture. Colour
. numbers #N$00 and #N$01 are the other way round in #R$B2A1.
  $B0F0,$10,$08

c $B100 Multiply Numbers
@ $B100 label=Multiply_Numbers
D $B100 Multiplies two eight bit numbers.
R $B100 D First number
R $B100 E Second number
R $B100 O:DE Product
E $B100 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$81A9 }
. { #INHERITANCE3,$B100 }
. LIST#
  $B100,$02 Stash #REGbc and #REGhl on the stack.
  $B102,$04 Move the first number to the top half of #REGhl, and clear #REGd.
. #REGde now holds the second number.
  $B106,$02 Set a counter in #REGb for #N$08 bits.
@ $B108 label=Multiply_Numbers_Loop
  $B108,$03 Double the total, and jump to #R$B10C if no bit was shifted out.
  $B10B,$01 Add the second number to the total.
@ $B10C label=Multiply_Numbers_Next
  $B10C,$02 Decrease the counter and loop back to #R$B108 until it is zero.
  $B10E,$01 Move the product into #REGde.
  $B10F,$02 Restore #REGhl and #REGbc from the stack.
  $B111,$01 Return.

c $B112 Short Delay
@ $B112 label=Short_Delay
D $B112 Pauses for a length of time set by #REGhl.
R $B112 HL Length of the delay
E $B112 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$81BB }
. { #INHERITANCE3,$B112 }
. LIST#
  $B112,$01 Stash #REGaf on the stack.
@ $B113 label=Short_Delay_Loop
  $B113,$08 Waste some time, leaving everything unchanged.
  $B11B,$05 Decrease the delay and loop back to #R$B113 until it is zero.
  $B120,$01 Restore #REGaf from the stack.
  $B121,$01 Return.

c $B122 Print Newline
@ $B122 label=Print_Newline
D $B122 Moves the print position to column #N$02 of the next row.
E $B122 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$81CB }
. { #INHERITANCE3,$B122 }
. LIST#
  $B122,$01 Stash #REGhl on the stack.
  $B123,$06 Write #N$02 to the column in *#R$B2B1.
  $B129,$02 Move to the next row.
  $B12B,$01 Restore #REGhl from the stack.
  $B12C,$01 Return.

c $B12D Print Message
@ $B12D label=Print_Message
D $B12D Prints one of the messages at #R$B2B5. The game has its own copy of
. this routine.
R $B12D A Message number, counting from one
E $B12D View the equivalent code in;
. #LIST
. { #INHERITANCE2,$81D6 }
. { #INHERITANCE3,$B12D }
. LIST#
N $B12D Find the message.
  $B12D,$03 Point #REGhl at #R$B2B5.
  $B130,$03 Jump to #R$B13C if this is the first message.
  $B133,$01 Store the number of messages to skip in #REGb.
  $B134,$02 Set #REGa to the terminator, #N$7F.
@ $B136 label=Print_Message_Skip_Loop
  $B136,$04 Keep looping back to #R$B136 until the terminator is found.
  $B13A,$02 Decrease the number of messages to skip and loop back to #R$B136
. until it is zero.
N $B13C Print each character until the terminator is reached.
@ $B13C label=Print_Message_Loop
  $B13C,$02 Fetch the next character, and move the message pointer on.
  $B13E,$03 Return if this is the terminator.
  $B141,$04 Jump to #R$B15D if this is a newline.
  $B145,$04 Jump to #R$B162 if this sets the colour.
  $B149,$04 Jump to #R$B199 if this sets the print position.
  $B14D,$04 Jump to #R$B155 if this is any other control code.
  $B151,$04 Jump to #R$B158 if this is a character which can be printed.
@ $B155 label=Print_Message_Skip_Code
  $B155,$01 Skip the byte after the control code.
  $B156,$02 Jump to #R$B13C.
@ $B158 label=Print_Message_Character
  $B158,$03 Call #R$B1AA.
  $B15B,$02 Jump to #R$B13C.
@ $B15D label=Print_Message_Newline
  $B15D,$03 Call #R$B122.
  $B160,$02 Jump to #R$B13C.
N $B162 Set the colour. Values from #N$40 to #N$47 set the ink, and values
. from #N$50 to #N$57 set the paper.
@ $B162 label=Print_Message_Colour
  $B162,$01 Fetch the colour.
  $B163,$04 Jump to #R$B173 if it is less than #N$40.
  $B167,$04 Jump to #R$B176 if it is an ink colour.
  $B16B,$04 Jump to #R$B173 if it is less than #N$50.
  $B16F,$04 Jump to #R$B176 if it is a paper colour.
@ $B173 label=Print_Message_Skip_Colour
  $B173,$01 Ignore the colour.
  $B174,$02 Jump to #R$B13C.
@ $B176 label=Print_Message_Set_Colour
  $B176,$02,b$01 Keep only bits 0-2.
  $B178,$03 Modify the instruction at #R$B190 to use this colour number.
  $B17B,$03 Fetch the current colours from *#R$B280.
  $B17E,$04 Jump to #R$B18A if this is a paper colour.
  $B182,$04 Point #REGix at #R$B2A1.
  $B186,$02,b$01 Keep only the paper bits.
  $B188,$02 Jump to #R$B190.
@ $B18A label=Print_Message_Set_Paper
  $B18A,$04 Point #REGix at #R$B291.
  $B18E,$02,b$01 Keep only the ink bits.
@ $B190 label=Print_Message_Store_Colour
  $B190,$03 Add the new colour.
  $B193,$03 Write the new colours to *#R$B280.
  $B196,$01 Move the message pointer on.
  $B197,$02 Jump to #R$B13C.
N $B199 Set the print position. The row and column have #N$40 and #N$41 added.
@ $B199 label=Print_Message_Position
  $B199,$04 Fetch the row and column, and move the message pointer on.
  $B19D,$07 Subtract #N$4041 from them, using #REGhl.
  $B1A4,$03 Write the new print position to *#R$B2B1.
  $B1A7,$01 Restore the message pointer.
  $B1A8,$02 Jump to #R$B13C.

c $B1AA Print Character
@ $B1AA label=Print_Character
D $B1AA Prints a character using the font in the ROM, and moves the print
. position on.
R $B1AA A Character to print
E $B1AA View the equivalent code in;
. #LIST
. { #INHERITANCE2,$8253 }
. { #INHERITANCE3,$B1AA }
. LIST#
  $B1AA,$01 Stash #REGhl on the stack.
  $B1AB,$07 Move the print position on by one column.
  $B1B2,$02 Add one more column for the left margin, and move the position to
. #REGde.
  $B1B4,$03 Call #R$B24F.
  $B1B7,$0A Point #REGhl at the character in the ROM font.
  $B1C1,$02 Set a counter in #REGb for #N$08 pixel rows.
@ $B1C3 label=Print_Character_Loop
  $B1C3,$02 Copy one row of the character to the screen buffer.
  $B1C5,$02 Move to the next row of both.
  $B1C7,$02 Decrease the counter and loop back to #R$B1C3 until it is zero.
  $B1C9,$06 Write the current colours to the attribute buffer.
  $B1CF,$01 Restore #REGhl from the stack.
  $B1D0,$01 Return.

c $B1D1 Draw Picture
@ $B1D1 label=Draw_Picture
D $B1D1 Draws a picture made from character cells. The game uses the same
. picture format.
R $B1D1 HL Address of the picture
E $B1D1 View the equivalent code in;
. #LIST
. { #INHERITANCE2,$827A }
. { #INHERITANCE3,$B1D1 }
. LIST#
N $B1D1 Find the picture data.
  $B1D1,$07 Set the position in *#R$B2B3 to the top left of the screen.
  $B1D8,$03 Fetch the width, and move the picture pointer on.
  $B1DB,$02 Fetch the height.
  $B1DD,$01 Draw one row less than this.
  $B1DE,$01 Move the picture pointer on to the cells.
  $B1DF,$05 Call #R$B100 to find the size of the cell data.
  $B1E4,$01 Stash the cell pointer on the stack.
  $B1E5,$04 Write the address of the tiles, which follow the cells, to *#R$B27E.
  $B1E9,$06 Write two INC HL instructions to #R$B1FD. They are already there.
  $B1EF,$01 Restore the cell pointer from the stack.
N $B1F0 Draw each row of cells.
@ $B1F0 label=Draw_Picture_Row_Loop
  $B1F0,$04 Fetch the position from *#R$B2B3.
  $B1F4,$02 Add two columns for the left margin.
  $B1F6,$03 Call #R$B24F.
  $B1F9,$01 Stash the width and the row counter on the stack.
@ $B1FA label=Draw_Picture_Cell_Loop
  $B1FA,$03 Call #R$B20F.
@ $B1FD label=Draw_Picture_Next_Cell
  $B1FD,$02 Move the cell pointer on by two bytes.
  $B1FF,$02 Decrease the width counter and loop back to #R$B1FA until it is
. zero.
  $B201,$01 Restore the width and the row counter from the stack.
  $B202,$03 Decrease the row counter and jump to #R$B20E if it is zero.
  $B205,$07 Move the position down by one row.
  $B20C,$02 Jump to #R$B1F0.
@ $B20E label=Draw_Picture_Return
  $B20E,$01 Return.

c $B20F Draw Picture Cell
@ $B20F label=Draw_Picture_Cell
D $B20F Draws one character cell of a picture, with its colours.
R $B20F DE Address in the screen buffer
R $B20F HL Address of the cell
R $B20F IY Address in the attribute buffer
E $B20F View the equivalent code in;
. #LIST
. { #INHERITANCE2,$82B8 }
. { #INHERITANCE3,$B20F }
. LIST#
  $B20F,$03 Stash #REGbc, #REGhl and #REGde on the stack.
  $B212,$01 Set #REGa to #N$00.
  $B213,$05 Modify the instruction at #R$B239 to use the top four bits.
  $B218,$05 Modify the instruction at #R$B241 to use the bottom four bits.
  $B21D,$02 Rotate once more, which restores the picture data.
  $B21F,$0C Point #REGhl at the tile for this cell.
  $B22B,$02 Restore the screen address from the stack, but keep a copy there.
  $B22D,$02 Set a counter in #REGb for #N$08 pixel rows.
@ $B22F label=Draw_Picture_Cell_Loop_Rows
  $B22F,$02 Copy one row of the tile to the screen buffer.
  $B231,$02 Move to the next row of both.
  $B233,$02 Decrease the counter and loop back to #R$B22F until it is zero.
  $B235,$04 Point #REGix at #R$B2A1.
  $B239,$03 Fetch the ink colour.
  $B23C,$01 Store the ink colour in #REGc.
  $B23D,$04 Point #REGix at #R$B291.
  $B241,$03 Fetch the paper colour.
  $B244,$01 Combine it with the ink colour.
  $B245,$03 Write the colours to the attribute buffer.
  $B248,$02 Move to the next cell in the attribute buffer.
  $B24A,$02 Move to the next cell in the screen buffer.
  $B24C,$02 Restore #REGhl and #REGbc from the stack.
  $B24E,$01 Return.

c $B24F Calculate Screen Address
@ $B24F label=Calculate_Screen_Address
D $B24F Converts a row and column into addresses in the screen buffer and the
. attribute buffer.
R $B24F D Row
R $B24F E Column
R $B24F O:DE Address in the screen buffer
R $B24F O:IY Address in the attribute buffer
E $B24F View the equivalent code in;
. #LIST
. { #INHERITANCE2,$82F8 }
. { #INHERITANCE3,$B24F }
. LIST#
  $B24F,$02 Stash #REGaf and #REGhl on the stack.
N $B251 Calculate the attribute buffer address.
  $B251,$08 Set #REGhl to the row multiplied by #N$20.
  $B259,$01 Stash the row and column on the stack.
  $B25A,$03 Add the column and #N$5800 (attribute buffer).
  $B25D,$03 Copy the address to #REGiy (using the stack).
  $B260,$02 Restore the row and column, and #REGhl, from the stack.
N $B262 Calculate the screen buffer address.
  $B262,$01 Copy the row to #REGa.
  $B263,$06 Jump to #R$B273 with #REGd set to #N$40 if the row is in the top
. third of the screen.
  $B269,$06 Jump to #R$B273 with #REGd set to #N$48 if the row is in the middle
. third of the screen.
  $B26F,$04 Set #REGd to #N$50 for the bottom third of the screen.
@ $B273 label=Calculate_Screen_Address_Low
  $B273,$02 Restore the row within this third.
  $B275,$03 Multiply it by #N$20.
  $B278,$02 Add the column, and store the result in #REGe.
  $B27A,$01 Restore #REGaf from the stack.
  $B27B,$01 Return.

b $B27C Display Workspace
@ $B27C label=Display_Workspace
D $B27C Holds the state of the printing and drawing routines.
  $B27C,$02
W $B27E,$02 Address of the tiles for the picture being drawn.
  $B280,$01 Current print colours.
  $B281,$10,$08

b $B291 Cell Paper Colours
@ $B291 label=Cell_Paper_Colours
D $B291 The paper bits for each colour number, used for messages and the title
. picture.
  $B291,$10,$08

b $B2A1 Cell Ink Colours
@ $B2A1 label=Cell_Ink_Colours
D $B2A1 The ink bits for each colour number, used for messages and the title
. picture.
  $B2A1,$10,$08

g $B2B1 Print Position
@ $B2B1 label=Print_Position
D $B2B1 The column, then the row, where the next character is printed.
B $B2B1,$02,$01

g $B2B3 Picture Position
@ $B2B3 label=Picture_Position
D $B2B3 The column, then the row, where the next row of the picture is drawn.
B $B2B3,$02,$01

t $B2B5 Messaging: Part Names
@ $B2B5 label=Messaging_Part_Names
N $B2B5 Message #N$01.
B $B2B5,$03 Set the print position.
  $B2B8,$0F "#STR$B2B8,$00,$0F"
B $B2C7,$01 Terminator.
N $B2C8 Message #N$02.
B $B2C8,$03 Set the print position.
  $B2CB,$0E "#STR$B2CB,$00,$0E"
B $B2D9,$01 Terminator.
N $B2DA Message #N$03.
B $B2DA,$03 Set the print position.
  $B2DD,$0C "#STR$B2DD,$00,$0C"
B $B2E9,$01 Terminator.

b $B2EA Leftover Code
@ $B2EA label=Leftover_Code
D $B2EA A second copy of the end of #R$B24F. It is never used.
  $B2EA,$12,$08

i $B2FC
