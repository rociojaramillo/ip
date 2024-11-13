from typing import List
from typing import Dict
from typing import Tuple
from random import randint
from random import choice
import numpy as np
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

print(buscar_el_maximoCOLA(colaej10))
#verifico que la cola conserva sus elementos originales
while not colaej10.empty():
    print(colaej10.get())
 #11

def buscar_nota_minima(c:Cola[str, int]) -> int:
    minimo:int=0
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
colaej11.put(("rocio", 1))
colaej11.put(("roci", 9))
colaej11.put(("ana", 4))
colaej11.put(("ro", 10))

print(buscar_nota_minima(colaej11))

while not colaej11.empty():
    print(colaej11.get())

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

resultado = intercalarCOLA(colaej12ejem1, colaej12ejem2)
while not resultado.empty():
    print(resultado.get())

## 13 mirar de nuevo!!1

def armar_secuencia_de_bingo()-> Cola[str]:
    nuevaCola = Cola()
    longitudActual : int = 0
    while longitudActual < 100:
        numero: int = randint(0,99)
        nuevaCola.put(numero)
        longitudActual += 1
    
    return nuevaCola

#colaej13a = Cola()

#print(armar_secuencia_de_bingo(colaej13a))

## preguntar
# def armar_secuencia_de_bingo(carton:list[int],bolillero: Cola[int])-> int:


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

print(n_pacientes_urgentes(pacientes))
