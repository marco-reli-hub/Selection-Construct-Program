      *    9. Write a code to read any day number in integer and
      *       display the day name in word format.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SELECTION-9-PROGRAM.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  DAY-INPUT          PIC 9(2).

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           DISPLAY "Enter a number (1-7): "
           ACCEPT DAY-INPUT

           EVALUATE DAY-INPUT
           WHEN 1
               DISPLAY "Monday"
           WHEN 2
               DISPLAY "Tuesday"
           WHEN 3
               DISPLAY "Wednesday"
           WHEN 4
               DISPLAY "Thursday"
           WHEN 5
               DISPLAY "Friday"
           WHEN 6
               DISPLAY "Saturday"
           WHEN 7
               DISPLAY "Sunday"
           WHEN OTHER
               DISPLAY "Invalid Input"
           END-EVALUATE

           STOP RUN.
       END PROGRAM SELECTION-9-PROGRAM.
