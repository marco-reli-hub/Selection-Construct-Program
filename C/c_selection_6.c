// 6. Revise exercise #1 in selection problems by determining the equivalent grade of the computed average: 
// 97-100 = 1.0 | 94-96 = 1.25 | 91-93 = 1.5 | 88-90 = 1.75 | 86-88 = 2.0 | 82-84 = 2.25 | 79-81 = 2.5 | 76-78 = 2.75 | 75 = 3.0 else 5.0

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
		printf("You passed the semester!\n");
	}
	else {
		printf("You failed the semester!\n");
	}

	if (average >= 97 && average <= 100) {
		printf("Your GPA is 1.0!");
	}
	else if (average >= 94 && average <= 96) {
		printf("Your GPA is 1.25!");
	}
	else if (average >= 91 && average <= 93) {
		printf("Your GPA is 1.5!");
	}
	else if (average >= 88 && average <= 90) {
		printf("Your GPA is 1.75!");
	}
	else if (average >= 86 && average <= 87) {
		printf("Your GPA is 2.0!");
	}
	else if (average >= 82 && average <= 85) {
		printf("Your GPA is 2.25!");
	}
	else if (average >= 79 && average <= 81) {
		printf("Your GPA is 2.5!");
	}
	else if (average >= 76 && average <= 78) {
		printf("Your GPA is 2.75!");
	}
	else if (average == 75) {
		printf("Your GPA 3.0!");
	}
	else if (average >= 0 && average <= 74) {
		printf("Your GPA 5.0!");
	}
	else {
		printf("Invalid Grade!");
	}

	return 0;
}
