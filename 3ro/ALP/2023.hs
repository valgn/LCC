import Control.Applicative
import Parsing

data GenTree a = N a [GenTree a] deriving Show

tree :: Parser (GenTree Int)
tree = do symbol "("
          symbol "N"
          n <- natural 
          childs <- Parsing.many tree
          symbol ")"
          return (N n childs) 

data NV = Zero | Suc NV deriving Show

data V = M NV deriving Show
 
data M = Ar | Us deriving Show

data Term = Op (Term)(Term) | MNV M NV | Succ Term | Conv M Term deriving Show


termAtom :: Parser Term 
termAtom =  (do m <- mpar
                n <- nvpar
                return (MNV m n))
        <|>
        (do symbol "suc"
            symbol "("
            t <- term
            symbol ")"
            return (Succ t))
        <|>
        (do symbol "conv"
            m <- mpar 
            symbol "("
            t <- term
            symbol ")"
            return (Conv m t))

mpar :: Parser M 
mpar = (do symbol "ar$" 
           return Ar) 
       <|> 
       (do symbol "us$" 
           return Us)

nvpar :: Parser NV
nvpar = (do symbol "0"
            return Zero) 
        <|>
        (do symbol "suc"
            symbol "("
            n <- nvpar 
            symbol ")"
            return (Suc n)) 
 
term :: Parser Term 
term = do t <- termAtom 
          term' t 
          
term' :: Term -> Parser Term 
term' t1 = (do symbol "+"
               t <- termAtom
               term' (Op t1 t))
            <|>
            return t1