
type Interval = (Int, Int)

data ITree = E | N (ITree) Interval (ITree) deriving Show

t :: ITree
t = N (N E (1,3) E) (5,7) (N E (10, 12) (N E (14, 15) E))
t2 :: ITree
t2 = (N E (10, 12) (N E (14, 15) E))

right (N _ inter E)     = snd inter 
right (N izq inter der) = right der




isIT :: ITree -> Bool
isIT E = True
isIT (N izq (a,b) der) = (a <= b) && (checkL a izq) && (checkR b der) && (isIT izq) && (isIT der)
                    where
                        checkL a E = True
                        checkL a (N izq (x,y) der) = y < (a-1) && checkL x izq
                        checkR b E = True
                        checkR b (N izq (x,y) der) = (b+1) < x && checkR y der
-- La recurrencia para la funcion isIT es una comparacion c1 como costo local, el problema se subdivide en 2 con la cantidad de nodos/2
-- a esto se le suma el costo de la funcion checkL izq y checkR der
-- Las cuales hacer una comparacion local y llamados recursivos hacia la izquierda y derecha respectivamente
-- La recurrencia de isIT esta dada por T(n) = c1 + 2T(n/2) + (c2 + T(h_izq) + T(h_der)) donde h_izq la altura izq, h_der altura derecha

splitMax :: ITree -> (Interval, ITree)
splitMax (N izq inter E)     = (inter, izq)
splitMax (N izq inter der) = let
                                (res, recurs) = splitMax der
                            in
                                (res, (N izq inter recurs))



merge :: ITree -> ITree -> ITree
merge l E = l
merge E r = r
merge l r = let
                (maxL, resto) = splitMax l
            in
                (N resto maxL r)


delElem :: ITree -> Int -> ITree
delElem E _ = E
delElem (N izq (a,b) der) valor | valor > b = (N izq (a,b) (delElem der valor))
                                | valor < a = (N (delElem izq valor) (a,b) der)
                                | a == valor && valor == b = E
                                | a < valor && valor < b  = merge (N izq (a,valor-1) E)(N E (valor+1,b) der)
                                | a == valor && valor < b = (N izq (a+1, b) der)
                                | otherwise = (N izq (a, b-1) der)