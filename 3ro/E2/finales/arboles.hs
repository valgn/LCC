import Seq
import Par 
import ListSeq 
import Data.List (singleton)
data Tree a = E | L a | N Int (Tree a)(Tree a)  deriving Show

-- definir t = [1,2,3,4]
t :: Tree Int
t = N 5 (N 3 (N 2( L 7) (L 2)) (L 5)) (N 2 (L (-4)) (L 3))

t2 :: Tree Int 
t2 = N 3 (L 5)(N 2 (L 6)(L 7))

sizeT  E = 0 
sizeT  (L a) = 1 
sizeT (N s _ _) = s 

joinT t E = t 
joinT E t = t 
joinT t1 t2 = N (sizeT t1 + sizeT t2) t1 t2 

divide :: Tree a -> Int -> (Tree a, Tree a)
divide E _ = (E,E)
divide (L a) n | n <= 0 = (E,(L a))
           | otherwise = ((L a),E)
divide (N s izq der) n | n <= sl   = let (l1,l2) = divide izq n      in (l1, joinT l2 der)
                       | otherwise = let (r1,r2) = divide der (n-sl) in (joinT izq r1, r2) 
                    where sl = sizeT izq 

interleave :: Tree a -> Tree a -> Tree a
interleave E t = t 
interleave t E = t 
interleave (L a) t = let (l1,r2) = divide t 1 in joinT (joinT (L a) l1) r2
interleave t (L a) = let (l1,r2) = divide t 1 in joinT (joinT l1 (L a)) r2
interleave t1@(N s1 i1 d1) t2@(N s2 i2 d2) = 
    let 
        m = s1 `div` 2
        (l1,r1) = divide t1 m
        (l2,r2) = divide t2 m 
    in 
        joinT(interleave l1 l2) (interleave r1 r2)

data Cadena = Null | Leaf Char | Node Cadena Cadena deriving Show

inorder :: Cadena -> [Char] -> [Char]
inorder Null acc = acc 
inorder (Leaf c) acc = c : acc 
inorder (Node izq der) acc = inorder izq (inorder der acc)

invorder :: Cadena -> [Char] -> [Char]
invorder Null acc = acc 
invorder (Leaf c) acc = c : acc 
invorder (Node izq der) acc = invorder der (invorder izq acc)

palindromo :: Cadena -> Bool 
palindromo Null = True 
palindromo (Leaf a) = True 
palindromo t@(Node izq der) = let (inOr, invOr) = inorder t [] ||| invorder t [] in inOr == invOr


abecedario :: Int -> Char
abecedario i = "abcdefghijklmnopqrstuvwxyz" !! (i - 1)

crearAux :: Int -> (Int -> Char) -> Int -> Cadena
crearAux 0 _ _ = Null
crearAux 1 f idx = (Leaf (f idx))
crearAux n f idx = 
    let 
        m = n `div` 2
        (izq,der) = crearAux m f idx ||| crearAux (n-m) f (idx+m)
    in 
        Node izq der

crear :: Int -> (Int -> Char) -> Cadena 
crear  n f = Node (Leaf '*') (Node creado (Leaf '*'))
        where creado = crearAux n f 1

toList :: Tree a -> [a] -> [a]
toList E acc = acc 
toList (L c) acc = c : acc 
toList (N s izq der) acc = toList izq (toList der acc)

palabra :: Tree Char
palabra = (N 6 (N 3 (N 2 (L 'f')(L 'o')) (L 'o')) (N 3 (N 2 (L 'b')(L 'a')) (L 'r')))

suf :: Tree Char 
suf = (N 3 (N 2 (L 'b')(L 'a')) (L 'r'))

stripSufix :: Eq a => Tree a -> Tree a -> Maybe (Tree a)
stripSufix E t = Just t 
stripSufix t E = Nothing 
stripSufix suf@(N s izq der) t@(N tam l r) = let 
    (pref, sufijo) = divide t (tam - s)
    listasuf = toList suf []
    adivinanza = toList sufijo []
                                            in 
    if listasuf == adivinanza then Just (pref) else Nothing

split :: (String -> Bool) -> Tree String -> (Tree (Int, String), Tree (Int, String))
split pred arbol = auxsplit pred arbol 0 


auxsplit :: (String -> Bool) -> Tree String -> Int ->(Tree (Int, String), Tree (Int, String))
auxsplit pred E idx = (E,E)
auxsplit pred (L a) idx = if pred a then (L (idx,a), E) else (E, L (idx,a))
auxsplit pred (N s izq der) idx = (joinT l1 r1, joinT l2 r2)
    where 
        (l1,l2) = auxsplit pred izq idx 
        (r1,r2) = auxsplit pred der (sizeT izq + idx)

palindromox :: String -> Bool
palindromox s = let 
    n = length s
    cadena = crear n (\i -> s !! (i-1))
    in palindromo cadena

pali :: Tree String
pali = N 4 (N 2 (L "oso")(L "casa")) (N 2 (L "reconocer")(N 2 (L "pala")(L "ala")))

filterInd :: (a -> Bool) -> Tree a -> Tree (Int , a)
filterInd prop arbol = auxFilter prop arbol 0 

auxFilter prop E idx = E 
auxFilter prop (L a) idx = if prop a then L (idx, a) else E 
auxFilter prop (N s izq der) idx = joinT l r 
                        where    
                            (l,r)  = auxFilter prop izq idx ||| auxFilter prop der (sizeT izq + idx)

partir :: (Num a, Ord a) => Tree a -> (Tree (Int, a), Tree (Int, a))
partir arbol = auxPartir arbol 0 

auxPartir :: (Num a, Ord a) => Tree a -> Int ->(Tree (Int, a), Tree (Int, a))
auxPartir E _ = (E,E)
auxPartir (L a) idx = if a >= 0 then (L (idx,a), E) else (E, L (idx,a))
auxPartir (N s izq der) idx = (joinT l1 r1, joinT l2 r2)
                    where 
                        (l1, l2) = auxPartir izq idx 
                        (r1, r2) = auxPartir der (sizeT izq + idx)

incluidos :: forall s.Seq s => s (Float, Float) -> Int 
incluidos s = let 
    n = lengthS s 
    mapeo = mapS (\(x,long) -> x+long) s 
    (pref, t) = scanS max (-1/0) mapeo
    chequeo i | nthS pref i >= nthS mapeo i = 1 
              | True = 0
    tabu :: s Int
    tabu = tabulateS chequeo n 
              in 
    reduceS (+) 0 tabu

maxPrefixIndex :: forall s.Seq s => s Int -> s Int 
maxPrefixIndex seq = let 
    n = lengthS seq 
    tuplas :: s (Int,Int)
    tuplas = tabulateS (\i -> (nthS seq i, i)) n 
    maxI (x,y)(z,w) = if x >= z then (x,y) else (z,w)
    (s_red, red) = scanS maxI ((minBound :: Int), -1) tuplas 
    new_s = appendS (dropS s_red 1)(singletonS red)
    indx  = mapS snd new_s
                    in 
    indx

