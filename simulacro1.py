from typing import List
from typing import Dict
from typing import Tuple
from random import randint
from random import choice
import numpy as np
from queue import LifoQueue as Pila
from queue import Queue as Cola
import math 

## ejercicio 1

def perteneceDict (elem: str, diccionario: dict[str, list[(str,int)]]) -> bool:
    for clave in diccionario.keys():
        if clave != elem:
            return False
        return True

def gestion_ventas(ventas_empleado_producto: list[tuple[str, str, int]]) -> dict[str, list[tuple[str, int]]]:
    res: dict[str, list[tuple[str, int]]] = {}
    
    for empleado, producto, cantidad in ventas_empleado_producto:
        if not(perteneceDict(empleado, res)):
            # Si el empleado no está en el diccionario, se inicializa con una lista vacía.
            res[empleado] = []
        
        # Agregar el producto y cantidad a la lista del empleado.
        res[empleado].append((producto, cantidad))
    
    return res

# Prueba con un ejemplo
ventas = [("rocio", "a", 8), ("rocio", "b", 3), ("ana", "a", 4), ("rocio", "c", 5)]
print(gestion_ventas(ventas))


## ejercicio 2
def espar(num:int) -> bool:
    if num % 2 == 0:
        return True
    return False

def aplanarlistadenum (numeros:list[int]) -> list[int]:
    aplanada:list[int] = []
    for num in numeros:
        while num >= 10:
            elem : int = num % 10 
            aplanada.append(elem)
            num = math.trunc(num / 10)
        
        if num < 10:

            aplanada.append(num)

    return aplanada

def cantidad_de_digitos_impares(numeros:list[int]) -> int:
    nuevalista: list[int] = aplanarlistadenum(numeros)
    contador: int = 0
    for num in nuevalista:
        if not(espar(num)):
            contador += 1
        else:
            contador = contador
    return contador

print(cantidad_de_digitos_impares([57, 2383, 812, 246]))

## 3
#(id_carpeta, numero_paginas)

def reordenar_cola_primero_numerosas(carpetas:Cola[tuple[str,int]], umbral: int) -> Cola[tuple[str,int]]:
    res= Cola()
    listatemporal: list[(str,int)] = []

    # agrego los elementos de la cola a una lista temporal

    while not (carpetas.empty()):
        listatemporal.append(carpetas.get())

    # agrego a res los elementos mayores que umbral

    for carpeta, num in listatemporal:
        elem = (carpeta,num)
        if num >= umbral:
            res.put(elem)
    
    # agrego el resto a res, en el orden que estaba

    for carpeta, num in listatemporal:
        if num < umbral:
            res.put((carpeta, num))

    return res
        
ejercicio3 = Cola()
ejercicio3.put(("carpeta1",45))
ejercicio3.put(("carpeta2",25))
ejercicio3.put(("carpeta3",50))

resultado = reordenar_cola_primero_numerosas(ejercicio3, 49)

# Imprimir la cola resultante
while not resultado.empty():
    print(resultado.get())

## 4

def obtener_columnas(matriz:list[list[int]], num:int) -> list[int]:
    columna :list[int] = []
    for fila in matriz: 
        columna.append(fila[num])
    return columna

def maximo(columna: list[int]) -> int:
    maximo : int = 0
    for j in columna:
        if maximo <= j:
            maximo = j
        else:
            maximo = maximo

    return maximo

def matriz_cuasi_decreciente(matriz:list[list[int]]) -> bool:
    if len(matriz) == 0 or len(matriz[0]) == 0:
        return False
    
    num_columnas: int = len(matriz)
    for j in range(num_columnas -1):
        max_actual = maximo(obtener_columnas(matriz,j))
        max_siguiente = maximo(obtener_columnas(matriz, j+1))
        if max_actual <= max_siguiente:
            return False
        
    return True


print(matriz_cuasi_decreciente([[1,2,1],[6,5,4]]))


