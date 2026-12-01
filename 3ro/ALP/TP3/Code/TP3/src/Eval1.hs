module Eval1
  ( eval
  , Env
  )
where

import           AST
import           Monads
import qualified Data.Map.Strict               as M
import           Data.Maybe
import           Prelude                 hiding ( fst
                                                , snd
                                                )
import           Data.Strict.Tuple
import           Control.Monad                  ( liftM
                                                , ap
                                                )

-- Entornos
type Env = M.Map Variable Int

-- Entorno nulo
initEnv :: Env
initEnv = M.empty

-- Mónada estado
newtype State a = State { runState :: Env -> Pair a Env }

instance Monad State where
  return x = State (\s -> (x :!: s))
  m >>= f = State (\s -> let (v :!: s') = runState m s in runState (f v) s')

-- Para calmar al GHC
instance Functor State where
  fmap = liftM

instance Applicative State where
  pure  = return
  (<*>) = ap

instance MonadState State where
  lookfor v = State (\s -> (lookfor' v s :!: s))
    where lookfor' v s = fromJust $ M.lookup v s
  update v i = State (\s -> (() :!: update' v i s)) where update' = M.insert

-- Ejercicio 1.b: Implementar el evaluador utilizando la monada State

-- Evalua un programa en el estado nulo
eval :: Comm -> Env
eval p = snd (runState (stepCommStar p) initEnv)

-- Evalua multiples pasos de un comando, hasta alcanzar un Skip
stepCommStar :: MonadState m => Comm -> m ()
stepCommStar Skip = return ()
stepCommStar c    = stepComm c >>= \c' -> stepCommStar c'

-- Evalua un paso de un comando
-- Evalua un paso de un comando
stepComm :: MonadState m => Comm -> m Comm
stepComm Skip                 = return Skip
stepComm (Let x e)            = do n <- evalExp e 
                                   update x n 
                                   return Skip
stepComm (Seq Skip c2)        = return c2
stepComm (Seq c1 c2)          = do c1' <- stepComm c1
                                   return (Seq c1' c2)
stepComm (IfThenElse b c1 c2) = do cond <- evalExp b
                                   if cond then return c1 else return c2
stepComm (Repeat b c) = return (IfThenElse b Skip (Seq c (Repeat b c)))

-- Evalua una expresion
evalExp :: MonadState m => Exp a -> m a
evalExp (Const i)   = return i 
evalExp (Var x)     = do n <- lookfor x 
                         return n 
evalExp (UMinus a)  = do n <- evalExp a
                         return (-n)
evalExp (Plus a b)  = do n <- evalExp a
                         m <- evalExp b
                         return (n+m)
evalExp (Minus a b) = do n <- evalExp a 
                         m <- evalExp b 
                         return(n-m)
evalExp (Times a b) = do n <- evalExp a 
                         m <- evalExp b 
                         return (n*m)
evalExp (Div a b)   = do n <- evalExp a 
                         m <- evalExp b 
                         return (n `div` m)
evalExp (VarDec x)  = do n <- lookfor x 
                         update x (n-1)
                         return (n-1)
evalExp (VarInc x)  = do n <- lookfor x 
                         update x (n+1)
                         return (n+1)
evalExp BTrue   = return True 
evalExp BFalse  = return False
evalExp (Lt a b) = do n <- evalExp a
                      m <- evalExp b
                      return (n < m)
evalExp (Gt a b) = do n <- evalExp a 
                      m <- evalExp b 
                      return (n > m)
evalExp (And a b) = do n <- evalExp a 
                       m <- evalExp b 
                       return (n && m)                     
evalExp (Or a b) = do n <- evalExp a 
                      m <- evalExp b 
                      return (n || m)
evalExp (Not a) = do n <- evalExp a
                     return (not n) 
evalExp (Eq a b) = do n <- evalExp a 
                      m <- evalExp b 
                      return (n == m)
evalExp (NEq a b) = do n <- evalExp a 
                       m <- evalExp b 
                       return (n /= m)

