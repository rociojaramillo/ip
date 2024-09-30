module Sopa where
{-}
    type Fila = [Int]
    type Tablero = [Fila]
    type Posicion = [Int, Int]
    type Camino = [Posicion]
-}
-------------------1
maximo :: [[Int]] -> Int
maximo [x] = maximoEnFila x  -- Solo hay una fila, devuelvo el máximo de esa fila
maximo (x:xs) = maximoDeDos (maximoEnFila x) (maximo xs)

maximoDeDos :: Int -> Int -> Int
maximoDeDos a b | a >= b    = a
                | otherwise = b

maximoEnFila :: [Int] -> Int
maximoEnFila [x] = x
maximoEnFila (x:y:xs) | x > y = maximoEnFila (x:xs)
                      | otherwise = maximoEnFila (y:xs)
----------------------2
lista :: [[Int]] -> [Int]
lista [] = []
lista [x] = x
lista (x:y:xs) = x ++ y ++ lista xs

cantApariciones :: Int -> [Int] -> Int
cantApariciones _ [] = 0
cantApariciones elem (x:xs) | x == elem = 1 + cantApariciones elem xs
                            | otherwise = 0 + cantApariciones elem xs

masRepetidoEnFila :: [Int] -> Int
masRepetidoEnFila [x] = x
masRepetidoEnFila (x:y:xs) | cantApariciones x (x:y:xs) >= cantApariciones y (x:y:xs) = masRepetidoEnFila (x:xs)
                           | otherwise = masRepetidoEnFila (y:xs)

masRepetido :: [[Int]] -> Int
masRepetido [x] = masRepetidoEnFila x
masRepetido (x:xs) = masRepetidoEnFila (lista (x:xs))
----------------------3
valorDeFila :: [[Int]] -> Int ->[Int]
valorDeFila [] _ = []
valorDeFila (x:xs) 1 = x  -- Si llegaste a la fila 0, devuelves la primera fila
valorDeFila (x:xs) i = valorDeFila xs (i-1)  -- Si i > 0, sigues buscando la fila

valorDeCol :: [Int] -> Int -> Int
valorDeCol [] _ = 1
valorDeCol (x:xs) 1 = x  -- Si llegaste a la columna 0, devuelves el valor
valorDeCol (x:xs) j = valorDeCol xs (j-1)  -- Si j > 0, sigues buscando en la fila

valoresDeCamino :: [[Int]] -> [(Int, Int)] ->[Int]
valoresDeCamino _ [] = []  -- Si el camino está vacío, devuelves una lista vacía
valoresDeCamino tablero ((i,j): pos) = valor : valoresDeCamino tablero pos
                                    where
                                        fila = valorDeFila tablero i -- obtiene la fila i
                                        valor = valorDeCol fila j -- luego obtiene el valor de la columna j
-----------------------4
esCaminoFibo :: [Int] ->Int ->Bool
esCaminoFibo [] _ = True
esCaminoFibo (x:xs) n | x == fibonacci n = esCaminoFibo xs (n+1)
                      | otherwise = False

fibonacci :: Int-> Int
fibonacci n | n == 0 = 0
            | n == 1 = 1
            | otherwise = fibonacci (n - 1) + fibonacci (n - 2)
