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

#ejercicio 6 
#2. Escribir una función que imprima los números pares entre el 10 y el 40.

def numerosparesdel10al40()-> int:
    i= 10
    while i<= 40:
        print(i) #lo que repite
        i = i+2

numerosparesdel10al40()

#3. Escribir una función que imprima la palabra “eco” 10 veces.

def eco()-> str:
    print("eco" "\n" * 10)

eco()

#4. Escribir una función de cuenta regresiva para lanzar un cohete. Dicha función irá imprimiendo desde el número que me pasan por parámetro (que será positivo) hasta el 1, y por último “Despegue”.

def cuentaregresiva(num:int)-> int:
    while num >=1:
        print(num)
        num -=1
    print("despegue!!")

#5. Hacer una función que monitoree un viaje en el tiempo. Dicha función recibe dos parámetros, “el año de partida” y “algún año de llegada”, siendo este último parámetro siempre más chico que el primero. El viaje se realizará de a saltos de un año y la función debe mostrar el texto: “Viajó un año al pasado, estamos en el año: <año>” cada vez que se realice un salto de año.

def viajeeneltiempo(partida:int,llegada:int)-> str:
    while partida /= llegada: #while partida>llegada:
        partida -=1
        print ("viajó un año al pasado, estamos en el año:", partida)

#6. Implementar de nuevo la función de monitoreo de viaje en el tiempo, pero desde el año de partida hasta lo más cercano al 384 a.C., donde conoceremos a Aristóteles. Y para que sea más rápido el viaje, ¡vamos a viajar de a 20 años en cada salto!

def viajeeneltiempo2(partida:int) -> str:
    while partida >=384:
        partida -=20
        if partida >= 384:
        print ("viajó 20 años al pasado, estamos en el año:", partida)
        else:
            print("si viajo más nos pasamos del 384 a.C.")

#Ejercicio 7. Implementar las funciones del ejercicio 6 utilizando for num in range(i,f,p):. Recordar que la función range para generar una secuencia de números en un rango dado, con un valor inicial i, un valor final f y un paso p. Ver documentación: https://docs.python.org/es/3/library/stdtypes.html#typesseq-range

def viajeeneltiempo2aux(partida:int)-> str:
    for partida in range(partida,384,20):
        print("viajo 20 años al pasado, estamos en el año:", partida)
        partida -=20
#Ejercicio 8. Realizar la ejecución simbólica de los siguientes códigos:
1. x=5 ; y=7; x = x + y
2. x=5 ; y=7 ; z=x+y; y = z * 2
3. x=5 ; y=7 ; x="hora"; y = x * 2
4. x=False ; res=not(x)
5. x=False ; x=not(x)
6. x=True ; y=False ; res=x and y; x = res a


