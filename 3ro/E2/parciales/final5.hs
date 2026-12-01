import Seq 
import ListSeq 
data Tree a = E | N Int (Tree a)(Tree a) | L a deriving Show
-- Crear un arbol de 5 elementos 
arbol :: Tree Char
arbol = (N 4 (N 2 (L 'a')(L 'b'))  (N 2 (L 'c')(L 'd')))

a2 = N 3 (L 'y')(N 2 (L 'w')(L 'z'))

size E = 0
size (L a) = 1
size (N s _ _) = s

join E t = t 
join t E = t 
join t1 t2 = (N (size t1 + size t2) t1 t2)

divide :: Tree a -> Int -> (Tree a, Tree a)
divide E _ = (E,E)
divide (L a) n | n <= 0 = (E, L a)
               | otherwise = (L a, E)
divide t@(N s izq der) n | n <= 0 = (E, t)
                         | n > size t = (t, E)
                         | otherwise = if n <= sl then let (l1,l2) = divide izq n in (l1, join l2 der)
                                       else let (r1,r2) = divide der (n - sl) in (join izq r1, r2)  
                    where 
                        sl = size izq 

interleave :: Tree a -> Tree a -> Tree a
interleave E t = t 
interleave t E = t 
interleave (L a)(L b) = N 2 (L a)(L b)
interleave t1 t2 = let 
                    k = max 1 (size t1 `div` 2)
                    (i1, d1) = divide t1 k 
                    (i2, d2) = divide t2 k
                    in 
                    join (interleave i1 i2) (interleave d1 d2)

highestIndex :: Seq s => s Float -> s Int 
highestIndex seq | n == 0 = emptyS 
                 | lengthS filtrado == 0 = emptyS
                 | otherwise = mapS (\(_,_,i) -> i) filtrado
                where 
                    n = lengthS seq 
                    (acum, total) = scanS (+) 0 seq 
                    tuplas = tabulateS (\i -> (nthS seq i, nthS acum i, i)) n 
                    predicado (val, acum, i) | i == 0 = val > 0 
                                             | otherwise = acum / fromIntegral i < val
                    filtrado = filterS predicado tuplas

data GTree a = Node a [GTree a]

-- gtree para probar elemT
gtree :: GTree Int
gtree = Node 3 [Node 4 [], Node 5 []]

g2 = (Node 4 [Node 3 [], Node 5 []])

elemT :: Eq a => GTree a -> a -> Bool
elemT (Node a list) val = a == val || or(map (\i -> elemT i val) list )

descendent :: Eq a => a -> a -> GTree a -> Bool 
descendent x y (Node a []) = False
descendent x y (Node a lista@(t:ts)) | x == a    = or(map (\i -> elemT i y) lista)
                                     | otherwise = descendent x y t || or (map (descendent x y) ts)