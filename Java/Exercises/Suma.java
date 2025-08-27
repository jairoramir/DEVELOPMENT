import java.util.Scanner;

public class Suma {
    public static void main(String[] args) {
        int num1, num2, num3, suma;
        Scanner sc = new Scanner(System.in);

        System.out.print("Ingrese el primer número: ");
        num1 = sc.nextInt();

        System.out.print("Ingrese el segundo número: ");
        num2 = sc.nextInt();

        System.out.print("Ingrese el tercer número: ");
        num3 = sc.nextInt();

        suma = num1 + num2 + num3;

        System.out.println("La suma de los tres números es: " + suma);

        sc.close();
    }
}