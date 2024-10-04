webide:
  terminal:
    enabled: true
module Solucion where

type Ciudad = String
type Duracion = Float
type Vuelo = (Ciudad, Ciudad, Duracion)

type AgenciaDeViajes = [Vuelo]

-- EJERCICIO 1

vuelosValidos :: AgenciaDeViajes -> Bool
vuelosValidos [] = True
vuelosValidos [x] = vueloValido x 
vuelosValidos (x:xs) | vueloValido x && noHayTuplasRepetidas x (x:xs) && noHayComponentesRepetidos x (x:xs) = vuelosValidos xs
                     | otherwise = False

--Funciones auxiliares:

-- Verifica que un vuelo es válido
vueloValido :: Vuelo -> Bool
vueloValido (origen, destino, duracion) = origen /= destino && duracion > 0

-- Verifica que no hay vuelos repetidos en la lista
noHayTuplasRepetidas :: Vuelo -> AgenciaDeViajes -> Bool
noHayTuplasRepetidas _ [] = True
noHayTuplasRepetidas tupla (x:xs) | tupla == x = False
                                  | otherwise  = noHayTuplasRepetidas tupla xs

-- Verifica que no haya vuelos con los mismos componentes origen y destino
noHayComponentesRepetidos :: Vuelo -> AgenciaDeViajes -> Bool
noHayComponentesRepetidos _ [] = True
noHayComponentesRepetidos (a,b,c) ((d,e,f):xs) | (a == d) && (b == e) = False 
                                               | otherwise = noHayComponentesRepetidos (a,b,c) xs


-- EJERCICIO 2
ciudadesConectadas :: AgenciaDeViajes -> Ciudad -> [Ciudad]
ciudadesConectadas agencia ciudad | vuelosValidos agencia = eliminarRepetidos (origen agencia ciudad ++ destinos agencia ciudad) 

eliminarRepetidos :: [String] -> [String]
eliminarRepetidos [] = []
eliminarRepetidos [x] = [x]
eliminarRepetidos (x:y:xs) | x == y = x : eliminarRepetidos xs
                           | otherwise = eliminarRepetidos (y:xs)


destinos :: AgenciaDeViajes -> Ciudad -> [Ciudad]
destinos [] _ = []
destinos ((a,b,c) : xs) ciudad | ciudad == b = a : destinos xs ciudad
                               | otherwise = destinos xs ciudad

origen :: AgenciaDeViajes -> Ciudad -> [Ciudad]
origen [] _ = []
origen ((a,b,c) : xs) ciudad | ciudad == a = b : origen xs ciudad
                             | otherwise = origen xs ciudad

-- EJERCICIO 3
modernizarFlota :: AgenciaDeViajes -> AgenciaDeViajes
modernizarFlota [(x,y,z)] | vuelosValidos [(x,y,z)] = [(x,y, (menosTiempo z))]
modernizarFlota ((a,b,c):xs) | vuelosValidos ((a,b,c):xs) = (a, b, (menosTiempo c)) : modernizarFlota xs

menosTiempo :: Float -> Float
menosTiempo n = n - (n * 0.1) 

-- EJERCICIO 4 MAL

ciudadMasConectada :: AgenciaDeViajes -> Ciudad
ciudadMasConectada [(x,y,z)] | vuelosValidos [(x,y,z)] = x
ciudadMasConectada agencia | vuelosValidos agencia = masRepetido (aplanarCiudades agencia)

aplanarCiudades :: AgenciaDeViajes -> [String]
aplanarCiudades [] = []
aplanarCiudades [(x,y,z)] = [x, y]
aplanarCiudades ((a,b,c): xs) = a : b :aplanarCiudades xs

masRepetido :: [String] -> String
masRepetido [x] = x
masRepetido (x:y:xs) | (cantApariciones x (x:y:xs)) >= (cantApariciones y (x:y:xs)) = masRepetido (x:xs)
                     | otherwise = masRepetido (y:xs)

cantApariciones :: String -> [String] -> Integer
cantApariciones _ [] = 0
cantApariciones ciudad (x:xs) | ciudad == x = 1 + cantApariciones ciudad xs
                              | otherwise = cantApariciones ciudad xs

-- EJERCICIO 5

sePuedeLlegar :: AgenciaDeViajes -> Ciudad -> Ciudad -> Bool
sePuedeLlegar [] _ _ = False
sePuedeLlegar vuelos origen destino | existeVueloDirecto vuelos origen destino = True
                                    | existeVueloConEscala vuelos origen destino = True
                                    | otherwise = False

-- Verificar si existe un vuelo directo
existeVueloDirecto :: AgenciaDeViajes -> Ciudad -> Ciudad -> Bool
existeVueloDirecto [] _ _ = False
existeVueloDirecto ((o, d, _):vuelos) origen destino | o == origen && d == destino = True
                                                     | otherwise = existeVueloDirecto vuelos origen destino

-- Verificar si existe un vuelo con una escala
existeVueloConEscala :: AgenciaDeViajes -> Ciudad -> Ciudad -> Bool
existeVueloConEscala [] _ _ = False
existeVueloConEscala ((o, d, _):vuelos) origen destino | o == origen && existeVueloDirecto vuelos d destino = True
                                                       | o == origen && existeVueloConEscala vuelos d destino = True 
                                                       | otherwise = existeVueloConEscala vuelos origen destino

