from typing import List
from typing import Dict
from typing import Tuple
from random import randint
from random import choice
#import numpy as np
from queue import LifoQueue as Pila
from queue import Queue as Cola

#____________________PILAS

#SALE EL ULTIMO QUE ENTRO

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
#print("Contenido de la pila:")
#while not pila_generada.empty():
#    print(pila_generada.get())

#2 

def cantidad_de_elem(p:Pila[int]) -> int:
    contenido: list[int] = []
    contador : int = 0
    while not p.empty():
        contenido.append(p.get())
        contador += 1
    for elemento in contenido:
        p.put(elemento)
    return contador

#p = Pila()
#p.put(1)
#p.put(2)
#p.put(3)
#print(cantidad_de_elem(p)) #esto deberia mostrar 3

#while not p.empty():
#   print(p.get()) #esto deberia mostrar 1,2 y 3

# 3

def buscar_el_maximo(pi:Pila[int]) -> int:
    contenido: list[int] = []
    maximo : int = 0
    while not(pi.empty()):
        elem = pi.get()
        contenido.append(elem)
        if elem > maximo:
            maximo = elem
        else:
            maximo = maximo
    for i in range(len(contenido)-1,-1,-1):  # Restaurar los elementos en la pila
        pi.put(contenido[i])
    return maximo

pi = Pila()
pi.put(1)
pi.put(44)
pi.put(3)
pi.put(344444)
#print(buscar_el_maximo(pi))
#verifico que la pila conserva sus elementos originales
#while not pi.empty():
#    print(pi.get()) 


# 4

def buscar_nota_maxima(pil:Pila[Tuple[str,int]])-> Tuple[str,int]:
    maxima: int = 0
    notas: list[(str,int)] = []
    while not pil.empty():
        elem= pil.get()
        notas.append(elem)
        for nombre, nota in notas:
                if nota > maxima:
                    maxima = nota
                else:
                    maxima = maxima
    for i in range(len(notas)-1,-1,-1):
        pil.put(notas[i])
    return maxima

pil = Pila()
pil.put(("rocio",5))
pil.put(("ana",3))
pil.put(("ro",9))
pil.put(("roci",88))
#print(buscar_nota_maxima(pil))

#verificar como queda la lista:
#while not pil.empty():
#    print(pil.get())

# 5

def esta_bien_balanceada(s:str) -> bool:
    p = Pila()
    for c in s:
        if c == '(':
            p.put(c)
        elif c == ')':
            if p.empty():
                return False
            p.get() #saca el ultimo parentesis de la pila
    return p.empty()

#print(esta_bien_balanceada("(1 + 6 6 ) + 2 x ( 3 )"))  

# 6

def pertenece(e:str, lista:list[str]) -> bool:
    for i in lista:
        if e == i:
            return True
    return False

def evaluar_expresion(expresion:str) -> float:
    operandos = Pila()
    n1: float= 0.0    
    n2: float= 0.0
    operaciones: list[str]= ['+', '-', '*', '/']
    delimitador:str= " "
    for e in expresion:
        if e != delimitador:
            if '0'<= e <= '9':
                operandos.put(float(e))  # Almacena el operando como número
            elif pertenece(e,operaciones):
                # Extrae los dos operandos en el orden correcto
                n2 = operandos.get()
                n1 = operandos.get()

                 # Realiza la operación correspondiente y vuelve a poner el resultado en la pila
                if e == '+':
                    operandos.put(n1+n2)
                if e == '-':
                    operandos.put(n1-n2)
                if e == '*':
                    operandos.put(n1*n2)
                if e == '/':
                    operandos.put(n1/n2)
    return operandos.get()

#print(evaluar_expresion("3 4 + 5 * 2 -"))

# 7

def intercalar(p1:Pila,p2:Pila) -> Pila:
    nuevap = Pila()
    contenido= Pila()
    while not p2.empty() or not p2.empty():
        if not p2.empty():
            contenido.put(p2.get())
        if not p1.empty():
            contenido.put(p1.get())
    while not contenido.empty():
        nuevap.put(contenido.get())
    return nuevap

