main :: IO ()
main = do 
       turnos ini 1


asteriscos :: Int -> String
asteriscos n = replicate n '*'

ini :: [Int]
ini = [5,4,3,2,1]

jugada :: [Int] -> Int -> Int -> [Int]
jugada lista fila cant = jugada' lista fila cant 1

jugada' :: [Int] -> Int -> Int -> Int ->[Int]
jugada' (x:xs) fila cant idx = if idx == fila then let y = if x-cant <= 0 then 0 else x-cant in y:xs 
                               else x : (jugada' xs fila cant (idx+1))

tablero :: [Int] -> Int -> IO ()
tablero [] _ = return ()
tablero (x:xs) n = do 
                   putStrLn (show n ++ ": " ++ asteriscos x)
                   tablero xs (n+1)

turnos :: [Int] -> Int -> IO ()
turnos actual jugador = if sum actual == 0 then putStrLn("El jugador " ++ show(if jugador == 2 then 1 else 2) ++ " ganó.\n")
                        else do 
                             tablero actual 1 
                             putStrLn("Le toca al jugador" ++ show jugador ++ "\n")
                             putStrLn "Selecciona la fila: "
                             f <- getLine 
                             putStrLn "Selecciona la cantidad: "
                             c <- getLine
                             let nuevo = jugada actual (read f) (read c)
                             let jugadorNuevo = if jugador == 1 then 2 else 1
                             turnos nuevo jugadorNuevo
