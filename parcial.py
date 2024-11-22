from queue import Queue as Cola
from typing import List
from typing import Dict
from typing import Tuple
from random import randint
from random import choice
import numpy as np
from queue import LifoQueue as Pila

def orden_de_atencion(urgentes: Cola[int],postergables: Cola[int]) -> Cola[int]:
    res = Cola()
    lista_temporal_urgentes: list[int] = []
    lista_temporal_postergables: list[int] = []

    while not postergables.empty():
        while not urgentes.empty():
            c1 = urgentes.get()
            res.put(c1)
            lista_temporal_urgentes.append(c1)
            c2 = postergables.get()
            res.put(c2)
            lista_temporal_postergables.append(c2)

    for c1 in lista_temporal_urgentes:
        urgentes.put(c1)

    for c2 in lista_temporal_postergables:
        postergables.put(c2)

    return res

urgentes = Cola()
urgentes.put(7)
urgentes.put(-9)
urgentes.put(11)

postergables = Cola()
postergables.put(8)
postergables.put(-10)
postergables.put(12)
postergables.put(15)

resultado = orden_de_atencion(urgentes, postergables)

while not(resultado.empty()):
    print(resultado.get())


#[7, 8, -9, -10, 11, 12])