ejem1 = Pila()
ejem1.put('a')
ejem1.put('b')
ejem1.put('c')

ejem2 = Pila()
ejem2.put('1')
ejem2.put('2')
ejem2.put('3')

#resultado = intercalar(ejem1,ejem2)
#while not resultado.empty():
#    print(resultado.get())

#____________________COLAS

# SALE EL PRIMERO QUE ENTRO

#8

def generar_nros_al_azarCOLA(cantidad: int,desde:int,hasta:int) -> Cola[int]:
    contador: int = 0
    res = Cola()
    while contador < cantidad:
        num: int = randint(desde,hasta)
        res.put(num)
        contador += 1
    return res

cola_generada = generar_nros_al_azarCOLA(4, 1, 10)

#print("Contenido de la cola:")
#while not cola_generada.empty():
#    print(cola_generada.get())

#9

def cantidad_De_elem(c:Cola[int]) -> int:
    res: int = 0
    lista: list[int] = []
    while not c.empty():
        elem: int = c.get()
        res += 1
        lista.append(elem)
    
    for e in lista:
        c.put(e)

    return res

colaejercicio9 = Cola()
colaejercicio9.put(2)
colaejercicio9.put(3)
colaejercicio9.put(33)
colaejercicio9.put(56)

#print(cantidad_De_elem(colaejercicio9))

#while not colaejercicio9.empty():
#    print(colaejercicio9.get())

# 10

def buscar_el_maximoCOLA(col:Cola[int]) -> int:
    maximo:int = 0
    contenido : list[int] = []
    while not col.empty():
        elemento : int = col.get()
        contenido.append(elemento)
        if maximo < elemento:
            maximo = elemento
        else:
            maximo = maximo
    for i in contenido:
        col.get(contenido[i])
    return maximo

colaej10 = Cola()
colaej10.put(1)
colaej10.put(23)
colaej10.put(43)
colaej10.put(3)
colaej10.put(2)

#print(buscar_el_maximoCOLA(colaej10))
#verifico que la cola conserva sus elementos originales
#while not colaej10.empty():
#    print(colaej10.get())

#11

def buscar_nota_minima(c:Cola[str, int]) -> int:
    minimo:int=10
    notas: list[(str,int)] = []
    while not c.empty():
        elem = c.get()
        notas.append(elem)
    for nombre, nota in notas:
        if minimo >= nota:
            minimo = nota
        else:
            minimo = minimo
    return minimo

colaej11 = Cola()
colaej11.put(("rocio", 10))
colaej11.put(("roci", 9))
colaej11.put(("ana", 4))
colaej11.put(("ro", 10))

#print(buscar_nota_minima(colaej11))

#while not colaej11.empty():
#    print(colaej11.get())

## 12

def intercalarCOLA (c1:Cola[str], c2: Cola[str])-> Cola[str]:
    contenido = Cola()
    nuevacola = Cola()
    while not c1.empty() or not c2.empty():
        if not c1.empty():
            contenido.put(c1.get())
        if not c2.empty():
            contenido.put(c2.get())
    return contenido

colaej12ejem1 = Cola()
colaej12ejem1.put("a")
colaej12ejem1.put("b")
colaej12ejem1.put("c")

colaej12ejem2 = Cola()
colaej12ejem2.put("1")
colaej12ejem2.put("2")
colaej12ejem2.put("3")

#resultado = intercalarCOLA(colaej12ejem1, colaej12ejem2)
#while not resultado.empty():
#    print(resultado.get())

## 13

def pertenece(num:int, c:Cola[int]) -> bool:
    numeros: list[int] = []
    
    while not c.empty():
        elem = c.get()
        numeros.append(elem)

    # Restauramos los elementos a la cola
    for elem in numeros:
        c.put(elem)
        
    for i in numeros:
        if num == i:
            return True
    
    return False
    

def armar_secuencia_de_bingo()-> Cola[int]:
    nuevaCola = Cola()
    longitudActual : int = 0

    while longitudActual < 100:
        numero: int = randint(0,99)

        if not pertenece(numero, nuevaCola):
            nuevaCola.put(numero)
            longitudActual += 1

    return nuevaCola

