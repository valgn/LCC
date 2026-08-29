module P7 where
import Seq
import ListSeq
import Par

type Mat2x2 = (Int, Int, Int, Int)

-- Corrección en la multiplicación por la segunda columna (f y h)
multMat :: Mat2x2 -> Mat2x2 -> Mat2x2
multMat (a, b, c, d) (e, f, g, h) = (a*e + b*g, a*f + b*h, c*e + d*g, c*f + d*h)

fibSeq :: Seq s => Int -> s Int
fibSeq n 
    | n <= 0    = emptyS
    | otherwise = mapS extraerFibo prefijos
  where 
    baseMat = (1, 1, 1, 0)
    -- Corrección de la matriz identidad
    identidad = (1, 0, 0, 1)
    
    matrices = tabulateS (const baseMat) n
    (prefijos, _) = scanS multMat identidad matrices
    
    extraerFibo (_, fibo, _, _) = fibo

aguaHist :: Seq s => s Int -> Int
aguaHist s | n == 0 = 0
           | otherwise = reduceS (+) 0 aguaEstancada
                      where 
                        n = lengthS s

                        (maxL , _) = scanS max 0 s
                        reversed = tabulateS(\i -> nthS s (n - 1 - i)) n `asTypeOf` s
                        (maxR_rev, _) = scanS max 0 reversed
                        maxR = tabulateS(\i -> nthS maxR_rev (n - 1 - i)) n `asTypeOf` s

                        calcularAgua i = 
                                let barrera = min (nthS maxL i) (nthS maxR i)
                                    altura  = nthS s i
                                in max 0 (barrera - altura)

                        aguaEstancada = tabulateS calcularAgua n `asTypeOf` s


data Paren = Open | Close deriving (Eq, Show)
matchP:: Seq s => s Paren -> (Int, Int)
matchP seq = case showtS seq of
          EMPTY    -> (0,0)
          ELT p    -> if p == Open then (0, 1) else (1, 0)
          NODE l r -> let 
                        ((i1, j1), (i2, j2)) = matchP l ||| matchP r
                        cancelados = min j1 i2
                      in 
                        (i1 + i2 - cancelados, j2 + j1 - cancelados)

matchParen seq = matchP seq == (0,0)

matchParenScan :: Seq s => s Paren -> Bool
matchParenScan seq | n == 0 = True
                   | otherwise = (total == 0) && (minPrefijo >= 0)
                   where 
                        n = lengthS seq
                        valores = mapS (\i -> if i == Open then 1 else -1) seq
                        (prefijos, total) = scanS (+) 0 valores
                        minPrefijo = reduceS min (maxBound :: Int) prefijos

type InfoSCC = (Int, Int, Int, Int, Int, Int)
sccmlDC :: Seq s => s Int -> Int
sccmlDC seq 
  | n == 0 = 0
  | otherwise = max 0 (m - 1)
  where
    n = lengthS seq
    neutro = (0, 0, 0, maxBound, minBound, 0)
    tuplasBase = mapS(\x -> (1,1,1, x,x, 1)) seq

    (m, _, _, _, _, _) = reduceS fusionar neutro tuplasBase

    fusionar :: InfoSCC -> InfoSCC -> InfoSCC
    fusionar (m1, p1, s1, vi1, vd1, l1) (m2, p2, s2, vi2, vd2, l2) 
            | l1 == 0   = (m2, p2, s2, vi2, vd2, l2) 
            | l2 == 0   = (m1, p1, s1, vi1, vd1, l1)
            | otherwise = (m_new, p_new, s_new, vi1, vd2, l1 + l2)
            where
                  conecta = vd1 < vi2
                  p_new   = if conecta && p1 == l1 then p1 + p2 else p1
                  s_new   = if conecta && s2 == l2 then s1 + s2 else s2
                  m_cruce = if conecta then s1 + p2 else 0 
                  m_new   = max m1 (max m2 m_cruce)

scansccm :: Seq s => s Int -> Int
scansccm seq 
  | n == 0 = 0
  | otherwise = max 0 (m-1)
    where
      n = lengthS seq
      neutro = (0,0,0, maxBound, minBound, 0)
      tuplasBase = mapS(\x -> (1,1,1, x,x, 1)) seq
      (_, total) = scanS fusionar neutro tuplasBase

      extraerM (maximo, _, _, _, _, _) = maximo
      m = extraerM total

      fusionar :: InfoSCC -> InfoSCC -> InfoSCC
      fusionar (m1, p1, s1, vi1, vd1, l1) (m2, p2, s2, vi2, vd2, l2) 
              | l1 == 0   = (m2, p2, s2, vi2, vd2, l2) 
              | l2 == 0   = (m1, p1, s1, vi1, vd1, l1)
              | otherwise = (m_new, p_new, s_new, vi1, vd2, l1 + l2)
              where
                    conecta = vd1 < vi2
                    p_new   = if conecta && p1 == l1 then p1 + p2 else p1
                    s_new   = if conecta && s2 == l2 then s1 + s2 else s2
                    m_cruce = if conecta then s1 + p2 else 0 
                    m_new   = max m1 (max m2 m_cruce)

cantMultiplos :: Seq s => s Int -> Int 
cantMultiplos seq | n == 0    = 0
                  | otherwise = reduceS (+) 0 conteos
                    where 
                      n = lengthS seq
                      f i = lengthS (filterS esDivisor sufijos)
                          where
                            x = nthS seq i  
                            sufijos = dropS seq (i + 1)
                            esDivisor y = y /= 0 && x `mod` y  == 0

                      conteos = tabulateS f n `asTypeOf` seq