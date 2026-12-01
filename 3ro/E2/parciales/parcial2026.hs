type Interval = (Int, Int)
data STree a  = Leaf Interval a | Node Interval a (STree a) (STree a) deriving Show

a :: STree Int
a = Node (0,3) 10 
        (Node (0,1) 3  
            (Leaf (0,0) 1) 
            (Leaf (1,1) 2)
        )
        (Node (2,3) 7 
            (Leaf (2,2) 3)
            (Leaf (3,3) 4)
    ) 

inorder :: STree Int -> [(Interval, Int)]
inorder (Leaf i a) = [(i,a)]
inorder (Node i a izq der) = inorder izq ++ [(i,a)] ++ inorder der


isConsecutive :: Interval -> Interval -> Bool
isConsecutive i1 i2 = (snd i1) + 1 == fst i2

get_interval :: STree a -> Interval
get_interval (Leaf i _)     = i
get_interval (Node i _ _ _) = i

isSTree :: STree a -> Bool
isSTree (Leaf i a) = fst i == snd i
isSTree (Node i a izq der) = let 
                                (i_izq, i_der) = (get_interval izq, get_interval der)
                            in
                                isConsecutive i_izq i_der && (isSTree izq) && (isSTree der)

fromListAux :: Num a => [a] -> Int -> STree a
fromListAux [x] i = (Leaf (i,i) x)
fromListAux lista i = let 
                        len  = length lista
                        half =  len `div` 2
                        (listizq, listder) = splitAt half lista
                        sizeL = length listizq

                        get_int :: STree a -> a
                        get_int (Leaf _ a) = a
                        get_int (Node _ a _ _) = a

                        izq = fromListAux listizq i
                        i_izq = get_interval izq
                        der = fromListAux listder (snd i_izq + 1)
                        i_der = get_interval der
                    in
                        (Node (fst i_izq, snd i_der) ((get_int izq) + (get_int der)) izq der)


fromList :: Num a => [a] -> STree a
fromList lista = fromListAux lista 0


nth :: Num a => Int -> STree a -> Maybe a
nth ith (Leaf ileaf a) = if ith == (fst ileaf) && ith == (snd ileaf) then (Just a) else Nothing 
nth ith (Node itree a izq der) | ith >= fst (get_interval der) = nth ith der
                               | ith <= snd (get_interval izq) = nth ith izq
                               | otherwise = Nothing

included :: Interval -> Interval -> Bool
included (a1, a2) (b1, b2) = b1 <= a1 && a2 <= b2

disjoint :: Interval -> Interval -> Bool
disjoint (a1, a2) (b1, b2) = a2 < b1 || b2 < a1

ar = fromList [1,2,3,4]

sumQuery :: Num a => STree a -> Interval -> a
sumQuery (Leaf iv sum) ides = if included iv ides  then sum else 0
sumQuery (Node iv@(iv1,iv2) sum izq der) ides@(i1,i2) | included iv ides = sum
                                                      | disjoint iv ides = 0
                                                      | otherwise = sumQuery izq ides + sumQuery der ides
