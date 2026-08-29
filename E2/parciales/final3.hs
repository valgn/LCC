import Seq 
import Arr (tabulate)

data BTree a = E | L a | N Int (BTree a) (BTree a) deriving Show

t :: BTree Char
t = (N 6 (N 3 (N 2 (L 'f')(L 'o')) (L 'o')) (N 3 (N 2 (L 'b')(L 'a')) (L 'r')))

suf :: BTree Char 
suf = (N 3 (N 2 (L 'b')(L 'a')) (L 'r'))

size E = 0
size (L _) = 1 
size (N s _ _) = s 

joinT E t = t 
joinT t E = t 
joinT t1 t2 = (N (size t1 + size t2) t1 t2)

splt :: Int -> BTree a -> (BTree a, BTree a)
splt _ E = (E, E)
splt n t | n <= 0 = (E, t)
splt n t | n >= size t = (t, E)
splt n (L a) = (L a, E)
splt n (N s izq der) | n <= sl   = let (l1,l2) = splt n izq in (l1, joinT l2 der)
                     | otherwise = let (r1,r2) = splt (n - sl) der in (joinT izq r1, r2)
                    where sl = size izq

toList :: BTree a -> [a]
toList arbol = toListAux arbol [] 
            where 
                toListAux E acc = acc 
                toListAux (L a) acc = a : acc 
                toListAux (N s izq der) acc = toListAux izq (toListAux der acc)

stripSufix :: Eq a => BTree a -> BTree a -> Maybe (BTree a)
stripSufix suf seq | m > n = Nothing 
                   | otherwise = let 
                                    (pref, sufij) = splt (n-m) seq 
                                in 
                                    if toList sufij == toList suf then Just(pref)
                                    else Nothing 
                where
                    m = size suf
                    n = size seq  

-- maxBalance :: Seq s => s Int -> Int 
-- maxBalance seq | n <= 0 = 0
--                | otherwise = reduceS max 0 xjxi
--             where 
--                 n = lengthS seq 
--                 (xj, _) = scanS (+) 0 seq 
--                 (xi, _) = scanS min maxBound xj
--                 xjxi = tabulateS (\i -> nthS xj i - nthS xi i) n `asTypeOf` seq

maxBalance :: Seq s => s Int -> Int
maxBalance seq | n <= 0 = 0
               | otherwise = m
            where 
                n = lengthS seq 
                tuplas = mapS (\i -> let val = (max 0 i) in (val, val, val, i)) seq
                fusionar (mL, pL, sL, tL)(mR, pR, sR, tR) = 
                    (max mL (max mR (sL + pR)),
                    max pL (tL + pR),
                    max sR (tR + sL),
                    tL + tR 
                    )
                neutro = (0,0,0,0)
                (m, _, _,_) = reduceS fusionar neutro tuplas

