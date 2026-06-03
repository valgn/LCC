
-- INTEGRANTES: Valentino Dominguez, Bruno Minighin, Jeronimo Delorenzi
import Data.List

data NdTree p = Node (NdTree p) p (NdTree p) Int | Empty deriving (Eq, Ord, Show)

newtype Punto2d = P2d (Double, Double) deriving (Eq, Show)
newtype Punto3d = P3d (Double, Double, Double) deriving (Eq, Show)


--- Definicion de la clase Punto, cada punto definido debe contar con estas funciones definidas
class Punto p where
  dimension :: p -> Int -- devuelve el número de coordenadas de un punto
  coord :: Int -> p -> Double -- devuelve la coordenada k-ésima de un punto (comenzando de 0)

  -- a) calcula la distancia entre dos puntos p = (x0,...,xn) y q = (y0,...,yn)
  dist :: p -> p -> Double -- calcula la distasncia entre dos puntos
  dist p1 p2 = sqrt (distAux (dimension p1) 0 p1 p2)
    where
      distAux :: Int -> Int -> p -> p  -> Double
      distAux dim i p1 p2 | i == (dim-1)  = (coord i p1 - coord i p2)^2
                          | otherwise = (coord i p1 - coord i p2)^2 + distAux dim (i+1) p1 p2
  
-----------------------------------------------------------------------------

--- Instacia: Puntos 2D
instance Punto Punto2d where
  dimension :: Punto2d -> Int
  dimension _ = 2

  coord :: Int -> Punto2d -> Double
  coord 0 (P2d (x, _)) = x
  coord 1 (P2d (_, y)) = y
-----------------------------------------------------------------------------

--- Instancia: Punto 3d
instance Punto Punto3d where
  dimension :: Punto3d -> Int
  dimension _ = 3
  
  coord :: Int -> Punto3d -> Double
  coord 0 (P3d (x, _, _)) = x
  coord 1 (P3d (_, y, _)) = y
  coord 2 (P3d (_, _, z)) = z
-----------------------------------------------------------------------------

--- Tipo de rectangulo
type Rect = (Punto2d, Punto2d)



-----------------------------------------------------------------------------
--- FUNCIÓN PRIVADA PARA OBTENER LA MEDIANA, LA PRIMERA Y SEGUNDA MITAD DE LA LISTA USANDO A LA MEDIANA COMO PUNTO DE INFLEXION
--- Mediante una lista de puntos, obtenemos la mediana y su sublista izquierda y derecha (usando la mediana como inicio y final)
mediana :: Punto p => Int -> [p] -> ([p], p, [p])
mediana eje p = (menoresEq, m, mayores)
              where 
                l = length p `div` 2
                (primeraMitad, m:segundaMitad) = splitAt l p
                valorMedio = coord eje m
                listWoMid = primeraMitad++segundaMitad
                menoresEq = [punto | punto <- listWoMid, coord eje punto <= valorMedio]
                mayores = [punto | punto <- listWoMid, coord eje punto > valorMedio]

--- FUNCIÓN PRIVADA PARA PASAR DE LISTA DE PUNTOS A UN NDTREE.
--- Toma una lista de puntos, el nivel en el que estamos y la dimension (constante)
fromListAux :: Punto p => [p] -> Int -> Int -> NdTree p
fromListAux [] _ _ = Empty
fromListAux puntos lvl dim = Node (fromListAux izq (lvl+1) dim) mid (fromListAux der (lvl+1) dim) eje
                              where 
                                eje = mod lvl dim
                                spuntos = sortOn (coord eje) puntos
                                (izq, mid, der) = mediana eje spuntos

--- FUNCIÓN PUBLICA PARA PASAR DE LISTA DE PUNTOS A NDTREE
--- Toma una lista de Puntos y devuelve un NDTree
fromList :: Punto p => [p] -> NdTree p
fromList [] = Empty
fromList puntos = fromListAux puntos 0 (dimension (head puntos))


-----------------------------------------------------------------------------
--- FUNCIÓN PRIVADA PARA INSERTAR UN PUNTO EN UN NDTREE, TOMA EL PUNTO A INSERTAR, EL NIVEL EN EL QUE ESTAMOS Y EL ARBOL EN EL QUE QUEREMOS INSERTAR
--- Devuelve el nuevo arbol con el punto insertado
insertarAux :: Punto p => p -> Int -> NdTree p -> NdTree p
insertarAux punto lvl Empty = Node Empty punto Empty (mod lvl (dimension punto))
insertarAux punto lvl (Node izq md der eje) | coord eje punto <= coord eje md   = (Node (insertarAux punto (lvl+1) izq) md der eje)
                                            | otherwise                         = (Node izq md (insertarAux punto (lvl+1) der) eje)

