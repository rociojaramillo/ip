------------------1----------------
maximo :: [[Integer]] -> Integer
maximo [x] = maximoEnFila x
maximo (x:y:xs) | maximoEnFila x >= maximoEnFila y = maximo (x:xs)
                | maximoEnFila x < maximoEnFila y = maximo (y:xs)

maximoEnFila :: [Integer] -> Integer
maximoEnFila [x] = x
maximoEnFila (x:y:xs) | x >= y = maximoEnFila (x:xs)
                      | x < y = maximoEnFila (y:xs)

----------------------2----------------------
masRepetido :: [[Integer]] -> Integer
masRepetido [x] = masRepetidoEnFila x 
masRepetido (x:xs) = masRepetidoEnFila (unificarlista (x:xs))

unificarlista :: [[Integer]] -> [Integer]
unificarlista [x] = x
unificarlista (x:xs) =x ++ unificarlista xs

masRepetidoEnFila :: [Integer] -> Integer
masRepetidoEnFila [x] = x
masRepetidoEnFila (x:y:xs) | cantApariciones x (x:y:xs) >= cantApariciones y (x:y:xs) = masRepetidoEnFila (x:xs)
                           | cantApariciones x (x:y:xs) < cantApariciones y (x:y:xs) = masRepetidoEnFila (y:xs)

cantApariciones :: Integer -> [Integer] -> Integer
cantApariciones _ [] = 0
cantApariciones elem (x:xs) | elem == x = 1 + cantApariciones elem xs
                            | otherwise = cantApariciones elem xs

---------------------3---------------------------
valoresDeCamino :: [[Integer]] -> [(Integer, Integer)] -> [Integer]
valoresDeCamino _ [] = []
valoresDeCamino tablero ((i,j): pos) = valor : valoresDeCamino tablero pos
                                     where valor = valorDeCol fila j
                                           fila = valorDeFila tablero i 

valorDeFila :: [[Integer]] -> Integer -> [Integer]
valorDeFila [] _ = []
valorDeFila (x:xs) 1 = x 
valorDeFila (x:xs) i = valorDeFila xs (i-1)

valorDeCol :: [Integer] -> Integer -> Integer
valorDeCol (x:xs) 1 = x
valorDeCol (x:xs) j = valorDeCol xs (j-1)


----------------------4------------------------
esCaminoFibo :: [Integer] -> Integer -> Bool
esCaminoFibo [] _ = True
esCaminoFibo (x:xs) n | x == fibonacci n = esCaminoFibo xs (n+1)  
                      | otherwise = False

fibonacci :: Integer -> Integer
fibonacci n | n == 0 = 0
            | n == 1 = 1
            | otherwise = fibonacci (n-1) + fibonacci (n-2)
