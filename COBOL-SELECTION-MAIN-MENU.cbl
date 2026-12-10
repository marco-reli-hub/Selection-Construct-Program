      *    Write a main menu for all the selection COBOL codes

       IDENTIFICATION DIVISION.
       PROGRAM-ID. MAIN-MENU-PROGRAM.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *    Main Menu Variables:
       01  CHOOSE                      PIC 9(2) VALUE 11.

      *    Passed or Failed Average Variables:
       01  PRELIM                      PIC 9(2)V99.
       01  MIDTERM                     PIC 9(2)V99.
       01  FINALS                      PIC 9(2)V99.
       01  AVERAGE                     PIC 9(2)V99.

      *    Positive or Negative Number Variable:
       01  PN-USER-INPUT               PIC S9(5).

      *    Odd or Even Number Variables:
       01  OE-USER-INPUT               PIC S9(5).
       01  OE-REMAINDERS               PIC S9(5).

      *    Largest Number Variables:
       01  LN-NUMBER-1                 PIC S9(3).
       01  LN-NUMBER-2                 PIC S9(3).
       01  DISPLAY-LN-NUM-1            PIC ZZ9.
       01  DISPLAY-LN-NUM-2            PIC ZZ9.

      *    Smallest Number Variables:
       01  SN-NUMBER-1                 PIC S9(3).
       01  SN-NUMBER-2                 PIC S9(3).
       01  SN-NUMBER-3                 PIC S9(3).
       01  SMALLEST                    PIC S9(3).
       01  DISPLAY-SMALLEST            PIC ZZ9.

      *    GWA Grading System Variables:
       01  GS-AVERAGE                  PIC 9(2)V99.
       01  GS-GWA                      PIC 9(2)V99.

      *    Wether Temperature Variables:
       01  TEMPERATURE                 PIC S9(5).

      *    Total Sales Commission Variables:
       01  TOTAL-SALE                  PIC 9(5).
       01  COMMISSION                  PIC 9(9)V99.
       01  DISPLAY-TOTAL-SALE          PIC ZZZ,ZZZ,ZZ9.99.
       01  DISPLAY-COMMISSION          PIC ZZZ,ZZZ,ZZ9.99.

      *    Day Format Variables:
       01  DAY-INPUT                   PIC 9(2).

      *    Vowel or Consonant Letter Variable:
       01  CHAR                        PIC X.

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           DISPLAY "[-------------------------------------------------]"
           DISPLAY "[              SELECTION MAIN MENU                ]"
           DISPLAY "[-------------------------------------------------]"
           DISPLAY "[ 0 : Exit Main Menu.                             ]"
           DISPLAY "[ 1 : Passed or Failed GWA.                       ]"
           DISPLAY "[ 2 : Positive or Negative Number.                ]"
           DISPLAY "[ 3 : Odd or Even Number.                         ]"
           DISPLAY "[ 4 : Largest Number.                             ]"
           DISPLAY "[ 5 : Smallest Number.                            ]"
           DISPLAY "[ 6 : GWA Grading System.                         ]"
           DISPLAY "[ 7 : Wether Temperature.                         ]"
           DISPLAY "[ 8 : Total Sales Commission.                     ]"
           DISPLAY "[ 9 : Day Format.                                 ]"
           DISPLAY "[ 10: Vowel or Consonant Letter.                  ]"
           DISPLAY "[-------------------------------------------------]"
           DISPLAY " "

           PERFORM UNTIL CHOOSE = 0
               DISPLAY "_______________________________________________"
               DISPLAY "Choose a Program to Run: "
               ACCEPT CHOOSE
               DISPLAY " "

               EVALUATE CHOOSE
               WHEN 1
                   DISPLAY "Passed of Failed Average Program"
                   DISPLAY "Enter Prelim Grade: "
                   ACCEPT PRELIM
                   DISPLAY "Enter Midterms Grade: "
                   ACCEPT MIDTERM
                   DISPLAY "Enter Finals Grade: "
                   ACCEPT FINALS

                   COMPUTE AVERAGE = (PRELIM + MIDTERM + FINALS) / 3

                   DISPLAY "Average: " AVERAGE

                   IF AVERAGE >= 75
                        DISPLAY "Remarks: PASSED"
                   ELSE
                        DISPLAY "Remarks: FAILED"
                   END-IF
                   DISPLAY " "

               WHEN 2
                   DISPLAY "Positive or Negative Number Program"
                   DISPLAY "Enter a number: "
                   ACCEPT PN-USER-INPUT

                   IF PN-USER-INPUT > 0
                       DISPLAY "The number is positive"
                   ELSE
                       DISPLAY "The number is negative"
                   END-IF
                   DISPLAY " "

               WHEN 3
                   DISPLAY "Odd or Even Number Program"
                   DISPLAY "Enter a number: "
                   ACCEPT OE-USER-INPUT

                   DIVIDE OE-USER-INPUT BY 2 GIVING OE-USER-INPUT
                       REMAINDER OE-REMAINDERS

                   IF OE-REMAINDERS = 0
                        DISPLAY "The number is Even"
                   ELSE
                        DISPLAY "The number is Odd"
                   END-IF
                   DISPLAY " "

               WHEN 4
                   DISPLAY "Biggest Number Program"
                   DISPLAY "Enter first number: "
                   ACCEPT LN-NUMBER-1
                   DISPLAY "Enter second number: "
                   ACCEPT LN-NUMBER-2

                   MOVE LN-NUMBER-1 TO DISPLAY-LN-NUM-1
                   MOVE LN-NUMBER-2 TO DISPLAY-LN-NUM-2

                   IF LN-NUMBER-1 > LN-NUMBER-2
                        DISPLAY "The largest number is: "
                        DISPLAY-LN-NUM-1
                   ELSE
                        DISPLAY "The largest number is: "
                        DISPLAY-LN-NUM-2
                   END-IF
                   DISPLAY " "

               WHEN 5
                   DISPLAY "Smallest Number Program"
                   DISPLAY "Enter number 1: "
                   ACCEPT SN-NUMBER-1
                   DISPLAY "Enter number 2: "
                   ACCEPT SN-NUMBER-2
                   DISPLAY "Enter number 3: "
                   ACCEPT SN-NUMBER-3

                   IF SN-NUMBER-1 <= SN-NUMBER-2 AND
                       SN-NUMBER-1 <= SN-NUMBER-3
                       MOVE SN-NUMBER-1 TO SMALLEST
                   ELSE
                       IF SN-NUMBER-2 <= SN-NUMBER-1 AND
                           SN-NUMBER-2 <= SN-NUMBER-3
                           MOVE SN-NUMBER-2 TO SMALLEST
                       ELSE
                           MOVE SN-NUMBER-3 TO SMALLEST
                       END-IF
                   END-IF

                   MOVE SMALLEST TO DISPLAY-SMALLEST
                   DISPLAY "The Smallest Number is: " DISPLAY-SMALLEST
                   DISPLAY " "

               WHEN 6
                   DISPLAY "Average System Program"
                   DISPLAY "Enter your general average: "
                   ACCEPT GS-AVERAGE

                   EVALUATE TRUE
                   WHEN GS-AVERAGE >= 97 AND GS-AVERAGE <= 100
                       MOVE 1.0 TO GS-GWA
                   WHEN GS-AVERAGE >= 94 AND GS-AVERAGE <= 96
                       MOVE 1.25 TO GS-GWA
                   WHEN GS-AVERAGE >= 91 AND GS-AVERAGE <= 93
                       MOVE 1.5 TO GS-GWA
                   WHEN GS-AVERAGE >= 88 AND GS-AVERAGE <= 90
                       MOVE 1.75 TO GS-GWA
                   WHEN GS-AVERAGE >= 86 AND GS-AVERAGE <= 88
                       MOVE 2.0 TO GS-GWA
                   WHEN GS-AVERAGE >= 82 AND GS-AVERAGE <= 84
                       MOVE 2.25 TO GS-GWA
                   WHEN GS-AVERAGE >= 79 AND GS-AVERAGE <= 81
                       MOVE 2.5 TO GS-GWA
                   WHEN GS-AVERAGE >= 76 AND GS-AVERAGE <= 78
                       MOVE 2.75 TO GS-GWA
                   WHEN GS-AVERAGE = 75
                       MOVE 3.0 TO GS-GWA
                   WHEN GS-AVERAGE < 75
                       MOVE 5.0 TO GS-GWA
                   END-EVALUATE

                   DISPLAY "GWA: " GS-GWA
                   DISPLAY " "

               WHEN 7
                   DISPLAY "Whether Temperature Program"
                   DISPLAY "Enter the temperature: "
                   ACCEPT TEMPERATURE

                   EVALUATE TRUE
                   WHEN TEMPERATURE < 0
                       DISPLAY "Freezing weather"
                   WHEN TEMPERATURE < 10
                       DISPLAY "Very Cold weather"
                   WHEN TEMPERATURE < 20
                       DISPLAY "Cold weather"
                   WHEN TEMPERATURE < 30
                       DISPLAY "Normal in Temp"
                   WHEN TEMPERATURE < 40
                       DISPLAY "It's Hot"
                   WHEN OTHER
                       DISPLAY "It's Very Hot"
                   END-EVALUATE
                   DISPLAY " "

               WHEN 8
                   DISPLAY "Total Sale Commission Program"
                   DISPLAY "Compute Total Sales Program"
                   DISPLAY "Enter your total sale: "
                   ACCEPT TOTAL-SALE

                   EVALUATE TRUE
                   WHEN TOTAL-SALE <= 15000
                        COMPUTE COMMISSION = TOTAL-SALE * 0.15
                   WHEN TOTAL-SALE <= 20000
                        COMPUTE COMMISSION = TOTAL-SALE * 0.20
                   WHEN TOTAL-SALE <= 25000
                        COMPUTE COMMISSION = TOTAL-SALE * 0.25
                   WHEN TOTAL-SALE <= 30000
                        COMPUTE COMMISSION = TOTAL-SALE * 0.30
                   WHEN OTHER
                        COMPUTE COMMISSION = TOTAL-SALE * 0.40
                   END-EVALUATE

                   MOVE TOTAL-SALE TO DISPLAY-TOTAL-SALE
                   MOVE COMMISSION TO DISPLAY-COMMISSION

                   DISPLAY "Salesman Info ----------------------------"
                   DISPLAY "Total Sales : " DISPLAY-TOTAL-SALE
                   DISPLAY "Commission  : " DISPLAY-COMMISSION
                   DISPLAY " "

               WHEN 9
                   DISPLAY "Day Format Program"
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
                   DISPLAY " "

               WHEN 10
                   DISPLAY "Vowel or Consonant Letter Program"
                   DISPLAY "Enter an alphabet: "
                   ACCEPT CHAR

                   EVALUATE CHAR
                   WHEN "a"
                       DISPLAY "The alphabet is a vowel."
                   WHEN "e"
                       DISPLAY "The alphabet is a vowel."
                   WHEN "i"
                       DISPLAY "The alphabet is a vowel."
                   WHEN "o"
                       DISPLAY "The alphabet is a vowel."
                   WHEN "u"
                       DISPLAY "The alphabet is a vowel."
                   WHEN OTHER
                       DISPLAY "The alphabet is a consonant."
                   END-EVALUATE
                   DISPLAY " "

               WHEN 0
                   DISPLAY " -- You Exited the Program. -- "
                   DISPLAY " "

               WHEN OTHER
                   DISPLAY " -- Invalid Input. -- "
                   DISPLAY " "

               END-EVALUATE
           END-PERFORM.
           STOP RUN.
       END PROGRAM MAIN-MENU-PROGRAM.
