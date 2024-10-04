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
{-
noHayTuplasRepetidas :: Vuelo -> AgenciaDeViajes -> Bool
noHayTuplasRepetidas _ [] = True
noHayTuplasRepetidas tupla (x:xs) | aparece tupla (x:xs) > 1 = False
                                  | aparece tupla (x:xs) == 1 = True
                                  | otherwise = noHayTuplasRepetidas tupla xs

aparece :: Vuelo -> AgenciaDeViajes -> Int
aparece _ [] = 0
aparece tupla [x] | tupla == x = 1 
aparece tupla (x:xs) | tupla == x =  1 + aparece tupla xs 
                     | otherwise = aparece tupla xs
-}
-- Verifica que no haya vuelos con los mismos componentes origen y destino
noHayComponentesRepetidos :: Vuelo -> AgenciaDeViajes -> Bool
noHayComponentesRepetidos _ [] = True
noHayComponentesRepetidos (a,b,c) ((d,e,f):xs) | (a == d) && (b == e) = False 
                                               | otherwise = noHayComponentesRepetidos (a,b,c) xs


{-
noHayComponentesRepetidos :: Vuelo -> AgenciaDeViajes -> Bool
noHayComponentesRepetidos _ [] = True
noHayComponentesRepetidos tupla (x:xs) | fst tupla == fst x || snd tupla == snd x = False
                                       | otherwise = noHayComponentesRepetidos tupla xs 
-}


-- EJERCICIO 2
ciudadesConectadas :: AgenciaDeViajes -> Ciudad -> [Ciudad]
ciudadesConectadas _ _ = ["BsAs"] -- Borrar y escribir el código correcto

-- EJERCICIO 3
modernizarFlota :: AgenciaDeViajes -> AgenciaDeViajes
modernizarFlota _ = [("BsAs","Rosario",9.0)] -- Borrar y escribir el código correcto


-- EJERCICIO 4
ciudadMasConectada :: AgenciaDeViajes -> Ciudad
ciudadMasConectada _ = "Rosario" -- Borrar y escribir el código correcto


-- EJERCICIO 5
sePuedeLlegar :: AgenciaDeViajes -> Ciudad -> Ciudad -> Bool
sePuedeLlegar vuelos origen destino = True -- Borrar y escribir el código correcto


-- EJERCICIO 6
duracionDelCaminoMasRapido :: AgenciaDeViajes -> Ciudad -> Ciudad -> Duracion
duracionDelCaminoMasRapido _ _ _ = 10.0 -- Borrar y escribir el código correcto



-- EJERCICIO 7
puedoVolverAOrigen :: AgenciaDeViajes -> Ciudad ->  Bool
puedoVolverAOrigen vuelos origen = True -- Borrar y escribir el código correcto
---
-
