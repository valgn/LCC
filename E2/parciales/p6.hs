import Seq
import Par 
import ListSeq
data Tree a = E | N Int (Tree a) a (Tree a) deriving Show

a = N 6 (N 3 (N 1 E 6 E) 6 (N 1 E 8 E)) 1 (N 2 (N 1 E 4 E) 5 E) 

sizeT E = 0
sizeT (N s _ _ _) = s 

joinT :: Tree a -> Tree a -> Tree a 
joinT E t = t 
joinT t E = t 
joinT (N s izq val der) t2 = N (s + sizeT t2) izq val (joinT der t2)


filterPrefix :: (a -> Bool) -> Tree a -> Tree a 
filterPrefix _ E = E 
filterPrefix pred (N s izq val der) 
                                    | sizeT l < sizeT izq = l
                                    | pred val = N (1 + sizeT l + sizeT r) l val r
                                    | otherwise = l
                                where 
                                    l = filterPrefix pred izq
                                    r = filterPrefix pred der

longestStreak :: Seq s => Float -> s Float -> Int
longestStreak val s | n <= 0 = 0
                    | otherwise = m
                where 
                    n = lengthS s 
                    tuplas = mapS (\grados -> let x = if grados > val then 1 else 0 in (x,x,x,1)) s 
                    fusionar (mL, pL, sL, tL)(mR, pR, sR, tR) = (mnuevo, pnuevo, snuevo, tnuevo)
                                                        where 
                                                            tnuevo = tL + tR 
                                                            pnuevo = if pL == tL then tL + pR else pL 
                                                            snuevo = if sR == tR then tR + sL else sR 
                                                            mnuevo = max mL (max mR (sL + pR))
                    (m, _ , _, _) = reduceS fusionar (0,0,0,0) tuplas 