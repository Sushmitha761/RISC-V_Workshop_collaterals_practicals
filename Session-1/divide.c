#include <stdio.h>

int main()
{
    int num;
    float result;

    printf("Enter a three-digit number: ");
    scanf("%d", &num);

    result = num / 2.0;

    printf("Result = %.2f\n", result);

    return 0;
}
