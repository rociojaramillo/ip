#ejercicio 1

def pertenece(seq:list[int],e:int)-> bool:
    for i in seq:
        if i == e:
            return True
    return False

print(pertenece([4,5,6],4))

def divideatodos(seq:list[int], e:int) -> bool:
    for i in seq:
        if not(i % e == 0):
            return False
    return True

print(divideatodos([4,6,8,199],2))

def sumatotal(seq:list[int]) -> int:
    contador: int = 0
    for i in seq:
        contador+=seq[i]
    return contador
    
print (sumatotal([1,1,1,1]))

def maximo(seq:list[int])-> int:
    mayor: int = 0
    for i in seq:
        if i >= mayor:
            mayor = i
    return mayor

print(maximo([2,3,55,55555551]))

def minimo(seq:list[int])-> int:
    menor: int = seq[0]
    for i in seq:
        if i <= menor:
            menor = i
    return menor

print(minimo([12,34,56,2,67]))

def ordenados(seq:list[int])-> bool:
    menor: int = seq[0]
    for i in seq:
        if i < menor:
            return False
        menor = i
    return True

print(ordenados([1,2,3,5,6,4,7,8])) #false
print(ordenados([1,2,3,4,5,6,7,8])) #true

def posmaximo(seq:list[int])-> int:
    if len(seq) == 0:
        return -1
    else:
        maximo 
