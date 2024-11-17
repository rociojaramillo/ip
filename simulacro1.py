from typing import List
from typing import Dict
from typing import Tuple
from random import randint
from random import choice
#import numpy as np
from queue import LifoQueue as Pila
from queue import Queue as Cola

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
            num = num / 10 
        
        if num < 10:
            aplanada.append(num)

    return aplanada
        
print(aplanarlistadenum([1,2,33,4,5]))

