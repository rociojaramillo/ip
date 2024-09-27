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

----------------4-------------------
aplicarOferta :: [(String, Int)] -> [(String, Float)] -> [(String, Float)]
aplicarOferta _ [] = []
aplicarOferta stock ((prod, precio):ps) = (prod, aplicarDescuento prod precio stock) : aplicarOferta stock ps

aplicarDescuento :: String -> Float -> [(String, Int)] -> Float
aplicarDescuento _ precio [] = precio
aplicarDescuento prod precio ((p, cant):xs) | prod == p && cant > 10 = (precio * 0.80)
                                            | prod == p && cant <= 10 = precio
                                            | otherwise = aplicarDescuento prod precio xs

