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

def vocales(letra:str) -> bool:
    return (letra == 'a') or (letra=='e') or (letra=='i') or (letra=='o') or (letra=='u')

def borrarvocales(palabra:str) -> str:
    salida: str= ""
    for i in range(0,len(palabra)):
        if (not(vocales(palabra[i]))):
            salida+= palabra[i]
    return salida

print(borrarvocales("hola"))

#in los cambios dentro de la funcion no afectan al objeto original
#out, no necesita un valor inicial
#inout agarra el valor y lo modifica

def reemplazavocales(s:str) -> str:
    sin_vocales: str = ""
    vocales: list[str] = ['a','e','i','o','u']
    for i in range(0,len(s)):
        if pertenece(s[i], vocales):
            sin_vocales += '_'
        else: 
            sin_vocales += s[i]
    return sin_vocales

def pertence(letra:str, lista:list[str]) -> bool:
    for i in lista:
        if i == letra:
            return True
    return False

print(pertence("o","hla"))

ejemplo = "hola loco"
reemplazavocales(ejemplo)
print(ejemplo) #la salida sera "hola loco"

print(reemplazavocales("hola loco")) #la salida sera "hl lc"

#Si en una función te especifican que los parámetros son de tipo in,
# esto significa que la función debe tratarlos como valores de solo lectura,
# sin modificar el objeto original. En este caso,
# la mejor práctica sería no modificar la lista que te pasan como parámetro.
# Si necesitas retornar una lista con algunos cambios,
# es preferible que generes una nueva lista y la devuelvas, sin afectar la original.



#### for i in range(len(lista)) : ITERA SOBRE LOS INDICES
#### for elem in lista: ITERA SOBRE LOS VALORES DE LISTA, NO SOBRE LOS INDICES

def davuelta_str(s:str) -> str:
    res: str = ""
    for i in range(0,(len(s))):
        res += s[(len(s) - i - 1)]
    return res

print (davuelta_str("hola"))

# s: str: Este parámetro es un in porque se pasa a la función como un argumento
# y su valor no se modifica. La función utiliza el valor de s para crear
# y devolver una nueva cadena, pero s en sí permanece sin cambios.


def eliminar_Repetidos (s:str) -> str:
    res: str = ""
    for i in range(0,len(s)):
        if not(pertence(s[i],res)):
            res += s[i]
    return res

print (eliminar_Repetidos("hooolaaaaaaa"))

def resultadoMateria (notas:list[int])-> int:
    for nota in notas:
        while nota >= 4:
            if (promedio(notas) >= 7):
                return 1
            elif (promedio(notas)>=4) or (promedio(notas)<7):
                return 2
        return 3

def promedio(notas:list[int]) -> float:
    notas_totales:int = 0
    cant_notas:int = len(notas)
    for nota in notas:
        notas_totales += nota
    return (notas_totales/cant_notas)

print(promedio([9,8,8]))
print(resultadoMateria([5,5,5]))

def cuentabancaria(historial:list[(str,int)]) -> int:
    saldototal: int = 0
    for mov,saldo in historial:
        if mov == "R":
            saldototal -= saldo
        elif mov == "I":
            saldototal += saldo
    return saldototal

print(cuentabancaria([("I",2000),("R",20),("R",1000),("I",300)]))

# _________________________ 3_________________________

##### MATRICES

def perteneceacadaunoversion1 (s:list[list[int]],e:int) -> list[bool]:
    listadebool: list[bool] = []
    for primera in s:
        if pertence(e,primera):
            listadebool.append(True)
        else:
            listadebool.append(False)
    return listadebool

print(perteneceacadaunoversion1([[1,3],[3,3,4],[5,6,2,6]], 2))

#Versión 1 es más flexible (permite len(res) >= len(s)).
#Versión 2 es más estricta (requiere len(res) == len(s)).
#La implementación de Versión 2
#puede cumplir la especificación de Versión 1, pero no al revés.

def es_matriz (matriz:list[list[int]]) -> bool:
    for fila in range(len(matriz)-1): # esto es porque len(matriz)=3 y el bucle "for in range" itera hasta la longitu -1
        if len(matriz[fila]) != len(matriz[fila+1]):
            return False
    return True

print(es_matriz([[1,2,3],[1,4,3],[1,2,5,5555]]))

def filasordenadas(matriz:list[list[int]]) -> list[bool]:
    listabool: list[bool] = []
    for fila in matriz: 
        if ordenados(fila):
            listabool.append(True)
        else:
            listabool.append(False)
    return listabool
# no pongo in range(len) pq entonces necesito usar el índice para acceder a cada fila
# Al iterar directamente sobre cada fila, evito el acceso con índices como matriz[fila]
print(filasordenadas([[1,2,33,4],[2,3,4,5],[2,3,45,5]]))

def columnas(matriz:list[list[int]], c:int) -> list[int]:
    columnac :list[int] = []
    for fila in matriz:
        columnac.append(fila[c])
    return columnac

print(columnas([[1,2,3],[4,5,6],[7,8,9]], 2))

def columnasordenadas(matriz:list[list[int]]) -> list[bool]:
    listabool:list[bool] = []
    for i in range(len(matriz[0])):
            if ordenados(columnas(matriz,i)):
                listabool.append(True)
            else:
                listabool.append(False)
    return listabool

print(columnasordenadas([[1,2,3],[2,3,4],[1,4,5]]))

def trasponer(matriz:list[list[int]])-> list[list[int]]:
    nuevamatriz:list[list[int]] = []
    for i in range(len(matriz[0])):
        nuevamatriz.append(columnas(matriz,i))
    return nuevamatriz

print(trasponer([[1,2,3],[4,5,6],[7,8,9]]))

