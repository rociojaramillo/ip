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
    # Recorremos la secuencia desde el índice 0 hasta el tamaño - 3
    for i in range(len(seq) - 2):
        # Verificamos si el número actual es igual al siguiente y al siguiente de este
        if seq[i] == seq[i + 1] == seq[i + 2]:
            return True
    return False

print(tresiguales([1,2,2,3,3,4,5,7,7,7]))

def tresletrasiguales(palabra:str)-> bool:
    for i in range(len(palabra) -  2):
        if palabra[i] == palabra[i+1] == palabra[i+2]:
            return True
    return False

print(tresletrasiguales("hoolaaaaaa"))

def secuenciaordenadamaslarga(seq:list[int]) -> int:
    if len(seq) <= 1:
        return 0
    pos_inicio: int = 0
    long_max : int = 1
    pos_actual: int = 0
    long_actual: int = 1
    for i in range (1,len(seq)):
        if seq[i] >= seq[i-1]:
            long_actual +=1
        else:
            if long_actual > long_max:
                long_max = long_actual
                pos_inicio = pos_actual
            pos_actual = i
            long_actual= 1
    if long_actual > long_max:
        pos_inicio = pos_actual
    return pos_inicio

print(secuenciaordenadamaslarga([1,6,2,2,1,2,3,4,3,2,1]))


def cantidad_digitos_impares(seq:list[int]) -> int:
    impares:int= 0
    for numero in seq:
        while numero > 0:
            digito = numero % 10 # Obtiene el último dígito del número
            if digito % 2 != 0: # Verifica si el dígito es impar
                impares+=1
            numero //= 10 # Elimina el último dígito del número
    return impares

print(cantidad_digitos_impares([57, 2383, 812, 246]))

################## Recorrido: filtrando, modificando y procesando secuencias############
# Función que modifica la lista original (CerosEnPosicionesPares)
def cerosenposicionespares(seq:list[int])  -> None:  # No necesita devolver la lista
    for i in range(0,len(seq)):
        if i % 2 == 0:
            seq[i]= 0

#Puedes declarar la función con un tipo de retorno None,
#ya que no devuelves un nuevo valor, solo modificas el existente.

# Ejemplo de uso
numeros = [1, 2, 3, 4, 5]
cerosenposicionespares(numeros)  # Modifica la lista original
print(numeros)  # Debería imprimir [0, 2, 0, 4, 0]


# Función que devuelve una nueva lista modificada (CerosEnPosicionesPares2)
def cerosenposicionespares2(seq: list[int]) -> list[int]:
    nueva_seq = seq.copy()  # Crear una copia de la lista original
    for i in range(len(nueva_seq)):
        if i % 2 == 0:
            nueva_seq[i] = 0
    return nueva_seq

# Ejemplo de uso
print(cerosenposicionespares2([1, 2, 3, 4]))  # Debería imprimir [0, 2, 0, 4]
