import Seq 
import ListSeq 

aguaHist :: Seq s => s Int -> Int 
aguaHist s | n <= 0 = 0
           | otherwise = reduceS (+) 0 calculo
        where 
            n = lengthS s 
            (maximo,_) = scanS max 0 s 
            reverso = tabulateS (\i -> nthS s (n-i-1)) n `asTypeOf` s
            (maxReverse,_) = scanS max 0 reverso
            calculo = tabulateS (\i -> max 0 ((nthS maximo i `min` nthS maxReverse (n-i-1)) - nthS s i)) n `asTypeOf` s

data Paren = Open | Close deriving Eq

matchParen :: Seq s => s Paren -> Bool
matchParen seq | n <= 1 = False 
               | otherwise = total == 0 && (reduceS (&&) True checkPref)
            where 
                n = lengthS seq 
                mapeado = mapS (\parentesis -> if parentesis == Open then 1 else -1) seq
                (prefijos, total) = scanS (+) 0 mapeado
                checkPref = mapS (\i -> if i <= -1 then False else True) prefijos

cantMult :: Seq s => s Int -> Int 
cantMult seq | n <= 0 = 0
             | otherwise = reduceS (+) 0 tabu 
            where 
                n = lengthS seq 
                checkMult i = lengthS (filterS (\j -> (nthS seq i `mod` j) == 0) (dropS seq (i+1)))
                tabu = tabulateS checkMult n :: [Int]