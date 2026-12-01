import Control.Applicative
import Parsing
import Data.Char (digitToInt)

data Expr = Num Int | BinOp Op Expr Expr deriving Show
data Op = Add | Mul | Min | Div deriving Show


expr :: Parser Expr
expr = do
        t <- term 
        expr' t 

expr' :: Expr -> Parser Expr 
expr' e    = do symbol "+";
                t <- term;
                expr' (BinOp Add e t);
             <|> do symbol "-";
                    t <- term;
                    expr' (BinOp Min e t);
             <|> return e

term :: Parser Expr 
term = do f <- factor 
          term' f 

term' :: Expr -> Parser Expr 
term' ac = do 
            symbol "*"
            f <- factor 
            term' (BinOp Mul ac f)
            <|> do symbol "/"
                   f <- factor 
                   term' (BinOp Div ac f)
            <|> return ac

digito :: Parser Expr
digito = do d <- digit 
            return (Num (digitToInt d))


factor :: Parser Expr
factor = do symbol "("
            e <- expr
            symbol ")"
            return e
         <|> digito


evalExpr :: Expr -> Int
evalExpr (Num n) = n
evalExpr (BinOp Add e1 e2) = evalExpr e1 + evalExpr e2
evalExpr (BinOp Min e1 e2) = evalExpr e1 - evalExpr e2
evalExpr (BinOp Mul e1 e2) = evalExpr e1 * evalExpr e2
evalExpr (BinOp Div e1 e2) = evalExpr e1 `div` evalExpr e2
