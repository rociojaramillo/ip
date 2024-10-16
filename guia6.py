import math 

#comentarios

def imprimir_hola_mundo () -> None:
    print("¡Hola mundo!")

imprimir_hola_mundo()

def imprimir_un_verso() -> None:
    print("los amigos del barrio\npueden desaparecer")

imprimir_un_verso()
#alt 92 \

def raiz_de_dos() -> float:
    return round(math.sqrt(2),4)

print(raiz_de_dos()) 

def factorialDeDos () -> int:
    return math.factorial(2)

print(factorialDeDos())

def perimetro () -> float:
    return 2*(math.pi)


#ejercicio 2

def imprimirSaludo(nombre: str) -> str:
    print("Hola "+nombre)

imprimirSaludo("rocio")

def raizCuadradaDeN(num: int) -> float:
    return math.sqrt(num)

print(raizCuadradaDeN(16))

def fahrenheitacelsius(temp:float) -> float:
    return ((temp - 32)*5)/9

print(fahrenheitacelsius(78.9))

def imprimirDosVeces(estribillo:str) -> str:
    print(estribillo*2)

imprimirDosVeces("los amigos del barrio \n")

def esMultiploDe (n:int, m:int) -> bool :
    return (n%m == 0)

print(esMultiploDe(4,2))

def espar(num:int) -> bool:
    return(esMultiploDe (num,2))

print(espar(6))

def cantdepizzas (comensales:int, mincantdeporciones:int) -> int:
    return math.ceil((comensales * mincantdeporciones)/8)

print(cantdepizzas(4,2))

#ejercicio 3

def algunoes0 (num1:int, num2:int) -> bool:
    return (num1 == 0) or (num2 == 0)

print(algunoes0(2,9))

def ambosson0 (num1:int, num2:int) -> bool:
    return (num1==0) and (num2==0)

print(ambosson0(4,0))

def esnombrelargo (nombre:str) -> bool:
    return 3<=len(nombre)<=8

print(esnombrelargo("rocio"))

def esbisiesto(año:int) -> bool:
    return (esMultiploDe(año,400)) or ((esMultiploDe(año,4)) and not(esMultiploDe(año,100)))

print(esbisiesto(2003)) 

#ejercicio 4
