{-Introducción a la Programación
Primer Parcial - Turno Mañana
* El parcial se aprueba con 6 puntos
* Podrás utilizar las siguientes funciones del prelude
   * Listas: head, tail, last, init, length, elem, ++
   * Tuplas: fst, snd
   * Operaciones lógicas: &&, ||, not
   * Constructores de listas: (x:xs), []
   * Constructores de tuplas: (x,y)
* Si querés utilizar Hunit para testear tu código acá tenés un script de ejemplo.
Viva la democracia:

A continuación presentamos una serie de ejercicios que tienen como objetivo implementar funciones para sistema de escrutinio de una elección presidencial.
Leer las descripciones y especificaciones e implementar las funciones requeridas en Haskell, utilizado sóĺamente las herramientas vistas en clase.

Las fórmulas presidenciales serán representadas por tuplas (String x String), donde la primera componente será el nombre del candidato a presidente,
y la segunda componente será el nombre del candidato a vicepresidente.
En los problemas en los cuales se reciban como parámetro secuencias de fórmulas y votos, cada posición de la lista votos representará
la cantidad de votos obtenidos por la fórmula del parámetro formulas en esa misma posición. Por ejemplo, si la lista de fórmulas es
 [("Juan Pérez","Susana García"), ("María Montero","Pablo Moreno")] y la lista de votos fuera [34, 56], eso indicaría que la fórmula 
 encabezada por María Montero obtuvo 56 votos, y la lista encabezada por Juan Pérez obtuvo 34 votos.
________________


1) Porcentaje de Votos Afirmativos [1 punto]
problema porcentajeDeVotosAfirmativos (formulas: seq⟨String x String⟩,votos:seq< Z >, cantTotalVotos: Z) : R {
 requiere: {¬formulasInvalidas(formulas)}
 requiere: {|formulas| = |votos|}
 requiere: {Todos los elementos de votos son mayores o iguales a 0}
 requiere: {La suma de todos los elementos de votos es menor o igual a cantTotalVotos}
 asegura: {res es el porcentaje de votos no blancos (es decir, asociados a alguna de las fórmulas) sobre el total de votos emitidos}
}
Para resolver este ejercicio pueden utilizar la siguiente función que devuelve como Float la división entre dos números de tipo Int:
________________
-}


-- Ejercicio 1
sumadevotos :: [Integer] -> Integer
sumadevotos [] = 0
sumadevotos (v:vs) = v + sumadevotos vs

division :: Integer -> Integer -> Float
division a b = (fromIntegral a) / (fromIntegral b)

porcentajeDeVotosAfirmativos :: [(String, String)] -> [Integer] -> Integer -> Float
porcentajeDeVotosAfirmativos [] _ total = 0.0  -- Caso base: si no hay fórmulas, no hay votos afirmativos.
porcentajeDeVotosAfirmativos _ [] total = 0.0  -- Caso base: si no hay votos, el porcentaje es 0.
porcentajeDeVotosAfirmativos ((x,y):xs) (v:vs) total = division (sumadevotos (v:vs)) total

{-
2) Formulas Inválidas [3 puntos]
problema formulasInvalidas (formulas: seq⟨String x String⟩) : Bool {
 requiere: {True}
 asegura: {(res = true) <=> formulas contiene un candidato se propone para presidente y vicepresidente en la misma fórmula;
 o algún candidato se postula para presidente o vice en más de una fórmula }
________________
-}

-- Ejercicio 2                                                   
formulasInvalidas :: [(String, String)] -> Bool
formulasInvalidas [] = False  -- Si no hay fórmulas, no hay error.
formulasInvalidas ((pres, vice):listas) | esElMismo (pres, vice) = True  -- Si un candidato es pres y vice, es inválido.
                                        | not (noSeRepite (pres, vice) listas) = True  -- Si se repite en otras fórmulas, es inválido.
                                        | otherwise = formulasInvalidas listas  -- Continúa con las siguientes fórmulas.

