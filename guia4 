--1
fibonacci :: Integer -> Integer
fibonacci n | n == 0 = 0
            | n == 1 = 1
            | otherwise = fibonacci (n - 1) + fibonacci (n - 2)

--2
parteEntera :: Float -> Integer 
parteEntera x | 0 <= x && x < 1 = 0
              | otherwise = 1 + parteEntera (x-1)

--3
esDivisible :: Integer -> Integer -> Bool
esDivisible a b | b == a = True
                | b > a = False
                | otherwise = esDivisible (a - b) b

--4
sumaImpares :: Integer -> Integer 
sumaImpares 1 = 1
sumaImpares n = sumaImpares (n - 1) + impar (n)

impar :: Integer -> Integer
impar 1 = 1
impar n = impar (n - 1) + 2

--5
medioFact :: Integer -> Integer 
medioFact 0 = 1
medioFact 1 = 1
medioFact n = n * medioFact (n - 2)

--6
todosDigitosIguales :: Int -> Bool
todosDigitosIguales n | n < 10 = True
                      | (ultimoDigito n == segUltimoDigito n) = todosDigitosIguales (div n 10)
                      | otherwise = False

ultimoDigito :: Int -> Int
ultimoDigito n | n < 10 = n
               | otherwise = mod n 10

segUltimoDigito :: Int -> Int 
segUltimoDigito n = mod (div n 10) 10 

--7
-- hecho en clase :
iesimoDigito :: Int -> Int -> Int
iesimoDigito n 1 = div n (10^((cantidadDigitos n)-1))
iesimoDigito n i = iesimoDigito sacarPrimerDigito (i -1)
         where primerDigito = div n (10^((cantidadDigitos n)-1))
               sacarPrimerDigito = mod n (10^((cantidadDigitos n)-1))

cantidadDigitos :: Int -> Int
cantidadDigitos n | n < 10 = 1
                  | otherwise = cantidadDigitos (div n 10) + 1

--8
sumaDigitos :: Int -> Int
sumaDigitos n | n < 10 = 1
              | otherwise = 1 + sumaDigitos (div n 10)

--9
--hecho en clase
esCapicua :: Int -> Bool
esCapicua x | x < 10 = True
            | x < 100 = iesimoDigito x 1 == iesimoDigito x 2 
            | otherwise = iesimoDigito x 1 == ultimoDigito && esCapicua (sacarPrimeroYultimo x)
            where ultimoDigito = mod x 10
                  sacarPrimeroYultimo = div (mod x (10^((cantidadDigitos x) - 1 )))

-- sacar primer dgito : mod n 10 ^ ((cantidad de digitos n ) - 1)

--10
f1 :: Int -> Int
f1 n | n == 0 = 1
     | otherwise = 2 ^ n + f1 (n-1)

f2 :: Int -> Float -> Float
f2 0 _ = 0
f2 _ 0 = 0
f2 n q =  q ^ n + f2 (n-1) q 

f3 :: Int -> Float -> Float
f3 0 _ = 0
f3 n q = q ^ (2 * n) + (f3 (n - 1) q)

f4 :: Int -> Float -> Float
f4 0 _ = 0
f4 n q | n/= 0 = q ^ n 
       | otherwise = q ^ (2*n) + f4 (n-1) q 

-- 11
eAprox :: Integer -> Float
eAprox n | n == 0 = 1
         | otherwise = 1.0 / fromInteger (factorial n) + eAprox (n - 1)


factorial :: Integer -> Integer
factorial n | n == 0 = 1
            | otherwise = n * factorial (n - 1)

e :: Float
e = eAprox 10

--12

raizde2aprox :: Integer -> Float
raizde2aprox n | n == 1 = 1
               | otherwise = an (n) - 1

an :: Integer -> Float
an 1 = 2
an n = 2 + (1 / an (n-1))

--13
sumatoriaDoble :: Integer -> Integer -> Integer
sumatoriaDoble 0 _ = 0
sumatoriaDoble n m = sumatoriaSimple n m + sumatoriaDoble (n-1) m 

sumatoriaSimple :: Integer -> Integer -> Integer
sumatoriaSimple _ 0 = 0
sumatoriaSimple i j = i ^ j + sumatoriaSimple i (j-1)

--14
sumaPotenciasUno :: Integer -> Integer -> Integer
sumaPotenciasUno q 0 = 0
sumaPotenciasUno q n = q ^ n + sumaPotenciasUno q (n - 1)

sumaPotencias :: Integer -> Integer -> Integer -> Integer
sumaPotencias 0 _ _ = 0
sumaPotencias q n m = sumaPotenciasUno q m * sumaPotenciasUno q n

-- 15

sumaRacionales :: Integer -> Integer -> Float
sumaRacionales 0 _ = 0
sumaRacionales p q = sumaRacionalesprimera p q + sumaRacionales (p-1) q

sumaRacionalesprimera :: Integer -> Integer -> Float
sumaRacionalesprimera _ 0 = 0
sumaRacionalesprimera p q = fromInteger p / fromInteger q + sumaRacionalesprimera p (q-1)

-- 16
--a
menorDivisorAux::Integer->Integer->Integer
menorDivisorAux a i  | mod a i == 0 =i
                     | otherwise = menorDivisorAux a (i+1)

