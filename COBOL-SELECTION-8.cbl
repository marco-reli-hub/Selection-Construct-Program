      *    8. Revise your Sales problem in Sequence constructs by
      *       computing and displaying the sales commission base the
      *       given below: Sales<=15000, Commission is 15% of the
      *       total sales Sales<=20000, 20% Sales<=25,000, 25%
      *       Sales<=30,000, 30% Sales>30,000, 40%.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SELECTION-8-PROGRAM.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  TOTAL-SALE                  PIC 9(9)V99.
       01  COMMISSION                  PIC 9(9)V99.

       01  DISPLAY-TOTAL-SALE          PIC ZZZ,ZZ9.99.
       01  DISPLAY-COMMISSION          PIC ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           DISPLAY "Enter your total sales: "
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

           DISPLAY "Total Sales : " DISPLAY-TOTAL-SALE
           DISPLAY "Commission  : " DISPLAY-COMMISSION

           STOP RUN.
       END PROGRAM SELECTION-8-PROGRAM.
