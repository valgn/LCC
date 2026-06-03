import Data.IntMap (member)

data Scapegoat a = E | N a Int (Scapegoat a)(Scapegoat a) deriving (Eq, Show)

-- A)
size :: Scapegoat a -> Int
size E = 0
size (N _ t _ _) = t


isBSTAux :: Ord a => Scapegoat a -> Maybe a -> Maybe a -> Bool
isBSTAux E _ _ = True
isBSTAux (N a _ izq der) minv maxv = (check a minv maxv) && (isBSTAux izq minv (Just a)) && (isBSTAux izq (Just a) maxv)
                                    where check n Nothing Nothing = True
                                          check n (Just mnv) Nothing = n > mnv
                                          check n Nothing (Just mxv) = n <= mxv
                                          check n (Just mnv)(Just mxv) = n > mnv && n <= mxv

isBST :: Ord a => Scapegoat a -> Bool
isBST arbol = isBSTAux arbol Nothing Nothing

isScapegoatAux :: Ord a => Scapegoat a -> Maybe a -> Maybe a -> Bool
isScapegoatAux E _ _ = True
isScapegoatAux t1@(N a _ izq der) minv maxv = (check a minv maxv) && goat t1 &&
                                           (isScapegoatAux izq minv (Just a)) &&
                                           (isScapegoatAux izq (Just a) maxv)
                                    where check n Nothing Nothing = True
                                          check n (Just mnv) Nothing = n > mnv
                                          check n Nothing (Just mxv) = n <= mxv
                                          check n (Just mnv)(Just mxv) = n > mnv && n <= mxv

                                          goat (N _ tam izq der) = (fromIntegral tam)/fromIntegral(size izq) <= 2/3

isScapegoat :: Ord a => Scapegoat a -> Bool
isScapegoat arbol = isScapegoatAux arbol Nothing Nothing

member1 :: Ord a => a -> Scapegoat a -> Bool
member1 _ E = False
member1 k (N a _ izq der) | k < a = member1 k izq
                          | k > a = member1 k der
                          | otherwise = True

tree2list :: Scapegoat a -> [a] -> [a]
tree2list E acc = acc
tree2list (N a s izq der) acc = tree2list izq (a : (tree2list der acc))

rebuildaux :: [a] -> Int -> Scapegoat a
rebuildaux [] _ = E
rebuildaux [a] tam = (N a tam E E)
rebuildaux arbol tam = (N medio tam (rebuildaux primMitad (tam-1))(rebuildaux segMitad (tam-1)))
                    where (medio, primMitad, segMitad) = (arbol !! (length arbol `div`2), 
                                                         take (length arbol `div`2)arbol, 
                                                         tail(drop (length arbol `div`2) arbol))

rebuild :: Scapegoat a -> Scapegoat a
rebuild E = E
rebuild arbol@(N _ tam _ _) = (rebuildaux lista tam)
              where lista = tree2list arbol []