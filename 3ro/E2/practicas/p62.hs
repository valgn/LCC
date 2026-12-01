data T a = E | N (T a) a (T a) deriving Show
altura :: T a -> Int
altura E = 0
altura (N l x r ) = 1 + ((altura l) `max` (altura r ))

-- Crear un arbol para probar combinar
t :: T Int
t = N E 1 (N E 2 (N E 2 (N E 2 (N E 2 (N E 2 (N E 2 E))))))
-- Crear un arbol para probar combinar
t2 :: T Int
t2 = N (N E 4 E) 5 E

a = combinar t t2

combinar :: T a -> T a -> T a
combinar E t = t
combinar t E = t
combinar (N izq v der) arbol = (N (combinar izq der ) v arbol)

check :: T a -> T a -> T a -> Bool
check t1 t2 t1t2 = altura t1t2 <= 1 + altura t1 `max` altura t2

filterT :: (a -> Bool) -> T a -> T a
filterT p E = E
filterT p (N izq a der) | p a = (N (filterT p izq) a (filterT p der))
                        | otherwise = combinar (filterT p izq) (filterT p der)

-- Crear arbol grande para probar quicksortT
t3 :: T Int
t3 = N (N (N E 3 E) 1 (N E 4 E)) 7 (N (N E 5 E) 6 (N E 7 E))

quicksortT :: T Int -> T Int
quicksortT E = E
quicksortT t1@(N izq valor der) = (N (quicksortT menores) valor (quicksortT mayores))
                                where arbol2 = combinar izq der
                                      menores = filterT (<= valor) arbol2
                                      mayores = filterT (> valor)  arbol2
treetoList E = []
treetoList (N izq valor der) = treetoList izq ++ [valor] ++ treetoList der