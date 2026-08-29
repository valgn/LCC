import Control.Applicative
import Parsing
import Data.Char (digitToInt)
import Control.Monad.ST.Lazy (strictToLazyST)


expr :: Parser Int
expr = do 
        t <- term 
        expr' t 

expr' :: Int -> Parser Int 
expr' ac = do
            symbol "+"
            t <- term 
            expr' (ac+t)
            <|> do symbol "-"
                   t <- term 
                   expr' (ac-t)
            <|> return ac

term :: Parser Int 
term = do 
        t <- factor 
        term' t 

term' :: Int -> Parser Int 
term' ac = do 
            symbol "*"
            f <- factor 
            term' (ac*f)
            <|> do symbol "/"
                   f <- factor 
                   term' (ac `div` f)
            <|> return ac



factor :: Parser Int
factor = do symbol "("
            e <- expr
            symbol ")"
            return e
         <|> natural

eval :: String -> Int
eval xs = fst ( head ( parse expr xs ) )

transformador :: Parser a -> Parser a
transformador p = do{symbol "("; x <- p; symbol ")"; return x} <|> p

data Basetype = DInt | DChar | DFloat deriving Show
type Hasktype = [Basetype]
-- "Int -> Int -> Char -> Float" = [DInt, DInt, DChar, DFloat] :: Hasktype

parseBase = do symbol "Int"; return DInt 
            <|> do symbol "Char"; return DChar
            <|> do symbol "Float"; return DFloat

parseHask :: Parser Hasktype
parseHask = do t <- parseBase 
               do symbol "->"
                  ts <- parseHask
                  return (t:ts)
                <|> return [t]
parseHask2 :: Parser Hasktype
parseHask2 = sepBy1 parseBase (symbol "->")
                
data Elem = EInt Int | EChar Char deriving Show
type Hetero = [Elem]


parserElem = do d <- natural;
                return (EInt d)
             <|> do symbol "'";
                    l <- letter;
                    string "'";
                    return (EChar l)


parseHet :: Parser Hetero
parseHet = do symbol "[";
              ret <- sepBy parserElem (symbol ",")
              symbol "]"
              return ret 

                     

type_specifier :: Parser String 
type_specifier = do s <- symbol "int"; return s 
                 <|> do s <- symbol "char"; return s 
                 <|> do s <- symbol "float"; return s 

constant_expression :: Parser Int 
constant_expression = natural 

direct_declarator :: Parser String 
direct_declarator = do t <- identifier;
                       dd' t;

dd' :: String -> Parser String 
dd' t = do symbol "[";
           constant_expression;
           symbol "]";
        <|> do symbol "(";
               f <- direct_declarator;
               symbol ")";
               return (t ++ f)
        <|> return t 

declarator :: Parser String
declarator = do symbol "*";
                declarator
             <|> do direct_declarator

declaration :: Parser String 
declaration = do type_specifier;
                 declarator;
                 symbol ";"