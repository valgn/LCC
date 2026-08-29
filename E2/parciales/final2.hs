import Seq 
import Par 
data BTree a = E | L a | N Int (BTree a)(BTree a)


size :: BTree a -> Int
size E = 0
size (L a) = 1 
size (N s _ _) = s 

mapIndexAux :: (a -> Int -> b) -> BTree a ->  Int -> BTree b
mapIndexAux _ E _ = E 
mapIndexAux f (L a) idx = (L (f a idx))
mapIndexAux f (N s izq der) idx = (N s mapeadoIzq mapeadoDer)
                                where 
                                    (mapeadoIzq, mapeadoDer) = mapIndexAux f izq idx ||| mapIndexAux f der (idx + size izq)

mapIndex :: (a -> Int -> b) -> BTree a -> BTree b
mapIndex f arbol = mapIndexAux f arbol 0

fromSlowAux :: Int -> Int -> BTree Int
fromSlowAux n 0 = E 
fromSlowAux n 1 = (L n)
fromSlowAux n m = let 
                    mitad = m `div` 2
                    (llamadaIzq, llamadaDer) = fromSlowAux n mitad  ||| fromSlowAux n (m - mitad)
                in 
                    (N m llamadaIzq llamadaDer)


fromSlow :: Int -> Int -> Int -> BTree Int
fromSlow n m k = let 
                    arbol = fromSlowAux n m
                in 
                    mapIndex (\val idx -> val + (idx `div` k)) arbol

type Pesos = Int 
type Hora = Int 

alarma :: Seq s => s (Pesos, Hora) -> Pesos -> Maybe Hora 
alarma ventas valor 
    | lengthS filtrado == 0 = Nothing
    | otherwise             = Just (snd (nthS filtrado 0))
  where 
    n = lengthS ventas 
    montos = mapS fst ventas 
    (acumulados, _) = scanS (+) 0 montos 

    funcion i = let 
                    (venta, hora) = nthS ventas i
                    acum = venta + nthS acumulados i 
                in 
                    (acum, hora)
                    
    pasado = tabulateS funcion n `asTypeOf` ventas
    filtrado = filterS (\(costo, _) -> costo >= valor) pasado