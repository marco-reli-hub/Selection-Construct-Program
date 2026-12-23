// 3. Write a code that will input for a number then identify whether odd or even number.

#include <stdio.h>

int main() 
{
    int number;

    printf("Enter a number: ");
    scanf("%d", &number);

    if (number % 2 == 0) {
        printf("%d is an even number!");
    }
    else {
        printf("%d is an odd number!");
    }
    
    return 0;
}
