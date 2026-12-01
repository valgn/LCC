import Control.Arrow (ArrowChoice(right))

data BTree a = Empty | Node Int (BTree a) a (BTree a) deriving Show

size :: BTree a -> Int
size Empty = 0
size (Node s _ _ _) = s

-- Crear un arbol para probar nth
arbol :: BTree Int
arbol = Node 6 (Node 3 (Node 1 Empty 0 Empty) 1 (Node 1 Empty 2 Empty)) 3 (Node 2 (Node 1 Empty 4 Empty) 5 Empty)

nth :: BTree a -> Int -> a
nth (Node s izq valor der) ind | (size izq) == ind = valor
                               | (size izq) > ind  = nth izq ind
                               | otherwise = nth der (ind - (size izq + 1))

cons :: a -> BTree a -> BTree a
cons a Empty = (Node 1 Empty a Empty)
cons a (Node s izq valor der) = Node (s+1) (cons a izq) valor der

tabulate :: (Int -> a) -> Int -> BTree a
tabulate f 0 = Empty
tabulate f n = (Node n (tabulate f m) (f m) (tabulate (\i -> f (i + m + 1)) m ))
               where m = n `div` 2
                    
takeT :: Int -> BTree a -> BTree a
takeT 0 _ = Empty
takeT n (Node s izq valor der) | size izq == n = izq
                               | n < size izq  = takeT n izq
                               | otherwise     = (Node s izq valor (takeT (n - (size izq + 1)) der))

dropp :: Int -> BTree a -> BTree a 
dropp 0 arbol = arbol
dropp n (Node s izq valor der) | size izq == n = (Node (s - size izq) Empty valor der)
                               | size izq < n  = dropp (n - (size izq + 1)) der
                               | otherwise     = (Node (size left + size der + 1)  left valor der)
                               where left = dropp n izq


data Tree a = E | Leaf a | Join (Tree a) (Tree a) deriving (Eq, Show)

t :: Tree Int
t = Join(Join (Leaf 10) (Leaf 15)) (Leaf 20)

t2 :: Tree Int
t2 = Join (Join(Leaf 18)(Join (Leaf 12)(Leaf 17))) (Join (Join (Leaf 18)(Leaf 19)) (Leaf 20))


fromTreeToList :: Tree a -> [a]
fromTreeToList E = []
fromTreeToList (Leaf v) = [v]
fromTreeToList (Join izq der) = fromTreeToList izq ++ fromTreeToList der    
fromTreeTreeToList :: Tree(Tree a)  -> [[a]]
fromTreeTreeToList E = []
fromTreeTreeToList (Leaf t) = [fromTreeToList t]
fromTreeTreeToList (Join izq der) = fromTreeTreeToList izq ++ fromTreeTreeToList der

sufAux :: Tree Int -> Tree Int -> Tree (Tree Int)
sufAux (Leaf v) acum = Leaf acum
sufAux (Join izq der) E = Join (sufAux izq der) (sufAux der E)
sufAux (Join izq der) acum = Join (sufAux izq (Join der acum)) (sufAux der acum)

sufijos :: Tree Int -> Tree (Tree Int)
sufijos E = E
sufijos t = sufAux t E

conSufijosAux :: Tree Int -> Tree(Tree Int) -> Tree(Int, Tree Int)
conSufijosAux (Leaf a) (Leaf t)            = (Leaf (a , t))
conSufijosAux (Join izq der) suf@(Join izqsuf dersuf) = Join (conSufijosAux izq izqsuf) (conSufijosAux der dersuf)

conSufijos :: Tree Int -> Tree(Int, Tree Int)
conSufijos arbol = conSufijosAux arbol arboldearbol
                    where arboldearbol = sufijos arbol

reduceT :: (Int -> Int -> Int) -> Tree Int -> Int
reduceT f (Leaf a) = a
reduceT f (Join izq der) = f (reduceT f izq) (reduceT f der) 

maxT :: Tree Int -> Int
maxT (Leaf a) = a
maxT (Join izq der) =  maxT izq `max` maxT der

maxAll :: Tree (Tree Int) -> Int
maxAll (Join izq (Leaf E)) = maxAll izq
maxAll (Join (Leaf E) der) = maxAll der
maxAll (Leaf t) = maxT t
maxAll (Join tizq tder) = maxAll tizq `max` maxAll tder 

restarIntArbol :: Int -> Tree Int -> Tree Int
restarIntArbol a E = E
restarIntArbol a (Leaf b) = (Leaf (b-a)) 
restarIntArbol a (Join izq der) = Join(restarIntArbol a izq) (restarIntArbol a der)

restarV :: Tree(Int, Tree Int) -> Tree(Tree Int)
restarV E = E
restarV (Leaf (a, t)) = (Leaf (restarIntArbol a t))
restarV (Join izq der) = Join (restarV izq)(restarV der)


mejorGanancia :: Tree Int -> Int
mejorGanancia arbol = maxAll (restarV (conSufijos arbol))

a :: BTree Int
a = Node 10 (Node 5 (Node 3 (Node 1 Empty 1 Empty) 2 (Node 1 Empty 3 Empty)) 4 (Node 1 Empty 5 Empty)) 6 
    (Node 4 (Node 1 Empty 10 Empty ) 15 (Node 2 (Node 1 Empty 17 Empty) 18 Empty))

fromBtreeToList :: BTree a -> [a]
fromBtreeToList Empty = []
fromBtreeToList (Node s izq valor der) = fromBtreeToList izq ++ [valor] ++ fromBtreeToList der


splitAt1 :: BTree a -> Int -> (BTree a, BTree a)
splitAt1 t1@(Node s izq valor der) ind 
    | (size izq) == ind = (Node (size izq + 1) izq valor Empty, der)
    | (size izq) > ind  = (leftL , (Node (size rightL + size der + 1) rightL valor der))
    | otherwise         = ((Node (size izq + size leftR + 1) izq valor leftR), rightR)
    where (leftL , rightL) = (splitAt1 izq ind)
          (leftR , rightR) = (splitAt1 der (ind - (size izq + 1)))

splitAt2 :: BTree a -> Int -> (BTree a, BTree a)
splitAt2 t1@(Node s izq valor der) ind 
    | (size izq) == ind + 1 = (izq, Node (size der + 1) Empty valor der)
    | (size izq) > ind + 1  = (leftL , (Node (size rightL + size der + 1) rightL valor der))
    | otherwise         = ((Node (size izq + size leftR + 1) izq valor leftR), rightR)
    where (leftL , rightL) = (splitAt2 izq ind)
          (leftR , rightR) = (splitAt2 der (ind - (size izq + 1)))


