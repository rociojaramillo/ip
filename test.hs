import Test.HUnit
import Data.List
import Simulacro1

run1 = runTestTT testsEjvuelosValidos

testsEjvuelosValidos = test [
    "vuelos válido con un elemento" ~: vuelosValidos [("BsAs", "Rosario", 5.0)] ~?= True,
    "vuelos validos con varios elementos" ~: vuelosValidos [("BsAs", "Rosario", 5.0),("BsAs", "Cordoba", 4.0),("Junin", "La Plata", 3.6)] ~?= True,
    "tiempo invalido" ~: vuelosValidos [("BsAs", "Rosario", 0.0),("BsAs", "Cordoba", 5.0)] ~?= False,
    "vuelos repetidos" ~: vuelosValidos [("BsAs", "Rosario", 3.0),("BsAs", "Cordoba", 5.0),("BsAs","Rosario",3.2)] ~?= False
    ]

run2 = runTestTT testsEjciudadesConectadas

testsEjciudadesConectadas = test [
    "ciudad conectada con un elemento" ~: ciudadesConectadas  [("BsAs", "Rosario", 5.0)] "Rosario" ~?= ["BsAs"],
    "ciudad conectada con varios elementos" ~: expectPermutacion (ciudadesConectadas [("BsAs", "Rosario", 5.0),("Rosario", "Cordoba", 3.5),("La Plata", "Rosario", 3.0)] "Rosario") ["BsAs","Cordoba","La Plata"],
    "ciudades repetidas" ~: expectPermutacion (ciudadesConectadas [("BsAs", "Rosario", 5.0),("Rosario", "Cordoba", 3.5),("Rosario", "BsAs", 5.0)] "Rosario") ["BsAs", "Cordoba"],
    "no esta conectada" ~: ciudadesConectadas [("BsAs", "Rosario", 5.0),("Rosario", "Cordoba", 3.5),("La Plata", "Rosario", 3.0)] "Mendoza" ~?= []
    ]

run3 = runTestTT testsEjmodernizarFlota

testsEjmodernizarFlota = test [
    "flota modernizada con un elemento" ~: modernizarFlota [("BsAs", "Rosario", 10.0)] ~?= [("BsAs", "Rosario", 9.0)],
    "flota modernizada con varios elementos" ~: modernizarFlota [("BsAs", "Rosario", 10.0),("Cordoba", "BsAs", 5.0),("Mendoza", "Cordoba", 4.5)] ~?= [("BsAs", "Rosario", 9.0),("Cordoba", "BsAs", 4.5),("Mendoza", "Cordoba", 4.05)],
    "no hay viajes" ~: modernizarFlota [] ~?= []
    ]

run4 = runTestTT testsEjciudadMasConectada

testsEjciudadMasConectada = test [
    "ciudad Mas conectada que aparece dos veces" ~: ciudadMasConectada [("BsAs", "Rosario", 10.0), ("Rosario", "Córdoba", 7.0)] ~?= "Rosario",
    "ciudades con mismas conexiones" ~: expectAny(ciudadMasConectada[("BsAs", "Rosario", 10.0), ("Rosario", "Córdoba", 7.0), ("Jujuy", "BsAs", 6.0)]) ["BsAs", "Rosario"],
    "todas con mismas conexiones" ~: expectAny(ciudadMasConectada[("BsAs", "La Plata", 10.0), ("Rosario", "Córdoba", 7.0)]) ["La Plata","BsAs","Rosario","Cordoba"],
    "ciudades con vuelos repetidos" ~: ciudadMasConectada [("BsAs","Rosario",3.0),("Cordoba","Jujuy",4.0),("LaPlata","Cordoba",4.0),("Rosario","Jujuy",2.0),("Cordoba","SanLuis",7.0),("Rosario","BsAs",5.0)] ~?= "Cordoba"
    ]

run5 = runTestTT testsEjsePuedeLlegar

testsEjsePuedeLlegar = test [
    "Se puede llegar caso verdadero con una escala" ~: sePuedeLlegar [("BsAs", "Rosario", 5.0), ("Rosario", "Córdoba", 5.0), ("Córdoba", "BsAs", 8.0)] "BsAs" "Córdoba" ~?= True,
    "Se puede llegar con vuelo directo" ~: sePuedeLlegar [("BsAs", "Rosario", 5.0), ("Jujuy", "Córdoba", 5.0), ("Córdoba", "BsAs", 8.0)] "Córdoba" "BsAs" ~?= True,
    "No se puede llegar" ~: sePuedeLlegar [("BsAs", "Rosario", 5.0), ("Jujuy", "Córdoba", 5.0), ("Córdoba", "BsAs", 8.0)] "BsAs" "Córdoba" ~?= False,
    "No hay vuelos" ~: sePuedeLlegar [] "BsAs" "Cordoba" ~?= False
    ]

run6 = runTestTT testsEjduracionDelCaminoMasRapido 

