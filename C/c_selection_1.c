// 1. Revise your Grade code in Sequence constructs by identifying the remarks whether the average grade is Passed or Failed. 
// If average is greater than or equal to 75 then passed else failed.

#include <stdio.h>

int main() 
{
    int prelim;
	int midterm;
	int finals;
	int average;

	printf("Enter your prelim grade: ");
	scanf("%d", &prelim);

	printf("Enter your midterm grade: ");
	scanf("%d", &midterm);

	printf("Enter your finals grade: ");
	scanf("%d", &finals);

	average = (prelim + midterm + finals) / 3;
	printf("\nGeneral Average: %d \n", average);
	
	if (average >= 75) {
		printf("You passed the semester! \n");
	}
	else {
		printf("You failed the semester! \n");
	}

    return 0;
}
