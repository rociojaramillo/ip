--1 1. longitud :: [t] -> Integer, que dada una lista devuelve su cantidad de elementos.
longitud :: [t] -> Integer
longitud [] = 0
longitud [x] = 1
longitud (x:xs) = 1 + longitud xs 

--1 b
ultimo :: [t] -> t 
ultimo [x] = x
ultimo (x:xs) = ultimo xs

--1 c 
-- recibe una lista no vacía
--y devuelve esa misma lista sin el último elemento.
principio :: [t] -> [t] 
principio (x:[]) = []
principio (x:xs) = x : principio xs

--1 d
reverso :: [t] -> [t]
reverso [x] = [x]
reverso seq = ultimo seq : reverso (principio seq)

--2 a
pertenece :: (Eq t) => t -> [t] -> Bool
pertenece _ [] = False
pertenece n [x] = n == x 
pertenece n (x:xs) | n == x = True
                   | otherwise = pertenece n xs

--2b
todosIguales :: (Eq t) => [t] -> Bool
todosIguales [] = True
todosIguales [x] = True
todosIguales (x:y:xs) | x == y = todosIguales (y:xs)
                      | otherwise = False 

--2c 
todosDistintos :: (Eq t) => [t] -> Bool
todosDistintos [] = True
todosDistintos [x] = True 
todosDistintos (x:xs) | pertenece x xs = False
                      | otherwise = todosDistintos xs 

--2d 
hayRepetidos :: (Eq t) => [t] -> Bool
hayRepetidos [] = False
hayRepetidos [x] = False
hayRepetidos (x:xs) | pertenece x xs = True
                    | otherwise = hayRepetidos xs
--2e
quitar :: (Eq t) => t -> [t]-> [t]
quitar _ [] = []
quitar n (x:xs) | n == x = xs
                | otherwise = x : quitar n xs
--2f
quitarTodos :: (Eq t) => t -> [t]-> [t]
quitarTodos _ [] = []
quitarTodos elem [x] | elem == x = [x]
quitarTodos elem (x:xs) | elem /= x = x : quitarTodos elem xs 
                        | otherwise= quitarTodos elem xs

--2g
eliminarRepetidos :: (Eq t) => [t] -> [t] 
eliminarRepetidos [] = []
eliminarRepetidos (x:xs) = x : eliminarRepetidos (quitarTodos x xs) 

-- 2h
--estaContenida verifica si cada elemento de una lista xs
--pertenece a otra lista ys, es decir, si xs esta contenida en ys
estaContenida :: (Eq t) => [t] -> [t] -> Bool
estaContenida [] ys = True
estaContenida (x:xs) ys = pertenece x ys && estaContenida xs ys

mismosElementos :: (Eq t) => [t] -> [t] -> Bool
mismosElementos xs ys = estaContenida xs ys && estaContenida ys xs

--2i
capicua :: (Eq t) => [t] -> Bool
capicua (x:xs) = (x:xs) == reverso (x:xs)

--3a
sumatoria :: [Int] -> Int 
sumatoria [] = 0
sumatoria [x] = x
sumatoria (x:xs) = x + sumatoria xs
--3 b
productoria :: [Int] -> Int 
productoria [] = 0
productoria [x] = x
productoria (x:xs) = x * productoria xs
--3 c 
maximo :: [Int] -> Int
maximo [x] = x
maximo (x:y:xs) | x > y = maximo (x:xs)
                | otherwise = maximo (y:xs)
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
--3 h
pares :: [Int] -> [Int] 
pares [] = []
pares [x] | esPar x = [x]
pares (x:xs) | esPar x = x : pares xs
             | otherwise = pares xs

esPar :: Int -> Bool
esPar x = mod x 2 == 0 
--3 i
multiplosDeN :: Integer -> [Integer] -> [Integer]
multiplosDeN _ [] =  []
multiplosDeN n (x:xs) | mod x n == 0 = x:multiplosDeN n (xs)
                      | otherwise = multiplosDeN n (xs)
