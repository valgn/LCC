import Seq 
import Par 
import Data.Maybe
data Tree a = N Int (Tree a) a (Tree a) | E deriving Show
{-
tad PriorityQueue (A: OrderedSet) where 
    import Maybe, List, Bool
    empty : PriorityQueue A - pq vacia
    enqueue : A -> PriorityQueue A -> PriorityQueue A  - agrega un elemento a pq (siempre que no se encuentre en la pq)
    peek : PriorityQueue A -> Maybe A - devuelve el mayor elemento de la pq
    dequeue : PriorityQueue A -> PriorityQueue A - elimina el mayor elemento de una pq
    member : A -> PriorityQueue A -> Bool - determina si un elemento esta en la pq
    toList : PriorityQueue A -> List A - devuelve los elementos de una pq ordenados de mayor a menor

    enqueue x (enqueue y q) = if x = y then enqueue x q 
                              else enqueue y (enqueue x q)
    
    peek empty = Nothing
    peek (enqueue x empty) = Just x
    peek (enqueue x (enqueue y pq)) = if x > y then peek (enqueue x pq)
                                      else peek (enqueue y pq)
    
    dequeue empty = empty 
    dequeue (enqueue x empty) = empty 
    dequeue (enqueue x (enqueue y pq)) = if x > fromJust (peek enqueue(y pq)) then (enqueue y pq)
                                         else enqueue x (dequeue (enqueue y pq))
    member val empty = False 
    member val (enqueue x pq) = if val = x then True else member val pq

    toList empty = nil
    toList (enqueue x pq) = cons (fromJust peek (enqueue x pq)) (toList (dequeue (enqueue x pq)))
-}

data MaxHeap a = Em | Nd (MaxHeap a) a (MaxHeap a)

peek :: MaxHeap a -> Maybe a
peek Em = Nothing 
peek (Nd izq val der) = Just val

dequeue :: (Ord a) => MaxHeap a -> MaxHeap a
dequeue Em = Em 
dequeue (Nd izq val der) = mergeT izq der 

mergeT :: (Ord a) => MaxHeap a -> MaxHeap a -> MaxHeap a 
mergeT t Em = t 
mergeT Em t = t 
mergeT t1@(Nd i1 v1 d1)t2@(Nd i2 v2 d2) | v1 >= v2  = Nd (mergeT i1 d1) v1 t2
                                       | otherwise = Nd t1 v2 (mergeT i2 d2) 

toList :: (Ord a) => MaxHeap a -> [a]
toList Em = []
toList heap =  fromJust (peek heap) : toList (dequeue heap)

member :: (Eq a, Ord a) => a -> MaxHeap a -> Bool
member val Em = False 
member val (Nd izq a der) | val == a = True 
                          | val > a  = False 
                          | otherwise = l || r 
                        where (l,r) = member val izq ||| member val der
-- La recurrencia del trabajo es W(n) = c1 + 2W(n/2). Donde c1 es el costo de las comparaciones en los nodos.
-- La recurrencia de la profundad es S(n) = c1 + S(h) en donde h es la altura del heap



size E = 0 
size (N s _ _ _) = s 

t :: Tree Int 
t = N 6 (N 3 (N 1 E 1 E)3(N 1 E 5 E)) 4 (N 2 (N 1 E 7 E) 8 E) -- 1 3 5 4 7 8

dropWhileT :: (a->Bool) -> Tree a -> Tree a 
dropWhileT _ E = E 
dropWhileT pred t@(N s izq val der) 
                                  | sL > 0   = N (sL + size der + 1) l val der  
                                  | pred val = dropWhileT pred der 
                                  | otherwise = N (sL + size der + 1) l val der 
                                where 
                                    l  = dropWhileT pred izq
                                    sL = size l 

dropWhileEndT :: (a -> Bool) -> Tree a -> Tree a
dropWhileEndT pred E = E 
dropWhileEndT pred (N s izq val der) | sR > 0 = N (sR + size izq+ 1) izq val r 
                                     | pred val = dropWhileEndT pred izq 
                                     | otherwise = N (sR + size izq + 1) izq val r 
                                where 
                                    r = dropWhileEndT pred der 
                                    sR = size r 

takeWhileT :: (a -> Bool) -> Tree a -> Tree a
takeWhileT pred E = E 
takeWhileT pred (N s izq val der) | sL < size izq = l 
                                  | pred val = N (sL + sR + 1) l val d 
                                  | otherwise = l
                                where 
                                    l = takeWhileT pred izq 
                                    sL = size l 
                                    d = takeWhileT pred der
                                    sR = size d


subSeqT :: Int -> Int -> Tree a -> Tree a 
subSeqT i j E = E 
subSeqT i j (N s izq val der) 
                              | i >= s = E 
                              | j < 0  = E 
                              | j < sL  = l
                              | i > sL  = r
                              | otherwise  = N (size l + size r + 1) l val r
                            where 
                                l = subSeqT i j izq 
                                r = subSeqT (i - (sL + 1))(j - (sL + 1)) der 
                                sL = size izq
                                sR = size der 