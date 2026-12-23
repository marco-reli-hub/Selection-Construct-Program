// 2. Write a code that will input for a number then identify whether the number is positive or negative.

#include <stdio.h>

int main() 
{
    int number;

    printf("Enter a number: ");
    scanf("%d", &number);

    if (number > 0) {
        printf("%d is a positive number!");
    } 
    else if (number < 0) {
        printf("%d is a negative number!");
    } 
    else {
        printf("%d is a neutral number!");
    }
    
    return 0;
}
