import Seq 
import Par 
import ListSeq
import Arr (tabulate)
data Tree a = E | L a | N Int (Tree a) (Tree a) deriving Show

-- <5,2,3>
seq1 :: Tree Int
seq1 = N 3 (L 5) (N 2 (L 2) (L 3))
-- inorder: 5,2,3 ✓

-- <6>
seq2 :: Tree Int
seq2 = L 6
-- inorder: 6 ✓

-- <8,0>
seq3 :: Tree Int
seq3 = N 2 (L 8) (L 0)
-- inorder: 8,0 ✓

-- << 5,2,3 >, < 6 >, < 8,0 >>
tt :: Tree (Tree Int)
tt = N 3 (L seq1) (N 2 (L seq2) (L seq3))

size E = 0 
size (L _) = 1 
size (N s _ _) = s 

joinT E t = t 
joinT t E = t 
joinT t1 t2 = (N (size t1 + size t2) t1 t2)

concati :: Tree (Tree a) -> Tree a 
concati E = E 
concati (L t) = t 
concati (N s izq der) = let 
    (l,r) = concati izq ||| concati der 
    in 
        joinT l r 
                        
s :: Tree Int 
s = N 7 
    (N 4 (N 2 (L 1)(L 2))
         (N 2 (L 3)(L 4)))
    (N 3 (L 5)
         (N 2 (L 6)(L 7)))

subsequence     :: Tree a -> Int -> Int -> Tree a 
subsequence E _ _ = E 
subsequence (L a) _ _ = (L a)
subsequence (N s izq der) i j
                              | j <= size izq - 1 = l 
                              | i > size  izq -  1 = d
                              | otherwise = N (size l + size d) l d
                            where 
                                l = subsequence izq i j 
                                d = subsequence der (i - size izq)(j - size izq) 

uniquify :: Seq s => s Int -> s Int 
uniquify s = mapS fst coleccion
    where 
        n = lengthS s 
        tuplas = tabulateS (\i -> (nthS s i, i)) n 
        coleccion = collect tuplas 

aa :: Seq s => s Char -> Int 
aa s | n <= 0 = 0
     | otherwise = reduceS (+) 0 tuplas
    where 
        n = lengthS s 
        tuplas = tabulateS (\i -> if nthS s i == 'a' && nthS s (i+1) == 'a' then 1 else 0) (n-1) :: [Int]