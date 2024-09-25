--1.a
relacionesValidas :: [(String, String)] -> Bool
relacionesValidas [] = True
relacionesValidas [(a,b)] | a /= b = True
relacionesValidas ((a,b):(a1,b1):as) | a == b || (a,b) == (a1,b1)= False 
                                     | a /= b && (a,b) /= (a1,b1) = relacionesValidas ((a,b):as)
                                     | otherwise = relacionesValidas as
--1.b
personas :: [(String, String)] -> [String]
personas [] = []
personas [(x,y)] = [x,y]
personas ((a,b):as) | relacionesValidas ((a,b):as) = a : b : personas (as) 
--1.c
amigosDe :: String -> [(String, String)] -> [String]
amigosDe p ((a,b):as) | relacionesValidas ((a,b):as) = amigosDeSinValidar p ((a,b):as)

amigosDeSinValidar :: String -> [(String,String)] -> [String]
amigosDeSinValidar _ [] = []
amigosDeSinValidar p ((a,b):as) | p == a = b : amigosDeSinValidar p as
                                | p == b = a : amigosDeSinValidar p as 
                                | otherwise = amigosDeSinValidar p as
--1.d
--ersonaConMasAmigos :: [(String, String)] -> String
--personaConMasAmigos ((a,b):as) = relacionesValidas ((a,b):as) 
{-
masAmigos :: [(String, String)] -> String
masAmigos [(a,b)] | contarAmigos a [(a,b)] == 1 = a
masAmigos ((a,b):(a1,b1):as) | contarAmigos a ((a,b):(a1,b1):as) >= contarAmigos a1 ((a,b):(a1,b1):as) = masAmigos ((a,b):as)
                             | contarAmigos a ((a,b):(a1,b1):as) < contarAmigos a1 ((a,b):(a1,b1):as) = masAmigos ((a1,b1):as)
                             | otherwise = contarAmigos 


contarAmigos :: String -> [(String, String)] -> Integer 
contarAmigos p [(a,b)] | p == a || p == b = 1 
contarAmigos p ((a,b):as) | p == a = 1 + contarAmigos p as
                          | p == b = 1 + contarAmigos p as 
                          | otherwise = contarAmigos p as
                          -}
lista ::  [(String, String)] -> [String]
lista [] = []
lista ((x,y):xs) = x : y : lista xs

contarAmigos :: String -> [String] -> Int
contarAmigos _ [] = 0
contarAmigos p (p1:ps) | p == p1 = 1 + contarAmigos p ps
                       | otherwise = 0 + contarAmigos p ps
