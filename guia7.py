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
        mayor_valor: int = seq[0]
        indice_mayor: int = 0
        for i in range (1, len(seq), 1):
            if seq[i] >= mayor_valor:
                mayor_valor = seq[i]
                indice_mayor = i
        return indice_mayor

print(posmaximo([2])) # [0,1,2,3,4]


def posminimo(seq:list[int]) -> int:
    if len(seq) == 0:
        return -1
    else:
        menor_valor: int = seq[0]
        indice_menor: int = 0
        for i in range (1,len(seq),1):
            if seq[i] <= menor_valor:
                menor_valor = seq[i]
                indice_menor = i
        return indice_menor
    
print(posminimo([]))

#Dada una lista de palabras (seq⟨seq⟨Char⟩⟩),
# devolver verdadero si alguna palabra tiene longitud mayor a 7. Ejemplo:
# [“termo”, “gato”, “tener”, “jirafas”], devuelve falso.

def longitudlista(palabras:list[str]) -> bool:
    for i in range (0,len(palabras), 1):
        longitud : int = len(palabras[i])
        if longitud > 7:
            return True
    return False

print (longitudlista(["termo", "tener", "jirafas", "abcdefghij"]))

#Dado un texto en formato string, devolver verdadero si es palındromo 
# (se lee igual en ambos sentidos), falso en caso contrario.
# Las cadenas de texto vacıas o con 1 solo elemento son palındromo.


def palindromo(palabra:str)->bool:
    l:int=len(palabra)
    for i in range(0,l//2):
        if(palabra[i]!=palabra[(l-1)-i]):
            return False
    return True
    
print(palindromo("a")) # true
print(palindromo("aba")) # true
print(palindromo("abcbhhhhhhhhhhh")) # false

#igual para acceder al ultimo es tan simple como hacer [len(<nombre de la variable> - 1] 

#Recorrer una seq⟨Z⟩ y devolver verdadero
# si hay 3 numeros iguales consecutivos, en cualquier posicion
# y False en caso contrario.

def tresiguales(seq:list[int]) -> bool:


    

#print(tresiguales([1,2,2,2,3]))