def columnastr(matriz:list[list[str]], c:int) -> list[str]:
    columnac : list[str] = []
    for fila in matriz:
        columnac.append(fila[c])
    return columnac

def quienganatateti(matriz:list[list[str]]) -> int:
    #verificar filas
    for fila in matriz:
        if fila[0] == fila[1] == fila[2] != " ":
            if fila[0] == "O":
                return 0
            elif fila[0] == "X":
                return 1
    #verificar columnas
    for i in range(3):
        columna : list[str] = columnastr(matriz,i)
        if columna[0] == columna[1] == columna[2] != " ":
            if columna[0] == "O":
                return 0
            elif columna[0] == "X":
                return 1
    #verificar diagonales
    if matriz[0][0] == matriz[1][1] == matriz[2][2] != " ":
        if matriz[0][0] == "O":
            return 0
        elif matriz[0][0] == "X":
            return 1
    if matriz[0][2] == matriz[1][1] == matriz[0][2] != " ":
        if matriz[0][2] == "O":
            return 0
        elif matriz[0][2] == "X":
            return 1
    
    #si no hay ganador
    return 2

print(quienganatateti([["X", "X", "X"], ["X", "O", "O"], ["O", "O", "X"]])) 
# Debe devolver 1, ya que "X" gana en la primera fila
print(quienganatateti([["X", "X", "O"], ["O", "X", "X"], ["X", "O", "O"]])) 
# 2 NO HAY GANADOR

#opcional
#Opcion 1:
#import numpy as np
#m = np.random.random((d, d))1
#(d, d) representa las dimensiones de una matriz cuadrada.
#Si d es un número entero, (d, d) indica que la matriz tendrá d filas y d columnas.
#Por ejemplo, si d = 3, (d, d) indica una matriz de 3x3.

#Opcion 2:
#import numpy as np
#m = np.random.randint(i,f, (d, d))2
#i es el límite inferior (inclusive) de los valores aleatorios.
#f es el límite superior (exclusive) de los valores aleatorios.
#(d, d) nuevamente especifica que se generará una matriz de dimensión d x d.

def matriz_d_elevada_a_p(d: int, p: int) -> list[list[int]]:
    matriz = np.random.randint(1, 10, (d, d))
    resultado = [[matriz[i, j] for j in range(d)] for i in range(d)] 
    # Multiplica la matriz consigo misma p-1 veces
    for _ in range(1, p):
        nuevo_resultado = [[0] * d for _ in range(d)]
        for i in range(d):
            for j in range(d):
                suma = 0
                for k in range(d):
                    suma += resultado[i][k] * matriz[k, j]
                nuevo_resultado[i][j] = suma
        resultado = nuevo_resultado
    
    return resultado

print(matriz_d_elevada_a_p(3, 2))

# _____________________________ 4____________________________
# PROGRAMAS INTERACTIVOS USANDO SECUENCUAS

def misestudiantes() -> list[str]:
    alumnos: list[str] = []
    while True:
        mensaje:str = input("ingresa nombre de estudiante ")
        if mensaje == "" or mensaje == "listo":
            return alumnos
        else:
            alumnos.append(mensaje)

print(misestudiantes())

def sube()-> list[(str,int)]:
    historial: list[tuple[str,int]] = []
    operacion: str = input("escriba 'c' para cargar, 'd' para descontar, 'x' para terminar: ")

    while operacion != 'x':
        if operacion == 'c':
            monto_a_cargar: int = int(input("Ingrese el monto a cargar: "))
            historial.append(('c',monto_a_cargar))

        elif operacion == 'd':
            print("ingrese el monto a descontar")
            monto_a_descontar: int = int(input("Ingrese el monto a descontar: "))
            historial.append(('d', monto_a_descontar))
        # Pedir la operación nuevamente
        operacion = input("Escriba 'c' para cargar, 'd' para descontar, 'x' para terminar: ")

    return historial
    
print(sube())

# def juego7ymedio() -> list[int]:
#     puntajefinal: float = 0.0
#     historial: list[int] = []
#     mensaje:str = input("Jugando, escriba 'plantarme' para parar, 'seguir' para continuar")

#     while mensaje == "seguir":
#    # generar un num aleatorio entr 1 y 12, excluyendo 8 y 9
#         numero: int = randint(1,12)
#         while pertence(numero, [8,9]):
#             numero = randint(1,12)
#     # agrego al historial
#         historial.append(numero)
#     # sumar el puntaje adecuado
#         if numero >= 10:
#             puntajefinal += 0.5
#         else:
#             puntajefinal += numero
#     # preguntar al usuario si quiere seguir jugando
#         mensaje = input("¿seguir jugando?")

#     if puntajefinal <= 7.5 :
#         print("¡ganaste!")
#         return historial
#     else: 
#         print("perdiste:(")
#         return historial

# print(juego7ymedio())


# def contraseña() -> str:
#     mensaje: str = input ("ingresa contraseña")
#     if len(mensaje) > 8 and esmayuscula(mensaje) and esminuscula(mensaje) and tienedigitos(mensaje):
#         return "Verde"
#     elif len(mensaje) < 5:
#         return "Roja"
#     else: 
#         return "Amarilla"

# def esmayuscula(mensaje:str) -> bool:
#     for c in mensaje:
#         if c >= 'A' and c <= 'Z':
#             return True
#     return False

# def esminuscula(mensaje:str) -> bool:
#     for c in mensaje:
#         if c >= 'a' and c <= 'z':
#             return True
#     return False

# def tienedigitos(mensaje:str) -> bool:
#     for c in mensaje:
#         if c >= '0' and c <= '9':
#             return True
#     return False

# print(contraseña())



