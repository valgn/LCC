import Control.Applicative
import Parsing

data Expr = Num Int | BinOp Op Expr Expr deriving Show
data Op = Add | Mul | Min | Div deriving Show

expr :: Parser Expr
expr = do 
        t <- term 
        expr' t 

expr' :: Expr -> Parser Expr 
expr' ac = do
            symbol "+"
            t <- term 
            expr' (BinOp Add ac t)
            <|> do symbol "-"
                   t <- term 
                   expr' (BinOp Min ac t)
            <|> return ac

term :: Parser Expr 
term = do 
        t <- factor 
        term' t 

term' :: Expr -> Parser Expr 
term' ac = do 
            symbol "*"
            f <- factor 
            term' (BinOp Mul ac f)
            <|> do symbol "/"
                   f <- factor 
                   term' (BinOp Div ac f)
            <|> return ac



factor :: Parser Expr
factor = do symbol "("
            e <- expr
            symbol ")"
            return e
         <|> do n <- natural 
                return (Num n)

eval :: String -> Expr
eval xs = fst ( head ( parse expr xs ) )

data Hasktype = DInt | DChar | DFloat | Fun Hasktype Hasktype deriving Show

tipo = do t <- atomo;
            do symbol "->";
               a <- tipo;
               return (Fun t a)
            <|> return t



atomo = do symbol "(";
           a <- tipo;
           symbol ")";
           return a 
        <|> do symbol "Int"; return DInt
        <|> do symbol "Char"; return DChar 
        <|> do symbol "Float";return DFloat 

