import Seq 
import ListSeq 
import GHC.Base (Multiplicity(One))

data Trie = E | N String [Trie]

t :: Trie
t = N "" [
                N "a" [
                    N "al" [
                        N "ala" [],
                        N "alla" []
                    ],
                    N "asi" []
                ],
                N "b" [
                    N "bis" []
                ],
                N "c" [
                    N "ce" [],
                    N "con" []
                ]
             ]

isPrefix :: String -> String -> Bool 
isPrefix [] s = True 
isPrefix s [] = False 
isPrefix (x:xs) (y:ys) = x == y && isPrefix xs ys 


inv2 :: Trie -> Bool
inv2 (N string []) = True
inv2 (N string l) = (all inv2 l) && (check string l)
                                where 
                                    check s [] = True 
                                    check s ((N sh _):h) = (isPrefix s sh) && (check s h)

notPrefix :: String -> [Trie] -> Bool 
notPrefix cad ((N s _):rest) = not(isPrefix cad s) && not(isPrefix s cad) && notPrefix cad rest 

inv3 :: Trie -> Bool 
inv3 (N s l) = (all inv3 l) && (check l)
                                where 
                                    check [] = True
                                    check ((N str h):hs) = notPrefix str hs && check hs 
    
isTrie :: Trie -> Bool
isTrie E = True 
isTrie t@(N s l) = s == "" && inv2 t && inv3 t

toList :: Trie -> [String]
toList E = []
toList n@(N s hs) = s : concatMap toList hs 

prefixes :: String -> Trie -> [String]
prefixes _ E = []
prefixes str h@(N s ns) | str == s = toList h
                        | isPrefix s str = concatMap (prefixes str) ns
                        | otherwise = []

coldWaveDays :: Seq s => s (Float, Float) -> Float -> Int 
coldWaveDays seq perc = let 
                        n = lengthS seq 
                        s_info = mapS f seq 
                        f (mx,mn) = let x = if mx <= perc then 1 else 0 in (x,x,x,1)
                        (s_rec) = reduceS g (0,0,0,0) s_info
                        g (m1,p1,s1,t1)(m2,p2,s2,t2) = let 
                                                        tnuevo = t1 + t2 
                                                        pnuevo = if p1 == t1 then p1 + p2 else p1 
                                                        snuevo = if s2 == t2 then s2 + s1 else s2 
                                                        mnuevo = max m1 (max m2 (s1 + p2))
                                                        in (mnuevo, pnuevo, snuevo, tnuevo)
                        fstT (a,_, _, _) = a
                        in 
                            if (fstT s_rec) >= 3 then (fstT s_rec) else 0
x :: Float
x = 50

ventas :: Seq s => s Float -> (s Float , Float)
ventas seq = let 
                n = lengthS seq 
                (acumulado, total) = scanS (+) 0 seq
                seq_info = tabulateS f n 
                f i = if i == 0 then nthS seq i 
                    else if nthS seq i > (nthS acumulado i) / (fromIntegral i) && nthS seq i > x then nthS seq i 
                        else 0 
                filtrado = filterS (\i -> i > 0) seq_info 
            in 
                if lengthS filtrado == 0 then (emptyS, -1) else (filtrado, reduceS min (fromIntegral (maxBound :: Int)) filtrado)
type Pesos = Int 
type Hora  = String
alarma :: Seq s => s (Pesos, Hora) -> Pesos -> Maybe Hora 
alarma seq p = let 
                n = lengthS seq
                (acumulado, total) = scanS suma (0, "") seq
                suma (p1,t1)(p2,t2) = (p1+p2, t2) 
                filtrado = filterS (\(pesos, hora) -> pesos >= p) acumulado
              in 
                if lengthS filtrado == 0 then Nothing else Just (snd(nthS filtrado 0)) 



entradas :: forall s.Seq s =>  s Int -> Float -> (Float, Int)
entradas seq entrada = let 
                            n = lengthS seq 
                            (acum, tot) = scanS (+) 0 seq 
                            f i = if i == 0 then (fromIntegral (nthS seq i), 0) 
                                  else if fromIntegral(nthS seq (i-1)) < (fromIntegral (nthS acum i) / (fromIntegral i)) then (fromIntegral (nthS seq i) / 2, nthS seq i) 
                                       else (fromIntegral( nthS seq i), 0)
                            tuplas :: s (Float,Int)
                            tuplas = tabulateS f n
                            descuentos = mapS snd tuplas 
                            ventas = mapS fst tuplas 
                        in 
                            ((reduceS (+) 0 ventas) * entrada, reduceS (+) 0 descuentos)

highestPrefix :: forall s.Seq s => s Float -> s Int 
highestPrefix prom = let 
                        n = lengthS prom 
                        mapIndex :: s (Float, Int)
                        mapIndex = tabulateS(\i -> (nthS prom i, i)) n 
                        (acum, tot) = scanS (+) 0 prom
                        check = tabulateS f n 
                        f i = if i == 0 then snd(nthS mapIndex i)
                              else if (nthS prom i) > ((nthS acum i) / (fromIntegral i)) then snd(nthS mapIndex i)
                                   else -1
                        filtrado = filterS (\idx -> idx >= 0) check 
                    in
                        filtrado    

maxBalance :: forall s.Seq s => s Int -> Int
maxBalance seq = let 
                    n = lengthS seq 
                    (xi,_) = scanS (+) 0 seq 
                    (xj, _) = scanS min (maxBound) xi

                    restas :: s Int
                    restas = tabulateS (\i -> (nthS xi i) - (nthS xj i)) n 
                 in 
                    reduceS max (minBound) restas

data Bit = Zero | Uno deriving Eq

cantCeros :: Seq s => s Bit -> Int 
cantCeros seq = let 
                    n = lengthS seq 
                    filtrado = filterS (\bit -> bit == Zero) seq 
                in  
                    lengthS filtrado

posUnos :: forall s.Seq s => s Bit -> s Int
posUnos seq = let 
                    n = lengthS seq
                    ceros = cantCeros seq 
                    mapeo = mapS (\bit -> if bit == Uno then 1 else 0) seq 
                    (acum, total) = scanS (+) 0 mapeo 
                    posiciones = mapS (\iesimo -> iesimo - 1 + ceros) (appendS (dropS acum 1)(singletonS total))
              in 
                posiciones

