--1 1. longitud :: [t] -> Integer, que dada una lista devuelve su cantidad de elementos.
longitud :: [t] -> Integer
longitud [x] = 0
longitud (x:xs) = 1 + longitud xs 

--1 b
ultimo :: [t] -> t 
ultimo [x] = x
ultimo (x:xs) = ultimo xs

--1 c
--principio :: [t] -> [t]
--principio 

--1 d
reverso :: [t] -> [t]
reverso [x] = [x]
reverso (x:xs) = 

--2a
pertenece :: (Eq t) => t -> [t] -> Bool
pertenece n [x] = n == x 
pertenece n (x:xs) | n == x = true
                   | otherwise = pertenece n xs

--2b
todosIguales :: (Eq t) => [t] -> Bool
todosIguales [x] = true
todosIguales (x:xs) | x == head xs = todosIguales xs
                    | otherwise = false 

--2c 
{-
todosDistintos :: (Eq t) => [t] -> Bool seg´un la siguiente especificaci´on:
problema todosDistintos (s: seq⟨T ⟩) : B {
requiere: { T rue }
asegura: { resultado = f alse ↔ existen dos posiciones distintas de s con igual valor }
-}
--todosDistintos :: (Eq t) => [t] -> Bool
--todosDistintos 

quitar :: (Eq t) => t -> [t]-> [t]
quitar _ [] = []
quitar n (x:xs) | n == x = xs
                | otherwise = x : quitar n xs

maximo :: [Int] -> Int
maximo [x] = x
maximo (x:xs) | x > y = maximo (x:xs)
              | otherwise = maximo (y:xs)








--hecho en clase

type Texto = [Char]
type Nombre = Texto
type Telefono = Texto
type Contacto = (Nombre, Telefono)
type ContactosTel = [Contacto]

enLosContactos :: Nombre -> ContactosTel -> Bool
enLosContactos _ [] = false
--enLosContactos n [x] | n == (fst x) = true
enLosContactos n (x:xs) | n /= (fst x) = enLosContactos n xs
--                        | 

agregarContacto :: Contacto -> ContactosTel -> ContactosTel
agregarContacto 












--hechos 23/09

--3 a 

sumatoria :: [Int] -> Int 
sumatoria [] = 0
sumatoria [x] = x
sumatoria (x:xs) = x + sumatoria xs


--3 b
productoria :: [Int] -> Int 
productoria [] = 0
productoria [x] = x
productoria (x:xs) = x * productoria xs

--3 c maximo

--3 d
sumarN :: Int -> [Int] -> [Int]
sumarN _ [] = []
sumarN n [x] = [x + n]
sumarN n (x:xs) = x + n : sumarN n xs 

--3 f 
sumarElPrimero :: [Int] -> [Int] 
sumarElPrimero [] = []
sumarElPrimero [x] = sumarN x [x]
sumarElPrimero (x:xs) = sumarN x (x:xs)

--3 g 
sumarElUltimo :: [Int] -> [Int]
sumarElUltimo [] = []
sumarElUltimo [x] = sumarN x [x]
sumarElUltimo (x:xs) = sumarN (ultimo (x:xs)) (x:xs)

ultimo :: [Int] -> Int 
ultimo [x] = x
ultimo (x:xs) = ultimo xs

--3 h
pares :: [Int] -> [Int] 
pares [] = []
pares [x] | esPar x = [x]
pares (x:xs) | esPar x = x : pares xs
             | otherwise = pares xs

esPar :: Int -> Bool
esPar x = mod x 2 == 0 

--3 i  Corregir 
multiplosDeN :: Int -> [Int] -> [Int]
multiplosDeN _ [] = []
multiplosDeN num [x] | esMUltiploDe num x = [x]
multiplosDeN num (x:xs) | esMUltiploDe num x = x : multiplosDeN num xs
                        | otherwise = multiplosDeN num xs 

esMUltiploDe :: Int -> Int -> Bool
esMUltiploDe x y = mod x y == 0 


--3 j Mal, tendrìa que ordenar al reves 
ordenar :: [Int] -> [Int] 
ordenar [x] = [x]
ordenar (x:xs) = maximo (x:xs) : ordenar (quitar (maximo (x:xs)) (x:xs))

maximo :: [Int] -> Int
maximo [x] = x
maximo (x:y:xs) | x > y = maximo (x:xs)
                | otherwise = maximo (y:xs)

quitar :: (Eq t) => t -> [t]-> [t]
quitar _ [] = []
quitar n (x:xs) | n == x = xs
                | otherwise = x : quitar n xs


--4 a Mal, tendrìa que sacar dos espacios continuos

sacarBlancosRepetidos :: [Char] -> [Char]
sacarBlancosRepetidos [x] = [x]
sacarBlancosRepetidos (x:xs) | x /= ' ' = x : sacarBlancosRepetidos xs
                             | otherwise = sacarBlancosRepetidos xs

