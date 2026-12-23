// 5. Write a code that will input 3 numbers then identify the smallest.

#include <stdio.h>

int main() 
{
    int num_1;
    int num_2;
    int num_3;

    printf("Enter the first number: ");
    scanf("%d", &num_1);

    printf("Enter the second number: ");
    scanf("%d", &num_2);
    
    printf("Enter the third number: ");
    scanf("%d", &num_3);

    if (num_1 <= num_2 && num_1 <= num_3) {
        printf("\nThe first number(%d) is the smallest number!", num_1);
    }
    else if (num_2 <= num_1 && num_2 <= num_3) {
        printf("\nThe second number(%d) is the smallest number!", num_2);
    }
    else if (num_3 <= num_1 && num_3 <= num_2) {
        printf("\nThe third number(%d) is the smallest number!", num_3);
    }

    return 0;
}