-- Es analogo a 'pares', pero en lugar de fijarme modulo 2, me fijo modulo n
--3 j 
minimo :: [Integer]->Integer --Funcion auxiliar para ordenar
minimo [x] = x
minimo (x:y:xs) | x<y = minimo (x:xs)
                | otherwise = minimo (y:xs)
ordenar :: [Integer] -> [Integer]
ordenar [] = []
ordenar xs = minimo xs : ordenar (quitar (minimo xs) xs)
-- Agarro el minimo, lo pongo al principio de la lista,
--luego ordeno el resto de la lista sin ese minimo

--4 a
sacarEspaciosRepetidos :: [Char] -> [Char]
sacarEspaciosRepetidos [x] = [x]
sacarEspaciosRepetidos (x:y:xs) | x == ' ' && y == ' ' = sacarEspaciosRepetidos (y:xs)
                                | otherwise = x : sacarEspaciosRepetidos (y:xs)
-- 4 b 
contarEspacios :: [Char] -> Integer
contarEspacios [] = 0
contarEspacios (x:xs) | x == ' ' = 1 + contarEspacios xs 
                      | otherwise = contarEspacios xs

sacarEspacioFin :: [Char] -> [Char]
sacarEspacioFin [] = []
sacarEspacioFin [x] | x == ' ' = []
                    | otherwise = [x]
sacarEspacioFin (x:xs) = x : sacarEspacioFin xs

sacarEspacioInicio :: [Char] -> [Char]
sacarEspacioInicio [] = []
sacarEspacioInicio (x:xs) | x == ' ' = sacarEspacioInicio xs
                          | otherwise = (x:xs) 

limpiarCadena :: [Char] -> [Char]
limpiarCadena lista = sacarEspacioInicio (sacarEspacioFin (sacarEspaciosRepetidos lista))
--junto todas las funciones para limpiar el string

contarPalabras :: [Char] -> Integer
contarPalabras [x] | x /= ' ' = 1
contarPalabras lista = contarEspacios (limpiarCadena lista) +1

--4 c
--auxiliares~~~
primeraPalabra :: [Char] -> [Char]
primeraPalabra [] = []
primeraPalabra (x:xs) | x == ' ' = []
                      | otherwise = x : primeraPalabra xs

sacarPrimeraPalabra :: [Char] -> [Char]
sacarPrimeraPalabra [] = []
sacarPrimeraPalabra (x:xs) | x == ' ' = xs
                           | otherwise = sacarPrimeraPalabra xs

palabras :: [Char] -> [[Char]]
palabras [] = []
palabras lista = (primeraPalabra (limpiarCadena lista)) : palabras (sacarPrimeraPalabra (limpiarCadena lista))

--4 d
palabraMasLargaSinLimpiar :: [Char] -> [Char] 
palabraMasLargaSinLimpiar xs | sacarPrimeraPalabra xs == [] = primeraPalabra xs
                             | longitud (primeraPalabra xs) > longitud (palabraMasLargaSinLimpiar (sacarPrimeraPalabra xs)) = primeraPalabra xs
                             | otherwise = palabraMasLargaSinLimpiar (sacarPrimeraPalabra xs)

palabraMasLarga :: [Char] -> [Char]
palabraMasLarga xs = palabraMasLargaSinLimpiar (limpiarCadena xs)
--4 e
aplanar :: [[Char]]->[Char]
aplanar [] = []
aplanar (x:xs) = x ++ aplanar xs
--4 f
aplanarConBlancos :: [[Char]] -> [Char]
aplanarConBlancos [] = []
aplanarConBlancos (x:xs) = x ++[' ']++ aplanarConBlancos xs
--4 g
nBlancos :: Integer -> [Char]
nBlancos 0 = []
nBlancos n = ' ' : nBlancos (n-1)

aplanarConNBlancos :: [[Char]] -> Integer-> [Char]
aplanarConNBlancos [] _ = []
aplanarConNBlancos [x] n = x ++ []
aplanarConNBlancos (x:xs) n = (x ++ nBlancos n) ++ aplanarConNBlancos xs n

