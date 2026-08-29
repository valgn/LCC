import Seq 
import ListSeq
{-
tad Matriz (V: OrderedSet) where
    import Bool, Nat, Pares

    elem i j (new n m v)   = v
    elem i j (set a b v m) = if i == a && j == b then v else elem i j m

    dimension (new n m v) = (n,m)
    dimension (set a b v m) = dimension m

    transpose (new n m v) = new m n v
    transpose (set a b v m) = set b a v (transpose m)
-}

type Vector a = [a]
type Matriz a = [Vector a]

m :: Matriz Int
m = [[1,2,3] , 
    [4,5,6], 
    [7,8,9]]

elemM :: Int -> Int -> Matriz a -> a
elemM i j matriz = let fila = matriz !! i 
                  in fila !! j

dimension :: Matriz a  -> (Int, Int)
dimension matriz@(fila:filas) = (length matriz, length fila)

fila :: Int -> Matriz a -> Vector a
fila i matriz = matriz !! i

columna :: Int -> Matriz a -> Vector a 
columna _ [] = []
columna j (fila:filas) = (fila !! j) : columna j filas 

transpose :: Matriz a -> Matriz a 
transpose matriz@(fila:filas) = aux matriz 0 
                            where 
                                aux matriz i = let
                                                (n,m) = dimension matriz 
                                               in 
                                                if i == m then [] else columna i matriz : aux matriz (i+1)

type Fecha = (Int, Int, Int)

pagarDeuda :: Seq s => s (Float, Fecha) -> Float -> Maybe Fecha
pagarDeuda seq x | n <= 0 = Nothing 
                 | m <= 0 = Nothing
                 | otherwise = Just (snd(nthS filtrado (m-1)))
                where 
                    n = lengthS seq 
                    (sumas, _) = scanS (\(f1,f2)(t1,t2) -> (f1+t1, t2)) (0, (0,0,0)) seq 
                    filtrado = filterS (\(interes, fecha) -> interes <= x) sumas 
                    m = lengthS filtrado

data Tree a = E | L a | N (Tree a) (Tree a) deriving Show


joinT E t = t
joinT t E = t 
joinT t1 t2 = N t1 t2

t :: Tree Int 
t = (N (L 1) (N (L 2) (L 3)))

-- funciion replicate
replicateT :: Int -> a -> Tree a
replicateT n x | n <= 0 = E
               | n == 1 = L x
                | otherwise = N (replicateT (n `div` 2) x) (replicateT (n - n `div` 2) x)

concatMapt :: (a -> Tree b) -> Tree a -> Tree b
concatMapt f E = E 
concatMapt f (L a) = f a 
concatMapt f (N izq der) = joinT l r 
                    where 
                        l = concatMapt f izq
                        r = concatMapt f der 