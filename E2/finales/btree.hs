data BTree a = E | L a | N Int (BTree a)(BTree a) deriving Show

-- Crear funcion toList para convertir un arbol binario en una lista de elementos
toList :: BTree a -> [a] -> [a]
toList E acc = acc
toList (L a) acc = a : acc
toList (N s izq der) acc = toList izq (toList der acc)



size E = 0
size (L a) = 1 
size (N s _ _) = s 

joinT t E = t
joinT E t = t
joinT t1 t2 = N (size t1 + size t2) t1 t2 

aux :: (a -> Int -> b) -> BTree a -> Int -> BTree b 
aux  _ E _ = E 
aux f (L a) idx = L (f a idx)
aux f (N s izq der) idx =  joinT l r 
                    where 
                        l = aux f izq idx 
                        r = aux f der (size izq + idx)

mapIndex :: (a -> Int -> b) -> BTree a -> BTree b 
mapIndex f arbol = aux f arbol 0 

crearArbol _ 0 = E 
crearArbol n 1 = L n 
crearArbol n m = N m l r
            where 
                mitad = m `div` 2 
                l = crearArbol n mitad 
                r = crearArbol n (m - mitad)

fromSlow :: Int -> Int -> Int -> BTree Int 
fromSlow n m k = mapIndex (\val idx -> val + (idx `div` k)) arbol 
            where 
                arbol = crearArbol n m 