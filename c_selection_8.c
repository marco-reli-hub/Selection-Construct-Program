// 8. Revise your Sales problem in Sequence constructs by computing and displaying the sales commission base the given below: 
// Sales<=15000 = 15% Commission | Sales<=20000 = 20% Commission | Sales<=25000 = 25% Commission | Sales<=30000 = 30% Commission | Sales>30000 = 40% Commission.

#include <stdio.h>

int main() {
    char salesman_name[50];
    char salesman_number[50];
    int unit_sold;
    int unit_price;
    int total_sales;
    int commission;

    printf("Enter your name: ");
    scanf("%s", &salesman_name);
    
    printf("Enter your number: ");
    scanf("%s", &salesman_number);

    printf("Enter your unit sold: ");
    scanf("%d", &unit_sold);
    
    printf("Enter your unit price: ");
    scanf("%d", &unit_price);

    total_sales = unit_sold * unit_price;

    printf("\nINFO ---------------------------------------------- \n");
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
    
    return 0;
}
