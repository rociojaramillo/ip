module Stock where

----------------1--------------------
productos :: [String] ->[(String, Int)]
productos [] = []
productos (x:xs) = (x, cantidad x (x:xs)) : productos (quitar x (x:xs)) 

cantidad :: String -> [String] -> Int
cantidad _ [] = 0
cantidad n (x:xs) | n == x = 1 + cantidad n xs
                  | otherwise = cantidad n xs

quitar :: (Eq t) => t -> [t] -> [t]
quitar _ [] = []
quitar elem (x:xs) | elem == x = quitar elem xs
                   | otherwise = x: quitar elem (xs) 
----------------2------------------
stockDeProducto :: [(String, Int)] ->String-> Int
stockDeProducto [] _ = 0
stockDeProducto ((a,b):as) p | p == a = b
                             | otherwise = stockDeProducto as p 
----------------3------------------
dineroEnStock :: [(String, Integer)] ->[(String, Float)] ->Float
dineroEnStock [] _ = 0.0
dineroEnStock ((prod, cant):xs) ((prods, precio): ps) | prod == prods = (fromInteger (cant) * precio ) + dineroEnStock xs ps 
                                                      | otherwise = dineroEnStock xs ((prods, precio): ps)

----------TESTS =
{-     [("producto1", 5), ("producto2", 5)] [("producto1", 10.0), ("producto2", 5.0)]) 75.0
       [("producto3", 2)] [("producto1", 5.0), ("producto2", 10.0)]) 0.0
       [("producto1", 5)] [("producto1", 10.0)]) 50.0
-}
----------------4-------------------
aplicarOferta :: [(String, Int)] -> [(String, Float)] -> [(String, Float)]
aplicarOferta _ [] = []
aplicarOferta stock ((prod, precio):ps) = (prod, aplicarDescuento prod precio stock) : aplicarOferta stock ps

aplicarDescuento :: String -> Float -> [(String, Int)] -> Float
aplicarDescuento _ precio [] = precio
aplicarDescuento prod precio ((p, cant):xs) | prod == p && cant > 10 = (precio * 0.80)
                                            | prod == p && cant <= 10 = precio
                                            | otherwise = aplicarDescuento prod precio xs

---------TESTS=
{-  aplicarOferta [("mesa",0), ("silla",20)] [("mesa", 90.0), ("silla", 70.0)] 
            RES = [("mesa",90.0),("silla",56.0)]
    aplicarOferta [("mesa",8), ("silla",12)] [("mesa", 120.0), ("silla", 60.0)] 
            RES = [("mesa",120.0),("silla",48.0)]
    [("mesa",15), ("silla",5),("cama",12)] [("mesa", 100.0), ("silla", 50.0),("cama",80.0)]
            RES = [("mesa",80.0),("silla",50.0),("cama",64.0)]
-}
