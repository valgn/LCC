data Treap p k = E | N (Treap p k) p k (Treap p k) deriving Show

key :: Treap p k -> k
key (N _ _ k _) = k

priority :: Treap p k -> p
priority (N _ p _ _) = p


isTreapAux :: (Ord k, Ord p) => Treap p k -> Maybe k -> Maybe k -> Bool
isTreapAux E _ _ = True
isTreapAux t1@(N izq p k der) valmin valmax = (prioridad t1) && 
                                              (bst k valmin valmax) && 
                                              isTreapAux izq valmin (Just k) && isTreapAux der (Just k) valmax
                                        where 
                                            prioridad :: (Ord p) => Treap p k -> Bool
                                            prioridad (N E p _ E)     = True
                                            prioridad (N izq p _ E)   = p >= priority izq
                                            prioridad (N E p _ der)   = p >= priority der
                                            prioridad (N izq p _ der) = p >= priority izq && p >= priority der

                                            bst :: (Ord k) => k -> Maybe k -> Maybe k -> Bool
                                            bst c Nothing Nothing = True
                                            bst c (Just minval) Nothing       = c >= minval
                                            bst c Nothing (Just maxval)       = c < maxval
                                            bst c (Just minval) (Just maxval) = c >= minval && c < maxval

isTreap :: (Ord k, Ord p) => Treap p k -> Bool
isTreap arbol = isTreapAux arbol Nothing Nothing

--- Definimos un Treap para probar la función isTreap
treap1 :: Treap Int Char
treap1 = N (N (N E 2 'a' E) 4 'c' (N E 0 'e' E)) 9 'h' (N E 7 'j' E)  

rotateL (N l1 p1 k1 (N l p k r)) = (N (N l1 p1 k1 l) p k r)
rotateR (N (N l p k r) p1 k1 r1)  = (N l p k (N r p1 k1 r1))

invPriori :: (Ord p) => Treap p k -> Treap p k
invPriori t1@(N E pr kr E)     = t1
invPriori t1@(N izq pr kr E)   = if priority izq > pr then rotateR t1 else t1
invPriori t1@(N E pr kr der)   = if priority der > pr then rotateL t1 else t1
invPriori t1@(N izq pr kr der) | priority der > pr = rotateL t1
                               | priority izq > pr = rotateR t1
                               | otherwise         = t1

insert :: (Ord k, Ord p) => Treap p k -> p -> k -> Treap p k
insert E p k = (N E p k E)
insert (N izq pr kr der) p k = if kr < k then invPriori (N izq pr kr (insert der p k)) 
                               else invPriori (N (insert izq p k) pr kr der)

split :: (Ord k, Ord p, Num p) => k -> Treap p k -> (Treap p k, Treap p k)
split x t1 = let (N izq _ _ der) = (insert t1 ((priority t1) + 1) x) in (izq, der)
