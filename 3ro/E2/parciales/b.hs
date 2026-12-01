import Seq 
import ListSeq
-- tad Multidic (K: OrderedSet: V Set )where 
    -- import Bool, Conjunto
{-
erase k v empty = empty
erase q b (insert k v md) = if q == k then insert q (elimSet b v) md
                            else insert k v (erase q b md)

lookUp q empty = False
lookUp q (insert k v md) = if lookup q == k then True else lookUp q md

isValue q b empty = False
isValue q b (insert k v md) = if q == k then isElem b v else isValue q b md

toMap empty = emptySet
toMap (insert k vs md) = insertSet (k, toList vs) toMap md

-}

data MultiDic k v = E | N (MultiDic k v) (k, Tree v) (MultiDic k v) deriving Show
data Tree a =  Empty | Leaf a | Node Int (Tree a)(Tree a) deriving Show

-- Crear MultiDic para probar las funciones
m :: MultiDic Int Int
m = N (N E (1, Leaf 10) E) (2, Node 2 (Leaf 20) (Leaf 30)) (N E (3, (Node 3 (Node 2 (Leaf 4)(Leaf 3)) (Leaf 5))) E)

search :: (Eq v) => v -> Tree v -> Bool
search _ Empty = False
search v (Leaf a) = v == a 
search v (Node _ izq der) = search v izq || search v der

isValue :: (Ord k, Eq v) => k -> v -> MultiDic k v -> Bool
isValue _ _ E = False
isValue q b (N izq (k,vs) der) | q == k = search b vs 
                               | q < k  = isValue q b izq 
                               | otherwise = isValue q b der
size :: Tree a -> Int
size Empty = 0
size (Leaf _) = 1 
size (Node s _ _) = s

joinT :: Tree v -> Tree v -> Tree v
joinT t Empty = t
joinT Empty t = t 
joinT t1 t2 = Node (size t1 + size t2) t1 t2 

toMap :: (Ord k) => MultiDic k v -> Tree (k,Int, v)
toMap E = Empty 
toMap (N izq (k,vs) der) = joinT l (joinT m d)
                        where 
                            m = transform k 0 vs
                            l = toMap izq 
                            d = toMap der

transform :: k -> Int -> Tree v -> Tree (k,Int,v)
transform k _ Empty = Empty 
transform k idx (Leaf v)= (Leaf (k,idx,v))
transform k idx (Node s izq der) = joinT l d 
                                where 
                                    l = transform k idx izq 
                                    d = transform k (idx + size izq) der 

spamL :: Seq s => s Int -> Int
spamL seq | n <= 2 = n 
          | otherwise = spamL_Aux seq
        where 
            n = lengthS seq 
            spamL_Aux ::(Seq s) => s Int -> Int 
            spamL_Aux s = let 
                s_dif = tabulateS (\i -> nthS s (i+1) - nthS s i) (n-1) 
                s_info = mapS f s_dif 
                (s_red, r) = scanS g (nthS s_info 0)(dropS s_info 1)
                s_res = map h (appendS s_red (singletonS r))
                f dif = (1, dif, 1)
                g (s1, d1, t1)(s2,d2,t2) = (snuevo,d2, t1+t2)
                                    where 
                                        snuevo = if s2 == t2 && d1 == d2 then s1 + s2 else s2 

                h (m, _,_) = m
                         in
                            1 + reduceS max 0 s_res

