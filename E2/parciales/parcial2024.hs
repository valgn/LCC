
data Color = R | B deriving (Eq,Show)

data AATree a = N Color a (AATree a) (AATree a) | E deriving (Eq,Show)

arbol :: AATree Int
arbol = 
  N B 4 
    (N B 2 
      (N B 1 E E) 
      (N B 3 E E)
    ) 
    (N R 11 
      (N B 8 
        (N B 5 E E) 
        (N B 9 E E)
      ) 
      (N B 15 
        (N B 13 E (N R 14 E E)) 
        (N R 20 
          (N B 19 E E) 
          (N B 21 E E)
        )
      )
    )

arbol2 :: AATree Int
arbol2 = 
  N B 4 
    (N B 2 
      (N B 1 E E) 
      (N B 3 E E)
    ) 
    (N R 11 
      (N B 8 
        (N B 5 E E) 
        (N B 9 E E)
      ) 
      (N B 16 
        (N B 13 E (N R 14 E (N B 15 E E))) 
        (N R 20 
          (N B 19 E E) 
          (N B 21 E E)
        )
      )
    )
   
isBSTAux :: Ord a => AATree a -> Maybe a -> Maybe a -> Bool
isBSTAux E _ _ = True
isBSTAux (N _ k izq der) minv maxv = (condicion k minv maxv) && (isBSTAux izq minv (Just k)) && (isBSTAux der (Just k) maxv)
                                   where 
                                    condicion k Nothing Nothing                 = True
                                    condicion k Nothing (Just maxvalor)         = k <= maxvalor
                                    condicion k (Just minvalor) Nothing         = k > minvalor
                                    condicion k (Just minvalor) (Just maxvalor) = k > minvalor && k <= maxvalor  


isBST :: Ord a => AATree a -> Bool
isBST tree = isBSTAux tree Nothing Nothing


blackHeight :: AATree a -> Int
blackHeight E = 0
blackHeight (N color _ E der)   = if color == B then (blackHeight der) + 1 else (blackHeight der)
blackHeight (N color _ izq _) = if color == B then (blackHeight izq) + 1 else (blackHeight izq) 

isAATreeAux :: Ord a => AATree a -> Maybe a -> Maybe a -> Int -> Int -> Bool
isAATreeAux E _ _ calc height = calc == height
isAATreeAux t1@(N color k izq der) minv maxv calc height = 
                                        (bst k minv maxv) 
                                        && (aa t1)
                                        && (isAATreeAux izq minv (Just k) newh height) 
                                        && (isAATreeAux der (Just k) maxv newh height)
                                   where 
                                    newh = if color == B then calc + 1 else calc

                                    bst k Nothing Nothing                 = True
                                    bst k Nothing (Just maxvalor)         = k <= maxvalor
                                    bst k (Just minvalor) Nothing         = k > minvalor
                                    bst k (Just minvalor) (Just maxvalor) = k > minvalor && k <= maxvalor  

                                    aa (N color _ E E)   = True
                                    aa (N color _ (N colorizq _ _ _) E) = not(colorizq == R) 
                                    aa (N color _ E (N colorder _ _ _)) = not(color == R && colorder == R)
                                    aa (N color _ (N colorizq _ _ _) (N colorder _ _ _)) = not(colorizq == R || (color == R && colorder == R))


isAATree :: Ord a => AATree a -> Bool
isAATree arbol = isAATreeAux arbol Nothing Nothing 0 (blackHeight arbol)

member1 :: Ord a => a -> AATree a -> Bool
member1 k E = False
member1 k (N _ valor izq der) | k < valor = member1 k izq
                              | k > valor = member1 k der
                              | otherwise = True


skew :: AATree a -> AATree a
skew (N B y (N R x a b) c) = (N B x a (N R y b c))
skew nodo = nodo

split ::  AATree a -> AATree a
split (N B x a (N R y b (N R z c d))) = (N R y (N B x a b)(N B z c d))
split nodo = nodo

insert :: Ord a => AATree a -> a -> AATree a
insert E a = N R a E E
insert (N c k izq der) a
    | a < k     = split (skew (N c k (insert izq a) der))
    | a > k     = split (skew (N c k izq (insert der a)))
    | otherwise = N c k izq der -- Ignoramos duplicados (o puedes manejarlo como prefieras)