esElMismo :: (String, String) -> Bool
esElMismo (pres, vice) = pres == vice  -- Verifica si el presidente es igual al vicepresidente.

noSeRepite :: (String, String) -> [(String, String)] -> Bool
noSeRepite _ [] = True  -- Si no hay más fórmulas, no hay repetición.
noSeRepite (pres1, vice1) ((pres2, vice2):listas) | pres1 == pres2 || pres1 == vice2 || vice1 == pres2 || vice1 == vice2 = False  -- Si se repite, es inválido.
                                                  | otherwise = noSeRepite (pres1, vice1) listas  -- Sigue revisando el resto.
                            
{-3) Porcentaje de Votos [3 puntos]
problema porcentajeDeVotos (vice: String, formulas: seq⟨String x String⟩,votos:seq< Z >) : R {
 requiere: {La segunda componente de algún elemento de formulas es vice}
 requiere: {¬formulasInvalidas(formulas)}
 requiere: {|formulas| = |votos|}
 requiere: {Todos los elementos de votos son mayores o iguales a 0}
 requiere: {Hay al menos un elemento de votos mayores estricto a 0}
 asegura: {res es el porcentaje de votos que obtuvo vice sobre el total de votos afirmativos}
}
Para resolver este ejercicio pueden utilizar la función division presentada en el Ejercicio 1.
________________
-}
-- Ejercicio 3
porcentajeDeVotos :: String -> [(String, String)] -> [Integer] -> Float
porcentajeDeVotos vice formulas votos | totalVotosAfirmativos == 0 = 0.0  -- Si no hay votos afirmativos, el porcentaje es 0.
                                      | otherwise = division votosVice totalVotosAfirmativos * 100  -- Calcula el porcentaje.
                                      where
                                       totalVotosAfirmativos = sumadevotos votos  -- Usamos sumadevotos para sumar los votos afirmativos.
                                       votosVice = obtenerVotosDeVice vice formulas votos  -- Obtiene los votos del vicepresidente.

-- Función que obtiene los votos correspondientes al vicepresidente dado.
obtenerVotosDeVice :: String -> [(String, String)] -> [Integer] -> Integer
obtenerVotosDeVice _ [] [] = 0
obtenerVotosDeVice vice ((_, v):fs) (voto:vs) | vice == v  = voto  -- Si el vicepresidente coincide, devuelve los votos.
                                              | otherwise  = obtenerVotosDeVice vice fs vs  -- Si no, sigue buscando.


{-4) Menos Votado [3 puntos]
problema menosVotado (formulas: seq⟨String x String⟩, votos:seq< Z >) : String {
 requiere: {¬formulasInvalidas(formulas)}
 requiere: {|formulas| = |votos|}
 requiere: {Todos los elementos de votos son mayores o iguales a 0}
 requiere: {Hay al menos un elemento de votos mayores estricto a 0}
 requiere: {|formulas| > 0}
 asegura: {res es el candidato a presidente de formulas menos votado de acuerdo a los votos contabilizados en votos}
}-}

-- Ejercicio 4: Menos Votado
menosVotado :: [(String, String)] -> [Int] -> String
menosVotado [(p, _)] [_] = p  -- Caso base: si solo queda una fórmula, ese presidente es el menos votado.
menosVotado ((p, _):fs) (v:vs) = menosVotadoAux p v fs vs  -- Comienza la búsqueda con el primer presidente y sus votos.

-- Función auxiliar que lleva un acumulador con el presidente menos votado hasta el momento.
menosVotadoAux :: String -> Int -> [(String, String)] -> [Int] -> String
menosVotadoAux menosPres menosVotos [] [] = menosPres  -- Caso base: no hay más fórmulas ni votos, devolvemos el acumulado.
menosVotadoAux menosPres menosVotos ((p, _):fs) (v:vs) | v < menosVotos = menosVotadoAux p v fs vs  -- Si el actual presidente tiene menos votos, actualizamos el acumulado.
                                                       | otherwise = menosVotadoAux menosPres menosVotos fs vs  -- Si no, mantenemos el actual menos votado.