#colaej13a = armar_secuencia_de_bingo()

# Imprimir todos los elementos en la cola sin alterar la estructura

#while not colaej13a.empty():
#    print(colaej13a.get())


# Verificación de si el número ya está en la cola: Luego, la función llama a pertenece(numero, nuevaCola), que revisa si el número generado ya está presente en la cola nuevaCola.
# Si el número ya está en la cola, la función pertenece devolverá True y, como resultado, el if not pertenece(numero, nuevaCola) será False,
# lo que significa que el número no se agrega a la cola y se genera un nuevo número aleatorio en la siguiente iteración.
# Si el número no está en la cola, pertenece devuelve False y el bloque dentro del if se ejecuta.

def pertenecelista (e:int, s:list[int]) -> bool:
    for i in s:
        if e == i:
            return True
    return False

def quitar(num: int, carton: list[int]) -> list[int]:
    nuevocarton: list[int] = []
    for i in range(len(carton)):
        if num != carton[i]:
            nuevocarton.append(carton[i])  # Agregar el elemento del cartón, no 'num'
    return nuevocarton

def jugar_carton_de_bingo(carton:list[int],bolillero: Cola[int])-> int:
    contador: int = 0
    long: int = len(carton)
    
    while long > 0 and not bolillero.empty():
        num = bolillero.get()
 
        if pertenecelista(num, carton):
            carton = quitar(num,carton)
            long -= 1
            contador+= 1
        else:
            contador+= 1
    
    return contador

def test_jugar_carton_de_bingo():
    # Configuración del cartón y bolillero
    carton = [5, 12, 23, 34]
    bolillero = Cola()
    
    # Números a agregar al bolillero en el orden en que salen
    numeros_bolillero = [1, 5, 3, 12, 18, 23, 34, 45,78]
    for num in numeros_bolillero:
        bolillero.put(num)
    
    # Ejecución de la función
    resultado = jugar_carton_de_bingo(carton, bolillero)
    
    # Verificación
    print("Resultado:", resultado)
# Ejecutar el test
#test_jugar_carton_de_bingo()

## 14


def n_pacientes_urgentes(c: Cola[int,str,str]) -> int:
    cantidadDeUrgencias : int = 0
    listaConPacientes : List[(int,str,str)] = []
    while not c.empty():
        elem = c.get()
        listaConPacientes.append(elem)

    for urgencia, nombre, especialidad in listaConPacientes:
        if urgencia >= 0 and urgencia <= 3:
            cantidadDeUrgencias += 1
        else:
            cantidadDeUrgencias = cantidadDeUrgencias
    
    #vuelvo a poner todos los elementos a la lista original 
    for i in range(len(listaConPacientes)-1,-1,-1):
        c.put(listaConPacientes[i])
    
    return cantidadDeUrgencias


pacientes = Cola()
pacientes.put((10,"rocio","medico"))
pacientes.put((1,"ana","consulta"))
pacientes.put((0,"aaa","urgencia"))
pacientes.put((8,"bbb","consulta"))

#print(n_pacientes_urgentes(pacientes))

## 15
def pertenece15(p:str, c:Cola[int]) -> bool:
    personas: list[int] = []
    
    while not c.empty():
        elem = c.get()
        personas.append(elem)

    # Restauramos los elementos a la cola
    for elem in personas:
        c.put(elem)
        
    for i in personas:
        if p == i:
            return True
    
    return False

def atencion_a_clientes(c:Cola[tuple[str, int, bool, bool]]) -> Cola[tuple[str, int, bool, bool]]:
    nuevaCola= Cola() 
    clientesConPrioridad: list[tuple[str, int, bool, bool]] = []
    clientesPreferencial: list[tuple[str, int, bool, bool]] = []
    resto: list[tuple[str, int, bool, bool]] = []

    while not c.empty():
        cliente = c.get()
        _, _, tipo, prioridad = cliente

        if prioridad == "si":
            clientesConPrioridad.append(cliente)
        elif tipo == "si":
            clientesPreferencial.append(cliente)
        else:
            resto.append(cliente)
    
    if not(pertenece15(cliente, nuevaCola)):
        for cliente in clientesConPrioridad:
            nuevaCola.put(cliente)
        for cliente in clientesPreferencial:
            nuevaCola.put(cliente)
        for cliente in resto:
            nuevaCola.put(cliente)
    
    return nuevaCola

