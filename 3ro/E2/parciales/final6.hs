import Seq
import ListSeq 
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

-- Árbol inválido para Invariante 2 (Prefijos verticales)
-- El nodo padre "a" NO es prefijo de su hijo "xyz".
-- inv2 trieInvalido2 == False
t2 :: Trie
t2 = N "" [
                    N "a" [
                        N "xyz" [] 
                    ],
                    N "b" []
                ]

-- Árbol inválido para Invariante 3 (Prefijos horizontales)
-- El nodo hermano "a" es prefijo de su hermano "ab".
-- inv3 trieInvalido3 == False
t3 :: Trie
t3 = N "" [
                    N "a" [],
                    N "ab" [], 
                    N "c" []
                ]

isPrefix :: String -> String -> Bool
isPrefix "" str = True 
isPrefix str "" = False
isPrefix (s:st) (s2:st2) = s == s2 && isPrefix st st2 

inv2 :: Trie -> Bool 
inv2 E = True 
inv2 (N cadena hijos) = checkHijos hijos && all inv2 hijos
                    where 
                        checkHijos :: [Trie] -> Bool 
                        checkHijos [] = True 
                        checkHijos ((N str nietos):xs) = isPrefix cadena str && checkHijos xs

notPrefixList :: String -> [Trie] -> Bool 
notPrefixList _ [] = True
notPrefixList cadena (N s _ : ts) = not(isPrefix cadena s) && not (isPrefix s cadena) && (notPrefixList cadena ts) 

obtenerStr :: Trie -> String
obtenerStr E = ""
obtenerStr (N s _) = s

inv3 :: Trie -> Bool 
inv3 E = True
inv3 t@(N str lista) = let 
                            checkHermanos :: [Trie] -> Bool 
                            checkHermanos [] = True 
                            checkHermanos ((N cadena nietos) : listaH) = notPrefixList cadena listaH && checkHermanos listaH
                       in 
                         checkHermanos lista && (all inv3 lista)

isTrie :: Trie -> Bool 
isTrie E = True 
isTrie t@(N root hijos) = root == "" && inv2 t && inv3 t 

toList E = []
toList (N s hijos) = s : concatMap (toList) hijos



prefixes :: String -> Trie -> [String]
prefixes _ E = []
prefixes "" t = toList t 
prefixes str@(x:xs) t@(N s hijos)
                                  | isPrefix str s = toList t
                                  | isPrefix s str = concat (map (prefixes str) hijos )
                                  | otherwise = []


coldWaveDays :: Seq s => s (Float,Float) -> Float -> Int
coldWaveDays seq per | n <= 0 = 0
                     | otherwise = m
                    where 
                        n = lengthS seq 
                        tuplas = mapS (\i -> let x = if fst i <= per then 1 else 0 in (x,x,x,1)) seq 
                        fusionar (mL, pL, sL, tL) (mR, pR, sR, tR) = (m_nuevo,p_nuevo,s_nuevo,t_nuevo)
                                                                where 
                                m_nuevo = max mL (max mR (sL + pR))
                                p_nuevo = if pL == tL then tL + pR else pL 
                                s_nuevo = if sR == tR then tR + sL else sR 
                                t_nuevo = tL + tR 
                        (m, _, _, _) = reduceS fusionar (0,0,0,0) tuplas

                        

