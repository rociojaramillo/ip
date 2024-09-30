{-

¡Vamos Campeones!
En exactas se está jugando un torneo de fútbol y la facultad le pidió a los alumnos de IP programar algunas
funcionalidades en Haskell, Los datos con los que contamos para esto son los nombres de los equipos que participan
del torneo, los nombres de los arqueros titulares de cada uno de dichos equipos, y la cantidad de goles recibidos
por esos arqueros. Los nombres de los equipos y sus respectivos arqueros serán modelados mediante tuplas de tipo
(String, String), donde la primera componente representa el nombre del equipo, y la segunda representa el nombre
del arquero titular de dicho equipo.
En los problemas en los cuales se reciben como parámetros secuencias arquerosPorEquipo y goles, cada posición de
la lista goles representará la cantidad de goles recibidos por el arquero del equipo que se encuentra en esa misma
posicion de arquerosPorEquipo. Por ejemplo, si la lista arquerosPorEquipo es [("Sacachispas", "Neyder Aragon"),
("Fenix", "Nahuel Galardi")] y la lista de goleses [3, 5], eso indicaría que Neyder Aragon recibió 3 goles, y
Nahuel Galardi 5.

Se pueden usar las siguientes funciones del preludio:
	- Listas: head, tail, last, init, length, elem, ++
	- Tuplas: fst, snd
	- Operaciones Lógicas: &&, ||, not
	- Constructores de listas: (x:xs), []
	- Constructores de tuplas: (x, y)


1) Atajaron Suplentes
problema atajaronSuplentes (arquerosPorEquipo: seq<String X String>, goles: seq<Z>, totalGolesTorneo: Z): Z {
	requiere: {equiposValidos(arquerosPorEquipo)
	requiere: {|arquerosPorEquipo| = |goles|}
	requiere: {Todos los elementos de goles son mayores o iguales a 0}
	requiere: {La suma de todos los elementos de goles es menor o igual a totalGolesTorneo}
	asegura: {
	res es la cantidad de goles recibidos en el torneo por arqueros que no son titulares en sus equipos.
	}
}-}
------------------------------1---------------------------
atajaronSuplentes :: [(String, String)] -> [Integer] -> Integer -> Integer
atajaronSuplentes _ goles totalGolesTorneo = totalGolesTorneo - sumaGolesTitulares goles

-- Función auxiliar para sumar los goles recibidos por los arqueros titulares
sumaGolesTitulares :: [Integer] -> Integer
sumaGolesTitulares [] = 0
sumaGolesTitulares (x:xs) = x + sumaGolesTitulares xs

{-
2) Equipos Válidos
problema equiposValidos (arquerosPorEquipo: seq<String X String>): Bool {
	requiere: {True}
	asegura: {
	(res = True) <=> arquerosPorEquipo no contiene nombres de clubes repetidos, ni arqueros repetidos, ni jugadores con nombre del club
	}
}-}

-- Función principal que verifica si los equipos son válidos
equiposValidos :: [(String, String)] -> Bool
equiposValidos equipos = noSeRepitenClubesYArqueros equipos && noHayJugEnEquipos equipos

-- Verifica que no haya clubes ni arqueros repetidos
noSeRepitenClubesYArqueros :: [(String, String)] -> Bool
noSeRepitenClubesYArqueros [] = True
noSeRepitenClubesYArqueros ((club, arquero):equipos) = not (existeClubOArquero club arquero equipos) && noSeRepitenClubesYArqueros equipos

-- Chequea si el club o arquero ya existe en la lista
existeClubOArquero :: String -> String -> [(String, String)] -> Bool
existeClubOArquero _ _ [] = False
existeClubOArquero club arquero ((c,a):equipos) = (club == c|| arquero == a) || existeClubOArquero club arquero equipos

-- Verifica que ningún arquero tenga el mismo nombre que el club
noHayJugEnEquipos :: [(String, String)] -> Bool
noHayJugEnEquipos [] = True
noHayJugEnEquipos ((club, arquero):equipos) = (club /= arquero) && noHayJugEnEquipos equipos

{-
3) Porcentaje de goles
problema porcentajeDeGoles (arquero: String, arquerosPorEquipo: seq<String X String>, goles: seq<Z>): R {
	requiere: {La segunda componente de algún elemento de arquerosPorEquipo es arquero}
	requiere: {equiposValidos(arquerosPorEquipo)}
	requiere: {|arquerosPorEquipo| = |goles|}
	requiere: {Todos los elementos de goles son mayores o iguales a 0}
	requiere: {Hay al menos un elemento de goles mayores estricto a 0}
	asegura: {
	res es el porcentaje de goles que recibió arquero sobre el total de goles recibidos por arqueros titulares
	}
}

Para resolver este ejercicio pueden utilizar la siguiente función que devuelve como float la división entre dos
numeros de tipo Int.
-}
division :: Integer -> Integer -> Float
division a b = fromIntegral a / fromIntegral b

porcentajeDeGoles :: String -> [(String, String)] -> [Integer] -> Float
porcentajeDeGoles arquero ((eq,arq):eqs) (goles:gs) | arq == arquero = division goles golestotales
                                                    | otherwise = porcentajeDeGoles arquero eqs gs
                                                    where golestotales = sumadegoles (goles:gs) 
sumadegoles :: [Integer] -> Integer
sumadegoles [] = 0
sumadegoles (x:xs) = x + sumadegoles xs
{-
4) Valla Menos Vencida
problema vallaMenosVencida (arquerosPorEquipo: seq<String X String>, goles: seq<Z>): String {
	requiere: {equiposValidos(arquerosPorEquipo)}
	requiere: {|arquerosPorEquipo| = |goles|}
	requiere: {Todos los elementos de goles son mayores o iguales a 0}
	requiere: {|goles| > 0}
	asegura: {
	res es alguno de los arqueros de arquerosPorEquipo que menor goles recibió de acuerdo a goles
	}
}-}         
vallaMenosVencida :: [(String, String)] -> [Integer] -> String
vallaMenosVencida [(eq,arq)] [g] = arq  -- Si solo queda un arquero, devolverlo
vallaMenosVencida ((eq,arq):(eq2,arq2):eqs) (g1:g2:gs) | g1 <= g2 = vallaMenosVencida ((eq,arq):eqs) (g1:gs)  -- Si el primer arquero recibió menos goles
                                                       | otherwise = vallaMenosVencida ((eq2,arq2):eqs) (g2:gs)  -- Si el segundo arquero recibió menos goles
