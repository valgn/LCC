{-# LANGUAGE ScopedTypeVariables #-}

import Seq
import Par
import qualified Arr as A
import ArrSeq



data Tree a = Leaf a | Node Int (Tree a) (Tree a) deriving Show

a :: Tree Int
a = Node 4 (Node 2 (Leaf 3)(Leaf 1))(Node 2 (Leaf 2)(Leaf 3))
b :: Tree Int
b = Node 5 (Node 2 (Leaf 7)(Leaf 1)) (Node 3 (Node 2 (Leaf 5)(Leaf 7))(Leaf 2))
fn idx x = idx*x

sizeT :: Tree a -> Int
sizeT (Leaf _) = 1
sizeT (Node s _ _) = s

mapReduceIndexAux :: (Int -> a -> b) -> (b -> b -> b) -> Int -> Tree a -> b
mapReduceIndexAux f op index (Leaf a) = f index a
mapReduceIndexAux f op index (Node nodeIdx l r) = let 
            (lf, rf) = mapReduceIndexAux f op index l ||| mapReduceIndexAux f op (index + sizeT l) r
        in
            lf `op` rf

mapReduceIndex :: (Int -> a -> b) -> (b -> b -> b) -> Tree a -> b
mapReduceIndex f op (Leaf x) = f 0 x 
mapReduceIndex f op t1@(Node nodeIdx l r) = mapReduceIndexAux f op 0 t1

sumEven :: Tree Int -> Int
sumEven (Leaf a) = a 
sumEven t@(Node s left right) = mapReduceIndex (\i val -> if even i then val else 0) (+) t

type Pesos = Float
type Dolares = Float
type Cotizacion = Float
data Transaccion = Depositar Pesos | Comprar Int Cotizacion | Vender Int Cotizacion 

eval :: Transaccion -> (Pesos, Dolares)
eval (Depositar pesos) = (pesos, 0)
eval (Comprar n cot)   = let x = fromIntegral n in (-x * cot, x)
eval (Vender n cot)    = let x = fromIntegral n in (x * cot,-x)


transaccionOk :: forall s. Seq s => s Transaccion -> Bool
transaccionOk seq
    | n == 0    = True
    | otherwise = reduceS (&&) True mapeo
  where 
    n :: Int
    n = lengthS seq

    transformado :: s (Pesos, Dolares)
    transformado = mapS eval seq
    
    sumaTupla :: (Pesos, Dolares) -> (Pesos, Dolares) -> (Pesos, Dolares)
    sumaTupla (p1, d1) (p2, d2) = (p1 + p2, d1 + d2)

    neutro :: (Pesos, Dolares)
    neutro = (0, 0)
    
    prefijos :: s (Pesos, Dolares)
    (prefijos, _) = scanS sumaTupla neutro transformado
    
    mapeo :: s Bool
    mapeo = tabulateS auxiliar n
    
    auxiliar :: Int -> Bool
    auxiliar i = 
        let 
            (p_prev, d_prev) = nthS prefijos i
            (p_delta, d_delta) = nthS transformado i
            
            p_actual = p_prev + p_delta
            d_actual = d_prev + d_delta
        in 
            p_actual >= 0 && d_actual >= 0