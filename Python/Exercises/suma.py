# suma.py
# Script que suma dos números introducidos por el usuario

def main():
    try:
        a = float(input("Introduce el primer número: "))
        b = float(input("Introduce el segundo número: "))
        print(f"La suma es: {a + b}")
    except ValueError:
        print("Por favor, introduce valores numéricos válidos.")

if __name__ == "__main__":
    main()