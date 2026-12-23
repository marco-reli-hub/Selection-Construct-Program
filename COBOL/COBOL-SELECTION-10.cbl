      *    10. Write a code to check whether an alphabet is a
      *        vowel or a consonant.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SELECTION-10-PROGRAM.
       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  CHAR       PIC X.

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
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

           STOP RUN.
       END PROGRAM SELECTION-10-PROGRAM.
