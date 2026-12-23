// 10. Write a code to check whether an alphabet is a vowel or a consonant.

#include <stdio.h>

int main() 
{
	char letter;

	printf("Enter a letter: ");
	scanf("%c", &letter);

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
	
	return 0;
}
