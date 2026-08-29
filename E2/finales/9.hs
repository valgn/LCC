import Seq 
import Par
import ListSeq
{-
    find val empty = False
    find val (insert x set) = if val = x then True else find val

    minimum empty = Nothing 
    minimum (insert x empty) = Just x
    minimum (insert x (insert y md))    = if x < y then minimum (insert x md)
                                          else minimum (insert y md)

    delete x empty = empty 
    delete x (insert y md) = if x = y then md 
                             else insert y (delete x md)

    ceiling x empty = Nothing
    ceiling x (insert y md) = if x <= fromJust (minimum (insert y md)) then minimum (insert y md)
                              else ceiling x (delete fromJust(minimum (insert y md)) md)
-}

data MultiDic k v = E | N (MultiDic k v)(k, Tree v) (MultiDic k v)
data Tree a = Empty | Leaf a | Node Int (Tree a) (Tree a) deriving Show

member :: (Eq a) => a -> Tree a -> Bool
member _ Empty = False 
member val (Leaf a) = val == a 
member val (Node s izq der) = let (l,r) = (member val izq) ||| (member val der)
                           in l || r



isValue :: (Eq v, Ord k) => k -> v -> MultiDic k v -> Bool 
isValue _ _ E = False 
isValue k v (N izq (q,vs) der) | k < q = isValue k v izq 
                               | k > q = isValue k v der 
                               | otherwise = member v vs

sizeT :: Tree k -> Int
sizeT Empty = 0 
sizeT (Leaf _) = 1 
sizeT (Node s _ _) = s

joinT t Empty = t 
joinT Empty t = t 
joinT t1 t2 = Node (sizeT t1 + sizeT t2) t1 t2

inorder :: Int -> k -> Tree v -> Tree (k, Int, v)
inorder idx k Empty = Empty 
inorder idx k (Leaf v) = Leaf (k, idx, v)
inorder idx k (Node s izq der) = Node s l r
                        where 
                            (l,r) = inorder idx k izq ||| inorder (sl + idx) k der
                            sl = sizeT izq

-- Hacer un MultiDic t que sea ((1,(a,f,g)), (2, (m,a)))
t :: MultiDic Int Char
t = N (N E (1, joinT (Leaf 'a') (joinT (Leaf 'f') (Leaf 'g'))) E) (2, joinT (Leaf 'm') (Leaf 'a')) E


toMap :: Ord k => MultiDic k v -> Tree (k , Int, v)
toMap E = Empty 
toMap (N izq (k,vs) der) = joinT (joinT l m) r
                    where
                        m = inorder 0 k vs 
                        (l, r) = toMap izq ||| toMap der

spaml :: forall s.Seq s => s Int -> Int 
spaml seq | n <= 2 = n 
          | otherwise = 1 + (reduceS max 0 s_res)
        where 
            n = lengthS seq 
            s_dif :: s Int
            s_dif  = tabulateS (\i-> nthS seq (i+1) - nthS seq i) (n-1)
            s_info = mapS f s_dif 
            (s_red, r) = scanS g (nthS s_info 0) (dropS s_info 1)
            s_res = mapS h (appendS s_red (singletonS r))
            f x = (1, x, 1)
            g (s1, v1, t1) (s2, v2, t2) = let snuevo = if s2 == t2 && v1 == v2 then s1 + s2 else s2 in (snuevo, v2, t1+t2)
            h (s,_ , _) = s
            