--5.1
sumaHasta :: (Num t) => [t] -> Integer -> t
sumaHasta _ 0 = 0 
sumaHasta (x:xs) n = x + sumaHasta xs (n-1)

sumaDesde :: (Num t) => [t] -> Integer -> [t]
sumaDesde (x:xs) m
    | m <= longitud (x:xs) = sumaHasta (x:xs) m : sumaDesde (x:xs) (m+1)
    | otherwise = []

sumaAcumulada :: (Num t) => [t] -> [t] 
sumaAcumulada lista = sumaDesde lista 1  

--5.2
descomponerEnPrimos :: [Integer] -> [[Integer]]
descomponerEnPrimos [] = []
descomponerEnPrimos (x:xs) = factoresPrimos x : descomponerEnPrimos xs

factoresPrimos :: Integer -> [Integer]
factoresPrimos 1 = []
factoresPrimos n = menorFactor : factoresPrimos (div n menorFactor)
            where menorFactor = menorDivisor n

menorDivisor :: Integer -> Integer
menorDivisor n = menorDivisorAux n 2

menorDivisorAux :: Integer -> Integer -> Integer
menorDivisorAux a i | mod a i == 0 = i 
                    | otherwise = menorDivisorAux a (i+1)
--6
type Texto = [Char]
type Nombre = Texto
type Telefono = Texto
type Contacto = (Nombre, Telefono)
type ContactosTel = [Contacto]

enLosContactos :: Nombre -> ContactosTel -> Bool
enLosContactos _ [] = False
enLosContactos nombre ((nombreContacto, _):contactos) | nombre == nombreContacto = True
                                                      | otherwise = enLosContactos nombre contactos

agregarContacto :: Contacto -> ContactosTel -> ContactosTel 
-- asumamos que no hay dos contactos con el mismo nombre
agregarContacto contacto [] = [contacto]
agregarContacto (nombre, tel) ((cNombre,cTel):contactos) | nombre == cNombre = (nombre,tel) : contactos
                                                         | otherwise = (cNombre,cTel) : agregarContacto (nombre,tel) contactos

eliminarContacto :: Nombre ->ContactosTel ->ContactosTel
eliminarContacto nombre [] = []
eliminarContacto nombre ((nom, tel):contactos) | nombre == nom = contactos
                                               | otherwise = (nom, tel) : eliminarContacto nombre contactos

--7
type Identificacion = Integer
type Ubicacion = Texto
type Estado = (Disponibilidad, Ubicacion)
type Locker = (Identificacion, Estado)
type MapaDeLockers = [Locker]
type Disponibilidad = Bool
--7.1
existeElLocker :: Identificacion ->MapaDeLockers ->Bool
existeElLocker num [] = False
existeElLocker num ((id,_): lockers) | num == id = True
                                     | otherwise = existeElLocker num lockers

ubicacionDelLocker :: Identificacion ->MapaDeLockers ->Ubicacion
ubicacionDelLocker _ [] = []
ubicacionDelLocker num ((id,(dispo, ubi)): lockers) | num == id = ubi
                                                    | otherwise = ubicacionDelLocker num lockers

estaDisponibleElLocker :: Identificacion ->MapaDeLockers ->Bool
estaDisponibleElLocker _ [] = False
estaDisponibleElLocker num ((id,(dispo, ubi)): lockers) | num == id && (dispo== True) = True
                                                        | otherwise = estaDisponibleElLocker num lockers

ocuparLocker :: Identificacion -> MapaDeLockers -> MapaDeLockers
ocuparLocker _ [] = [] 
ocuparLocker num ((id,(dispo, ubi)): lockers)
  | num == id && dispo = (id, (False, ubi)) : lockers -- Si lo encuentra y está disponible, lo ocupa.
  | num == id = (id, (dispo, ubi)) : lockers -- Si lo encuentra pero está ocupado, lo deja como está.
  | otherwise = (id, (dispo, ubi)) : ocuparLocker num lockers -- Si no es el locker buscado, sigue buscando.
--En Haskell, cuando escribes solo dispo en una condición booleana,
--se sobreentiende que estás preguntando si su valor es True. No es necesario escribir explícitamente dispo == True.