# Definimos algunos clientes de prueba
clientes = [
    ("Juan Perez", 12345678, "no", "si"),   # Cliente con prioridad
    ("Ana Lopez", 87654321, "si", "no"),    # Cliente preferencial
    ("Carlos Gomez", 11223344, "no", "no"),# Cliente sin preferencia ni prioridad
    ("Laura Ruiz", 22334455, "si", "si"),    # Cliente preferencial con prioridad
    ("Mario Diaz", 33445566, "no", "si")    # Cliente con prioridad
]

# Creamos la cola de entrada
#cola_entrada = Cola()
#for cliente in clientes:
#    cola_entrada.put(cliente)

# Llamamos a la función
#cola_salida = atencion_a_clientes(cola_entrada)

# Verificamos el orden de salida
#while not cola_salida.empty():
#    cliente = cola_salida.get()
#    print(cliente)

##__________________DICCIONARIOS

## 16


def obtener_palabras(texto:str) -> list[str]:
    palabras: list[str] = []
    palabra_actual: str = ''
    for c in texto:
        if c == ' ' or c == '\n':
            if palabra_actual != '':
                palabras.append(palabra_actual)
                palabra_actual= ''
        else:
            palabra_actual += c
    if palabra_actual != '':
        palabras.append(palabra_actual)
    return palabras

def agrupar_por_longitud(nombre_archivo : str) -> dict:
    archivo = open(nombre_archivo, 'r')
    palabras: list[str] = obtener_palabras(archivo.read())
    archivo.close()
    agrupadas: dict[int,int] = {}
    for palabra in palabras:
        longitud : int = len(palabra)
        if longitud not in agrupadas:
            agrupadas[longitud] = 1
        else: 
            agrupadas[longitud] += 1

    return agrupadas

#print(agrupar_por_longitud("prueba.txt"))
#________________clave : valor
#items(): Devuelve los pares clave-valor como tuplas.
#keys(): Devuelve solo las claves.
#values(): Devuelve solo los valores.
#pop(clave): Elimina la clave especificada y devuelve su valor.
#clear(): Vacía el diccionario por completo.

# 17

def pertenece(clave:str, diccionario:dict[str,float])-> bool:
    for k in diccionario.keys():
        if k == clave:
            return True
    return False

def calcularpromedioporestudiante(notas:list[tuple[str,float]])-> dict[str,float]:
    res: dict[str,float] = {}
    sumas: dict[str,float] = {}
    cantidades: dict[str,float] = {}

    for nombre, nota in notas:
        if pertenece(nombre, sumas):
            sumas[nombre] += nota
            cantidades[nombre] += 1
        else:
            sumas[nombre] = nota
            cantidades[nombre] = 1

    for nombre in sumas.keys():
        res[nombre] = sumas[nombre] / cantidades[nombre]

    return res

notas = [
    ("Juan", 8.0),
    ("Ana", 7.5),
    ("Juan", 9.0),
    ("Ana", 6.5),
    ("Luis", 7.0)
]
# Llamada a la función y muestra de resultados
print(calcularpromedioporestudiante(notas))
# Salida esperada: {'Juan': 8.5, 'Ana': 7.0, 'Luis': 7.0}


# 18

def lapalbramasfrecuente(nombre_archivo:str) -> str:
    archivo = open(nombre_archivo, 'r')
    palabras: list[str] = obtener_palabras(archivo.read())
    archivo.close()
    diccionario: dict[str, int] = {}
    mayor: int = 0
    palabra_mas_frecuente: str = ''
    
    for palabra in palabras:
        cantidad: int = 0
        if pertenece(palabra,diccionario):
            diccionario[palabra] += 1
        else:
            diccionario[palabra] = 1
    
    for palabra in diccionario.keys():
        if mayor <= diccionario[palabra]:
            mayor = diccionario[palabra]
            palabra_mas_frecuente = palabra

    return palabra_mas_frecuente

