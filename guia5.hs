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
