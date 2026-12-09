      *    7. Write a code to read temperature in centigrade and
      *       display a suitable message according to the temperature
      *       state below: Temp < 0 then Freezing weather, Temp 0-10
      *       then Very Cold weather, Temp 10-20 then Cold weather,
      *       Temp 20-30 then Normal in Temp, Temp 30-40 then Its Hot,
      *       Temp >=40 then Its Very Hot.

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SELECTION-7-PROGRAM.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  TEMPERATURE     PIC S9(5).

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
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
               DISPLAY "Normal Temperature"
           WHEN TEMPERATURE < 40
               DISPLAY "It's Hot"
           WHEN OTHER
               DISPLAY "It's Very Hot"
           END-EVALUATE

           STOP RUN.
       END PROGRAM SELECTION-7-PROGRAM.
