import Seq 
import Par 
import ListSeq 
data Tree a = Leaf a | Node Int (Tree a)(Tree a)

size (Leaf a) = 1
size (Node s _ _) = s 

mapReduceIndex :: (Int ->  a -> b) -> (b -> b -> b) -> Tree a -> b
mapReduceIndex f op arbol = aux f op arbol 0 


aux :: (Int ->  a -> b) -> (b -> b -> b) -> Tree a -> Int ->  b
aux f op (Leaf a) idx = f idx a 
aux f op (Node s izq der) idx = l `op` r 
                        where 
                            (l,r) = aux f op izq idx ||| aux f op der (size izq + idx) -- Se puede paralelizar? 

-- Recurrencia para el trabajo W(n) = c1 + 2W(n/2). c1 costo de f y de las operaciones
-- Recurrencia para la profundidad S(n) = S(h) + c1. donde h es la altura del arbol y c1 la profundidad de f y las operaciones  

t :: Tree Int 
t = Node 5 (Node 3 (Node 2 (Leaf 7)(Leaf 1)) (Leaf 5)) (Node 2 (Leaf 7)(Leaf 2))

sumEven :: Tree Int -> Int 
sumEven arbol = mapReduceIndex (\i a -> if i `mod` 2 == 0 then a else 0) (+) arbol

type Pesos = Float 
type Dolares = Float 
type Cotizacion = Float 
data Transaccion = Depositar Pesos | Comprar Int Cotizacion | Vender Int Cotizacion

eval :: Transaccion -> (Pesos, Dolares)
eval (Depositar pesos) = (pesos, 0)
eval (Comprar n cot)   = let x = fromIntegral n in (-x*cot, x)
eval (Vender n cot)    = let x = fromIntegral n in (x * cot, -x)

transOk :: Seq s => s (Transaccion) -> Bool 
transOk s = let 
                n = lengthS s 
                tuplas = mapS eval s 
                f (p1,d1)(p2,d2) = (p1 + p2, d1 + d2)
                (prefijos, r) = scanS f (0,0) tuplas
                incorrectos = filterS (\(p,d) -> p < 0 || d < 0) (appendS prefijos (singletonS r)) 
            in 
                lengthS incorrectos == 0
    

