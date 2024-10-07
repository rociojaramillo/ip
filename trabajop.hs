module Simulacro1 where

type Ciudad = String
type Duracion = Float
type Vuelo = (Ciudad, Ciudad, Duracion)
type AgenciaDeViajes = [Vuelo]

vueloValido :: Vuelo -> Bool
vueloValido (x1,x2,x3) | x1 /= x2 && x3 > 0 = True
                       | otherwise = False

perteneceAAgencia :: Vuelo -> AgenciaDeViajes -> Bool
perteneceAAgencia c [] = False
perteneceAAgencia (c1,c2,c3) ((x1,x2,x3):xs) | c1 == x1 && c2 == x2 = True
                                             | otherwise = perteneceAAgencia (c1,c2,c3) (xs)                     

vuelosValidos :: AgenciaDeViajes -> Bool
vuelosValidos [] = True
vuelosValidos [x] | vueloValido x = True
                  | otherwise = False
vuelosValidos (x:y:xs) | perteneceAAgencia x (y:xs) || vueloValido x == False = False
                       | otherwise = vuelosValidos (y:xs)

pertenece :: String -> [String] -> Bool
pertenece c [] = False
pertenece c (x:xs) | c == x = True
                   | otherwise = pertenece c (xs)

eliminarRepetidos :: [String] -> [String]
eliminarRepetidos [] = []
eliminarRepetidos (x:xs) | pertenece x (xs) = eliminarRepetidos (xs)
                         | otherwise = x : eliminarRepetidos (xs)                                                           

ciudadesConectadas :: AgenciaDeViajes -> Ciudad -> [Ciudad]
ciudadesConectadas [] c = []  
ciudadesConectadas ((x1,x2,x3):xs) c | c == x1 = eliminarRepetidos (x2 : ciudadesConectadas (xs) c) 
                                     | c == x2 = eliminarRepetidos (x1 : ciudadesConectadas (xs) c)                                         
                                     | otherwise = ciudadesConectadas (xs) c
                               

modernizarFlota :: AgenciaDeViajes -> AgenciaDeViajes
modernizarFlota [] = []
modernizarFlota ((x1,x2,x3):xs) = (x1,x2,x3 - (x3 / 10)) : modernizarFlota (xs) 

listarCiudades :: AgenciaDeViajes -> [Ciudad]
listarCiudades [] = []
listarCiudades ((x1,x2,x3):xs) = x1 : x2 : listarCiudades (xs)

cantAparicionesAgencia :: [Ciudad] -> Ciudad -> Integer
cantAparicionesAgencia [] c = 0
cantAparicionesAgencia (x:xs) c | c == x = 1 + cantAparicionesAgencia (xs) c 
                                | otherwise = cantAparicionesAgencia (xs) c  

masApariciones :: [Ciudad] -> Ciudad
masApariciones [c] = c 
masApariciones (x:y:xs) | cantAparicionesAgencia (x:y:xs) x >= cantAparicionesAgencia (x:y:xs) y = masApariciones (x:xs)
                        | otherwise = masApariciones (y:xs)

perteneceAAgenciaInvertido :: Vuelo -> AgenciaDeViajes -> Bool
perteneceAAgenciaInvertido c [] = False
perteneceAAgenciaInvertido (c1,c2,c3) ((x1,x2,x3):xs) | c1 == x2 && c2 == x1 = True
                                                      | otherwise = perteneceAAgenciaInvertido (c1,c2,c3) (xs)                        

eliminarVuelosRepetidos :: AgenciaDeViajes -> AgenciaDeViajes
eliminarVuelosRepetidos [] = []
eliminarVuelosRepetidos [c] = [c]
eliminarVuelosRepetidos (x:y:xs) | perteneceAAgenciaInvertido x (y:xs) = eliminarVuelosRepetidos (y:xs)
                                 | otherwise = x : eliminarVuelosRepetidos (y:xs)                                                        

ciudadMasConectada :: AgenciaDeViajes -> Ciudad
ciudadMasConectada (x:xs) = masApariciones (listarCiudades (eliminarVuelosRepetidos (x:xs)))



dejarSoloVuelosOrigen :: Ciudad -> AgenciaDeViajes -> AgenciaDeViajes
dejarSoloVuelosOrigen o [] = []
dejarSoloVuelosOrigen o ((x1,x2,x3):xs) | o == x1 = (x1,x2,x3) : dejarSoloVuelosOrigen o (xs)
                                        | otherwise = dejarSoloVuelosOrigen o (xs)                                

dejarSoloVuelosDestino :: Ciudad -> AgenciaDeViajes -> AgenciaDeViajes
dejarSoloVuelosDestino d [] = []
dejarSoloVuelosDestino d ((x1,x2,x3):xs) | d == x2 = (x1,x2,x3) : dejarSoloVuelosDestino d (xs)
                                         | otherwise = dejarSoloVuelosDestino d (xs)  

