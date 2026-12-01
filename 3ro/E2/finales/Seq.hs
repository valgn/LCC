
module Seq where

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
   merge      :: (a -> a -> Ordering) -> s a -> s a -> s a
   sort       :: (a -> a -> Ordering) -> s a -> s a 
   maxE       :: (a -> a -> Ordering) -> s a -> a 
   maxS       :: (a -> a -> Ordering) -> s a -> Nat
   group      :: (a -> a -> Ordering) -> s a -> s a
   collect    :: (Ord a) => s (a, b) -> s (a, s b)
data TreeView a t = EMPTY | ELT a | NODE t t deriving Show
data ListView a t = NIL | CONS a t deriving Show
data Nat = Z | S Nat deriving (Show, Eq)