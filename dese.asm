org 0000h
 mov r2,#05h               //Outer loop count

 up1:mov DPTR,#5000h       //Starting address
 mov r1,#04h               //Inner loop count

 up: movx A,@DPTR          //Read first number
 mov r3,A
 inc DPTR
 movx A,@DPTR              //Read next number
 mov r4,A
 clr C
 subb A,R3                 //Compare two numbers
 jc down                  //Skip if in correct order

 dec DPL
 mov A,r4
 movx @DPTR,A              //Swap numbers
 inc DPTR
 mov A,r3
 movx @DPTR,A

 down:djnz r1,up           //Repeat INNER loop
 djnz r2,up1               //Repeat OUTER loop

here:sjmp here
 end