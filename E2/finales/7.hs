data Tree a = E | L a | N Int (Tree a) (Tree a) deriving Show

pref :: Tree Char
pref = N 2 (L 'a') (L 'b')

t2 :: Tree Char 
t2 = N 3 (L 'a')(N 2 (L 'b')(L 'c'))

t3 :: Tree Char 
t3 = N 3 (N 2 (L 'a')(L 'b')) (L 'c')

desdeLista :: [a] -> Tree a
desdeLista [] = E
desdeLista [x] = L x
desdeLista xs = N (length xs) (desdeLista ys) (desdeLista zs)
    where
        (ys, zs) = splitAt (length xs `div` 2) xs

size E = 0 
size (L _) = 1 
size (N s _ _) = s

joinT E t = t
joinT t E = t 
joinT t1 t2 = N (size t1 + size t2) t1 t2

minimumT (L a) = a 
minimumT (N _ izq der) = minimumT izq

isPrefixOf :: Eq a => Tree a -> Tree a -> Bool
isPrefixOf E t = True 
isPrefixOf (L a) t = a == minimumT t
isPrefixOf t1@(N s1 i1 d1) t2@(N s2 i2 d2) | s1 > s2 = False 
                                           | size i2 >= s1 = isPrefixOf t1 i2 
                                           | otherwise = isPrefixOf i1 i2 && isPrefixOf d1 d2 

{-
esCamino :: Graph V -> Seq V -> Bool
esCamino grafo seq | n <= 1 = True 
                   | otherwise = reduceS (&&) True tabu
                where 
                    n = lengthS seq 
                    tabu = tabulateS buscar (n-1)
                    buscar i = let v = nthS seq i
                                   u = nthS seq (i+1)
                                in 
                                    elemSet u (lookUp grafo v)
esCiclo :: Graph V -> Seq v -> Bool
esCiclo grafo seq | n <= 1 True
                  | otherwise = reduceS (&&) True tabu
                where 
                    n = lengthS seq
                    tabu = tabulateS buscar (n-1)
                    buscar i | i == 0    = let v = nthS seq 0 
                                            v2 = nthS seq (i+1)
                                            vn = nthS seq (n-1)
                                           in elemSet v (lookUp grafo vn) && elemSet v (lookUp grafo v2)
                             | otherwise = let v = nthS seq i
                                               u = nthS seq (i+1)
                                            in elemSet u (lookUp grafo v)
esHamilton :: Graph V -> Seq v -> Bool
esHamilton grafo seq | n <= 1 = True 
                     | otherwise = (reduceS (&&) True mapeo) && (reduceS sndand (0, True) buscar)
                    where 
                        n = lengthS seq 
                    tabu = tabulateS buscar (n-1)
                    buscar i | i == 0    = let v = nthS seq 0 
                                            v2 = nthS seq (i+1)
                                            vn = nthS seq (n-1)
                                           in (nthS seq i , elemSet v (lookUp grafo vn) && elemSet v (lookUp grafo v2))
                             | otherwise = let v = nthS seq i
                                               u = nthS seq (i+1)
                                            in (nthS seq i, elemSet u (lookUp grafo v))                        
                    coleccion = collectS tabu
                    mapeo = mapS (\(a, sb) -> lengthS sb == 1) coleccion
                    sndand (a,b)(x,y) = b && y
-}                       


