{-# LANGUAGE ScopedTypeVariables #-}
import Seq 
import Par
import ListSeq
import GHC.Real (reduce)
data Tree a = E | L a | N Int (Tree a) (Tree a) deriving Show

-- Funcion para ver el arbol en lista 
toList E = []
toList (L a) = [a]
toList (N _ izq der) = toList izq ++ toList der

t :: Tree Int
t = N 5 (N 3 (L 7)(N 2 (L 2)(L 5)))
        (N 2 (L 4)(L 3))

size E = 0 
size (L _) = 1 
size (N s _ _) = s

joinT E t = t
joinT t E = t 
joinT t1 t2 = N (size t1 + size t2) t1 t2

filterInd :: (a->Bool) -> Tree a -> Tree (Int,a)
filterInd pred arbol = filterIndAux pred arbol 0 

filterIndAux :: (a->Bool) -> Tree a -> Int -> Tree (Int, a)
filterIndAux _ E _ = E 
filterIndAux pred (L a) idx = if pred a then L (idx,a) else E 
filterIndAux pred (N s izq der) idx = joinT l d 
                                where 
                                    (l,d) = filterIndAux pred izq idx ||| filterIndAux pred der (size izq + idx)

{-
La funcion filterInd va a tener la misma recurrencia que filterIndAux, dicha funcion recorre todos los nodos de un arbol T hasta llegar a sus hojas
por lo tanto, W(n) = 2T(n/2), S(n) = T(lgn) 
-}
-- Funcion que crea un arbol a partir de una lista 
desdeLista :: [a] -> Tree a
desdeLista [] = E
desdeLista [x] = L x
desdeLista xs = N (length xs) (desdeLista ys) (desdeLista zs)
    where
        (ys, zs) = splitAt (length xs `div` 2) xs


partir :: (Num a, Ord a) => Tree a -> (Tree (Int,a) , Tree(Int,a))
partir arbol = partirAux arbol 0

partirAux :: (Ord b, Num b) => Tree b -> Int -> (Tree (Int, b), Tree (Int, b))
partirAux E _ = (E,E)
partirAux (L a) idx = if a >= 0 then (L (idx,a), E) else (E, (L (idx,a)))
partirAux (N s izq der) idx = (joinT l1 r1, joinT l2 r2)
                        where 
                            (l1,l2) = partirAux izq idx 
                            (r1,r2) = partirAux der (size izq + idx)

data Bit = Zero | One deriving Eq
cantCeros :: Seq s => s Bit -> Int 
cantCeros seq | n <= 0 = 0
              | otherwise = lengthS filtrado 
            where 
                n = lengthS seq 
                filtrado = filterS (\i -> i == Zero) seq

posUnos :: Seq s => s Bit -> s Int 
posUnos seq | n <= 0 = emptyS 
            | otherwise = positions
        where 
            n = lengthS seq 
            ceros = cantCeros seq 
            bitMap = mapS (\i -> if i == Zero then 0 else 1) seq 
            (s_red, r) = scanS (+) 0 bitMap 
            positions = mapS (\i -> i - 1 + ceros) (appendS (dropS s_red 1) (singletonS r))

posCeros :: Seq s => s Bit -> s Int 
posCeros seq | n <= 0 = emptyS 
            | otherwise = positions
        where 
            n = lengthS seq 
            bitMapNot = mapS (\i -> if i == One then 0 else 1) seq 
            (s_red, r) = scanS (+) 0 bitMapNot
            positions = mapS (\i -> if i == 0 then 0 else i -1) (appendS (dropS s_red 1) (singletonS r))

posiciones :: Seq s => s Bit -> s Int 
posiciones seq | n <= 0 = emptyS
               | otherwise = tabu
            where 
                n = lengthS seq 
                ceros = posCeros seq 
                unos  = posUnos seq
                tabu = tabulateS f n 
                f i | i == 0 = nthS unos i 
                    | nthS unos i == nthS unos (i-1) = nthS ceros i 
                    | otherwise = nthS unos i  

type Doc s = (Int , s String)
type Index s = s (String, s (Int, Int))

docs :: [(Doc [])]
docs = [(1, ["the", "big", "dog"]) , (2 , ["a", "big", "dog", "ate", "a", "hat"]), (3, ["i", "read", "a", "big", "book"])]

makeIndex :: Seq s => s (Doc s)-> Index s
makeIndex seq | n <= 0 = emptyS
              | otherwise = collect juntado
            where 
                n = lengthS seq
                --procesarDoc :: Seq s => Doc s -> s (String, (Int, Int))
                procesarDoc (docId, palabras) = tabulateS (\pos -> (nthS palabras pos, (docId, pos))) (lengthS palabras)
                mpeado = mapS procesarDoc seq 
                juntado = joinS mpeado

moreUsed :: Seq s => Index s -> String 
moreUsed seq = fst (reduceS maxIndex ("", 0) mapeado) 
    where 
        n = lengthS seq 
        mapeado = mapS (\i-> (fst i ,lengthS (snd i))) seq 
        maxIndex (a, i) (b, t) = if i >= t then (a,i) else (b,t)


type Pares = (Float,Float)
included :: Pares -> Pares -> Bool -- si z,w esta en x,y 
included (x,y)(z,w) = x <= z && (x + y) <= (z + w)

incluidos :: forall s. Seq s => s Pares -> Int
incluidos seq | n <= 0 = 0
              | otherwise = reduceS (+) 0 tabu
            where 
                n = lengthS seq 
                mapeado = mapS (\(x,y) -> x+y) seq 
                (escan, _) = scanS max (fromIntegral (minBound :: Int)) mapeado 
                tabu :: s Int
                tabu = tabulateS (\i -> if (fst(nthS seq i) + snd(nthS seq i)) <= (nthS escan i) then 1 else 0) n 

split :: (String -> Bool) -> Tree String -> (Tree (Int, String), Tree (Int, String))
split pred arbol = splitAux pred arbol 0 

splitAux :: (String -> Bool) -> Tree String -> Int -> (Tree (Int, String) , Tree (Int, String))
splitAux _ E _ = (E,E)
splitAux pred (L s) idx = if pred s then (L (idx, s), E) else (E, L(idx,s))
splitAux pred (N s izq der) idx = (l,r)
                            where 
                                (l1,l2) = splitAux pred izq idx 
                                (r1,r2) = splitAux pred der (size izq + idx)
                                l = joinT l1 r1 
                                r = joinT l2 r2 

-- Funcion palindromo
isPalindrome :: String -> Bool
isPalindrome s = s == reverse s

entradas :: forall s.Seq s => s Int -> Float -> (Float, Int)
entradas seq x| n <= 0 = (0,0)
              | otherwise =  (ganancia * x, ventasBonus)
        where 
            n = lengthS seq 
            (sumas, _) = scanS (+) 0 seq 
            tabu :: s (Float, Int)
            tabu = tabulateS check n 
            check i | i == 0 = (fromIntegral (nthS seq i), 0)
                    | fromIntegral(nthS seq (i-1)) < fromIntegral(nthS sumas i) / (fromIntegral i) = (fromIntegral (nthS seq i) / 2, nthS seq i)
                    | otherwise = (fromIntegral (nthS seq i), 0) 
            (ganancia, ventasBonus) = reduceS (\(f1, i1) (f2, i2) -> (f1 + f2, i1 + i2)) (0,0) tabu
            
