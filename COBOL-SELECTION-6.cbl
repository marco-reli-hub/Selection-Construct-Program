      *    6. Revise exercise #1 in selection problems by determining
      *       the equivalent grade of the computed average:
      *       97-100= 1.0, 94-96= 1.25, 91-93= 1.5, 88-90= 1.75,
      *       86-88= 2.0, 82-84= 2.25, 79-81= 2.5, 76-78= 2.75, 75= 3.0
      *       else 5.0

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SELECTION-6-PROGRAM.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  AVERAGE         PIC 9(2)V99.
       01  GWA             PIC 9(2)V99.

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           DISPLAY "Enter your general average: "
           ACCEPT AVERAGE

           EVALUATE TRUE
           WHEN AVERAGE >= 97 AND AVERAGE <= 100
               MOVE 1.0 TO GWA
           WHEN AVERAGE >= 94 AND AVERAGE <= 96
               MOVE 1.25 TO GWA
           WHEN AVERAGE >= 91 AND AVERAGE <= 93
               MOVE 1.5 TO GWA
           WHEN AVERAGE >= 88 AND AVERAGE <= 90
               MOVE 1.75 TO GWA
           WHEN AVERAGE >= 86 AND AVERAGE <= 88
               MOVE 2.0 TO GWA
           WHEN AVERAGE >= 82 AND AVERAGE <= 84
               MOVE 2.25 TO GWA
           WHEN AVERAGE >= 79 AND AVERAGE <= 81
               MOVE 2.5 TO GWA
           WHEN AVERAGE >= 76 AND AVERAGE <= 78
               MOVE 2.75 TO GWA
           WHEN AVERAGE = 75
               MOVE 3.0 TO GWA
           WHEN AVERAGE < 75
               MOVE 5.0 TO GWA
           END-EVALUATE

           DISPLAY "GWA: " GWA

           STOP RUN.
       END PROGRAM SELECTION-6-PROGRAM.
