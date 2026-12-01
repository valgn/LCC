import qualified GHC.TypeLits as P
data BST a = E | N (BST a) a (BST a) deriving Show
-- El invariante que debe cumplir un BST es que para cada valor almacenado en un nodo, sus nodos correspondientes al hijo izquierdo contiene
-- valores menores o iguales que el valor raiz. Por otro lado, su hijo derecho con sus subniveles contienen valores mayores al raiz

-- Crear arbol binario de busqueda para probar funciones
t1 :: BST Int
t1 = N (N (N E 1 E) 2 (N E 3 E)) 4 (N (N E 5 E) 6 (N E 7 E))

minumumT :: BST a -> Maybe a
minumumT E = Nothing
minumumT t@(N E v _) = Just v
minumumT (N izq _ _) = minumumT izq


delete :: Ord a => a -> BST a -> BST a 
delete _ E = E
delete v (N E a E) = if v == a then E else (N E a E)
delete v (N izq a der) | v < a     =  N (delete v izq) a der 
                       | v > a     =  N izq a (delete v der) 
                       | otherwise = eliminarRaiz izq der 
                    where 
                        eliminarRaiz izq E   = izq 
                        eliminarRaiz E der   = der 
                        eliminarRaiz izq der = N izq m (delete m der)
                                            where Just m = minumumT der

type Tabla key val = BST (key, val)

insert :: Ord key => (val -> val -> val) -> Tabla key val -> (key, val) -> Tabla key val
insert f E (k,v) = N E (k,v) E
insert f (N izq (q,w) der) (k,v) = case compare k q of 
                                    LT -> N (insert f izq (k,v)) (q,w) der 
                                    GT -> N izq (q,w) (insert f der (k,v))
                                    EQ -> N izq (k, f v w) der 

{- Probar por induccion estructural que si t es un BST entonces para todo f y x, insert f t x tambien lo es
Sea f una funcion cualquiera (val -> val -> val), (key,val) = x 
Sea t :: Tabla tal que t = E, veamos si cumple con la propiedad P. 
Como t = E, t cumple con el invariante BST trivialmente.
insert f E x = N E x E. Como insert se evalua a una hoja, sigue cumpliendo que es BST. 
Concluimos que P(E) vale.

Paso inductivo: Sea t :: Tabla tal que t = N (BST (k,v)) (k,v) (BST (k,v)) = N izq (k,v) der
Supongamos que insert f izq x -> BST y que insert f der x -> BST - Hipotesis Inductiva
Veamos si se cumple P(t). Supongamos la precondicion de que t es BST. 
insert f t x = insert f (N izq (q,w) der) (k,v) - {def t, def x}
Se bifurca la prueba en casos - {def case of}
1 ) = N (insert f izq (k,v)) (q,w) der - {LT}. Por hipotesis inductiva, insert f izq (k,v) es BST, además, como previamente izq cumplia de ser BST
Las claves de izq eran <= q. Por lo tanto sigue cumpliendose el invariante.
2 ) = N izq (q,w) (insert f der (k,v)) - {GT}. Por hipotesis inductiva, insert f der (k,v) es BST. Como previamente der ya era BST, para toda clave
perteneciente al arbol der, sabemos que es mayor a la clave de la raiz de t. Por lo tanto sigue cumpliendose el invariante.
3 ) = N izq (k, f v w) der - {EQ}. Como izq, der BST y por def de compare en las claves se evaluo el caso EQ, no se viola el invariante.
Concluimos que P(t) vale.

Por induccion estructural, para todo t :: Tabla, f tal que (val -> val -> val) y x = (k,v). Se demuestra que:
Si t es BST, entonces insert f t x es BST


-}