--- FUNCIÓN PUBLICA PARA INSERTAR UN PUNTO EN UN NDTREE, TOMA EL PUNTO A INSERTAR Y EL ARBOL EN EL QUE QUEREMOS INSERTAR
--- Devuelve el nuevo arbol con el punto insertado
insertar :: Punto p => p -> NdTree p -> NdTree p
insertar punto arbol = insertarAux punto 0 arbol


-----------------------------------------------------------------------------
--- FUNCIÓN PRIVADA PARA CALCULAR EL MAXIMO ENTRE DOS PUNTOS CON RESPECTO AL EJE DADO
maxCord :: Punto p => Int -> p -> p -> p
maxCord eje p1 p2  | (coord eje p1) < (coord eje p2) = p2
                      | otherwise = p1

--- FUNCIÓN PRIVADA PARA CALCULAR EL MÍNIMO ENTRE DOS PUNTOS CON RESPECTO AL EJE DADO.
minCord :: Punto p => Int -> p -> p -> p
minCord eje p1 p2  | (coord eje p1) > (coord eje p2) = p2
                      | otherwise = p1

--- FUNCIÓN PRIVADA QUE BUSCA EL MÁXIMO DE UN ARBOL DADO.
buscarMax :: (Eq p, Punto p) => NdTree p -> Int -> p
buscarMax (Node Empty md Empty _) _ = md
buscarMax (Node izq md der eje) ejeImp
  -- Si el eje actual coincide con el que usamos de comparacion, por el invariante, el maximo estara en el subarbol derecho
  | ejeImp == eje   = case der of
                        Empty -> md
                        _     -> maxCord ejeImp md (buscarMax der ejeImp)
  -- Si el eje no coincide, se exploran ambas ramas, ya que el maximo se puede encontrar en ambas.                       
  | otherwise       = maxCord ejeImp md (maxCord ejeImp (buscarMax der ejeImp) (buscarMax izq ejeImp))

--- FUNCIÓN PRIVADA QUE BUSCA EL MÍNIMO DE UN ARBOL DADO.
buscarMin :: (Eq p, Punto p) => NdTree p -> Int -> p
buscarMin (Node Empty md Empty _) _ = md
buscarMin (Node izq md der eje) ejeImp
  -- Si el eje actual coincide con el que usamos de comparacion, por el invariante, el minimo estara en el subarbol izquierdo
  | ejeImp == eje   = case izq of
                        Empty -> md
                        _     -> minCord ejeImp md (buscarMin izq ejeImp)
  -- Si el eje no coincide, se exploran ambas ramas, ya que el minimo se puede encontrar en ambas. 
  | otherwise       = minCord ejeImp md (minCord ejeImp (buscarMin der ejeImp) (buscarMin izq ejeImp))

--- FUNCIÓN PRIVADA QUE SE ENCARGA DE DIVIDIR EL CASO DE ELIMINACIÓN DE UN NODO CON DOS HIJOS EN DOS CASOS, DEPENDIENDO 
--- DE SI EL SUBÁRBOL DERECHO ES EMPTY O NO. SI EL SUBÁRBOL DERECHO ES EMPTY, EL SUCESOR SERÁ EL MÁXIMO DEL SUBÁRBOL 
--- IZQUIERDO, Y SI NO LO ES, EL SUCESOR SERÁ EL MÍNIMO DEL SUBÁRBOL DERECHO.
hardCase :: (Eq p, Punto p) => NdTree p -> p -> NdTree p
hardCase (Node izq m Empty eje) punto = let sucesor = buscarMax izq eje
                                        in (Node (eliminar sucesor izq) sucesor Empty eje)   
                                                                      
hardCase (Node izq m der eje) punto   = let sucesor = buscarMin der eje
                                        in (Node izq sucesor (eliminar sucesor der) eje)

