import Seq 
import ListSeq
import GHC.Base (VecElem(Int16ElemRep))

{-
insert k v empty = insert k v empty
insert k v (insert q w s) = if k = q then (insert k v s)
                            else insert q w (insert k v s)

erase k empty = empty 
erase k (insert q w d) = if k = q then d else insert q w (erase k d)

isKey k empty = False
isKey k (insert q w d) = if k = q then True else isKey k d

lookup k empty = Nothing 
lookup k (insert q w d) = if k == q then (Just w) lookup k d 

Hay que probar la propiedad P(t) = lookup k (insert k v t) = (Just v) Para cualquier k v.
Sea t :: BST k v tal que t = E. Veamos si P(E) vale.
lookUp k (insert k v E) 
= lookUp k (N E (k,v) E) {insert 1}
= Just v {k == k. 1 guarda lookup.2}

Paso Inductivo:
Sea t :: BST k v tal que t = N l (q,w) r.
Supongamos que P(l) P(r) valen, es decir:
lookUp k (insert k v l) = Just v
lookUp k (insert k v r) = Just v

lookUp k (insert k v t) 
= lookUp k (insert k v (N l (q,w) r)) {def t}
1 ) k == q. -> lookUp k (N l (k,v) r) 
               = Just v  {k == k. lookUp.2 1 guarda}
2) k < q -> lookUp k (N (insert k v l) (q,w) r) {def insert.2 2 guarda}
            = lookUp k (insert k v l) {def lookUp.2 2 guarda}
            = Just v {HI}
3) ANALOGO

Por induccio estructural sobre t :: BST k v.
Probamos que P(t) vale para cualquier k v.
-}

data Tree a =  E | N Int (Tree a) a (Tree a) deriving Show
-- Crear arbol a partir de lista 
listaToTree :: [a] -> Tree a
listaToTree [] = E
listaToTree [x] = N 1 E x E
listaToTree xs = N (length xs) (listaToTree ys) x (listaToTree zs)
    where
        (ys, x:zs) = splitAt (length xs `div` 2) xs

sizeT E = 0
sizeT (N s _ _ _) = s

filterPrefix :: (a -> Bool) -> Tree a -> Tree a 
filterPrefix _ E = E 
filterPrefix pred (N s izq val der) 
                                    | sL < sizeT izq = l 
                                    | pred val  = N (sL + sR + 1) l val r
                                    | otherwise =  l
                                where
                                    l  = filterPrefix pred izq
                                    sL = sizeT l 
                                    r  = filterPrefix pred der
                                    sR = sizeT r

longestStreak :: forall s.Seq s => Float -> s Float -> Int 
longestStreak val s = m
                    where 
                        n = lengthS s 
                        mapeo = mapS (\temp -> let x = if temp > val then 1 else 0 in (x,x,x,1)) s 
                        (m,_,_,_) = reduceS fusionar (0,0,0,0) mapeo 
                        fusionar (m1,p1,s1,t1)(m2,p2,s2,t2) = (mnuevo, pnuevo, snuevo, tnuevo)
                                    where
                                        tnuevo = t1 + t2 
                                        pnuevo = if p1 == t1 then p1 + p2 else p1 
                                        snuevo = if s2 == t2 then s2 + s1 else s2 
                                        mnuevo = max m1 (max m2 (s1 + p2))