print(lapalbramasfrecuente("prueba.txt"))


# 19


# Definimos el diccionario de historiales
historiales = {}
adelante = {}

# Función para visitar un sitio
def visitarsitio(historiales: dict[str, Pila[str]], usuario: str, sitio: str) -> dict[str, Pila[str]]:
    # Crear una nueva pila para el usuario si aún no existe
    if usuario not in historiales:
        historiales[usuario] = Pila()
    if usuario not in adelante:
        adelante[usuario] = Pila()  # Inicializar también la pila de adelante

    # Agregar el sitio al historial
    historiales[usuario].put(sitio)
    adelante[usuario] = Pila()  # Vaciar la pila de adelante al visitar un nuevo sitio

    return historiales

# Función para navegar hacia atrás en el historial
def navegaratras(historiales: dict[str, Pila[str]], adelante: dict[str, Pila[str]], usuario: str) -> str:
    if usuario in historiales and not historiales[usuario].empty():
        # Obtener el sitio actual
        sitio_anterior = historiales[usuario].get()
        # Guardar el sitio actual en la pila de adelante para permitir navegar adelante
        adelante[usuario].put(sitio_anterior)
        return f"Navegando hacia atrás: {sitio_anterior}"
    else:
        return "No hay historial para ir hacia atrás."

# Función para navegar hacia adelante en el historial
def navegaradelante(historiales: dict[str, Pila[str]], adelante: dict[str, Pila[str]], usuario: str) -> str:
    if usuario in adelante and not adelante[usuario].empty():
        # Obtener el sitio de la pila de adelante
        sitio_siguiente = adelante[usuario].get()
        # Agregarlo de nuevo al historial
        historiales[usuario].put(sitio_siguiente)
        return f"Navegando hacia adelante: {sitio_siguiente}"
    else:
        return "No hay historial para ir hacia adelante."

# Ejemplo de uso
visitarsitio(historiales, "Usuario1", "google.com")
visitarsitio(historiales, "Usuario1", "facebook.com")
print(navegaratras(historiales, adelante, "Usuario1"))  # Debería retroceder a "google.com"
visitarsitio(historiales, "Usuario1", "instagram.com")
print(navegaradelante(historiales, adelante, "Usuario1"))  # Debería avanzar a "facebook.com" si existe en adelante



#clave :nombre del prod
#valor: {precio, float
#        cantidad, int}

# 1. Implementar agregar_producto
def agregar_producto(inventario: Dict[str, Dict[str, float | int]], nombre: str, precio: float, cantidad: int) -> None:
    # Directamente agregar el producto sin verificar si ya existe
    inventario[nombre] = {"precio": precio, "cantidad": cantidad}

# 2. Implementar actualizar_stock
def actualizar_stock(inventario: Dict[str, Dict[str, float | int]], nombre: str, cantidad: int) -> None:
    if nombre in inventario:
        inventario[nombre]["cantidad"] += cantidad

# 3. Implementar actualizar_precios
def actualizar_precios(inventario: Dict[str, Dict[str, float | int]], nombre: str, precio: float) -> None:
    if nombre in inventario:
        inventario[nombre]["precio"] += precio

# 4. Implementar calcular_valor_inventario
def calcular_valor_inventario(inventario: Dict[str, Dict[str, float | int]]) -> float:
    total = 0.0
    for producto in inventario:
        precio: float = inventario[producto]["precio"]
        cantidad: int = inventario[producto]["cantidad"]
        total += precio * cantidad
    return total

#ejemplo de uso

inventario = {}
agregar_producto(inventario, "camisa",20.0, 50 )
agregar_producto(inventario, "pantalon", 30.0,30)
actualizar_stock(inventario, "camisa", 10)
valor_total = calcular_valor_inventario(inventario)
#print("valor total del inventario:", valor_total)

