-------------- 1
divisores :: Int -> Int -> [Int]
divisores n 1 = [1]
divisores n d | mod n d == 0 = d : divisores n (d-1)
              | otherwise = divisores n (d-1)

divisoresPropios :: Int ->[Int]
divisoresPropios 1 = []
divisoresPropios n = revertir (divisores n (n-1))

revertir :: [Int] -> [Int]
revertir [x] = [x]
revertir lista = ultimo lista : revertir (quitar (ultimo lista) lista)

ultimo :: [Int] -> Int
ultimo [x] = x
ultimo (x:xs) = ultimo xs 

quitar :: Int -> [Int] -> [Int]
quitar _ [] = []
quitar n (x:xs) | n == x = xs
                | otherwise = x : quitar n xs 

-------------- 2
sonAmigos :: Int ->Int ->Bool
sonAmigos n m | (n == sumaDivisores m (m-1)) && (m == sumaDivisores n (n-1)) = True
              | otherwise = False

sumaDivisores :: Int -> Int -> Int
sumaDivisores _ 0 = 0
sumaDivisores n 1 = 1
sumaDivisores n d | mod n d == 0 = d + sumaDivisores n (d-1)
                  | otherwise = sumaDivisores n (d-1)

--------------- 3
esPerfecto :: Int -> Bool
esPerfecto 0 = False
esPerfecto x = (sumaDivisores (divisoresPropios x)) == x 
              where 
                sumaDivisores [] = 0
                sumaDivisores (x:xs)= x + sumaDivisores xs 

-- Función para encontrar los primeros n números perfectos
losPrimerosNPerfectos :: Int -> [Int]
losPrimerosNPerfectos n = buscarPerfectos n 2  -- Comienza desde el número 2

-- Función auxiliar que busca los primeros n números perfectos
buscarPerfectos :: Int -> Int -> [Int]
buscarPerfectos 0 _ = []  -- Caso base: si ya encontraste los n números, termina
buscarPerfectos n x | esPerfecto x = x : buscarPerfectos (n-1) (x+1)  -- Si x es perfecto, añádelo y sigue
                    | otherwise = buscarPerfectos n (x+1)  -- Si no es perfecto, sigue buscando

----------------- 4
-- Función principal que genera la lista de tuplas de números amigos
listaDeAmigos :: [Int] -> [(Int, Int)]
listaDeAmigos [] = []
listaDeAmigos (x:xs) = amigosConX x xs ++ listaDeAmigos xs

-- Función auxiliar que compara el elemento x con todos los elementos restantes de la lista
amigosConX :: Int -> [Int] -> [(Int, Int)]
amigosConX _ [] = []  
amigosConX x (y:ys) | sonAmigos x y = (x, y) : amigosConX x ys  -- Si son amigos, se añade la tupla (x, y)
                    | otherwise = amigosConX x ys  -- Si no son amigos, se sigue buscando
