data Scapegoat a = E | N a Int (Scapegoat a) (Scapegoat a) deriving (Eq, Show)

size E = 0
size (N a tam _ _) = tam

a :: Scapegoat Int
a = (N 10 9 
        (N 7 5 
            (N 5 3 
                (N 3 1 
                    (N 1 0 E E) 
                    E
                ) 
                (N 6 0 E E))
            (N 8 0 E E)
        )
        (N 15 2 
            (N 12 0 E E)
            (N 20 0 E E)
        )
    )

isBSTAux E _ _ = True
isBSTAux t1@(N a tam izq der) minval maxval = (chequeo t1 minval maxval) && isBSTAux izq minval (Just a) && isBSTAux der (Just a) maxval
                                            where 
                                                chequeo (N a _ _ _) (Just min)(Just max) = min <= a && max > a
                                                chequeo (N a _ _ _) Nothing Nothing = True
                                                chequeo (N a _ _ _) (Just min) Nothing = min <= a
                                                chequeo (N a _ _ _) Nothing (Just max) = max > a

isBST :: Ord a => Scapegoat a -> Bool
isBST arbol = isBSTAux arbol Nothing Nothing

isScapegoatAux E _ _ = True
isScapegoatAux t1@(N a tam izq der) minval maxval = (chequeo t1 minval maxval) && inv t1 && isBSTAux izq minval (Just a) && isBSTAux der (Just a) maxval
                                            where 
                                                chequeo (N a _ _ _) (Just min)(Just max) = min <= a && max > a
                                                chequeo (N a _ _ _) Nothing Nothing = True
                                                chequeo (N a _ _ _) (Just min) Nothing = min <= a
                                                chequeo (N a _ _ _) Nothing (Just max) = max > a

                                                inv (N _ tam izq der) = fromIntegral (size izq) / fromIntegral tam <= 2/3  && fromIntegral (size der )/ (fromIntegral tam) <= 2/3
                                                                      
isScapegoat arbol = isScapegoatAux arbol Nothing Nothing

member :: Ord a => a -> Scapegoat a -> Bool
member _ E = False
member val (N a _ izq der) | val < a = member val izq
                           | val > a = member val der
                           | otherwise = True

aplanar :: Scapegoat a -> [a]
aplanar E = []
aplanar (N a _ izq der) = aplanar izq ++ [a] ++ aplanar der

rebuildAux :: [a] -> Scapegoat a
rebuildAux [] = E
rebuildAux [x] = (N x 1 E E)
rebuildAux lista = (N medio (len - 1) (rebuildAux listizq) (rebuildAux listder))
                where
                    len = length lista
                    half = len `div` 2
                    (listizq, medio:listder) = splitAt half lista



rebuild arbol = rebuildAux (aplanar arbol)


inv (N _ tam izq der) = fromIntegral (size izq) / fromIntegral tam <= 2/3  && fromIntegral (size der )/ (fromIntegral tam) <= 2/3  

insert :: (Ord a) => a -> Scapegoat a -> Scapegoat a
insert val E = (N val 0 E E)
insert val t1@(N a tam izq der) | val < a = (N a tam izq_ins der) 
                                | val > a = (N a tam izq der_ins)
                                | val == a = t1 
                            where 
                                insertado_izq = (insert val izq)
                                izq_ins = if inv insertado_izq then insertado_izq else rebuild insertado_izq
                                insertado_der = (insert val der)
                                der_ins = if inv insertado_der then insertado_der else rebuild insertado_der