hayVueloDirecto :: AgenciaDeViajes -> Ciudad -> Ciudad -> Bool
hayVueloDirecto [] o d = False
hayVueloDirecto ((x1,x2,x3):xs) o d | x1 == o && x2 == d = True
                                    | otherwise = hayVueloDirecto (xs) o d 

hayEscala :: Vuelo -> AgenciaDeViajes -> Bool
hayEscala c [] = False
hayEscala (c1,c2,c3) ((x1,x2,x3):xs) | c2 == x1 = True
                                     | otherwise = hayEscala (c1,c2,c3) (xs)   

sePuedeLlegarAux :: AgenciaDeViajes -> AgenciaDeViajes -> Bool
sePuedeLlegarAux [] [] = False
sePuedeLlegarAux [] _ = False 
sePuedeLlegarAux _ [] = False
sePuedeLlegarAux (x:xs) (y:ys) | hayEscala x (y:ys) = True
                               | otherwise = sePuedeLlegarAux (xs) (y:ys)                                                                     

sePuedeLlegar :: AgenciaDeViajes -> Ciudad -> Ciudad -> Bool 
sePuedeLlegar [] _ _ = False  
sePuedeLlegar (x:xs) o d | hayVueloDirecto (x:xs) o d = True 
                         | otherwise = sePuedeLlegarAux (dejarSoloVuelosOrigen o (x:xs)) (dejarSoloVuelosDestino d (x:xs))                                   

----6
-- Busca el vuelo directo más corto entre dos ciudades
vueloDirecto :: AgenciaDeViajes -> Ciudad -> Ciudad -> Duracion
vueloDirecto [] _ _ = 0
vueloDirecto ((o,d,dur):xs) origen destino | o == origen && d == destino = dur
                                           | otherwise = vueloDirecto xs origen destino

-- Busca el vuelo con escala más corto entre dos ciudades
vueloConEscala :: AgenciaDeViajes -> Ciudad -> Ciudad -> Duracion
vueloConEscala agencia origen destino = buscaVueloConEscala (vuelosDesde agencia origen) agencia destino

-- Filtra vuelos que tienen una ciudad de origen específica
vuelosDesde :: AgenciaDeViajes -> Ciudad -> AgenciaDeViajes
vuelosDesde [] _ = []
vuelosDesde ((o,d,dur):xs) origen | o == origen = (o,d,dur) : vuelosDesde xs origen
                                  | otherwise = vuelosDesde xs origen

-- Busca un vuelo con escala, comparando las duraciones 
buscaVueloConEscala :: AgenciaDeViajes -> AgenciaDeViajes -> Ciudad -> Duracion
buscaVueloConEscala [] _ _ = 0 
buscaVueloConEscala ((o1,d1,dur1):xs) vuelosDestino destino = buscaVuelo escalaRestante escalaMinima
                                                            where escalaActual = vueloDirecto vuelosDestino d1 destino
                                                                  escalaRestante = buscaVueloConEscala xs vuelosDestino destino
                                                                  escalaMinima = dur1 + escalaActual

-- Compara la duración de la escala actual con la restante
buscaVuelo :: Duracion -> Duracion -> Duracion
buscaVuelo dur1 dur2 | dur1 == 0 = dur2
                     | dur2 == 0 = dur1
                     | dur1 <= dur2 = dur1
                     | otherwise = dur2

-- Calcula la duración del camino más rápido (directo o con una escala)
duracionDelCaminoMasRapido :: AgenciaDeViajes -> Ciudad -> Ciudad -> Duracion
duracionDelCaminoMasRapido agencia origen destino = seleccionaVuelo vueloDirecto vueloEscala
                                                    where vueloDirecto = vueloDirectoMinimo agencia origen destino
                                                          vueloEscala = vueloConEscala agencia origen destino
    
-- Compara las duraciones del vuelo directo y el de escala
seleccionaVuelo :: Duracion -> Duracion -> Duracion
seleccionaVuelo dur1 dur2 | dur1 == 0 = dur2
                          | dur2 == 0 = dur1
                          | dur1 <= dur2 = dur1
                          | otherwise = dur2

-- Función auxiliar para vuelo directo mínimo
vueloDirectoMinimo :: AgenciaDeViajes -> Ciudad -> Ciudad -> Duracion
vueloDirectoMinimo agencia origen destino = vueloDirecto agencia origen destino

--7

