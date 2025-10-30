#include <stdio.h>

// Declare the assembly function
extern unsigned long long factorial(unsigned long long n);

int main() {
    unsigned long long n, result;
    
    printf("Enter a non-negative integer: ");
    scanf("%llu", &n);
    
    // Call the assembly function
    result = factorial(n);
    
    printf("Factorial of %llu = %llu\n", n, result);
    
    return 0;
}