#__________________ARCHIVOS_______________

## 21. 1
def contarlineas (nombre_archivo:str) -> int:
    archivo = open (nombre_archivo, 'r')
    contador : int = 0
    for linea in archivo.readlines():
        contador += 1
    archivo.close()
    return contador


print(contarlineas("prueba.txt"))

## 21. 2

def existe_palabra(palabra:str, nombre_archivo :str) -> bool:
    archivo =  open (nombre_archivo, 'r')
    for linea in archivo.readlines():
        if palabra in linea:
            return True
    archivo.close()
    return False

print(existe_palabra("Hola","prueba.txt"))

## 21. 3

def cantidad_apariciones(nombre_archivo: str, palabra:str) -> int:
    archivo = open(nombre_archivo, 'r')
    contador: int = 0
    palabras: list[str] = obtener_palabras(archivo.read())
    archivo.close()
    for i in palabras:
        if i == palabra:
            contador += 1
        else:
            contador = contador
    return contador

print(cantidad_apariciones("prueba.txt", "hola"))

## 22

def clonar_sin_comentarios(nombre_archivo:str) -> str:
    archivo = open (nombre_archivo, 'r')
    archivo_sin_comentarios = open("clon.py", 'w')
    lineas = archivo.readlines()
    for linea in lineas:
        if "#" != linea[0]:
            archivo_sin_comentarios.write(linea)
    archivo.close()
    archivo_sin_comentarios.close()

#clonar_sin_comentarios("himno.txt")

## 23


def invertir_lineas(nombre_archivo: str) -> None:
    archivo = open(nombre_archivo, 'r')  # Abrir el archivo original en modo lectura
    reverso = open("reverso.txt", 'w')  # Crear el archivo de salida en modo escritura
    lineas = archivo.readlines()  # Leer todas las líneas en una lista
    for i in range(len(lineas) - 1, -1, -1):  # Iterar en orden inverso
        reverso.write(lineas[i])  # linea es el indice, no el contenido de la linea
    archivo.close()  # Cerrar el archivo original
    reverso.close()  # Cerrar el archivo de salida

# Prueba de la función
invertir_lineas("himno.txt")


## 24

def agregar_frase_al_final (nombre_archivo:str, frase:str)-> None:
    archivo = open(nombre_archivo, 'a') 
    archivo.write( '\n' + frase)
    archivo.close()

frasealfinal :str = "hola esta es una frase al final "

#agregar_frase_al_final("prueba.txt", frasealfinal) # Retorno y print: La función tiene un tipo de retorno None, por lo que no necesita imprimirse.

## 25
def agregar_frase_al_principio(nombre_archivo: str, frase: str) -> None:
    archivo = open(nombre_archivo, 'r')  # Abrir el archivo en modo lectura
    contenido = archivo.read()  # Leer todo el contenido actual del archivo
    archivo.close()  # Cerrar el archivo después de leerlo
    
    archivo = open(nombre_archivo, 'w')  # Reabrir el archivo en modo escritura
    archivo.write(frase + '\n')  # Escribir la frase al inicio con un salto de línea
    archivo.write(contenido)  # Agregar el contenido original
    archivo.close()  # Cerrar el archivo

# Uso de la función
frasealprincipio = "hola, esta es una frase al principio."
agregar_frase_al_principio("prueba.txt", frasealprincipio)

## 26


# def listar_palabras_de_archivo(nombre_archivo:str) -> list[str]:
#    archivo = open(nombre_archivo, 'rb')
#    lista: list[str] = []


## 27


def promedioEstudiante(nombre_archivo: str, lu:str)->float:
    archivo=open(nombre_archivo,'r')
    lineas=archivo.readlines()
    contador:int =0
    notaAcumulada:float=0.0
    
    for linea in lineas:
        datos=linea.split(",")
        if datos[0]==lu:
            contador+=1
            notaAcumulada+=float(datos[3]) #convertir la nota a float

    archivo.close()
    promedio: float = notaAcumulada / contador
    return promedio


promedio = promedioEstudiante("notas.csv", "123")
print(promedio) 