{-
puedoVolverAOrigen :: AgenciaDeViajes -> Ciudad -> Bool
puedoVolverAOrigen [] _ = False
puedoVolverAOrigen [(a,b,c)] ciu | b == ciu = True
                                 | otherwise = False
puedoVolverAOrigen ((x, y, z):as) ciudad | sePuedeLlegar ((x, y, z):as) ciudad d && hayVueloDirecto ((x, y, z):as) d ciudad = True
                                         | sePuedeLlegar ((x, y, z):as) ciudad d && hayEscala (d, ciudad, z) as = True
                                         | sePuedeLlegar ((x, y, z):as) ciudad d && hayMasDeUnaEscala (d, ciudad, z) as= True
                                         | otherwise = puedoVolverAOrigen as ciudad
                                         where d = posibleDestino ((x, y, z):as) ciudad

hayMasDeUnaEscala :: Vuelo -> AgenciaDeViajes -> Bool
hayMasDeUnaEscala c [] = False
hayMasDeUnaEscala vue [agencia] = hayEscala vue [agencia]
hayMasDeUnaEscala (c1,c2,c3) ((x1,x2,x3):xs) | hayEscala (c1,c2,c3) ((x1,x2,x3):xs) && hayMasDeUnaEscala (x1,x2,x3) xs = True
                                             | otherwise = hayMasDeUnaEscala (c1,c2,c3) (xs)   

posibleDestino :: AgenciaDeViajes -> Ciudad -> Ciudad
posibleDestino [(origen,destino,duracion)] x | origen == x = destino 
                                             | otherwise = destino
posibleDestino ((o, d, dur):as) c | o == c = d
                                  | otherwise = posibleDestino as (buscardestino (o, d, dur) conectadas)
                                   where conectadas = ciudadesConectadas ((o, d, dur):as) c

buscardestino :: Vuelo -> [Ciudad] -> Ciudad
buscardestino (origen,destino,duracion) [] = destino
buscardestino (o, d, dur) (c:cs) | d == c = d
                                 | otherwise = buscardestino (o, d, dur) cs  

-}


puedoVolverAOrigen :: AgenciaDeViajes -> Ciudad -> Bool
puedoVolverAOrigen [] c = False
puedoVolverAOrigen (x:xs) c = puedoVolverAOrigenAux (dejarSoloVuelosOrigen c (x:xs)) (x:xs) c


puedoVolverAOrigenAux :: AgenciaDeViajes -> AgenciaDeViajes -> Ciudad -> Bool
puedoVolverAOrigenAux [] _ _ = False
puedoVolverAOrigenAux (x:xs) (y:ys) c | hayVueltaDirecta2 (x:xs) (y:ys) = True
                                      | otherwise = puedoVolverAOrigenAux (sumaEscalas2 (x:xs) (y:ys)) (y:ys) c
                                                                          

algunoLlega :: Ciudad -> AgenciaDeViajes -> Bool
algunoLlega c [] = False
algunoLlega c ((x1,x2,x3):xs) | c == x2 = True
                              | otherwise = algunoLlega c (xs)                               


hayVueltaDirecta :: Vuelo -> AgenciaDeViajes -> Bool
hayVueltaDirecta _ [] = False
hayVueltaDirecta (c1,c2,c3) ((x1,x2,x3):xs) | c1 == x2 && c2 == x1 = True
                                            | otherwise = hayVueltaDirecta (c1,c2,c3) (xs)

hayVueltaDirecta2 :: AgenciaDeViajes -> AgenciaDeViajes -> Bool
hayVueltaDirecta2 [] _ = False
hayVueltaDirecta2 (x:xs) (y:ys) | hayVueltaDirecta x (y:ys) = True
                                | otherwise = hayVueltaDirecta2 (xs) (y:ys)

agregaEscalas :: Vuelo -> AgenciaDeViajes -> AgenciaDeViajes
agregaEscalas c [] = [] 
agregaEscalas (c1,c2,c3) ((x1,x2,x3):xs) | c2 == x1 = (x1,x2,x3) : agregaEscalas (c1,c2,c3) (xs)
                                         | otherwise = agregaEscalas (c1,c2,c3) (xs)

agregaEscalasDeLista :: AgenciaDeViajes -> AgenciaDeViajes -> AgenciaDeViajes
agregaEscalasDeLista _ [] = []
agregaEscalasDeLista [] _ = []
agregaEscalasDeLista ((x1,x2,x3):xs) ((y1,y2,y3):ys) = agregaEscalas (x1,x2,x3) ((y1,y2,y3):ys) ++ agregaEscalasDeLista (xs) ((y1,y2,y3):ys)                                          


dejarSoloVuelosOrigen :: Ciudad -> AgenciaDeViajes -> AgenciaDeViajes
dejarSoloVuelosOrigen o [] = []
dejarSoloVuelosOrigen o ((x1,x2,x3):xs) | o == x1 = (x1,x2,x3) : dejarSoloVuelosOrigen o (xs)
                                        | otherwise = dejarSoloVuelosOrigen o (xs)   

sumaEscalas :: Vuelo -> AgenciaDeViajes -> AgenciaDeViajes
sumaEscalas _ [] = []
sumaEscalas (c1,c2,c3) ((x1,x2,x3):xs) | c2 == x1 = (c1,x2,c3+x3) : sumaEscalas (c1,c2,c3) (xs)
                                       | otherwise = sumaEscalas (c1,c2,c3) (xs)

sumaEscalas2 :: AgenciaDeViajes -> AgenciaDeViajes -> AgenciaDeViajes
sumaEscalas2 [] _ = []
sumaEscalas2 ((x1,x2,x3):xs) ((y1,y2,y3):ys) = sumaEscalas (x1,x2,x3) ((y1,y2,y3):ys) ++ sumaEscalas2 (xs) ((y1,y2,y3):ys)                                       