menorDivisor::Integer->Integer
menorDivisor n = menorDivisorAux n 2
--La recursion de menorDivisorAux arranca en 2 y
--va subiendo hasta encontrar el primer múltiplo
--b
esPrimo::Integer->Bool
esPrimo n = n == menorDivisor n
--c
--Algoritmo de Euclides

mcd :: Integer -> Integer -> Integer
mcd a 0 = a
mcd a b = mcd b (rem a b)

--rem devuelve un resto con el mismo signo que el dividendo (primer argumento).
--mod devuelve un resto con el mismo signo que el divisor (segundo argumento)

sonCoprimos::Integer->Integer->Bool
sonCoprimos n m = mcd n m == 1

-- d
nesimoPrimo :: Integer -> Integer
nesimoPrimo 1 = 2
nesimoPrimo n = siguientePrimo (nesimoPrimo (n-1))

siguientePrimo :: Integer -> Integer
siguientePrimo n | esPrimo (n+1) = n+1
                 | otherwise = siguientePrimo (n+1)

--17
esFibonacciAux::Integer->Integer->Integer->Bool
esFibonacciAux n fibAnterior fib
    | fib == n = True
    | fib > n = False
    | otherwise = esFibonacciAux n fib (fib+fibAnterior)
-- Esto pues en la siguiente iteracion fibAnterior es fib,
--y fib es (fib+fibAnterior) por def de Fibonacci

esFibonacci :: Integer->Bool
esFibonacci n = esFibonacciAux n 0 1
--Con 0 y 1 arranco la secuencia de Fibonacci.
--Prendo la chispa de la recursion

--18

mayorDigitoPar :: Integer -> Integer
mayorDigitoPar n 
    | maxPar == -1 = -1  -- Si no hay dígitos pares, retorna -1
    | otherwise = maxPar
  where
    maxPar = encontrarMayorPar n

-- Función auxiliar para encontrar el mayor dígito par
encontrarMayorPar :: Integer -> Integer
encontrarMayorPar n | n == 0 = -1  -- Caso base: si llegamos al último dígito
                    | esPar ultimodigito && ultimodigito > maxParRest = ultimodigito 
-- Si es par y es mayor que el resto
                    | otherwise = maxParRest  -- Si no, seguimos buscando
                    where 
                        ultimodigito = mod n 10
                        maxParRest = encontrarMayorPar (div n 10) -- Resto del número

-- Función que determina si un número es par
esPar :: Integer -> Bool
esPar x = mod x 2 == 0

--19
sumaPrimosHasta :: Integer -> Integer
sumaPrimosHasta 1 = 2
sumaPrimosHasta n = nesimoPrimo n + sumaPrimosHasta (n-1)
-- sumaPrimosHasta cuenta los primeros n primos

esSumaInicialDePrimosDesde :: Integer -> Integer -> Bool
esSumaInicialDePrimosDesde m 1 = False
esSumaInicialDePrimosDesde m n | sumaPrimosHasta m == n = True
                               | sumaPrimosHasta m > n = False
                               | sumaPrimosHasta m < n = esSumaInicialDePrimosDesde (m+1) n
{-esSumaInicialDePrimosDesde va chequeando desde cierto m si el n que me dieron es igual
a la suma de primos hasta m. Si esta suma de primos supera a n, devuelve false,
Si esta suma de primos es igual a n, devuelve true (pues quiere decir que n es suma de primos)
Si esta suma de primos es menor que n, buscamos la siguiente suma de primos
-}

esSumaInicialDePrimos :: Integer -> Bool
esSumaInicialDePrimos n = esSumaInicialDePrimosDesde 1 n
---Arrancamos la recursion desde 1, para cubrir todos los casos

--20

tomaValorMax :: Integer ->Integer ->Integer
tomaValorMax n1 n2 | n1 /= n2 = max (sumaDivisores n1) (tomaValorMax (n1+1) n2)
                   | otherwise = sumaDivisores n1 

sumaDivisoresHasta :: Integer -> Integer -> Integer
sumaDivisoresHasta n 1 = 1
sumaDivisoresHasta n k | mod n k == 0 = k + sumaDivisoresHasta n (k - 1)
                       | otherwise = sumaDivisoresHasta n (k-1)

sumaDivisores :: Integer -> Integer
sumaDivisores n = sumaDivisoresHasta n n 

tomaValorMaxHasta :: Integer -> Integer
tomaValorMaxHasta 1 = 1
tomaValorMaxHasta n = max (sumaDivisores n) (tomaValorMaxHasta (n-1))


--21
--Funcion para chequear si determinados p,q,r cumplen la condicion de p²+q²=r²
esMenorPitagoriano :: Integer->Integer->Integer->Bool
esMenorPitagoriano p q r = p^2 + q^2 <= r^2

pitagorasNFijo :: Integer -> Integer -> Integer -> Integer
pitagorasNFijo n m r | m<0 = 0
                     | esMenorPitagoriano n m r = 1 + pitagorasNFijo n (m-1) r
                     | otherwise = 0 + pitagorasNFijo n (m-1) r
--Voy sumando uno solo si se cumple la condicion pedida, al llegar a 0 termino

pitagoras :: Integer -> Integer -> Integer -> Integer
pitagoras n m r | n==0 = pitagorasNFijo 0 m r
                | otherwise = pitagorasNFijo n m r + pitagoras (n-1) m r
-- Voy haciendo pitagoras con n fijo de cada n hasta llegar a n=0
