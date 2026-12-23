 // Make a main menu for all the selection codes.

#include <stdio.h>

int main()
{
    // Variables Initialization and declaration
    int choice;

    int prelim; 
    int midterm;
    int finals;
    int average;

    int integer_number;

    int parity_number;

    int largest_num_1;
    int largest_num_2;

    int smallest_num_1;
    int smallest_num_2; 
    int smallest_num_3;

    int GWA_prelim; 
    int GWA_midterm;
    int GWA_finals;
    int GWA_average;

    int temperature;

    char salesman_name[50];
    char salesman_number[50];
    int unit_sold;
    int unit_price;
    int total_sales;
    int commission;

    int day;

    char letter;

    printf("This is the Main Menu for all the Selection Coding Projects!\n");
    printf("[ Main Menu:                                                   ]\n");
    printf("[ 0 - Exit!                                                    ]\n");
    printf("[ 1 - Passed or Failed Grade.                                  ]\n");
    printf("[ 2 - Positive or Negative Number.                             ]\n");
    printf("[ 3 - Even or Odd Number.                                      ]\n");
    printf("[ 4 - Largest Number.                                          ]\n");
    printf("[ 5 - Smallest Number.                                         ]\n");
    printf("[ 6 - GWA Average.                                             ]\n");
    printf("[ 7 - Weather Temperature.                                     ]\n");
    printf("[ 8 - Total Sales Commission.                                  ]\n");
    printf("[ 9 - Day Format.                                              ]\n");
    printf("[10 - Vowel or Consonant Letter.                               ]\n");

    do {
        printf(" \n");
        printf("================================================================\n");
        printf("Enter a number: ");
        scanf("%d", &choice);
        printf("================================================================\n");
        printf(" \n");

        switch (choice) {
        case 1:
            printf("1 - Passed or Failed Grade.\n\n");

            printf("Enter your prelim grade: ");
            scanf("%d", &prelim);
            printf("Enter your midterm grade: ");
            scanf("%d", &midterm);
            printf("Enter your finals grade: ");
            scanf("%d", &finals);

            average = (prelim + midterm + finals) / 3;

            printf("\nGeneral Average: %d \n", average);
            if (average >= 75) {
                printf("You passed the semester!\n");
            }
            else {
                printf("You failed the semester!\n");
            }
            printf("\n");
            break;

        case 2:
            printf("2 - Positive or Negative Number.\n\n");

            printf("Enter a number: ");
            scanf("%d", &integer_number);

            if (integer_number > 0) {
                printf("%d is a positive number!\n", integer_number);
            }
            else if (integer_number < 0) {
                printf("%d is a negative number!\n", integer_number);
            }
            else {
                printf("%d is a neutral number!\n", integer_number);
            }
            printf("\n");
            break;

        case 3:
            printf("3 - Even or Odd Number.\n\n");

            printf("Enter a number: ");
            scanf("%d", &parity_number);

            if (parity_number % 2 == 0) {
                printf("%d is an even number!\n", parity_number);
            }
            else {
                printf("%d is an odd number!\n", parity_number);
            }
            printf("\n");
            break;

        case 4:
            printf("4 - Largest Number.\n\n");

            printf("Enter the first number: ");
            scanf("%d", &largest_num_1);
            printf("Enter the second number: ");
            scanf("%d", &largest_num_2);

            if (largest_num_1 > largest_num_2) {
                printf("The first number(%d) is bigger than the second number(%d).\n", largest_num_1, largest_num_2);
            }
            else if (largest_num_2 > largest_num_1) {
                printf("The second number(%d) is bigger than the first number(%d).\n", largest_num_2, largest_num_1);
            }
            else {
                printf("The first number(%d) and the second number(%d) are the same number!\n", largest_num_1, largest_num_2);
            }
            printf("\n");
            break;

        case 5:
            printf("5 - Smallest Number.\n\n");

            printf("Enter the first number: ");
            scanf("%d", &smallest_num_1);
            printf("Enter the second number: ");
            scanf("%d", &smallest_num_2);
            printf("Enter the third number: ");
            scanf("%d", &smallest_num_3);

            if (smallest_num_1 <= smallest_num_2 && smallest_num_1 <= smallest_num_3) {
                printf("The first number(%d) is the smallest number!\n", smallest_num_1);
            }
            else if (smallest_num_2 <= smallest_num_1 && smallest_num_2 <= smallest_num_3) {
                printf("The second number(%d) is the smallest number!\n", smallest_num_2);
            }
            else if (smallest_num_3 <= smallest_num_1 && smallest_num_3 <= smallest_num_2) {
                printf("The third number(%d) is the smallest number!\n", smallest_num_3);
            }
            printf("\n");
            break;

        case 6:
            printf("6 - GWA Average.\n\n");

            printf("Enter your prelim grade: ");
            scanf("%d", &GWA_prelim);
            printf("Enter your midterm grade: ");
            scanf("%d", &GWA_midterm);
            printf("Enter your finals grade: ");
            scanf("%d", &GWA_finals);

            GWA_average = (GWA_prelim + GWA_midterm + GWA_finals) / 3;
            printf("\nGeneral Average: %d \n", GWA_average);

            if (GWA_average >= 75) {
                printf("You passed the semester!\n");
            }
            else {
                printf(" You failed the semester!\n");
            }

            if (GWA_average >= 97 && GWA_average <= 100) {
                printf("Your GPA is 1.0!\n");
            }
            else if (GWA_average >= 94 && GWA_average <= 96) {
                printf("Your GPA is 1.25!\n");
            }
            else if (GWA_average >= 91 && GWA_average <= 93) {
                printf("Your GPA is 1.5!\n");
            }
            else if (GWA_average >= 88 && GWA_average <= 90) {
                printf("Your GPA is 1.75!\n");
            }
            else if (GWA_average >= 86 && GWA_average <= 87) {
                printf("Your GPA is 2.0!\n");
            }
            else if (GWA_average >= 82 && GWA_average <= 85) {
                printf("Your GPA is 2.25!\n");
            }
            else if (GWA_average >= 79 && GWA_average <= 81) {
                printf("Your GPA is 2.5!\n");
            }
            else if (GWA_average >= 76 && GWA_average <= 78) {
                printf("Your GPA is 2.75!\n");
            }
            else if (GWA_average == 75) {
                printf("Your GPA 3.0!\n");
            }
            else if (GWA_average >= 0 && GWA_average <= 74) {
                printf("Your GPA 5.0!\n");
            }
            else {
                printf("Invalid Grade!\n");
            }
            printf("\n");
            break;

        case 7:
            printf("7 - Weather Temperature.\n\n");

            printf("Enter the temperature: ");
            scanf("%d", &temperature);

            if (temperature < 0) {
                printf("It's freezing weather!\n");
            }
            else if (temperature > 0 && temperature <= 10) {
                printf("It's very cold weather!\n");
            }
            else if (temperature > 10 && temperature <= 20) {
                printf("It's cold weather!\n");
            }
            else if (temperature > 20 && temperature <= 30) {
                printf("It's normal weather!\n");
            }
            else if (temperature > 30 && temperature <= 40) {
                printf("It's hot weather\n");
            }
            else if (temperature > 40) {
                printf("It's very hot weather!\n");
            }
            printf("\n");
            break;

        case 8:
            printf("8 - Total Sales Commission.\n\n");

            printf("Enter your name: ");
            scanf("%s", &salesman_name);
            printf("Enter your number: ");
            scanf("%s", &salesman_number);
            printf("Enter your unit sold: ");
            scanf("%d", &unit_sold);
            printf("Enter your unit price: ");
            scanf("%d", &unit_price);

            total_sales = unit_sold * unit_price;

            printf("\nINFO ----------------------------------------------\n");
            printf("Salesman Name    : %s \n", salesman_name);
            printf("Salesman Number  : %s \n", salesman_number);
            printf("Total Sales      : %d \n", total_sales);

            if (total_sales <= 15000) {
                commission = total_sales * 0.15;
                printf("Commission       : %d \n", commission);
            }
            else if (total_sales <= 20000) {
                commission = total_sales * 0.20;
                printf("Commission       : %d \n", commission);
            }
            else if (total_sales <= 25000) {
                commission = total_sales * 0.25;
                printf("Commission       : %d \n", commission);
            }
            else if (total_sales <= 30000) {
                commission = total_sales * 0.30;
                printf("Commission       : %d \n", commission);
            }
            else if (total_sales > 30000) {
                commission = total_sales * 0.40;
                printf("Commission       : %d \n", commission);
            }
            printf("\n");
            break;

        case 9:
            printf("9 - Day Format.\n\n");

            printf("Enter a number (1-7): ");
            scanf("%d", &day);

            switch (day) {
            case 1:
                printf("It's Monday!\n");
                break;
            case 2:
                printf("It's Tuesday!\n");
                break;
            case 3:
                printf("It's Wednesday!\n");
                break;
            case 4:
                printf("It's Thursday!\n");
                break;
            case 5:
                printf("It's Friday!\n");
                break;
            case 6:
                printf("It's Saturday!\n");
                break;
            case 7:
                printf("It's Sunday!\n");
                break;
            default:
                printf("Invalid Input!\n");
                break;
            }
            printf("\n");
            break;

        case 10:
            printf("10 - Vowel or Consonant Letter.\n\n");
            
            printf("Enter a letter: ");
            scanf(" %c", &letter);

            switch (letter) {
            case 'a':
                printf("It's a vowel letter!");
                break;
            case 'e':
                printf("It's a vowel letter!");
                break;
            case 'i':
                printf("It's a vowel letter!");
                break;
            case 'o':
                printf("It's a vowel letter!");
                break;
            case 'u':
                printf("It's a vowel letter!");
                break;
            case 'A':
                printf("It's a vowel letter!");
                break;
            case 'E':
                printf("It's a vowel letter!");
                break;
            case 'I':
                printf("It's a vowel letter!");
                break;
            case 'O':
                printf("It's a vowel letter!");
                break;
            case 'U':
                printf("It's a vowel letter!");
                break;
            default:
                printf("It's a consonant letter!");
                break;
            }

            printf("\n");
            break;

        case 0:
            printf("\n --- Exited! --- \n\n");
            break;

        default:
            printf("\n --- Invalid Input! --- \n\n");
            break;
        }
    } while (choice != 0);

    return 0;
}
