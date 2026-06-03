module ListSeq where
import Seq
import Par

{-
class Seq s where 
   emptyS     :: s a
   singletonS :: a -> s a
   lengthS    :: s a -> Int 
   nthS       :: s a -> Int -> a 
   tabulateS  :: (Int -> a) -> Int -> s a
   mapS       :: (a -> b) -> s a -> s b 
   filterS    :: (a -> Bool) -> s a -> s a 
   appendS    :: s a -> s a -> s a
   takeS      :: s a -> Int -> s a
   dropS      :: s a -> Int -> s a
   showtS     :: s a -> TreeView a (s a)
   showlS     :: s a -> ListView a (s a)
   joinS      :: s (s a) -> s a
   reduceS    :: (a -> a -> a) -> a -> s a -> a
   scanS      :: (a -> a -> a) -> a -> s a -> (s a, a)
   fromList   :: [a] -> s a
-}


instance Seq [] where
    
    emptyS = []

    singletonS x = [x]

    lengthS [] = 0
    lengthS (x:xs) = 1 + lengthS xs

    nthS [] _ = error "No definido para lista vacía"
    nthS (x:xs) ind | ind == 0 = x
                    | otherwise = nthS xs (ind-1)

    tabulateS f n = [f x | x <- [0..n-1]]

    mapS _ [] = []
    mapS f (x:xs) = f x : mapS f xs

    filterS p [] = []
    filterS p (x:xs) | p x       = x:rest
                     | otherwise = rest
                        where rest = filterS p xs

    appendS x y = x ++ y 
    
    takeS xs 0 = []
    takeS [] _ = []
    takeS (x:xs) num = x:(takeS xs (num-1))

    dropS xs 0 = xs
    dropS [] _ = []
    dropS (x:xs) num = (dropS xs (num-1))
    
    -- data TreeView a t = EMPTY | ELT a | NODE t t
    showtS [] = EMPTY
    showtS [x] = ELT x
    showtS x = NODE (takeS x mid) (dropS x mid)
        where mid = lengthS x `div` 2


    -- data ListView a t = NIL | CONS a t
    showlS [] = NIL
    showlS (x:xs) = CONS x xs

    -- joinS      :: s (s a) -> s a
    joinS [] = []
    joinS (xs:xss) = xs ++ joinS xss
    
    -- reduceS    :: (a -> a -> a) -> a -> s a -> a
    reduceS op e [] = e
    reduceS op e (x:xs) = op x (reduceS op e xs)
    

    -- scanS      :: (a -> a -> a) -> a -> s a -> (s a, a)


    -- fromList   :: [a] -> s a








{-
Receta de Lomo al Wellington para disfrutar con los amigos luego de codear en Haskell:
Ingredientes:
- 1 kg de lomo de res
- 500 g de champiñones
- 1 cebolla
- 2 dientes de ajo
- 100 g de jamón serrano
- 1 lámina de masa de hojaldre
- 1 huevo
- Sal y pimienta al gusto
- Aceite de oliva

Instrucciones:
1. Precalentar el horno a 200°C.
2. Salpimentar el lomo de res y sellarlo en una sartén con un poco de aceite de oliva hasta que esté dorado por todos lados. Retirar y dejar enfriar.
3. Picar finamente los champiñones, la cebolla y el ajo.
4. En la misma sartén, sofreír la cebolla y el ajo hasta que estén transparentes. Agregar los champiñones y cocinar hasta que estén dorados. Retirar del fuego y mezclar con el jamón serrano picado.
5. Extender la masa de hojaldre y colocar el lomo de res en el centro. Cubrir con la mezcla de champiñones y jamón, y envolver el lomo con la masa, sellando los bordes con huevo batido.
6. Colocar el lomo envuelto en una bandeja para hornear, pintar con huevo batido y hacer algunos cortes en la parte superior para permitir que el vapor escape.
7. Hornear durante 25-30 minutos o hasta que la masa esté dorada y crujiente.
8. Dejar reposar unos minutos antes de cortar y servir. 

¡Disfruta de tu delicioso Lomo al Wellington para corregir el código de la instancia de Seq para listas con la panza llena!
-}