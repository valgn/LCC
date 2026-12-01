import Seq 
import qualified Data.List as Set
import Par 

data Bit = Zero | One deriving Eq
type Vertex = Int -- representado por su posici ́on en la matriz
type Graph = [[Bit ]]

neighbours :: Graph -> Vertex -> [Vertex]
neighbours [] _ = []
neighbours matriz vdes = let 
                            fila = matriz !! vdes 
                            contar :: [Bit] -> Vertex -> [Vertex]
                            contar (v:vs) n = if v == One then n : (contar vs (n+1))
                                              else contar vs (n+1)
                        in 
                            contar fila 0 
delEdge :: Graph -> (Vertex, Vertex) -> Graph
delEdge [] _ = []
delEdge matriz@(fila:filas) (v,w) = aux matriz (v,w) 0 0
                        where 
                            aux [] _ _ _ = []
                            aux (fila:filas) (v,w) i j | i == v = let 
                                                                    aux2 [] _ = []
                                                                    aux2 (x:xs) j = if j == w then Zero : xs else (x : aux2 xs (j+1)) 
                                                                  in (aux2 fila 0 : aux filas (v,w) (i+1) j)        
                                                       | i == w = let
                                                                    aux2 [] _ = []
                                                                    aux2 (x:xs) j = if j == v then Zero : xs else (x : aux2 xs (j+1)) 
                                                                  in (aux2 fila 0 : aux filas (v,w) (i+1) j)                                                       
                                                       | otherwise = fila : (aux filas (v,w) (i+1) j) 



inverso :: Graph -> Graph
inverso [] = []
inverso filas = [[if bit == Zero then One else Zero | bit <- f] | f <- filas]

global :: Float 
global = 115

ventas :: Seq s => s Float -> (s Float, Float )
ventas seq | n == 0 = (emptyS, -1)
           | lengthS filtrados == 0 = (emptyS, -1)
           | otherwise = (compras, minimaCompra)
        where 
            n = lengthS seq 
            -- Sumas previas 
            (acumulado, total) = scanS (+) 0 seq 
            tuplas = tabulateS funcion n 
            funcion i = let 
                            i_v = nthS seq i 
                            i_acum = nthS acumulado i 
                        in 
                            (i_v, i_acum, i)
            predicado (v, acum, i) | i == 0 = v > global 
                                   | otherwise = v > (acum / fromIntegral i) && v > global 
            filtrados = filterS predicado tuplas
            compras = mapS (\(v, _, _) -> v) filtrados
            minimaCompra = reduceS min (nthS compras 0) compras



data Cadena = E | L Char | N Cadena Cadena deriving Show

s :: Cadena
-- s es un palindromo que dice reconocer
s = N (N (L 'r') (N (L 'e') (L 'c'))) (N (N (L 'o') (L 'n')) (N (L 'o') (N (L 'c') (N (L 'e') (L 'r')))))

inorder E acc = acc 
inorder (L a) acc = a : acc 
inorder (N izq der) acc = inorder izq (inorder der acc)

palindromo :: Cadena -> Bool 
palindromo E = True 
palindromo (L _) = True 
palindromo t@(N izq der) = let (inOr, postOr) = (inorder t []) ||| (postorder t []) in inOr == postOr
                        where 
                            postorder E acc = acc 
                            postorder (L a) acc = a : acc 
                            postorder (N izq der) acc = postorder der (postorder izq acc)

abecedario :: Int -> Char
abecedario i = "abcdefghijklmnopqrstuvwxyz" !! (i - 1)

crear :: Int -> (Int -> Char) -> Cadena
crear n f = (N (L '*') (N (crearAux n f 1) (L '*')))
        where 
            crearAux :: Int -> (Int -> Char) -> Int -> Cadena 
            crearAux n f idx | n <= 0 = E
                             | n == 1 = (L (f idx))
                             | otherwise = let 
                                            m = n `div` 2
                                            (izq,der) = (crearAux m f idx) ||| (crearAux (n-m) f (idx + m)) 
                                           in (N izq der)             
            