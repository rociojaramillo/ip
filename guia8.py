from typing import List
from typing import Dict
from typing import Tuple
from random import randint
from random import choice
import numpy as np
from queue import LifoQueue as Pila

#____________________PILAS
#1

def generar_nros_al_azar(cantidad:int,desde:int,hasta:int) -> Pila[int]:
    res : Pila[int] = Pila()
    contador: int = 0

    while contador < cantidad:
        numero: int = randint(desde,hasta)
        res.put(numero)
        contador += 1
    return res

#print(pila_generada.get()) solo imprime el primer número (el último agregado a la pila),
# ya que get() solo extrae un elemento de la pila cada vez.
# Si quieres imprimir todos los números de la pila, necesitarás usar un bucle.

# Genera la pila
pila_generada = generar_nros_al_azar(4, 1, 10)

# Imprime todos los elementos de la pila
print("Contenido de la pila:")
while not pila_generada.empty():
    print(pila_generada.get())

#2 CORREJIR

def cantidad_de_elem(p:Pila[int]) -> int:
    contenido= Pila()
    contador : int = 0
    while not p.empty():
        contenido.append(p.get())
        contador += 1
    for elemento in range(len(contenido) -1):
        p.put(elemento)
    return contador
p= Pila()
p.put(1)
p.put(3)
p.put(4)
print(cantidad_de_elem(p))
while not p.empty():
    print(p.get())