testsEjduracionDelCaminoMasRapido = test [
    "Vuelo con escala" ~: duracionDelCaminoMasRapido [("BsAs", "Rosario", 5.0), ("Rosario", "Córdoba", 5.0),("Córdoba", "BsAs", 8.0)] "BsAs" "Córdoba" ~?= 10.0,
    "No hay escalas" ~: duracionDelCaminoMasRapido [("BsAs", "Rosario", 5.0), ("Jujuy", "Córdoba", 5.0),("Mendoza", "BsAs", 8.0)] "Jujuy" "Córdoba"~?= 5.0,
    "El menor es directo" ~: duracionDelCaminoMasRapido [("BsAs", "Rosario", 5.0), ("Rosario", "Córdoba", 5.0),("BsAs", "Córdoba", 4.0)] "BsAs" "Córdoba" ~?= 4.0,
    "El menor es con escala" ~: duracionDelCaminoMasRapido [("BsAs", "Rosario", 2.0), ("Rosario", "Córdoba", 3.0),("BsAs", "Córdoba", 10.0)] "BsAs" "Córdoba" ~?= 5.0
    ]

run7 = runTestTT testsEjpuedoVolverAOrigen 

testsEjpuedoVolverAOrigen = test [
    "Verdadero" ~: puedoVolverAOrigen  [("bsas","rosario",5.0),("rosario","cordoba",5.0), ("cordoba","bsas",8.0)] "bsas" ~?= True,
    "Falso" ~: puedoVolverAOrigen  [("bsas","rosario",5.0),("rosario","cordoba",5.0), ("neuquen","bsas",8.0)] "bsas" ~?= False,
    "Con mas de una escala" ~: puedoVolverAOrigen  [("bsas","rosario",5.0),("rosario","cordoba",5.0), ("cordoba","jujuy",8.0), ("jujuy","bariloche",8.0), ("jujuy","bsas",8.9)] "bsas" ~?= True,
    "Sin escala"~: puedoVolverAOrigen  [("bsas","rosario",5.0),("rosario","bsas",5.0)] "bsas" ~?= True,
    "Sin escala, falso"~: puedoVolverAOrigen  [("bsas","rosario",5.0),("rosario","mendoza",5.0)] "bsas" ~?= False
    ]


-- Funciones extras

-- margetFloat(): Float
-- asegura: res es igual a 0.00001
margenFloat = 0.00001

-- expectAny (actual: a, expected: [a]): Test
-- asegura: res es un Test Verdadero si y sólo si actual pertenece a la lista expected
expectAny :: (Foldable t, Eq a, Show a, Show (t a)) => a -> t a -> Test
expectAny actual expected = elem actual expected ~? ("expected any of: " ++ show expected ++ "\n but got: " ++ show actual)


-- expectlistProximity (actual: [Float], expected: [Float]): Test
-- asegura: res es un Test Verdadero si y sólo si:
--                  |actual| = |expected|
--                  para todo i entero tal que 0<=i<|actual|, |actual[i] - expected[i]| < margenFloat()
expectlistProximity:: [Float] -> [Float] -> Test
expectlistProximity actual expected = esParecidoLista actual expected ~? ("expected list: " ++ show expected ++ "\nbut got: " ++ show actual)

esParecidoLista :: [Float] -> [Float] -> Bool
esParecidoLista actual expected = (length actual) == (length expected) && (esParecidoUnaAUno actual expected)

esParecidoUnaAUno :: [Float] -> [Float] -> Bool
esParecidoUnaAUno [] [] = True
esParecidoUnaAUno (x:xs) (y:ys) = (aproximado x y) && (esParecidoUnaAUno xs ys)

aproximado :: Float -> Float -> Bool
aproximado x y = abs (x - y) < margenFloat


-- expectAnyTuplaAprox (actual: CharxFloat, expected: [CharxFloat]): Test
-- asegura: res un Test Verdadero si y sólo si:
--                  para algun i entero tal que 0<=i<|expected|,
--                         (fst expected[i]) == (fst actual) && |(snd expected[i]) - (snd actual)| < margenFloat()

expectAnyTuplaAprox :: (Char, Float) -> [(Char, Float)] -> Test
expectAnyTuplaAprox actual expected = elemAproxTupla actual expected ~? ("expected any of: " ++ show expected ++ "\nbut got: " ++ show actual)

elemAproxTupla :: (Char, Float) -> [(Char, Float)] -> Bool
elemAproxTupla _ [] = False
elemAproxTupla (ac,af) ((bc,bf):bs) = sonAprox || (elemAproxTupla (ac,af) bs)
    where sonAprox = (ac == bc) && (aproximado af bf)



-- expectPermutacion (actual: [T], expected[T]) : Test
-- asegura: res es un Test Verdadero si y sólo si:
--            para todo elemento e de tipo T, #Apariciones(actual, e) = #Apariciones(expected, e)

expectPermutacion :: (Ord a, Show a) => [a] -> [a] -> Test
expectPermutacion actual expected = esPermutacion actual expected ~? ("expected list: " ++ show expected ++ "\nbut got: " ++ show actual)

esPermutacion :: Ord a => [a] -> [a] -> Bool
esPermutacion a b = (length a == length b) && (sort a == sort b) 