--- FUNCION PUBLICA PARA ELIMINAR UN PUNTO DESEADO EN UN NDTREE
--- Si el punto es una hoja, simplemente la borramos, si no, hardcase se encarga de la logica de eliminar un nodo que tenga hijo/s
eliminar :: (Eq p, Punto p) => p -> NdTree p -> NdTree p
eliminar _ Empty = Empty
eliminar punto tree@(Node Empty m Empty eje)  
                    | punto == m  = Empty
                    | otherwise   = tree
eliminar punto (Node izq m der eje)  
    | punto == m = hardCase (Node izq m der eje) punto
    | coord eje punto <= coord eje m = (Node (eliminar punto izq) m der eje)
    | otherwise = (Node izq m (eliminar punto der) eje)
-----------------------------------------------------------------------------


-----------------------------------------------------------------------------
--- FUNCION PRIVADA QUE ORDENA LOS PUNTOS DE UN RECTANGULO
--- Toma un rectangulo y devuelve una 4-upla con las coordenadas ordenadas de la forma (x1,y1,x2,y2) donde 
--- x1 <= x2, y1 <= y2
ordenarRect :: Rect -> (Double, Double, Double, Double)
ordenarRect (P2d (x1, y1), P2d (x2, y2)) = (min x1 x2, min y1 y2, max x1 x2, max y1 y2)

--- FUNCION PUBLICA QUE DETERMINA SI UN PUNTO PERTENECE A UN RECTANGULO EN EL PLANO
--- Funcion que determina si un punto dado pertenece a un rectangulo
inRegion :: Punto2d -> Rect -> Bool
inRegion p r  = coord 0 p >= x1 && coord 0 p <= x2 && coord 1 p >= y1 && coord 1 p <= y2
                  where (x1, y1, x2, y2) = ordenarRect r

--- FUNCION PRIVADA QUE DADO UN CONJUNTO DE PUNTOS (CONJUNTO REPRESENTADO POR UN ARBOL) Y UN RECTANGULO (REPRESENTADO POR UNA 4-UPLA),
--- RETORNA EN FORMA DE LISTA LOS PUNTOS, AQUELLOS QUE ESTAN CONTENIDOS EN EL MISMO.
ortogonalSearchAux :: NdTree Punto2d -> (Double, Double, Double, Double) -> [Punto2d]
ortogonalSearchAux Empty _ = []
ortogonalSearchAux (Node izq punto der eje) rect@(x1,y1,x2,y2)
    --- Si el punto es frontera, lo agregamos a la lista y buscamos en el lado que corresponda
    | eje == 0 && isInReg && x2 == coord 0 punto = (punto : buscarIzq) 
    | eje == 1 && isInReg && y2 == coord 1 punto = (punto : buscarIzq)

    --- Si el punto esta en el rectangulo y no es frontera, lo agregamos a la lista y seguimos buscando en ambos lados
    | isInReg = punto : (buscarIzq ++ buscarDer)

    --- Gracias al invariante del NdTree, podemos podar las ramas que no nos interesan (con respecto al eje x = 0). 
    --- (No van a existir puntos en esas ramas que pertenezcan al rectangulo).
    | eje == 0 && coord 0 punto < x1  = buscarDer
    | eje == 0 && coord 0 punto >= x2 = buscarIzq
    | eje == 0                        = buscarIzq ++ buscarDer -- Linea para asegurar que no vayamos al caso y = 1

    --- Analogamente para el eje y = 1
    | coord 1 punto < y1  = buscarDer
    | coord 1 punto >= y2 = buscarIzq

    --- Buscamos en ambos lados ya que no tenemos informacion suficiente.
    | otherwise = buscarIzq ++ buscarDer

        where 
          isInReg = inRegion punto (P2d (x1,y1), P2d (x2,y2))
          buscarDer = ortogonalSearchAux der rect
          buscarIzq = ortogonalSearchAux izq rect

--- FUNCION PUBLICA QUE DADO UN CONJUNTO DE PUNTOS (CONJUNTO REPRESENTADO POR UN ARBOL) Y UN RECTANGULO, RETORNA EN FORMA DE LISTA LOS PUNTOS
--- PERTENECIENTES AL RECTANGULO 
ortogonalSearch :: NdTree Punto2d -> Rect -> [Punto2d]
ortogonalSearch tree rect = ortogonalSearchAux tree (ordenarRect rect)


-- INTEGRANTES: Valentino Dominguez, Bruno Minighin, Jeronimo Delorenzi