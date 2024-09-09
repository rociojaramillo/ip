{--- 1

f :: Integer -> Integer 
f n | n == 1 = 8
    | n == 4 = 131
    | n == 16 = 16

g :: Integer -> Integer
g n | n == 8 = 16
    | n == 16 = 4
    | n == 131 = 1

h :: Integer -> Integer 
h n | n == 8 = 16
    | n == 16 = 131
    | n == 131 = 8 

k :: Integer -> Integer
k n | n == 1 = 16
    | n == 4 = 1 
    | n == 16 = 131

-- 2

absoluto :: Int -> Int
absoluto n | n >= 0 = n
           | n < 0 = n * (-1)

maximoabsoluto :: Int -> Int -> Int
maximoabsoluto n m | absoluto n > absoluto m = absoluto n
                   | absoluto n < absoluto m = absoluto m
                   | otherwise = absoluto n 

maximotres :: Int -> Int -> Int -> Int
maximotres a b c | mayor a b > c = mayor a b 
                 | mayor a b < c = c
                 where 
                    mayor a b = a > b
-}

-- hechos en clase: 
f :: Integer -> Integer
f n | n == 1 = 8
    | n == 4 = 131
    | n == 16 = 16

g :: Integer -> Integer
g n | n == 8 = 16
    | n == 16 = 4
    | n == 131 = 1

--fog :: Integer -> Integer
--fog n | n == 8 = 16
--      | n == 16 = 131
--      | n == 131 = 8

h :: Integer -> Integer 
h n = f (g n)

--gof :: Integer -> Integer
--gof n | n == 1 = 16
--      | n == 4 = 1
--      | n == 16 = 16

k :: Integer -> Integer
k n = g (f n)

absoluto :: Int -> Int
absoluto n | n >= 0 = n
           | n < 0 = n * (-1)

maximoabsoluto :: Int -> Int -> Int
maximoabsoluto n m | absoluto n > absoluto m = absoluto n
                   | absoluto n < absoluto m = absoluto m

--maximo3 :: Integer -> Integer -> Integer -> Integer
--maximo3 a b c | a > b && a > c = a
--              | b > a && b > c = b
--              | c > a && c > b = c

maximo3 :: Int -> Int -> Int -> Int
maximo3 x y z | x >= y && x >= z = x
              | y >= x && y >= z = y
              | otherwise = z

-- pattern matching

algunoEs0 :: Float -> Float -> Bool
algunoEs0 x y | x == 0 || y == 0 = True
              | x /= 0 && y /= 0 = False

-- sin pattern matching

algunoEs0dos :: Float -> Float -> Bool
algunoEs0dos x y = x == 0 || y == 0

-- pattern matching

ambosSon0 :: Float -> Float -> Bool
ambosSon0 x y | x == 0 && y == 0 = True
              | x /= 0 || y /= 0 = False

-- sin pattern matching

ambosSon0dos :: Float -> Float -> Bool
ambosSon0dos x y = x == 0 && y == 0 

mismoIntervalo :: Float -> Float -> Bool
mismoIntervalo x y | x <= 3 && y <= 3 = True
                   | 3 < x && x <= 7 && 3 < y && y <= 7 = True
                   | x > 7 && y > 7 = True
                   | otherwise = False

sumaDistintos :: Int -> Int -> Int -> Int
sumaDistintos a b c | a /= b && a /= c && b /= c = a + b + c
                    | a == b || a == c =  b + c
                    | b == a || b == c =  a + c
                    | c == a || c == b = a + b 

esMultiploDe :: Int -> Int -> Bool 
esMultiploDe x y = mod x y == 0 

digitoUnidades :: Int -> Int
digitoUnidades x | (absoluto x) < 10 = x
                 | (absoluto x) > 10 = mod x 10

digitoDecenas :: Int -> Int
digitoDecenas x = mod (div (absoluto x) 10 ) 10

digitoDecenas2 x = div (mod (absoluto x) 100 ) 10

estanRelacionados :: Int -> Int -> Bool
estanRelacionados a b = (a * a) + (a * b * k) == 0
                       where k = div (-a*a) (a*b)

