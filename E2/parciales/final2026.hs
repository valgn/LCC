import Seq 
import ListSeq
import Data.Maybe (fromJust)


-- Especificacion algebraica para PriorityQueues. ESTA TODO MAL. NO SE PUEDE USAR CASE OF
{-
peek (empty) = Nothing
peek (enqueue val q) = case peek q of 
                       Nothing -> Just val
                       Just y  -> if y >= val then (Just y) else (Just val)

dequeue empty = empty
dequeue (enqueue val empty) = empty
dequeue (enqueue val q) = case peek q of 
                          Just y -> if y < val then q else enqueue val (dequeue q)

toList empty = []
toList (enqueue val empty) = [val]
toList (enqueue val q) = case peek q of
                         Just x -> x : toList (dequeue (enqueue val q))

member val empty = False
member val (enqueue x q) = if val == x then True 
                           else member val q
-}

data MaxHeaps a = E | N (MaxHeaps a) a (MaxHeaps a) deriving Show
-- Crear MaxHeaps para probar las funcioes
t :: MaxHeaps Int
t = N (N (N E 5 E) 7 (N E 2 E)) 10 (N E 5 (N E 2 E))
peek :: MaxHeaps a -> Maybe a 
peek E = Nothing
peek (N izq val der) = Just val 

merged :: (Ord a) => MaxHeaps a -> MaxHeaps a -> MaxHeaps a 
merged t E = t 
merged E t = t 
merged t1@(N i1 v1 d1)t2@(N i2 v2 d2) = if v1 >= v2 then (N (merged i1 d1) v1 t2)
                                       else (N t1 v2 (merged i2 d2))

dequeue E = E 
dequeue (N izq val der) = merged izq der

toList :: (Ord a) => MaxHeaps a -> [a]
toList E = []
toList t@(N izq val der) = fromJust(peek t) : toList (dequeue t)

member :: (Eq a, Ord a) => MaxHeaps a -> a -> Bool 
member E _ = False 
member (N izq val der) wanted | wanted == val = True 
                              | wanted > val  = False
                              | otherwise = member izq wanted || member der wanted 
-- W(n) = 2T(n/2) + c1 donde c1 es el trabajo de las comparaciones, por lo tanto W(n) in O(n)
-- S(n) = T(n/2) + c1 donde c1 es la profundidad de las comparaciones, por lo tanto S(n) in O(lgn)

maxPrefixIndex :: Seq s => s Int -> s Int 
maxPrefixIndex seq  | n <= 0 = emptyS 
                    | otherwise = resultado
                where 
                    n = lengthS seq
                    tuplas = tabulateS (\i -> (nthS seq i, i)) n 
                    maxT (a,i1)(b,i2) = if a >= b then (a,i1) else (b,i2)
                    (maximos , total ) = scanS maxT (minBound, 0) tuplas 
                    maxtot = appendS maximos (singletonS total) 
                    resultado = mapS (\i -> snd i) (dropS maxtot 1)


data Tree a = Empty | Nodo Int a (Tree a) (Tree a) deriving Show

tr :: Tree Int 
tr = Nodo 6 4 (Nodo 3 3 (Nodo 1 1 Empty Empty)(Nodo 1 5 Empty Empty)) (Nodo 2 8 (Nodo 1 7 Empty Empty) Empty)

size Empty = 0 
size (Nodo s _ _ _) = s 

dropWhiled :: (a -> Bool) -> Tree a -> Tree a 
dropWhiled _ Empty = Empty 
dropWhiled pred t@(Nodo s val izq der) 
                                       | size l > 0 = Nodo (size l + size der + 1) val l der 
                                       | pred val = d
                                       | otherwise = Nodo (size l + size der + 1) val l der 
                                where 
                                    l = dropWhiled pred izq
                                    d = dropWhiled pred der