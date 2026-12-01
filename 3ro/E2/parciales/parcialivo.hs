data Skew a = E | N a (Skew a) (Skew a) deriving (Eq, Show)

isHeap :: Ord a => Skew a-> Bool
isHeap E = True
isHeap (N a E E) = True
isHeap (N a (N vi _ _) E) = a <= vi
isHeap (N a E (N vd _ _)) = a <= vd
isHeap (N a t1@(N vi _ _) t2@(N vd _ _)) = a <= vi && a <= vd && isHeap t1 && isHeap t2

merge :: Ord a => Skew a-> Skew a-> Skew a
merge E arbol = arbol
merge arbol E = arbol
merge t1@(N v1 l1 r1) t2@(N v2 l2 r2) | v1 < v2 = (N v1 (merge r1 t2) l1) 
                                      | otherwise = (N v2 (merge r2 t1) l2)


insert :: (Ord a) => a -> Skew a -> Skew a
insert a E = (N a E E)
insert a heap = merge (N a E E) heap

deleteMin :: Ord a => Skew a -> Skew a
deleteMin (N a izq der) = merge izq der

mapH :: [a] -> [Skew a]
mapH [] = []
mapH (x:xs) = (N x E E) : mapH xs

fromList :: Ord a => [a] -> Skew a
fromList lista = foldr merge E (mapH lista)

divide :: [a] -> ([a], [a])
divide [] = ([], [])
divide l = splitAt ((length l) `div` 2) l

fromList2 :: Ord a => [a] -> Skew a
fromList2 [] = E
fromList2 [a] = (N a E E)
fromList2 lista = merge (fromList2 prim) (fromList2 seg)
                 where (prim, seg) = divide lista
