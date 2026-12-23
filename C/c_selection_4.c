// 4. Write a code that will input for 2 numbers then identify which of the two is the largest.

#include <stdio.h>

int main()
{
    int num_1;
    int num_2;

    printf("Enter the first number: ");
    scanf("%d", &num_1);
    
    printf("Enter the second number: ");
    scanf("%d", &num_2);

    if (num_1 > num_2) {
        printf("\nThe first number(%d) is bigger than the second number(%d).", num_1, num_2);
    }
    else if (num_2 > num_1) {
        printf("\nThe second number(%d) is bigger than the first number(%d).", num_2, num_1);
    }
    else {
        printf("\nThe first number(%d) and the second number(%d) are the same number!", num_1, num_2);
    }
    
    return 0;
}