prodInt :: (Float, Float) -> (Float, Float) -> Float
prodInt (a,b) (c,d) = (a*c) + (b*d)

todoMenor :: (Float, Float) -> (Float, Float) -> Bool
todoMenor (x, y) (a, b)| x < y && a < b = True
                       | otherwise = False

distanciaPuntos :: (Float, Float) -> (Float, Float) -> Float
distanciaPuntos (a,b) (c,d) = sqrt((a-c)^2 + (b-d)^2)

sumaTerna :: (Int, Int, Int) -> Int
sumaTerna (x,y,z) = x + y + z

sumarSoloMultiplosaux:: (Int,Int) -> Int -> Int
sumarSoloMultiplosaux (a,b) m | (mod a m == 0) && (mod b m == 0) = a + b
                              | (mod a m == 0) && (mod b m /= 0) = a 
                              | (mod a m /= 0) && (mod b m == 0) = b
                              | otherwise = 0

sumarSoloMultiplos :: (Int,Int,Int) -> Int -> Int
sumarSoloMultiplos (a,b,c) m = sumarSoloMultiplosaux (a, (sumarSoloMultiplosaux (b,c) m )) m

posPrimerPar :: (Int, Int, Int) -> Int 
posPrimerPar (a,b,c) | (mod a 2 == 0) = 1
                     | (mod b 2 == 0) = 2
                     | (mod c 2 == 0) = 3
                     | otherwise = 4

crearPar :: a -> b -> (a,b)
crearPar a b = (a,b)

invertir :: (a,b) -> (b, a)
invertir (a,b) = (b,a) 

--5

ff :: Int -> Int
ff n | n <= 7 = n^2
     | n > 7 = (2 * n) - 1

gg :: Int -> Int
gg n | mod n 2 == 0 = div n 2 
     | otherwise = (3 * n) + 1

todosMenores :: (Int, Int, Int) -> Bool
todosMenores (a,b,c) | (ff a > gg a) && (ff b > gg b) && (ff c > gg c) = True
                     | otherwise = False 

-- 6

bisiesto :: Int -> Bool
bisiesto y | (not (esMultiploDe y 4) || ((esMultiploDe y 100) && not (esMultiploDe y 400))) = False
           | otherwise = True

-- 7

distanciaManhattan :: (Float, Float, Float) ->(Float, Float, Float) ->Float
distanciaManhattan (a,b,c) (d,e,f) = (abs (a - d)) + (abs (b - e)) + (abs (c - f)) 

type Coordenada3d = (Float, Float, Float)

distanciaManhattan2 :: Coordenada3d -> Coordenada3d ->Float
distanciaManhattan2 (a,b,c) (d,e,f) = (abs (a - d)) + (abs (b - e)) + (abs (c - f)) 

-- 8 

sumaUltimosDosDigitos :: Int -> Int
sumaUltimosDosDigitos x = mod (abs x) 10 + (mod (div (abs x) 10) 10)

comparar :: Int -> Int -> Int
comparar a b | sumaUltimosDosDigitos a < sumaUltimosDosDigitos b = 1
             | sumaUltimosDosDigitos a > sumaUltimosDosDigitos b = -1
             | sumaUltimosDosDigitos a == sumaUltimosDosDigitos b = 0

-- 9
f1 :: Float -> Float
f1 n | n == 0 = 1
     | otherwise = 0

{-
f1 : Decide si un numero real es 0 o no. Si n real es exactamente igual a 0, devuelve 1.
caso contrario, devuelve 0
-}

f2 :: Float -> Float
f2 n | n == 1 = 15
     | n == -1 = -15
{-
f(1) = 15
f(-1) = -15
-}

f6 :: Float -> Int -> Bool
f6 a b = truncate a == b

{-
 f6 toma dos argumentos: un número de tipo Float y un número de tipo Int.
 Luego, compara si la parte entera de ese número de tipo Float (obtenida con truncate)
 es igual al número entero proporcionado.
 Devuelve un valor de tipo Bool (es decir, True o False),
 dependiendo de si los dos valores coinciden.
 
 
 truncate a: Convierte el valor a de tipo Float en un valor de tipo Int,
 eliminando cualquier parte decimal sin redondear.-}
