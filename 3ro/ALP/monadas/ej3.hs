num :: Int
num = 6 

main :: IO ()
main = do 
    putStr "Ingresa el numero que piensas que es: \n"
    x <- getLine
    adivinar (read x)

adivinar :: Int -> IO ()
adivinar n = 
    if n < num then do 
        putStr "Tu numero es mas chico, Ingresa otro: \n"
        x <- getLine 
        adivinar (read x)
    else if n > num then do 
        putStr "Tu numero es mas grande, Ingresa otro: \n"
        x <- getLine 
        adivinar (read x)
    else 
        putStr "ADIVINASTE!\n"