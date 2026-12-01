import Seq 
import ListSeq 

data Trie = E | N String [Trie]

t :: Trie
t = N "" [
                N "a" [
                    N "ala" [
                        N "al" [],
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
esProfundo :: Trie -> Bool 
esProfundo E = True 
esProfundo (N s []) = True
esProfundo (N s (E:rest)) = True
esProfundo (N s hijos@((N str nietos):rest)) = (length s < length str) && (all  (esProfundo) nietos) && (all (esProfundo) hijos)

maxPicoEstres :: Seq s => s Int -> Int -> Int 
maxPicoEstres seq u | n <= 0 = 0 
                    | m < 4 = 0
                    | otherwise = m 
                where 
                    n = lengthS seq 
                    tuplas = mapS (\i-> let x = if i > u then 1 else 0 in (x,x,x,1)) seq 
                    fusionar (mL, pL, sL, tL)(mR, pR, sR, tR) = (mnuevo, pnuevo, snuevo, tnuevo) 
                                                            where 
                                                                tnuevo = tR + tL 
                                                                snuevo = if sR == tR then tR + sL else sR 
                                                                pnuevo = if pL == tL then tL + pR else pL 
                                                                mnuevo =  max mL (max mR (sL + pR))
                    (m, _, _, _) = reduceS fusionar (0,0,0,0) tuplas