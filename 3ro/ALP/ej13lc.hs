
data BinTree a = Leaf | Bin a (BinTree a) (BinTree a) deriving Show
-- Crear un bintree a partir de una lista
listToBinTree :: [a] -> BinTree a
listToBinTree [] = Leaf
listToBinTree (x:xs) = Bin x (listToBinTree l) (listToBinTree r)
    where
        mid = length xs `div` 2
        (l, r) = splitAt mid xs
a = listToBinTree [1,2,3,4,5]


foldBin :: BinTree a -> b -> (a -> b -> b -> b) -> b
foldBin Leaf l b = l
foldBin (Bin a t u) l b = b a (foldBin t l b) (foldBin u l b)

isLeaf :: BinTree a -> Bool
isLeaf arbol = foldBin arbol True (\nodo l r -> False)

mapBin :: (a -> b) -> BinTree a -> BinTree b
mapBin f arbol = foldBin arbol Leaf (\a l r -> Bin (f a) l r)

heightBin :: BinTree a -> Int 
heightBin arbol = foldBin arbol 0 (\a l r -> 1 + (max l r)) 

mirrorBin ::  BinTree a -> BinTree a
mirrorBin arbol = foldBin arbol Leaf (\a l r -> Bin a r l)