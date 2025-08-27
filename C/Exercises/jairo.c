#include<stdio.h>
#include<stdlib.h>

int main(int argc){
    int a = 0, b = 0, c = 0;
    int suma = 0;

    // Pedimos al usuario que ingrese los valores
    printf("Ingresa el valor de a: ");
    scanf("%d", &a);

    printf("Ingresa el valor de b: ");
    scanf("%d", &b);

    printf("Ingresa el valor de c: ");
    scanf("%d", &c);

    suma = a + b + c;
   
    // Mostramos el resultado correctamente
    printf("La suma de %d + %d + %d es: %d\n", a, b, c, suma);

    //printf("Hello\n");
    system("pause");
    return 0;
}