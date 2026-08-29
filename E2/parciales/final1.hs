import Seq 
import Par 
import ListSeq

data Art = Ropa | Celulares | Peliculas

aumentos :: Seq s => s (Art, Int) -> (Art, Int)
aumentos seq_aument 
    | lengthS seq_aument == 0 = error "Secuencia vacia"
    | otherwise               = maxE cmp recoleccion 
  where 
    -- 1. Agrupar precios por articulo en s (Art, s Int)
    coleccion = collect seq_aument
    
    -- 2. Funcion para contar P_{i+1} > P_i en O(log n)
    contarAumentos precios = 
        let k = lengthS precios
        in if k < 2 then 0 
           else let saltos = tabulateS (\i -> if nthS precios (i+1) > nthS precios i then 1 else 0) (k - 1) `asTypeOf` precios
                in reduceS (+) 0 saltos
    
    -- 3. Mapear cada articulo con su cantidad real de aumentos
    fn (art, precios) = (art, contarAumentos precios)
    recoleccion = mapS fn coleccion
    
    -- 4. Operador para maxE: solo compara el segundo elemento de la tupla (Int)
    cmp (_, cant1) (_, cant2) = compare cant1 cant2

                        
type Name = String
data DirTree a = Dir Name [DirTree a ] {- nombre de un directorio y su contenido -}| File Name a deriving (Eq, Show)
type Path = [String]

carpetas :: [DirTree String]
carpetas = [Dir "home" 
                [Dir "luis" 
                    [File "Carta.txt" "xxx"], 
                Dir "Pedro" [ ]
                ], 
            Dir "mnt" [ ]
            ]


dirtree = Dir "/" 
            [Dir "home" 
                [
                Dir "luis" [File "Carta.txt" "xxx"], 
                Dir "Pedro" [ ]
                ], 
            Dir "mnt" [ ]
            ]

names :: [DirTree a] -> [Name]
names [] = []
names (Dir n _:rest) = n : names rest
names (File n _:rest) = n : names rest

nameOf (File n _) = n 
nameOf (Dir n _) = n
 
mkDir :: Path -> Name -> DirTree a -> DirTree a
mkDir path name dir = mkdir ("/" : path) name dir


mdkir :: Path -> Name -> DirTree a -> DirTree a
mdkir [x] newName d@(Dir raiz ts)    | x == raiz = if newName `elem` (names ts) then d 
                                                else Dir raiz (Dir newName []:ts)
mkdir :: Path -> Name -> DirTree a -> DirTree a
mkdir (x:xs) newName d@(Dir raiz ts) | x == raiz = Dir raiz (map f ts)
                                        where 
                                            target = head xs
                                            f t = if nameOf t == target then mkdir xs newName t else t
mkdir _ _ t = t

ls :: Path -> DirTree a -> [Name]
ls p t = ls ("/" : p) t

lsAux :: Path -> DirTree a -> [Name]
lsAux [x] (Dir raiz ts)    | x == raiz = names ts
lsAux (x:xs) (Dir raiz ts) | x == raiz = case filter(\t -> nameOf t == head xs) ts of 
                                            [directorio] -> lsAux xs directorio
                                            _ -> []

